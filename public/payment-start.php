<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/reconciliation.php';
rb848_headers();$uid=rb848_student();
if($_SERVER['REQUEST_METHOD']!=='POST'){header('Allow: POST');http_response_code(405);exit('Method not allowed.');}
$id=0;
try {
    post_guard();limit('payment_start',(string)$uid,5,60);
    if(!rb848_browser_enabled())throw new DomainException('Payment unavailable.');
    $candidate=rb848_order_id($_POST['order']??null);
    $o=rb848_owned_order($uid,$candidate);$id=$candidate;
    rb845_validate_order($o);
    if(field('action')==='resume'){
        if(rb85_reconcile($uid,$id)!=='pending')throw new DomainException('Payment no longer pending.');
        $existing=rb848_existing_payment($id);$url=$existing?rb85_resume_url($uid,$id,$existing):null;
        if(!$url)throw new DomainException('Checkout unavailable.');
        header('Location: '.$url,true,303);exit;
    }
    $old=$_ENV['PHONEPE_REDIRECT_URL']??null;
    $_ENV['PHONEPE_REDIRECT_URL']=rb848_return_url($id);
    try {$p=rb846_initiate_payment($uid,$id);}finally{if($old===null)unset($_ENV['PHONEPE_REDIRECT_URL']);else $_ENV['PHONEPE_REDIRECT_URL']=$old;}
    if($p['created']===true&&rb84_phonepe_validate_redirect($p['redirect_url'])){
        $_SESSION['rb85_checkout'][$id]=['uid'=>$uid,'payment_id'=>(int)$p['payment_id'],'url'=>$p['redirect_url'],'until'=>time()+1740];
        header('Location: '.$p['redirect_url'],true,303);exit;
    }
    header('Location: /payment-status.php?order='.$id,true,303);exit;
}catch(Throwable $e){
    if($id>0){header('Location: /payment-status.php?order='.$id.'&notice=review',true,303);exit;}
    http_response_code(400);exit('Unable to initiate payment.');
}
