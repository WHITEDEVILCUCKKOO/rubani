<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PAYMENT ATTEMPT VALIDATION TEST

   No payment creation.
   No database inserts.
   No external API calls.
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__)
    . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/payment-attempt.php';

require_once dirname(__DIR__)
    . '/functions/payments/phonepe-api.php';


echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PAYMENT ATTEMPT TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

$failures = 0;


/**
 * Print test results.
 */
function rb845_attempt_test(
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
 * Check whether invalid input is rejected.
 */
function rb845_attempt_rejected(
    callable $callback
): bool {

    try {

        $callback();

        return false;

    } catch (DomainException $e) {

        return true;
    }
}


try {

    $config = rb81_config();

    rb845_attempt_test(
        'Payment master switch disabled',
        $config['enabled'] === false
    );


    /* ---------------------------------------------
       Merchant transaction ID tests
       --------------------------------------------- */

    $id = rb845_merchant_id(1);

    rb845_attempt_test(
        'Merchant transaction ID generated',
        str_starts_with($id, 'RB-PAY-1-')
    );

    rb84_phonepe_validate_order_id($id);

    rb845_attempt_test(
        'Merchant transaction ID format valid',
        true
    );

    rb845_attempt_test(
        'Merchant transaction ID length valid',
        strlen($id) <= 63
    );

    $ids = [];

    for ($i = 0; $i < 1000; $i++) {
        $ids[] = rb845_merchant_id(1);
    }

    rb845_attempt_test(
        '1000 generated transaction IDs are unique',
        count(array_unique($ids)) === 1000
    );

    rb845_attempt_test(
        'Invalid order ID rejected',

        rb845_attempt_rejected(
            fn() => rb845_merchant_id(0)
        )
    );


    /* ---------------------------------------------
       Database order validation tests
       --------------------------------------------- */

    $validOrder = [
        'status' => 'pending',
        'currency' => 'INR',
        'total_minor' => 49900
    ];

    rb845_validate_order($validOrder);

    rb845_attempt_test(
        'Valid pending order accepted',
        true
    );

    rb845_attempt_test(
        'Paid order rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['status' => 'paid']
                )
            )
        )
    );

    rb845_attempt_test(
        'Cancelled order rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['status' => 'cancelled']
                )
            )
        )
    );

    rb845_attempt_test(
        'Invalid currency rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['currency' => 'USD']
                )
            )
        )
    );

    rb845_attempt_test(
        'Zero payment amount rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['total_minor' => 0]
                )
            )
        )
    );

    rb845_attempt_test(
        'Negative payment amount rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['total_minor' => -100]
                )
            )
        )
    );

    rb845_attempt_test(
        'Fractional payment amount rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['total_minor' => '100.50']
                )
            )
        )
    );

    rb845_attempt_test(
        'Below minimum payment amount rejected',

        rb845_attempt_rejected(
            fn() => rb845_validate_order(
                array_replace(
                    $validOrder,
                    ['total_minor' => 99]
                )
            )
        )
    );


    /* ---------------------------------------------
       Disabled payment security test

       Never attempt reservation if the master
       payment switch is enabled during this test.
       --------------------------------------------- */

    if ($config['enabled'] === false) {

        $blocked = false;

        try {

            rb845_reserve_attempt(1, 1);

        } catch (DomainException $e) {

            $blocked =
                $e->getMessage() ===
                'Payments are disabled.';
        }

        rb845_attempt_test(
            'Disabled payment reservation blocked',
            $blocked
        );

    } else {

        rb845_attempt_test(
            'Unsafe reservation test skipped',
            false
        );
    }

} catch (Throwable $e) {

    $failures++;

    echo "FAIL Unexpected payment attempt error."
        . PHP_EOL;
}

echo "----------------------------------------" . PHP_EOL;
echo "No payment attempts were created." . PHP_EOL;
echo "No external API calls were made." . PHP_EOL;
echo "Failures: " . $failures . PHP_EOL;

if ($failures === 0) {

    echo "PAYMENT ATTEMPT TEST SUCCESSFUL"
        . PHP_EOL;

} else {

    echo "PAYMENT ATTEMPT TEST FAILED"
        . PHP_EOL;
}

exit($failures === 0 ? 0 : 1);
