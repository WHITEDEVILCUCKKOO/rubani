<?php
require dirname(__DIR__) . '/bootstrap/app.php';
$portal = $rb71Portal ?? 'student';
header('X-Robots-Tag: noindex, nofollow');
$entry = ['student' => '/student-login', 'admin' => '/admin-login', 'owner' => '/system-access'][$portal];
// Single entry point for core authentication screens; no state changes via GET.
$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    post_guard();
    try {
        switch (field('action')) {
            case 'device_choice':
                if ($portal !== 'student' || current_user()) throw new DomainException('Invalid request.');
                rb784_continue(field('password'),field('device_id'));
                break;
            case 'device_cancel':
                if ($portal !== 'student') throw new DomainException('Invalid request.');
                unset($_SESSION['rb784']);
                break;
            case 'login':
                if (current_user()) throw new DomainException('Sign out first.');
                login(trim(field('identifier')), field('password'), $portal);
                $message = 'Continue below.';
                break;
            case 'register':
                if (current_user()) throw new DomainException('Sign out first.');
                if ($portal !== 'student') throw new DomainException('Invalid request.');
                limit('register', bin2hex(ip() ?? ''), 5, 3600);
                register_student(trim(field('name')), trim(field('username')), trim(field('email')), field('password'));
                $_SESSION['recovery_portal'] = $portal;
                $message = local_password_only() ? 'Local account created. Please sign in.' : 'Check your email.';
                break;
            case 'request':
                if (current_user()) throw new DomainException('Sign out first.');
                if ($portal === 'owner') throw new DomainException('Contact authorized recovery support.');
                unset($_SESSION['pending_portal'], $_SESSION['challenge'], $_SESSION['reset']);
                if (local_password_only()) throw new DomainException('Email recovery is disabled in local password-only mode.');
                $purpose = field('purpose');
                if (!in_array($purpose, ['verify', 'reset'], true)) throw new DomainException('Invalid request.');
                limit('recovery', bin2hex(ip() ?? ''), 10, 900);
                $u = one('SELECT * FROM users WHERE email=?', [trim(field('email'))]);
                if ($u && rb71_role((int)$u['id'], $portal) && (($purpose === 'verify' && $u['status'] === 'pending') || ($purpose === 'reset' && $u['status'] === 'active' && $u['email_verified_at']))) {
                    try {
                        issue_otp($u, $purpose);
                        $_SESSION['recovery_portal'] = $portal;
                    } catch (Throwable $e) {
                    }
                }
                $message = 'If eligible, a code will be sent.';
                break;
            case 'verify':
                if (isset($_SESSION['recovery_portal']) && $_SESSION['recovery_portal'] !== $portal) throw new DomainException('Invalid request.');
                if (isset($_SESSION['pending_portal']) && $_SESSION['pending_portal'] !== $portal) throw new DomainException('Invalid request.');
                verify_otp(field('code'));
                $message = 'Verification completed.';
                break;
            case 'reset':
                if (($_SESSION['recovery_portal'] ?? '') !== $portal || $portal === 'owner') throw new DomainException('Invalid request.');
                reset_password(field('password'));
                $message = 'Password updated. Please sign in.';
                break;
            case 'logout':
                logout();
                header('Location: ' . $entry);
                exit;
            default:
                throw new DomainException('Unknown action.');
        }
    } catch (DomainException $e) {
        $message = $e->getMessage();
    } catch (Throwable $e) {
        $message = 'Request could not be completed.';
        //error_log('Core request failed: ' . get_class($e));
        error_log('Core request failed: ' . get_class($e));

        if (env('APP_ENV') === 'local') {
            error_log('Error Message: ' . $e->getMessage());
            error_log('Error File: ' . $e->getFile());
            error_log('Error Line: ' . $e->getLine());
        }
    }
}
$u = current_user();
// Redirect authenticated students to their dashboard.
if (
    $u &&
    $portal === 'student' &&
    ($_SESSION['portal'] ?? '') === 'student' &&
    !isset($_GET['account'])
) {
    header('Location: /student.php', true, 303);
    exit;
}
if ($u && ($_SESSION['portal'] ?? '') === $portal && $portal !== 'student' && !isset($_GET['account'])) {
    header('Location: ' . ($portal === 'owner' ? '/owner.php' : '/crm.php?module=dashboard'));
    exit;
}

