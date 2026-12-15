<?php

declare(strict_types=1);

/* =========================================================
   MY RUBANI - PHONEPE PAYMENT SERVICE
   Part 08.4.1 - Sandbox Authentication
   ========================================================= */

/**
 * Read and validate PhonePe sandbox configuration.
 */
function rb84_phonepe_config(): array
{
    if (env('PHONEPE_ENABLED', 'false') !== 'true') {
        throw new RuntimeException('PhonePe is disabled.');
    }

    // Only local sandbox testing is allowed in this step.
    if (
        env('APP_ENV') !== 'local' ||
        env('PAYMENT_MODE', 'test') !== 'test' ||
        env('PHONEPE_ENV', 'sandbox') !== 'sandbox'
    ) {
        throw new RuntimeException(
            'Only local PhonePe sandbox testing is allowed.'
        );
    }

    $config = [
        'base_url' => rtrim(
            (string) env('PHONEPE_BASE_URL', ''),
            '/'
        ),

        'client_id' => trim(
            (string) env('PHONEPE_CLIENT_ID', '')
        ),

        'client_secret' => (string) env(
            'PHONEPE_CLIENT_SECRET',
            ''
        ),

        'client_version' => trim(
            (string) env('PHONEPE_CLIENT_VERSION', '')
        ),

        'connect_timeout' => (int) env(
            'PHONEPE_CONNECT_TIMEOUT',
            '10'
        ),

        'request_timeout' => (int) env(
            'PHONEPE_REQUEST_TIMEOUT',
            '30'
        ),
    ];

    // Prevent accidental production requests.
    if (
        $config['base_url'] !==
        'https://api-preprod.phonepe.com/apis/pg-sandbox'
    ) {
        throw new RuntimeException(
            'Invalid PhonePe sandbox URL.'
        );
    }

    // Validate required credentials.
    foreach (
        ['client_id', 'client_secret', 'client_version']
        as $key
    ) {
        if (trim($config[$key]) === '') {
            throw new RuntimeException(
                'Missing PhonePe configuration: ' . $key
            );
        }
    }

    if (!ctype_digit($config['client_version'])) {
        throw new RuntimeException(
            'Invalid PhonePe client version.'
        );
    }

    if (
        $config['connect_timeout'] < 1 ||
        $config['connect_timeout'] > 30 ||
        $config['request_timeout'] < $config['connect_timeout'] ||
        $config['request_timeout'] > 120
    ) {
        throw new RuntimeException(
            'Invalid PhonePe timeout configuration.'
        );
    }

    return $config;
}


/* =========================================================
   GENERATE PHONEPE AUTHORIZATION TOKEN
   ========================================================= */

function rb84_phonepe_authenticate(): array
{
    $config = rb84_phonepe_config();

    if (!function_exists('curl_init')) {
        throw new RuntimeException(
            'PHP cURL extension is unavailable.'
        );
    }

    $url = $config['base_url'] . '/v1/oauth/token';

    // PhonePe expects form-urlencoded data.
    $payload = http_build_query([
        'client_id' => $config['client_id'],
        'client_version' => $config['client_version'],
        'client_secret' => $config['client_secret'],
        'grant_type' => 'client_credentials',
    ]);

    $curl = curl_init($url);

    if ($curl === false) {
        throw new RuntimeException(
            'Unable to initialize PhonePe connection.'
        );
    }

    try {
        curl_setopt_array($curl, [
            CURLOPT_POST => true,

            CURLOPT_POSTFIELDS => $payload,

            CURLOPT_RETURNTRANSFER => true,

            CURLOPT_HTTPHEADER => [
                'Content-Type: application/x-www-form-urlencoded',
                'Accept: application/json',
            ],

            CURLOPT_CONNECTTIMEOUT =>
                $config['connect_timeout'],

            CURLOPT_TIMEOUT =>
                $config['request_timeout'],

            // Never disable SSL verification.
            CURLOPT_SSL_VERIFYPEER => true,

            CURLOPT_SSL_VERIFYHOST => 2,

            CURLOPT_FOLLOWLOCATION => false,

            CURLOPT_PROTOCOLS => CURLPROTO_HTTPS,
        ]);

        $response = curl_exec($curl);

        $httpCode = (int) curl_getinfo(
            $curl,
            CURLINFO_HTTP_CODE
        );

        $curlErrorNumber = curl_errno($curl);

    } finally {
        curl_close($curl);
    }

    // Network or SSL failure.
    if ($response === false) {
        throw new RuntimeException(
            'PhonePe connection failed. cURL error: '
            . $curlErrorNumber
        );
    }

    // Never print the raw response or credentials.
    if ($httpCode < 200 || $httpCode >= 300) {
        throw new RuntimeException(
            'PhonePe authentication failed. HTTP status: '
            . $httpCode
        );
    }

    try {
        $data = json_decode(
            $response,
            true,
            512,
            JSON_THROW_ON_ERROR
        );
    } catch (JsonException $e) {
        throw new RuntimeException(
            'Invalid JSON response from PhonePe.'
        );
    }

    if (
        !is_array($data) ||
        !isset($data['access_token']) ||
        !is_string($data['access_token']) ||
        trim($data['access_token']) === ''
    ) {
        throw new RuntimeException(
            'PhonePe access token was not received.'
        );
    }

    $expiresAt = (int) ($data['expires_at'] ?? 0);

    if ($expiresAt <= time()) {
        throw new RuntimeException(
            'Invalid PhonePe token expiry.'
        );
    }

    if (($data['token_type'] ?? '') !== 'O-Bearer') {
        throw new RuntimeException(
            'Unexpected PhonePe token type.'
        );
    }

    return [
        'access_token' => $data['access_token'],
        'expires_at' => $expiresAt,
        'token_type' => $data['token_type'],
        'http_code' => $httpCode,
    ];
}