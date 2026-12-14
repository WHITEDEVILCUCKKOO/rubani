<?php
// Challenge is not an authenticated session. Password is never stored.
function rb784_pending(): ?array {
    $p=$_SESSION['rb784']??null;
    if(!is_array($p)||$p['until']<time()){unset($_SESSION['rb784']);return null;}
    return $p;
}
function rb784_policy(int $uid): array {
    $g=one('SELECT * FROM device_settings WHERE singleton=1');
    if(!$g) throw new DomainException('Device settings unavailable.');
    $o=one('SELECT * FROM student_device_settings WHERE user_id=?',[$uid]);
    return [(int)($o['login_limit']??$g['login_limit']),$o['overflow_action']??$g['overflow_action']];
}
// Called inside finish_login's transaction with user row locked.
function rb784_remove_locked(array $u,int $id): void {
    $uid=(int)$u['id']; [$max,$policy]=rb784_policy($uid);
    $hash=rb78_cookie();
    $current=one('SELECT id,revoked_at FROM user_devices WHERE user_id=? AND device_hash=?',[$uid,$hash]);
    $n=(int)one('SELECT COUNT(*) n FROM user_devices WHERE user_id=? AND revoked_at IS NULL',[$uid])['n'];
    if($policy!=='ask_remove'||$max<1||$n!==$max||($current&&$current['revoked_at']===null)) throw new DomainException('Device settings changed. Please sign in again.');
    $old=one('SELECT id FROM user_devices WHERE id=? AND user_id=? AND revoked_at IS NULL FOR UPDATE',[$id,$uid]);
    if(!$old) throw new DomainException('Device unavailable. Please sign in again.');
    run('UPDATE user_devices SET revoked_at=UTC_TIMESTAMP() WHERE id=? AND user_id=?',[$id,$uid]);
    run('DELETE FROM student_playback_locks WHERE user_id=? AND session_id IN (SELECT id FROM user_sessions WHERE user_id=? AND device_id=?)',[$uid,$uid,$id]);
    run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE user_id=? AND device_id=? AND revoked_at IS NULL',[$uid,$id]);
    audit('student_device_replaced',$uid);
}
function rb784_continue(string $password,string $device): void {
    $p=rb784_pending(); if(!$p) throw new DomainException('Request expired. Please sign in again.');
    $uid=(int)$p['uid']; limit('device_choice_ip',bin2hex(ip()??''),15,900); limit('device_choice_user',(string)$uid,5,900);
    $u=one('SELECT * FROM users WHERE id=?',[$uid]);
    if(!$u||$u['status']!=='active'||!rb71_role($uid,'student')||(int)$u['auth_version']!==$p['version']||strlen($password)>72||!password_verify($password,$u['password_hash'])||!ctype_digit($device)|| (int)$device<1) throw new DomainException('Invalid password or device.');
    $_SESSION['pending_portal']='student'; finish_login($u,false,(int)$device);
}
function rb784_label(string $s): string {
    $b=str_contains($s,'Edg/')?'Edge':(str_contains($s,'Firefox/')?'Firefox':(str_contains($s,'Chrome/')?'Chrome':(str_contains($s,'Safari/')?'Safari':'Browser')));
    $os=str_contains($s,'Android')?'Android':(preg_match('/iPhone|iPad/',$s)?'iOS':(str_contains($s,'Windows')?'Windows':(str_contains($s,'Mac OS')?'macOS':(str_contains($s,'Linux')?'Linux':'Unknown OS'))));
    return $b.' · '.$os;
}
