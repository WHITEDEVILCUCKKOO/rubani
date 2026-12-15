<?php
declare(strict_types=1);
// Environment is the master switch. No credentials are stored here.
function rb81_config(): array {
    $enabled = env('PAYMENT_ENABLED', 'false');
    $gateway = env('PAYMENT_GATEWAY', 'mock');
    $mode = env('PAYMENT_MODE', 'test');
    if (!in_array($enabled, ['true','false'], true) || !in_array($gateway,['mock','phonepe'],true) || !in_array($mode,['test','live'],true) || env('PAYMENT_CURRENCY','INR') !== 'INR' || env('PAYMENT_LOCK_SECONDS','1800') !== '1800') {
        throw new RuntimeException('Invalid payment configuration');
    }
    return ['enabled'=>$enabled==='true','gateway'=>$gateway,'mode'=>$mode,'currency'=>'INR','lock_seconds'=>1800];
}
