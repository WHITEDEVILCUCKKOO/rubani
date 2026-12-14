<?php
require_once __DIR__.'/device78.php';
require_once __DIR__.'/device-choice784.php';
// Explicit opt-in for local loopback development only.
function local_password_only(): bool {
    return env('APP_ENV') === 'local' && env('LOCAL_SKIP_OTP') === 'true'
        && in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true);
}
// Authorization is checked against current database grants on every request.
function has_role(int $id,string $role): bool {return (bool)one('SELECT r.id FROM roles r JOIN user_roles ur ON ur.role_id=r.id WHERE ur.user_id=? AND r.code=?',[$id,$role]);}
function privileged(int $id): bool {return (bool)one("SELECT r.id FROM roles r JOIN user_roles ur ON ur.role_id=r.id WHERE ur.user_id=? AND r.code<>'student'",[$id]);}
function allowed(int $id,string $code): bool {if(has_role($id,'owner')) return true; $p=one('SELECT up.effect FROM user_permissions up JOIN permissions p ON p.id=up.permission_id WHERE up.user_id=? AND p.code=?',[$id,$code]); if($p) return $p['effect']==='allow'; return (bool)one('SELECT p.id FROM permissions p JOIN role_permissions rp ON rp.permission_id=p.id JOIN user_roles ur ON ur.role_id=rp.role_id WHERE ur.user_id=? AND p.code=?',[$id,$code]);}
function rb71_role(int $id,string $portal): bool {
    return match($portal) {
        'owner'=>has_role($id,'owner'),
        'admin'=>!has_role($id,'owner') && privileged($id),
        'student'=>has_role($id,'student') && !privileged($id),
        default=>false
    };
}
function current_user(): ?array {if(empty($_SESSION['token'])) return null; $r=one('SELECT u.*,s.id AS sid FROM user_sessions s JOIN users u ON u.id=s.user_id WHERE s.token_hash=? AND s.revoked_at IS NULL AND s.expires_at>UTC_TIMESTAMP() AND u.status=\'active\' AND s.last_seen_at>DATE_SUB(UTC_TIMESTAMP(),INTERVAL ? SECOND)',[digest($_SESSION['token']),setting('session_idle_seconds',1800)]); if(!$r || !rb71_role((int)$r['id'],$_SESSION['portal']??'') || (int)$r['auth_version']!==($_SESSION['version']??0)) return null; if(privileged((int)$r['id']) && empty($_SESSION['mfa']) && !(local_password_only() && !empty($_SESSION['local_password_only']))) return null; if(($_SESSION['portal']??'')==='student' && !rb78_check($r)) return null; run('UPDATE user_sessions SET last_seen_at=UTC_TIMESTAMP() WHERE id=?',[$r['sid']]); return $r;}
function require_permission(string $code): array {$u=current_user(); if(!$u||!allowed((int)$u['id'],$code)){http_response_code(403);exit('Access denied');} return $u;}
function finish_login(array $u,bool $mfa=false, ?int $removeDevice=null): void {
    $portal=$_SESSION['pending_portal']??'';
    if(!rb71_role((int)$u['id'],$portal)) throw new DomainException('Invalid credentials.');
    session_regenerate_id(true); $_SESSION=[]; $token=bin2hex(random_bytes(32));
    db()->begin_transaction();
    try {
        $fresh=one('SELECT * FROM users WHERE id=? FOR UPDATE',[$u['id']]);
        if(!$fresh || $fresh['status']!=='active' || (int)$fresh['auth_version']!==(int)$u['auth_version']) throw new DomainException('Sign-in unavailable.');
        if($removeDevice!==null){if($portal!=='student') throw new DomainException('Invalid request.'); rb784_remove_locked($fresh,$removeDevice);}
        $device=$portal==='student'?rb78_register((int)$u['id']):null;
        run('INSERT INTO user_sessions(user_id,device_id,token_hash,expires_at,last_seen_at,ip) VALUES(?,?,?,DATE_ADD(UTC_TIMESTAMP(),INTERVAL ? SECOND),UTC_TIMESTAMP(),?)',[$u['id'],$device,digest($token),setting('session_absolute_seconds',43200),ip()]);
        run('UPDATE users SET last_login_at=UTC_TIMESTAMP() WHERE id=?',[$u['id']]); audit('login_success',(int)$u['id']); db()->commit();
    } catch(Throwable $e){db()->rollback(); if($e instanceof RubaniDeviceChoice && $portal==='student' && $removeDevice===null){$_SESSION['rb784']=['uid'=>(int)$u['id'],'version'=>(int)$u['auth_version'],'until'=>time()+300];} throw $e;}
    $_SESSION=['token'=>$token,'version'=>(int)$u['auth_version'],'mfa'=>$mfa,'portal'=>$portal];
}
function login(string $identifier,string $password,string $portal='student'): void {
    limit('login_ip',bin2hex(ip()??''),30,900);
    limit('login_account',strtolower($identifier),8,900);
    if(strlen($identifier)>191 || strlen($password)>72) throw new DomainException('Invalid credentials.');
    $u=one('SELECT * FROM users WHERE username=? OR email=?',[$identifier,$identifier]);
    $valid=password_verify($password,$u['password_hash']??'$2y$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxsT4nP1MZ6hF5g6VJk1s1wVZ2K');
    if(!$u||!$valid||$u['status']!=='active'||!rb71_role((int)$u['id'],$portal)){audit('login_failed',null,true);throw new DomainException('Invalid credentials.');}
    session_regenerate_id(true); $_SESSION=['pending_portal'=>$portal];
    if(local_password_only()){finish_login($u);$_SESSION['local_password_only']=true;return;}
    if($portal!=='student'){if(!$u['email_verified_at']||!$u['email']) throw new DomainException('Sign-in unavailable.');issue_otp($u,'login');return;}
    finish_login($u);
}
function logout(): void {if(isset($_SESSION['token'])) run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE token_hash=?',[digest($_SESSION['token'])]); $_SESSION=[]; session_destroy();}
function register_student(string $name,string $username,string $email,string $password): void {if(!preg_match('/^[a-zA-Z0-9_]{3,40}$/D',$username)||!filter_var($email,FILTER_VALIDATE_EMAIL)||strlen($email)>191||strlen($name)>191||trim($name)==='') throw new DomainException('Invalid registration details.'); $hash=password_new($password); db()->begin_transaction(); try {run('INSERT INTO users(username,email,password_hash,status) VALUES(?,?,?,?)',[$username,strtolower($email),$hash,local_password_only()?'active':'pending']); $id=db()->insert_id; run('INSERT INTO user_profiles(user_id,full_name) VALUES(?,?)',[$id,$name]); run("INSERT INTO user_roles(user_id,role_id) SELECT ?,id FROM roles WHERE code='student'",[$id]); db()->commit();}catch(Throwable $e){db()->rollback();throw $e;} if(!local_password_only()) issue_otp(one('SELECT * FROM users WHERE id=?',[$id]),'verify');}
