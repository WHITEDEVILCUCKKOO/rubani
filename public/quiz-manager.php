<?php
require dirname(__DIR__).'/bootstrap/app.php';
$u=current_user();if(!$u||!privileged((int)$u['id'])||!allowed((int)$u['id'],'quizzes.view')){http_response_code(403);exit('Access denied');}
if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);exit;}
header('Location: /crm.php?module=quiz_manager&id='.(int)($_GET['id']??0),true,302);exit;
