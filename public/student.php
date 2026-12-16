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
// Global sign-out must work from every student tab, regardless of finance permissions.
if ($_SERVER['REQUEST_METHOD'] === 'POST' && field('action') === 'logout') {
    post_guard();
    logout();
    header('Location: /student-login', true, 303);
    exit;
}
if ($_SERVER['REQUEST_METHOD']==='POST' && field('action')==='quiz_submit') { require_once dirname(__DIR__).'/functions/quiz-student09d.php'; rb9s_submit($uid); }
if ($_SERVER['REQUEST_METHOD']==='POST' && field('action')==='assignment_submit') { require_once dirname(__DIR__).'/functions/assignment-student09d.php'; rb9f_submit($uid); }
$rbfinView=is_string($_GET['finance']??null)?$_GET['finance']:'';
$rbfinAllowed=allowed($uid,'student.purchase');
// Route only finance actions to the finance controller; logout/profile use their own handlers.
$rbfinPost = $_SERVER['REQUEST_METHOD'] === 'POST';
$rbfinAction = $rbfinPost ? field('action') : '';
if ((!$rbfinPost && (in_array($rbfinView,['payments','refunds'],true)||isset($_GET['receipt'])))
    || ($rbfinPost && in_array($rbfinView,['payments','refunds'],true)
        && in_array($rbfinAction,['finance_read','refund','cancel'],true))) {
    require __DIR__.'/includes/student-finance-controller.php';
}
$rbfinReads=true;
try { $rbfinUnread=$rbfinAllowed?(int)one("SELECT COUNT(*) n FROM refunds r JOIN payments p ON p.id=r.payment_id JOIN orders o ON o.id=p.order_id LEFT JOIN refund_student_reads v ON v.refund_id=r.id AND v.user_id=o.user_id WHERE o.user_id=? AND r.status<>'requested' AND (v.seen_version IS NULL OR v.seen_version<>r.updated_at)",[$uid])['n']:0; } catch (mysqli_sql_exception $e) { if ((int)$e->getCode()!==1146) throw $e; $rbfinReads=false; $rbfinUnread=0; }
// Profile changes are restricted to the authenticated student.
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    post_guard();
    $action = field('action');
    if (!allowed($uid, 'student.profile')) { http_response_code(403); exit('Profile access denied'); }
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
$rb79CanLearn = allowed($uid, 'student.learn');
$rb79CanProfile = allowed($uid, 'student.profile');
header('Cache-Control: private, no-store');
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
$courses = run("SELECT c.id,c.title,c.thumbnail_id,c.slug,c.status, MAX(CASE WHEN e.revoked_at IS NULL AND NOT (e.source='purchase' AND EXISTS (SELECT 1 FROM order_items ri JOIN payments rp ON rp.order_id=ri.order_id WHERE ri.id=e.order_item_id AND rp.status='completed' AND rp.verified_at IS NOT NULL AND rp.provider='phonepe' AND EXISTS (SELECT 1 FROM refunds rr WHERE rr.payment_id=rp.id AND rr.status IN ('approved','processing','pending')) AND (SELECT COALESCE(SUM(rr2.amount_minor),0) FROM refunds rr2 WHERE rr2.payment_id=rp.id AND rr2.status IN ('approved','processing','pending','completed'))>=rp.amount_minor)) AND e.starts_at<=UTC_TIMESTAMP() AND (e.ends_at IS NULL OR e.ends_at>UTC_TIMESTAMP()) THEN 1 ELSE 0 END) AS active, MAX(CASE WHEN e.revoked_at IS NULL AND NOT (e.source='purchase' AND EXISTS (SELECT 1 FROM order_items ri JOIN payments rp ON rp.order_id=ri.order_id WHERE ri.id=e.order_item_id AND rp.status='completed' AND rp.verified_at IS NOT NULL AND rp.provider='phonepe' AND EXISTS (SELECT 1 FROM refunds rr WHERE rr.payment_id=rp.id AND rr.status IN ('approved','processing','pending')) AND (SELECT COALESCE(SUM(rr2.amount_minor),0) FROM refunds rr2 WHERE rr2.payment_id=rp.id AND rr2.status IN ('approved','processing','pending','completed'))>=rp.amount_minor)) AND e.starts_at<=UTC_TIMESTAMP() AND e.ends_at IS NULL THEN 1 ELSE 0 END) AS lifetime, MAX(CASE WHEN e.revoked_at IS NULL AND NOT (e.source='purchase' AND EXISTS (SELECT 1 FROM order_items ri JOIN payments rp ON rp.order_id=ri.order_id WHERE ri.id=e.order_item_id AND rp.status='completed' AND rp.verified_at IS NOT NULL AND rp.provider='phonepe' AND EXISTS (SELECT 1 FROM refunds rr WHERE rr.payment_id=rp.id AND rr.status IN ('approved','processing','pending')) AND (SELECT COALESCE(SUM(rr2.amount_minor),0) FROM refunds rr2 WHERE rr2.payment_id=rp.id AND rr2.status IN ('approved','processing','pending','completed'))>=rp.amount_minor)) AND e.starts_at<=UTC_TIMESTAMP() THEN e.ends_at END) AS expiry, MAX(CASE WHEN e.revoked_at IS NULL AND (e.source='purchase' AND EXISTS (SELECT 1 FROM order_items ri JOIN payments rp ON rp.order_id=ri.order_id WHERE ri.id=e.order_item_id AND rp.status='completed' AND rp.verified_at IS NOT NULL AND rp.provider='phonepe' AND EXISTS (SELECT 1 FROM refunds rr WHERE rr.payment_id=rp.id AND rr.status IN ('approved','processing','pending')) AND (SELECT COALESCE(SUM(rr2.amount_minor),0) FROM refunds rr2 WHERE rr2.payment_id=rp.id AND rr2.status IN ('approved','processing','pending','completed'))>=rp.amount_minor)) THEN 1 ELSE 0 END) AS refund_suspended, MAX(CASE WHEN e.source='purchase' AND e.revoked_at IS NOT NULL AND EXISTS (SELECT 1 FROM order_items oi JOIN orders oo ON oo.id=oi.order_id WHERE oi.id=e.order_item_id AND oo.user_id=e.user_id AND oo.status='refunded') THEN 1 ELSE 0 END) AS refund_completed, MAX(p.completed_at) AS completed FROM enrollments e JOIN courses c ON c.id=e.course_id LEFT JOIN course_progress p ON p.course_id=c.id AND p.user_id=e.user_id WHERE e.user_id=? GROUP BY c.id,c.title,c.thumbnail_id,c.slug,c.status ORDER BY c.title", [$uid])->get_result()->fetch_all(MYSQLI_ASSOC);
require_once dirname(__DIR__).'/functions/progress77.php';
foreach($courses as &$row){$parts=rb77b_parts($uid,(int)$row['id']);$row['percent']=rb77b_percent($parts);$row['completed']=$row['percent']===100;$row['started']=count(array_filter($parts,fn($p)=>$p['updated_at']!==null))>0;}unset($row);
$orders = run("SELECT order_no,total_minor,currency,status,created_at FROM orders WHERE user_id=? AND order_no NOT LIKE 'RB-PGTEST%' AND order_no NOT LIKE 'RB-DBTEST%' ORDER BY id DESC LIMIT 20", [$uid])->get_result()->fetch_all(MYSQLI_ASSOC);
require_once dirname(__DIR__) . '/functions/student-dashboard.php';
$recommend = rb76d_recommend($uid);
$activity = rb76d_activity($uid);
$active = count(array_filter($courses, fn($c) => $c['active'] && $c['status']==='published'));
$expired = count(array_filter($courses, fn($c) => !$c['active'] && !$c['lifetime'] && $c['expiry'] && strtotime($c['expiry'].' UTC')<=time()));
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
<link rel="stylesheet" href="/assets/student76.css?v=761">
<script src="/assets/student76.js" defer></script>
<link rel="stylesheet" href="/assets/learn77.css">
<link rel="stylesheet" href="/assets/learning77.css">
<link rel="stylesheet" href="/assets/notes-d3.css">
<script src="/assets/notes-d3.js" defer></script>
<script src="/assets/hls.min.js" defer></script>
<script src="/assets/learn77.js" defer></script>
<script src="/assets/player77c.js" defer></script>
    <link rel="stylesheet" href="/assets/student-devices783.css">
