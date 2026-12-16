<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli'){http_response_code(403);exit;}
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/browser-checkout.php';
function check848(string $name,bool $ok):void {echo ($ok?'PASS ':'FAIL ').$name.PHP_EOL;if(!$ok)exit(1);}
check848('Local test mode',env('APP_ENV')==='local'&&rb81_config()['mode']==='test');
check848('Master disabled',!rb81_config()['enabled']);check848('Browser gateway blocked',!rb848_browser_enabled());
check848('Valid order ID',rb848_order_id('123')===123);
foreach([0,-1,'',null,'1.5','abc',[],true] as $v){$ok=false;try{rb848_order_id($v);}catch(DomainException $e){$ok=true;}check848('Invalid ID rejected',$ok);}
check848('Return URL',rb848_return_url(123)==='http://rubani.local/payment-return.php?order=123');
$t=one("SELECT id,user_id FROM orders WHERE order_no LIKE 'RB-PGTEST-%' LIMIT 1");
if($t){$ok=false;try{rb848_owned_order((int)$t['user_id'],(int)$t['id']);}catch(DomainException $e){$ok=true;}check848('Diagnostic order blocked',$ok);}
echo "Failures: 0\nNo API calls or database writes.\n";
