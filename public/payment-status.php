<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/pricing.php';
require_once dirname(__DIR__).'/functions/payments/reconciliation.php';
rb848_headers();$uid=rb848_student();
try{$id=rb848_order_id($_GET['order']??null);$o=rb848_owned_order($uid,$id);}catch(Throwable $e){http_response_code(404);exit('Order unavailable.');}
$p=rb848_existing_payment($id);$profile=one('SELECT theme FROM user_profiles WHERE user_id=?',[$uid]);
$enabled=rb848_browser_enabled();$verify=rb85_verify_available();$status=null;$message='';
if(($_GET['notice']??'')==='review')$message='Payment initiation could not be confirmed. Review the existing attempt.';
if(($_GET['returned']??'')==='1')$message='Returned from checkout. Check payment status below.';
if($_SERVER['REQUEST_METHOD']==='POST'){
    try{post_guard();limit('payment_status',(string)$uid,10,60);if(field('action')!=='check_status'||!$p||!$verify)throw new DomainException('Status unavailable.');$status=rb85_reconcile($uid,$id);$o=rb848_owned_order($uid,$id);$p=rb848_existing_payment($id);$message=$status==='completed'?'Payment verified. Course enrollment processed.':'PhonePe reports '.$status.'.';}catch(Throwable $e){$message='Payment status could not be confirmed. Check again later.';}
}
$canPay=$enabled&&!$p&&$o['status']==='pending'&&$o['currency']==='INR'&&(int)$o['total_minor']>=100;
// Allow the validated PhonePe sandbox redirect only on eligible checkout pages.
// Preserve every other directive from bootstrap/app.php.
$resume=$enabled&&$p&&$o['status']==='pending'&&rb85_resume_url($uid,$id,$p)!==null;
if ($canPay || $resume) {
    header("Content-Security-Policy: default-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'self' https://mercury-uat.phonepe.com; frame-src 'self' https://www.google.com;", true);
}

?><!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Payment Status | My Rubani</title><link rel="stylesheet" href="/assets/checkout82.css?v=8301"><script defer src="/assets/payment848.js"></script></head><body class="rb82 <?=($profile['theme']??'')==='night'?'rb82-night':''?>"><main class="rb82-wrap"><a href="/student.php">Student dashboard</a><section class="rb82-card"><h1>Payment Status</h1>
<?php foreach(['Course'=>$o['title_snapshot'],'Order ID'=>$o['order_no'],'Amount'=>rb82_money((int)$o['total_minor']),'Order status'=>ucfirst($o['status']),'Payment status'=>$p?ucfirst($p['status']):'Not initiated'] as $label=>$value):?><div class="rb82-line"><span><?=h($label)?></span><strong><?=h($value)?></strong></div><?php endforeach;?>
<?php if($message!==''):?><p role="status"><?=h($message)?></p><?php endif;?>
<?php if($canPay):?><form method="post" action="/payment-start.php" id="rb848PayForm"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="order" value="<?=$id?>"><button type="submit">Pay Now — <?=h(rb82_money((int)$o['total_minor']))?></button></form>
<?php elseif($p&&$verify):?><form method="post" action="/payment-status.php?order=<?=$id?>"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="action" value="check_status"><button type="submit">Check Payment Status</button></form><?php if($resume):?><form method="post" action="/payment-start.php"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="order" value="<?=$id?>"><input type="hidden" name="action" value="resume"><button type="submit">Resume Payment</button></form><?php elseif($o['status']==='failed'&&$p['verified_at']!==null):?><p>Payment failed and was verified. Return to the course to create a fresh checkout quote.</p><?php elseif($o['status']==='pending'):?><p>Existing checkout URL unavailable. Check status after the provider session expires. No duplicate payment will be created.</p><?php endif;?>
<?php else:?><button disabled>Payment unavailable</button><?php endif;?>
<p><a href="/payment-status.php?order=<?=$id?>">Refresh order</a></p><small>Sandbox only. Verified purchases may grant local test course access.</small></section></main></body></html>
