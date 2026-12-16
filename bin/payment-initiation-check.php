<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PAYMENT INITIATION VALIDATION TEST

   No database inserts.
   No external API calls.
   No real payment creation.
   ========================================================= */

if (PHP_SAPI !== 'cli') {

    http_response_code(403);

    exit('Access denied.');
}

require_once dirname(__DIR__)
    . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/payment-initiation.php';

require_once dirname(__DIR__)
    . '/functions/payments/phonepe-api.php';


echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PAYMENT INITIATION TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

$failures = 0;


/**
 * Print test result.
 */
function rb846_test(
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


/**
 * Verify invalid responses are rejected.
 */
function rb846_rejected(
    callable $callback
): bool {

    try {

        $callback();

        return false;

    } catch (RuntimeException $e) {

        return true;
    }
}


try {

    $config = rb81_config();

    rb846_test(
        'Local environment',
        env('APP_ENV') === 'local'
    );

    rb846_test(
        'Sandbox test mode',
        $config['mode'] === 'test'
    );

    rb846_test(
        'Public payments disabled',
        $config['enabled'] === false
    );


    /* ================================================
       SAMPLE DATABASE PAYMENT RESERVATION
       ================================================ */

    $attempt = [

        'payment_id' => 1,

        'order_id' => 1,

        'merchant_txn_id' =>
            'RB-PAY-1-TEST',

        'amount_minor' => 100,

        'currency' => 'INR',

        'provider' => 'phonepe',

        'status' => 'initiating'
    ];


    /* ================================================
       SAMPLE VALID GATEWAY RESPONSE

       This is synthetic test data.
       No actual checkout URL is requested.
       ================================================ */

    $response = [

        'provider' => 'phonepe',

        'merchant_txn_id' =>
            'RB-PAY-1-TEST',

        'gateway_order_id' =>
            'OMO-TEST-123456789',

        'amount_minor' => 100,

        'currency' => 'INR',

        'status' => 'pending',

        'redirect_url' =>
            'https://mercury-uat.phonepe.com/test',

        'expires_at' => null
    ];


    rb846_validate_response(
        $attempt,
        $response
    );

    rb846_test(
        'Valid gateway response accepted',
        true
    );


    /* ================================================
       INVALID RESPONSE TEST CASES
       ================================================ */

    $cases = [

        [
            'Invalid provider rejected',
            ['provider' => 'unknown']
        ],

        [
            'Merchant transaction mismatch rejected',
            ['merchant_txn_id' => 'INVALID-ID']
        ],

        [
            'Payment amount mismatch rejected',
            ['amount_minor' => 200]
        ],

        [
            'String amount rejected',
            ['amount_minor' => '100']
        ],

        [
            'Invalid currency rejected',
            ['currency' => 'USD']
        ],

        [
            'Premature completed status rejected',
            ['status' => 'completed']
        ],

        [
            'Failed creation response rejected',
            ['status' => 'failed']
        ],

        [
            'Empty gateway order ID rejected',
            ['gateway_order_id' => '']
        ],

        [
            'Malformed gateway order ID rejected',
            ['gateway_order_id' => 'INVALID ID']
        ],

        [
            'Missing gateway order ID rejected',
            ['gateway_order_id' => null]
        ],

        [
            'Untrusted redirect URL rejected',
            [
                'redirect_url' =>
                    'https://example.com/payment'
            ]
        ],

        [
            'Insecure redirect URL rejected',
            [
                'redirect_url' =>
                    'http://mercury-uat.phonepe.com/test'
            ]
        ],

        [
            'Malicious hostname rejected',
            [
                'redirect_url' =>
                    'https://mercury-uat.phonepe.com.example.com'
            ]
        ],

        [
            'Empty redirect URL rejected',
            ['redirect_url' => '']
        ]
    ];


    foreach ($cases as $case) {

        [$name, $changes] = $case;

        $invalid = array_replace(
            $response,
            $changes
        );

        rb846_test(
            $name,

            rb846_rejected(
                fn() => rb846_validate_response(
                    $attempt,
                    $invalid
                )
            )
        );
    }


    /* ================================================
       DISABLED PAYMENT INITIATION TEST
       ================================================ */

    if ($config['enabled'] === false) {

        $blocked = false;

        try {

            rb846_initiate_payment(1, 1);

        } catch (DomainException $e) {

            $blocked =
                $e->getMessage() ===
                'Payments are disabled.';
        }

        rb846_test(
            'Disabled payment initiation blocked',
            $blocked
        );

    } else {

        rb846_test(
            'Unsafe initiation test skipped',
            false
        );
    }

} catch (Throwable $e) {

    $failures++;

    echo "FAIL Unexpected initiation test error."
        . PHP_EOL;
}

echo "----------------------------------------" . PHP_EOL;

echo "No database records modified." . PHP_EOL;
echo "No external API calls made." . PHP_EOL;

echo "Failures: " . $failures . PHP_EOL;

if ($failures === 0) {

    echo "PAYMENT INITIATION TEST SUCCESSFUL"
        . PHP_EOL;

} else {

    echo "PAYMENT INITIATION TEST FAILED"
        . PHP_EOL;
}

exit($failures === 0 ? 0 : 1);
