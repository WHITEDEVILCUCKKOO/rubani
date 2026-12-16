<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli'){http_response_code(403);exit;}
require_once dirname(__DIR__).'/functions/payments/coupon-expiry.php';
$n=0;$fail=0;
foreach(['pending','paid','failed','cancelled','expired','refunded'] as $status){foreach([false,true] as $attempt){foreach([false,true] as $elapsed){$expected=$status==='pending'&&!$attempt&&$elapsed;$ok=rb810b_expiry_eligible($status,$attempt,$elapsed)===$expected;$n++;$fail+=!$ok;echo ($ok?'PASS':'FAIL')." $status attempt=".(int)$attempt." elapsed=".(int)$elapsed.PHP_EOL;}}}
echo "$n checks; $fail failures. No API calls or DB writes.".PHP_EOL;exit($fail?1:0);
