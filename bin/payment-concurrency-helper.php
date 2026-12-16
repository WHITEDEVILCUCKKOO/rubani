<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PARALLEL PAYMENT TEST HELPER

   Starts independent PHP processes.
   Each process uses its own MySQL connection.
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

function rb845_parallel_test(
    int $userId,
    int $orderId,
    string $orderNo,
    int $workerCount = 5
): array {

    if (
        env('APP_ENV') !== 'local' ||
        env('PAYMENT_MODE') !== 'test'
    ) {
        throw new DomainException(
            'Unsafe concurrency testing environment.'
        );
    }

    if (!function_exists('proc_open')) {
        throw new RuntimeException(
            'PHP proc_open is unavailable.'
        );
    }

    if ($workerCount < 2 || $workerCount > 10) {
        throw new DomainException(
            'Invalid worker count.'
        );
    }

    $workers = [];
    $results = [];

    // Give workers time to load the application.
    $startAt = microtime(true) + 5;

    $deadline = $startAt + 25;

    try {

        /* =============================================
           START INDEPENDENT PHP WORKERS
           ============================================= */

        for ($i = 0; $i < $workerCount; $i++) {

            $command = [
                PHP_BINARY,

                __DIR__
                    . '/payment-concurrency-worker.php',

                (string) $userId,

                (string) $orderId,

                $orderNo,

                sprintf('%.6F', $startAt)
            ];

            $descriptors = [
                0 => ['pipe', 'r'],
                1 => ['pipe', 'w'],
                2 => ['pipe', 'w']
            ];

            $process = proc_open(
                $command,
                $descriptors,
                $pipes,
                dirname(__DIR__),
                null,
                ['bypass_shell' => true]
            );

            if (!is_resource($process)) {
                throw new RuntimeException(
                    'Unable to start PHP worker.'
                );
            }

            fclose($pipes[0]);

            stream_set_blocking($pipes[1], false);
            stream_set_blocking($pipes[2], false);

            $workers[] = [
                'process' => $process,
                'stdout' => $pipes[1],
                'stderr' => $pipes[2],
                'output' => '',
                'done' => false
            ];
        }


        /* =============================================
           COLLECT WORKER RESULTS
           ============================================= */

        while (count($results) < $workerCount) {

            if (microtime(true) > $deadline) {
                throw new RuntimeException(
                    'Concurrency testing timed out.'
                );
            }

            foreach ($workers as $index => &$worker) {

                if ($worker['done']) {
                    continue;
                }

                $worker['output'] .=
                    stream_get_contents(
                        $worker['stdout']
                    );

                // Drain error output without exposing it.
                stream_get_contents(
                    $worker['stderr']
                );

                $status = proc_get_status(
                    $worker['process']
                );

                if ($status['running']) {
                    continue;
                }

                $worker['output'] .=
                    stream_get_contents(
                        $worker['stdout']
                    );

                fclose($worker['stdout']);
                fclose($worker['stderr']);

                proc_close($worker['process']);

                $worker['done'] = true;

                $result = json_decode(
                    trim($worker['output']),
                    true,
                    512,
                    JSON_THROW_ON_ERROR
                );

                if (
                    $status['exitcode'] !== 0 ||
                    !is_array($result) ||
                    ($result['success'] ?? false) !== true
                ) {
                    throw new RuntimeException(
                        'A concurrency worker failed.'
                    );
                }

                $results[] = $result;
            }

            unset($worker);

            usleep(10000);
        }


        /* =============================================
           VERIFY EXACTLY ONE NEW RESERVATION
           ============================================= */

        $created = array_values(
            array_filter(
                $results,
                fn($result) =>
                    $result['created'] === true
            )
        );

        if (count($created) !== 1) {
            throw new RuntimeException(
                'Expected exactly one new reservation.'
            );
        }

        $winner = $created[0];

        foreach ($results as $result) {

            if (
                $result['payment_id']
                    !== $winner['payment_id']
                ||
                $result['merchant_txn_id']
                    !== $winner['merchant_txn_id']
                ||
                $result['amount_minor'] !== 100
                ||
                $result['status'] !== 'initiating'
                ||
                $result['provider'] !== 'phonepe'
                ||
                $result['requires_reconciliation']
                    !== !$result['created']
            ) {
                throw new RuntimeException(
                    'Parallel reservation mismatch.'
                );
            }
        }


        /* =============================================
           VERIFY DATABASE RECORD COUNT
           ============================================= */

        $count = one(
            "SELECT COUNT(*) AS total
             FROM payments
             WHERE order_id = ?",
            [$orderId]
        );

        if ((int) $count['total'] !== 1) {
            throw new RuntimeException(
                'Duplicate database records detected.'
            );
        }

        $starts = array_column(
            $results,
            'started_at'
        );

        $startSpread = max($starts) - min($starts);

        if ($startSpread > 0.5) {
            throw new RuntimeException(
                'Worker start times were too far apart.'
            );
        }

        echo "PASS {$workerCount} independent PHP workers"
            . PHP_EOL;

        echo "PASS Synchronized reservation requests"
            . PHP_EOL;

        echo "PASS Exactly one new reservation"
            . PHP_EOL;

        echo "PASS All workers received the same payment ID"
            . PHP_EOL;

        echo "PASS All merchant transaction IDs match"
            . PHP_EOL;

        echo "PASS Only one payment database record"
            . PHP_EOL;

        echo "Worker start spread: "
            . round($startSpread * 1000, 2)
            . " ms"
            . PHP_EOL;

        return $winner;

    } finally {

        // Ensure workers are stopped before parent cleanup.
        unset($worker);

        foreach ($workers as $worker) {

            if ($worker['done']) {
                continue;
            }

            if (is_resource($worker['process'])) {
                proc_terminate($worker['process']);
            }

            if (is_resource($worker['stdout'])) {
                fclose($worker['stdout']);
            }

            if (is_resource($worker['stderr'])) {
                fclose($worker['stderr']);
            }

            if (is_resource($worker['process'])) {
                proc_close($worker['process']);
            }
        }
    }
}
