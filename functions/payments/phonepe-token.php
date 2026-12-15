<?php

declare(strict_types=1);

require_once __DIR__ . '/phonepe.php';

/* =========================================================
   MY RUBANI - PHONEPE TOKEN MANAGEMENT
   Part 08.4.2 - Secure Token Cache
   Part 08.4.3 - Automatic Token Refresh
   ========================================================= */


/**
 * Private token storage directory.
 */
function rb84_token_directory(): string
{
    $directory = dirname(__DIR__, 2)
        . '/storage/private/phonepe';

    if (!is_dir($directory)) {
        throw new RuntimeException(
            'PhonePe private storage directory is missing.'
        );
    }

    if (!is_writable($directory)) {
        throw new RuntimeException(
            'PhonePe private storage is not writable.'
        );
    }

    return $directory;
}


/**
 * Generate a dedicated encryption key using APP_KEY.
 * Changing PhonePe credentials invalidates the old cache.
 */
function rb84_token_key(): string
{
    $appKey = (string) env('APP_KEY', '');

    if (strlen($appKey) < 32) {
        throw new RuntimeException(
            'A strong APP_KEY is required.'
        );
    }

    $config = rb84_phonepe_config();

    $context = json_encode([
        $config['base_url'],
        $config['client_id'],
        $config['client_secret'],
        $config['client_version'],
    ], JSON_THROW_ON_ERROR);

    return hash_hkdf(
        'sha256',
        $appKey,
        32,
        'my-rubani-phonepe-token-v1',
        hash('sha256', $context, true)
    );
}


/**
 * Encrypt token data using AES-256-GCM.
 */
function rb84_token_encrypt(array $data): string
{
    $key = rb84_token_key();

    $iv = random_bytes(12);

    $tag = '';

    $plaintext = json_encode(
        $data,
        JSON_THROW_ON_ERROR
    );

    $encrypted = openssl_encrypt(
        $plaintext,
        'aes-256-gcm',
        $key,
        OPENSSL_RAW_DATA,
        $iv,
        $tag,
        'rubani-phonepe-token-v1',
        16
    );

    if ($encrypted === false) {
        throw new RuntimeException(
            'Token encryption failed.'
        );
    }

    return json_encode([
        'version' => 1,
        'iv' => base64_encode($iv),
        'tag' => base64_encode($tag),
        'data' => base64_encode($encrypted),
    ], JSON_THROW_ON_ERROR);
}


/**
 * Decrypt cached token.
 * Invalid or modified cache is rejected.
 */
function rb84_token_decrypt(string $content): ?array
{
    try {
        $payload = json_decode(
            $content,
            true,
            512,
            JSON_THROW_ON_ERROR
        );

        if (
            !is_array($payload) ||
            ($payload['version'] ?? null) !== 1
        ) {
            return null;
        }

        foreach (['iv', 'tag', 'data'] as $field) {
            if (
                !isset($payload[$field]) ||
                !is_string($payload[$field])
            ) {
                return null;
            }
        }

        $iv = base64_decode($payload['iv'], true);
        $tag = base64_decode($payload['tag'], true);
        $data = base64_decode($payload['data'], true);

        if (
            $iv === false ||
            $tag === false ||
            $data === false ||
            strlen($iv) !== 12 ||
            strlen($tag) !== 16
        ) {
            return null;
        }

        $plaintext = openssl_decrypt(
            $data,
            'aes-256-gcm',
            rb84_token_key(),
            OPENSSL_RAW_DATA,
            $iv,
            $tag,
            'rubani-phonepe-token-v1'
        );

        if ($plaintext === false) {
            return null;
        }

        $result = json_decode(
            $plaintext,
            true,
            512,
            JSON_THROW_ON_ERROR
        );

        return is_array($result) ? $result : null;

    } catch (Throwable $e) {
        return null;
    }
}


/**
 * Check token validity.
 * Refresh 60 seconds before expiration.
 */
function rb84_token_valid(?array $token): bool
{
    if (!$token) {
        return false;
    }

    return
        isset(
            $token['access_token'],
            $token['expires_at'],
            $token['token_type']
        )
        && is_string($token['access_token'])
        && trim($token['access_token']) !== ''
        && is_int($token['expires_at'])
        && $token['expires_at'] > (time() + 60)
        && $token['token_type'] === 'O-Bearer';
}


/**
 * Read encrypted token from private storage.
 */
function rb84_token_read(): ?array
{
    $file = rb84_token_directory() . '/token.enc';

    if (!is_file($file)) {
        return null;
    }

    $size = filesize($file);

    if ($size === false || $size > 65536) {
        return null;
    }

    $content = file_get_contents($file);

    if ($content === false || $content === '') {
        return null;
    }

    return rb84_token_decrypt($content);
}


/**
 * Save encrypted token.
 * Must be called while holding the token lock.
 */
function rb84_token_write(array $token): void
{
    $directory = rb84_token_directory();

    $file = $directory . '/token.enc';

    $encrypted = rb84_token_encrypt($token);

    $temporary = tempnam($directory, 'token_');

    if ($temporary === false) {
        throw new RuntimeException(
            'Unable to create token cache.'
        );
    }

    try {
        $written = file_put_contents(
            $temporary,
            $encrypted,
            LOCK_EX
        );

        if ($written !== strlen($encrypted)) {
            throw new RuntimeException(
                'Unable to write token cache.'
            );
        }

        if (DIRECTORY_SEPARATOR !== '\\') {
            if (!chmod($temporary, 0600)) {
                throw new RuntimeException(
                    'Unable to secure token permissions.'
                );
            }
        }

        if (!rename($temporary, $file)) {
            throw new RuntimeException(
                'Unable to replace token cache.'
            );
        }

    } finally {
        if (is_file($temporary)) {
            unlink($temporary);
        }
    }
}


/**
 * Get a valid access token.
 *
 * Reuses cached tokens whenever possible.
 * Concurrent requests are serialized using flock().
 */
function rb84_phonepe_get_token(
    bool $forceRefresh = false
): array {
    rb84_phonepe_config();

    $directory = rb84_token_directory();

    $lockFile = $directory . '/token.lock';

    $lock = fopen($lockFile, 'c+');

    if ($lock === false) {
        throw new RuntimeException(
            'Unable to open token lock.'
        );
    }

    try {
        // Prevent concurrent token generation.
        $deadline = microtime(true) + 35;

        while (!flock($lock, LOCK_EX | LOCK_NB)) {

            if (microtime(true) >= $deadline) {
                throw new RuntimeException(
                    'Token lock timeout.'
                );
            }

            usleep(100000);
        }

        // Read cache only after acquiring lock.
        if (!$forceRefresh) {
            $cached = rb84_token_read();

            if (rb84_token_valid($cached)) {
                $cached['source'] = 'cache';

                return $cached;
            }
        }

        // Generate fresh PhonePe token.
        $token = rb84_phonepe_authenticate();

        if (!rb84_token_valid($token)) {
            throw new RuntimeException(
                'Received token has insufficient validity.'
            );
        }

        // Store only required token information.
        $cache = [
            'access_token' => $token['access_token'],
            'expires_at' => $token['expires_at'],
            'token_type' => $token['token_type'],
        ];

        rb84_token_write($cache);

        $cache['source'] = 'api';

        return $cache;

    } finally {
        flock($lock, LOCK_UN);
        fclose($lock);
    }
}