<?php
class RubaniDeviceChoice extends DomainException {}
// Browser installation identifier; not a hardware fingerprint.
function rb78_cookie(): string {
    $key=$_COOKIE['rubani_device']??'';
    if(!is_string($key)||!preg_match('/^[a-f0-9]{64}$/D',$key)) {
        $key=bin2hex(random_bytes(32));
        if(!setcookie('rubani_device',$key,['expires'=>time()+31536000,'path'=>'/','secure'=>str_starts_with(env('APP_URL'),'https://'),'httponly'=>true,'samesite'=>'Lax'])) throw new RuntimeException('Device cookie unavailable');
        $_COOKIE['rubani_device']=$key;
    }
    return digest($key);
}
// Caller holds the user row lock and transaction.
function rb78_register(int $uid): int {
    $hash=rb78_cookie();
    $g=one('SELECT * FROM device_settings WHERE singleton=1');
    if(!$g) throw new RuntimeException('Device settings missing');
    $o=one('SELECT * FROM student_device_settings WHERE user_id=?',[$uid]);
    $max=(int)($o['login_limit']??$g['login_limit']??0);
    $policy=$o['overflow_action']??$g['overflow_action']??'block';
    $d=one('SELECT * FROM user_devices WHERE user_id=? AND device_hash=?',[$uid,$hash]);
    if($d && one('SELECT id FROM blocked_devices WHERE device_id=? AND (expires_at IS NULL OR expires_at>UTC_TIMESTAMP())',[$d['id']])) throw new DomainException('This device is blocked.');
    if(!$d || $d['revoked_at']!==null){
        $n=(int)one('SELECT COUNT(*) AS n FROM user_devices WHERE user_id=? AND revoked_at IS NULL',[$uid])['n'];
        if($max>0 && $n >= $max){
            if($policy==='ask_remove') throw new RubaniDeviceChoice('Choose a registered device to remove.');
            if($policy!=='logout_oldest') throw new DomainException('Device limit reached. Contact support to remove a device.');
            while($n >= $max){
                $old=one('SELECT id FROM user_devices WHERE user_id=? AND revoked_at IS NULL ORDER BY COALESCE(last_seen_at,created_at),id LIMIT 1 FOR UPDATE',[$uid]);
                if(!$old) throw new RuntimeException('Device count mismatch');
                run('UPDATE user_devices SET revoked_at=UTC_TIMESTAMP() WHERE id=?',[$old['id']]);
                run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE device_id=? AND revoked_at IS NULL',[$old['id']]);
                $n--;
            }
        }
    }
    $label=substr(preg_replace('/[^\x20-\x7E]/','',$_SERVER['HTTP_USER_AGENT']??'Browser'),0,191);
    run('INSERT INTO user_devices(user_id,device_hash,label,last_seen_at) VALUES(?,?,?,UTC_TIMESTAMP()) ON DUPLICATE KEY UPDATE revoked_at=NULL,last_seen_at=UTC_TIMESTAMP(),label=VALUES(label)',[$uid,$hash,$label]);
    return (int)one('SELECT id FROM user_devices WHERE user_id=? AND device_hash=?',[$uid,$hash])['id'];
}
function rb78_check(array $u): bool {
    $key=$_COOKIE['rubani_device']??'';
    if(!is_string($key)||!preg_match('/^[a-f0-9]{64}$/D',$key)) return false;
    $d=one('SELECT d.id FROM user_sessions s JOIN user_devices d ON d.id=s.device_id AND d.user_id=s.user_id WHERE s.id=? AND s.revoked_at IS NULL AND d.revoked_at IS NULL AND d.device_hash=? AND NOT EXISTS(SELECT 1 FROM blocked_devices b WHERE b.device_id=d.id AND (b.expires_at IS NULL OR b.expires_at>UTC_TIMESTAMP()))',[$u['sid'],digest($key)]);
    if(!$d)return false;
    run('UPDATE user_devices SET last_seen_at=UTC_TIMESTAMP() WHERE id=? AND (last_seen_at IS NULL OR last_seen_at<DATE_SUB(UTC_TIMESTAMP(),INTERVAL 60 SECOND))',[$d['id']]);
    return true;
}
