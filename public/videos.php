<?php
require dirname(__DIR__) . '/bootstrap/app.php';
$u = require_permission('videos.view');
$uid = (int)$u['id'];
if (!privileged($uid)) {
    http_response_code(403);
    exit('Access denied');
}
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    post_guard();
    if (field('action') === 'retry') {
        require_permission('videos.update');
        $id = (int)field('video');
        db()->begin_transaction();
        try {
            $job = one("SELECT id,status FROM video_processing_jobs WHERE video_id=? AND job_type='hls' ORDER BY id DESC LIMIT 1 FOR UPDATE", [$id]);
            $v = one('SELECT status FROM video_files WHERE id=? FOR UPDATE', [$id]);
            if (!$job || $job['status'] !== 'failed' || !$v || $v['status'] !== 'failed') throw new DomainException('Not retryable');
            run("UPDATE video_processing_jobs SET status='queued',available_at=UTC_TIMESTAMP(),last_error=NULL WHERE id=?", [$job['id']]);
            run("UPDATE video_files SET status='uploaded' WHERE id=?", [$id]);
            db()->commit();
        } catch (Throwable $e) {
            db()->rollback();
            $_SESSION['rb5flash'] = ['error' => true, 'message' => 'Retry unavailable'];
        }
        header('Location: videos.php');
        exit;
    }
    if (in_array(field('action'), ['delete', 'archive', 'restore_archive', 'activate', 'deactivate'], true)) {
        require dirname(__DIR__) . '/functions/video-lifecycle.php';
        try {
            rb76_video_action($uid, (int)field('video'), field('action'));
            $_SESSION['rb5flash'] = ['error' => false, 'message' => 'Video updated.'];
        } catch (DomainException $e) {
            $_SESSION['rb5flash'] = ['error' => true, 'message' => $e->getMessage()];
        } catch (Throwable $e) {
            error_log($e->getMessage());
            $_SESSION['rb5flash'] = ['error' => true, 'message' => 'Video update failed.'];
        }
        header('Location: videos.php?lifecycle=' . (field('action') === 'archive' ? 'archived' : (in_array(field('action'), ['restore_archive', 'deactivate'], true) ? 'inactive' : 'all')));
        exit;
    }
    if (field('action') === 'metadata') {
        require_permission('videos.update');
        $id = (int)field('video');
        $part = (int)field('part');
        $title = trim(field('title'));
        if ($part < 1 || $part > 9999 || strlen($title) > 191) {
            http_response_code(400);
            exit('Invalid part or title');
        }
        db()->begin_transaction();
        try {
            $v = one('SELECT id,part_no FROM video_files WHERE id=? FOR UPDATE', [$id]);
            if (!$v || ($part !== (int)$v['part_no'] && one('SELECT id FROM lecture_videos WHERE video_id=?', [$id]))) throw new DomainException('Published versions cannot change part');
            run('UPDATE video_files SET part_no=?,part_title=? WHERE id=?', [$part, $title, $id]);
            run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)', [$uid, 'video_metadata', 'video', $id, ip(), rb_log_details()]);
            db()->commit();
        } catch (Throwable $e) {
            db()->rollback();
            $_SESSION['rb5flash'] = ['error' => true, 'message' => 'Cannot edit a published version or invalid video.'];
        }
        header('Location: videos.php');
        exit;
    }
    require_permission('videos.publish');
    $id = (int)field('video');
    db()->begin_transaction();
    try {
        $s = one("SELECT s.lecture_id FROM upload_sessions s JOIN video_files v ON v.id=s.video_id WHERE v.id=? AND v.status='ready' AND v.lifecycle_active=1", [$id]);
        if (!$s) throw new DomainException('Video not ready');
        $l = $s['lecture_id'];
        $part = (int)one('SELECT part_no FROM video_files WHERE id=?', [$id])['part_no'];
        one('SELECT id FROM course_lectures WHERE id=? FOR UPDATE', [$l]);
        $v = one('SELECT COALESCE(MAX(version_no),0) AS n FROM lecture_videos WHERE lecture_id=?', [$l]);
        run('UPDATE lecture_videos SET retired_at=UTC_TIMESTAMP() WHERE lecture_id=? AND part_no=? AND retired_at IS NULL', [$l, $part]);
        run('INSERT INTO lecture_videos(lecture_id,video_id,version_no,part_no,published_at) VALUES(?,?,?,?,UTC_TIMESTAMP())', [$l, $id, (int)$v['n'] + 1, $part]);
        run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)', [$uid, 'video_publish', 'video', $id, ip(), rb_log_details()]);
        db()->commit();
    } catch (Throwable $e) {
        db()->rollback();
        error_log('Video publish: ' . $e->getMessage());
        $_SESSION['rb5flash'] = ['error' => true, 'message' => 'Publish failed. Check the PHP log.'];
        header('Location: videos.php');
        exit;
    }
    $_SESSION['rb5flash'] = ['error' => false, 'message' => 'Video published successfully.'];
    header('Location: videos.php');
    exit;
}

