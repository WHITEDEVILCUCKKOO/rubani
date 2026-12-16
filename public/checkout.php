<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/orders.php';
require_once dirname(__DIR__).'/functions/payments/browser-checkout.php';
rb848_headers();
$u=current_user();
if(!$u){header('Location: /student-login');exit;}
if(($_SESSION['portal']??'')!=='student'||!rb71_role((int)$u['id'],'student')||!allowed((int)$u['id'],'student.purchase')){http_response_code(403);exit('Access denied');}
$uid=(int)$u['id']; $cid=filter_var($_GET['course']??null,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]); if(!$cid){http_response_code(404);exit('Course unavailable');}
$p=one('SELECT full_name,theme FROM user_profiles WHERE user_id=?',[$uid]);
$billing=['name'=>$p['full_name']??$u['username'],'email'=>$u['email']??'','phone'=>$u['phone']??'','country'=>'IN','state'=>'','address'=>'','address2'=>'','city'=>'','pin'=>''];
if($saved=one('SELECT billing_json FROM payment_saved_billing WHERE user_id=?',[$uid]))$billing=array_replace($billing,json_decode($saved['billing_json'],true)??[]);
$error='';$code='';$q=null;
try {
 if($_SERVER['REQUEST_METHOD']==='POST'){
  post_guard();limit('checkout_quote',(string)$uid,30,60);
  foreach($billing as $k=>$v) $billing[$k]=substr(trim(field($k)),0,250);
  $code=trim(field('promo'));
  if(field('action')==='order'){
   $key=field('quote_key');$expected=$_SESSION['rb83_quotes'][$key]??null;
   if(!$expected||$expected['uid']!==$uid||$expected['cid']!==$cid||$expected['code']!==$code||$expected['expires']<time())throw new DomainException('Refresh your quote before continuing.');
   $oid=rb83_order($uid,$cid,$billing,$code,$key,field('save_address')==='1',$expected);
   header('Location: /payment-status.php?order='.$oid);exit;
  }
 }
 $q=rb82_quote($uid,$cid,$code);
} catch(DomainException $e){$error=$e->getMessage();try{$q=rb82_quote($uid,$cid);}catch(DomainException $ignored){}}
if($q){$key=bin2hex(random_bytes(32));$_SESSION['rb83_quotes']=array_slice($_SESSION['rb83_quotes']??[],-9,null,true);$_SESSION['rb83_quotes'][$key]=$q+['uid'=>$uid,'cid'=>$cid,'expires'=>time()+900];}
?><!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Checkout | My Rubani</title><link rel="stylesheet" href="/assets/checkout82.css?v=8301"><script defer src="/assets/checkout83.js?v=1"></script></head><body class="rb82 <?= ($p['theme']??'')==='night'?'rb82-night':'' ?>"><main class="rb82-wrap"><a href="/student.php">← Student dashboard</a><h1>Complete your purchase</h1><?php if($error):?><p class="rb82-error" role="alert"><?=h($error)?></p><?php endif;?><?php if($q):?><form method="post" class="rb82-grid"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><section class="rb82-card"><h2>Billing details</h2><input type="hidden" name="quote_key" value="<?=h($key)?>"><?php foreach(['name'=>'Full name','email'=>'Email address','phone'=>'Mobile number (with country code)'] as $k=>$label):?><label><?=h($label)?><input name="<?=h($k)?>" value="<?=h($billing[$k])?>" maxlength="250"></label><?php endforeach;?><label>Country / Region<select name="country" id="rb83-country"><?php foreach(rb83_countries() as $k=>$v):?><option value="<?=h($k)?>" <?=$billing['country']===$k?'selected':''?>><?=h($v)?></option><?php endforeach;?></select></label><?php foreach(['address'=>'Address line 1','address2'=>'Address line 2 (optional)','city'=>'City / Town'] as $k=>$label):?><label><?=h($label)?><input name="<?=h($k)?>" value="<?=h($billing[$k])?>" maxlength="250"></label><?php endforeach;?><label>State / Province<input name="state" id="rb83-state" value="<?=h($billing['state'])?>" maxlength="250"><select id="rb83-india" hidden disabled><option value="">Select state / UT</option><?php foreach(rb83_states() as $st):?><option value="<?=h($st)?>" <?=$billing['state']===$st?'selected':''?>><?=h($st)?></option><?php endforeach;?></select></label><label>PIN / Postal code<input name="pin" value="<?=h($billing['pin'])?>" maxlength="32"></label><label class="rb83-save"><input type="checkbox" name="save_address" value="1" <?=field('save_address')==='1'?'checked':''?>> Save address for future purchases</label></section><section class="rb82-card"><h2>Order summary</h2><h3><?=h($q['course']['title'])?></h3><p><?= $q['course']['validity_days']===null?'Unlimited access':(int)$q['course']['validity_days'].' days access' ?></p><hr><?php foreach(['subtotal'=>'Course price','discount'=>'Discount','tax'=>'Tax','total'=>'Total payable'] as $k=>$label):?><div class="rb82-line <?= $k==='total'?'rb82-total':'' ?>"><span><?=h($label)?></span><strong><?= $k==='discount'?'−':'' ?><?=h(rb82_money($q[$k]))?></strong></div><?php endforeach;?><label>Promo code<input name="promo" maxlength="64" value="<?=h($q['code'])?>"></label><button type="submit" name="action" value="quote">Apply / refresh quote</button><button type="submit" name="action" value="order" <?=env('APP_ENV')!=='local'?'disabled':''?>> <?=rb848_browser_enabled()?'Continue to Payment':'Create test order'?> </button><small><?=rb848_browser_enabled()?'PhonePe sandbox only. No real money is collected.':'Local order testing only. Gateway disabled.'?></small></section></form><?php else:?><p>Checkout is unavailable for this course.</p><?php endif;?></main></body></html>
