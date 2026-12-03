<?php
// Common request guards, keyed hashes, audit logging and rate limits.
function h(string $s): string {return htmlspecialchars($s,ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8');}
function digest(string $s): string {return hash_hmac('sha256',$s,app_key());}
function ip(): ?string {return inet_pton($_SERVER['REMOTE_ADDR']??'127.0.0.1') ?: null;}
function csrf(): string {return $_SESSION['csrf']??=bin2hex(random_bytes(32));}
function post_guard(): void {if ($_SERVER['REQUEST_METHOD']!=='POST'||!is_string($_POST['csrf']??null)||!hash_equals(csrf(),$_POST['csrf'])) {http_response_code(403); exit('Invalid request');}}
function field(string $key): string {return is_string($_POST[$key]??null)?$_POST[$key]:'';}
// Store only allowlisted request metadata; never credentials or raw tokens.
function rb_log_details(array $extra=[]): string {
    $ua=substr((string)($_SERVER['HTTP_USER_AGENT']??''),0,1000);
    return json_encode(['user_agent'=>$ua,'method'=>$_SERVER['REQUEST_METHOD']??'CLI']+$extra, JSON_INVALID_UTF8_SUBSTITUTE|JSON_THROW_ON_ERROR);
}
function audit(string $event,?int $id=null,bool $failed=false): void {run('INSERT INTO login_logs(actor_id,event,severity,ip,details) VALUES(?,?,?,?,?)',[$id,$event,$failed?'warning':'info',ip(),rb_log_details()]);}
function limit(string $scope,string $subject,int $max,int $seconds): void {
    // Atomic increment; concurrent requests cannot overwrite the counter.
    $start=gmdate('Y-m-d H:i:s',intdiv(time(),$seconds)*$seconds); $hash=digest($subject);
    run('INSERT INTO rate_limits(scope,subject_hash,window_start,hits,expires_at) VALUES(?,?,?,1,?) ON DUPLICATE KEY UPDATE hits=hits+1',[$scope,$hash,$start,gmdate('Y-m-d H:i:s',strtotime($start)+$seconds)]);
    $r=one('SELECT hits FROM rate_limits WHERE scope=? AND subject_hash=? AND window_start=?',[$scope,$hash,$start]); if ((int)$r['hits']>$max) throw new DomainException('Too many attempts. Try again later.');
}
function password_new(string $p): string {if(strlen($p)<12||strlen($p)>72) throw new DomainException('Use a password of 12–72 bytes.'); return password_hash($p,defined('PASSWORD_ARGON2ID')?PASSWORD_ARGON2ID:PASSWORD_BCRYPT);}
