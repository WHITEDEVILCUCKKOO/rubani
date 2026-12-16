<?php
require_once __DIR__.'/progress77.php';
function rb9f_assignment(int $cid,int $aid): ?array {
 return one("SELECT a.* FROM assignments a JOIN course_lectures l ON l.id=a.lecture_id JOIN course_modules m ON m.id=l.module_id WHERE a.id=? AND m.course_id=? AND a.status='published' AND a.archived_at IS NULL AND l.status='published' AND m.status='published'",[$aid,$cid]);
}
function rb9f_submit(int $uid): void {
 post_guard(); $cid=filter_var(field('course_id'),FILTER_VALIDATE_INT);$aid=filter_var(field('assignment_id'),FILTER_VALIDATE_INT);
 if(!$cid||!$aid||!allowed($uid,'student.learn')){http_response_code(403);exit;}
 $path=null;$committed=false;
 try{limit('assignment_submit',(string)$uid,10,60);db()->begin_transaction();
 if(!one('SELECT id FROM users WHERE id=? FOR UPDATE',[$uid])||!one('SELECT id FROM assignments WHERE id=? FOR UPDATE',[$aid])||!rb77b_access($uid,$cid)||!($a=rb9f_assignment($cid,$aid)))throw new DomainException('Assignment unavailable.');
 if($a['due_at']!==null && strtotime($a['due_at'].' UTC')<=time())throw new DomainException('Deadline passed.');
 $nonce=field('assignment_nonce');if(!isset($_SESSION['rb9f_nonce'][$aid])||!hash_equals($_SESSION['rb9f_nonce'][$aid],$nonce))throw new DomainException('Form expired. Reload the page.');
 $n=one('SELECT COUNT(*) n,COALESCE(MAX(attempt_no),0) last_no FROM assignment_submissions WHERE assignment_id=? AND user_id=?',[$aid,$uid]);
 if($a['attempt_limit']!==null&&(int)$n['n']>=(int)$a['attempt_limit'])throw new DomainException('Submission limit reached.');
 $answer=trim(field('answer'));if(mb_strlen($answer)>15000)throw new DomainException('Answer too long.');$key=null;$name=null;
 $f=$_FILES['attachment']??null;if($f&&$f['error']!==UPLOAD_ERR_NO_FILE){if($f['error']!==UPLOAD_ERR_OK||!is_uploaded_file($f['tmp_name'])||$f['size']>5*1024*1024||$f['size']<1)throw new DomainException('Upload failed or exceeds 5 MB.');
 $mime=(new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']);$ext=['application/pdf'=>'pdf','text/plain'=>'txt','image/png'=>'png','image/jpeg'=>'jpg'][$mime]??null;if(!$ext)throw new DomainException('Only PDF, TXT, PNG and JPG allowed.');
 $dir=dirname(__DIR__).'/storage/private/assignments';if(!is_dir($dir)&&!mkdir($dir,0700,true))throw new RuntimeException('Storage unavailable');$key=bin2hex(random_bytes(32));$name='assignment.'.$ext;$path=$dir.'/'.$key;if(!move_uploaded_file($f['tmp_name'],$path))throw new RuntimeException('Upload failed');}
 if($answer===''&&!$key)throw new DomainException('Enter an answer or attach a file.');
 run('INSERT INTO assignment_submissions(assignment_id,user_id,answer,attempt_no,attachment_key,attachment_name) VALUES(?,?,?,?,?,?)',[$aid,$uid,$answer,(int)$n['last_no']+1,$key,$name]);db()->commit();$committed=true;unset($_SESSION['rb9f_nonce'][$aid]);$_SESSION['rb9f_flash']='Assignment submitted successfully.';
 }catch(Throwable $e){if(!$committed){db()->rollback();if($path&&is_file($path))unlink($path);}if(!$e instanceof DomainException)error_log('Assignment submit: '.$e->getMessage());$_SESSION['rb9f_flash']=$e instanceof DomainException?$e->getMessage():'Unable to submit assignment.';}
 header('Location: /student.php?course='.$cid.'&assignment='.$aid.'#rb9f-assignments',true,303);exit;
}
