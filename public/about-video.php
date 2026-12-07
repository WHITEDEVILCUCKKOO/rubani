<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
$id=max(0,(int)($_GET['id']??0));
// Only videos attached to the active public banner are served.
$r=one("SELECT m.object_key FROM media_library m JOIN about_sections a ON a.video_id=m.id JOIN storage_providers s ON s.id=m.provider_id WHERE m.id=? AND a.section_key='banner' AND a.active=1 AND m.visibility='public' AND m.mime='video/mp4' AND s.driver='local'",[$id]);
if (!$r && ($u=current_user()) && privileged((int)$u['id']) && allowed((int)$u['id'],'website.view')) $r=one("SELECT m.object_key FROM media_library m JOIN about_sections a ON a.video_id=m.id WHERE m.id=? AND m.mime='video/mp4'",[$id]);
$key=$r['object_key']??'';
if (!preg_match('~^about-videos/[a-f0-9]{48}\.mp4$~D',$key) || !is_file($path=dirname(__DIR__).'/storage/'.$key)) {http_response_code(404);exit;}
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
