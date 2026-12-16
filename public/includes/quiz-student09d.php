<?php
require_once dirname(__DIR__,2).'/functions/quiz-student09d.php';
if(!allowed($uid,'student.learn')||!rb77b_access($uid,$cid))return;
$rb9List=run("SELECT q.id,q.title,l.title lecture FROM quizzes q JOIN course_lectures l ON l.id=q.lecture_id JOIN course_modules m ON m.id=l.module_id WHERE m.course_id=? AND q.status='published' AND l.status='published' AND m.status='published' AND EXISTS(SELECT 1 FROM quiz_questions x WHERE x.quiz_id=q.id AND x.status='active') ORDER BY m.sort_order,l.sort_order,q.id",[$cid])->get_result()->fetch_all(MYSQLI_ASSOC);
// Open the first available quiz by default; explicit selections must belong to this course.
$rb9Id=filter_input(INPUT_GET,'quiz',FILTER_VALIDATE_INT)?:0;
if(!isset($_GET['quiz']) && $rb9List) $rb9Id=(int)$rb9List[0]['id'];
$rb9Part=isset($p['id'])?'&part='.(int)$p['id']:'';
$rb9Url='/student.php?course='.(int)$cid.$rb9Part;

?>
<style>
#learning #rb9s-quizzes{--qbg:#fff;--qink:#24213a;--qline:#e5e1eb;--qmuted:#625d70;background:var(--qbg);color:var(--qink);border:1px solid var(--qline);border-radius:16px;padding:20px;min-width:0;overflow-wrap:anywhere;scroll-margin-top:20px}
body.rb72[data-theme=dark] #learning #rb9s-quizzes{--qbg:#1b1b1b;--qink:#f2f2f2;--qline:#414141;--qmuted:#c6c6c6}
#learning #rb9s-quizzes h2,#learning #rb9s-quizzes h3{background:none;color:var(--qink);padding:0;margin:14px 0 10px}
#learning #rb9s-quizzes .rb9s-action{display:block;width:100%;padding:12px 14px;border:0;border-radius:9px;background:#7025ad;color:#fff;text-align:center;font:inherit;font-weight:600;text-decoration:none;cursor:pointer;white-space:normal}
#learning #rb9s-quizzes .rb9s-open{text-align:left}
#learning #rb9s-quizzes .rb9s-question{display:block;min-width:0;width:100%;margin:12px 0;padding:14px;border:1px solid var(--qline);border-radius:10px}
#learning #rb9s-quizzes .rb9s-question-title{display:block;font-weight:600;margin:0 0 10px}
#learning #rb9s-quizzes label.rb9s-option{display:flex!important;align-items:flex-start;gap:10px;padding:8px 0;width:100%;white-space:normal;cursor:pointer}
#learning #rb9s-quizzes input[type=radio]{appearance:auto;width:20px;height:20px;flex:0 0 20px;margin:2px 0 0;accent-color:#7025ad}
#learning #rb9s-quizzes .rb9s-result{border:1px solid var(--qline);border-radius:10px;padding:14px;margin:12px 0}
#learning #rb9s-quizzes .rb9s-meta{color:var(--qmuted)}
#learning #rb9s-quizzes .rb9s-action:focus-visible{outline:3px solid #a77bea;outline-offset:3px}
@media(max-width:600px){#learning #rb9s-quizzes{padding:12px}}
</style>
<section class="rb77-panel" id="rb9s-quizzes"><h2>Course quizzes</h2>
<?php if(!$rb9List):?><p>No quizzes available yet.</p><?php endif;foreach($rb9List as $item):?><p><a class="rb9s-action rb9s-open" href="<?=h($rb9Url.'&quiz='.(int)$item['id'].'#rb9s-quizzes')?>">Open quiz: <?=h($item['title'])?></a> · <?=h($item['lecture'])?></p><?php endforeach;?>
<?php if($rb9Id && !in_array($rb9Id,array_map(static fn($item)=>(int)$item['id'],$rb9List),true)):?><p role="status">This quiz is unavailable. Select an available quiz above.</p><?php elseif($rb9Id && ($rb9Quiz=rb9s_quiz($cid,$rb9Id))):
$rb9Questions=rb9s_questions($rb9Id);$rb9Count=(int)one('SELECT COUNT(*) n FROM quiz_attempts WHERE quiz_id=? AND user_id=?',[$rb9Id,$uid])['n'];
$rb9History=run('SELECT attempt_no,score,submitted_at FROM quiz_attempts WHERE quiz_id=? AND user_id=? ORDER BY id DESC LIMIT 20',[$rb9Id,$uid])->get_result()->fetch_all(MYSQLI_ASSOC);
$rb9Passed=rb9s_passed($uid,$rb9Id,(int)$rb9Quiz['pass_percent']);
$rb9Retry=isset($_GET['retry']) && $_GET['retry']==='1';
$rb9Remaining=$rb9Quiz['attempt_limit']===null||$rb9Count<(int)$rb9Quiz['attempt_limit'];
?><h3><?=h($rb9Quiz['title'])?></h3><p>Passing score: <?=(int)$rb9Quiz['pass_percent']?>% · Attempts used: <?=$rb9Count?> / <?=h((string)($rb9Quiz['attempt_limit']??'Unlimited'))?></p>
<?php if(isset($_SESSION['rb9s_flash'])):?><p role="status"><?=h($_SESSION['rb9s_flash'])?></p><?php unset($_SESSION['rb9s_flash']);endif;?>
<?php if(!$rb9Passed && $rb9Questions && $rb9Remaining && ($rb9Count===0 || $rb9Retry)):$_SESSION['rb9s_nonce'][$rb9Id]=bin2hex(random_bytes(32));?>
<form method="post" action="<?=h($rb9Url.'&quiz='.$rb9Id.'#rb9s-quizzes')?>"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="action" value="quiz_submit"><input type="hidden" name="course_id" value="<?=$cid?>"><input type="hidden" name="quiz_id" value="<?=$rb9Id?>"><input type="hidden" name="quiz_nonce" value="<?=h($_SESSION['rb9s_nonce'][$rb9Id])?>">
<?php foreach($rb9Questions as $i=>$q):?><div class="rb9s-question" role="group" aria-labelledby="rb9s-q-<?= (int)$q['id']?>"><div class="rb9s-question-title" id="rb9s-q-<?= (int)$q['id']?>"><?=($i+1)?>. <?=h($q['question'])?> (<?=(int)$q['points']?> points)</div><?php foreach(run('SELECT id,answer FROM quiz_options WHERE question_id=? ORDER BY id',[$q['id']])->get_result()->fetch_all(MYSQLI_ASSOC) as $o):?><label class="rb9s-option"><input type="radio" required name="answers[<?=(int)$q['id']?>]" value="<?=(int)$o['id']?>"> <?=h($o['answer'])?></label><?php endforeach;?></div><?php endforeach;?><button class="rb9s-action" type="submit">Submit Quiz</button></form>
<?php else: unset($_SESSION['rb9s_nonce'][$rb9Id]);?><div class="rb9s-result" role="status">
<?php if($rb9Passed):?><strong>Quiz completed — Passed</strong><p>You have already passed this quiz. No further attempts are required.</p>
<?php elseif(!$rb9Questions):?><p>No active questions available.</p>
<?php elseif(!$rb9Remaining):?><p>Attempt limit reached.</p>
<?php else:?><strong>Attempt completed</strong><p>Review your score below. You can try again if you wish.</p><a class="rb9s-action" href="<?=h($rb9Url.'&quiz='.$rb9Id.'&retry=1#rb9s-quizzes')?>">Retry Quiz</a><?php endif;?></div><?php endif;?>
<h3>Your latest attempts</h3><?php if(!$rb9History):?><p>No attempts yet.</p><?php endif; foreach($rb9History as $a):?><p>Attempt <?=(int)$a['attempt_no']?> · <?=h((string)($a['score']??'Pending'))?>% · <?= $a['score']===null?'Pending':((int)$a['score']>=(int)$rb9Quiz['pass_percent']?'Passed':'Not passed')?></p><?php endforeach;?>
<?php endif;?></section>
