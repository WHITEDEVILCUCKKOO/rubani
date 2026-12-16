<?php
require dirname(__DIR__) . '/bootstrap/app.php';
require dirname(__DIR__) . '/functions/video.php';
$u = current_user();
if (!$u) {
    http_response_code(403);
    exit;
}
$id = (int)($_GET['video'] ?? 0);
$admin = privileged((int)$u['id']) && allowed((int)$u['id'], 'videos.view') && allowed((int)$u['id'], 'videos.preview');
$token = $_GET['token'] ?? '';
if (!$admin && (!allowed((int)$u['id'], 'student.learn') || ($_SESSION['portal'] ?? '') !== 'student' || !is_string($token) || empty($_SESSION['rb77c_secret']) || !hash_equals(hash_hmac('sha256', (string)$id, $_SESSION['rb77c_secret']), $token))) { http_response_code(403); exit; }
header('Cache-Control: private, no-store');
header('Cross-Origin-Resource-Policy: same-origin');
$file = $_GET['file'] ?? 'index.m3u8';
if (!is_string($file) || !preg_match('/^(index\.m3u8|seg[0-9]{6}\.ts)$/D', $file)) {
    http_response_code(404);
    exit;
}
$v = one("SELECT object_key FROM video_files WHERE id=? AND status='ready' AND lifecycle_active=1 AND lifecycle_archived=0 AND NOT EXISTS(SELECT 1 FROM crm_recycle_bin b WHERE b.record_id=video_files.id AND b.module_name IN ('video_files','videos_retired'))", [$id]);
$access = $admin || one("SELECT lv.id FROM lecture_videos lv JOIN course_lectures l ON l.id=lv.lecture_id JOIN course_modules m ON m.id=l.module_id JOIN courses c ON c.id=m.course_id JOIN enrollments e ON e.course_id=m.course_id WHERE lv.video_id=? AND lv.published_at<=UTC_TIMESTAMP() AND lv.retired_at IS NULL AND l.status='published' AND m.status='published' AND c.status='published' AND e.user_id=? AND e.starts_at<=UTC_TIMESTAMP() AND (e.ends_at IS NULL OR e.ends_at>UTC_TIMESTAMP()) AND e.revoked_at IS NULL AND NOT (e.source='purchase' AND EXISTS (SELECT 1 FROM order_items ri JOIN payments rp ON rp.order_id=ri.order_id WHERE ri.id=e.order_item_id AND rp.status='completed' AND rp.verified_at IS NOT NULL AND rp.provider='phonepe' AND EXISTS (SELECT 1 FROM refunds rr WHERE rr.payment_id=rp.id AND rr.status IN ('approved','processing','pending')) AND (SELECT COALESCE(SUM(rr2.amount_minor),0) FROM refunds rr2 WHERE rr2.payment_id=rp.id AND rr2.status IN ('approved','processing','pending','completed'))>=rp.amount_minor))", [$id, $u['id']]);
if (!$v || !$access || !preg_match('~^([a-f0-9]{32})/original$~D', $v['object_key'], $m)) {
    http_response_code(403);
    exit;
}
// Resolve only registered renditions, never arbitrary client-supplied paths.
$quality = $_GET['quality'] ?? '';
if (!is_string($quality) || ($quality !== '' && !preg_match('/^[0-9]{1,5}p$/D', $quality))) { http_response_code(404); exit; }
$player = $_GET['player'] ?? '';
if (!$admin && (!is_string($player) || !preg_match('/^[a-f0-9]{64}$/D', $player))) { http_response_code(403); exit; }
$base = '/video-stream.php?video='.$id.($admin ? '' : '&token='.rawurlencode($token).'&player='.rawurlencode($player));
$root = rb5root().'/'.$m[1];
$levels = [];
foreach (run("SELECT quality,playlist_key,width,height,bitrate FROM video_qualities WHERE video_id=? ORDER BY height", [$id])->get_result()->fetch_all(MYSQLI_ASSOC) as $r) {
    $q = $r['quality'];
    if (!preg_match('/^[0-9]{1,5}p$/D', $q)) continue;
    $pattern = '~^'.preg_quote($m[1], '~').'/q-[a-f0-9]{16}/'.preg_quote($q,'~').'/index\.m3u8$~D';
    if (!preg_match($pattern, $r['playlist_key'])) continue;
    $dir = dirname(rb5root().'/'.$r['playlist_key']);
    if (!is_file($dir.'/index.m3u8') || (int)$r['width']<1 || (int)$r['height']<1 || (int)$r['bitrate']<1) continue;
    $levels[$q] = ['dir'=>$dir,'width'=>(int)$r['width'],'height'=>(int)$r['height'],'bitrate'=>(int)$r['bitrate']];
}
if ($quality !== '' && !isset($levels[$quality])) { http_response_code(404); exit; }
$download = ($_GET['download'] ?? '') === '1';
if ($download && (!$admin || !allowed((int)$u['id'], 'videos.download'))) { http_response_code(403); exit; }
// Student lease is checked for every media request, including direct segment URLs.
if (!$admin) {
    require_once dirname(__DIR__).'/functions/playback78c.php';
    $action = $_POST['playback_action'] ?? '';
    if ($_SERVER['REQUEST_METHOD']==='POST') {
        post_guard();
        if (!in_array($action,['heartbeat','release'],true)) { http_response_code(400); exit; }
    }
    session_write_close();
    try { $ok=rb78c_lease($u,$player,$action==='release'); }
    catch (Throwable $e) { error_log('Playback lease: '.get_class($e)); http_response_code(503); exit; }
    if (!$ok) { http_response_code(409); exit('Another player is active.'); }
    if ($_SERVER['REQUEST_METHOD']==='POST') { http_response_code(204); exit; }
} else { session_write_close(); }
if ($file === 'index.m3u8' && $quality === '' && !$download && $levels) {
    header('Content-Type: application/vnd.apple.mpegurl');
    echo "#EXTM3U\n#EXT-X-VERSION:3\n";
    foreach ($levels as $q=>$r) {
        echo '#EXT-X-STREAM-INF:BANDWIDTH='.$r['bitrate'].',RESOLUTION='.$r['width'].'x'.$r['height']."\n";
        echo $base.'&quality='.rawurlencode($q).'&file=index.m3u8'."\n";
    }
    exit;
}
$path = ($quality === '' ? $root : $levels[$quality]['dir']).'/'.$file;
if (!is_file($path)) { http_response_code(404); exit; }
if ($file === 'index.m3u8') {
    if ($download) header('Content-Disposition: attachment; filename=video-'.$id.'.m3u8');
    header('Content-Type: application/vnd.apple.mpegurl');
    $prefix = $base.($quality === '' ? '' : '&quality='.rawurlencode($quality));
    echo preg_replace_callback('/^seg[0-9]{6}\.ts(?=\r?$)/m', fn($x)=>$prefix.'&file='.$x[0], file_get_contents($path));
} else {
    header('Content-Type: video/mp2t');
    header('Content-Length: '.filesize($path));
    readfile($path);
}
