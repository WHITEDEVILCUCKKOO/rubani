<?php

declare(strict_types=1);

require_once __DIR__ . '/phonepe-token.php';
require_once dirname(__DIR__, 2) . '/config/payment.php';

/* =========================================================
   MY RUBANI - PHONEPE API SERVICE
   Part 08.4.4 - Standard Checkout V2
   Environment: Local Sandbox Only
   ========================================================= */


/**
 * Send an authenticated request to PhonePe.
 *
 * Security:
 * - HTTPS only
 * - SSL verification enabled
 * - No automatic redirects
 * - No credentials in error messages
 * - No automatic retry of payment creation
 */
function rb84_phonepe_request(
    string $method,
    string $endpoint,
    ?array $payload = null
): array {

    $config = rb84_phonepe_config();

    $method = strtoupper($method);

    // Allow only supported API endpoints.
    $allowed =
        (
            $method === 'POST' &&
            $endpoint === '/checkout/v2/pay'
        )
        ||
        (
            $method === 'GET' &&
            preg_match(
                '~^/checkout/v2/order/[A-Za-z0-9_-]{1,63}/status$~D',
                $endpoint
            )
        );

    if (!$allowed) {
        throw new DomainException(
            'Unsupported PhonePe API endpoint.'
        );
    }

    // GET requests must not contain a body.
    if ($method === 'GET' && $payload !== null) {
        throw new DomainException(
            'Invalid PhonePe request body.'
        );
    }

    // Only read-only requests can retry after HTTP 401.
    $maxAttempts = $method === 'GET' ? 2 : 1;

    for ($attempt = 0; $attempt < $maxAttempts; $attempt++) {

        // Get cached token or refresh if required.
        $token = rb84_phonepe_get_token($attempt > 0);

        $accessToken = $token['access_token'];

        // Prevent invalid HTTP authorization headers.
        if (preg_match('/[\x00-\x20\x7f]/', $accessToken)) {
            throw new RuntimeException(
                'Invalid authorization token.'
            );
        }

        $url = $config['base_url'] . $endpoint;

        $curl = curl_init($url);

        if ($curl === false) {
            throw new RuntimeException(
                'Unable to initialize PhonePe request.'
            );
        }

        try {

            $options = [
                CURLOPT_CUSTOMREQUEST => $method,

                CURLOPT_RETURNTRANSFER => true,

                CURLOPT_HTTPHEADER => [
                    'Authorization: O-Bearer ' . $accessToken,
                    'Content-Type: application/json',
                    'Accept: application/json',
                ],

                CURLOPT_CONNECTTIMEOUT =>
                $config['connect_timeout'],

                CURLOPT_TIMEOUT =>
                $config['request_timeout'],

                CURLOPT_SSL_VERIFYPEER => true,

                CURLOPT_SSL_VERIFYHOST => 2,

                CURLOPT_FOLLOWLOCATION => false,

                CURLOPT_PROTOCOLS => CURLPROTO_HTTPS,
            ];

            if ($payload !== null) {

                $options[CURLOPT_POSTFIELDS] = json_encode(
                    $payload,
                    JSON_THROW_ON_ERROR
                );
            }

            if (!curl_setopt_array($curl, $options)) {
                throw new RuntimeException(
                    'Unable to configure PhonePe request.'
                );
            }

            $response = curl_exec($curl);

            $httpCode = (int) curl_getinfo(
                $curl,
                CURLINFO_HTTP_CODE
            );

            $curlError = curl_errno($curl);
        } finally {

            curl_close($curl);
        }

        // Never blindly retry a failed payment creation.
        if ($response === false) {

            throw new RuntimeException(
                'PhonePe connection failed. cURL error: '
                    . $curlError
                    . '. Verify order status before retrying.'
            );
        }

        // Refresh authorization once for read-only requests.
        if (
            $httpCode === 401 &&
            $method === 'GET' &&
            $attempt === 0
        ) {
            continue;
        }

        if ($httpCode < 200 || $httpCode >= 300) {

            throw new RuntimeException(
                'PhonePe request failed. HTTP status: '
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

        if (!is_array($data)) {

            throw new RuntimeException(
                'Unexpected PhonePe response.'
            );
        }

        return $data;
    }

    throw new RuntimeException(
        'PhonePe authorization failed.'
    );
}


/* =========================================================
   VALIDATE MERCHANT ORDER ID
   ========================================================= */

function rb84_phonepe_validate_order_id(
    string $merchantOrderId
): void {

    if (!preg_match(
        '/^[A-Za-z0-9_-]{1,63}$/D',
        $merchantOrderId
    )) {

        throw new DomainException(
            'Invalid merchant order ID.'
        );
    }
}


/* =========================================================
   VALIDATE SANDBOX PAYMENT REDIRECT URL
   ========================================================= */

function rb84_phonepe_validate_redirect(
    string $url
): bool {

    if (
        !filter_var($url, FILTER_VALIDATE_URL) ||
        preg_match('/[\x00-\x20\x7f\\\\]/', $url)
    ) {
        return false;
    }

    $parts = parse_url($url);

    if ($parts === false) {
        return false;
    }

    $host = strtolower($parts['host'] ?? '');

    // Explicit sandbox checkout host allowlist.
    $allowedHosts = [
        'mercury-uat.phonepe.com',
    ];

    return ($parts['scheme'] ?? '') === 'https'
        && in_array($host, $allowedHosts, true)
        && !isset($parts['user'])
        && !isset($parts['pass'])
        && (
            !isset($parts['port']) ||
            $parts['port'] === 443
        );
}


/* =========================================================
   VALIDATE MERCHANT RETURN URL
   ========================================================= */

function rb84_phonepe_return_url(): string
{

    $url = trim(
        (string) env('PHONEPE_REDIRECT_URL', '')
    );

    if (
        !filter_var($url, FILTER_VALIDATE_URL) ||
        preg_match('/[\x00-\x20\x7f\\\\]/', $url)
    ) {

        throw new DomainException(
            'Invalid PhonePe return URL configuration.'
        );
    }

    $parts = parse_url($url);

    if (
        $parts === false ||
        isset($parts['user']) ||
        isset($parts['pass']) ||
        isset($parts['fragment'])
    ) {

        throw new DomainException(
            'Invalid PhonePe return URL.'
        );
    }

    // Local development return addresses only.
    $allowedHosts = [
        'rubani.local',
        'localhost',
        '127.0.0.1',
    ];

    if (
        !in_array(
            strtolower($parts['host'] ?? ''),
            $allowedHosts,
            true
        )
        ||
        !in_array(
            $parts['scheme'] ?? '',
            ['http', 'https'],
            true
        )
    ) {

        throw new DomainException(
            'Only local return URLs are allowed.'
        );
    }

    return $url;
}


/* =========================================================
   CREATE PHONEPE PAYMENT
   ========================================================= */

function rb84_phonepe_create_payment(
    string $merchantOrderId,
    int $amountMinor,
    string $currency = 'INR'
): array {

    // Only CLI or local browser sandbox requests.
    if (
        PHP_SAPI !== 'cli' &&
        (
            env('APP_ENV') !== 'local' ||
            env('PAYMENT_MODE') !== 'test' ||
            env('PHONEPE_ENV') !== 'sandbox' ||
            !in_array(
                $_SERVER['REMOTE_ADDR'] ?? '',
                ['127.0.0.1', '::1'],
                true
            )
        )
    ) {
        throw new DomainException(
            'Browser payments are restricted to local sandbox testing.'
        );
    }

    $config = rb81_config();

    if (
        PHP_SAPI !== 'cli' &&
        (
            !$config['enabled'] ||
            $config['gateway'] !== 'phonepe'
        )
    ) {
        throw new DomainException(
            'Browser payments are disabled.'
        );
    }


    rb84_phonepe_config();

    rb84_phonepe_validate_order_id(
        $merchantOrderId
    );

    // PhonePe amount is supplied in integer paise.
    if ($amountMinor < 100) {

        throw new DomainException(
            'Minimum test payment amount is INR 1.'
        );
    }

    if ($currency !== 'INR') {

        throw new DomainException(
            'Unsupported payment currency.'
        );
    }

    $redirectUrl = rb84_phonepe_return_url();

    $payload = [

        'merchantOrderId' => $merchantOrderId,

        'amount' => $amountMinor,

        // Payment session validity in seconds.
        'expireAfter' => 1800,

        'paymentFlow' => [

            'type' => 'PG_CHECKOUT',

            'message' => 'My Rubani Course Payment',

            'merchantUrls' => [

                'redirectUrl' => $redirectUrl,
            ],
        ],
    ];

    $response = rb84_phonepe_request(
        'POST',
        '/checkout/v2/pay',
        $payload
    );

    // Validate the provider order identifier.
    if (
        !isset($response['orderId']) ||
        !is_string($response['orderId']) ||
        trim($response['orderId']) === ''
    ) {

        throw new RuntimeException(
            'PhonePe order ID was not received.'
        );
    }

    if (($response['state'] ?? '') !== 'PENDING') {

        throw new RuntimeException(
            'Unexpected PhonePe payment creation state.'
        );
    }

    // Never redirect to an untrusted external URL.
    if (
        !isset($response['redirectUrl']) ||
        !is_string($response['redirectUrl']) ||
        !rb84_phonepe_validate_redirect(
            $response['redirectUrl']
        )
    ) {

        throw new RuntimeException(
            'Untrusted PhonePe checkout URL.'
        );
    }

    return [

        'merchant_order_id' => $merchantOrderId,

        'gateway_order_id' => $response['orderId'],

        'amount_minor' => $amountMinor,

        'currency' => $currency,

        'state' => $response['state'],

        'redirect_url' => $response['redirectUrl'],

        'expires_at' => $response['expireAt'] ?? null,
    ];
}


/* =========================================================
   FETCH PHONEPE ORDER STATUS

   This function only retrieves provider information.
   It does not mark orders paid or grant course access.
   ========================================================= */

function rb84_phonepe_order_status(
    string $merchantOrderId
): array {

    rb84_phonepe_validate_order_id(
        $merchantOrderId
    );

    $response = rb84_phonepe_request(
        'GET',
        '/checkout/v2/order/'
            . rawurlencode($merchantOrderId)
            . '/status'
    );

    $state = $response['state'] ?? '';

    if (!in_array(
        $state,
        ['PENDING', 'COMPLETED', 'FAILED'],
        true
    )) {

        throw new RuntimeException(
            'Unexpected PhonePe order state.'
        );
    }

    if (
        !isset($response['orderId']) ||
        !is_string($response['orderId']) ||
        trim($response['orderId']) === '' ||
        !isset($response['amount']) ||
        !is_int($response['amount']) ||
        $response['amount'] <= 0
    ) {

        throw new RuntimeException(
            'Invalid PhonePe order status response.'
        );
    }

    return [

        'merchant_order_id' => $merchantOrderId,

        'gateway_order_id' => $response['orderId'],

        'state' => $state,

        'amount_minor' => $response['amount'],

        'expires_at' => $response['expireAt'] ?? null,
    ];
}
