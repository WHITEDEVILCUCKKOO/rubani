<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(1);
require_once dirname(__DIR__).'/functions/payments/fulfillment.php';
function check(bool $ok,string $name):void{if(!$ok)throw new RuntimeException($name);echo "PASS $name\n";}
check(strlen(rb87_grant_key(1))===64,'Grant key length');
check(rb87_grant_key(1)===rb87_grant_key(1),'Stable grant key');
check(rb87_grant_key(1)!==rb87_grant_key(2),'Distinct items');
check(rb87_expiry('2026-12-16 00:00:00.000000',null)===null,'Unlimited');
check(rb87_expiry('2026-12-16 00:00:00.000000',30)==='2027-01-15 00:00:00.000000','30 days');
try{rb87_expiry('2026-12-16 00:00:00',0);throw new RuntimeException('Accepted zero');}catch(DomainException $e){echo "PASS Invalid validity rejected\n";}
echo "6 checks passed. No API calls or DB writes.\n";
