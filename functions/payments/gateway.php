<?php
declare(strict_types=1);
require_once dirname(__DIR__,2).'/config/payment.php';
// Future adapters must return a verified provider result, never trust browser status.
interface RubaniPaymentGateway {
    public function initiate(string $merchantId, int $amountMinor, string $currency): array;
    public function verify(string $merchantId): array;
}
// Foundation intentionally cannot initiate payments until an adapter is implemented.
function rb81_gateway(): RubaniPaymentGateway {
    $c=rb81_config();
    if (!$c['enabled']) throw new DomainException('Payments are disabled');
    if ($c['gateway']==='mock' && (env('APP_ENV')!=='local' || $c['mode']!=='test' || (PHP_SAPI!=='cli' && !in_array($_SERVER['REMOTE_ADDR']??'', ['127.0.0.1','::1'],true)))) {
        throw new DomainException('Mock payments are restricted to local testing');
    }
    throw new DomainException('Payment adapter not installed');
}
