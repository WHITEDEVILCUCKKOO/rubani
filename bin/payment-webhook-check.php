<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(1);
require_once dirname(__DIR__).'/functions/payments/webhook.php';
function check86(bool $ok,string $name):void {if(!$ok){echo "FAIL $name\n";exit(1);}echo "PASS $name\n";}
$u='test-user';$p=str_repeat('x',40);$h=hash('sha256',$u.':'.$p);
check86(rb86_auth($h,$u,$p),'valid authentication');
check86(!rb86_auth(str_repeat('0',64),$u,$p),'wrong authentication rejected');
check86(!rb86_auth('',$u,$p),'missing authentication rejected');
check86(!rb86_auth($h,'',''),'missing credentials rejected');
check86(!rb86_auth($h,$u,'short'),'weak password rejected');
$b=json_encode(['event'=>'checkout.order.completed','payload'=>['merchantOrderId'=>'RB-TEST-123','amount'=>100,'secret'=>'not retained']]);
$a=rb86_parse($b);check86($a['state']==='completed','completed event');
check86(!isset($a['secret'])&&!isset($a['amount']),'payload minimization');
check86($a['key']===rb86_parse($b)['key'],'stable duplicate key');
$f=rb86_parse(str_replace('completed','failed',$b));check86($f['state']==='failed'&&$f['key']!==$a['key'],'failed event distinct');
foreach(['{}','bad json',str_repeat('x',65537),str_replace('RB-TEST-123','../bad',$b),str_replace('checkout.order.completed','refund.completed',$b)] as $bad){$rejected=false;try{rb86_parse($bad);}catch(Throwable $e){$rejected=true;}check86($rejected,'invalid payload rejected');}
echo "14 checks passed. No API calls or DB writes.\n";
