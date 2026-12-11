<?php
// CLI only. Progress is written by FFmpeg to private storage, never simulated.
if (PHP_SAPI !== 'cli') exit;
require dirname(__DIR__) . '/bootstrap/app.php';
require dirname(__DIR__) . '/functions/video.php';
if (!is_dir(rb5root()) && !mkdir(rb5root(), 0700, true) && !is_dir(rb5root())) exit(1);
$lock = fopen(rb5root() . '/worker-global.lock', 'c');
if (!$lock || !flock($lock, LOCK_EX | LOCK_NB)) {
    echo "Worker busy or lock unavailable.\n";
    exit;
}
file_put_contents(rb5root() . '/worker-heartbeat', (string)time(), LOCK_EX);
$j = one("SELECT j.id,j.video_id,v.object_key,v.provider_id FROM video_processing_jobs j JOIN video_files v ON v.id=j.video_id WHERE j.status='queued' AND j.job_type='hls' AND v.status='uploaded' AND j.available_at<=UTC_TIMESTAMP() ORDER BY j.id LIMIT 1");
if (!$j) {
    echo "No eligible queued job.\n";
    exit;
}
echo "Processing video {$j['video_id']}\n";
if (run("UPDATE video_processing_jobs SET status='processing',attempts=attempts+1,last_error=NULL WHERE id=? AND status='queued'", [$j['id']])->affected_rows !== 1) exit;
try {
    if (!preg_match('~^([a-f0-9]{32})/original$~D', $j['object_key'], $m)) throw new RuntimeException('Invalid storage key');
    $dir = rb5dir($m[1]);
    $started = time();
    $meta = ['started' => $started, 'stage' => 'Analyzing video'];
    $preset = env('FFMPEG_PRESET', 'veryfast');
    if (!in_array($preset, ['ultrafast', 'superfast', 'veryfast', 'faster', 'fast', 'medium', 'slow'], true)) $preset = 'veryfast';
    $save = function () use (&$meta, $dir) {
        file_put_contents($dir . '/tracker.json', json_encode($meta), LOCK_EX);
    };
    @unlink($dir . '/progress.txt');
    $save();
    run("UPDATE video_files SET status='processing' WHERE id=?", [$j['video_id']]);
    $probe = proc_open([env('FFPROBE_PATH', 'ffprobe'), '-v', 'error', '-show_entries', 'format=duration:stream=width,height,codec_type', '-of', 'json', $dir . '/original'], [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['file', $dir . '/worker.log', 'a']], $p);
    if (!is_resource($probe)) throw new RuntimeException('FFprobe unavailable');
    fclose($p[0]);
    $info = json_decode(stream_get_contents($p[1]), true);
    fclose($p[1]);
    if (proc_close($probe) !== 0) throw new RuntimeException('Video analysis failed');
    $meta['duration'] = (float)($info['format']['duration'] ?? 0);
    foreach ($info['streams'] ?? [] as $s) {
        if (($s['codec_type'] ?? '') === 'video') {
            $meta['resolution'] = ($s['width'] ?? 0) . ' × ' . ($s['height'] ?? 0);
            break;
        }
    }
    if (empty($meta['resolution'])) throw new RuntimeException('No video stream found');
    $meta['stage'] = 'HLS conversion';
    $save();
    $cmd = [env('FFMPEG_PATH', 'ffmpeg'), '-nostdin', '-y', '-progress', $dir . '/progress.txt', '-stats_period', '1', '-i', $dir . '/original', '-map', '0:v:0', '-map', '0:a:0?', '-vf', 'scale=-2:trunc(min(720\\,ih)/2)*2', '-c:v', 'libx264', '-preset', $preset, '-pix_fmt', 'yuv420p', '-c:a', 'aac', '-force_key_frames', 'expr:gte(t,n_forced*6)', '-hls_time', '6', '-hls_playlist_type', 'vod', '-hls_segment_filename', $dir . '/seg%06d.ts', $dir . '/index.m3u8'];
    $proc = proc_open($cmd, [0 => ['pipe', 'r'], 1 => ['file', $dir . '/worker.log', 'a'], 2 => ['file', $dir . '/worker.log', 'a']], $pipes);
    if (!is_resource($proc)) throw new RuntimeException('FFmpeg unavailable');
    fclose($pipes[0]);
    if (proc_close($proc) !== 0) throw new RuntimeException('FFmpeg conversion failed');
    $meta['stage'] = 'Verifying playlist';
    $save();
    if (!is_file($dir . '/index.m3u8') || !str_contains(file_get_contents($dir . '/index.m3u8'), '#EXT-X-ENDLIST')) throw new RuntimeException('Incomplete playlist');




    db()->begin_transaction();

try {

    // Save HLS playlist information
    run(
        "INSERT INTO video_qualities
        (video_id, provider_id, quality, playlist_key)
        VALUES (?, ?, 'master', ?)
        ON DUPLICATE KEY UPDATE
        playlist_key = VALUES(playlist_key)",
        [
            $j['video_id'],
            $j['provider_id'],
            $m[1] . '/index.m3u8'
        ]
    );

    // Convert video duration from seconds to milliseconds
    $durationMs = (int) round($meta['duration'] * 1000);

    // Validate video duration
    if ($durationMs <= 0) {
        throw new RuntimeException('Invalid video duration');
    }

    // Mark video ready and save actual duration
    run(
        "UPDATE video_files
         SET status='ready', duration_ms=?
         WHERE id=?",
        [
            $durationMs,
            $j['video_id']
        ]
    );

    // Mark processing job completed
    run(
        "UPDATE video_processing_jobs
         SET status='completed'
         WHERE id=?",
        [$j['id']]
    );

    db()->commit();

    // Update processing tracker
    $meta['finished'] = time();
    $meta['stage'] = 'Ready';

    $save();

    echo "Video ready.\n";

} catch (Throwable $e) {

    db()->rollback();

    throw $e;
}



} catch (Throwable $e) {
    error_log($e->getMessage());
    run("UPDATE video_processing_jobs SET status='failed',last_error=? WHERE id=?", [substr($e->getMessage(), 0, 500), $j['id']]);
    run("UPDATE video_files SET status='failed' WHERE id=?", [$j['video_id']]);
    exit(1);
}
