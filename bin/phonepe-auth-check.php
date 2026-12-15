<?php

declare(strict_types=1);

/* =========================================================
   MY RUBANI - PHONEPE AUTHENTICATION TEST
   CLI ONLY
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/phonepe.php';

echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PHONEPE SANDBOX TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

try {

    // Step 1: Validate configuration.
    rb84_phonepe_config();

    echo "PASS PhonePe configuration" . PHP_EOL;

    // Step 2: Authenticate with PhonePe.
    $result = rb84_phonepe_authenticate();

    echo "PASS PhonePe API connection" . PHP_EOL;

    echo "PASS Access token generated" . PHP_EOL;

    echo "HTTP Status: "
        . $result['http_code']
        . PHP_EOL;

    echo "Token Type: "
        . $result['token_type']
        . PHP_EOL;

    echo "Token Expiry (UTC): "
        . gmdate('Y-m-d H:i:s', $result['expires_at'])
        . PHP_EOL;

    echo "Access Token: [HIDDEN FOR SECURITY]"
        . PHP_EOL;

    unset($result);

    echo "----------------------------------------"
        . PHP_EOL;

    echo "Failures: 0" . PHP_EOL;

    echo "PHONEPE AUTHENTICATION SUCCESSFUL"
        . PHP_EOL;

    exit(0);

} catch (Throwable $e) {

    echo "FAIL PhonePe authentication" . PHP_EOL;

    echo "Reason: "
        . $e->getMessage()
        . PHP_EOL;

    echo "Failures: 1" . PHP_EOL;

    exit(1);
}