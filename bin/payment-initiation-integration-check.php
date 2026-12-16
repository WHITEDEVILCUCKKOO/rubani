<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PHONEPE INITIATION INTEGRATION TEST
   Part 08.4.5.7

   - Local CLI only
   - Actual INR 1 sandbox payment
   - Database reservation and gateway integration
   - Independent provider status verification
   - Duplicate API request protection
   - Preserve gateway-linked payment records
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/payment-initiation.php';

echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PHONEPE INTEGRATION TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

$failures = 0;
$testOrderId = 0;
$originalEnv = $_ENV;


/**
 * Assert individual integration test result.
 */
function rb847_test(
    string $name,
    bool $passed
): void {

    if (!$passed) {

        echo "FAIL " . $name . PHP_EOL;

        throw new RuntimeException(
            'Integration assertion failed.'
        );
    }

    echo "PASS " . $name . PHP_EOL;
}


try {

    /* ================================================
       1. SAFETY CHECKS
       ================================================ */

    $config = rb81_config();

    rb847_test(
        'Local environment',
        env('APP_ENV') === 'local'
    );

    rb847_test(
        'Sandbox test mode',
        $config['mode'] === 'test'
    );

    rb847_test(
        'Public payments disabled',
        $config['enabled'] === false
    );

    rb847_test(
        'PhonePe sandbox environment',
        env('PHONEPE_ENV') === 'sandbox'
    );

    if (!in_array('--run', $argv, true)) {

        echo "Safety validation completed."
            . PHP_EOL;

        echo "No database records created."
            . PHP_EOL;

        echo "No external API calls made."
            . PHP_EOL;

        echo "Use --run to create INR 1 sandbox payment."
            . PHP_EOL;

        exit(0);
    }


    /* ================================================
       2. PREVENT REPEATED INTEGRATION TESTS

       Existing sandbox records must be reconciled
       before another test is created.
       ================================================ */

    $previous = one(
        "SELECT id, order_no
         FROM orders
         WHERE order_no LIKE 'RB-PGTEST-%'
         LIMIT 1"
    );

    if ($previous) {

        echo "Existing integration test order found."
            . PHP_EOL;

        echo "Order ID: "
            . (int) $previous['id']
            . PHP_EOL;

        throw new DomainException(
            'Reconcile the previous sandbox test first.'
        );
    }

    rb847_test(
        'No previous integration test order',
        true
    );


    /* ================================================
       3. FIND ELIGIBLE STUDENT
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

    rb847_test(
        'Eligible student account found',
        $userId > 0
    );


    /* ================================================
       4. ENABLE PAYMENT ONLY INSIDE CLI PROCESS

       Does not modify the .env file.
       ================================================ */

    $_ENV['PAYMENT_ENABLED'] = 'true';
    $_ENV['PAYMENT_GATEWAY'] = 'phonepe';

    $gateway = rb81_gateway();

    rb847_test(
        'PhonePe sandbox adapter available',
        $gateway instanceof RubaniPhonePeGateway
    );

    rb84_phonepe_return_url();

    rb847_test(
        'Merchant return URL valid',
        true
    );


    /* ================================================
       5. CREATE ISOLATED TEST ORDER

       No order items, billing details or enrollment.
       ================================================ */

    $orderNo = 'RB-PGTEST-'
        . strtoupper(bin2hex(random_bytes(16)));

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
            $orderNo,
            bin2hex(random_bytes(32))
        ]
    );

    $testOrderId = (int) db()->insert_id;

    rb847_test(
        'Temporary sandbox order created',
        $testOrderId > 0
    );

    echo "Test Order ID: "
        . $testOrderId
        . PHP_EOL;

    echo "Test Order Number: "
        . $orderNo
        . PHP_EOL;


    /* ================================================
       6. ACTUAL PHONEPE PAYMENT INITIATION
       ================================================ */

    echo PHP_EOL;
    echo "Creating INR 1 sandbox payment..."
        . PHP_EOL;

    $payment = rb846_initiate_payment(
        $userId,
        $testOrderId
    );

    rb847_test(
        'New payment initiated',
        $payment['created'] === true
    );

    rb847_test(
        'Payment state is pending',
        $payment['status'] === 'pending'
    );

    rb847_test(
        'Payment amount is INR 1',
        $payment['amount_minor'] === 100
    );

    rb847_test(
        'Gateway order ID received',
        !empty($payment['gateway_order_id'])
    );

    rb847_test(
        'Secure checkout URL received',
        rb84_phonepe_validate_redirect(
            $payment['redirect_url']
        )
    );

    echo "Merchant Transaction ID: "
        . $payment['merchant_txn_id']
        . PHP_EOL;

    echo "Gateway Order ID: "
        . $payment['gateway_order_id']
        . PHP_EOL;

    echo "Checkout URL: [HIDDEN FOR SECURITY]"
        . PHP_EOL;


    /* ================================================
       7. VERIFY DATABASE PAYMENT RECORD
       ================================================ */

    $stored = one(
        "SELECT *
         FROM payments
         WHERE id = ?
         AND order_id = ?",
        [
            $payment['payment_id'],
            $testOrderId
        ]
    );

    rb847_test(
        'Database payment record exists',
        $stored !== null
    );

    rb847_test(
        'Database merchant transaction ID matches',
        $stored['merchant_txn_id']
            === $payment['merchant_txn_id']
    );

    rb847_test(
        'Database gateway order ID matches',
        $stored['gateway_txn_id']
            === $payment['gateway_order_id']
    );

    rb847_test(
        'Database payment amount matches',
        (int) $stored['amount_minor'] === 100
    );

    rb847_test(
        'Database payment status is pending',
        $stored['status'] === 'pending'
    );

    rb847_test(
        'Payment not prematurely verified',
        $stored['verified_at'] === null
    );


    /* ================================================
       8. INDEPENDENT PHONEPE STATUS VERIFICATION

       Read provider amount and order ID directly.
       ================================================ */

    $verified = $gateway->verify(
        $payment['merchant_txn_id']
    );

    rb847_test(
        'PhonePe status API working',
        $verified['provider'] === 'phonepe'
    );

    rb847_test(
        'Provider merchant transaction ID matches',
        $verified['merchant_txn_id']
            === $stored['merchant_txn_id']
    );

    rb847_test(
        'Provider gateway order ID matches',
        $verified['gateway_order_id']
            === $stored['gateway_txn_id']
    );

    rb847_test(
        'Provider amount matches database',
        $verified['amount_minor']
            === (int) $stored['amount_minor']
    );

    rb847_test(
        'Provider payment state is pending',
        $verified['status'] === 'pending'
    );


    /* ================================================
       9. DUPLICATE INITIATION PROTECTION
       ================================================ */

    for ($i = 0; $i < 5; $i++) {

        $duplicate = rb846_initiate_payment(
            $userId,
            $testOrderId
        );

        if (
            $duplicate['created'] !== false ||
            $duplicate['payment_id']
                !== $payment['payment_id'] ||
            $duplicate['merchant_txn_id']
                !== $payment['merchant_txn_id'] ||
            $duplicate['requires_reconciliation']
                !== true ||
            $duplicate['redirect_url'] !== null
        ) {

            throw new RuntimeException(
                'Duplicate initiation protection failed.'
            );
        }
    }

    rb847_test(
        'Five duplicate initiation requests blocked',
        true
    );

    $count = one(
        "SELECT COUNT(*) AS total
         FROM payments
         WHERE order_id = ?",
        [$testOrderId]
    );

    rb847_test(
        'Only one payment database record exists',
        (int) $count['total'] === 1
    );


    /* ================================================
       10. VERIFY ORDER REMAINS UNPAID
       ================================================ */

    $order = one(
        "SELECT status
         FROM orders
         WHERE id = ?",
        [$testOrderId]
    );

    rb847_test(
        'Order remains pending',
        $order['status'] === 'pending'
    );

    $items = one(
        "SELECT COUNT(*) AS total
         FROM order_items
         WHERE order_id = ?",
        [$testOrderId]
    );

    rb847_test(
        'No course order items created',
        (int) $items['total'] === 0
    );

} catch (Throwable $e) {

    $failures++;

    echo "FAIL Integration test stopped."
        . PHP_EOL;

    if ($e instanceof DomainException) {

        echo $e->getMessage()
            . PHP_EOL;
    }

    echo "Do not repeat payment creation blindly."
        . PHP_EOL;

} finally {

    /* ================================================
       PRESERVE TEST RECORDS FOR RECONCILIATION

       Never delete a payment that may have been
       accepted by the external payment gateway.
       ================================================ */

    if ($testOrderId > 0) {

        echo PHP_EOL;

        echo "Sandbox test order preserved: "
            . $testOrderId
            . PHP_EOL;

        echo "Payment records retained for reconciliation."
            . PHP_EOL;
    }

    $_ENV = $originalEnv;
}

echo "----------------------------------------" . PHP_EOL;

echo ".env file was not modified." . PHP_EOL;

echo "Failures: " . $failures . PHP_EOL;

if ($failures === 0) {

    echo "PHONEPE INTEGRATION TEST SUCCESSFUL"
        . PHP_EOL;

} else {

    echo "PHONEPE INTEGRATION TEST FAILED"
        . PHP_EOL;
}

exit($failures === 0 ? 0 : 1);
