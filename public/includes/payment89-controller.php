<?php
// Internal CRM module only. Never a standalone public endpoint.
if (!isset($rb89Finance,$u,$t) || !$rb89Finance) {http_response_code(403);exit;}
$rb89Uid=(int)$u['id'];
require_once dirname(__DIR__,2).'/functions/payments/report89c.php';
header('Cache-Control: private, no-store');
if(isset($_GET['receipt'])) { if(!in_array($t,['orders','payments'],true)||!allowed($rb89Uid,'invoice.view')||!allowed($rb89Uid,'invoice.download')||!allowed($rb89Uid,'payment.billing')) {http_response_code(403);exit;} rb9c_receipt(rb9c_id($_GET['receipt']),null); }
if($t==='financial_reports'){if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);exit;} $rb9cReport=rb9c_report(); return;}
require_once dirname(__DIR__,2).'/functions/payments/refund-amount.php';
$rb89Review=env('APP_ENV')==='local' && env('PAYMENT_MODE')==='test' && env('PHONEPE_ENV')==='sandbox' && env('REFUND_REVIEW_ENABLED','false')==='true';
$rb89Execute=$rb89Review && env('REFUND_EXECUTION_ENABLED','false')==='true';
$rb89Real="o.order_no NOT LIKE 'RB-PGTEST%' AND o.order_no NOT LIKE 'RB-DBTEST%' AND EXISTS (SELECT 1 FROM order_items i WHERE i.order_id=o.id)";
if ($_SERVER['REQUEST_METHOD']==='POST') {
    post_guard();
    try {
        require_once dirname(__DIR__,2).'/functions/payments/refund-actions.php';
        $action=field('finance_action');$id=rb88c_id(field('record_id'));
        $perm=['approve'=>'refund.approve','reject'=>'refund.reject','execute'=>'refund.initiate','verify_refund'=>'refund.verify','cancel'=>'payment.cancel'][$action]??'';
        if (!$perm || !allowed($rb89Uid,$perm)) throw new DomainException('Access denied.');
        if ($action==='cancel' && $t==='orders') {rb88c_cancel($id);}
        elseif (in_array($t,['refund_requests','refunds'],true) && $action!=='cancel') {
            if (!one("SELECT r.id FROM refunds r JOIN payments p ON p.id=r.payment_id JOIN orders o ON o.id=p.order_id WHERE r.id=? AND $rb89Real",[$id])) throw new DomainException('Refund unavailable.');
            if (in_array($action,['approve','reject'],true)) {
                if (!allowed($rb89Uid,'refund.review')) throw new DomainException('Review permission required.');
                rb88c_review($id,$action==='approve',$action==='approve'?rb810c_minor(field('amount_inr')):0,field('reason'),field('password'));
            } elseif ($action==='execute') rb88c_execute($id,field('password'));
            elseif ($action==='verify_refund') rb88b_verify($id,field('password'));
        } else throw new DomainException('Invalid action.');
        $_SESSION['rb89_flash']='Action completed. Check current record status.';
    } catch(Throwable $e) {error_log('Finance action: '.get_class($e));$_SESSION['rb89_flash']='Action not confirmed. Check permissions, password, configuration and current status before retrying.';}
    header('Location: crm.php?module='.rawurlencode($t),true,303);exit;
}
$rb89Flash=$_SESSION['rb89_flash']??'';unset($_SESSION['rb89_flash']);
$rb89Q=is_string($_GET['q']??null)?substr(trim($_GET['q']),0,150):'';
$rb89Status=is_string($_GET['status']??null)?substr($_GET['status'],0,64):'';
$rb89From=is_string($_GET['from']??null)?$_GET['from']:'';$rb89To=is_string($_GET['to']??null)?$_GET['to']:'';
$rb89Rows=[];$rb89Total=0;$rb89Page=1;$rb89Pages=1;$rb89Stats=[];
if ($t==='payment_dashboard') {
    if(allowed($rb89Uid,'payment.revenue')) {
        $rb89Stats['Verified gross (INR)']=one("SELECT COALESCE(SUM(p.amount_minor),0) n FROM payments p JOIN orders o ON o.id=p.order_id WHERE $rb89Real AND p.status='completed' AND p.verified_at IS NOT NULL AND p.currency='INR'")['n'];
        $rb89Stats['Completed refunds (INR)']=one("SELECT COALESCE(SUM(r.amount_minor),0) n FROM refunds r JOIN payments p ON p.id=r.payment_id JOIN orders o ON o.id=p.order_id WHERE $rb89Real AND r.status='completed' AND p.currency='INR'")['n'];
        $rb89Stats['Net after refunds (INR)']=$rb89Stats['Verified gross (INR)']-$rb89Stats['Completed refunds (INR)'];
    }
} elseif ($t!=='payment_settings') {
    $isRefund=in_array($t,['refunds','refund_requests'],true);$isOrder=$t==='orders';
    $alias=$isRefund?'r':($isOrder?'o':'p');
    $join=$isOrder?'orders o':($isRefund?'refunds r JOIN payments p ON p.id=r.payment_id JOIN orders o ON o.id=p.order_id':'payments p JOIN orders o ON o.id=p.order_id');
    $join.=' JOIN users s ON s.id=o.user_id';
    $where=[$rb89Real];$args=[];
    if($t==='refund_requests')$where[]="r.status='requested'";
    if($rb89Status!==''){$where[]="$alias.status=?";$args[]=$rb89Status;}
    if($rb89Q!==''){$cols=['o.order_no','s.username','s.email','s.phone'];if(!$isOrder)$cols=array_merge($cols,['p.merchant_txn_id','p.gateway_txn_id']);if($isRefund)$cols[]='r.refund_no';$where[]='('.implode(' OR ',array_map(fn($c)=>"$c LIKE ?",$cols)).')';foreach($cols as $c)$args[]='%'.$rb89Q.'%';}
    foreach(['from'=>$rb89From,'to'=>$rb89To] as $k=>$v){if(preg_match('/^\d{4}-\d{2}-\d{2}$/D',$v)&&($dt=DateTimeImmutable::createFromFormat('!Y-m-d',$v,new DateTimeZone('Asia/Kolkata')))&&$dt->format('Y-m-d')===$v){$where[]="$alias.created_at ".($k==='from'?'>=':'<').' ?';$args[]=($k==='to'?$dt->modify('+1 day'):$dt)->setTimezone(new DateTimeZone('UTC'))->format('Y-m-d H:i:s');}}
    $where=implode(' AND ',$where); if(isset($_GET['export'])){if(!allowed($rb89Uid,'payment.export')){http_response_code(403);exit;} rb9c_csv($join,$where,$args,$alias,$isOrder,$isRefund);}$rb89Total=(int)one("SELECT COUNT(*) n FROM $join WHERE $where",$args)['n'];$rb89Pages=max(1,(int)ceil($rb89Total/20));$rb89Page=max(1,min($rb89Pages,(int)($_GET['page']??1)));
    $select="$alias.*,o.id AS order_id,o.order_no,o.user_id,s.username,s.email,s.phone";
    $rb89Rows=run("SELECT $select FROM $join WHERE $where ORDER BY $alias.id DESC LIMIT 20 OFFSET ?",[...$args,($rb89Page-1)*20])->get_result()->fetch_all(MYSQLI_ASSOC);
}
