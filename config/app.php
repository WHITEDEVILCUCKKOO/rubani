    <?php
// Read only environment configuration; secrets are not stored in source code.
function env(string $key,string $default=''): string {return $_ENV[$key] ?? $default;}
function app_key(): string {$key=hex2bin(env('APP_KEY')); if ($key===false || strlen($key)!==32) throw new RuntimeException('Generate a 32-byte APP_KEY'); return $key;}
date_default_timezone_set('UTC');
