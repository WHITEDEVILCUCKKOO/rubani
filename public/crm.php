<?php
require dirname(__DIR__) . '/bootstrap/app.php';
require dirname(__DIR__) . '/functions/crm.php';
$u = current_user();
if (!$u || !privileged((int)$u['id'])) {
    http_response_code(403);
    exit('Access denied');
}
$modules = array_filter(crm_modules(), fn($m) => allowed((int)$u['id'], $m[0] . '.view'));
if (allowed((int)$u['id'], 'enrollments.view')) $modules['enrollments'] = ['enrollments', []];
$t = is_string($_GET['module'] ?? null) ? $_GET['module'] : 'dashboard';
unset($modules['orders'], $modules['payments'], $modules['refunds']);
$rb89Routes = ['payment_dashboard'=>'payment.dashboard','orders'=>'payment.view','payments'=>'payment.view','refund_requests'=>'refund.view','refunds'=>'refund.view','financial_reports'=>'payment.revenue','payment_settings'=>'payment.settings'];
$rb89Finance = isset($rb89Routes[$t]);
if ($rb89Finance) {
    if (!allowed((int)$u['id'], $rb89Routes[$t])) { http_response_code(403); exit('Access denied'); }
    header('Cache-Control: no-store');
    require __DIR__.'/includes/payment89-controller.php';
}
$rb80Recycle = $t === 'recycle_bin';
if ($rb80Recycle) {
    $rb80Actor = (int)$u['id'];
    $rb80Owner = false;
    require __DIR__ . '/includes/recycle80-controller.php';
}
$dashboard = $t === 'dashboard';
$learningD2 = in_array($t, ['learning_resources', 'instructor_notes', 'course_reviews', 'learning_settings'], true);
$device78 = $t === 'device_settings';
// Central route guard before any special controller reads or writes data.
$rb79Routes = ['learning_resources' => 'learning_resources.view', 'instructor_notes' => 'instructor_notes.view', 'course_reviews' => 'learning_reviews.view', 'learning_settings' => 'learning_settings.view', 'device_settings' => 'devices.view', 'students' => 'students.view'];
$rb79Students = $t === 'students';
$rb792b = in_array($t, ['students','learning_progress','student_sessions','student_activity'], true);
$rb79Routes += ['learning_progress'=>'learning_progress.view','student_sessions'=>'student_sessions.view','student_activity'=>'student_activity.view'];
if (isset($rb79Routes[$t]) && !allowed((int)$u['id'], $rb79Routes[$t])) {
    http_response_code(403);
    exit('Access denied');
}
if ($rb792b) require __DIR__.'/includes/student-management-controller.php';

if ($device78) require __DIR__ . '/includes/device78-controller.php';
$reviewD5 = in_array($t, ['course_reviews', 'learning_settings'], true);
if ($reviewD5) {
    require __DIR__ . '/includes/reviews-d5-controller.php';
} elseif ($learningD2) {
    require __DIR__ . '/includes/learning-d2-controller.php';
}

