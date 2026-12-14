<?php
// All operations are limited to student-only accounts outside the recycle bin.
$rbActor=(int)$u['id'];
$rbStudentFilter="EXISTS (SELECT 1 FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE ur.user_id=u.id AND r.code='student') AND NOT EXISTS (SELECT 1 FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE ur.user_id=u.id AND r.code<>'student') AND NOT EXISTS (SELECT 1 FROM crm_recycle_bin b WHERE b.module_name IN ('users','users_retired') AND b.record_id=u.id)";
$rbActions=['students'=>['edit'=>'students.update','activate'=>'students.activate','block'=>'students.block'],'learning_progress'=>['reset'=>'learning_progress.reset'],'student_sessions'=>['terminate'=>'student_sessions.terminate'],'student_activity'=>[]];
if ($_SERVER['REQUEST_METHOD']==='POST') {
    post_guard(); $action=field('action'); $perm=$rbActions[$t][$action]??null;
    if (!$perm || !allowed($rbActor,$perm)) {http_response_code(403);exit('Access denied');}
    try {
        db()->begin_transaction();
        $uid=(int)field('student_id'); $rid=(int)field('record_id');
        $student=one("SELECT u.id,u.status,u.username,u.phone FROM users u WHERE u.id=? AND $rbStudentFilter FOR UPDATE",[$uid]);
        if (!$student || $student['status']==='archived') throw new DomainException('Student unavailable.');
        if ($action==='edit') {
            $name=trim(field('full_name')); if($name===''||mb_strlen($name)>191) throw new DomainException('Invalid name.');
            // Email remains under the existing student OTP verification flow.
            $username=trim(field('username')); $phone=trim(field('phone'));
            if($username!==$student['username'] && !preg_match('/\A[A-Za-z0-9_]{3,40}\z/D',$username)) throw new DomainException('Invalid username. Use 3–40 letters, digits or underscores.');
            if($phone!==($student['phone']??'')) {
                if(preg_match('/\A[6-9][0-9]{9}\z/D',$phone)) $phone='+91'.$phone;
                if($phone!=='' && !preg_match('/\A\+[1-9][0-9]{7,14}\z/D',$phone)) throw new DomainException('Invalid phone number.');
            }
            $phone=$phone===''?null:$phone;
            if(one('SELECT id FROM users WHERE id<>? AND (username=? OR email=?)',[$uid,$username,$username])) throw new DomainException('Username already in use.');
            if($phone!==null && one('SELECT id FROM users WHERE id<>? AND phone=?',[$uid,$phone])) throw new DomainException('Phone already in use.');
            if($phone!==$student['phone']) run('UPDATE users SET phone=?,phone_verified_at=NULL WHERE id=?',[$phone,$uid]);
            if($username!==$student['username']) run('UPDATE users SET username=? WHERE id=?',[$username,$uid]);
            run('INSERT INTO user_profiles(user_id,full_name) VALUES(?,?) ON DUPLICATE KEY UPDATE full_name=VALUES(full_name)',[$uid,$name]);
        } elseif ($action==='activate'||$action==='block') {
            if($action==='activate' && $student['status']!=='blocked') throw new DomainException('Only blocked accounts can be reactivated here.');
            if($action==='block' && $student['status']!=='active') throw new DomainException('Only active accounts can be blocked.');
            run('UPDATE users SET status=?,auth_version=auth_version+1 WHERE id=?',[$action==='block'?'blocked':'active',$uid]);
            run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP(6) WHERE user_id=? AND revoked_at IS NULL',[$uid]);
        } elseif ($action==='reset') {
            if(field('confirmation')!=='RESET') throw new DomainException('Type RESET to confirm.');
            run('UPDATE lecture_progress SET position_ms=0,watched_ms=0,completed_at=NULL WHERE id=? AND user_id=?',[$rid,$uid]);
        } elseif ($action==='terminate') {
            run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP(6) WHERE id=? AND user_id=? AND revoked_at IS NULL',[$rid,$uid]);
        }
        run("INSERT INTO activity_logs(actor_id,event,target_type,target_id,details) VALUES(?,?,'user',?,?)",[$rbActor,'student_admin_'.$action,$uid,json_encode(['record_id'=>$rid])]);
        db()->commit(); $_SESSION['rb792b_message']=$action==='edit'?'Student details saved.':'Action completed.';
    } catch(Throwable $e) {db()->rollback();error_log($e->getMessage());$_SESSION['rb792b_message']=$e instanceof DomainException?$e->getMessage():((int)$e->getCode()===1062?'Username or phone already in use.':'Action failed.');}
    header('Location: crm.php?module='.rawurlencode($t));exit;
}
if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);exit;}
$rbQ=is_string($_GET['q']??null)?substr(trim($_GET['q']),0,150):'';
$rbWhere=' WHERE '.$rbStudentFilter; $rbArgs=[];
if($rbQ!==''){$rbWhere.=' AND (CAST(u.id AS CHAR) LIKE ? OR u.username LIKE ? OR p.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?)';$rbArgs=array_fill(0,5,'%'.$rbQ.'%');}
$rbStatus=is_string($_GET['status']??null)?$_GET['status']:'';
if($t==='students'&&in_array($rbStatus,['active','pending','blocked','archived'],true)){$rbWhere.=' AND u.status=?';$rbArgs[]=$rbStatus;}
$rbFrom=' FROM users u LEFT JOIN user_profiles p ON p.user_id=u.id';
$rbSelect='u.id AS student_id,u.username,p.full_name';
$rbOrder='u.id DESC';
if($t==='students')$rbSelect.=',u.email,u.phone,u.status';
if($t==='learning_progress'){$rbFrom.=' JOIN lecture_progress x ON x.user_id=u.id JOIN course_lectures l ON l.id=x.lecture_id';$rbSelect.=',x.id AS record_id,l.title,x.position_ms,x.watched_ms,x.completed_at';$rbOrder='x.id DESC';}
if($t==='student_sessions'){$rbFrom.=' JOIN user_sessions x ON x.user_id=u.id';$rbWhere.=' AND x.revoked_at IS NULL AND x.expires_at>UTC_TIMESTAMP() AND x.last_seen_at>DATE_SUB(UTC_TIMESTAMP(),INTERVAL ? SECOND)';$rbArgs[]=setting('session_idle_seconds',1800);$rbSelect.=',x.id AS record_id,x.last_seen_at,x.expires_at';$rbOrder='x.id DESC';}
if($t==='student_activity'){$rbFrom.=" JOIN activity_logs x ON (x.actor_id=u.id OR (x.target_type='user' AND x.target_id=u.id))";$rbSelect.=',x.event,x.created_at';$rbOrder='x.id DESC';}
$rbTotal=(int)one('SELECT COUNT(*) AS n'.$rbFrom.$rbWhere,$rbArgs)['n'];$rbPages=max(1,(int)ceil($rbTotal/20));$rbPage=max(1,min($rbPages,(int)($_GET['page']??1)));
$rbRows=run('SELECT '.$rbSelect.$rbFrom.$rbWhere.' ORDER BY '.$rbOrder.' LIMIT 20 OFFSET ?',[...$rbArgs,($rbPage-1)*20])->get_result();

// Read-only panel selection; never changes account state via GET.
$rbSelected=null; $rbPanel='';
if($t==='students') {
    $rbPanel=isset($_GET['edit'])?'edit':(isset($_GET['view'])?'view':'');
    $raw=$_GET[$rbPanel]??'';
    if($rbPanel!=='' && is_string($raw) && ctype_digit($raw)) {
        if($rbPanel==='edit' && !allowed($rbActor,'students.update')) {http_response_code(403);exit('Access denied');}
        $rbSelected=one("SELECT u.id,u.username,u.email,u.phone,u.status,p.full_name FROM users u LEFT JOIN user_profiles p ON p.user_id=u.id WHERE u.id=? AND $rbStudentFilter",[(int)$raw]);
        if($rbSelected && $rbPanel==='edit' && $rbSelected['status']==='archived') $rbSelected=null;
    }
}
