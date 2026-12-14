<?php
require dirname(__DIR__).'/bootstrap/app.php';
header('Cache-Control: private, no-store');
header('X-Robots-Tag: noindex, nofollow');
$u=current_user();
if(!$u){header('Location: /student-login');exit;}
$uid=(int)$u['id']; $sid=(int)$u['sid'];
if(($_SESSION['portal']??'')!=='student' || !rb71_role($uid,'student') || !allowed($uid,'student.profile')){http_response_code(403);exit('Access denied');}
if($_SERVER['REQUEST_METHOD']==='POST'){
    post_guard();
    try{
        limit('device_remove',(string)$uid,8,900);
        db()->begin_transaction();
        try{
            // Same account row lock as login and playback lease acquisition.
            $a=one('SELECT status,password_hash FROM users WHERE id=? FOR UPDATE',[$uid]);
            $s=one('SELECT device_id FROM user_sessions WHERE id=? AND user_id=? AND revoked_at IS NULL AND expires_at>UTC_TIMESTAMP()',[$sid,$uid]);
            if(!$a || !$s || $a['status']!=='active' || !rb71_role($uid,'student') || !allowed($uid,'student.profile') || !password_verify(field('password'),$a['password_hash'])) throw new DomainException('Unable to verify account or password.');
            $current=(int)$s['device_id']; $action=field('action');
            if($action==='remove'){
                $id=field('device');
                if(!ctype_digit($id) || (int)$id===$current || !one('SELECT id FROM user_devices WHERE id=? AND user_id=? AND revoked_at IS NULL',[$id,$uid])) throw new DomainException('Device unavailable.');
                run('UPDATE user_devices SET revoked_at=UTC_TIMESTAMP() WHERE id=? AND user_id=?',[$id,$uid]);
                run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE device_id=? AND user_id=? AND revoked_at IS NULL',[$id,$uid]);
            }elseif($action==='others'){
                run('UPDATE user_devices SET revoked_at=UTC_TIMESTAMP() WHERE user_id=? AND id<>? AND revoked_at IS NULL',[$uid,$current]);
                run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE user_id=? AND id<>? AND revoked_at IS NULL',[$uid,$sid]);
            }else throw new DomainException('Invalid action.');
            run('DELETE FROM student_playback_locks WHERE user_id=? AND session_id IN (SELECT id FROM user_sessions WHERE user_id=? AND revoked_at IS NOT NULL)',[$uid,$uid]);
            audit('student_device_removed',$uid); db()->commit();
        }catch(Throwable $e){db()->rollback();throw $e;}
        $_SESSION['rb783_flash']='Device access updated.';
    }catch(Throwable $e){$_SESSION['rb783_flash']=$e instanceof DomainException?$e->getMessage():'Unable to update devices.';}
    header('Location: /student.php#devices',true,303);exit;
}
header('Location: /student.php#devices',true,303);exit;
