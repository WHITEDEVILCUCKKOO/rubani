<?php
require dirname(__DIR__) . '/bootstrap/app.php';
require dirname(__DIR__) . '/functions/video.php';
$u = current_user();
if (!$u) {
    http_response_code(403);
    exit;
}
$id = (int)($_GET['video'] ?? 0);
$file = $_GET['file'] ?? 'index.m3u8';
if (!is_string($file) || !preg_match('/^(index\.m3u8|seg[0-9]{6}\.ts)$/D', $file)) {
    http_response_code(404);
    exit;
}
$v = one("SELECT object_key FROM video_files WHERE id=? AND status='ready'", [$id]);
$access = allowed((int)$u['id'], 'videos.view') || one("SELECT lv.id FROM lecture_videos lv JOIN course_lectures l ON l.id=lv.lecture_id JOIN course_modules m ON m.id=l.module_id JOIN enrollments e ON e.course_id=m.course_id WHERE lv.video_id=? AND lv.published_at<=UTC_TIMESTAMP() AND lv.retired_at IS NULL AND l.status='published' AND e.user_id=? AND e.starts_at<=UTC_TIMESTAMP() AND (e.ends_at IS NULL OR e.ends_at>UTC_TIMESTAMP()) AND e.revoked_at IS NULL", [$id, $u['id']]);
if (!$v || !$access || !preg_match('~^([a-f0-9]{32})/original$~D', $v['object_key'], $m)) {
    http_response_code(403);
    exit;
}
session_write_close();
$path = rb5root() . '/' . $m[1] . '/' . $file;
if (!is_file($path)) {
    http_response_code(404);
    exit;
}
if ($file === 'index.m3u8') {
    if (($_GET['download'] ?? '') === '1') {
        if (!privileged((int)$u['id']) || !allowed((int)$u['id'], 'videos.download')) {
            http_response_code(403);
            exit;
        }
        header('Content-Disposition: attachment; filename=video-' . $id . '.m3u8');
    }
    header('Cache-Control: private, no-store');
    header('Content-Type: application/vnd.apple.mpegurl');
    echo preg_replace_callback('/^seg[0-9]{6}\.ts(?=\r?$)/m', fn($x) => rtrim(env('APP_URL', 'http://rubani.local'), '/') . '/video-stream.php?video=' . $id . '&file=' . $x[0], file_get_contents($path));
} else {
    header('Content-Type: video/mp2t');
    header('Content-Length: ' . filesize($path));
    readfile($path);
}