if (!$rb89Finance && !$dashboard && !$learningD2 && !$device78 && !$rb792b && !$rb80Recycle && !isset($modules[$t])) {
    http_response_code(403);
    exit('No module access');
}
if ($dashboard && $_SERVER['REQUEST_METHOD'] === 'POST') {
    http_response_code(405);
    exit;
}
$enrollment = $t === 'enrollments';
if ($enrollment) {
    require dirname(__DIR__) . '/functions/enrollments.php';
    rb73_handle((int)$u['id']);
}
$inbox = $t === 'contact_messages';
$unread = isset($modules['contact_messages']) ? (int)one("SELECT COUNT(*) AS n FROM contact_messages WHERE status='new'")['n'] : 0;
if ($inbox && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $rb615Form = field('inbox_form') === '1';
    if (!$rb615Form) header('Content-Type: application/json');
    post_guard();
    if (!isset($modules['contact_messages']) || !allowed((int)$u['id'], 'contacts.update') || !in_array(field('action'), ['mark_read','mark_unread','mark_replied','mark_closed'], true)) {
        http_response_code(403);
        echo json_encode(['ok' => false]);
        exit;
    }
    try {
        $mid = filter_var(field('message_id'), FILTER_VALIDATE_INT, ['options'=>['min_range'=>1]]);
        if (!$mid) throw new DomainException('Invalid message');
        $action = field('action');
        $next = ['mark_read'=>'read','mark_unread'=>'new','mark_replied'=>'replied','mark_closed'=>'closed'][$action];
        db()->begin_transaction();
        try {
            $old = one('SELECT status FROM contact_messages WHERE id=? FOR UPDATE', [$mid]);
            if (!$old) throw new DomainException('Message not found');
            if ($action !== 'mark_read' || $old['status'] === 'new') {
                run('UPDATE contact_messages SET status=? WHERE id=?', [$next,$mid]);
                rb75_log((int)$u['id'], 'contact_'.$action, 'contact_messages', $mid);
            }
            db()->commit();
        } catch (Throwable $e) { db()->rollback(); throw $e; }
        if ($rb615Form) { $_SESSION['rb615_notice'] = 'Message status updated.'; header('Location: crm.php?'.http_build_query(['module'=>'contact_messages','page'=>max(1,(int)($_GET['page'] ?? 1)),'q'=>is_string($_GET['q'] ?? null)?$_GET['q']:'','status'=>is_string($_GET['status'] ?? null)?$_GET['status']:'']),true,303); exit; }
        echo json_encode(['ok' => true, 'unread' => (int)one("SELECT COUNT(*) AS n FROM contact_messages WHERE status='new'")['n']]);
    } catch (Throwable $e) {
        error_log('Contact status update failed: '.get_class($e).' code '.(int)$e->getCode());
        if ($rb615Form) { $_SESSION['rb615_notice'] = 'Message status could not be updated. Check the PHP error log.'; header('Location: crm.php?module=contact_messages',true,303); exit; }
        http_response_code(500);
        echo json_encode(['ok' => false]);
    }
    exit;
}
if (!$rb89Finance && !$dashboard && !$enrollment && !$learningD2 && !$device78 && !$rb792b && !$rb80Recycle) {
    if (!isset($modules[$t])) {
        http_response_code(403);
        exit('No module access');
    }
    $m = $modules[$t];
    $id = max(0, (int)($_GET['id'] ?? 0));
    $error = '';
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        try {
            crm_save($u, $t, $m, $id);
            $_SESSION['rb04_saved'] = true;
            header('Location: crm.php?module=' . rawurlencode($t));
            exit;
        } catch (DomainException $e) {
            $error = $e->getMessage();
        } catch (Throwable $e) {
            error_log($e->getMessage());
            $error = 'Save failed. Check duplicate values or linked records.';
        }
    }
    $record = $id ? one("SELECT * FROM `$t` WHERE id=?", [$id]) : [];
    if ($id && !$record) {
        http_response_code(404);
        exit('Record not found');
    }
    // Count and paginate every allowlisted CRM module on the server.
    $q = is_string($_GET['q'] ?? null) ? substr(trim($_GET['q']), 0, 150) : '';
    $status = is_string($_GET['status'] ?? null) ? $_GET['status'] : '';
    $clauses = [];
    $args = [];
    if ($q !== '') {
        $searchCols = array_intersect(array_keys($m[1]), ['name', 'title', 'slug', 'label', 'value', 'platform', 'slot', 'description', 'address', 'code', 'subject', 'email', 'phone', 'message']);
        $parts = ['CAST(id AS CHAR) LIKE ?'];
        $args[] = '%' . $q . '%';
        foreach ($searchCols as $col) {
            $parts[] = "`$col` LIKE ?";
            $args[] = '%' . $q . '%';
        }
        $clauses[] = '(' . implode(' OR ', $parts) . ')';
    }
    $filterKey = isset($m[1]['status']) ? 'status' : (isset($m[1]['active']) ? 'active' : null);
    if ($filterKey && in_array($status, $m[1][$filterKey], true)) {
        $clauses[] = "`$filterKey`=?";
        $args[] = $status;
    }
    $where = $clauses ? ' WHERE ' . implode(' AND ', $clauses) : '';
    $total = (int)one("SELECT COUNT(*) AS n FROM `$t`$where", $args)['n'];
    $pages = max(1, (int)ceil($total / 20));
    $page = max(1, min($pages, (int)($_GET['page'] ?? 1)));
    $offset = ($page - 1) * 20;
    $hasSort = isset($m[1]['sort_order']);
    // Discover image references from the trusted CRM module definition.
    $imageFields = array_keys(array_filter($m[1], static fn($type) => is_string($type) && ltrim($type, '?') === 'ref:media_library'));
    $hasImage = $t !== 'faqs' && (!empty($imageFields) || $t === 'events');
    $eventCoverId = $t === 'events' && $id ? rb6111_event_cover($id) : 0;
    $order = $hasSort ? 'sort_order ASC, id ASC' : 'id DESC';
    $rows = run("SELECT * FROM `$t`$where ORDER BY $order LIMIT 20 OFFSET ?", [...$args, $offset])->get_result();
}
$siteName = json_decode((string)(one("SELECT setting_value FROM website_settings WHERE setting_key=?", ['site_name'])['setting_value'] ?? 'null'), true);
if (!is_string($siteName) || trim($siteName) === '') $siteName = 'My Rubani Project';
function rb04_page_link(string $module, int $page): string
{
    return '?' . http_build_query(['module' => $module, 'page' => $page, 'q' => $GLOBALS['q'] ?? '', 'status' => $GLOBALS['status'] ?? '']);
}
$edit = !$rb89Finance && !$dashboard && !$enrollment && !$learningD2 && !$device78 && !$rb792b && !$rb80Recycle && allowed((int)$u['id'], $m[0] . ($id ? '.update' : '.create'));
?>
<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title><?= h($siteName) ?> – Management</title>
    <link rel="stylesheet" href="assets/crm.css">
    <script src="assets/crm.js" defer></script>
    <link rel="stylesheet" href="assets/crm-banner.css">
    <script src="assets/crm-banner.js" defer></script>
    <link rel="stylesheet" href="/assets/crm-image.css?v=667">
    <script src="/assets/crm-image.js?v=667" defer></script>
    <link rel="stylesheet" href="/assets/crm-inbox.css">
    <link rel="stylesheet" href="/assets/crm-office.css">
    <script src="/assets/crm-inbox.js" defer></script>
    <link rel="stylesheet" href="/assets/crm74.css">
    <script src="/assets/crm74.js" defer></script>
    <script src="assets/recycle75.js" defer></script>
    <link rel="stylesheet" href="/assets/learning-d2.css?v=2">
    <link rel="stylesheet" href="assets/recycle80.css">
