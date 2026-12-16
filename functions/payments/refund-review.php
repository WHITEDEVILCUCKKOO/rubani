<?php
declare(strict_types=1);
// Sandbox review foundation only. No money movement in this module.
function rb88_amount(int $paid,int $reserved,int $requested): void {
    if($paid<1||$reserved<0||$reserved>$paid||$requested<1||$requested>$paid-$reserved)throw new DomainException('Refund amount unavailable.');
}
function rb88_review_enabled(): void {
    if(env('APP_ENV')!=='local'||env('PAYMENT_MODE')!=='test'||env('PHONEPE_ENV')!=='sandbox'||env('REFUND_REVIEW_ENABLED','false')!=='true')throw new DomainException('Refund review disabled.');
}
function rb88_reason(string $reason): string {
    $reason=trim($reason);if(strlen($reason)<5||strlen($reason)>1000||preg_match('/[\x00-\x1f\x7f]/',$reason))throw new DomainException('Invalid reason.');return $reason;
}
// Internal service: caller must authenticate student session and enforce CSRF.
function rb88_request(int $uid,int $paymentId,int $amount,string $reason): int {
    rb88_review_enabled();$reason=rb88_reason($reason);$d=db();$d->begin_transaction();
    try {
        if(!one("SELECT id FROM users WHERE id=? AND status='active' FOR UPDATE",[$uid])||!rb71_role($uid,'student')||!allowed($uid,'student.purchase'))throw new DomainException('Access denied.');
        $link=one('SELECT order_id FROM payments WHERE id=?',[$paymentId]);if(!$link||!one('SELECT id FROM orders WHERE id=? AND user_id=? FOR UPDATE',[$link['order_id'],$uid]))throw new DomainException('Payment unavailable.');
        $p=one('SELECT p.*,o.user_id,o.status AS order_status,o.total_minor FROM payments p JOIN orders o ON o.id=p.order_id WHERE p.id=? AND o.user_id=? FOR UPDATE',[$paymentId,$uid]);
        if(!$p||$p['status']!=='completed'||$p['order_status']!=='paid'||!$p['verified_at']||$p['provider']!=='phonepe'||$p['currency']!=='INR'||!$p['gateway_txn_id']||(int)$p['total_minor']!==(int)$p['amount_minor'])throw new DomainException('Verified purchase required.');
        if(one("SELECT id FROM refunds WHERE payment_id=? AND status NOT IN ('rejected','failed','completed') LIMIT 1 FOR UPDATE",[$paymentId]))throw new DomainException('Existing refund requires review.');
        $sum=one("SELECT COALESCE(SUM(amount_minor),0) AS total FROM refunds WHERE payment_id=? AND status NOT IN ('rejected','failed')",[$paymentId]);
        if($amount===0)$amount=(int)$p['amount_minor']-(int)$sum['total'];
        rb88_amount((int)$p['amount_minor'],(int)$sum['total'],$amount);
        run("INSERT INTO refunds(payment_id,refund_no,amount_minor,status,reason,requested_by) VALUES(?,?,?,'requested',?,?)",[$paymentId,'RB-RF-'.strtoupper(bin2hex(random_bytes(16))),$amount,$reason,$uid]);$id=(int)$d->insert_id;$d->commit();return $id;
    }catch(Throwable $e){$d->rollback();throw $e;}
}
// Review decision only. Deliberately no public route or gateway execution.
// Admin integration must enforce authenticated admin portal, CSRF and password reconfirmation.
function rb88_review(int $actor,int $id,bool $approve,int $amount,string $reason): void {
    rb88_review_enabled();$reason=rb88_reason($reason);$d=db();$d->begin_transaction();
    try {
        if(!one("SELECT id FROM users WHERE id=? AND status='active' FOR UPDATE",[$actor])||!allowed($actor,$approve?'refund.approve':'refund.reject'))throw new DomainException('Access denied.');
        $r=one('SELECT * FROM refunds WHERE id=? FOR UPDATE',[$id]);
        if(!$r||$r['status']!=='requested'||(int)$r['requested_by']===$actor)throw new DomainException('Review unavailable.');
        if($approve)rb88_amount((int)$r['amount_minor'],0,$amount);else $amount=(int)$r['amount_minor'];
        run('INSERT INTO refund_reviews(refund_id,reviewed_by,decision,approved_minor,reason) VALUES(?,?,?,?,?)',[$id,$actor,$approve?'approved':'rejected',$approve?$amount:0,$reason]);
        run('UPDATE refunds SET status=?,amount_minor=? WHERE id=?',[$approve?'approved':'rejected',$amount,$id]);$d->commit();
    }catch(Throwable $e){$d->rollback();throw $e;}
}
