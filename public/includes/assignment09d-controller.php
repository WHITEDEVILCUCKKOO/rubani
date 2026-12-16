<?php
$au=(int)$u['id'];
if (!privileged($au)||!allowed($au,'assignments.view')) {http_response_code(403);exit('Access denied');}
header('Cache-Control: no-store');
$ac=allowed($au,'assignments.create');$ae=allowed($au,'assignments.update');$ad=allowed($au,'assignments.delete');
function rb9a_num(string $key,int $min,int $max):int { $v=filter_var(field($key),FILTER_VALIDATE_INT,['options'=>['min_range'=>$min,'max_range'=>$max]]);if($v===false)throw new DomainException('Invalid '.$key);return $v; }
function rb9a_url(array $args=[]):string{return '/crm.php?'.http_build_query(['module'=>'assignment_manager']+$args);}
if($_SERVER['REQUEST_METHOD']==='POST'){
 post_guard();$act=field('action');$aid=0;
 if(!(($act==='create'&&$ac)||(in_array($act,['edit','grade'],true)&&$ae)||($act==='archive'&&$ad))){http_response_code(403);exit('Access denied');}
 try{limit('assignment_admin',(string)$au,60,60);db()->begin_transaction();
 $old=null;if($act!=='create'){$aid=rb9a_num('assignment_id',1,PHP_INT_MAX);$old=one('SELECT * FROM assignments WHERE id=? AND archived_at IS NULL FOR UPDATE',[$aid]);if(!$old)throw new DomainException('Assignment unavailable.');}
 if($act==='grade'){$sid=rb9a_num('submission_id',1,PHP_INT_MAX);$score=rb9a_num('score',0,(int)$old['max_score']);$feedback=trim(field('feedback'));if(mb_strlen($feedback)>10000||!one('SELECT id FROM assignment_submissions WHERE id=? AND assignment_id=? FOR UPDATE',[$sid,$aid]))throw new DomainException('Invalid submission or feedback.');run('UPDATE assignment_submissions SET score=?,feedback=?,graded_by=? WHERE id=? AND assignment_id=?',[$score,$feedback,$au,$sid,$aid]);}
 elseif($act==='archive'){if(field('confirm')!=='yes')throw new DomainException('Confirm archive.');run("UPDATE assignments SET status='inactive',archived_at=UTC_TIMESTAMP(6) WHERE id=?",[$aid]);}
 else{$lecture=rb9a_num('lecture_id',1,PHP_INT_MAX);$title=trim(field('title'));$instructions=trim(field('instructions'));$status=field('status');$score=rb9a_num('max_score',1,100000);$attempt=field('attempt_limit')===''?null:rb9a_num('attempt_limit',1,100);$due=null;
 if($title===''||mb_strlen($title)>191||$instructions===''||mb_strlen($instructions)>15000||!in_array($status,['draft','published','inactive'],true))throw new DomainException('Invalid title, instructions or status.');
 if(field('due_at')!==''){$d=DateTimeImmutable::createFromFormat('!Y-m-d\TH:i',field('due_at'),new DateTimeZone('Asia/Kolkata'));if(!$d||$d->format('Y-m-d\TH:i')!==field('due_at'))throw new DomainException('Invalid due date.');$due=$d->setTimezone(new DateTimeZone('UTC'))->format('Y-m-d H:i:s');}
 if(!one("SELECT id FROM course_lectures WHERE id=? AND status IN ('draft','published')",[$lecture]))throw new DomainException('Lecture unavailable.');
 if($old&&one('SELECT id FROM assignment_submissions WHERE assignment_id=? LIMIT 1',[$aid])&&($lecture!=(int)$old['lecture_id']||$score!=(int)$old['max_score']||$instructions!==$old['instructions']))throw new DomainException('Lecture, instructions and maximum marks are fixed after submissions. Create a new assignment for changed work.');
 $args=[$lecture,$title,$instructions,$due,$score,$status,$attempt];
 if($old)run('UPDATE assignments SET lecture_id=?,title=?,instructions=?,due_at=?,max_score=?,status=?,attempt_limit=? WHERE id=?',[...$args,$aid]);else{run('INSERT INTO assignments(lecture_id,title,instructions,due_at,max_score,status,attempt_limit) VALUES(?,?,?,?,?,?,?)',$args);$aid=(int)db()->insert_id;}}
 run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$au,'assignment.'.$act,'assignments',$aid,ip(),rb_log_details()]);db()->commit();$_SESSION['rb9a_flash']='Saved successfully.';if($act==='archive')$aid=0;
 }catch(Throwable $e){db()->rollback();if(!$e instanceof DomainException)error_log('Assignment manager: '.$e->getMessage());$_SESSION['rb9a_flash']=$e instanceof DomainException?$e->getMessage():'Unable to save assignment.';}
 header('Location: '.rb9a_url($aid?['id'=>$aid,'view'=>$act==='grade'?'submissions':'open']+($act==='grade'?['student_q'=>mb_substr(field('student_q'),0,150),'result_status'=>mb_substr(field('result_status'),0,20),'result_page'=>max(1,(int)field('result_page'))]:[]):[]),true,303);exit;
}
$aflash=$_SESSION['rb9a_flash']??'';unset($_SESSION['rb9a_flash']);
$aid=max(0,(int)($_GET['id']??0));$av=is_string($_GET['view']??null)?$_GET['view']:'open';$aq=is_string($_GET['q']??null)?mb_substr($_GET['q'],0,150):'';$ast=is_string($_GET['status']??null)?$_GET['status']:'';$ap=max(1,min(100000,(int)($_GET['page']??1)));
$aw='a.archived_at IS NULL AND a.title LIKE ?';$aa=['%'.$aq.'%'];if(in_array($ast,['draft','published','inactive'],true)){$aw.=' AND a.status=?';$aa[]=$ast;}
$ar=run('SELECT a.*,l.title lecture FROM assignments a JOIN course_lectures l ON l.id=a.lecture_id WHERE '.$aw.' ORDER BY a.id DESC LIMIT 21 OFFSET ?',[...$aa,($ap-1)*20])->get_result()->fetch_all(MYSQLI_ASSOC);$an=count($ar)>20;$ar=array_slice($ar,0,20);
$as=$aid?one('SELECT * FROM assignments WHERE id=? AND archived_at IS NULL',[$aid]):null;
