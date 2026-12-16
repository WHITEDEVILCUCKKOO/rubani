<?php
// Read-only student detail tabs. Each query is scoped to the validated student and permission.
if ($t!=='students' || $rbPanel!=='view' || !$rbSelected || !allowed($rbActor,'students.view')) return;
$rb09id=(int)$rbSelected['id'];
$rb09tabs=['courses'=>['enrollments.view','Courses'], 'payments'=>['payment.view','Payments'], 'refunds'=>['refund.view','Refunds'], 'progress'=>['learning_progress.view','Learning progress'], 'devices'=>['devices.view','Devices'], 'sessions'=>['student_sessions.view','Sessions']];
$rb09tab=is_string($_GET['detail']??null)?$_GET['detail']:'courses';
$rb09page=max(1,min(100000,(int)($_GET['detail_page']??1)));
$rb09link=static fn($tab,$page=1)=>'?'.http_build_query(['module'=>'students','view'=>$rb09id,'detail'=>$tab,'detail_page'=>$page]);
?>
<h3>Student records</h3>
<?php if(allowed($rbActor,'enrollments.view')):
$rb09counts=one("SELECT COUNT(*) total,COALESCE(SUM(revoked_at IS NOT NULL),0) revoked,COALESCE(SUM(revoked_at IS NULL AND ends_at<=UTC_TIMESTAMP()),0) expired FROM enrollments WHERE user_id=?",[$rb09id]); ?>
<p>Enrollment records: <?= (int)$rb09counts['total'] ?> · Revoked: <?= (int)$rb09counts['revoked'] ?> · Expired (not revoked): <?= (int)$rb09counts['expired'] ?></p>
<?php endif ?>
<p><?php foreach($rb09tabs as $key=>$tab): if(!allowed($rbActor,$tab[0])) continue; ?><a href="<?= h($rb09link($key)) ?>"><?= h($tab[1]) ?></a> &nbsp; <?php endforeach ?></p>
<?php
if (!isset($rb09tabs[$rb09tab]) || !allowed($rbActor,$rb09tabs[$rb09tab][0])) return;
$rb09queries=[
'courses'=>"SELECT c.title AS Course,e.source AS Source,e.starts_at AS Start_UTC,e.ends_at AS Expiry_UTC,CASE WHEN e.revoked_at IS NOT NULL THEN 'Revoked' WHEN e.source='purchase' AND EXISTS(SELECT 1 FROM order_items i JOIN orders o ON o.id=i.order_id WHERE i.id=e.order_item_id AND (o.status='refunded' OR EXISTS(SELECT 1 FROM payments p WHERE p.order_id=o.id AND p.status='completed' AND p.verified_at IS NOT NULL AND (SELECT COALESCE(SUM(r.amount_minor),0) FROM refunds r WHERE r.payment_id=p.id AND r.status IN ('approved','processing','pending','completed'))>=p.amount_minor))) THEN 'Refund blocked' WHEN e.starts_at>UTC_TIMESTAMP() THEN 'Scheduled' WHEN e.ends_at<=UTC_TIMESTAMP() THEN 'Expired' ELSE 'Active' END AS Status FROM enrollments e JOIN courses c ON c.id=e.course_id WHERE e.user_id=? ORDER BY e.id DESC",
'payments'=>"SELECT o.order_no AS Order_number,p.merchant_txn_id AS Merchant_reference,p.gateway_txn_id AS Gateway_reference,p.provider AS Provider,p.currency AS Currency,p.amount_minor/100 AS Amount,p.status AS Status,p.verified_at AS Verified_UTC FROM payments p JOIN orders o ON o.id=p.order_id WHERE o.user_id=? ORDER BY p.id DESC",
'refunds'=>"SELECT o.order_no AS Order_number,r.refund_no AS Refund_number,r.gateway_ref AS Gateway_reference,r.amount_minor/100 AS Amount,p.currency AS Currency,r.status AS Status,r.reason AS Reason,r.updated_at AS Updated_UTC FROM refunds r JOIN payments p ON p.id=r.payment_id JOIN orders o ON o.id=p.order_id WHERE o.user_id=? ORDER BY r.id DESC",
'devices'=>"SELECT id AS Device_ID,label AS Device,last_seen_at AS Last_seen_UTC,CASE WHEN revoked_at IS NULL THEN 'Registered' ELSE 'Revoked' END AS Status FROM user_devices WHERE user_id=? ORDER BY id DESC",
'sessions'=>"SELECT id AS Session_ID,device_id AS Device_ID,last_seen_at AS Last_seen_UTC,expires_at AS Expiry_UTC FROM user_sessions WHERE user_id=? AND revoked_at IS NULL AND expires_at>UTC_TIMESTAMP() AND last_seen_at>DATE_SUB(UTC_TIMESTAMP(),INTERVAL ".(int)setting('session_idle_seconds',1800)." SECOND) ORDER BY id DESC",
'progress'=>"SELECT c.title AS Course,l.title AS Lecture,x.watched_ms AS Watched_ms,x.completed_at AS Completed_UTC,x.updated_at AS Updated_UTC FROM lecture_progress x JOIN course_lectures l ON l.id=x.lecture_id JOIN course_modules m ON m.id=l.module_id JOIN courses c ON c.id=m.course_id WHERE x.user_id=? ORDER BY x.id DESC"];
if ($rb09tab==='progress') {
$rb09summary=run("SELECT c.title,COUNT(DISTINCT l.id) total,COUNT(DISTINCT CASE WHEN x.completed_at IS NOT NULL THEN l.id END) completed,MAX(x.updated_at) last_activity FROM courses c LEFT JOIN course_modules m ON m.course_id=c.id AND m.status='published' LEFT JOIN course_lectures l ON l.module_id=m.id AND l.status='published' LEFT JOIN lecture_progress x ON x.lecture_id=l.id AND x.user_id=? WHERE EXISTS(SELECT 1 FROM enrollments e WHERE e.course_id=c.id AND e.user_id=?) GROUP BY c.id,c.title ORDER BY c.id DESC LIMIT 20 OFFSET ".(($rb09page-1)*20),[$rb09id,$rb09id])->get_result();
while($v=$rb09summary->fetch_assoc()): $pct=$v['total']?round(100*$v['completed']/$v['total']):0; ?>
<p><?= h($v['title']) ?> — <?= $pct ?>% (<?= (int)$v['completed'] ?>/<?= (int)$v['total'] ?> published lectures; <?= (int)$v['total']-(int)$v['completed'] ?> remaining) <progress max="100" value="<?= $pct ?>"></progress></p>
<?php endwhile; }
if ($rb09tab==='devices'): ?><p><a href="?module=device_settings&amp;student=<?= $rb09id ?>">View individual device settings</a></p><?php endif;
if ($rb09tab==='sessions' && allowed($rbActor,'student_sessions.terminate')): ?><p><a href="?module=student_sessions&amp;q=<?= h(rawurlencode($rbSelected['username'])) ?>">Manage sessions / force logout</a></p><?php endif;
$rb09rows=run($rb09queries[$rb09tab].' LIMIT 21 OFFSET '.(($rb09page-1)*20),[$rb09id])->get_result()->fetch_all(MYSQLI_ASSOC);
?>
<div class="rb04-table-wrap"><table><thead><tr><?php foreach(array_keys($rb09rows[0]??[]) as $heading): ?><th><?= h(str_replace('_',' ',str_replace('_UTC','_IST',$heading))) ?></th><?php endforeach ?></tr></thead><tbody><?php foreach(array_slice($rb09rows,0,20) as $record): ?><tr><?php foreach($record as $key=>$value): ?><td><?= h($value!==null && str_ends_with($key,'_UTC') ? (new DateTimeImmutable($value,new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y H:i') : (string)($value??($key==='Expiry_UTC' && $rb09tab==='courses'?'Lifetime':'—'))) ?></td><?php endforeach ?></tr><?php endforeach ?></tbody></table></div>
<?php if(!$rb09rows): ?><p>No records found.</p><?php endif ?>
<?php if($rb09page>1): ?><a href="<?= h($rb09link($rb09tab,$rb09page-1)) ?>">Previous</a><?php endif ?>
<?php if(count($rb09rows)>20): ?><a href="<?= h($rb09link($rb09tab,$rb09page+1)) ?>">Next</a><?php endif ?>