$flash = $_SESSION['rb5flash'] ?? null;
unset($_SESSION['rb5flash']);
$rb5page = true;
$dashboard = false;
$t = '';
require dirname(__DIR__) . '/functions/crm.php';
$modules = array_filter(crm_modules(), fn($m) => allowed($uid, $m[0] . '.view'));
$siteName = json_decode((string)(one("SELECT setting_value FROM website_settings WHERE setting_key=?", ['site_name'])['setting_value'] ?? 'null'), true);
if (!is_string($siteName) || trim($siteName) === '') $siteName = 'My Rubani Project';
$q = is_string($_GET['q'] ?? null) ? substr(trim($_GET['q']), 0, 150) : '';
$status = is_string($_GET['status'] ?? null) ? $_GET['status'] : '';
$states = ['uploaded', 'processing', 'ready', 'failed'];
$lifecycle = is_string($_GET['lifecycle'] ?? null) ? $_GET['lifecycle'] : 'all';
if ($status === 'archived') {
    $lifecycle = 'archived';
    $status = '';
}
if (!in_array($lifecycle, ['all', 'active', 'inactive', 'archived'], true)) $lifecycle = 'all';
$where = ["NOT EXISTS(SELECT 1 FROM crm_recycle_bin rb WHERE rb.record_id=v.id AND rb.module_name IN ('video_files','videos_retired'))"];
$args = [];
if ($lifecycle === 'archived') $where[] = "(v.status='archived' OR v.lifecycle_archived=1)";
else {
    $where[] = "v.status<>'archived' AND v.lifecycle_archived=0";
    if ($lifecycle === 'active') $where[] = 'v.lifecycle_active=1';
    if ($lifecycle === 'inactive') $where[] = 'v.lifecycle_active=0';
}
if ($q !== '') {
    $where[] = '(v.original_name LIKE ? OR l.title LIKE ?)';
    $args[] = '%' . $q . '%';
    $args[] = '%' . $q . '%';
}
if (in_array($status, $states, true)) {
    if ($status === 'archived') $where[] = "(v.status='archived' OR v.lifecycle_archived=1)";
    else {
        $where[] = 'v.status=?';
        $args[] = $status;
    }
}
foreach (['course' => 'm.course_id', 'module' => 'l.module_id', 'lecture' => 'l.id', 'part' => 'v.part_no'] as $key => $column) {
    $val = max(0, (int)($_GET[$key] ?? 0));
    if ($val) {
        $where[] = $column . '=?';
        $args[] = $val;
    }
}
$join = ' FROM video_files v JOIN upload_sessions s ON s.video_id=v.id JOIN course_lectures l ON l.id=s.lecture_id JOIN course_modules m ON m.id=l.module_id JOIN courses c ON c.id=m.course_id';
$filter = $where ? ' WHERE ' . implode(' AND ', $where) : '';
$total = (int)one('SELECT COUNT(*) AS n' . $join . $filter, $args)['n'];
$pages = max(1, (int)ceil($total / 20));
$page = max(1, min($pages, (int)($_GET['page'] ?? 1)));
$offset = ($page - 1) * 20;
$rows = run('SELECT v.*,l.title AS lecture_title,m.title AS module_title,c.title AS course_title, EXISTS(SELECT 1 FROM lecture_videos lv WHERE lv.video_id=v.id AND lv.lecture_id=l.id AND lv.retired_at IS NULL AND lv.published_at<=UTC_TIMESTAMP()) AS is_active, EXISTS(SELECT 1 FROM lecture_videos hist WHERE hist.video_id=v.id) AS has_history' . $join . $filter . ' ORDER BY v.id DESC LIMIT 20 OFFSET ?', [...$args, $offset])->get_result();
$lectures = allowed($uid, 'videos.create') ? run('SELECT l.id,l.title,m.id AS module_id,c.id AS course_id,m.title AS module_title,c.title AS course_title FROM course_lectures l JOIN course_modules m ON m.id=l.module_id JOIN courses c ON c.id=m.course_id ORDER BY c.title,m.sort_order,m.id,l.sort_order,l.id')->get_result() : [];
function rb5pageurl(int $n): string
{
    return 'videos.php?' . http_build_query(array_merge(array_intersect_key($_GET, array_flip(['course', 'module', 'lecture', 'part'])), ['lifecycle' => $GLOBALS['lifecycle'], 'q' => $GLOBALS['q'], 'status' => $GLOBALS['status'], 'page' => $n]));
}
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title><?= h($siteName) ?> – Video Manager</title>
    <link rel="stylesheet" href="assets/crm.css">
    <link rel="stylesheet" href="assets/quality-e2.css">
    <script src="assets/crm.js" defer></script>
    <link rel="stylesheet" href="assets/video.css">
    <script src="assets/video.js" defer></script>
    <link rel="stylesheet" href="assets/video-57.css">
    <script src="assets/video-57.js" defer></script>
    <script src="assets/recycle75.js" defer></script>
    <script src="assets/quality-e2.js" defer></script>
