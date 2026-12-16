<?php
declare(strict_types=1);
require_once __DIR__.'/refund-review.php';
require_once __DIR__.'/phonepe-api.php';
// Separate sandbox transport: existing checkout API remains untouched.
function rb88b_state(array $r,array $row): string {
    if(($r['amount']??null)!==(int)$row['amount_minor'] || ($r['originalMerchantOrderId']??null)!==$row['merchant_txn_id'] || (isset($r['merchantRefundId']) && $r['merchantRefundId']!==$row['refund_no'])) throw new RuntimeException('Refund identity mismatch.');
    $state=$r['state']??null;
    if(!in_array($state,['PENDING','COMPLETED','FAILED'],true))throw new RuntimeException('Unknown refund state.');
    return strtolower($state);
}
function rb88b_guard(string $password,string $permission): int {
    rb88_review_enabled();
    if(env('REFUND_EXECUTION_ENABLED','false')!=='true'||PHP_SAPI==='cli'||!in_array($_SERVER['REMOTE_ADDR']??'',['127.0.0.1','::1'],true))throw new DomainException('Refund execution disabled.');
    post_guard();$u=current_user();$portal=$_SESSION['portal']??'';
    if(!$u||!in_array($portal,['owner','admin'],true)||!rb71_role((int)$u['id'],$portal)||!allowed((int)$u['id'],$permission))throw new DomainException('Access denied.');
    $id=(int)$u['id'];limit('refund_password',(string)$id,5,900);
    if(strlen($password)>72||!password_verify($password,$u['password_hash']))throw new DomainException('Invalid password.');
    return $id;
}
function rb88b_api(string $id,?array $payload=null): array {
    rb88_review_enabled();if(env('REFUND_EXECUTION_ENABLED','false')!=='true')throw new DomainException('Disabled.');
    rb84_phonepe_validate_order_id($id);$c=rb84_phonepe_config();$t=rb84_phonepe_get_token()['access_token'];
    if(preg_match('/[\x00-\x20\x7f]/',$t))throw new RuntimeException('Invalid token.');
    $url=$c['base_url'].'/payments/v2/refund'.($payload===null?'/'.rawurlencode($id).'/status':'');
    $ch=curl_init($url);if(!$ch)throw new RuntimeException('Connection unavailable.');
    try {curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_FOLLOWLOCATION=>false,CURLOPT_PROTOCOLS=>CURLPROTO_HTTPS,CURLOPT_SSL_VERIFYPEER=>true,CURLOPT_SSL_VERIFYHOST=>2,CURLOPT_CONNECTTIMEOUT=>$c['connect_timeout'],CURLOPT_TIMEOUT=>$c['request_timeout'],CURLOPT_HTTPHEADER=>['Authorization: O-Bearer '.$t,'Content-Type: application/json','Accept: application/json']]);
        if($payload!==null){curl_setopt($ch,CURLOPT_POST,true);curl_setopt($ch,CURLOPT_POSTFIELDS,json_encode($payload,JSON_THROW_ON_ERROR));}
        $raw=curl_exec($ch);$code=curl_getinfo($ch,CURLINFO_HTTP_CODE);
        if(!is_string($raw)||$code<200||$code>=300)throw new RuntimeException('Refund API unconfirmed. Check status before retry.');
        $r=json_decode($raw,true,512,JSON_THROW_ON_ERROR);if(!is_array($r))throw new RuntimeException('Invalid response.');return $r;
    }finally{curl_close($ch);}
}
// Lock order then payment then refund; never hold locks during HTTP.
function rb88b_locked(int $id): array {
    $link=one('SELECT p.order_id,r.payment_id FROM refunds r JOIN payments p ON p.id=r.payment_id WHERE r.id=?',[$id]);if(!$link)throw new DomainException('Refund unavailable.');
    $o=one('SELECT * FROM orders WHERE id=? FOR UPDATE',[$link['order_id']]);
    $p=one('SELECT * FROM payments WHERE id=? FOR UPDATE',[$link['payment_id']]);
    $r=one('SELECT * FROM refunds WHERE id=? FOR UPDATE',[$id]);
    $a=one("SELECT * FROM refund_reviews WHERE refund_id=? AND decision='approved' FOR UPDATE",[$id]);
    if(!$o||!$p||!$r||!$a||(int)$r['payment_id']!==(int)$p['id']||(int)$p['order_id']!==(int)$o['id']||!in_array($o['status'],['paid','refunded'],true)||$p['status']!=='completed'||!$p['verified_at']||$p['provider']!=='phonepe'||$p['currency']!=='INR'||$o['currency']!=='INR'||(int)$p['amount_minor']!==(int)$o['total_minor']||(int)$a['approved_minor']!==(int)$r['amount_minor']||(int)$a['reviewed_by']===(int)$r['requested_by'])throw new DomainException('Approved verified purchase required.');
    return [$o,$p,$r,$a];
}
function rb88b_execute(int $id,string $password): string {
    $actor=rb88b_guard($password,'refund.approve');$d=db();$d->begin_transaction();
    try{[$o,$p,$r,$a]=rb88b_locked($id);if($o['status']!=='paid'||$r['status']!=='approved'||(int)$a['reviewed_by']!==$actor)throw new DomainException('Refund unavailable.');
        $sum=one("SELECT COALESCE(SUM(amount_minor),0) AS total FROM refunds WHERE payment_id=? AND id<>? AND status NOT IN ('failed','rejected')",[$p['id'],$id]);rb88_amount((int)$p['amount_minor'],(int)$sum['total'],(int)$r['amount_minor']);
        run("UPDATE refunds SET status='processing' WHERE id=?",[$id]);$d->commit();
    }catch(Throwable $e){$d->rollback();throw $e;}
    // Processing is durable before POST; never repeat POST after ambiguous failure.
    $result=rb88b_api($r['refund_no'],['merchantRefundId'=>$r['refund_no'],'originalMerchantOrderId'=>$p['merchant_txn_id'],'amount'=>(int)$r['amount_minor']]);
    if(($result['amount']??null)!==(int)$r['amount_minor']||!is_string($result['refundId']??null)||!preg_match('/^[A-Za-z0-9_-]{1,191}$/D',$result['refundId']))throw new RuntimeException('Refund response unconfirmed.');
    run("UPDATE refunds SET gateway_ref=? WHERE id=? AND status='processing' AND gateway_ref IS NULL",[$result['refundId'],$id]);return 'processing';
}
function rb88b_verify(int $id,string $password): string {
    rb88b_guard($password,'refund.verify');$d=db();$d->begin_transaction();
    try{[$o,$p,$r]=rb88b_locked($id);if(!in_array($r['status'],['processing','pending','completed','failed'],true))throw new DomainException('Refund not initiated.');$d->commit();}catch(Throwable $e){$d->rollback();throw $e;}
    $response=rb88b_api($r['refund_no']);$d->begin_transaction();
    try{[$o,$p,$fresh]=rb88b_locked($id);if($fresh['refund_no']!==$r['refund_no']||$fresh['amount_minor']!==$r['amount_minor'])throw new RuntimeException('Refund changed.');
        $state=rb88b_state($response,$fresh+['merchant_txn_id'=>$p['merchant_txn_id']]);
        if(isset($response['refundId'])&&$fresh['gateway_ref']!==null&&$response['refundId']!==$fresh['gateway_ref'])throw new RuntimeException('Refund reference mismatch.');
        if(in_array($fresh['status'],['completed','failed'],true)){if($fresh['status']!==$state)throw new RuntimeException('Terminal conflict.');$d->commit();return $state;}
        if(!in_array($fresh['status'],['processing','pending'],true))throw new RuntimeException('Refund changed.');
        run('UPDATE refunds SET status=? WHERE id=?',[$state,$id]);
        if($state==='completed'){$sum=one("SELECT COALESCE(SUM(amount_minor),0) AS total FROM refunds WHERE payment_id=? AND status='completed'",[$p['id']]);$total=(int)$sum['total'];if($total>(int)$p['amount_minor'])throw new RuntimeException('Refund total conflict.');
            if($total===(int)$p['amount_minor']){run("UPDATE enrollments e JOIN order_items i ON i.id=e.order_item_id SET e.revoked_at=UTC_TIMESTAMP(6) WHERE i.order_id=? AND e.user_id=? AND e.source='purchase' AND e.revoked_at IS NULL",[$o['id'],$o['user_id']]);run("UPDATE orders SET status='refunded' WHERE id=?",[$o['id']]);}}
        $d->commit();return $state;
    }catch(Throwable $e){$d->rollback();throw $e;}
}
