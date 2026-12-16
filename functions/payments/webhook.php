<?php
declare(strict_types=1);


// Local sandbox only. Never use the API client secret as webhook password.
function rb86_enabled(): bool {
    return env('PHONEPE_WEBHOOK_ENABLED','false')==='true'
        && env('APP_ENV')==='local' && env('PAYMENT_MODE')==='test'
        && env('PHONEPE_ENV')==='sandbox'
        && (PHP_SAPI==='cli'||in_array($_SERVER['REMOTE_ADDR']??'',['127.0.0.1','::1'],true));
}
function rb86_auth(string $header,string $user,string $password): bool {
    return $user!=='' && !str_contains($user,':') && strlen($password)>=32
        && preg_match('/^[a-fA-F0-9]{64}$/D',$header)===1
        && hash_equals(hash('sha256',$user.':'.$password),strtolower($header));
}
// Only extract the minimum routing information. Never store the raw payload.
function rb86_parse(string $body): array {
    if(strlen($body)>65536||$body==='')throw new DomainException('Invalid body.');
    $data=json_decode($body,true,32,JSON_THROW_ON_ERROR);
    if(!is_array($data))throw new DomainException('Invalid event.');
    $event=$data['event']??null;$p=$data['payload']??null;
    if(!is_array($p)||!in_array($event,['checkout.order.completed','checkout.order.failed'],true))throw new DomainException('Unsupported event.');
    $merchant=$p['merchantOrderId']??null;
    if(!is_string($merchant)||!preg_match('/^[A-Za-z0-9_-]{1,63}$/D',$merchant))throw new DomainException('Invalid merchant ID.');
    $state=$event==='checkout.order.completed'?'completed':'failed';
    return ['merchant'=>$merchant,'state'=>$state,'event'=>$event,'key'=>hash('sha256',$event."\n".$merchant)];
}
function rb86_process(array $event): string {
    require_once __DIR__.'/reconciliation.php';
    if(!rb86_enabled()||!rb85_verify_available())throw new RuntimeException('Webhook unavailable.');
    $p=one("SELECT p.id,p.order_id,o.user_id FROM payments p JOIN orders o ON o.id=p.order_id WHERE p.provider='phonepe' AND p.merchant_txn_id=?",[$event['merchant']]);
    if(!$p)throw new DomainException('Unknown payment.');
    $latest=rb848_existing_payment((int)$p['order_id']);
    if(!$latest||(int)$latest['id']!==(int)$p['id'])throw new RuntimeException('Manual review required.');
    $redacted=json_encode(['event'=>$event['event']],JSON_THROW_ON_ERROR);
    run("INSERT INTO payment_webhooks(provider,event_key,payment_id,status,payload_redacted) VALUES('phonepe',?,?,'received',?) ON DUPLICATE KEY UPDATE id=id",[$event['key'],$p['id'],$redacted]);
    $row=one("SELECT id,status,payment_id FROM payment_webhooks WHERE provider='phonepe' AND event_key=?",[$event['key']]);
    if(!$row||(int)$row['payment_id']!==(int)$p['id'])throw new RuntimeException('Event mismatch.');
    if($row['status']==='processed')return 'duplicate';
    // Reconciliation obtains authoritative status from PhonePe and locks DB rows.
    // Concurrent deliveries may repeat a read-only API call but cannot repeat terminal transitions.
    $state=rb85_reconcile((int)$p['user_id'],(int)$p['order_id']);
    if($state!==$event['state'])throw new RuntimeException('Provider status not confirmed.');
    run("UPDATE payment_webhooks SET status='processed',processed_at=UTC_TIMESTAMP(6) WHERE id=? AND status='received'",[$row['id']]);
    return 'processed';
}
