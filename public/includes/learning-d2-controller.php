<?php
require_once dirname(__DIR__, 2).'/functions/learning-d2.php';
$u=current_user(); if(!$u || !privileged((int)$u['id'])){http_response_code(403);exit('Access denied');}
$uid=(int)$u['id']; $kind=$t==='instructor_notes'?'note':'resource';
$prefix=$kind==='note'?'instructor_notes':'learning_resources';
if(!allowed($uid,$prefix.'.view')){http_response_code(403);exit('Access denied');}
$base='/crm.php?module='.($kind==='note'?'instructor_notes':'learning_resources'); $id=max(0,(int)($_GET['id']??0));
$record=$id?one('SELECT * FROM learning_materials WHERE id=? AND kind=?',[$id,$kind]):null;
if($id&&!$record){http_response_code(404);exit('Record not found');}
$error='';
if($_SERVER['REQUEST_METHOD']==='POST'){
 post_guard(); $action=field('action'); $perm=$action==='delete'?'delete':($id?'update':'create');
 if(!allowed($uid,$prefix.'.'.$perm)){http_response_code(403);exit('Access denied');}
 $new=null; $old=null;
 try{
  if($action==='delete'){
   if(!$id||field('confirm')!=='DELETE') throw new DomainException('Type DELETE to confirm.');
   // Archive instead of irreversible deletion; central recycle integration follows.
   run("UPDATE learning_materials SET status='archived' WHERE id=? AND kind=?",[$id,$kind]);
  } elseif($action==='save'){
   $title=trim(field('title'));$body=trim(field('body'));$lecture=(int)field('lecture_id');$status=field('status');$sort=filter_var(field('sort_order'),FILTER_VALIDATE_INT,['options'=>['min_range'=>0,'max_range'=>2147483647]]);
   if(!$title||mb_strlen($title)>191||mb_strlen($body)>30000||$sort===false||!in_array($status,['active','inactive','archived'],true)) throw new DomainException('Check title, text, status and sort order.');
   if(!one('SELECT id FROM course_lectures WHERE id=?',[$lecture])) throw new DomainException('Select a valid lecture.');
   if($kind==='resource'){$new=rbd2_upload();if(!$new&&empty($record['object_key'])) throw new DomainException('Choose a resource file.');} elseif(!$body) throw new DomainException('Enter instructor notes.');
   $file=$new??[$record['object_key']??null,$record['original_name']??null,$record['mime']??null,$record['size_bytes']??null];
   $args=[$lecture,$title,$body,...$file,(int)(field('allow_download')==='1'),(int)(field('allow_preview')==='1'),1,$status,$sort];
   if($id){run('UPDATE learning_materials SET lecture_id=?,title=?,body=?,object_key=?,original_name=?,mime=?,size_bytes=?,allow_download=?,allow_preview=?,watermark=?,status=?,sort_order=? WHERE id=? AND kind=?',[...$args,$id,$kind]);$old=$new?$record['object_key']:null;}
   else run('INSERT INTO learning_materials(lecture_id,title,body,object_key,original_name,mime,size_bytes,allow_download,allow_preview,watermark,status,sort_order,kind,created_by) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?)',[...$args,$kind,$uid]);
  } else throw new DomainException('Invalid action.');
 }catch(Throwable $e){if($new)rbd2_remove_file($new[0]);$error=$e instanceof DomainException?$e->getMessage():'Save failed. Check PHP log.';if(!$e instanceof DomainException)error_log($e->getMessage());}
 if(!$error){if($old)rbd2_remove_file($old);try{audit('learning_material_'.$action,$uid);}catch(Throwable $e){error_log($e->getMessage());}header('Location: '.$base.'&saved=1');exit;}
}
$lectures=run('SELECT l.id,l.title,m.title AS module,c.title AS course FROM course_lectures l JOIN course_modules m ON m.id=l.module_id JOIN courses c ON c.id=m.course_id ORDER BY c.title,m.sort_order,l.sort_order')->get_result()->fetch_all(MYSQLI_ASSOC);
$page=max(1,(int)($_GET['page']??1));$offset=($page-1)*20;
$rows=run('SELECT r.*,l.title AS lecture,m.title AS module,c.title AS course FROM learning_materials r JOIN course_lectures l ON l.id=r.lecture_id JOIN course_modules m ON m.id=l.module_id JOIN courses c ON c.id=m.course_id WHERE r.kind=? ORDER BY r.id DESC LIMIT 20 OFFSET ?',[$kind,$offset])->get_result()->fetch_all(MYSQLI_ASSOC);
$total=(int)one('SELECT COUNT(*) AS n FROM learning_materials WHERE kind=?',[$kind])['n'];
$can=allowed($uid,$prefix.($id?'.update':'.create'));
function d2val($k,$default=''){global $record,$error;return $error&&isset($_POST[$k])?field($k):(string)($record[$k]??$default);}

