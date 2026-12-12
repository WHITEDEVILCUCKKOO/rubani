<?php

declare(strict_types=1);
// Central bootstrap: load configuration before opening a database connection.
ini_set('display_errors', '0');
ini_set('log_errors', '1');
ini_set('error_log', dirname(__DIR__) . '/storage/logs/php.log');
require dirname(__DIR__) . '/vendor/autoload.php';
Dotenv\Dotenv::createImmutable(dirname(__DIR__))->load();
require dirname(__DIR__) . '/config/app.php';
require dirname(__DIR__) . '/functions/db.php';
require dirname(__DIR__) . '/functions/security.php';
require dirname(__DIR__) . '/functions/auth.php';
require dirname(__DIR__) . '/functions/otp.php';
require_once dirname(__DIR__) . '/functions/permissions.php';

if (PHP_SAPI !== 'cli') {
    if (env('APP_ENV') === 'production' && !str_starts_with(env('APP_URL'), 'https://')) throw new RuntimeException('HTTPS required');
    header('Content-Security-Policy: default-src \'self\'; frame-ancestors \'none\'; base-uri \'none\'; form-action \'self\'; frame-src \'self\' https://www.google.com;');
    header('X-Content-Type-Options: nosniff');
    header('Referrer-Policy: no-referrer');
    header('Cache-Control: no-store');
    if (env('APP_ENV') === 'production') header('Strict-Transport-Security: max-age=31536000');
    ini_set('session.use_strict_mode', '1');
    ini_set('session.use_only_cookies', '1');
    session_set_cookie_params(['path' => '/', 'secure' => str_starts_with(env('APP_URL'), 'https://'), 'httponly' => true, 'samesite' => 'Lax']);
    session_name('rubani_session');
    session_start();
    if (one('SELECT id FROM blocked_ips WHERE ip=? AND (expires_at IS NULL OR expires_at>UTC_TIMESTAMP())', [ip()])) {
        http_response_code(403);
        exit('Access denied');
    }
}

// Sync on authenticated Owner console visits, not on public requests.
if (PHP_SAPI !== 'cli' && basename($_SERVER['SCRIPT_FILENAME'] ?? '') === 'owner.php') {
    $rb79User = current_user();
    if ($rb79User && has_role((int)$rb79User['id'], 'owner')) {
        try { rb79_sync(); } catch (Throwable $e) { error_log('Permission sync: '.$e->getMessage()); }
    }
}
