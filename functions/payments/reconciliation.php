<?php
declare(strict_types=1);
require_once __DIR__.'/browser-checkout.php';
require_once __DIR__.'/fulfillment.php';
// Read-only provider access remains possible with new payments disabled.
function rb85_verify_available(): bool {
    try {
        if(env('APP_ENV')!=='local'||rb81_config()['mode']!=='test'||env('PHONEPE_ENV')!=='sandbox')return false;
        if(PHP_SAPI!=='cli'&&!in_array($_SERVER['REMOTE_ADDR']??'',['127.0.0.1','::1'],true))return false;
        require_once __DIR__.'/phonepe-api.php';rb84_phonepe_config();return true;
    }catch(Throwable $e){return false;}
}
function rb85_validate(array $o,array $p,array $r): string {
    if($o['currency']!=='INR'||$p['currency']!=='INR'||$p['provider']!=='phonepe'||(int)$p['amount_minor']!==(int)$o['total_minor']||$r['merchant_order_id']!==$p['merchant_txn_id']||$r['amount_minor']!==(int)$p['amount_minor']||!is_string($r['gateway_order_id'])||!preg_match('/^[A-Za-z0-9_-]{1,191}$/D',$r['gateway_order_id'])||($p['gateway_txn_id']!==null&&$p['gateway_txn_id']!==$r['gateway_order_id']))throw new RuntimeException('Payment mismatch.');
    $state=strtolower($r['state']);if(!in_array($state,['pending','completed','failed'],true))throw new RuntimeException('Unexpected state.');return $state;
}
function rb85_reconcile(int $uid,int $id): string {
    if(!rb85_verify_available())throw new DomainException('Verification unavailable.');
    $o=rb848_owned_order($uid,$id);$p=rb848_existing_payment($id);if(!$p)throw new DomainException('No payment.');
    $r=rb84_phonepe_order_status($p['merchant_txn_id']);rb85_validate($o,$p,$r);
    $d=db();$d->begin_transaction();
    try {
        if(!one("SELECT id FROM users WHERE id=? AND status='active' FOR UPDATE",[$uid])||!rb71_role($uid,'student')||!allowed($uid,'student.purchase'))throw new DomainException('Access denied.');
        $o=one('SELECT * FROM orders WHERE id=? AND user_id=? FOR UPDATE',[$id,$uid]);
        $fresh=one('SELECT * FROM payments WHERE order_id=? ORDER BY id DESC LIMIT 1 FOR UPDATE',[$id]);
        if(!$o||!$fresh||(int)$fresh['id']!==(int)$p['id'])throw new RuntimeException('Payment changed.');
        $state=rb85_validate($o,$fresh,$r);
        if($fresh['verified_at']!==null){if($fresh['status']!==$state)throw new RuntimeException('Terminal status conflict.');if($state==='completed' && $o['status']==='paid')rb87_fulfill_locked($o,$fresh);elseif($state==='completed' && $o['status']!=='refunded')throw new RuntimeException('Order status conflict.');if($state==='failed' && $o['status']==='failed')run("UPDATE coupon_usage SET status='released' WHERE order_id=? AND status='reserved'",[$id]);$d->commit();return $state;}
        if($o['status']!=='pending'||!in_array($fresh['status'],['initiating','unknown','pending'],true))throw new RuntimeException('Manual review required.');
        if($state==='pending')run("UPDATE payments SET gateway_txn_id=?,status='pending' WHERE id=?",[$r['gateway_order_id'],$fresh['id']]);
        else {
            run('UPDATE payments SET gateway_txn_id=?,status=?,verified_at=UTC_TIMESTAMP(6) WHERE id=?',[$r['gateway_order_id'],$state,$fresh['id']]);
            run('UPDATE orders SET status=? WHERE id=?',[$state==='completed'?'paid':'failed',$id]);
            if($state==='failed')run("UPDATE coupon_usage SET status='released' WHERE order_id=? AND status='reserved'",[$id]);
            if($state==='completed'){
                $o['status']='paid';
                $fresh=one('SELECT * FROM payments WHERE id=? FOR UPDATE',[$fresh['id']]);
                rb87_fulfill_locked($o,$fresh);
            }
        }
        $d->commit();return $state;
    }catch(Throwable $e){$d->rollback();throw $e;}
}
// Checkout URLs are bearer-like secrets; retain only in the authenticated session.
function rb85_resume_url(int $uid,int $id,array $p): ?string {
    $v=$_SESSION['rb85_checkout'][$id]??null;
    if(!is_array($v)||($v['uid']??null)!==$uid||($v['payment_id']??null)!==(int)$p['id']||($v['until']??0)<=time()||$p['status']!=='pending'||$p['verified_at']!==null)return null;
    $url=$v['url']??null;return is_string($url)&&rb84_phonepe_validate_redirect($url)?$url:null;
}
