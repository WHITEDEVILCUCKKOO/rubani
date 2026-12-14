<?php
require dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/progress77.php';
$u=current_user();
if(!$u || !rb71_role((int)$u['id'],'student')){http_response_code(403);exit;}
$uid=(int)$u['id'];
if (!allowed($uid, 'student.learn')) { http_response_code(403); exit('Learning access denied'); }

header('Cache-Control: no-store');
$cid=filter_var($_GET['course']??0,FILTER_VALIDATE_INT);$pid=filter_var($_GET['part']??0,FILTER_VALIDATE_INT);
if(!$cid || !$pid || !rb77b_access($uid,$cid)){http_response_code(403);exit;}
$part=null;foreach(rb77b_parts($uid,$cid) as $p)if((int)$p['id']===$pid){$part=$p;break;}
if(!$part){http_response_code(403);exit;}
if(isset($_GET['download'])){
 $n=one('SELECT title,body,position_ms FROM student_personal_notes WHERE id=? AND user_id=? AND part_id=?',[(int)$_GET['download'],$uid,$pid]);
 if(!$n){http_response_code(404);exit;}
 header('Content-Type: text/plain; charset=UTF-8');header('Content-Disposition: attachment; filename="my-rubani-note.txt"');
 echo $n['title']."\nTimestamp: ".gmdate('H:i:s',(int)($n['position_ms']/1000))."\n\n".$n['body'];exit;
}
header('Content-Type: application/json; charset=UTF-8');
try{
 if($_SERVER['REQUEST_METHOD']==='POST'){
 post_guard();limit('personal_notes',(string)$uid,60,60);
 $id=(int)field('id');$action=field('action');
 if($action==='delete'){run('DELETE FROM student_personal_notes WHERE id=? AND user_id=? AND part_id=?',[$id,$uid,$pid]);}
 elseif($action==='save'){
 $title=trim(field('title'));$body=trim(field('body'));$pos=filter_var(field('position'),FILTER_VALIDATE_INT);
 if(!$title||!$body||mb_strlen($title)>191||mb_strlen($body)>10000||$pos===false||$pos<0||$pos>(int)$part['duration_ms'])throw new DomainException('Check title, note length and timestamp.');
 if($id)run('UPDATE student_personal_notes SET title=?,body=?,position_ms=? WHERE id=? AND user_id=? AND part_id=?',[$title,$body,$pos,$id,$uid,$pid]);
 else{run('INSERT INTO student_personal_notes(user_id,part_id,title,body,position_ms) VALUES(?,?,?,?,?)',[$uid,$pid,$title,$body,$pos]);}
 }else throw new DomainException('Invalid action.');
 }
 $notes=run('SELECT id,title,body,position_ms FROM student_personal_notes WHERE user_id=? AND part_id=? ORDER BY updated_at DESC LIMIT 200',[$uid,$pid])->get_result()->fetch_all(MYSQLI_ASSOC);
 echo json_encode(['notes'=>$notes],JSON_INVALID_UTF8_SUBSTITUTE|JSON_THROW_ON_ERROR);
}catch(DomainException $e){http_response_code(422);echo json_encode(['error'=>$e->getMessage()]);}catch(Throwable $e){error_log($e->getMessage());http_response_code(500);echo json_encode(['error'=>'Unable to load or save notes.']);}
