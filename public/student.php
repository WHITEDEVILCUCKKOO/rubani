<?php
require dirname(__DIR__) . '/bootstrap/app.php';
require_once dirname(__DIR__) . '/functions/student-account.php';
header('X-Robots-Tag: noindex, nofollow');
// Never accept a student ID from the browser.
$u = current_user();
if (!$u) {
    header('Location: /student-login');
    exit;
}
$uid = (int)$u['id'];
if (($_SESSION['portal'] ?? '') !== 'student' || !rb71_role($uid, 'student')) {
    http_response_code(403);
    exit('Student access only.');
}
// Profile changes are restricted to the authenticated student.
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    post_guard();
    $action = field('action');
    if ($action === 'logout') {
        logout();
        header('Location: /student-login', true, 303);
        exit;
    }
    if ($action !== 'save_profile') {
        try {
            rb723_account($action, $uid);
            $_SESSION['rb72_flash'] = ['ok' => true, 'message' => $action === 'send_email' ? 'Code sent to your new email.' : 'Changes saved.'];
        } catch (Throwable $e) {
            $_SESSION['rb72_flash'] = ['ok' => false, 'message' => $e instanceof DomainException ? $e->getMessage() : ($e instanceof mysqli_sql_exception && $e->getCode() === 1062 ? 'Email or phone unavailable.' : 'Unable to save changes.')];
        }
        header('Location: /student.php#profile', true, 303);
        exit;
    }
    $transaction = false;
    try {
        limit('student_profile', (string)$uid, 10, 900);
        $fullName = trim(field('full_name'));
        $username = trim(field('username'));
        $bio = trim(field('bio'));
        if ($fullName === '' || strlen($fullName) > 191 || !preg_match('/^[a-zA-Z0-9_]{3,40}$/D', $username) || strlen($bio) > 2000) {
            throw new DomainException('Enter a valid name, username and bio.');
        }
        db()->begin_transaction();
        $transaction = true;
        $locked = one('SELECT id,password_hash,status FROM users WHERE id=? FOR UPDATE', [$uid]);
        if (!$locked || $locked['status'] !== 'active' || !rb71_role($uid, 'student') || !password_verify(field('current_password'), $locked['password_hash'])) {
            throw new DomainException('Unable to verify your current password or account.');
        }
        run('UPDATE users SET username=? WHERE id=?', [$username, $uid]);
        run('INSERT INTO user_profiles(user_id,full_name,bio) VALUES(?,?,?) ON DUPLICATE KEY UPDATE full_name=VALUES(full_name),bio=VALUES(bio)', [$uid, $fullName, $bio]);
        audit('student_profile_updated', $uid);
        db()->commit();
        $transaction = false;
        $_SESSION['rb72_flash'] = ['ok' => true, 'message' => 'Profile updated successfully.'];
    } catch (Throwable $e) {
        if ($transaction) db()->rollback();
        $message = $e instanceof DomainException ? $e->getMessage() : ($e instanceof mysqli_sql_exception && $e->getCode() === 1062 ? 'Username unavailable. Choose another username.' : 'Unable to update profile. Please try again.');
        $_SESSION['rb72_flash'] = ['ok' => false, 'message' => $message];
        if (!($e instanceof DomainException)) error_log('Student profile update failed: ' . get_class($e));
    }
    header('Location: /student.php#profile', true, 303);
    exit;
}
$flash = $_SESSION['rb72_flash'] ?? null;
unset($_SESSION['rb72_flash']);
// Fetch latest account details of the authenticated student.
$account = one(
    'SELECT username, email, phone, phone_verified_at
     FROM users WHERE id=?',
    [$uid]
);