<link rel="stylesheet" href="/assets/payment-finance-ui.css">
<link rel="stylesheet" href="/assets/student-finance811.css">
<script defer src="/assets/student-finance811.js"></script>
<link rel="stylesheet" href="/assets/frontend/css/content09c.css">
<link rel="stylesheet" href="/assets/assignment09d-student.css?v=2">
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
                </svg><span>My Courses</span></a><a href="/student.php#learning" data-rb72-tab="learning"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><rect x="3" y="4" width="18" height="16" rx="3"/><path d="m10 8 6 4-6 4z"/></svg><span>Learning Studio</span></a><a href="/student.php#orders" data-rb72-tab="orders"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="5" width="18" height="14" rx="3" />
                    <path d="M3 10h18M7 15h4" />
                </svg><span>Order History</span></a><?php if (allowed($uid, 'student.purchase')): ?><a data-rb811-finance="payments" href="/student.php?finance=payments#orders"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><rect x="3" y="5" width="18" height="14" rx="3"/><path d="M3 10h18"/></svg><span>My Payments</span></a><a data-rb811-finance="refunds" href="/student.php?finance=refunds#orders"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M4 11h12a5 5 0 0 1 0 10M4 11l5-5M4 11l5 5"/></svg><span>My Refunds</span><?php if($rbfinUnread):?><span class="rbfin-count"><?=$rbfinUnread?></span><?php endif;?></a><?php endif; ?><a href="#profile" data-rb72-tab="profile"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="8" r="4" />
                    <path d="M4 21v-2a8 8 0 0 1 16 0v2" />
                </svg><span>My Profile</span></a><?php if ($rb79CanProfile): ?><a href="#devices" data-rb72-tab="devices"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><rect x="5" y="3" width="14" height="18" rx="2"/><path d="M10 17h4"/></svg><span>My Devices</span></a><?php endif; ?><a href="/courses.php"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="9" />
                    <path d="m16 8-2 6-6 2 2-6z" />
                </svg><span>Explore Courses</span></a></nav>
        <form method="post"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="logout"><button><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M10 3H4v18h6M9 12h12m-4-4 4 4-4 4" />
                </svg> Sign out</button></form>
    </aside><button class="rb72-overlay" aria-label="Close menu" hidden></button>
    <main>
        <?php require __DIR__.'/includes/announcements09c.php'; ?>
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
            <div class="rb72-stats"><?php foreach (['Enrolled courses' => count($courses), 'Active courses' => $active, 'Completed courses' => $completed, 'Expired courses' => $expired] as $label => $value): ?><article><small><?= h($label) ?></small><strong><?= $value ?></strong></article><?php endforeach; ?></div>
