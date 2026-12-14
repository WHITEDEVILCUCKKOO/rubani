<?php
require dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/reviews-d5.php';
$u=current_user(); if(!$u || ($_SESSION['portal']??'')!=='student' || !rb71_role((int)$u['id'],'student')){http_response_code(403);exit('Student access only');}
post_guard(); $uid=(int)$u['id'];
if (!allowed($uid, 'student.learn')) { http_response_code(403); exit('Learning access denied'); }
 $cid=(int)field('course'); $part=(int)field('part');
if(!rb77b_access($uid,$cid)){http_response_code(403);exit('Course access unavailable');}
$parts=rb77b_parts($uid,$cid); if(!$parts || rb77b_percent($parts)<rbd5_threshold($cid)){http_response_code(403);exit('Review not unlocked yet');}
$rating=filter_var(field('rating'),FILTER_VALIDATE_INT,['options'=>['min_range'=>1,'max_range'=>5]]); $body=trim(field('body'));
if(!$rating || mb_strlen($body)>2000){http_response_code(422);exit('Choose 1–5 stars and enter at most 2000 characters');}
run("INSERT INTO reviews(user_id,course_id,rating,body,status) VALUES(?,?,?,?,'pending') ON DUPLICATE KEY UPDATE rating=VALUES(rating),body=VALUES(body),status='pending'",[$uid,$cid,$rating,$body]);
header('Location: /student.php?course='.$cid.'&part='.$part.'&review_saved=1#learning',true,303);exit;
