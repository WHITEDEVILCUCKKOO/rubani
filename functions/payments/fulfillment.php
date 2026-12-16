<?php
declare(strict_types=1);
// Called only inside a transaction holding the user, order and payment locks.
function rb87_grant_key(int $item): string {
    if($item<=0)throw new DomainException('Invalid order item.');
    return hash('sha256','rubani:purchase:v1:'.$item);
}
function rb87_expiry(string $start, ?int $days): ?string {
    if($days===null)return null;
    if($days<1||$days>365000)throw new DomainException('Invalid validity.');
    $date=new DateTimeImmutable($start,new DateTimeZone('UTC'));
    $end=$date->add(new DateInterval('P'.$days.'D'));
    if((int)$end->format('Y')>9999)throw new DomainException('Expiry out of range.');
    return $end->format('Y-m-d H:i:s.u');
}
function rb87_fulfill_locked(array $o,array $p): int {
    if(env('APP_ENV')!=='local'||env('PAYMENT_MODE')!=='test'||env('PHONEPE_ENV')!=='sandbox')throw new DomainException('Sandbox only.');
    if($o['status']!=='paid'||$p['status']!=='completed'||empty($p['verified_at'])||$p['provider']!=='phonepe'||empty($p['gateway_txn_id'])||(int)$p['order_id']!==(int)$o['id']||$o['currency']!=='INR'||$p['currency']!=='INR'||(int)$o['total_minor']<100||(int)$p['amount_minor']!==(int)$o['total_minor'])throw new DomainException('Verified purchase required.');
    if(!preg_match('/^RB-[0-9]{8}-[A-F0-9]{20}$/D',$o['order_no']))throw new DomainException('Unsupported purchase order.');
    $items=run('SELECT * FROM order_items WHERE order_id=? ORDER BY id FOR UPDATE',[$o['id']])->get_result()->fetch_all(MYSQLI_ASSOC);
    if(!$items)throw new DomainException('Missing course items.');
    $total=0;foreach($items as $i){if(empty($i['course_id'])||$i['plan_id']!==null)throw new DomainException('Only individual courses supported.');$total+=(int)$i['price_minor']-(int)$i['discount_minor']+(int)$i['tax_minor'];}
    if($total!==(int)$o['total_minor'])throw new DomainException('Item amount mismatch.');
    $n=0;
    foreach($items as $i){
        $key=rb87_grant_key((int)$i['id']);
        $existing=one('SELECT * FROM enrollments WHERE order_item_id=? OR grant_key=? FOR UPDATE',[$i['id'],$key]);
        if($existing){if((int)$existing['user_id']!==(int)$o['user_id']||(int)$existing['course_id']!==(int)$i['course_id']||(int)$existing['order_item_id']!==(int)$i['id']||$existing['source']!=='purchase')throw new RuntimeException('Enrollment conflict.');continue;}
        $start=$p['verified_at'];$end=rb87_expiry($start,$i['validity_days']===null?null:(int)$i['validity_days']);
        run("INSERT INTO enrollments(user_id,course_id,order_item_id,source,grant_key,starts_at,ends_at) VALUES(?,?,?,'purchase',?,?,?)",[$o['user_id'],$i['course_id'],$i['id'],$key,$start,$end]);$n++;
    }
    // Confirm usage in the same transaction as verified payment and enrollment.
    run("UPDATE coupon_usage SET status='redeemed' WHERE order_id=? AND status='reserved'",[$o['id']]);
    return $n;
}
