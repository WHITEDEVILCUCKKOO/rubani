<?php
$u=require_permission('devices.view'); if(!privileged((int)$u['id'])){http_response_code(403);exit;}
$edit=allowed((int)$u['id'],'devices.update'); $message='';
if($_SERVER['REQUEST_METHOD']==='POST'){
    post_guard(); if(!$edit){http_response_code(403);exit;}
    $max=field('limit');$policy=field('policy');$uid=field('student');
    if(!in_array($max,['0','1','2','3','5'],true)||!in_array($policy,['block','logout_oldest','ask_remove'],true)||!ctype_digit($uid)){$message='Invalid settings.';}
    else {
        if($uid==='0')run('INSERT INTO device_settings(singleton,login_limit,stream_limit,overflow_action) VALUES(1,?,1,?) ON DUPLICATE KEY UPDATE login_limit=VALUES(login_limit),stream_limit=1,overflow_action=VALUES(overflow_action)',[(int)$max,$policy]);
        elseif(rb71_role((int)$uid,'student'))run('INSERT INTO student_device_settings(user_id,login_limit,overflow_action) VALUES(?,?,?) ON DUPLICATE KEY UPDATE login_limit=VALUES(login_limit),overflow_action=VALUES(overflow_action)',[(int)$uid,(int)$max,$policy]);
        else {$message='Student not found.';}
        if(!$message){audit('device_settings_updated',(int)$u['id']);$message='Settings saved.';}
    }
}
$g=one('SELECT * FROM device_settings WHERE singleton=1');
$students=run("SELECT u.id,u.username,s.login_limit,s.overflow_action FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id AND r.code='student' LEFT JOIN student_device_settings s ON s.user_id=u.id ORDER BY u.username")->get_result();

