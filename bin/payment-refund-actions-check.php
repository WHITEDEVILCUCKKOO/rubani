<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/functions/payments/refund-actions.php';
$n=0;foreach([['pending',false,true],['pending',true,false],['paid',false,false],['failed',false,false],['refunded',false,false],['cancelled',false,false]] as [$s,$p,$expected]){if(rb88c_cancel_eligible($s,$p)!==$expected)throw new RuntimeException('Cancellation test failed');echo "PASS cancellation $s attempt=".(int)$p.PHP_EOL;$n++;}
foreach(['0','-1','abc','1.5','999999999999999999999999'] as $v){try{rb88c_id($v);}catch(DomainException $e){echo "PASS invalid ID\n";$n++;continue;}throw new RuntimeException('Invalid ID accepted');}
if(rb88c_id('123')!==123)throw new RuntimeException('ID failed');echo "PASS valid ID\n";$n++;echo "$n checks passed. No API calls or DB writes.\n";
