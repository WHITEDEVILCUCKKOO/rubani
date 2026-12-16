<?php
require dirname(__DIR__).'/bootstrap/app.php';require_once dirname(__DIR__).'/functions/progress77.php';
$u=current_user();$id=filter_input(INPUT_GET,'id',FILTER_VALIDATE_INT);if(!$u||!$id){http_response_code(403);exit;}$uid=(int)$u['id'];
$r=one('SELECT s.*,m.course_id FROM assignment_submissions s JOIN assignments a ON a.id=s.assignment_id JOIN course_lectures l ON l.id=a.lecture_id JOIN course_modules m ON m.id=l.module_id WHERE s.id=?',[$id]);
$admin=in_array($_SESSION['portal']??'',['admin','owner'],true)&&privileged($uid)&&allowed($uid,'assignments.view');
if(!$r||!($admin||(($_SESSION['portal']??'')==='student'&&rb71_role($uid,'student')&&allowed($uid,'student.learn')&&(int)$r['user_id']===$uid&&rb77b_access($uid,(int)$r['course_id'])))){http_response_code(403);exit;}
if(!preg_match('/^[a-f0-9]{64}$/D',$r['attachment_key']??'')||!preg_match('/^assignment\.(pdf|txt|png|jpg)$/D',$r['attachment_name']??'')){http_response_code(404);exit;}$path=dirname(__DIR__).'/storage/private/assignments/'.$r['attachment_key'];if(!is_file($path)||is_link($path)){http_response_code(404);exit;}header('Cache-Control: private, no-store');header('X-Content-Type-Options: nosniff');header('Content-Type: application/octet-stream');header('Content-Disposition: attachment; filename="'.$r['attachment_name'].'"');readfile($path);
