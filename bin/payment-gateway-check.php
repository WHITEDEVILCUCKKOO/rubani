<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PAYMENT GATEWAY ADAPTER TEST
   ========================================================= */

if (PHP_SAPI !== 'cli') {

    http_response_code(403);

    exit('Access denied.');
}

require_once dirname(__DIR__)
    . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/gateway.php';

require_once dirname(__DIR__)
    . '/functions/payments/phonepe-gateway.php';


echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PAYMENT GATEWAY TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

$failures = 0;


/**
 * Print individual test results.
 */
function rb845_test(
    string $name,
    bool $passed
): void {

    global $failures;

    if ($passed) {

        echo "PASS " . $name . PHP_EOL;

    } else {

        echo "FAIL " . $name . PHP_EOL;

        $failures++;
    }
}


try {

    $config = rb81_config();

    rb845_test(
        'Payment configuration loaded',
        is_array($config)
    );

    rb845_test(
        'Production mode disabled',
        $config['mode'] === 'test'
    );

    rb845_test(
        'Local environment',
        env('APP_ENV') === 'local'
    );

    rb845_test(
        'Payment master switch disabled',
        $config['enabled'] === false
    );

    rb845_test(
        'Payment gateway interface available',
        interface_exists('RubaniPaymentGateway')
    );

    rb845_test(
        'PhonePe adapter class available',
        class_exists('RubaniPhonePeGateway')
    );

    $gateway = new RubaniPhonePeGateway();

    rb845_test(
        'PhonePe implements payment interface',
        $gateway instanceof RubaniPaymentGateway
    );

    rb845_test(
        'Payment initiation method available',
        is_callable([$gateway, 'initiate'])
    );

    rb845_test(
        'Payment verification method available',
        is_callable([$gateway, 'verify'])
    );

    // Master switch must prevent gateway access.
    $blocked = false;

    try {

        rb81_gateway();

    } catch (DomainException $e) {

        $blocked =
            $e->getMessage() ===
            'Payments are disabled.';
    }

    rb845_test(
        'Disabled gateway factory blocked',
        $blocked
    );

    // Direct adapter usage must also be blocked.
    $blocked = false;

    try {

        $gateway->initiate(
            'RB-TEST-DISABLED',
            100,
            'INR'
        );

    } catch (DomainException $e) {

        $blocked =
            $e->getMessage() ===
            'Payments are currently disabled.';
    }

    rb845_test(
        'Disabled payment initiation blocked',
        $blocked
    );

    // Verification is also blocked in disabled mode.
    $blocked = false;

    try {

        $gateway->verify(
            'RB-TEST-DISABLED'
        );

    } catch (DomainException $e) {

        $blocked =
            $e->getMessage() ===
            'Payments are currently disabled.';
    }

    rb845_test(
        'Disabled payment verification blocked',
        $blocked
    );

    rb84_phonepe_config();

    rb845_test(
        'PhonePe sandbox configuration valid',
        true
    );

} catch (Throwable $e) {

    $failures++;

    echo "FAIL Unexpected gateway test error."
        . PHP_EOL;
}

echo "----------------------------------------" . PHP_EOL;

echo "Failures: " . $failures . PHP_EOL;

if ($failures === 0) {

    echo "PAYMENT GATEWAY ADAPTER TEST SUCCESSFUL"
        . PHP_EOL;

} else {

    echo "PAYMENT GATEWAY ADAPTER TEST FAILED"
        . PHP_EOL;
}

exit($failures === 0 ? 0 : 1);