function hidden(string $action): void
{
    echo '<input type="hidden" name="csrf" value="' . h(csrf()) . '"><input type="hidden" name="action" value="' . h($action) . '">';
}
?>
<?php
// UI mode is presentation only; POST actions retain server-side portal checks.
$local = local_password_only();
$view = is_string($_GET['view'] ?? null) ? $_GET['view'] : 'login';
if (!in_array($view, ['login', 'register', 'recovery'], true) || ($view === 'register' && $portal !== 'student') || ($view === 'recovery' && ($portal === 'owner' || $local))) $view = 'login';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && field('action') === 'register' && !isset($_SESSION['challenge'])) $view = 'register';
$challenge = !empty($_SESSION['challenge']) && ($_SESSION['pending_portal'] ?? $_SESSION['recovery_portal'] ?? '') === $portal;
$reset = !empty($_SESSION['reset']) && ($_SESSION['recovery_portal'] ?? '') === $portal && $portal !== 'owner';
$rb784 = !$u && $portal==='student' && $view==='login' && !$challenge && !$reset ? rb784_pending() : null;
$heading = $rb784 ? 'Device limit reached' : ($u ? 'Welcome back' : ($reset ? 'Set a new password' : ($challenge ? 'Verify your email' : ($view === 'register' ? 'Create your account' : ($view === 'recovery' ? 'Recover your account' : 'Welcome back')))));
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <meta name="robots" content="noindex,nofollow">
    <title><?= h(ucfirst($portal)) ?> sign in | My Rubani</title>
    <link rel="stylesheet" href="/assets/rb71-login.css">
    <script src="/assets/rb71-login.js" defer></script>
</head>

