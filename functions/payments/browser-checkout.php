<?php
declare(strict_types=1);
require_once __DIR__.'/payment-initiation.php';
function rb848_headers(): void {
    header('Cache-Control: no-store, private');
    header('X-Robots-Tag: noindex, nofollow');
    header('Referrer-Policy: no-referrer');
    header('X-Frame-Options: DENY');
}
function rb848_student(): int {
    $u=current_user();
    if(!$u){header('Location: /student-login',true,303);exit;}
    $uid=(int)$u['id'];
    if(($_SESSION['portal']??'')!=='student'||!rb71_role($uid,'student')||!allowed($uid,'student.purchase')){http_response_code(403);exit('Access denied.');}
    return $uid;
}
function rb848_order_id($value): int {
    if(!is_int($value)&&!is_string($value))throw new DomainException('Invalid order ID.');
    $id=filter_var($value,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]);
    if($id===false)throw new DomainException('Invalid order ID.');
    return $id;
}
function rb848_owned_order(int $uid,int $id): array {
    $o=one("SELECT o.*,i.title_snapshot FROM orders o JOIN order_items i ON i.order_id=o.id JOIN users u ON u.id=o.user_id WHERE o.id=? AND o.user_id=? AND u.status='active' AND i.course_id IS NOT NULL AND o.order_no NOT LIKE 'RB-PGTEST-%' AND o.order_no NOT LIKE 'RB-DBTEST-%' LIMIT 1",[$id,$uid]);
    if(!$o)throw new DomainException('Order unavailable.');
    return $o;
}
function rb848_existing_payment(int $id): ?array {
    return one('SELECT id,provider,merchant_txn_id,gateway_txn_id,amount_minor,currency,status,verified_at FROM payments WHERE order_id=? ORDER BY id DESC LIMIT 1',[$id]);
}
function rb848_browser_enabled(): bool {
    try {rb81_gateway();return true;}catch(Throwable $e){return false;}
}
function rb848_return_url(int $id): string {
    if($id<=0)throw new DomainException('Invalid order ID.');
    return 'http://rubani.local/payment-return.php?order='.$id;
}
// Read-only status: never fulfill or mutate payment records.
function rb848_provider_status(array $o,array $p): string {
    if($p['provider']!=='phonepe'||$p['currency']!=='INR'||$o['currency']!=='INR'||(int)$p['amount_minor']!==(int)$o['total_minor'])throw new RuntimeException('Payment mismatch.');
    $r=rb81_gateway()->verify($p['merchant_txn_id']);
    if($r['provider']!=='phonepe'||$r['merchant_txn_id']!==$p['merchant_txn_id']||$r['amount_minor']!==(int)$p['amount_minor']||($p['gateway_txn_id']!==null&&$r['gateway_order_id']!==$p['gateway_txn_id'])||!in_array($r['status'],['pending','completed','failed'],true))throw new RuntimeException('Provider mismatch.');
    return $r['status'];
}
