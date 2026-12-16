<?php
// Manual grants and verified purchase validity; subscription grants remain separate.
function rb73_handle(int $actor): void {
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') return;
    post_guard();
    $action = field('action');
    $perm = ['grant'=>'create','extend'=>'update','edit_validity'=>'update','restore'=>'update','revoke'=>'delete'][$action] ?? '';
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
            $target=one("SELECT user_id,source,order_item_id FROM enrollments WHERE id=?",[$id]);
            if (!$target) throw new DomainException('Enrollment unavailable.');
            one('SELECT id FROM users WHERE id=? FOR UPDATE',[(int)$target['user_id']]);
            // Lock order and verified payment before enrollment, matching refund processing order.
            if ($target['source']==='purchase') {
                if (!in_array($action,['extend','edit_validity'],true)) throw new DomainException('Purchase access cannot be revoked or restored here.');
                $link=one('SELECT order_id FROM order_items WHERE id=?',[$target['order_item_id']]);
                if (!$link) throw new DomainException('Purchase unavailable.');
                $order=one('SELECT * FROM orders WHERE id=? FOR UPDATE',[$link['order_id']]);
                if (!$order || $order['status']!=='paid' || (int)$order['user_id']!==(int)$target['user_id']) throw new DomainException('Purchase is not eligible.');
                $payment=one("SELECT id,amount_minor FROM payments WHERE order_id=? AND status='completed' AND verified_at IS NOT NULL AND provider='phonepe' AND currency='INR' AND amount_minor=? FOR UPDATE",[$order['id'],$order['total_minor']]);
                if (!$payment) throw new DomainException('Verified payment required.');
                $refunds=run("SELECT amount_minor FROM refunds WHERE payment_id=? AND status IN ('approved','processing','pending','completed') FOR UPDATE",[$payment['id']])->get_result();
                $sum=0; foreach($refunds as $refund) $sum+=(int)$refund['amount_minor'];
                if ($sum >= (int)$payment['amount_minor']) throw new DomainException('Full refund prevents validity changes.');
            }
            $r=one("SELECT * FROM enrollments WHERE id=? FOR UPDATE",[$id]);
            if (!$r || !in_array($r['source'],['manual','purchase'],true) || $r['source']!==$target['source'] || ($r['source']==='purchase' && ($r['revoked_at']!==null || $r['order_item_id']!==$target['order_item_id']))) throw new DomainException('Enrollment is not eligible.');
            $reason=trim(field('reason'));
            if ($action==='edit_validity' && ($reason==='' || strlen($reason)>1000)) throw new DomainException('Enter a reason (maximum 1000 bytes).');
            if ($action==='edit_validity') {
                $mode=field('validity_mode');
                if ($mode==='lifetime') $end=null;
                elseif ($mode==='days') {
                    if ($days==='' || (int)$days<1) throw new DomainException('Enter positive validity days.');
                    $end=gmdate('Y-m-d H:i:s',max(time(),strtotime($r['starts_at'].' UTC'))+(int)$days*86400);
                } elseif ($mode==='date') {
                    $raw=field('expiry_date');
                    $date=DateTimeImmutable::createFromFormat('!Y-m-d',$raw,new DateTimeZone('Asia/Kolkata'));
                    if (!$date || $date->format('Y-m-d')!==$raw) throw new DomainException('Invalid expiry date.');
                    $date=$date->modify('+1 day')->setTimezone(new DateTimeZone('UTC'));
                    if ($date->getTimestamp()<=max(time(),strtotime($r['starts_at'].' UTC')) || $date->getTimestamp()>time()+36501*86400) throw new DomainException('Expiry must follow the start date and be within 36500 days.');
                    $end=$date->format('Y-m-d H:i:s');
                } else throw new DomainException('Invalid validity type.');
                run('UPDATE enrollments SET ends_at=? WHERE id=?',[$end,$id]);
            } elseif ($action==='revoke') run('UPDATE enrollments SET revoked_at=UTC_TIMESTAMP(6) WHERE id=?',[$id]);
            elseif ($action==='restore') {
                if (!$r['revoked_at']) throw new DomainException('Grant is not revoked.');
                if ($r['ends_at']!==null && strtotime($r['ends_at'].' UTC')<=time()) throw new DomainException('Extend the expired grant before restoring.');
                if (one('SELECT id FROM enrollments WHERE user_id=? AND course_id=? AND id<>? AND revoked_at IS NULL AND (ends_at IS NULL OR ends_at>UTC_TIMESTAMP())',[(int)$r['user_id'],(int)$r['course_id'],$id])) throw new DomainException('Another active or scheduled grant exists.');
                run('UPDATE enrollments SET revoked_at=NULL WHERE id=?',[$id]);
            } else {
                if ($days==='') throw new DomainException('Enter extension days or 0 for lifetime.');
                if ($r['ends_at']===null && (int)$days>0) throw new DomainException('Grant already has lifetime access.');
                $end=(int)$days===0?null:gmdate('Y-m-d H:i:s',max(time(),strtotime($r['ends_at'].' UTC'),strtotime($r['starts_at'].' UTC'))+(int)$days*86400);
                run('UPDATE enrollments SET ends_at=? WHERE id=?',[$end,$id]);
            }
        }
        run('INSERT INTO enrollment_logs(enrollment_id,actor_id,event,details) VALUES (?,?,?,?)',[$id,$actor,$action,json_encode(['days'=>$days,'reason'=>$reason??'','before'=>isset($r)?['ends_at'=>$r['ends_at'],'revoked_at'=>$r['revoked_at']]:null,'after'=>one('SELECT ends_at,revoked_at FROM enrollments WHERE id=?',[$id])],JSON_THROW_ON_ERROR)]);
        db()->commit(); $_SESSION['rb73_message']='Enrollment updated.';
    } catch (Throwable $e) { db()->rollback(); error_log($e->getMessage()); $_SESSION['rb73_message']=$e instanceof DomainException?$e->getMessage():'Enrollment operation failed.'; }
    header('Location: /crm.php?module=enrollments'); exit;
}