<body class="rb71-login">
    <main class="rb71-shell">
        <div class="rb71-card">
            <div class="rb71-brand"><span class="rb71-mark"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 3 3 8l9 5 9-5-9-5ZM5 11v6l7 4 7-4v-6" />
                    </svg></span><strong>My Rubani</strong></div>
            <div class="rb71-intro"><span class="rb71-kicker"><?= h(ucfirst($portal)) ?> portal</span>
                <h1><?= h($heading) ?></h1>
                <p><?= $u ? 'Manage your current session.' : ($challenge ? 'Enter the six-digit code sent to your email.' : ($view === 'register' ? 'Start your learning journey.' : 'Secure access to your workspace.')) ?></p>
            </div>
            <?php if ($message !== ''): ?><div class="rb71-notice" role="status"><?= h($message) ?></div><?php endif; ?>
            <?php if ($u): ?><div class="rb71-session"><strong><?= h($u['username']) ?></strong>
                    <p><?= ($_SESSION['portal'] ?? '') === $portal ? 'You are signed in.' : 'Sign out before switching portals.' ?></p>
                </div>
                <form method="post" action="<?= h($entry) ?>"><?php hidden('logout'); ?><button class="rb71-submit">Sign out</button></form>
            <?php elseif ($rb784): ?>
                <p>Choose an existing browser to remove, then confirm your password. This will sign out that device.</p>
                <form method="post" action="<?=h($entry)?>"><?php hidden('device_choice'); ?>
                <label>Registered device<select name="device_id" required><option value="">Select device</option>
                <?php foreach(run('SELECT id,label,last_seen_at FROM user_devices WHERE user_id=? AND revoked_at IS NULL ORDER BY last_seen_at DESC,id DESC',[(int)$rb784['uid']])->get_result()->fetch_all(MYSQLI_ASSOC) as $d): ?>
                <option value="<?=(int)$d['id']?>"><?=h(rb784_label($d['label']??'').' · '.($d['last_seen_at']?(new DateTimeImmutable($d['last_seen_at'],new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y, h:i A').' IST':'No activity'))?></option><?php endforeach; ?></select></label>
                <label>Current password<input type="password" name="password" maxlength="72" required autocomplete="current-password"></label><button class="rb71-submit">Remove device and sign in</button></form>
                <form method="post" action="<?=h($entry)?>"><?php hidden('device_cancel'); ?><button class="rb71-submit">Cancel</button></form>
            <?php elseif ($reset): ?><form method="post" action="<?= h($entry) ?>"><?php hidden('reset'); ?><label>New password<input type="password" name="password" minlength="12" maxlength="72" required autocomplete="new-password"></label><button class="rb71-submit">Update password</button></form>
            <?php elseif ($challenge && !$local): ?><form method="post" action="<?= h($entry) ?>"><?php hidden('verify'); ?><label>Verification code<input name="code" inputmode="numeric" pattern="[0-9]{6}" maxlength="6" required autocomplete="one-time-code"></label><button class="rb71-submit">Verify code</button></form>
            <?php elseif ($view === 'register'): ?><form method="post" action="<?= h($entry) ?>?view=register"><?php hidden('register'); ?><label>Full name<input name="name" maxlength="191" required autocomplete="name"></label><label>Username<input name="username" pattern="[A-Za-z0-9_]{3,40}" required autocomplete="username"></label><label>Email address<input name="email" type="email" maxlength="191" required autocomplete="email"></label><label>Password<span class="rb71-password"><input type="password" name="password" minlength="12" maxlength="72" required autocomplete="new-password"><button type="button" data-rb71-toggle aria-label="Show password" aria-pressed="false">Show</button></span></label><small>Use at least 12 characters (maximum 72 bytes).</small><button class="rb71-submit">Create account</button></form>
                <p class="rb71-switch">Already registered? <a href="<?= h($entry) ?>">Sign in</a></p>
            <?php elseif ($view === 'recovery'): ?><form method="post" action="<?= h($entry) ?>?view=recovery"><?php hidden('request'); ?><label>Email address<input name="email" type="email" required autocomplete="email"></label><label>Request type<select name="purpose">
                            <option value="reset">Reset password</option>
                            <option value="verify">Verify registration</option>
                        </select></label><button class="rb71-submit">Send verification code</button></form>
                <p class="rb71-switch"><a href="<?= h($entry) ?>">Back to sign in</a></p>
            <?php else: ?><form method="post" action="<?= h($entry) ?>"><?php hidden('login'); ?><label>Email or username<input name="identifier" maxlength="191" required autocomplete="username" placeholder="Enter your email or username"></label><label>Password<span class="rb71-password"><input type="password" name="password" maxlength="72" required autocomplete="current-password" placeholder="Enter your password"><button type="button" data-rb71-toggle aria-label="Show password" aria-pressed="false">Show</button></span></label><?php if (!$local && $portal !== 'owner'): ?><a class="rb71-forgot" href="<?= h($entry) ?>?view=recovery">Forgot password?</a><?php endif; ?><button class="rb71-submit">Sign in <span aria-hidden="true">→</span></button></form><?php if ($portal === 'student'): ?><p class="rb71-switch">New to My Rubani? <a href="<?= h($entry) ?>?view=register">Create an account</a></p><?php endif; ?><?php endif; ?>
                    <?php if ($local): ?><p class="rb71-local">Local development · Email OTP disabled</p><?php endif; ?>
        </div>
        <footer class="rb71-footer"><?php if ($portal !== 'owner'): ?><a href="/">← Back to website</a><span>·</span><?php endif; ?><span>My Rubani Project</span></footer>
    </main>
</body>

</html>