<?php
require dirname(__DIR__).'/bootstrap/app.php';require dirname(__DIR__).'/functions/student-account.php';
$u=current_user();if(!$u||($_SESSION['portal']??'')!=='student'||!rb71_role((int)$u['id'],'student')){http_response_code(403);exit;}
$p=one('SELECT avatar_key FROM user_profiles WHERE user_id=?',[(int)$u['id']]);$path=rb723_path($p['avatar_key']??'');if(!$path||!is_file($path)){http_response_code(404);exit;}header('Content-Type: image/jpeg');header('Cache-Control: private, no-store');readfile($path);
