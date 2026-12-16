<?php

if (!$u || !privileged((int)$u['id']) || !allowed((int)$u['id'],'quizzes.view')) {http_response_code(403); exit('Access denied');}
$uid=(int)$u['id'];
$rb9View=is_string($_GET['view']??null)&&in_array($_GET['view'],['open','edit','questions','preview','results'],true)?$_GET['view']:'open';
header("Cache-Control: no-store");
$canDelete=allowed($uid,'quizzes.delete'); $canCreate=allowed($uid,'quizzes.create'); $canUpdate=allowed($uid,'quizzes.update');
function rb9q_int(string $key,int $min,int $max): int {
    $v=filter_var(field($key),FILTER_VALIDATE_INT,['options'=>['min_range'=>$min,'max_range'=>$max]]);
    if($v===false) throw new DomainException('Invalid '.$key); return $v;
}
function rb9q_status(string $key,array $valid): string { $v=field($key); if(!in_array($v,$valid,true)) throw new DomainException('Invalid status.'); return $v; }
function rb9q_log(int $uid,string $event,int $id): void {
    run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$uid,$event,'quizzes',$id,ip(),rb_log_details()]);
}
if ($_SERVER['REQUEST_METHOD']==='POST') {
    post_guard(); $action=field('action');
    if (!(($action==='create' && $canCreate)||(in_array($action,['question','edit','edit_question','status'],true) && $canUpdate)|| (in_array($action,['delete','delete_question'],true) && $canDelete))) {http_response_code(403);exit('Access denied');}
    $id=0;
    try {
        limit('quiz_admin',(string)$uid,60,60);
        db()->begin_transaction();
        if($action==='create') {
            $lecture=rb9q_int('lecture_id',1,PHP_INT_MAX); $title=trim(field('title'));
            $pass=rb9q_int('pass_percent',1,100); $attempts=field('attempt_limit')===''?null:rb9q_int('attempt_limit',1,100);
            if($title===''||mb_strlen($title)>191) throw new DomainException('Enter a title (maximum 191 characters).');
            if(!one("SELECT id FROM course_lectures WHERE id=? AND status IN ('draft','published') FOR UPDATE",[$lecture])) throw new DomainException('Lecture unavailable.');
            run('INSERT INTO quizzes(lecture_id,title,pass_percent,attempt_limit,status) VALUES(?,?,?,?,?)',[$lecture,$title,$pass,$attempts,rb9q_status('status',['draft','inactive'])]);
            $id=(int)db()->insert_id; rb9q_log($uid,'quiz.created',$id);
        } else {
            $id=rb9q_int('quiz_id',1,PHP_INT_MAX);
            if(!($locked=one('SELECT * FROM quizzes WHERE id=? AND archived_at IS NULL FOR UPDATE',[$id]))) throw new DomainException('Quiz unavailable.');
            if($action==='status') { $status=field('status'); if(!in_array($status,['draft','published','inactive'],true)) throw new DomainException('Invalid status.'); if($status==='published' && !one("SELECT id FROM quiz_questions WHERE quiz_id=? AND status='active' LIMIT 1",[$id])) throw new DomainException('Add a question first.'); run('UPDATE quizzes SET status=? WHERE id=?',[$status,$id]); rb9q_log($uid,'quiz.status',$id); } else {
            $hasAttempts=(bool)one('SELECT id FROM quiz_attempts WHERE quiz_id=? LIMIT 1',[$id]);
            // No student attempts exist: allow admin changes directly, but retain at least one active question in published quizzes.
            if($action==='edit') { $title=trim(field('title')); if($title===''||mb_strlen($title)>191) throw new DomainException('Invalid title.');  $lecture=rb9q_int('lecture_id',1,PHP_INT_MAX); if(!one("SELECT id FROM course_lectures WHERE id=? AND status IN ('draft','published') FOR UPDATE",[$lecture])) throw new DomainException('Lecture unavailable.'); $status=rb9q_status('status',['draft','published','inactive']); if($hasAttempts && ($lecture!==(int)$locked['lecture_id'] || rb9q_int('pass_percent',1,100)!==(int)$locked['pass_percent'])) throw new DomainException('Lecture and passing score cannot change after attempts.'); if($status==='published'&&!one("SELECT id FROM quiz_questions WHERE quiz_id=? AND status='active' LIMIT 1",[$id])) throw new DomainException('Add an active question first.'); run('UPDATE quizzes SET lecture_id=?,status=?,title=?,pass_percent=?,attempt_limit=? WHERE id=?',[$lecture,$status,$title,rb9q_int('pass_percent',1,100),field('attempt_limit')===''?null:rb9q_int('attempt_limit',1,100),$id]); rb9q_log($uid,'quiz.updated',$id); }
            elseif($action==='delete'||$action==='delete_question') { if(field('confirm')!=='yes') throw new DomainException('Confirm deletion.'); if($action==='delete'){run("UPDATE quizzes SET status='inactive', archived_at=UTC_TIMESTAMP(6) WHERE id=?",[$id]);rb9q_log($uid,'quiz.archived',$id);$id=0;}else{$qid=rb9q_int('question_id',1,PHP_INT_MAX);if(!one('SELECT id FROM quiz_questions WHERE id=? AND quiz_id=? AND archived_at IS NULL',[$qid,$id]))throw new DomainException('Question unavailable.');run("UPDATE quiz_questions SET status='inactive',archived_at=UTC_TIMESTAMP(6) WHERE id=?",[$qid]);rb9q_log($uid,'quiz.question.archived',$id);} }

            else { $questionStatus=rb9q_status('question_status',['draft','active','inactive']); $question=trim(field('question')); $points=rb9q_int('points',1,100); $correct=rb9q_int('correct',1,4);
            if($question===''||mb_strlen($question)>2000) throw new DomainException('Enter a valid question.');
            $options=[]; for($i=1;$i<=4;$i++){ $v=trim(field('option'.$i)); if($v===''||mb_strlen($v)>1000) throw new DomainException('Enter all four options.'); $options[]=$v; }
            if(count(array_unique(array_map('mb_strtolower',$options)))!==4) throw new DomainException('Options must be distinct.');
            $r=one('SELECT COUNT(*) n, COALESCE(MAX(sort_order),0) s FROM quiz_questions WHERE quiz_id=? AND archived_at IS NULL',[$id]);
            if($action==='question' && (int)$r['n']>=100) throw new DomainException('Maximum 100 questions.');
            if($action==='edit_question'){ $qid=rb9q_int('question_id',1,PHP_INT_MAX); if(!($oldQ=one('SELECT * FROM quiz_questions WHERE id=? AND quiz_id=? AND archived_at IS NULL',[$qid,$id]))) throw new DomainException('Question unavailable.'); run("UPDATE quiz_questions SET status='inactive',archived_at=UTC_TIMESTAMP(6) WHERE id=?",[$qid]); $sort=(int)$oldQ['sort_order']; } else { $sort=(int)$r['s']+1; }
            run('INSERT INTO quiz_questions(quiz_id,question,points,sort_order,status) VALUES(?,?,?,?,?)',[$id,$question,$points,$sort,$questionStatus]); $qid=(int)db()->insert_id;
            foreach($options as $i=>$v) run('INSERT INTO quiz_options(question_id,answer,is_correct) VALUES(?,?,?)',[$qid,$v,(int)($i+1===$correct)]);
            rb9q_log($uid,'quiz.question.saved',$id); } }
        }
        if($id && one("SELECT id FROM quizzes WHERE id=? AND status='published'",[$id]) && !one("SELECT id FROM quiz_questions WHERE quiz_id=? AND status='active' LIMIT 1",[$id])) throw new DomainException('Published quiz needs at least one active question. Set quiz to Draft first.');
        db()->commit(); $_SESSION['rb9q_flash']='Saved successfully.';
    } catch(Throwable $e) {db()->rollback(); if(!$e instanceof DomainException) error_log('Quiz manager: '.$e->getMessage()); $_SESSION['rb9q_flash']=$e instanceof DomainException?$e->getMessage():'Unable to save.';}
    header('Location: /crm.php?'.http_build_query(['module'=>'quiz_manager','id'=>$id,'view'=>$rb9View]).($id?'#rb9q-detail':''),true,303);exit;
}
$id=filter_var($_GET['id']??0,FILTER_VALIDATE_INT,['options'=>['min_range'=>1]])?:0;
$rb9Search=is_string($_GET['q']??null)?mb_substr(trim($_GET['q']),0,150):''; $rb9Status=is_string($_GET['status']??null)?$_GET['status']:''; $rb9Where=' WHERE q.archived_at IS NULL AND q.title LIKE ?'; $rb9Args=['%'.$rb9Search.'%']; if(in_array($rb9Status,['draft','published','inactive'],true)){ $rb9Where.=' AND q.status=?';$rb9Args[]=$rb9Status;}
$page=max(1,min(100000,(int)($_GET['page']??1))); $offset=($page-1)*20;
$quizzes=run('SELECT q.*,l.title lecture FROM quizzes q JOIN course_lectures l ON l.id=q.lecture_id '.$rb9Where.' ORDER BY q.id DESC LIMIT 21 OFFSET ?',[...$rb9Args,$offset])->get_result()->fetch_all(MYSQLI_ASSOC);
$rb9Next=count($quizzes)>20; $quizzes=array_slice($quizzes,0,20);
$quiz=$id?one('SELECT * FROM quizzes WHERE id=? AND archived_at IS NULL',[$id]):null;
$rb9Locked=$quiz && ( one('SELECT id FROM quiz_attempts WHERE quiz_id=? LIMIT 1',[$id]));
$flash=$_SESSION['rb9q_flash']??'';unset($_SESSION['rb9q_flash']);
