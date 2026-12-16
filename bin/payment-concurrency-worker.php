<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PAYMENT CONCURRENCY WORKER
   Part 08.4.5.5

   Local CLI testing only.
   No external payment API calls.
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/payment-attempt.php';

try {

    $config = rb81_config();

    // Only allow local testing with payments disabled.
    if (
        env('APP_ENV') !== 'local' ||
        $config['mode'] !== 'test' ||
        $config['enabled'] !== false
    ) {
        throw new DomainException(
            'Unsafe testing environment.'
        );
    }

    if ($argc !== 5) {
        throw new DomainException(
            'Invalid worker arguments.'
        );
    }

    $userId = filter_var(
        $argv[1],
        FILTER_VALIDATE_INT,
        ['options' => ['min_range' => 1]]
    );

    $orderId = filter_var(
        $argv[2],
        FILTER_VALIDATE_INT,
        ['options' => ['min_range' => 1]]
    );

    $orderNo = $argv[3];

    $startAt = filter_var(
        $argv[4],
        FILTER_VALIDATE_FLOAT
    );

    if (
        !$userId ||
        !$orderId ||
        $startAt === false ||
        !is_finite($startAt) ||
        !preg_match(
            '/^RB-DBTEST-[A-F0-9]{32}$/D',
            $orderNo
        )
    ) {
        throw new DomainException(
            'Invalid test parameters.'
        );
    }

    // Prevent workers from targeting real orders.
    $order = one(
        "SELECT id
         FROM orders
         WHERE id = ?
         AND user_id = ?
         AND order_no = ?
         AND total_minor = 100
         AND currency = 'INR'
         AND status = 'pending'
         AND NOT EXISTS (
             SELECT 1
             FROM order_items
             WHERE order_id = orders.id
         )",
        [
            $orderId,
            $userId,
            $orderNo
        ]
    );

    if (!$order) {
        throw new DomainException(
            'Temporary test order unavailable.'
        );
    }

    // Process-only configuration override.
    $_ENV['PAYMENT_ENABLED'] = 'true';
    $_ENV['PAYMENT_GATEWAY'] = 'phonepe';

    // Prevent indefinite database lock waiting.
    db()->query(
        "SET SESSION innodb_lock_wait_timeout = 10"
    );

    $remaining = $startAt - microtime(true);

    if ($remaining <= 0 || $remaining > 15) {
        throw new RuntimeException(
            'Worker synchronization deadline missed.'
        );
    }

    // Synchronize all workers to the same start time.
    while (microtime(true) < $startAt) {
        usleep(1000);
    }

    $startedAt = microtime(true);

    // Actual production reservation function.
    $attempt = rb845_reserve_attempt(
        $userId,
        $orderId
    );

    echo json_encode(
        [
            'success' => true,

            'created' =>
                $attempt['created'],

            'payment_id' =>
                $attempt['payment_id'],

            'merchant_txn_id' =>
                $attempt['merchant_txn_id'],

            'requires_reconciliation' =>
                $attempt['requires_reconciliation'],

            'amount_minor' =>
                $attempt['amount_minor'],

            'status' =>
                $attempt['status'],

            'provider' =>
                $attempt['provider'],

            'started_at' =>
                $startedAt,

            'finished_at' =>
                microtime(true),
        ],
        JSON_THROW_ON_ERROR
    ) . PHP_EOL;

    exit(0);

} catch (Throwable $e) {

    // Do not expose database or credential information.
    echo json_encode(
        [
            'success' => false,
            'error' => 'Payment concurrency worker failed.'
        ]
    ) . PHP_EOL;

    exit(1);
}
