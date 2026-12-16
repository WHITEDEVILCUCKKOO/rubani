<?php

declare(strict_types=1);

/* =========================================================
   MY RUBANI - PAYMENT DATABASE INTEGRATION TEST
   Part 08.4.5.4

   - Local CLI testing only
   - Temporary configuration override
   - Temporary test order
   - Actual payment reservation testing
   - Duplicate reservation testing
   - Automatic test record cleanup
   - No external PhonePe API calls
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/payment-attempt.php';

require_once __DIR__
    . '/payment-concurrency-helper.php';


echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PAYMENT DB INTEGRATION TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

$failures = 0;
$testOrderId = 0;
$testOrderNo = '';

$originalEnv = $_ENV;


/**
 * Print individual test result.
 */
function rb845_db_test(
    string $name,
    bool $passed
): void {

    global $failures;

    if ($passed) {

        echo "PASS " . $name . PHP_EOL;
    } else {

        echo "FAIL " . $name . PHP_EOL;

        $failures++;

        throw new RuntimeException(
            'Integration test assertion failed.'
        );
    }
}


try {

    /* ================================================
       1. SAFETY CHECK
       ================================================ */

    $config = rb81_config();

    rb845_db_test(
        'Local environment',
        env('APP_ENV') === 'local'
    );

    rb845_db_test(
        'Sandbox test mode',
        $config['mode'] === 'test'
    );

    rb845_db_test(
        'Public payments disabled',
        $config['enabled'] === false
    );

    if (!in_array('--run', $argv, true)) {

        echo "No database records created." . PHP_EOL;

        echo "Use --run to execute integration testing."
            . PHP_EOL;

        exit(0);
    }


    /* ================================================
       2. FIND ELIGIBLE STUDENT

       Only use an existing eligible student ID.
       Do not modify student account information.
       ================================================ */

    $result = db()->query(
        "SELECT DISTINCT o.user_id
         FROM orders o
         INNER JOIN users u
            ON u.id = o.user_id
         WHERE o.status = 'pending'
         AND u.status = 'active'
         ORDER BY o.user_id
         LIMIT 100"
    );

    $userId = 0;

    while ($row = $result->fetch_assoc()) {

        $candidate = (int) $row['user_id'];

        if (
            rb71_role($candidate, 'student') &&
            allowed($candidate, 'student.purchase')
        ) {

            $userId = $candidate;

            break;
        }
    }

    rb845_db_test(
        'Eligible student account found',
        $userId > 0
    );


    /* ================================================
       3. TEMPORARY CLI CONFIGURATION

       These changes exist only inside this process.
       The .env file remains unchanged.
       ================================================ */

    $_ENV['PAYMENT_ENABLED'] = 'true';
    $_ENV['PAYMENT_GATEWAY'] = 'phonepe';

    $gateway = rb81_gateway();

    rb845_db_test(
        'Enabled sandbox gateway factory working',
        $gateway instanceof RubaniPhonePeGateway
    );


    /* ================================================
       4. CREATE TEMPORARY TEST ORDER

       INR 1.00 = 100 paise.
       No course enrollment or billing record created.
       ================================================ */

    $testOrderNo =
        'RB-DBTEST-'
        . strtoupper(bin2hex(random_bytes(16)));

    $idempotencyKey = bin2hex(
        random_bytes(32)
    );

    run(
        "INSERT INTO orders (
            user_id,
            order_no,
            currency,
            subtotal_minor,
            discount_minor,
            tax_minor,
            total_minor,
            status,
            idempotency_key
         ) VALUES (
            ?,
            ?,
            'INR',
            100,
            0,
            0,
            100,
            'pending',
            ?
         )",
        [
            $userId,
            $testOrderNo,
            $idempotencyKey
        ]
    );

    $testOrderId = (int) db()->insert_id;

    rb845_db_test(
        'Temporary test order created',
        $testOrderId > 0
    );


    /* ================================================
       5. FIRST PAYMENT RESERVATION
       ================================================ */

    // Optional parallel concurrency testing.
    if (in_array('--parallel', $argv, true)) {

        $first = rb845_parallel_test(
            $userId,
            $testOrderId,
            $testOrderNo,
            5
        );
    } else {

        $first = rb845_reserve_attempt(
            $userId,
            $testOrderId
        );
    }

    rb845_db_test(
        'First payment reservation created',
        $first['created'] === true
    );

    rb845_db_test(
        'Payment status is initiating',
        $first['status'] === 'initiating'
    );

    rb845_db_test(
        'Payment amount matches database order',
        $first['amount_minor'] === 100
    );

    rb845_db_test(
        'Payment provider is PhonePe',
        $first['provider'] === 'phonepe'
    );

    rb845_db_test(
        'Payment ID generated',
        $first['payment_id'] > 0
    );


    /* ================================================
       6. DUPLICATE RESERVATION TEST
       ================================================ */

    for ($i = 0; $i < 10; $i++) {

        $duplicate = rb845_reserve_attempt(
            $userId,
            $testOrderId
        );

        if (
            $duplicate['created'] !== false ||
            $duplicate['payment_id']
            !== $first['payment_id'] ||
            $duplicate['merchant_txn_id']
            !== $first['merchant_txn_id'] ||
            $duplicate['requires_reconciliation']
            !== true
        ) {

            throw new RuntimeException(
                'Duplicate reservation protection failed.'
            );
        }
    }

    rb845_db_test(
        '10 repeated requests reused original attempt',
        true
    );


    /* ================================================
       7. VERIFY ACTUAL DATABASE RECORD
       ================================================ */

    $count = one(
        "SELECT COUNT(*) AS total
         FROM payments
         WHERE order_id = ?",
        [$testOrderId]
    );

    rb845_db_test(
        'Only one database payment record exists',
        (int) $count['total'] === 1
    );

    $payment = one(
        "SELECT *
         FROM payments
         WHERE id = ?
         AND order_id = ?",
        [
            $first['payment_id'],
            $testOrderId
        ]
    );

    rb845_db_test(
        'Payment database record found',
        $payment !== null
    );

    rb845_db_test(
        'Merchant transaction ID stored correctly',
        $payment['merchant_txn_id']
            === $first['merchant_txn_id']
    );

    rb845_db_test(
        'Gateway transaction ID not assigned prematurely',
        $payment['gateway_txn_id'] === null
    );

    rb845_db_test(
        'Payment not marked verified prematurely',
        $payment['verified_at'] === null
    );


    /* ================================================
       8. ORDER OWNERSHIP PROTECTION
       ================================================ */

    $other = one(
        "SELECT id
         FROM users
         WHERE id <> ?
         AND status = 'active'
         ORDER BY id
         LIMIT 1",
        [$userId]
    );

    if ($other) {

        $blocked = false;

        try {

            rb845_reserve_attempt(
                (int) $other['id'],
                $testOrderId
            );
        } catch (DomainException $e) {

            $blocked = in_array(
                $e->getMessage(),
                [
                    'Order unavailable.',
                    'Payment permission denied.'
                ],
                true
            );
        }

        rb845_db_test(
            'Unauthorized account reservation blocked',
            $blocked
        );
    } else {

        echo "SKIP Ownership test: no second active account."
            . PHP_EOL;
    }


    /* ================================================
       9. VERIFY ORDER REMAINS UNPAID
       ================================================ */

    $order = one(
        "SELECT status
         FROM orders
         WHERE id = ?",
        [$testOrderId]
    );

    rb845_db_test(
        'Order remains pending',
        $order['status'] === 'pending'
    );
} catch (Throwable $e) {

    $failures++;

    echo "FAIL Integration test stopped." . PHP_EOL;

    // Print only controlled application errors.
    if (
        $e instanceof DomainException ||
        (
            $e instanceof RuntimeException &&
            !($e instanceof mysqli_sql_exception)
        )
    ) {

        echo $e->getMessage() . PHP_EOL;
    }
} finally {

    /* ================================================
       10. CLEANUP TEMPORARY TEST RECORDS

       Delete only the order created by this test.
       Never delete existing student orders.
       ================================================ */

    if ($testOrderId > 0 && $testOrderNo !== '') {

        $db = db();

        try {

            $db->begin_transaction();

            $testOrder = one(
                "SELECT id
                 FROM orders
                 WHERE id = ?
                 AND order_no = ?
                 FOR UPDATE",
                [
                    $testOrderId,
                    $testOrderNo
                ]
            );

            if (!$testOrder) {

                throw new RuntimeException(
                    'Test order cleanup validation failed.'
                );
            }

            // Never delete a gateway-linked or verified payment.
            $unsafe = one(
                "SELECT id
                 FROM payments
                 WHERE order_id = ?
                 AND (
                    gateway_txn_id IS NOT NULL
                    OR verified_at IS NOT NULL
                    OR status <> 'initiating'
                 )
                 LIMIT 1
                 FOR UPDATE",
                [$testOrderId]
            );

            if ($unsafe) {

                throw new RuntimeException(
                    'Unsafe test cleanup blocked.'
                );
            }

            run(
                "DELETE FROM payments
                 WHERE order_id = ?",
                [$testOrderId]
            );

            run(
                "DELETE FROM orders
                 WHERE id = ?
                 AND order_no = ?",
                [
                    $testOrderId,
                    $testOrderNo
                ]
            );

            $db->commit();

            echo "PASS Temporary test records removed."
                . PHP_EOL;
        } catch (Throwable $e) {

            $db->rollback();

            $failures++;

            echo "FAIL Automatic cleanup failed."
                . PHP_EOL;

            echo "Test Order ID: "
                . $testOrderId
                . PHP_EOL;

            echo "Test Order Number: "
                . $testOrderNo
                . PHP_EOL;
        }
    }

    // Restore process environment.
    $_ENV = $originalEnv;
}

echo "----------------------------------------" . PHP_EOL;

echo "No external payment API calls made." . PHP_EOL;
echo ".env file was not modified." . PHP_EOL;

echo "Failures: " . $failures . PHP_EOL;

if ($failures === 0) {

    echo "PAYMENT DB INTEGRATION TEST SUCCESSFUL"
        . PHP_EOL;
} else {

    echo "PAYMENT DB INTEGRATION TEST FAILED"
        . PHP_EOL;
}

exit($failures === 0 ? 0 : 1);
