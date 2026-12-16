<?php
if(PHP_SAPI!=='cli')exit(1);
require dirname(__DIR__).'/bootstrap/app.php';
require dirname(__DIR__).'/functions/payments/refund-processing.php';
$row=['amount_minor'=>100,'merchant_txn_id'=>'ORDER-1','refund_no'=>'REF-1'];
$r=['amount'=>100,'originalMerchantOrderId'=>'ORDER-1','merchantRefundId'=>'REF-1','state'=>'COMPLETED'];
foreach(['PENDING','COMPLETED','FAILED'] as $s){if(rb88b_state(array_replace($r,['state'=>$s]),$row)!==strtolower($s))exit(1);echo "PASS $s\n";}
foreach(['amount'=>101,'originalMerchantOrderId'=>'wrong','merchantRefundId'=>'wrong','state'=>'UNKNOWN'] as $k=>$v){try{rb88b_state(array_replace($r,[$k=>$v]),$row);exit(1);}catch(RuntimeException $e){echo "PASS rejected $k\n";}}
echo "7 checks passed. No API calls or DB writes.\n";
