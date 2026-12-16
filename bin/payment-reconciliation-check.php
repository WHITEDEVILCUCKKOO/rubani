<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(1);
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/reconciliation.php';
$o=['currency'=>'INR','total_minor'=>100];$p=['currency'=>'INR','provider'=>'phonepe','amount_minor'=>100,'merchant_txn_id'=>'TEST','gateway_txn_id'=>'OMO1'];$r=['merchant_order_id'=>'TEST','gateway_order_id'=>'OMO1','amount_minor'=>100,'state'=>'PENDING'];
$n=0;foreach(['PENDING','COMPLETED','FAILED'] as $state){$r['state']=$state;if(rb85_validate($o,$p,$r)!==strtolower($state))exit(1);echo "PASS $state\n";$n++;}
foreach(['amount_minor'=>101,'merchant_order_id'=>'OTHER','gateway_order_id'=>'OTHER','state'=>'UNKNOWN'] as $k=>$v){$bad=$r;$bad[$k]=$v;try{rb85_validate($o,$p,$bad);exit(1);}catch(RuntimeException $e){echo "PASS rejected $k\n";$n++;}}
echo "$n checks passed. No API calls or DB writes.\n";
