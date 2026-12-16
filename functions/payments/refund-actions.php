<?php
declare(strict_types=1);
require_once __DIR__.'/refund-processing.php';
// Controller helpers: call only after bootstrap; never expose raw exceptions.
function rb88c_id(string $value): int {
    $id=filter_var($value,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]);
    if($id===false)throw new DomainException('Invalid identifier or amount.');return $id;
}
function rb88c_actor(string $permission,string $password): int {
    rb88_review_enabled();post_guard();$u=current_user();$portal=$_SESSION['portal']??'';
    if(!$u||!in_array($portal,['admin','owner'],true)||!rb71_role((int)$u['id'],$portal)||!allowed((int)$u['id'],$permission))throw new DomainException('Access denied.');
    $id=(int)$u['id'];limit('refund_password',(string)$id,5,900);
    if($password===''||strlen($password)>72||!password_verify($password,$u['password_hash']))throw new DomainException('Invalid password.');return $id;
}
function rb88c_review(int $id,bool $approve,int $amount,string $reason,string $password): void {
    $actor=rb88c_actor($approve?'refund.approve':'refund.reject',$password);
    rb88_review($actor,$id,$approve,$amount,$reason);
}
function rb88c_execute(int $id,string $password): string {
    $u=current_user();if(!$u||!allowed((int)$u['id'],'refund.initiate'))throw new DomainException('Access denied.');
    // Existing execution guard also requires approval permission and original reviewer.
    return rb88b_execute($id,$password);
}
function rb88c_cancel_eligible(string $status,bool $hasAttempt): bool {return $status==='pending'&&!$hasAttempt;}
function rb88c_cancel(int $id): void {
    rb88_review_enabled();post_guard();$u=current_user();$portal=$_SESSION['portal']??'';
    if(!$u||!rb71_role((int)$u['id'],$portal)||!in_array($portal,['student','owner','admin'],true))throw new DomainException('Access denied.');
    $uid=(int)$u['id'];$student=$portal==='student';
    if(!allowed($uid,$student?'student.purchase':'payment.cancel'))throw new DomainException('Access denied.');
    limit('order_cancel',(string)$uid,10,60);$d=db();$d->begin_transaction();
    try {
        $link=one('SELECT user_id FROM orders WHERE id=?',[$id]);if(!$link||($student&&(int)$link['user_id']!==$uid))throw new DomainException('Order unavailable.');
        if(!one('SELECT id FROM users WHERE id=? FOR UPDATE',[$link['user_id']]))throw new DomainException('Order unavailable.');
        $o=one('SELECT * FROM orders WHERE id=? FOR UPDATE',[$id]);
        if(!$o||(int)$o['user_id']!==(int)$link['user_id']||!preg_match('/^RB-[0-9]{8}-[A-F0-9]{20}$/D',$o['order_no']))throw new DomainException('Order unavailable.');
        $p=one('SELECT id FROM payments WHERE order_id=? LIMIT 1 FOR UPDATE',[$id]);
        if(!rb88c_cancel_eligible($o['status'],(bool)$p))throw new DomainException('Payment attempt or terminal order requires review.');
        run("UPDATE orders SET status='cancelled' WHERE id=?",[$id]);
        run("UPDATE coupon_usage SET status='released' WHERE order_id=? AND status='reserved'",[$id]);
        $d->commit();
    }catch(Throwable $e){$d->rollback();throw $e;}
}
