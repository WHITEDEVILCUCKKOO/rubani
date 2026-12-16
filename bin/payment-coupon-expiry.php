<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli'){http_response_code(403);exit;}
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/coupon-expiry.php';
$id=filter_var($argv[1]??null,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]);
if(!$id||$argc>3||($argc===3&&$argv[2]!=='--apply')){fwrite(STDERR,"Usage: php bin/payment-coupon-expiry.php ORDER_ID [--apply]\n");exit(1);}
try{echo rb810b_expire($id,$argc===3).PHP_EOL;}catch(Throwable $e){fwrite(STDERR,"Expiry check failed; no changes committed.\n");exit(1);}
