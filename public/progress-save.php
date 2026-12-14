<?php
require dirname(__DIR__).'/bootstrap/app.php';
require dirname(__DIR__).'/functions/progress77.php';
header('Content-Type: application/json');
post_guard();
function rb77b_reply(int $code,array $data): never {http_response_code($code);echo json_encode($data);exit;}
$u=current_user();if(!$u||($_SESSION['portal']??'')!=='student'||!rb71_role((int)$u['id'],'student'))rb77b_reply(403,['error'=>'Access denied']);
$uid=(int)$u['id'];
if (!allowed($uid, 'student.learn')) { http_response_code(403); exit('Learning access denied'); }
$cid=(int)field('course');$pid=(int)field('part');
if(!rb77b_access($uid,$cid))rb77b_reply(403,['error'=>'Course access expired']);
try {limit('video_progress',(string)$uid,180,60);}catch(DomainException $e){rb77b_reply(429,['error'=>'Please retry']);}
// Serialize writes per student using a transaction and account row lock.
$db=db();$db->begin_transaction();
try {
 one('SELECT id FROM users WHERE id=? FOR UPDATE',[$uid]);
 $parts=rb77b_parts($uid,$cid);$part=null;foreach($parts as $x)if((int)$x['id']===$pid)$part=$x;
 if(!$part||!$part['duration_ms']){$db->rollback();rb77b_reply(422,['error'=>'Video duration unavailable']);}
 $duration=(int)$part['duration_ms'];$pos=max(0,min($duration,(int)field('position')));
 // Credit at most elapsed server time and 15 seconds per heartbeat; seeks do not count.
 $old=(int)$part['position_ms'];$elapsed=$part['updated_at']?max(0,(int)((microtime(true)-strtotime($part['updated_at'].' UTC'))*1000)):0;
 $delta=$pos-$old;$credit=field('playing')==='1'&&$delta>0&&$delta<=min(15000,$elapsed+1500)?$delta:0;
 $watched=min($duration,(int)$part['watched_ms']+$credit);$done=$watched>=0.9*$duration&&$pos>=0.95*$duration;
 run("INSERT INTO video_part_progress(user_id,part_id,position_ms,watched_ms,completed_at) VALUES(?,?,?,?,IF(?=1,UTC_TIMESTAMP(6),NULL)) ON DUPLICATE KEY UPDATE position_ms=VALUES(position_ms),watched_ms=VALUES(watched_ms),completed_at=COALESCE(completed_at,VALUES(completed_at)),updated_at=UTC_TIMESTAMP(6)",[$uid,$pid,$pos,$watched,(int)$done]);
 $parts=rb77b_parts($uid,$cid);$lecture=array_filter($parts,fn($x)=>$x['lecture_id']===$part['lecture_id']);$lp=rb77b_percent($lecture);$cp=rb77b_percent($parts);
 run("INSERT INTO lecture_progress(user_id,lecture_id,position_ms,watched_ms,completed_at) VALUES(?,?,?,?,IF(?=100,UTC_TIMESTAMP(6),NULL)) ON DUPLICATE KEY UPDATE position_ms=VALUES(position_ms),watched_ms=VALUES(watched_ms),completed_at=IF(VALUES(completed_at) IS NULL,NULL,COALESCE(completed_at,VALUES(completed_at)))",[$uid,(int)$part['lecture_id'],$pos,array_sum(array_column($lecture,'watched_ms')),$lp]);
 run("INSERT INTO course_progress(user_id,course_id,last_lecture_id,completed_at) VALUES(?,?,?,IF(?=100,UTC_TIMESTAMP(6),NULL)) ON DUPLICATE KEY UPDATE last_lecture_id=VALUES(last_lecture_id),completed_at=IF(VALUES(completed_at) IS NULL,NULL,COALESCE(completed_at,VALUES(completed_at)))",[$uid,$cid,(int)$part['lecture_id'],$cp]);
 $db->commit();rb77b_reply(200,['percent'=>$cp,'completed'=>$done||$part['completed_at']!==null]);
}catch(Throwable $e){$db->rollback();error_log($e->getMessage());rb77b_reply(500,['error'=>'Progress could not be saved']);}
