<?php

declare(strict_types=1);

/* =========================================================
   MY RUBANI - PHONEPE TOKEN CACHE TEST
   CLI ONLY
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';

require_once dirname(__DIR__)
    . '/functions/payments/phonepe-token.php';


function rb84_test_assert(
    bool $condition,
    string $message
): void {
    if (!$condition) {
        throw new RuntimeException($message);
    }

    echo 'PASS ' . $message . PHP_EOL;
}


echo PHP_EOL;

echo "========================================" . PHP_EOL;
echo " MY RUBANI - PHONEPE TOKEN CACHE TEST" . PHP_EOL;
echo "========================================" . PHP_EOL;

try {

    // Test 1: Configuration.
    rb84_phonepe_config();

    echo "PASS PhonePe configuration" . PHP_EOL;


    // Test 2: Encryption round-trip.
    $sample = ['test' => 'encryption-check'];

    $encrypted = rb84_token_encrypt($sample);

    rb84_test_assert(
        rb84_token_decrypt($encrypted) === $sample,
        'AES-256-GCM encryption'
    );


    // Test 3: Generate fresh token.
    $first = rb84_phonepe_get_token(true);

    rb84_test_assert(
        $first['source'] === 'api',
        'Fresh token generated'
    );


    // Test 4: Cache file exists.
    $file = rb84_token_directory() . '/token.enc';

    rb84_test_assert(
        is_file($file),
        'Encrypted cache file created'
    );


    // Test 5: Token is not stored as plain text.
    $raw = file_get_contents($file);

    rb84_test_assert(
        is_string($raw)
        && !str_contains($raw, $first['access_token']),
        'Access token is not stored in plain text'
    );


    // Test 6: Reuse cached token.
    $second = rb84_phonepe_get_token();

    rb84_test_assert(
        $second['source'] === 'cache',
        'Cached token reused'
    );


    // Test 7: Both tokens must match.
    rb84_test_assert(
        hash_equals(
            $first['access_token'],
            $second['access_token']
        ),
        'Cached token matches original token'
    );


    // Test 8: Expired token rejection.
    $expired = $second;

    $expired['expires_at'] = time() - 10;

    rb84_test_assert(
        !rb84_token_valid($expired),
        'Expired token rejected'
    );


    // Test 9: Early refresh protection.
    $expiring = $second;

    $expiring['expires_at'] = time() + 30;

    rb84_test_assert(
        !rb84_token_valid($expiring),
        'Early refresh threshold verified'
    );


    // Test 10: Modified encrypted cache rejection.
    $payload = json_decode(
        $encrypted,
        true,
        512,
        JSON_THROW_ON_ERROR
    );

    $tag = base64_decode($payload['tag'], true);

    $tag[0] = chr(ord($tag[0]) ^ 1);

    $payload['tag'] = base64_encode($tag);

    rb84_test_assert(
        rb84_token_decrypt(
            json_encode($payload, JSON_THROW_ON_ERROR)
        ) === null,
        'Modified encrypted data rejected'
    );


    echo "----------------------------------------" . PHP_EOL;

    echo "Token Source: "
        . $second['source']
        . PHP_EOL;

    echo "Token Type: "
        . $second['token_type']
        . PHP_EOL;

    echo "Token Expiry (UTC): "
        . gmdate('Y-m-d H:i:s', $second['expires_at'])
        . PHP_EOL;

    echo "Access Token: [HIDDEN FOR SECURITY]"
        . PHP_EOL;

    echo "Failures: 0" . PHP_EOL;

    echo "PHONEPE TOKEN CACHE TEST SUCCESSFUL"
        . PHP_EOL;

    exit(0);

} catch (Throwable $e) {

    echo "FAIL PhonePe token cache" . PHP_EOL;

    echo "Reason: "
        . $e->getMessage()
        . PHP_EOL;

    echo "Failures: 1" . PHP_EOL;

    exit(1);
}