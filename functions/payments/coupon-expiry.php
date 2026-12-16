<?php
declare(strict_types=1);
// Explicit maintenance only; never expire an order with a payment attempt.
function rb810b_expiry_eligible(string $status, bool $attempt, bool $elapsed): bool {
    return $status==='pending' && !$attempt && $elapsed;
}
function rb810b_expire(int $id, bool $apply=false): string {
    if(PHP_SAPI!=='cli'||env('APP_ENV')!=='local'||env('PAYMENT_MODE')!=='test'||env('PAYMENT_ENABLED')!=='false')throw new DomainException('Disabled local test payments required.');
    if($id<1)throw new DomainException('Invalid order.');
    $d=db();$d->begin_transaction();
    try {
        $link=one('SELECT user_id FROM orders WHERE id=?',[$id]);
        if(!$link||!one('SELECT id FROM users WHERE id=? FOR UPDATE',[$link['user_id']]))throw new DomainException('Order unavailable.');
        $o=one('SELECT *, created_at <= UTC_TIMESTAMP(6) - INTERVAL 1800 SECOND AS elapsed FROM orders WHERE id=? FOR UPDATE',[$id]);
        if(!$o||(int)$o['user_id']!==(int)$link['user_id']||!preg_match('/^RB-[0-9]{8}-[A-F0-9]{20}$/D',$o['order_no']))throw new DomainException('Unsupported order.');
        $p=one('SELECT id FROM payments WHERE order_id=? LIMIT 1 FOR UPDATE',[$id]);
        if(!rb810b_expiry_eligible($o['status'],(bool)$p,(bool)$o['elapsed'])){$d->rollback();return 'Not eligible; unchanged.';}
        if(!$apply){$d->rollback();return 'Eligible; dry run only.';}
        run("UPDATE orders SET status='expired' WHERE id=? AND status='pending'",[$id]);
        run("UPDATE coupon_usage SET status='released' WHERE order_id=? AND status='reserved'",[$id]);
        $d->commit();return 'Expired; reservation released if present.';
    }catch(Throwable $e){$d->rollback();throw $e;}
}
