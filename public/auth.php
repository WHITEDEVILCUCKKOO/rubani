<?php
require dirname(__DIR__).'/bootstrap/app.php';
// Single entry point for core authentication screens; no state changes via GET.
$message='';
if($_SERVER['REQUEST_METHOD']==='POST') {post_guard(); try {switch(field('action')) {
case 'login': login(trim(field('identifier')),field('password')); $message='Continue below.'; break;
case 'register': limit('register',bin2hex(ip()??''),5,3600); register_student(trim(field('name')),trim(field('username')),trim(field('email')),field('password')); $message=local_password_only()?'Local account created. Please sign in.':'Check your email.'; break;
case 'request': if(local_password_only()) throw new DomainException('Email recovery is disabled in local password-only mode.'); $purpose=field('purpose'); if(!in_array($purpose,['verify','reset'],true)) throw new DomainException('Invalid request.'); limit('recovery',bin2hex(ip()??''),10,900); $u=one('SELECT * FROM users WHERE email=?',[trim(field('email'))]); if($u && (($purpose==='verify'&&$u['status']==='pending')||($purpose==='reset'&&$u['status']==='active'&&$u['email_verified_at']))) {try{issue_otp($u,$purpose);}catch(Throwable $e){}} $message='If eligible, a code will be sent.'; break;
case 'verify': verify_otp(field('code')); $message='Verification completed.'; break;
case 'reset': reset_password(field('password')); $message='Password updated. Please sign in.'; break;
case 'logout': logout(); header('Location: ./'); exit;
default: throw new DomainException('Unknown action.');
}}catch(DomainException $e){$message=$e->getMessage();}catch(Throwable $e){$message='Request could not be completed.'; error_log('Core request failed: '.get_class($e));}}
$u=current_user();
function hidden(string $action): void {echo '<input type="hidden" name="csrf" value="'.h(csrf()).'"><input type="hidden" name="action" value="'.h($action).'">';}
?>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Rubani Core</title><link rel="stylesheet" href="assets/core.css"></head><body><main><h1>My Rubani Project</h1><p>Core authentication • Part 02</p><?php if(local_password_only()): ?><p>Local development: email OTP disabled.</p><?php endif; ?><p role="status"><?=h($message)?></p>
<?php if($u): ?><section><h2>Welcome <?=h($u['username'])?></h2><p>Authenticated core account. Portal modules follow in later parts.</p><form method="post"><?php hidden('logout');?><button>Sign out</button></form></section>
<?php else: ?>
<section><h2>Sign in</h2><form method="post"><?php hidden('login');?><label>Email or username<input name="identifier" required autocomplete="username"></label><label>Password<input type="password" name="password" required autocomplete="current-password"></label><button>Sign in</button></form></section>
<section><h2>Register student</h2><form method="post"><?php hidden('register');?><label>Full name<input name="name" required></label><label>Username<input name="username" required></label><label>Email<input name="email" type="email" required></label><label>Password<input name="password" type="password" minlength="12" required autocomplete="new-password"></label><button>Register</button></form></section>
<?php if(!local_password_only()): ?><section><h2>Request verification / password reset</h2><form method="post"><?php hidden('request');?><label>Email<input type="email" name="email" required></label><label>Purpose<select name="purpose"><option value="verify">Verify registration / resend</option><option value="reset">Forgot password</option></select></label><button>Send code</button></form></section>
<section><h2>Enter email code</h2><form method="post"><?php hidden('verify');?><label>Six-digit code<input name="code" inputmode="numeric" pattern="[0-9]{6}" required autocomplete="one-time-code"></label><button>Verify</button></form></section>
<?php endif; ?><?php if(isset($_SESSION['reset'])): ?><section><h2>New password</h2><form method="post"><?php hidden('reset');?><label>Password<input name="password" type="password" minlength="12" required autocomplete="new-password"></label><button>Update password</button></form></section><?php endif; endif; ?></main></body></html>



    