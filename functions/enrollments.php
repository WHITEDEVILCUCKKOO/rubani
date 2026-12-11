<?php
// Manual grants only. Paid and subscription grants remain controlled by their own workflows.
function rb73_handle(int $actor): void {
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') return;
    post_guard();
    $action = field('action');
    $perm = ['grant'=>'create','extend'=>'update','restore'=>'update','revoke'=>'delete'][$action] ?? '';
    if (!$perm || !allowed($actor, 'enrollments.'.$perm)) { http_response_code(403); exit('Access denied'); }
    try {
        db()->begin_transaction();
        $days = field('days');
        if ($days !== '' && (!ctype_digit($days) || (int)$days > 36500)) throw new DomainException('Invalid validity.');
        if ($action === 'grant') {
            $uid=(int)field('user_id'); $cid=(int)field('course_id');
            $student=one("SELECT id FROM users WHERE id=? AND status='active' FOR UPDATE",[$uid]);
            if (!$student || !has_role($uid,'student') || privileged($uid)) throw new DomainException('Select an active student.');
            $course=one("SELECT id,validity_days FROM courses WHERE id=? AND status='published'",[$cid]);
            if (!$course) throw new DomainException('Select a published course.');
            if (one("SELECT id FROM enrollments WHERE user_id=? AND course_id=? AND revoked_at IS NULL AND (ends_at IS NULL OR ends_at>UTC_TIMESTAMP())",[$uid,$cid])) throw new DomainException('An active or scheduled grant already exists.');
            $n=$days===''?$course['validity_days']:(int)$days;
            $end=$n===null || (int)$n===0 ? null : gmdate('Y-m-d H:i:s',time()+(int)$n*86400);
            run("INSERT INTO enrollments(user_id,course_id,source,grant_key,starts_at,ends_at) VALUES (?,?,'manual',?,UTC_TIMESTAMP(6),?)",[$uid,$cid,bin2hex(random_bytes(32)),$end]);
            $id=(int)db()->insert_id;
        } else {
            $id=(int)field('id');
            $r=one("SELECT * FROM enrollments WHERE id=? AND source='manual' FOR UPDATE",[$id]);
            if (!$r) throw new DomainException('Only manual grants can be modified here.');
            if ($action==='revoke') run('UPDATE enrollments SET revoked_at=UTC_TIMESTAMP(6) WHERE id=?',[$id]);
            elseif ($action==='restore') {
                if (!$r['revoked_at']) throw new DomainException('Grant is not revoked.');
                if ($r['ends_at']!==null && strtotime($r['ends_at'].' UTC')<=time()) throw new DomainException('Extend the expired grant before restoring.');
                run('UPDATE enrollments SET revoked_at=NULL WHERE id=?',[$id]);
            } else {
                if ($days==='') throw new DomainException('Enter extension days or 0 for lifetime.');
                if ($r['ends_at']===null && (int)$days>0) throw new DomainException('Grant already has lifetime access.');
                $end=(int)$days===0?null:gmdate('Y-m-d H:i:s',max(time(),strtotime($r['ends_at'].' UTC'),strtotime($r['starts_at'].' UTC'))+(int)$days*86400);
                run('UPDATE enrollments SET ends_at=? WHERE id=?',[$end,$id]);
            }
        }
        run('INSERT INTO enrollment_logs(enrollment_id,actor_id,event,details) VALUES (?,?,?,?)',[$id,$actor,$action,json_encode(['days'=>$days])]);
        db()->commit(); $_SESSION['rb73_message']='Enrollment updated.';
    } catch (Throwable $e) { db()->rollback(); error_log($e->getMessage()); $_SESSION['rb73_message']=$e instanceof DomainException?$e->getMessage():'Enrollment operation failed.'; }
    header('Location: /crm.php?module=enrollments'); exit;
}
