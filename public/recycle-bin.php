<?php
require dirname(__DIR__).'/bootstrap/app.php';
$u=require_permission('recycle_bin.view');
if(!privileged((int)$u['id'])) {http_response_code(403);exit;}
if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);exit;}
header('Location: '.(has_role((int)$u['id'],'owner') && ($_GET['from']??'')==='owner'?'owner.php?tab=recycle':'crm.php?module=recycle_bin'));exit;
