<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
$id=max(0,(int)($_GET['id']??0));
// Only attached, published and scheduled testimonials are public.
$r=one("SELECT m.object_key FROM testimonials t JOIN media_library m ON m.id=CAST(JSON_UNQUOTE(JSON_EXTRACT(t.config,'$.testimonial_video_id')) AS UNSIGNED) JOIN storage_providers s ON s.id=m.provider_id WHERE t.id=? AND JSON_UNQUOTE(JSON_EXTRACT(t.config,'$.testimonial_type'))='upload' AND t.status='published' AND (t.starts_at IS NULL OR t.starts_at<=UTC_TIMESTAMP()) AND (t.ends_at IS NULL OR t.ends_at>UTC_TIMESTAMP()) AND m.visibility='public' AND m.mime='video/mp4' AND s.driver='local' AND s.enabled=1",[$id]);
if (!$r && ($u=current_user()) && privileged((int)$u['id']) && allowed((int)$u['id'],'website.view')) $r=one("SELECT m.object_key FROM testimonials t JOIN media_library m ON m.id=CAST(JSON_UNQUOTE(JSON_EXTRACT(t.config,'$.testimonial_video_id')) AS UNSIGNED) JOIN storage_providers s ON s.id=m.provider_id WHERE t.id=? AND m.visibility='public' AND m.mime='video/mp4' AND s.driver='local' AND s.enabled=1",[$id]);
$key=$r['object_key']??'';
if (!preg_match('~^testimonial-videos/[a-f0-9]{48}\.mp4$~D',$key) || !is_file($path=dirname(__DIR__).'/storage/'.$key)) {http_response_code(404);exit;}
if (session_status()===PHP_SESSION_ACTIVE) session_write_close();
$size=filesize($path); $start=0;$end=$size-1;
header('Content-Type: video/mp4');header('X-Content-Type-Options: nosniff');header('Accept-Ranges: bytes');header('Cache-Control: private, no-store');
if (isset($_SERVER['HTTP_RANGE'])) {
 if (!preg_match('/^bytes=(\d*)-(\d*)$/D',$_SERVER['HTTP_RANGE'],$m) || ($m[1]==='' && $m[2]==='')) {http_response_code(416);header("Content-Range: bytes */$size");exit;}
 if ($m[1]==='') $start=max(0,$size-(int)$m[2]); else {$start=(int)$m[1];if($m[2]!=='')$end=min($end,(int)$m[2]);}
 if ($start>$end || $start>=$size) {http_response_code(416);header("Content-Range: bytes */$size");exit;}
 http_response_code(206);header("Content-Range: bytes $start-$end/$size");
}
$left=$end-$start+1;header('Content-Length: '.$left);if ($_SERVER['REQUEST_METHOD']==='HEAD')exit;
$f=fopen($path,'rb');fseek($f,$start);while($left>0 && !feof($f) && !connection_aborted()){$chunk=fread($f,min(65536,$left));if($chunk===false || $chunk==='')break;echo $chunk;$left-=strlen($chunk);}fclose($f);
