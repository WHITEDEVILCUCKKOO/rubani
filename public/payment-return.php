<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/payments/browser-checkout.php';
rb848_headers();
if($_SERVER['REQUEST_METHOD']!=='GET'){header('Allow: GET');http_response_code(405);exit('Method not allowed.');}
$uid=rb848_student();
try{$id=rb848_order_id($_GET['order']??null);rb848_owned_order($uid,$id);header('Location: /payment-status.php?order='.$id.'&returned=1',true,303);exit;}catch(Throwable $e){http_response_code(404);exit('Order unavailable.');}
