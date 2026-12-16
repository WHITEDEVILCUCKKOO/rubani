<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(1);
require_once dirname(__DIR__).'/functions/payments/refund-review.php';
$n=0;foreach([[100,0,100,true],[100,50,50,true],[100,50,51,false],[100,0,0,false],[100,101,1,false],[100,-1,1,false]] as [$p,$r,$a,$expected]){
 $ok=true;try{rb88_amount($p,$r,$a);}catch(DomainException $e){$ok=false;}if($ok!==$expected)exit(1);echo "PASS amount validation\n";$n++;
}
foreach(['','abc',"hello\nworld",str_repeat('x',1001),'Valid reason'] as $v){$ok=true;try{rb88_reason($v);}catch(DomainException $e){$ok=false;}if($ok!==($v==='Valid reason'))exit(1);echo "PASS reason validation\n";$n++;}echo "$n checks passed. No API calls or DB writes.\n";
