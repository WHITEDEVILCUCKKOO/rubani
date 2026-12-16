<?php
// Student quiz access and grading. Scores are integer percentages, rounded down.
function rb9s_quiz(int $cid,int $qid): ?array {
 return one("SELECT q.* FROM quizzes q JOIN course_lectures l ON l.id=q.lecture_id JOIN course_modules m ON m.id=l.module_id WHERE q.id=? AND m.course_id=? AND q.status='published' AND l.status='published' AND m.status='published'",[$qid,$cid]);
}
function rb9s_questions(int $qid): array {
 return run("SELECT id,question,points FROM quiz_questions WHERE quiz_id=? AND status='active' ORDER BY sort_order,id",[$qid])->get_result()->fetch_all(MYSQLI_ASSOC);
}
function rb9s_passed(int $uid,int $qid,int $pass): bool {
 return (bool)one('SELECT id FROM quiz_attempts WHERE quiz_id=? AND user_id=? AND submitted_at IS NOT NULL AND score>=? LIMIT 1',[$qid,$uid,$pass]);
}
function rb9s_submit(int $uid): void {
 post_guard(); require_once __DIR__.'/progress77.php';
 $cid=filter_var($_POST['course_id']??null,FILTER_VALIDATE_INT); $qid=filter_var($_POST['quiz_id']??null,FILTER_VALIDATE_INT);
 if(!$cid||!$qid||!allowed($uid,'student.learn')) {http_response_code(403);exit('Quiz access denied.');}
 $url='/student.php?course='.$cid.'&quiz='.$qid.'#rb9s-quizzes';
 try {
  limit('quiz_submit',(string)$uid,20,60);
  db()->begin_transaction();
  if(!one('SELECT id FROM users WHERE id=? FOR UPDATE',[$uid])) throw new DomainException('Student unavailable.');
  if(!one('SELECT id FROM quizzes WHERE id=? FOR UPDATE',[$qid])||!rb77b_access($uid,$cid)||!($quiz=rb9s_quiz($cid,$qid))) throw new DomainException('Quiz unavailable.');
  if(rb9s_passed($uid,$qid,(int)$quiz['pass_percent'])) throw new DomainException('You have already passed this quiz.');
  $nonce=$_POST['quiz_nonce']??null;
  if(!is_string($nonce)||!isset($_SESSION['rb9s_nonce'][$qid])||!hash_equals($_SESSION['rb9s_nonce'][$qid],$nonce)) throw new DomainException('Form expired. Reload the quiz.');
  $attempt=one('SELECT COUNT(*) n,COALESCE(MAX(attempt_no),0) last_no FROM quiz_attempts WHERE quiz_id=? AND user_id=?',[$qid,$uid]);
  if($quiz['attempt_limit']!==null&&(int)$attempt['n']>=(int)$quiz['attempt_limit']) throw new DomainException('Attempt limit reached.');
  $questions=rb9s_questions($qid); $answers=$_POST['answers']??[];
  if(!$questions||!is_array($answers)||count($answers)!==count($questions)) throw new DomainException('Answer every question.');
  $total=0;$earned=0;$selected=[];
  foreach($questions as $q){$id=(int)$q['id'];$option=filter_var($answers[$id]??null,FILTER_VALIDATE_INT); if(!$option||!($row=one('SELECT id,is_correct FROM quiz_options WHERE id=? AND question_id=?',[$option,$id]))) throw new DomainException('Invalid answer. Reload the quiz.'); $total+=(int)$q['points']; if((int)$row['is_correct']===1)$earned+=(int)$q['points'];$selected[]=$option;}
  if($total<=0) throw new DomainException('Quiz has no marks.');
  $score=intdiv($earned*100,$total);
  run('INSERT INTO quiz_attempts(quiz_id,user_id,attempt_no,score,submitted_at) VALUES(?,?,?,?,UTC_TIMESTAMP(6))',[$qid,$uid,(int)$attempt['last_no']+1,$score]);$aid=(int)db()->insert_id;
  foreach($selected as $option)run('INSERT INTO quiz_answers(attempt_id,option_id) VALUES(?,?)',[$aid,$option]);
  db()->commit();unset($_SESSION['rb9s_nonce'][$qid]);$_SESSION['rb9s_flash']='Quiz submitted. Score: '.$score.'%. '.($score>=(int)$quiz['pass_percent']?'Passed.':'Not passed.');
 }catch(Throwable $e){db()->rollback();if(!$e instanceof DomainException)error_log('Quiz submit: '.$e->getMessage());$_SESSION['rb9s_flash']=$e instanceof DomainException?$e->getMessage():'Unable to submit quiz.';}
 header('Location: '.$url,true,303);exit;
}
