<?php
require dirname(__DIR__) . '/bootstrap/app.php';
require dirname(__DIR__) . '/functions/owner.php';
$owner = rb3_owner();
$msg = '';
// Whitelist navigation and preserve the active module after POST/redirect.
$rb3Tabs = [
    'overview'  => 'Overview',
    'recycle'   => 'Recycle Bin',
    'students'  => 'Students',
    'team'      => 'Team Members',
    'roles'     => 'Roles & Permissions',
    'logs'      => 'Audit Trail',
    'loginlogs' => 'Login History'
];
$rb3Tab = $_GET['tab'] ?? 'overview';
if ($rb3Tab === 'users') $rb3Tab = 'students';
if (!is_string($rb3Tab) || !isset($rb3Tabs[$rb3Tab])) $rb3Tab = 'overview';

if ($rb3Tab === 'recycle') { $rb80Actor=(int)$owner['id']; $rb80Owner=true; require_once dirname(__DIR__).'/functions/crm.php'; require __DIR__.'/includes/recycle80-controller.php'; }
if ($rb3Tab !== 'recycle' && $_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        rb3_action((int)$owner['id']);
        $_SESSION['rb3_flash'] = 'Saved successfully.';
    } catch (DomainException $e) {
        $_SESSION['rb3_flash'] = $e->getMessage();
    } catch (Throwable $e) {
        error_log('Owner operation failed: ' . get_class($e));
        $_SESSION['rb3_flash'] = 'Operation failed.';
    }
    header('Location: owner.php?tab=' . $rb3Tab);
    exit;
}
$msg = $_SESSION['rb3_flash'] ?? '';
unset($_SESSION['rb3_flash']);
$roles = rb3_rows('SELECT * FROM roles ORDER BY name');
$permissions = rb3_rows("SELECT id,code,created_at FROM permissions WHERE code NOT LIKE 'owner.%' ORDER BY code");
// Recent registrations are informational; no automatic grants are made.
$rb79Recent = array_filter($permissions, static fn($p) => strtotime($p['created_at'].' UTC') >= time()-7*86400);
$rb79Groups = [];
foreach ($permissions as $p) { $rb79Groups[explode('.', $p['code'], 2)[0]][] = $p; }
$q = is_string($_GET['q'] ?? null) ? substr($_GET['q'], 0, 100) : '';
$page = max(1, min(100000, (int)($_GET['page'] ?? 1)));
$offset = ($page - 1) * 25;



// Identify student and team accounts using assigned roles.
$rb75StudentCondition = "
    EXISTS (
        SELECT 1
        FROM user_roles ur
        JOIN roles r ON r.id = ur.role_id
        WHERE ur.user_id = u.id
        AND r.code = 'student'
    )
";

$rb75TeamCondition = "
    EXISTS (
        SELECT 1
        FROM user_roles ur
        JOIN roles r ON r.id = ur.role_id
        WHERE ur.user_id = u.id
        AND r.code NOT IN ('student', 'owner')
    )
";

// Owner accounts must never appear in manageable accounts.
$rb75OwnerCondition = "
    NOT EXISTS (
        SELECT 1
        FROM user_roles ur
        JOIN roles r ON r.id = ur.role_id
        WHERE ur.user_id = u.id
        AND r.code = 'owner'
    )
";

$rb75Filter = $rb75OwnerCondition;

if ($rb3Tab === 'students') {
    $rb75Filter .= " AND " . $rb75StudentCondition;
    $rb75Filter .= " AND NOT (" . $rb75TeamCondition . ")";
}

if ($rb3Tab === 'team') {
    $rb75Filter .= " AND " . $rb75TeamCondition;
}

// Pagination: 20 records per page.
$offset = ($page - 1) * 20;

$users = rb3_rows("
    SELECT
        u.id,
        u.username,
        u.email,
        u.phone,
        u.status,
        u.email_verified_at,
        u.created_at,
        u.last_login_at,
        (
            SELECT full_name
            FROM user_profiles
            WHERE user_id = u.id
            LIMIT 1
        ) AS full_name
    FROM users u
    WHERE (
        u.username LIKE ?
        OR u.email LIKE ?
        OR EXISTS (
            SELECT 1
            FROM user_profiles up
            WHERE up.user_id = u.id
            AND up.full_name LIKE ?
        )
    )
    AND $rb75Filter AND NOT EXISTS (SELECT 1 FROM crm_recycle_bin b WHERE b.module_name IN ('users','users_retired') AND b.record_id=u.id)
    ORDER BY u.id DESC
    LIMIT 20 OFFSET $offset
", [
    '%' . $q . '%',
    '%' . $q . '%',
    '%' . $q . '%'
]);

