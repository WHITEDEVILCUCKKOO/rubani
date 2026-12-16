<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/webhook.php';
header('Content-Type: application/json');header('Cache-Control: no-store');header('X-Robots-Tag: noindex, nofollow');
if(session_status()===PHP_SESSION_ACTIVE)session_write_close();
function rb86_reply(int $code,string $status): never {http_response_code($code);echo json_encode(['status'=>$status]);exit;}
if(!rb86_enabled())rb86_reply(404,'unavailable');
if(($_SERVER['REQUEST_METHOD']??'')!=='POST'){header('Allow: POST');rb86_reply(405,'method_not_allowed');}
if(!rb86_auth($_SERVER['HTTP_AUTHORIZATION']??'',env('PHONEPE_WEBHOOK_USERNAME'),env('PHONEPE_WEBHOOK_PASSWORD')))rb86_reply(401,'unauthorized');
if((int)($_SERVER['CONTENT_LENGTH']??0)>65536)rb86_reply(413,'too_large');
try {$body=file_get_contents('php://input',false,null,0,65537);$event=rb86_parse($body===false?'':$body);}catch(Throwable $e){rb86_reply(400,'invalid_event');}
try {rb86_reply(200,rb86_process($event));}catch(DomainException $e){rb86_reply(404,'unknown_payment');}catch(Throwable $e){rb86_reply(503,'retry_required');}