<link rel="stylesheet" href="/assets/payment-finance-ui.css">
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
                <div class="rb04-profile-menu"><a href="auth.php">My account / sign out</a></div>
            </details>
        </div>
    </header>
    <div class="rb04-layout"><button class="rb04-overlay" type="button" aria-label="Close navigation" hidden></button>
        <?php require __DIR__ . '/includes/crm-shared-nav.php'; ?>
        <main><?php if (!empty($_SESSION['rb04_saved'])): unset($_SESSION['rb04_saved']); ?><div class="rb04-toast" role="status">Saved successfully.</div><?php endif ?>
            <div class="rb04-kicker">MANAGEMENT / WORKSPACE</div>
            <?php if ($rb80Recycle): require __DIR__ . '/includes/recycle80-content.php';
            elseif ($rb89Finance): require __DIR__.'/includes/payment89-content.php';
            elseif ($rb792b): require __DIR__ . '/includes/student-management-content.php';
            elseif ($device78): require __DIR__ . '/includes/device78-content.php';
            elseif ($reviewD5): require __DIR__ . '/includes/reviews-d5-content.php';
            elseif ($learningD2): require __DIR__ . '/includes/learning-d2-content.php';
            elseif ($dashboard): ?><h1>Dashboard</h1>
                <div class="rb04-stats"><?php foreach (['Courses' => ['courses.view', 'SELECT COUNT(*) AS n FROM courses'], 'Published courses' => ['courses.view', "SELECT COUNT(*) AS n FROM courses WHERE status='published'"], 'Categories' => ['categories.view', 'SELECT COUNT(*) AS n FROM categories'], 'Orders' => ['payment.view', 'SELECT COUNT(*) AS n FROM orders'], 'Enrollments' => ['enrollments.view', 'SELECT COUNT(*) AS n FROM enrollments']] as $label => $stat): if (!allowed((int)$u['id'], $stat[0])) continue; ?><article><span><?= h($label) ?></span><strong><?= (int)one($stat[1])['n'] ?></strong></article><?php endforeach ?></div>
                <p>Choose a module from the sidebar to manage records.</p><?php elseif ($enrollment): require __DIR__ . '/includes/crm-enrollments.php';
                                                                        elseif ($inbox): require __DIR__ . "/includes/crm-inbox.php";
                                                                        else: ?>
                <h1><?= h(($t === 'coupons' ? 'Promo Codes' : ucwords(str_replace('_', ' ', $t)))) ?></h1><?php if ($error): ?><p role="alert"><?= h($error) ?></p><?php endif ?><?php if ($edit): ?><form method="post" enctype="multipart/form-data" class="rb04-form" id="rb04-editor" data-error-field="<?= h($GLOBALS['rb74_field'] ?? '') ?>" data-error-message="<?= h($error) ?>">
                        <h2><?= $id ? 'Edit' : 'Add' ?> record</h2><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="action" value="save"><?php foreach ($m[1] as $k => $type): $v = (string)($record[$k] ?? ($k === 'sort_order' ? '0' : ''));
                                                                                                                                                                                            if ($t === 'coupons' && !$id && str_starts_with($k, 'display_')) $v = in_array($k, ['display_title', 'display_discount', 'display_code', 'display_copy'], true) ? '1' : '0';
                                                                                                                                                                                            if ($t === 'office_locations' && !$id && in_array($k, ['show_contact', 'show_address', 'show_directions'], true)) $v = '1';
                                                                                                                                                                                            $base = is_string($type) ? ltrim($type, '?') : '';
                                                                                                                                                                                            if ($base === 'date' && $v !== '') $v = (new DateTimeImmutable($v, new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('Y-m-d\TH:i');
                                                                                                                                                                                            if (($k === 'discount_value' || str_ends_with($k, '_minor')) && $v !== '') $v = number_format((int)$v / 100, 2, '.', '');
                                                                                                                                                                                            if ($error && ($_POST['action'] ?? '') === 'save' && is_string($_POST[$k] ?? null)) $v = $_POST[$k]; ?><?php if (($t === 'faqs' && in_array($k, ['slug','media_id'], true)) || (in_array($t, ['testimonials','homepage_sections','announcements','popups'], true) && $k === 'slug')): ?><input type="hidden" name="<?= h($k) ?>" value="<?= h($v) ?>"><?php continue; endif ?><label><?= h(in_array($t, ['homepage_sections','announcements'], true) && $k === 'title' ? ($t === 'homepage_sections' ? 'Section heading' : 'Announcement title') : ($t === 'faqs' && $k === 'title' ? 'Question' : ($t === 'faqs' && $k === 'body' ? 'Answer' : (str_ends_with($k, '_minor') ? str_replace('_', ' ', substr($k, 0, -6)) . ' (₹)' : str_replace('_', ' ', preg_replace('/_id$/', '', $k)))))) ?><?php if ($t === 'about_sections' && $k === 'section_key'): ?><select name="section_key">
                                    <option value="banner" <?= $v === 'banner' ? 'selected' : '' ?>>Banner</option>
                                    <option value="mission" <?= $v === 'mission' ? 'selected' : '' ?>>Mission</option>
                                    <option value="vision" <?= $v === 'vision' ? 'selected' : '' ?>>Vision</option><?php if ($v !== '' && !in_array($v, ['banner', 'mission', 'vision'], true)): ?><option selected value="<?= h($v) ?>"><?= h($v) ?></option><?php endif ?><option value="__custom__">+ Add Custom Section</option>
                                </select><small>For a new custom section, select Add Custom Section and enter its key below.</small></label><label>Custom Section Key<input name="custom_section_key" placeholder="our-history" maxlength="100" pattern="[a-z0-9]+(-[a-z0-9]+)*"><small>Unique lowercase key; also used as frontend HTML ID.</small><?php elseif (is_array($type)): ?><select name="<?= h($k) ?>"><?php foreach (array_unique([...$type, ...($v !== '' ? [$v] : [])]) as $opt): ?><option value="<?= h($opt) ?>" <?= $v === $opt ? 'selected' : '' ?>><?= h(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            ($t === 'website_contacts' && $k === 'slot')
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                ? 'Slot ' . $opt
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                : ($opt === '0'
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    ? 'Inactive / No'
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    : ($opt === '1' ? 'Active / Yes' : ($opt === 'published' ? 'Active (Published)' : ucfirst($opt))))
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        ) ?></option><?php endforeach ?></select><?php elseif (str_starts_with($base, 'ref:')): $ref = substr($base, 4);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        $labels = ['categories' => 'name', 'subcategories' => 'name', 'courses' => 'title', 'course_modules' => 'title', 'event_categories' => 'name', 'navigation_menus' => 'name', 'navigation_items' => 'label', 'media_library' => 'object_key'];
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        $col = $labels[$ref];
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        $refPerm = crm_modules()[$ref][0] ?? 'media';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        $options = allowed((int)$u['id'], $refPerm . '.view') ? run("SELECT id, `$col` AS label" . ($ref === 'subcategories' ? ', category_id' : '') . " FROM `$ref` ORDER BY `$col`,id", [])->get_result() : null; ?><select name="<?= h($k) ?>" <?= str_starts_with($type, '?') || ($t === 'website_branding' && $k === 'media_id') ? '' : 'required' ?>>
                                    <option value="">Select <?= h(str_replace('_id', '', $k)) ?></option><?php $found = false;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        if ($options) while ($o = $options->fetch_assoc()): $found = $found || $v === (string)$o['id']; ?><option value="<?= (int)$o['id'] ?>" data-category="<?= (int)($o['category_id'] ?? 0) ?>" <?= $v === (string)$o['id'] ? 'selected' : '' ?>><?= h($o['label']) ?></option><?php endwhile;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        if (!$found && $v !== ''): ?><option selected value="<?= h($v) ?>">Current reference #<?= h($v) ?></option><?php endif ?>
                                </select><?php elseif ($base === 'body'): ?><textarea name="<?= h($k) ?>"><?= h($v) ?></textarea><?php else: ?> <input name="<?= h($k) ?>" type="<?= $base === 'date' ? 'datetime-local' : 'text' ?>" value="<?= h($base === 'date' ? str_replace(' ', 'T', substr($v, 0, 16)) : $v) ?>" <?= str_starts_with($type, '?') ? '' : 'required' ?>><?php endif ?></label><?php endforeach ?><?php if (in_array($t, ['courses', 'website_branding', 'website_banners', 'events', 'about_sections', 'about_team', 'testimonials', 'homepage_sections', 'announcements', 'popups'], true) && allowed((int)$u['id'], 'media.create')): ?>
                            <label><?= $t === 'courses' ? 'Upload course thumbnail' : ($t === 'website_banners' ? 'Upload banner image' : ($t === 'events' ? 'Upload event cover image' : ($t === 'website_branding' ? 'Upload logo image' : 'Upload image'))) ?><input type="file" name="rb06_image" accept="image/jpeg,image/png,image/webp"><small>JPG, PNG, WebP • max 5 MB. New upload replaces selected image.</small></label>
                            <?php if ($hasImage): ?>
                                <div class="rb065-preview" data-rb065-preview><?php if ($id): ?><div><strong>Current image</strong><?php $currentImage = $t === 'events' ? $eventCoverId : (int)($record[$imageFields[0]] ?? 0);
                                                                                                                                                                                                                                                                                                                                                                                                                                    if ($currentImage): ?><img src="/public-image.php?id=<?= $currentImage ?>" alt="Current image"><?php else: ?><p>No current image</p><?php endif ?></div><?php endif ?><div><strong>New image preview</strong><canvas width="480" height="270" hidden></canvas>
                                        <p data-rb065-note>Select a new image</p>
                                    </div>
                                </div>
                            <?php endif ?>
                            <?php if ($t === 'about_sections'): ?><label>Banner video (MP4, max 100 MB)<input type="file" name="about_video" accept="video/mp4"></label><?php if (!empty($record['video_id'])): ?><label>Current video <video controls preload="metadata" width="240" src="/about-video.php?id=<?= (int)$record['video_id'] ?>"></video></label><label>Remove current video<select name="remove_video">
                                            <option value="0">Keep</option>
                                            <option value="1">Remove</option>
                                        </select></label><?php endif ?><p>Video is only for the banner. Mission and vision use the existing website logo.</p><?php endif ?><?php if ($t === 'website_branding'): ?><p>Use slot <strong>logo</strong> for the shared header and footer logo. Edit the existing logo record to replace it.</p><?php endif; ?>
                            <?php endif; ?><?php if ($t === 'popups') require __DIR__ . '/includes/popups09b-form.php'; ?><?php if ($t === 'testimonials') require __DIR__ . '/includes/testimonials09b-form.php'; ?><?php if ($t === 'website_banners'): $bc = json_decode((string)($record['config'] ?? '{}'), true) ?: []; ?><label>Button text<input name="banner_button_text" maxlength="100" value="<?= h($bc['button_text'] ?? 'Explore Courses') ?>"></label><label>Button URL<input name="banner_button_url" maxlength="500" value="<?= h($bc['button_url'] ?? '/courses.php') ?>"></label><?php endif ?><?php if ($t === 'coupons'): ?><label>Applicable course<select name="coupon_course">
                                    <option value="">All courses</option><?php if (allowed((int)$u['id'], 'courses.view')): $cr = run('SELECT id,title FROM courses ORDER BY title', [])->get_result();
                                                                                                                                                                                                                                                                                                                                                                                                                                                while ($c = $cr->fetch_assoc()): ?><option value="<?= (int)$c['id'] ?>"><?= h($c['title']) ?></option><?php endwhile;
                                                                                                                                                                                                                                                                                                                                                                                                                                            endif ?>
                                </select></label><label>Replace existing course restrictions?<select name="coupon_change_target">
                                    <option value="<?= $id ? '0' : '1' ?>"><?= $id ? 'Keep existing restrictions' : 'Apply selection' ?></option><?php if ($id): ?><option value="1">Apply new selection</option><?php endif ?>
                                </select></label><?php endif ?><?php if (in_array($t, ['offers','coupons'], true)): ?><p>Dates: IST. Enter discount as percentage (e.g. 50) or rupees (e.g. 200). Blank usage limit means unlimited.</p><?php elseif (isset($m[1]['starts_at']) || isset($m[1]['ends_at'])): ?><p>Dates: IST. Leave optional dates blank if no schedule is needed.</p><?php endif ?><button><?= $id ? 'Update' : 'Save' ?></button>
                    </form><?php endif ?><div class="rb04-record-bar">
                    <h2>Records <small>(<?= $total ?>)</small></h2><?php if (allowed((int)$u['id'], $m[0] . '.create')): ?><a class="rb04-primary" href="?module=<?= h($t) ?>#rb04-editor"><svg viewBox="0 0 24 24">
                                <path d="M12 5v14M5 12h14" />
                            </svg>New record</a><?php endif ?>
                </div>
                <form method="get" class="rb04-filter"><input type="hidden" name="module" value="<?= h($t) ?>"><input name="q" placeholder="Search records" value="<?= h($q) ?>"><?php if ($filterKey): ?><select name="status">
                            <option value="">All statuses</option><?php foreach ($m[1][$filterKey] as $opt): ?><option value="<?= h($opt) ?>" <?= $status === $opt ? 'selected' : '' ?>><?= h($opt === '1' ? 'Active' : ($opt === '0' ? 'Inactive' : $opt)) ?></option><?php endforeach ?>
                        </select><?php endif ?><button>Filter</button><a href="?module=<?= h($t) ?>">Reset</a></form>
                <?php if ($t === 'office_locations'): require __DIR__ . '/includes/crm-offices.php';
                                                                            else: ?>
                    <div class="rb04-table">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Record</th><?php if ($t === 'coupons'): ?><th>Discount / Stock</th><?php endif ?>
                                    <?php if ($hasImage): ?><th>Image</th><?php endif ?>
                                    <?php if ($hasSort): ?><th>Sort Order</th><?php endif ?>
                                    <?php if ($filterKey): ?><th>Status</th><?php endif ?>
                                    <?php if ($t === 'website_banners'): ?><th>Schedule (IST)</th><?php endif ?>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody><?php if (!$total): ?><tr>
                                        <td colspan="<?= 3 + (int)($t === 'coupons') + (int)$hasSort + (int)(bool)$filterKey + (int)$hasImage + ($t === 'website_banners' ? 1 : 0) ?>" class="rb04-empty">No records found.</td>
                                    </tr><?php endif;
                                                                                while ($r = $rows->fetch_assoc()): ?><tr>
                                        <td><?= h((string)$r['id']) ?></td>
                                        <td><?= h((string)($r['code'] ?? $r['title'] ?? $r['name'] ?? $r['label'] ?? $r['value'] ?? $r['slot'] ?? $r['platform'] ?? '')) ?></td>
                                        <?php if ($t === 'coupons'): $used = (int)one("SELECT COUNT(*) AS n FROM coupon_usage WHERE promotion_id=? AND status IN ('reserved','redeemed','used','applied','completed')", [$r['id']])['n']; ?><td><?= h(($r['discount_type'] === 'fixed' ? '₹' : '') . number_format($r['discount_value'] / 100, 2) . ($r['discount_type'] === 'percent' ? '%' : '')) ?><br>Total: <?= $r['usage_limit'] === null ? 'Unlimited' : (int)$r['usage_limit'] ?> · Used/reserved: <?= $used ?><br>Remaining: <?= $r['usage_limit'] === null ? 'Unlimited' : max(0, (int)$r['usage_limit'] - $used) ?></td><?php endif ?><?php if ($hasImage): ?><td class="rb667-images"><?php $shown = false;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            if ($t === 'events') {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                $r['rb6111_cover'] = rb6111_event_cover((int)$r['id']);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            foreach ($t === 'events' ? ['rb6111_cover'] : $imageFields as $imageField): $mediaId = (int)($r[$imageField] ?? 0);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                if ($mediaId <= 0) continue;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                $shown = true; ?><img class="rb065-thumb" data-rb-image src="/public-image.php?id=<?= $mediaId ?>" alt="<?= h((string)($r['title'] ?? $r['name'] ?? $r['slot'] ?? 'Record image')) ?>" loading="lazy"><?php endforeach;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    if (!$shown): ?><span class="rb667-empty">No Image</span><?php endif ?></td><?php endif ?>
                                        <?php if ($hasSort): ?><td><?= (int)$r['sort_order'] ?></td><?php endif ?>
                                        <?php if ($filterKey): $sv = (string)$r[$filterKey];
                                                                                        $sl = $filterKey === 'active' ? ($sv === '1' ? 'Active' : 'Inactive') : ucfirst($sv);
                                                                                        if ($t === 'website_banners' && $sv === 'published') {
                                                                                            $now = gmdate('Y-m-d H:i:s');
                                                                                            $sl = (!empty($r['ends_at']) && $r['ends_at'] <= $now) ? 'Expired' : ((!empty($r['starts_at']) && $r['starts_at'] > $now) ? 'Scheduled' : 'Active');
                                                                                        } ?><td><span class="rb065-status <?= in_array($sl, ['Active', 'Published'], true) ? 'rb065-on' : '' ?>"><?= h($sl) ?></span><?php if ($t === 'website_banners' && $sv === 'published'): ?><small>Published</small><?php endif ?></td><?php endif ?>
                                        <?php if ($t === 'website_banners'): ?><td><?php foreach (['starts_at', 'ends_at'] as $dk): ?><div><?= empty($r[$dk]) ? '—' : h((new DateTimeImmutable($r[$dk], new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y H:i')) ?></div><?php endforeach ?></td><?php endif ?>
                                        <td><a class="rb04-action" href="?module=<?= h($t) ?>&amp;id=<?= (int)$r['id'] ?>#rb04-editor"><svg viewBox="0 0 24 24">
                                                    <path d="m4 16 12-12 4 4L8 20H4z" />
                                                </svg>Open</a><?php if (allowed((int)$u['id'], $m[0] . '.update') && in_array('archived', $m[1]['status'] ?? [], true) && ($r['status'] ?? '') !== 'archived'): ?><form method="post" action="?module=<?= h($t) ?>&amp;id=<?= (int)$r['id'] ?>" class="rb04-delete"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><button name="action" value="archive">Archive</button></form><?php endif; ?><?php if (allowed((int)$u['id'], $m[0] . '.delete') && isset(rb75_modules()[$t])): ?><form method="post" action="?module=<?= h($t) ?>&amp;id=<?= (int)$r['id'] ?>" class="rb75-delete"><input type="hidden" name="confirmation" value=""><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><button name="action" value="delete">Delete</button></form><?php endif; ?></td>
                                    </tr><?php endwhile ?></tbody>
                        </table>
                    </div>
                <?php endif ?>
                <div class="rb04-pagination"><span>Showing <?= $total ? $offset + 1 : 0 ?>–<?= min($offset + 20, $total) ?> of <?= $total ?> records</span><?php if ($pages > 1): ?><div class="rb04-pages" role="navigation" aria-label="Record pages"><?php if ($page > 1): ?><a href="<?= h(rb04_page_link($t, $page - 1)) ?>" aria-label="Previous page">‹</a><?php endif;
                                                                                                                                                                                                                                                                                                                                                                $nums = array_unique([1, ...range(max(1, $page - 2), min($pages, $page + 2)), $pages]);
                                                                                                                                                                                                                                                                                                                                                                $prev = 0;
                                                                                                                                                                                                                                                                                                                                                                foreach ($nums as $n): if ($prev && $n > $prev + 1): ?><span>…</span><?php endif; ?><a href="<?= h(rb04_page_link($t, $n)) ?>" <?= $n === $page ? 'aria-current="page"' : '' ?>><?= $n ?></a><?php $prev = $n;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            endforeach;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            if ($page < $pages): ?><a href="<?= h(rb04_page_link($t, $page + 1)) ?>" aria-label="Next page">›</a><?php endif ?></div><?php endif ?></div>
            <?php endif ?>
        </main>
    </div>
</body>

</html>