<?php
// All actions are called only after student authentication and CSRF validation.
function rb723_path(string $key): ?string {
    return preg_match('/\A[a-f0-9]{48}\.jpg\z/D', $key) ? dirname(__DIR__).'/storage/private/avatars/'.$key : null;
}
function rb723_account(string $action, int $uid): void {
    limit('student_account', (string)$uid, 12, 900);
    $u=one('SELECT * FROM users WHERE id=?',[$uid]);
    if (!$u || $u['status']!=='active' || !rb71_role($uid,'student')) throw new DomainException('Account unavailable.');
    if ($action==='verify_email') {
        $p=$_SESSION['rb723_email']??null;
        if (!$p || $p['uid']!==$uid || $p['version']!=(int)$u['auth_version'] || $p['until']<time() || $p['attempts']>=5) {unset($_SESSION['rb723_email']);throw new DomainException('Request a new code.');}
        $_SESSION['rb723_email']['attempts']++;
        if (!hash_equals($p['hash'],digest($p['nonce'].field('code')))) throw new DomainException('Invalid code.');
        unset($_SESSION['rb723_email']);
        rb723_credentials($uid,(int)$u['auth_version'],'email',$p['email']);
    }
    if (!password_verify(field('current_password'),$u['password_hash'])) throw new DomainException('Current password is incorrect.');
    if ($action==='change_password') {
        if (field('new_password')!==field('confirm_password')) throw new DomainException('Passwords do not match.');
        rb723_credentials($uid,(int)$u['auth_version'],'password',password_new(field('new_password')));
    }
    if ($action==='send_email') {
        $email=strtolower(trim(field('new_email')));
        if (strlen($email)>191 || !filter_var($email,FILTER_VALIDATE_EMAIL) || $email===$u['email']) throw new DomainException('Enter a different valid email.');
        limit('student_email_send',(string)$uid,1,60);
        unset($_SESSION['rb723_email']);
        $code=(string)random_int(100000,999999);$nonce=bin2hex(random_bytes(24));
        try {mail_code($email,$code);} catch(Throwable $e){throw new DomainException('Email delivery unavailable. Configure SMTP first.');}
        $_SESSION['rb723_email']=['uid'=>$uid,'version'=>(int)$u['auth_version'],'email'=>$email,'nonce'=>$nonce,'hash'=>digest($nonce.$code),'until'=>time()+300,'attempts'=>0];
        return;
    }
    if ($action==='save_phone') {
        $phone=trim(field('phone')); if(preg_match('/\A[6-9][0-9]{9}\z/D',$phone)) $phone='+91'.$phone;
        if(!preg_match('/\A\+[1-9][0-9]{7,14}\z/D',$phone)) throw new DomainException('Enter a valid phone number with country code.');
        run('UPDATE users SET phone=?,phone_verified_at=NULL WHERE id=? AND auth_version=?',[$phone,$uid,$u['auth_version']]); audit('student_phone_updated',$uid);return;
    }
    if (!in_array($action,['upload_avatar','remove_avatar'],true)) throw new DomainException('Invalid action.');
    $key=null;$path=null;
    if ($action==='upload_avatar') {
        $f=$_FILES['avatar']??null;
        if (!$f || $f['error']!==UPLOAD_ERR_OK || $f['size']>20971520 || !is_uploaded_file($f['tmp_name'])) throw new DomainException('Select an image up to 20 MB.');
        if (!function_exists('imagecreatefromstring')) throw new DomainException('Enable PHP GD extension.');
        $info=@getimagesize($f['tmp_name']);
        if (!$info || !in_array($info[2],[IMAGETYPE_JPEG,IMAGETYPE_PNG,IMAGETYPE_WEBP],true) || $info[0]*$info[1]>12000000) throw new DomainException('Invalid image or image dimensions too large.');
        $im=@imagecreatefromstring(file_get_contents($f['tmp_name'])); if(!$im) throw new DomainException('Invalid image.');
        $side=min($info[0],$info[1]);$size=min(512,$side);$out=imagecreatetruecolor($size,$size);imagefill($out,0,0,imagecolorallocate($out,255,255,255));imagecopyresampled($out,$im,0,0,(int)(($info[0]-$side)/2),(int)(($info[1]-$side)/2),$size,$size,$side,$side);imagedestroy($im);
        $key=bin2hex(random_bytes(24)).'.jpg';$path=rb723_path($key);if(!is_dir(dirname($path))&&!mkdir(dirname($path),0700,true)) throw new DomainException('Storage unavailable.');if(!imagejpeg($out,$path,88)){@unlink($path);throw new DomainException('Unable to save image.');}
    }
    db()->begin_transaction();try{$old=one('SELECT avatar_key FROM user_profiles WHERE user_id=? FOR UPDATE',[$uid]);if(!$old)throw new DomainException('Profile unavailable.');run('UPDATE user_profiles SET avatar_key=? WHERE user_id=?',[$key,$uid]);audit('student_avatar_updated',$uid);db()->commit();}catch(Throwable $e){db()->rollback();if($path)@unlink($path);throw $e;}if($old['avatar_key']&&($oldPath=rb723_path($old['avatar_key'])))@unlink($oldPath);
}
function rb723_credentials(int $uid,int $version,string $type,string $value): void {
    db()->begin_transaction();try{
        $sql=$type==='email'?'UPDATE users SET email=?,email_verified_at=UTC_TIMESTAMP(),auth_version=auth_version+1 WHERE id=? AND auth_version=? AND status=\'active\'':'UPDATE users SET password_hash=?,auth_version=auth_version+1 WHERE id=? AND auth_version=? AND status=\'active\'';
        if(run($sql,[$value,$uid,$version])->affected_rows!==1)throw new DomainException('Account changed. Sign in again.');
        run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE user_id=?',[$uid]);run('UPDATE otp_requests SET consumed_at=UTC_TIMESTAMP() WHERE user_id=? AND consumed_at IS NULL',[$uid]);audit('student_'.$type.'_changed',$uid);db()->commit();
    }catch(Throwable $e){db()->rollback();throw $e;}logout();header('Location: /student-login',true,303);exit;
}