$u = array_merge($u, $account ?? []);
$profile = one('SELECT full_name,bio,avatar_key FROM user_profiles WHERE user_id=?', [$uid]);
$avatarPath = rb723_path($profile['avatar_key'] ?? '');
$hasAvatar = $avatarPath && is_file($avatarPath);
$name = $profile['full_name'] ?? $u['username'];
$courses = run("SELECT c.id,c.title,c.thumbnail_id,c.slug,c.status, MAX(CASE WHEN e.revoked_at IS NULL AND e.starts_at<=UTC_TIMESTAMP() AND (e.ends_at IS NULL OR e.ends_at>UTC_TIMESTAMP()) THEN 1 ELSE 0 END) AS active, MAX(CASE WHEN e.revoked_at IS NULL AND e.starts_at<=UTC_TIMESTAMP() AND e.ends_at IS NULL THEN 1 ELSE 0 END) AS lifetime, MAX(CASE WHEN e.revoked_at IS NULL AND e.starts_at<=UTC_TIMESTAMP() THEN e.ends_at END) AS expiry, MAX(p.completed_at) AS completed FROM enrollments e JOIN courses c ON c.id=e.course_id LEFT JOIN course_progress p ON p.course_id=c.id AND p.user_id=e.user_id WHERE e.user_id=? GROUP BY c.id,c.title,c.thumbnail_id,c.slug,c.status ORDER BY c.title", [$uid])->get_result()->fetch_all(MYSQLI_ASSOC);
$orders = run('SELECT order_no,total_minor,currency,status,created_at FROM orders WHERE user_id=? ORDER BY id DESC LIMIT 20', [$uid])->get_result()->fetch_all(MYSQLI_ASSOC);
$active = count(array_filter($courses, fn($c) => $c['active']));
$completed = count(array_filter($courses, fn($c) => $c['completed']));
function rb72_date($v)
{
    return $v ? (new DateTimeImmutable($v, new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y') : '—';
}
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Student Dashboard | My Rubani</title>
    <link rel="stylesheet" href="/assets/student72.css">
    <script src="/assets/student72.js" defer></script>
    <script src="/assets/student724.js" defer></script>
    <link rel="stylesheet" href="/assets/student74.css">
</head>

<body class="rb72">
    <aside id="rb72-nav"><a class="rb72-brand" href="/"><span class="rb72-logo"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 7v14M3 4c4-1 7 0 9 3 2-3 5-4 9-3v15c-4-1-7 0-9 2-2-2-5-3-9-2z" />
                </svg></span>My Rubani</a><small>LEARNING WORKSPACE</small>
        <nav><a href="#overview" data-rb72-tab="overview"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="7" height="7" rx="1" />
                    <rect x="14" y="3" width="7" height="7" rx="1" />
                    <rect x="3" y="14" width="7" height="7" rx="1" />
                    <rect x="14" y="14" width="7" height="7" rx="1" />
                </svg><span>Dashboard</span></a><a href="#courses" data-rb72-tab="courses"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 7v14M3 4c4-1 7 0 9 3 2-3 5-4 9-3v15c-4-1-7 0-9 2-2-2-5-3-9-2z" />
                </svg><span>My Courses</span></a><a href="#orders" data-rb72-tab="orders"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="5" width="18" height="14" rx="3" />
                    <path d="M3 10h18M7 15h4" />
                </svg><span>Order History</span></a><a href="#profile" data-rb72-tab="profile"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="8" r="4" />
                    <path d="M4 21v-2a8 8 0 0 1 16 0v2" />
                </svg><span>My Profile</span></a><a href="/courses.php"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="9" />
                    <path d="m16 8-2 6-6 2 2-6z" />
                </svg><span>Explore Courses</span></a></nav>
        <form method="post"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="logout"><button><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M10 3H4v18h6M9 12h12m-4-4 4 4-4 4" />
                </svg> Sign out</button></form>
    </aside><button class="rb72-overlay" aria-label="Close menu" hidden></button>
    <main>
        <header><button id="rb72-menu" aria-controls="rb72-nav" aria-expanded="false" aria-label="Open menu"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M4 6h16M4 12h16M4 18h16" />
                </svg></button>
            <div class="rb72-heading"><small>STUDENT PORTAL</small><strong id="rb72-title">Dashboard</strong></div>
            <div class="rb72-tools"><button id="rb72-theme" aria-label="Toggle dark mode" aria-pressed="false"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="4" />
                        <path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l2 2m10 10 2 2M5 19l2-2M17 7l2-2" />
                    </svg><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 13A9 9 0 0 1 11 3a9 9 0 1 0 10 10z" />
                    </svg><span></span></button>
                <div class="rb72-avatar"><?php if ($hasAvatar): ?><img src="/student-avatar.php" alt="Profile photo"><?php else: ?><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="8" r="4" />
                            <path d="M4 21v-2a8 8 0 0 1 16 0v2" />
                        </svg><?php endif; ?></div>
            </div>
        </header>
        <div id="overview" data-rb72-panel>
            <section class="rb72-hero"><small>YOUR LEARNING JOURNEY</small>
                <h1>Welcome, <?= h($name) ?>!</h1>
                <p>Build your skills, one lesson at a time.</p><a href="/courses.php">Explore courses →</a>
            </section>
            <div class="rb72-stats"><?php foreach (['Enrolled courses' => count($courses), 'Active courses' => $active, 'Completed courses' => $completed] as $label => $value): ?><article><small><?= h($label) ?></small><strong><?= $value ?></strong></article><?php endforeach; ?></div>
            <div class="rb72-panel rb72-next">
                <h2>Your learning space</h2>
                <p>Find your enrolled courses, review orders and manage your profile.</p><a href="#courses">View my courses →</a>
            </div>
        </div>
        <section id="courses" data-rb72-panel>
            <?php if (!$courses): ?><div class="rb72-panel">
                    <p>You have not enrolled in any courses yet.</p><a href="/courses.php">Browse available courses</a>
                </div><?php else: ?>
                <div class="rb74-grid">
                    <?php foreach ($courses as $c):
                            $available = (bool)$c['active'] && $c['status'] === 'published';
                            $days = $c['expiry'] ? max(0, (int)ceil(((new DateTimeImmutable($c['expiry'], new DateTimeZone('UTC')))->getTimestamp() - time()) / 86400)) : 0;
                    ?>
                        <article class="rb74-course">
                            <?php if ($c['thumbnail_id']): ?><img class="rb74-cover" src="/public-image.php?id=<?= (int)$c['thumbnail_id'] ?>" alt="" loading="lazy"><?php else: ?><div class="rb74-cover rb74-placeholder">My Rubani · Learning</div><?php endif ?>
                            <div class="rb74-content"><span class="rb74-status <?= $available ? 'rb74-active' : '' ?>"><?= $available ? 'Active' : 'Access unavailable' ?></span>
                                <h3><?= h($c['title']) ?></h3>
                                <p><?= $available && $c['lifetime'] ? 'Lifetime access' : ($available ? $days . ' days remaining' : 'Access unavailable') ?></p>
                                <p>Expiry: <?= $c['lifetime'] ? 'Lifetime' : h(rb72_date($c['expiry'])) ?></p>
                                <p><?= $c['completed'] ? 'Completed' : 'Completion not recorded' ?></p>
                                <div class="rb74-progress" role="progressbar" aria-label="Course completion" aria-valuemin="0" aria-valuemax="100" aria-valuenow="<?= $c['completed'] ? 100 : 0 ?>"><span class="<?= $c['completed'] ? 'rb74-complete' : '' ?>"></span></div>
                                <?php if ($available): ?><a class="rb74-action" href="/course-details.php?slug=<?= rawurlencode($c['slug']) ?>">View course details</a><small>Learning player coming in the next update.</small><?php else: ?><span class="rb74-disabled">Access unavailable</span><?php endif ?>
                            </div>
                        </article><?php endforeach ?>
                </div><?php endif ?>
        </section>
        <section id="orders" data-rb72-panel>
            <div class="rb72-panel rb72-scroll"><?php if (!$orders): ?><p>No orders yet.</p><?php else: ?><table>
                        <thead>
                            <tr>
                                <th>Order</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th>Date (IST)</th>
                            </tr>
                        </thead>
                        <tbody><?php foreach ($orders as $o): ?><tr>
                                    <td><?= h($o['order_no']) ?></td>
                                    <td><?= h($o['currency']) ?> <?= number_format($o['total_minor'] / 100, 2) ?></td>
                                    <td><?= h($o['status']) ?></td>
                                    <td><?= h(rb72_date($o['created_at'])) ?></td>
                                </tr><?php endforeach; ?></tbody>
                    </table><?php endif; ?></div>
        </section>
        <section id="profile" data-rb72-panel>
            <div class="rb72-panel rb722-profile">
                <div class="rb722-profile-head">
                    <div class="rb724-photo">
                        <div class="rb722-initial"><?php if ($hasAvatar): ?><img src="/student-avatar.php" alt="Profile photo"><?php else: ?><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">
                                    <circle cx="12" cy="8" r="4" />
                                    <path d="M4 21v-2a8 8 0 0 1 16 0v2" />
                                </svg><?php endif; ?></div><button type="button" class="rb724-camera" data-photo-menu aria-expanded="false" aria-label="Edit profile photo"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M3 7h4l2-3h6l2 3h4v13H3z" />
                                <circle cx="12" cy="13" r="4" />
                            </svg></button>
                        <div class="rb724-menu" hidden><button type="button" data-open="upload_avatar"><?= $hasAvatar ? 'Change photo' : 'Add photo' ?></button><?php if ($hasAvatar): ?><button type="button" data-open="remove_avatar">Remove photo</button><?php endif; ?></div>
                    </div>
                    <div>
                        <h2><?= h($name) ?></h2>
                        <p>Student account · Personal information</p><small>Manage your learning identity</small>
                    </div>
                </div>
                <?php if ($flash): ?><p role="status" class="rb722-flash <?= $flash['ok'] ? 'rb722-ok' : 'rb722-error' ?>"><?= h($flash['message']) ?></p><?php endif; ?>
                <h2 class="rb724-heading">Personal information</h2>
                <form method="post" action="/student.php#profile" class="rb722-form">
                    <input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="save_profile">
                    <div class="rb722-fields">
                        <label>Full name<input name="full_name" required maxlength="191" autocomplete="name" value="<?= h($name) ?>"></label>
                        <label>Username<input name="username" required minlength="3" maxlength="40" pattern="[A-Za-z0-9_]{3,40}" autocomplete="username" value="<?= h($u['username']) ?>"></label>

                        <label class="rb722-wide">About me<textarea name="bio" maxlength="2000" rows="4"><?= h($profile['bio'] ?? '') ?></textarea></label>
                        <div class="rb722-wide">

                            <label for="rb724-current-password">
                                Current password
                            </label>

                            <div class="rb724-password-wrap">

                                <input type="password"
                                    id="rb724-current-password"
                                    name="current_password"
                                    required
                                    maxlength="72"
                                    autocomplete="current-password">

                                <button type="button"
                                    class="rb724-password-toggle"
                                    aria-label="Show password"
                                    aria-pressed="false">

                                    <svg viewBox="0 0 24 24"
                                        fill="none"
                                        stroke="currentColor"
                                        stroke-width="1.8">

                                        <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7Z" />
                                        <circle cx="12" cy="12" r="3" />
                                        <path class="rb724-eye-slash" d="M3 3l18 18" />

                                    </svg>

                                </button>

                            </div>

                            <small>
                                Confirm your password to save profile changes.
                            </small>

                        </div>
                    </div>
                    <div class="rb722-actions"><button type="reset">Cancel</button><button type="submit">Save changes</button></div>
                </form>
            </div>
            <div class="rb72-panel rb724-security">
                <h2>Account security</h2>
                <p>Manage your contact details and sign-in credentials.</p>
                <div class="rb724-row">
                    <div><strong>Email address</strong>
                        <p><?= h($u['email'] ?? '') ?></p>
                    </div><button type="button" data-open="send_email">Edit</button>
                </div>
                <div class="rb724-row">
                    <div><strong>Phone number</strong>
                        <p><?= h($u['phone'] ?: 'Not added') ?> · <?= empty($u['phone_verified_at']) ? 'Unverified' : 'Verified' ?></p>
                    </div><button type="button" data-open="save_phone">Edit</button>
                </div>
                <div class="rb724-row">
                    <div><strong>Password</strong>
                        <p>••••••••</p>
                    </div><button type="button" data-open="change_password">Change</button>
                </div>
            </div>
            <div class="rb724-dialogs">
                <dialog class="rb724-dialog" id="rb724-upload_avatar" aria-labelledby="rb724-title-upload_avatar">
                    <div class="rb724-dialog-head">
                        <h2 id="rb724-title-upload_avatar">Upload profile photo</h2><button type="button" data-close aria-label="Close">×</button>
                    </div>
                    <form class="rb723-card" method="post" action="/student.php#profile" enctype="multipart/form-data"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="upload_avatar"><canvas class="rb724-preview" width="240" height="240" hidden aria-label="Selected photo preview"></canvas>
                        <p data-photo-error role="status"></p>
                        <div class="rb722-fields"><label>Photo (JPG, PNG, WebP · 20 MB)<input type="file" name="avatar" accept="image/jpeg,image/png,image/webp" required></label><label>Current password<input type="password" name="current_password" required autocomplete="current-password" maxlength="72"></label></div>
                        <div class="rb722-actions"><button type="submit">Upload profile photo</button></div>
                    </form>
                </dialog>
                <dialog class="rb724-dialog" id="rb724-remove_avatar" aria-labelledby="rb724-title-remove_avatar">
                    <div class="rb724-dialog-head">
                        <h2 id="rb724-title-remove_avatar">Remove profile photo</h2><button type="button" data-close aria-label="Close">×</button>
                    </div>
                    <form class="rb723-card" method="post" action="/student.php#profile"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="remove_avatar">
                        <div class="rb722-fields"><label>Current password<input type="password" name="current_password" required autocomplete="current-password" maxlength="72"></label></div>
                        <div class="rb722-actions"><button type="submit">Remove profile photo</button></div>
                    </form>
                </dialog>
                <dialog class="rb724-dialog" id="rb724-save_phone" aria-labelledby="rb724-title-save_phone">
                    <div class="rb724-dialog-head">
                        <h2 id="rb724-title-save_phone">Save phone number</h2><button type="button" data-close aria-label="Close">×</button>
                    </div>
                    <form class="rb723-card" method="post" action="/student.php#profile"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="save_phone">
                        <div class="rb722-fields"><label>Phone (unverified until SMS integration)<input type="tel" name="phone" required maxlength="20" value="<?= h($u['phone'] ?? '') ?>"></label><label>Current password<input type="password" name="current_password" required autocomplete="current-password" maxlength="72"></label></div>
                        <div class="rb722-actions"><button type="submit">Save phone number</button></div>
                    </form>
                </dialog>
                <dialog class="rb724-dialog" id="rb724-send_email" aria-labelledby="rb724-title-send_email">
                    <div class="rb724-dialog-head">
                        <h2 id="rb724-title-send_email">Send email verification code</h2><button type="button" data-close aria-label="Close">×</button>
                    </div>
                    <form class="rb723-card" method="post" action="/student.php#profile"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="send_email">
                        <div class="rb722-fields"><label>New email<input type="email" name="new_email" required maxlength="191"></label><label>Current password<input type="password" name="current_password" required autocomplete="current-password" maxlength="72"></label></div>
                        <div class="rb722-actions"><button type="submit">Send email verification code</button></div>
                    </form>
                </dialog><?php if (!empty($_SESSION['rb723_email'])): ?><dialog class="rb724-dialog" id="rb724-verify_email" aria-labelledby="rb724-title-verify_email">
                        <div class="rb724-dialog-head">
                            <h2 id="rb724-title-verify_email">Verify new email</h2><button type="button" data-close aria-label="Close">×</button>
                        </div>
                        <form class="rb723-card" method="post" action="/student.php#profile"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="verify_email">
                            <div class="rb722-fields"><label>Six-digit code<input name="code" inputmode="numeric" pattern="[0-9]{6}" required maxlength="6" autocomplete="one-time-code"></label></div>
                            <div class="rb722-actions"><button type="submit">Verify new email</button></div>
                        </form>
                    </dialog><button type="button" class="rb724-verify" data-open="verify_email">Enter email verification code</button><?php endif; ?><dialog class="rb724-dialog" id="rb724-change_password" aria-labelledby="rb724-title-change_password">
                    <div class="rb724-dialog-head">
                        <h2 id="rb724-title-change_password">Change password</h2><button type="button" data-close aria-label="Close">×</button>
                    </div>
                    <form class="rb723-card" method="post" action="/student.php#profile"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="change_password">
                        <div class="rb722-fields"><label>New password<input type="password" name="new_password" required minlength="12" maxlength="72" autocomplete="new-password"></label><label>Confirm password<input type="password" name="confirm_password" required minlength="12" maxlength="72" autocomplete="new-password"></label><label>Current password<input type="password" name="current_password" required autocomplete="current-password" maxlength="72"></label></div>
                        <div class="rb722-actions"><button type="submit">Change password</button></div>
                    </form>
                </dialog>
            </div>
        </section>
    </main>
</body>

</html>