<?php
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/permissions.php';
try {
    $result = rb79_sync();
    echo 'Registry entries: '.$result['registered'].PHP_EOL;
    echo 'New permissions: '.count($result['added']).PHP_EOL;
    foreach ($result['added'] as $code) echo ' + '.$code.PHP_EOL;
    echo 'Existing grants unchanged.'.PHP_EOL;
} catch (Throwable $e) { error_log($e->getMessage()); fwrite(STDERR,"Permission sync failed. Check PHP log.\n"); exit(1); }