<div class="rb76-layout"><div class="rb76-stack">
<section class="rb72-panel"><div class="rb76-head"><h2>Continue Learning</h2><a class="rb76-btn" href="#courses">View all courses →</a></div><div class="rb76-learning-grid">
<?php $learning=array_filter($courses,fn($c)=>$rb79CanLearn && $c['active'] && $c['status']==='published'); foreach(array_slice($learning,0,4) as $c): $days=$c['expiry']?max(0,(int)ceil((strtotime($c['expiry'].' UTC')-time())/86400)):0; ?>
<article class="rb76-learning-card"><?php if($c['thumbnail_id']):?><img class="rb76-thumb" src="/public-image.php?id=<?=(int)$c['thumbnail_id']?>" alt=""><?php else:?><div class="rb76-thumb">My Rubani</div><?php endif;?><h3><?=h($c['title'])?></h3><p class="rb76-valid"><?= $c['lifetime']?'Lifetime access':$days.' days remaining'?></p><p><?= $c['lifetime']?'No expiry':'Valid until '.h(rb72_date($c['expiry']))?></p><progress class="rb77b-progress" max="100" value="<?=(int)$c['percent']?>"></progress><small><?= (int)$c['percent']?>% completed</small><a class="rb76-btn" href="/student.php?course=<?=(int)$c['id']?>#learning"><?= (int)$c['percent']>=100 ? 'Watch Again' : ($c['started'] ? 'Continue Learning' : 'Start Learning') ?></a></article>
<?php endforeach; if(!$learning):?><p>No active courses. <a href="/courses.php">Explore courses →</a></p><?php endif;?></div></section>
<section class="rb72-panel"><div class="rb76-head"><h2>Recommended for you</h2><a href="/courses.php">Explore all →</a></div>
<?php if($recommend): $promo=$recommend[0];?><div class="rb76-promo"><small>DISCOVER YOUR NEXT COURSE</small><h3><?=h($promo['title'])?></h3><p><?=h($promo['category'])?> · <?= $promo['price_minor']==0?'Free':h($promo['currency'].' '.number_format($promo['price_minor']/100,2))?></p><a class="rb76-btn" href="/course-details.php?slug=<?=rawurlencode($promo['slug'])?>">Explore course →</a></div><?php endif;?>
<div class="rb76-rec"><?php foreach($recommend as $r):?><article><?php if($r['image_id']):?><img class="rb76-thumb" loading="lazy" src="/public-image.php?id=<?=(int)$r['image_id']?>" alt=""><?php else:?><div class="rb76-thumb">▶</div><?php endif;?><small><?=h($r['category'])?> · <?= $r['related_sub']||$r['related']?'Related to your learning':'Discover'?></small><h3><?=h($r['title'])?></h3><p><?= $r['price_minor']==0?'Free':h($r['currency'].' '.number_format($r['price_minor']/100,2))?></p><a class="rb76-btn" href="/course-details.php?slug=<?=rawurlencode($r['slug'])?>">View course →</a></article><?php endforeach;?></div><?php if(!$recommend):?><p>No new courses available right now.</p><?php endif;?></section></div>
<section class="rb72-panel rb76-calendar" data-days="<?=h(json_encode(array_keys($activity['days'])))?>" data-today="<?=$activity['today']->format('Y-m-d')?>"><h2>Login activity</h2><p>Successful sign-ins · IST</p><div class="rb76-cal-controls"><button type="button" data-prev aria-label="Previous month">‹</button><strong data-month></strong><button type="button" data-next aria-label="Next month">›</button></div><div class="rb76-cal"></div><p data-count></p><small> Purple: logged in · Normal: no recorded login</small><div class="rb76-metrics"><?php foreach(['Total login days'=>$activity['total'],'Current streak'=>$activity['current'],'Longest streak'=>$activity['longest']] as $label=>$value):?><div><small><?=h($label)?></small><strong><?=$value?></strong></div><?php endforeach;?></div><p>Last login: <?=h(rb72_date($u['last_login_at']??null))?></p></section></div>
        </div>
        <section id="courses" data-rb72-panel>
            <?php if (!$courses): ?><div class="rb72-panel">
                    <p>You have not enrolled in any courses yet.</p><a href="/courses.php">Browse available courses</a>
                </div><?php else: ?>
                <?php foreach (["Active Courses", "Refunded & Suspended Courses", "Other Courses"] as $group): $groupCourses=array_filter($courses, static function($c) use ($group) { $active=$c["active"] && $c["status"]==="published"; return $group==="Active Courses" ? $active : (!$active && ($group==="Refunded & Suspended Courses" ? (!$c["active"] && ($c["refund_suspended"] || $c["refund_completed"])) : ($c["active"] || (!$c["refund_suspended"] && !$c["refund_completed"])))); }); if (!$groupCourses) continue; ?>
                <h2 class="rb811-heading"><?=h($group)?></h2><div class="rb74-grid">
                    <?php foreach ($groupCourses as $c):
                            $available = $rb79CanLearn && (bool)$c['active'] && $c['status'] === 'published';
                            $days = $c['expiry'] ? max(0, (int)ceil(((new DateTimeImmutable($c['expiry'], new DateTimeZone('UTC')))->getTimestamp() - time()) / 86400)) : 0;
                    ?>
                        <article class="rb74-course">
                            <?php if ($c['thumbnail_id']): ?><img class="rb74-cover" src="/public-image.php?id=<?= (int)$c['thumbnail_id'] ?>" alt="" loading="lazy"><?php else: ?><div class="rb74-cover rb74-placeholder">My Rubani · Learning</div><?php endif ?>
                            <div class="rb74-content"><span class="rb74-status <?= $available ? 'rb74-active' : '' ?>"><?= $available ? 'Active' : (!$c['active'] && $c['refund_suspended'] ? 'Refund suspended' : (!$c['active'] && $c['refund_completed'] ? 'Refunded' : 'Access unavailable')) ?></span>
                                <h3><?= h($c['title']) ?></h3>
                                <p><?= $available && $c['lifetime'] ? 'Lifetime access' : ($available ? $days . ' days remaining' : 'Access unavailable') ?></p>
                                <p>Expiry: <?= $c['lifetime'] ? 'Lifetime' : h(rb72_date($c['expiry'])) ?></p>
                                <p><?= (int)$c['percent'] ?>% completed</p>
                                <progress class="rb77b-progress" max="100" value="<?=(int)$c['percent']?>"></progress>
                                <?php if ($available): ?><a class="rb74-action" href="/student.php?course=<?= (int)$c['id'] ?>#learning"><?= (int)$c['percent']>=100 ? 'Watch Again' : ($c['started'] ? 'Continue Learning' : 'Start Learning') ?></a><?php elseif (!$c['active'] && !$c['refund_suspended'] && $c['refund_completed'] && $c['status']==='published' && $rbfinAllowed): ?><a class="rb74-action" href="/course-details.php?slug=<?=rawurlencode($c['slug'])?>">Buy Again</a><?php else: ?><span class="rb74-disabled">Access unavailable</span><?php endif ?>
                            </div>
                        </article><?php endforeach ?>
                </div><?php endforeach; endif ?>
        </section>
        <section id="learning" data-rb72-panel class="rb77" hidden>
        <?php if(!$rb79CanLearn): ?><p>Learning access is disabled. Contact support.</p><?php elseif(isset($_GET['course'])): require __DIR__.'/includes/learning77.php'; else: ?>
        <a class="rb77-backlink" href="/student.php#courses">← My Courses</a><h2>Choose your course</h2><p>Pick up where you left off.</p><div class="rb74-grid">
        <?php foreach($courses as $course): if(!$course['active'] || $course['status']!=='published') continue; ?>
        <article class="rb74-course"><?php if($course['thumbnail_id']):?><img class="rb74-cover" src="/public-image.php?id=<?=(int)$course['thumbnail_id']?>" alt=""><?php endif;?><div class="rb74-content"><h3><?=h($course['title'])?></h3><progress class="rb77b-progress" max="100" value="<?=(int)$course['percent']?>"></progress><p><?=(int)$course['percent']?>% completed</p><a class="rb74-action" href="/student.php?course=<?=(int)$course['id']?>#learning"><?= (int)$course['percent']>=100 ? 'Watch Again' : 'Continue Learning' ?></a></div></article>
        <?php endforeach; ?></div><?php endif; ?>
        </section>
        <section id="orders" data-rb72-panel><?php if($rbfinAllowed && in_array($rbfinView,['payments','refunds'],true)): require __DIR__.'/includes/student-finance-content.php'; else: ?>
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
                    </table><?php endif; ?></div><?php endif; ?>
        </section>
        <section id="profile" data-rb72-panel><?php if (!$rb79CanProfile): ?><p>Profile access is disabled. Contact support.</p><?php else: ?>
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
            </div><?php endif; ?>
        </section>
        <?php if ($rb79CanProfile): ?><section id="devices" data-rb72-panel hidden><?php require __DIR__.'/includes/student-devices783.php'; ?></section><?php endif; ?>
    </main>
</body>

</html>