// Total manageable accounts.
$rb75TotalAccounts = (int) one("
    SELECT COUNT(*) AS n
    FROM users u
    WHERE $rb75OwnerCondition AND NOT EXISTS (SELECT 1 FROM crm_recycle_bin b WHERE b.module_name IN ('users','users_retired') AND b.record_id=u.id)
")['n'];

// Total student accounts.
$rb75TotalStudents = (int) one("
    SELECT COUNT(*) AS n
    FROM users u
    WHERE $rb75OwnerCondition AND NOT EXISTS (SELECT 1 FROM crm_recycle_bin b WHERE b.module_name IN ('users','users_retired') AND b.record_id=u.id)
    AND $rb75StudentCondition
    AND NOT ($rb75TeamCondition)
")['n'];

// Total team accounts.
$rb75TotalTeam = (int) one("
    SELECT COUNT(*) AS n
    FROM users u
    WHERE $rb75OwnerCondition AND NOT EXISTS (SELECT 1 FROM crm_recycle_bin b WHERE b.module_name IN ('users','users_retired') AND b.record_id=u.id)
    AND $rb75TeamCondition
")['n'];




$profile = one('SELECT theme FROM user_profiles WHERE user_id=?', [$owner['id']]);
$logs = rb3_rows("SELECT l.*, INET6_NTOA(l.ip) AS ip_text, u.username AS actor_name FROM activity_logs l LEFT JOIN users u ON u.id=l.actor_id WHERE l.event LIKE 'owner_%' ORDER BY l.id DESC LIMIT 50");
function rb3_log_table(array $rows): void
{
    echo '<div class="rb3-table"><table><thead><tr><th>Event</th><th>Actor</th><th>Target</th><th>Severity</th><th>IP address</th><th>Browser / OS (reported)</th><th>Method</th><th>UTC</th><th>IST</th></tr></thead><tbody>';
    foreach ($rows as $l) {
        $d = json_decode($l['details'] ?? '{}', true);
        if (!is_array($d)) $d = [];
        $ist = (new DateTimeImmutable($l['created_at'], new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('Y-m-d H:i:s');
        $cells = [$l['event'], ($l['actor_name'] ?? 'Unknown') . ' (#' . ($l['actor_id'] ?? '—') . ')', ($l['target_type'] ?? '—') . ' #' . ($l['target_id'] ?? '—'), $l['severity'], $l['ip_text'] ?? 'Not recorded', $d['user_agent'] ?? 'Not recorded', $d['method'] ?? 'Not recorded', $l['created_at'], $ist];
        echo '<tr>';
        foreach ($cells as $cell) echo '<td>' . h((string)$cell) . '</td>';
        echo '</tr>';
    }
    echo '</tbody></table></div>';
}
function rb71_date(?string $value): string
{
    return $value ? (new DateTimeImmutable($value, new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y, h:i A') : 'Not recorded';
}
function rb3_roles(array $roles): void
{
    foreach ($roles as $r) if ($r['code'] !== 'owner') echo '<option value="' . (int)$r['id'] . '">' . h($r['name']) . '</option>';
}
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>Rubani Owner Console</title>
    <link rel="stylesheet" href="assets/owner.css?v=76">
    <script src="assets/owner.js?v=76" defer></script>
    <link rel="stylesheet" href="/assets/owner-accounts.css">
    <link rel="stylesheet" href="/assets/owner75b.css">
    <script src="/assets/recycle75.js" defer></script>
    <link rel="stylesheet" href="/assets/owner79.css">
    <script src="/assets/owner79.js" defer></script>
<link rel="stylesheet" href="assets/recycle80.css"></head>

<body class="rb3 <?= ($profile['theme'] ?? 'day') === 'night' ? 'rb3-night' : '' ?>">
    <aside id="rb3-sidebar"><strong>RUBANI / OWNER</strong>
        <nav aria-label="Owner navigation"><?php foreach (['Workspace' => ['overview'], 'User management' => ['students', 'team', 'roles'], 'System management' => ['recycle', 'logs', 'loginlogs']] as $group => $keys): ?><small class="rb76-nav-label"><?= h($group) ?></small><?php foreach ($keys as $key): ?><a href="owner.php?tab=<?= h($key) ?>" <?= $rb3Tab === $key ? 'aria-current="page"' : '' ?>><?= h($rb3Tabs[$key]) ?></a><?php endforeach;
                                                                                                                                                                                                                                                                                                                                                                                                        endforeach; ?><a href="/system-access?account=1">Sign out / account</a></nav>
    </aside><button type="button" class="rb3-overlay" aria-label="Close menu" hidden></button>
    <main>
        <header>
            <div class="rb3-top"><button type="button" id="rb3-menu" aria-expanded="false" aria-controls="rb3-sidebar">☰ Menu</button>
                <form method="post"><?php rb3_hidden('theme'); ?><input type="hidden" name="theme" value="<?= ($profile['theme'] ?? 'day') === 'night' ? 'day' : 'night' ?>"><button>Switch theme</button></form>
            </div>
            <h1><?= h($rb3Tabs[$rb3Tab]) ?></h1>
            <p>Signed in as <?= h($owner['username']) ?> · Protected access</p>
        </header>
        <p role="status"><?= h($msg) ?></p><?php if ($rb3Tab === 'recycle'): require __DIR__.'/includes/recycle80-content.php'; endif; ?><?php if ($rb3Tab === 'overview'): ?>


            <section id="overview">

                <h2>System Overview</h2><p><a href="owner.php?tab=roles">Permissions registered in last 7 days: <?= count($rb79Recent) ?></a></p>

                <?php
                                                $rb75Cards = [
                                                    [
                                                        'title' => 'Recycle Bin',
                                                        'count' => (int)one("SELECT COUNT(*) AS n FROM crm_recycle_bin WHERE module_name NOT IN ('users_retired','videos_retired')")['n'],
                                                        'url'   => 'owner.php?tab=recycle',
                                                        'icon'  => '01'
                                                    ],
                                                    [
                                                        'title' => 'Students',
                                                        'count' => $rb75TotalStudents,
                                                        'url'   => 'owner.php?tab=students',
                                                        'icon'  => '02'
                                                    ],
                                                    [
                                                        'title' => 'Team Members',
                                                        'count' => $rb75TotalTeam,
                                                        'url'   => 'owner.php?tab=team',
                                                        'icon'  => '03'
                                                    ],
                                                    [
                                                        'title' => 'Roles',
                                                        'count' => count($roles),
                                                        'url'   => 'owner.php?tab=roles',
                                                        'icon'  => '04'
                                                    ],
                                                    [
                                                        'title' => 'Permissions',
                                                        'count' => count($permissions),
                                                        'url'   => 'owner.php?tab=roles',
                                                        'icon'  => '05'
                                                    ],
                                                    [
                                                        'title' => 'Courses',
                                                        'count' => (int) one(
                                                            'SELECT COUNT(*) AS n FROM courses'
                                                        )['n'],
                                                        'url'   => '/crm.php?module=courses',
                                                        'icon'  => '06'
                                                    ]
                                                ];
                ?>

                <div class="rb75-owner-grid">

                    <?php foreach ($rb75Cards as $card): ?>

                        <a class="rb75-owner-card"
                            href="<?= h($card['url']) ?>">

                            <div class="rb75-owner-card-top">

                                <span class="rb75-owner-icon">
                                    <?= h($card['icon']) ?>
                                </span>

                                <span class="rb75-owner-arrow">
                                    &#8599;
                                </span>

                            </div>

                            <span class="rb75-owner-label">
                                <?= h($card['title']) ?>
                            </span>

                            <strong>
                                <?= (int) $card['count'] ?>
                            </strong>

                            <small>View details</small>

                        </a>

                    <?php endforeach; ?>

                </div>

            </section>

        <?php endif; ?>
        <?php if (in_array($rb3Tab, ['users', 'students', 'team'], true)): ?><section id="users" class="rb71-accounts">
                <h2><?= h($rb3Tabs[$rb3Tab]) ?></h2><?php if (local_password_only() && $rb3Tab !== 'students'): ?><details class="rb71-create">
                        <summary>+ Create admin / staff</summary>
                        <form method="post"><?php rb3_hidden('create_account'); ?><input name="full_name" placeholder="Full name" required maxlength="191"><input name="username" placeholder="Username" required pattern="[a-zA-Z0-9_]{3,40}"><input type="email" name="email" placeholder="Email" required><input type="password" name="password" placeholder="Password (12–72 bytes)" required minlength="12" maxlength="72" autocomplete="new-password"><select name="role_code">
                                <option value="admin">Administrator</option>
                                <option value="staff">Staff</option>
                            </select><button>Create account</button></form><small>Local only; email is not verified.</small>
                    </details><?php endif; ?><form method="get"><input type="hidden" name="tab" value="<?= h($rb3Tab) ?>"><input name="q" value="<?= h($q) ?>" placeholder="Search username or email"><button>Search</button></form><?php if (!$users): ?><p>No manageable accounts found. Owner accounts are protected.</p><?php endif; ?><div class="rb76-accounts"><?php foreach ($users as $u): $id = (int)$u['id'];
                                                                                                                                                                                                                                                                                                                                                                    $members = rb3_rows('SELECT r.name FROM roles r JOIN user_roles ur ON ur.role_id=r.id WHERE ur.user_id=?', [$id]);
                                                                                                                                                                                                                                                                                                                                                                    $overrides = rb3_rows('SELECT p.code,up.effect FROM user_permissions up JOIN permissions p ON p.id=up.permission_id WHERE up.user_id=?', [$id]); ?><details class="rb76-account">
                            <summary class="rb71-heading">
                                <div><small>ACCOUNT #<?= $id ?></small>
                                    <h3><?= h($u['full_name'] ?: $u['username']) ?></h3><span>@<?= h($u['username']) ?></span>
                                </div><span class="rb71-status" data-status="<?= h($u['status']) ?>"><?= h(ucfirst($u['status'])) ?></span>
                            </summary>
                            <div class="rb71-info"><?php foreach (['Email' => $u['email'], 'Phone' => $u['phone'], 'Roles' => implode(', ', array_column($members, 'name')), 'Email verification' => $u['email_verified_at'] ? 'Verified' : 'Not verified', 'Created (IST)' => rb71_date($u['created_at']), 'Last login (IST)' => rb71_date($u['last_login_at'])] as $label => $value): ?><div><small><?= h($label) ?></small><strong><?= h($value ?: 'Not available') ?></strong></div><?php endforeach; ?></div>
                            <div class="rb71-manage">
                                <h3>Account management</h3>
                                <div class="rb71-actions"><?php if (in_array($u['status'], ['active', 'blocked'], true)): ?><form method="post"><?php rb3_hidden($u['status'] === 'blocked' ? 'unblock' : 'block'); ?><input type="hidden" name="user" value="<?= $id ?>"><button> <?= $u['status'] === 'blocked' ? 'Activate' : 'Deactivate' ?> account</button></form><?php endif; ?><form method="post"><?php rb3_hidden('revoke_sessions'); ?><input type="hidden" name="user" value="<?= $id ?>"><button>Revoke sessions</button></form><?php if ($rb3Tab === 'team'): foreach (['assign_role' => 'Assign role', 'remove_role' => 'Remove role'] as $a => $label): ?><form method="post"><?php rb3_hidden($a); ?><input type="hidden" name="user" value="<?= $id ?>"><select name="role"><?php rb3_roles($roles); ?></select><button><?= h($label) ?></button></form><?php endforeach; ?><form method="post"><?php rb3_hidden('override'); ?><input type="hidden" name="user" value="<?= $id ?>"><select name="permission"><?php foreach ($permissions as $p): ?><option value="<?= (int)$p['id'] ?>"><?= h($p['code']) ?></option><?php endforeach; ?></select><select name="effect">
                                                <option>inherit</option>
                                                <option>allow</option>
                                                <option>deny</option>
                                            </select><button>Save override</button></form><?php endif; ?><form method="post" data-rb3-confirm="Archive this account and revoke sessions?"><?php rb3_hidden('archive'); ?><input type="hidden" name="user" value="<?= $id ?>"><button>Archive account</button></form>
                                    <form method="post" class="rb75-delete"><?php rb3_hidden('recycle_account'); ?><input type="hidden" name="user" value="<?= $id ?>"><input type="hidden" name="confirmation" value=""><button class="rb76-danger">Delete account</button></form><?php if ($u['status'] === 'archived'): ?><form method="post"><?php rb3_hidden('restore_archive'); ?><input type="hidden" name="user" value="<?= $id ?>"><button>Restore archive (inactive)</button></form><?php endif; ?>
                                </div><?php if ($rb3Tab === 'team'): ?><p>Overrides: <?php if (!$overrides) echo "None";
                                                                                                                                                                                                                                                                                                                                                                        foreach ($overrides as $o): ?><?= h($o['code'] . '=' . $o['effect']) ?>; <?php endforeach; ?></p><?php else: ?><h3>Enrolled courses</h3><?php foreach (rb3_rows("SELECT c.title,e.ends_at,e.revoked_at FROM enrollments e JOIN courses c ON c.id=e.course_id WHERE e.user_id=? ORDER BY e.id DESC", [$id]) as $en): ?><p><?= h($en['title']) ?> · <?= h($en['revoked_at'] ? 'Revoked' : ($en['ends_at'] ? rb71_date($en['ends_at']) : 'Lifetime')) ?></p><?php endforeach; ?><a href="/crm.php?module=enrollments">Manage enrollments</a><?php endif; ?>
                            </div>
                        </details><?php endforeach; ?></div>
                <nav><?php if ($page > 1): ?><a href="?tab=<?= h($rb3Tab) ?>&amp;q=<?= h(rawurlencode($q)) ?>&amp;page=<?= $page - 1 ?>#users">Previous</a><?php endif; ?> <?php if (count($users) === 20): ?><a href="?tab=<?= h($rb3Tab) ?>&amp;q=<?= h(rawurlencode($q)) ?>&amp;page=<?= $page + 1 ?>#users">Next</a><?php endif; ?></nav>
            </section><?php endif; ?>
        <?php if ($rb3Tab === 'roles'): ?><section id="roles" class="rb79-roles">
            <h2>Roles and permissions</h2>
            <p><?= count($permissions) ?> available permissions · <?= count($rb79Recent) ?> registered in the last 7 days. New permissions are not automatically granted.</p>
            <form method="post"><?php rb3_hidden('create_role'); ?><input name="code" placeholder="role_code" required><input name="name" placeholder="Display name" required><button>Create role</button></form>
            <?php foreach ($roles as $r): ?>
            <details class="rb79-role"><summary><?= h($r['name']) ?><?= $r['is_protected'] ? ' · Protected' : '' ?></summary>
            <?php if (!$r['is_protected'] && !in_array($r['code'], ['owner','student'],true)):
                $grants = array_map('intval',array_column(rb3_rows('SELECT permission_id FROM role_permissions WHERE role_id=?',[$r['id']]),'permission_id')); ?>
                <form method="post" class="rb79-form"><?php rb3_hidden('role_grants'); ?>
                <input type="hidden" name="role" value="<?= (int)$r['id'] ?>">
                <div class="rb79-tools"><input type="search" class="rb79-search" placeholder="Search permissions" aria-label="Search permissions"><select class="rb79-filter" aria-label="Filter permissions"><option value="all">All</option><option value="assigned">Assigned</option><option value="unassigned">Unassigned</option><option value="recent">Recently registered</option></select><button type="button" data-rb79="all">Select visible</button><button type="button" data-rb79="none">Clear visible</button></div>
                <p class="rb79-count" aria-live="polite"></p>
                <?php foreach ($rb79Groups as $group=>$entries): ?>
                <div class="rb79-group"><div class="rb79-heading"><strong><?= h(ucwords(str_replace('_',' ',$group))) ?></strong><button type="button" data-rb79="group">Toggle visible group</button></div>
                <div class="rb79-grid"><?php foreach ($entries as $p): $recent=isset($rb79Recent[array_search($p,$permissions,true)]); ?>
                <label class="rb79-item" data-code="<?= h($p['code']) ?>" data-recent="<?= $recent?'1':'0' ?>"><input type="checkbox" name="permissions[]" value="<?= (int)$p['id'] ?>" <?= in_array((int)$p['id'],$grants,true)?'checked':'' ?>> <span><?= h($p['code']) ?><?php if($recent): ?> <small>Recent</small><?php endif; ?></span></label>
                <?php endforeach; ?></div></div><?php endforeach; ?>
                <input type="hidden" name="rb79_complete" value="1"><button>Save grants</button></form>
            <?php else: ?><p>Protected role cannot be edited here.</p><?php endif; ?></details><?php endforeach; ?>
        </section><?php endif; ?>
        <?php if ($rb3Tab === 'logs'): ?><section id="logs">
                <h2>Recent owner activity (50)</h2><?php rb3_log_table($logs); ?>
            </section><?php endif; ?><?php if ($rb3Tab === 'loginlogs'): ?><section id="loginlogs">
                <h2>Recent login history (50)</h2><?php rb3_log_table(rb3_rows('SELECT l.*, INET6_NTOA(l.ip) AS ip_text,u.username AS actor_name FROM login_logs l LEFT JOIN users u ON u.id=l.actor_id ORDER BY l.id DESC LIMIT 50')); ?>
            </section><?php endif; ?>
    </main>
</body>

</html>