</head>

<body class="rb04">
    <header><button class="rb04-menu" id="rb04-menu" type="button" aria-controls="rb04-nav" aria-expanded="false" aria-label="Toggle navigation"><svg viewBox="0 0 24 24">
                <path d="M4 6h16M4 12h16M4 18h16" />
            </svg></button><strong class="rb04-brand"><?= h($siteName) ?></strong>
        <div class="rb04-head-actions"><button id="rb04-theme" type="button" aria-label="Switch to dark mode" aria-pressed="false"><svg class="rb04-sun" viewBox="0 0 24 24">
                    <circle cx="12" cy="12" r="4" />
                    <path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l2 2m10 10 2 2M5 19l2-2M17 7l2-2" />
                </svg><svg class="rb04-moon" viewBox="0 0 24 24">
                    <path d="M20 15A9 9 0 0 1 9 4a9 9 0 1 0 11 11Z" />
                </svg><span>Day / Night</span></button>
            <details class="rb04-profile">
                <summary aria-label="Account menu"><svg viewBox="0 0 24 24">
                        <circle cx="12" cy="8" r="4" />
                        <path d="M4 21v-2a8 8 0 0 1 16 0v2" />
                    </svg><span><?= h((string)($u['username'] ?? 'Account')) ?></span><svg viewBox="0 0 24 24">
                        <path d="m6 9 6 6 6-6" />
                    </svg></summary>
                <div class="rb04-profile-menu"><a href="/auth.php">My account / sign out</a></div>
            </details>
        </div>
    </header>
    <div class="rb04-layout"><button class="rb04-overlay" type="button" aria-label="Close navigation" hidden></button>
        <nav id="rb04-nav" aria-label="CRM modules">
            <div class="rb04-nav-title">WORKSPACE</div><a href="crm.php?module=dashboard" class="<?= $dashboard ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24">
                    <path d="M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z" />
                </svg><span>Dashboard</span></a><?php if (allowed((int)$u['id'], 'videos.view')): ?><a href="videos.php" class="<?= !empty($rb5page) ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24">
                        <rect x="3" y="5" width="18" height="14" rx="3" />
                        <path d="m10 9 5 3-5 3z" />
                    </svg><span>Video Manager</span></a><?php endif; ?><?php $lastGroup = '';
                                                                        foreach ($modules as $key => $mod): $group = in_array($key, ['categories', 'subcategories', 'courses', 'course_modules', 'course_lectures'], true) ? 'Learning' : (in_array($key, ['event_categories', 'events', 'offers'], true) ? 'Marketing' : 'Website & settings');
                                                                            if ($group !== $lastGroup): if ($lastGroup !== '') echo '</details>';
                                                                                $lastGroup = $group; ?><details class="rb04-nav-group" open>
                    <summary class="rb04-group"><?= h($group) ?></summary><?php endif; ?><a class="<?= $key === $t ? 'rb04-active' : '' ?>" <?= $key === $t ? 'aria-current="page"' : '' ?> href="crm.php?module=<?= h($key) ?>"><svg viewBox="0 0 24 24" aria-hidden="true"><?php if ($group === 'Learning'): ?>
                            <path d="M4 5h16v14H4zM8 9h8M8 13h5" /><?php elseif ($group === 'Marketing'): ?>
                            <path d="M4 10v4h4l10 5V5L8 10zM8 14l2 6" /><?php else: ?>
                            <rect x="4" y="4" width="16" height="16" rx="3" />
                            <path d="M4 9h16M9 9v11" /><?php endif ?>
                    </svg><span><?= h(ucwords(str_replace('_', ' ', $key))) ?></span></a><?php endforeach;
                                                                                        if ($lastGroup !== '') echo '</details>'; ?>
        </nav>
        <main>
            <div class="rb04-kicker">LEARNING / MEDIA</div>
            <h1>Video Manager</h1>
            <p id="rb57-worker" role="status">Checking worker…</p><?php if ($flash): ?><p class="rb5-flash" role="status" data-error="<?= $flash['error'] ? 1 : 0 ?>"><?= h($flash['message']) ?></p><?php endif; ?>
            <?php if (allowed($uid, 'videos.create')): ?><form id="rb5form" class="rb04-form">
                    <h2>Upload videos</h2><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><label>Course<select id="rb5course" required>
                            <option value="">Select course</option>
                        </select></label><label>Module<select id="rb5module" required>
                            <option value="">Select module</option>
                        </select></label><label>Lecture<select name="lecture" required>
                            <option value="">Select lecture</option><?php foreach ($lectures as $l): ?><option value="<?= $l['id'] ?>" data-course="<?= $l['course_id'] ?>" data-module="<?= $l['module_id'] ?>" data-course-title="<?= h($l['course_title']) ?>" data-module-title="<?= h($l['module_title']) ?>"><?= h($l['title']) ?></option><?php endforeach; ?>
                        </select></label><label>Videos<input type="file" multiple accept=".mp4,.mov,.webm,.mkv" required></label>
                    <p>Maximum 5 GB per file. Select the same file again to resume an interrupted upload.</p><button>Upload / resume</button><progress max="100" value="0"></progress>
                    <p role="status" id="rb5status"></p>
                </form><?php endif; ?>
            <h2 class="rb04-record-title">Videos (<?= $total ?>)</h2>
            <div class="rb5-actions" aria-label="Video lifecycle filters">
                <?php foreach (['all' => 'All Videos', 'active' => 'Active', 'inactive' => 'Inactive', 'archived' => 'Archived'] as $key => $label): ?>
                    <a class="rb5-action" href="videos.php?lifecycle=<?= h($key) ?>" <?= $lifecycle === $key ? 'aria-current="page"' : '' ?>><?= h($label) ?><?= $lifecycle === $key ? ' ✓' : '' ?></a>
                <?php endforeach; ?>
                <?php if (allowed($uid, 'recycle_bin.view')): ?><a class="rb5-action" href="recycle-bin.php">Recycle Bin</a><?php endif; ?>
            </div>
            <form method="get" class="rb04-form"><input type="hidden" name="lifecycle" value="<?= h($lifecycle) ?>"><label>Search<input name="q" value="<?= h($q) ?>" placeholder="Video or lecture"></label><?php foreach (['course' => ['courses', 'title'], 'module' => ['course_modules', 'title'], 'lecture' => ['course_lectures', 'title']] as $key => $spec): ?><label><?= h(ucfirst($key)) ?><select name="<?= $key ?>">
                            <option value="">All</option><?php foreach (run('SELECT id,title FROM ' . $spec[0] . ' ORDER BY title')->get_result() as $opt): ?><option value="<?= $opt['id'] ?>" <?= (int)($_GET[$key] ?? 0) == (int)$opt['id'] ? 'selected' : '' ?>><?= h($opt['title']) ?></option><?php endforeach; ?>
                        </select></label><?php endforeach; ?><label>Video part<input type="number" min="1" name="part" value="<?= h((string)($_GET['part'] ?? '')) ?>"></label><label>Status<select name="status">
                        <option value="">All statuses</option><?php foreach ($states as $state): ?><option value="<?= h($state) ?>" <?= $status === $state ? 'selected' : '' ?>><?= h(ucfirst($state)) ?></option><?php endforeach; ?>
                    </select></label><button>Filter</button><a class="rb5-action" href="videos.php?lifecycle=<?= h($lifecycle) ?>">↻ Reset filters</a></form>
            <div class="rb04-table">
                <table>
                    <thead>
                        <tr>
                            <th>Video</th>
                            <th>Lecture</th>
                            <th>Status</th>
                            <th>Size</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody><?php foreach ($rows as $r): ?><tr>
                                <td><strong><?= h($r['part_title'] ?: $r['original_name']) ?></strong><br>Part <?= (int)$r['part_no'] ?><?php if (allowed($uid, 'videos.update') && $r['status'] !== 'archived'): ?><details>
                                        <summary>Edit part</summary>
                                        <form method="post" class="rb5-meta"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="metadata"><input type="hidden" name="video" value="<?= $r['id'] ?>"><label>Title<input name="title" maxlength="191" value="<?= h($r['part_title'] ?? '') ?>"></label><label>Part / order<input type="number" name="part" min="1" max="9999" value="<?= $r['part_no'] ?>" required <?= $r['has_history'] ? 'readonly' : '' ?>></label><?php if ($r['has_history']): ?><small>Published version: part number locked; title editable.</small><?php endif; ?><button>Save part</button></form>
                                    </details><?php endif; ?></td>
                                <td><?= h($r['course_title']) ?> / <?= h($r['module_title']) ?> / <?= h($r['lecture_title']) ?></td>
                                <td><span><?= h(ucfirst($r['status'])) ?></span>
                                    <div class="rb57-track" data-video="<?= (int)$r['id'] ?>" data-state="<?= h($r['status']) ?>"></div><?php if ($r['status'] === 'failed' && allowed($uid, 'videos.update')): ?><form method="post"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="retry"><input type="hidden" name="video" value="<?= (int)$r['id'] ?>"><button>Retry processing</button></form><?php endif; ?>
                                </td>
                                <td><?= number_format($r['size_bytes'] / 1048576, 1) ?> MB</td>
                                <td>
                                    <div class="rb5-actions"><small><?= ($r['lifecycle_archived'] || $r['status'] === 'archived') ? 'Archived' : ($r['lifecycle_active'] ? 'Active' : 'Inactive') ?></small><?php foreach (['activate' => 'Activate', 'deactivate' => 'Deactivate', 'archive' => 'Archive', 'restore_archive' => 'Restore archive', 'delete' => 'Delete'] as $act => $label): if (!allowed($uid, $act === 'delete' ? 'videos.delete' : 'videos.update') || in_array($r['status'], ['uploaded', 'processing'], true)) continue;
                                                                                                                                                                                                                if ($act === 'restore_archive' && !$r['lifecycle_archived']) continue;
                                                                                                                                                                                                                if (in_array($act, ['archive', 'activate', 'deactivate'], true) && ($r['status'] === 'archived' || $r['lifecycle_archived'])) continue;
                                                                                                                                                                                                                if ($act === 'activate' && ($r['status'] !== 'ready' || $r['lifecycle_active'])) continue;
                                                                                                                                                                                                                if ($act === 'deactivate' && !$r['lifecycle_active']) continue; ?><form method="post" class="<?= $act === 'delete' ? 'rb75-delete' : '' ?>"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="<?= h($act) ?>"><input type="hidden" name="video" value="<?= (int)$r['id'] ?>"><input type="hidden" name="confirmation" value=""><button class="rb5-action"><?= h($label) ?></button></form><?php endforeach; ?><?php if (allowed($uid, 'videos.download') && in_array($r['status'], ['uploaded', 'processing', 'ready', 'failed'], true)): ?><a class="rb5-action" href="video-download.php?video=<?= (int)$r['id'] ?>">Download original</a><?php endif; ?><?php if ($r['status'] === 'ready'): ?><a class="rb5-action" href="video-preview.php?video=<?= (int)$r['id'] ?>" target="_blank" rel="noopener"><svg viewBox="0 0 24 24" aria-hidden="true">
                                                    <path d="m8 5 12 7-12 7z" />
                                                </svg>Preview video</a>
                                                <?php require __DIR__.'/includes/quality-e2.php'; ?>
                                            <details class="rb57-advanced">
                                                <summary>Advanced options</summary><a class="rb5-action" href="video-stream.php?video=<?= (int)$r['id'] ?>&amp;download=1">HLS playlist</a><button type="button" class="rb5-copy" data-url="video-stream.php?video=<?= (int)$r['id'] ?>">Copy URL</button>
                                            </details><?php if ($r['is_active']): ?><strong class="rb5-active"><?= $r['lifecycle_active'] && !$r['lifecycle_archived'] ? 'Published / Active' : 'Published / Hidden' ?></strong><?php elseif ($r['lifecycle_active'] && !$r['lifecycle_archived'] && allowed($uid, 'videos.publish')): ?><form method="post" class="rb5-publish"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="video" value="<?= $r['id'] ?>"><button>Publish as active version</button></form><?php endif; ?><?php else: ?><?php foreach (['Preview video', 'HLS playlist', 'Copy URL', 'Publish'] as $disabledAction): ?><button type="button" class="rb5-action" disabled title="Available after processing" style="opacity:.5;cursor:not-allowed"><?= h($disabledAction) ?></button><?php endforeach; ?><?php endif; ?>
                                    </div>
                                </td>
                            </tr><?php endforeach; ?><?php if (!$total): ?><tr>
                                <td colspan="5">No videos found.</td>
                            </tr><?php endif; ?></tbody>
                </table>
            </div>
            <div class="rb04-pagination"><span>Showing <?= $total ? $offset + 1 : 0 ?>–<?= min($offset + 20, $total) ?> of <?= $total ?> records</span>
                <div class="rb04-pages"><?php if ($page > 1): ?><a href="<?= h(rb5pageurl($page - 1)) ?>">Previous</a><?php endif; ?><span>Page <?= $page ?> / <?= $pages ?></span><?php if ($page < $pages): ?><a href="<?= h(rb5pageurl($page + 1)) ?>">Next</a><?php endif; ?></div>
            </div>
        </main>
    </div>
</body>

</html>