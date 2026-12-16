<?php

declare(strict_types=1);

/* =========================================================
   MY RUBANI - PHONEPE CREATE PAYMENT API TEST
   Sandbox Only
   ========================================================= */

if (PHP_SAPI !== 'cli') {

    http_response_code(403);

    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/phonepe-api.php';


echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PHONEPE CREATE PAYMENT TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

$failures = 0;


/**
 * Print test results.
 */
function rb84_api_test(
    string $name,
    bool $result
): void {

    global $failures;

    if ($result) {

        echo "PASS " . $name . PHP_EOL;

    } else {

        echo "FAIL " . $name . PHP_EOL;

        $failures++;
    }
}


/**
 * Verify invalid input is rejected.
 */
function rb84_api_rejected(callable $callback): bool {

    try {

        $callback();

        return false;

    } catch (DomainException $e) {

        return true;
    }
}


try {

    rb84_phonepe_config();

    rb84_api_test(
        'PhonePe sandbox configuration',
        true
    );

    rb84_phonepe_return_url();

    rb84_api_test(
        'Merchant return URL configuration',
        true
    );

    // Test invalid order ID.
    rb84_api_test(
        'Invalid merchant order ID rejected',

        rb84_api_rejected(
            fn() => rb84_phonepe_validate_order_id(
                '../invalid/order'
            )
        )
    );

    // Test invalid payment amount.
    rb84_api_test(
        'Invalid payment amount rejected',

        rb84_api_rejected(
            fn() => rb84_phonepe_create_payment(
                'RB-TEST-INVALID',
                0
            )
        )
    );

    // Test unsupported currency.
    rb84_api_test(
        'Invalid currency rejected',

        rb84_api_rejected(
            fn() => rb84_phonepe_create_payment(
                'RB-TEST-INVALID',
                100,
                'USD'
            )
        )
    );

    // Test allowed redirect URL.
    rb84_api_test(
        'Trusted checkout URL accepted',

        rb84_phonepe_validate_redirect(
            'https://mercury-uat.phonepe.com/checkout'
        )
    );

    // Test malicious redirect URL.
    rb84_api_test(
        'Untrusted checkout URL rejected',

        !rb84_phonepe_validate_redirect(
            'https://mercury-uat.phonepe.com.example.com/'
        )
    );

    // Test insecure redirect URL.
    rb84_api_test(
        'Insecure checkout URL rejected',

        !rb84_phonepe_validate_redirect(
            'http://mercury-uat.phonepe.com/checkout'
        )
    );

    // Test URL containing user information.
    rb84_api_test(
        'URL credentials rejected',

        !rb84_phonepe_validate_redirect(
            'https://user@mercury-uat.phonepe.com/'
        )
    );

    if ($failures > 0) {

        throw new RuntimeException(
            'Local validation tests failed.'
        );
    }

    // Require explicit confirmation for external API creation.
    if (!in_array('--create', $argv, true)) {

        echo "----------------------------------------" . PHP_EOL;

        echo "Local validation tests completed." . PHP_EOL;

        echo "No sandbox payment was created." . PHP_EOL;

        echo "Failures: " . $failures . PHP_EOL;

        exit(0);
    }

    // Unique sandbox merchant order ID.
    $merchantOrderId =
        'RB-TEST-'
        . gmdate('YmdHis')
        . '-'
        . strtoupper(bin2hex(random_bytes(8)));

    // INR 1 = 100 paise.
    $amountMinor = 100;

    echo PHP_EOL;

    echo "Creating INR 1 sandbox payment..." . PHP_EOL;

    // Print merchant ID before sending the request.
    // This allows status reconciliation if a timeout occurs.
    echo "Merchant Order ID: "
        . $merchantOrderId
        . PHP_EOL;

    $payment = rb84_phonepe_create_payment(
        $merchantOrderId,
        $amountMinor
    );

    rb84_api_test(
        'PhonePe payment created',
        true
    );

    rb84_api_test(
        'Gateway order ID received',
        !empty($payment['gateway_order_id'])
    );

    rb84_api_test(
        'Checkout redirect URL received',
        !empty($payment['redirect_url'])
    );

    echo PHP_EOL;

    echo "Gateway Order ID: "
        . $payment['gateway_order_id']
        . PHP_EOL;

    echo "Payment State: "
        . $payment['state']
        . PHP_EOL;

    echo "Amount: INR "
        . number_format($amountMinor / 100, 2)
        . PHP_EOL;

    echo "Checkout URL: [HIDDEN FOR SECURITY]"
        . PHP_EOL;

    // Verify the newly created order through PhonePe.
    $status = rb84_phonepe_order_status(
        $merchantOrderId
    );

    rb84_api_test(
        'Order status API connection',
        true
    );

    rb84_api_test(
        'Gateway order ID matches',

        $status['gateway_order_id']
            === $payment['gateway_order_id']
    );

    rb84_api_test(
        'Provider amount matches',

        $status['amount_minor']
            === $amountMinor
    );

    echo "Verified Provider State: "
        . $status['state']
        . PHP_EOL;

} catch (Throwable $e) {

    $failures++;

    // Do not print raw API responses or credentials.
    echo "FAIL API test stopped." . PHP_EOL;

    if (
        $e instanceof DomainException ||
        $e instanceof RuntimeException
    ) {

        echo $e->getMessage() . PHP_EOL;
    }

    echo "Do not blindly retry payment creation." . PHP_EOL;
}

echo "----------------------------------------" . PHP_EOL;

echo "Failures: " . $failures . PHP_EOL;

if ($failures === 0) {

    echo "PHONEPE CREATE PAYMENT TEST SUCCESSFUL"
        . PHP_EOL;

} else {

    echo "PHONEPE CREATE PAYMENT TEST FAILED"
        . PHP_EOL;
}

exit($failures === 0 ? 0 : 1);
