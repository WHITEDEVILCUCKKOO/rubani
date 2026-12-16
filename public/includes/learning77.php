<?php
if (!isset($uid) || !isset($u)) return;
$cid = filter_input(INPUT_GET, 'course', FILTER_VALIDATE_INT) ?: 0;
$c = one("SELECT c.id,c.title FROM courses c WHERE c.id=? AND c.status='published' AND EXISTS (SELECT 1 FROM enrollments e WHERE e.course_id=c.id AND e.user_id=? AND e.revoked_at IS NULL AND NOT (e.source='purchase' AND EXISTS (SELECT 1 FROM order_items ri JOIN payments rp ON rp.order_id=ri.order_id WHERE ri.id=e.order_item_id AND rp.status='completed' AND rp.verified_at IS NOT NULL AND rp.provider='phonepe' AND EXISTS (SELECT 1 FROM refunds rr WHERE rr.payment_id=rp.id AND rr.status IN ('approved','processing','pending')) AND (SELECT COALESCE(SUM(rr2.amount_minor),0) FROM refunds rr2 WHERE rr2.payment_id=rp.id AND rr2.status IN ('approved','processing','pending','completed'))>=rp.amount_minor)) AND e.starts_at<=UTC_TIMESTAMP() AND (e.ends_at IS NULL OR e.ends_at>UTC_TIMESTAMP()))", [$cid, $uid]);
if (!$c) {
    echo '<p>Course access unavailable. <a href="/student.php#courses">My Courses</a></p>';
    return;
}
// Only currently published video parts belonging to this course are selectable.

$parts = rb77b_parts($uid, $cid);
$requested = filter_input(INPUT_GET, 'part', FILTER_VALIDATE_INT) ?: 0;
$index = 0;
if (!$requested) {
    $latest = '';
    foreach ($parts as $i => $x) if ($x['updated_at'] && $x['updated_at'] > $latest) {
        $latest = $x['updated_at'];
        $index = $i;
    }
}
if ($requested) {
    $index = array_search($requested, array_map(fn($p) => (int)$p['id'], $parts), true);
    if ($index === false) {
        echo '<p>Lesson unavailable.</p>';
        return;
    }
}
$p = $parts[$index] ?? null;
// Bind stream URLs to the authenticated PHP session, not just a video ID.
require_once dirname(__DIR__, 2) . '/functions/stream77c.php';
function rb77url($cid, $p)
{
    return '/student.php?course=' . (int)$cid . '&part=' . (int)$p['id'] . '#learning';
}
?>
<div class="rb77-crumb"><a class="rb77-backlink" href="/student.php#courses">← My Courses</a> / <?= h($c['title']) ?></div>
<h1><?= h($c['title']) ?></h1>
<div class="rb77-summary"><progress id="rb77-bar" max="100" value="<?= rb77b_percent($parts) ?>"></progress><strong id="rb77-percent"><?= rb77b_percent($parts) ?>%</strong> completed</div>
<div class="rb77-grid">
    <section class="rb77-panel"><?php if ($p): ?><div class="rb77-stage" id="rb77-stage"><video id="rb77-video" disablepictureinpicture disableremoteplayback controlslist="nodownload noremoteplayback nofullscreen" playsinline preload="metadata" data-autoplay="<?= isset($_GET['autoplay']) ? 1 : 0 ?>" data-source="<?= h(rb77c_url((int)$p['video_id'])) ?>" data-course="<?= $cid ?>" data-part="<?= (int)$p['id'] ?>" data-position="<?= (int)$p['position_ms'] ?>" data-csrf="<?= h(csrf()) ?>"></video><span class="rb77-watermark" aria-hidden="true">My Rubani · <?= h($u['username'] ?? ('Student ' . $uid)) ?></span><button type="button" class="rb77-big" id="rb77-big" aria-label="Play video">▶</button>
                <div class="rb77-controls"><input id="rb77-seek" type="range" min="0" max="1000" value="0" aria-label="Seek video">
                    <div class="rb77-tools"><button type="button" id="rb77-play" aria-label="Play or pause">▶</button><button type="button" id="rb77-back" aria-label="Back 10 seconds">↶10</button><button type="button" id="rb77-forward" aria-label="Forward 10 seconds">10↷</button><button type="button" id="rb77-mute" aria-label="Mute or unmute">🔊</button><input id="rb77-volume" type="range" min="0" max="1" step="0.05" value="1" aria-label="Volume"><span id="rb77-time">0:00 / 0:00</span><span class="rb77-spacer"></span><select id="rb77-speed" aria-label="Playback speed">
                            <option>0.5</option>
                            <option>0.75</option>
                            <option selected>1</option>
                            <option>1.25</option>
                            <option>1.5</option>
                            <option>1.75</option>
                            <option>2</option>
                        </select><select id="rb77-quality" aria-label="Video quality">
                            <option>Auto (source)</option>
                        </select><button type="button" id="rb77-theatre" aria-label="Theatre mode">▣</button><button type="button" id="rb77-full" aria-label="Fullscreen">⛶</button></div>
                </div>
                <div id="rb77-buffer" hidden>Loading…</div>
            </div>
            <h2><?= h($p['lecture']) ?></h2>
            <p><?= h($p['module']) ?> · Part <?= (int)$p['part_no'] ?></p>
            <p id="rb77-message" role="status"></p>
            <nav><?php if ($index > 0): ?><a href="<?= h(rb77url($cid, $parts[$index - 1])) ?>">← Previous</a><?php endif; ?><?php if (isset($parts[$index + 1])): ?><a id="rb77-next" href="<?= h(rb77url($cid, $parts[$index + 1])) ?>">Next →</a><?php endif; ?><button type="button" id="rb77-replay" hidden>Replay Video</button></nav><?php else: ?><p>No published videos are available yet.</p><?php endif; ?><?php require __DIR__ . '/notes-d3.php'; ?>
    </section>
    <aside class="rb77-panel rb77-content">
        <h2>Course content</h2>
        <p><?= count(array_filter($parts, fn($x) => $x['completed_at'])) ?> of <?= count($parts) ?> videos completed</p><?php $last = '';
                                                                                                                    foreach ($parts as $i => $item): $group = $item['module'] . ' / ' . $item['lecture'];
                                                                                                                        if ($group !== $last): ?><h3><?= h($group) ?></h3><?php $last = $group;
                                                                                                                                                                                                                                                    endif; ?><a class="rb77-part <?= $i === $index ? 'rb77-current' : ($item['completed_at'] ? 'rb77-done' : 'rb77-pending') ?>" href="<?= h(rb77url($cid, $item)) ?>"><svg class="rb77-status-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">
                    <circle cx="12" cy="12" r="9" /><?php if ($item['completed_at']): ?>
                        <path d="m8 12 3 3 5-6" /><?php else: ?>
                        <path d="m10 8 6 4-6 4z" /><?php endif; ?>
                </svg> <?= h($item['lecture']) ?> · Part <?= (int)$item['part_no'] ?> <small><?= gmdate('i:s', (int)($item['duration_ms'] / 1000)) ?></small></a><?php endforeach; ?>
    </aside>
</div>

<?php require __DIR__.'/quiz-student09d.php'; ?>

<?php require __DIR__.'/assignment-student09d.php'; ?>
