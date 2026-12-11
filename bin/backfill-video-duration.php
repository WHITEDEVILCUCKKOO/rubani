<?php
// Run locally from CLI; derive duration from the completed private HLS playlist.
if(PHP_SAPI!=='cli')exit;
require dirname(__DIR__).'/bootstrap/app.php';
require dirname(__DIR__).'/functions/video.php';
foreach(run("SELECT id,object_key FROM video_files WHERE status='ready' AND (duration_ms IS NULL OR duration_ms=0)")->get_result()->fetch_all(MYSQLI_ASSOC) as $v){
 if(!preg_match('~^([a-f0-9]{32})/original$~D',$v['object_key'],$m))continue;
 $file=rb5root().'/'.$m[1].'/index.m3u8';
 $s=is_file($file)?file_get_contents($file):'';
 if(!$s||!str_contains($s,'#EXT-X-ENDLIST')){echo "Video {$v['id']}: missing complete playlist\n";continue;}
 preg_match_all('/^#EXTINF:([0-9]+(?:\.[0-9]+)?),/m',$s,$matches);
 $ms=(int)round(array_sum($matches[1])*1000);
 if($ms>0){run('UPDATE video_files SET duration_ms=? WHERE id=? AND (duration_ms IS NULL OR duration_ms=0)',[$ms,$v['id']]);echo "Video {$v['id']}: $ms ms\n";}
}
