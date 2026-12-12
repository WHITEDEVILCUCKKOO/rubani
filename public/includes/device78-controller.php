<?php
// Permission checks and server-side student pagination.
$u = require_permission('devices.view');
if (!privileged((int)$u['id'])) { http_response_code(403); exit; }
$deviceEdit = allowed((int)$u['id'], 'devices.update');
$message = '';
$policies = ['block'=>'Block new device','logout_oldest'=>'Logout oldest device','ask_remove'=>'Ask to remove (support required for now)'];
$studentBase = " FROM users u LEFT JOIN user_profiles p ON p.user_id=u.id LEFT JOIN student_device_settings s ON s.user_id=u.id WHERE EXISTS (SELECT 1 FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE ur.user_id=u.id AND r.code='student') AND NOT EXISTS (SELECT 1 FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE ur.user_id=u.id AND r.code<>'student')";
$selected = max(0,(int)($_GET['student'] ?? 0));
if ($_SERVER['REQUEST_METHOD']==='POST') {
    post_guard();
    if (!$deviceEdit) { http_response_code(403); exit; }
    $uid=field('student'); $max=field('limit'); $policy=field('policy'); $action=field('device_action');
    if (!ctype_digit($uid) || !in_array($action,['save','reset'],true) || ($action==='save' && (!in_array($max,['0','1','2','3','5'],true) || !isset($policies[$policy])))) $message='Invalid settings.';
    elseif ($uid!=='0' && !rb71_role((int)$uid,'student')) $message='Student not found.';
    elseif ($action==='reset' && $uid==='0') $message='Global settings cannot be reset here.';
    else {
        try {
            db()->begin_transaction();
            if ($action==='reset') run('DELETE FROM student_device_settings WHERE user_id=?',[(int)$uid]);
            elseif ($uid==='0') run('INSERT INTO device_settings(singleton,login_limit,stream_limit,overflow_action) VALUES(1,?,1,?) ON DUPLICATE KEY UPDATE login_limit=VALUES(login_limit),stream_limit=1,overflow_action=VALUES(overflow_action)',[(int)$max,$policy]);
            else run('INSERT INTO student_device_settings(user_id,login_limit,overflow_action) VALUES(?,?,?) ON DUPLICATE KEY UPDATE login_limit=VALUES(login_limit),overflow_action=VALUES(overflow_action)',[(int)$uid,(int)$max,$policy]);
            audit('device_settings_updated',(int)$u['id']); db()->commit();
            $_SESSION['rb04_saved']=true; header('Location: /crm.php?module=device_settings&student='.(int)$uid); exit;
        } catch(Throwable $e) { db()->rollback(); error_log($e->getMessage()); $message='Unable to save settings.'; }
    }
}
$g=one('SELECT * FROM device_settings WHERE singleton=1') ?: [];
$deviceQ=is_string($_GET['q']??null)?substr(trim($_GET['q']),0,150):'';
$deviceStatus=is_string($_GET['status']??null)?$_GET['status']:'';
$deviceScope=is_string($_GET['scope']??null)?$_GET['scope']:'';
$where=$studentBase; $args=[];
if ($deviceQ!=='') { $where.=' AND (CAST(u.id AS CHAR) LIKE ? OR u.username LIKE ? OR p.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?)'; $args=array_fill(0,5,'%'.$deviceQ.'%'); }
if (in_array($deviceStatus,['active','pending','blocked','archived'],true)) { $where.=' AND u.status=?'; $args[]=$deviceStatus; }
if ($deviceScope==='custom') $where.=' AND s.user_id IS NOT NULL';
if ($deviceScope==='global') $where.=' AND s.user_id IS NULL';
$deviceTotal=(int)one('SELECT COUNT(*) AS n'.$where,$args)['n'];
$devicePages=max(1,(int)ceil($deviceTotal/20)); $devicePage=max(1,min($devicePages,(int)($_GET['page']??1)));
$deviceRows=run('SELECT u.id,u.username,u.email,u.phone,u.status,p.full_name,s.login_limit,s.overflow_action'.$where.' ORDER BY u.id DESC LIMIT 20 OFFSET ?', [...$args,($devicePage-1)*20])->get_result();
$deviceStudent=$selected?one('SELECT u.id,u.username,p.full_name,s.login_limit,s.overflow_action'.$studentBase.' AND u.id=?',[$selected]):null;
$deviceLink=static fn(array $extra=[])=>'?'.http_build_query(array_merge(['module'=>'device_settings','q'=>$deviceQ,'status'=>$deviceStatus,'scope'=>$deviceScope,'page'=>$devicePage],$extra));
