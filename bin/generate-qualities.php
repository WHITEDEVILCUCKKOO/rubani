<?php
// Independent CLI backfill. Existing master playlist is never replaced.
if (PHP_SAPI !== 'cli') exit(1);
require dirname(__DIR__).'/bootstrap/app.php';
require dirname(__DIR__).'/functions/video.php';
$id=filter_var($argv[1]??'',FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]);
if (!$id) {fwrite(STDERR,"Usage: php bin/generate-qualities.php VIDEO_ID\n");exit(1);}
$lock=fopen(rb5root().'/worker-global.lock','c');
if (!$lock || !flock($lock,LOCK_EX|LOCK_NB)) {fwrite(STDERR,"Video worker busy. Stop loop and retry.\n");exit(1);}
function rbE1exec(array $cmd,string $log): string {
    $p=proc_open($cmd,[0=>['pipe','r'],1=>['pipe','w'],2=>['file',$log,'a']],$pipes);
    if (!is_resource($p)) throw new RuntimeException('Cannot start encoder');
    fclose($pipes[0]);$out=stream_get_contents($pipes[1]);fclose($pipes[1]);
    if(proc_close($p)!==0) throw new RuntimeException('Encoder failed; inspect quality-worker.log');
    return $out;
}
try {
    $v=one("SELECT * FROM video_files WHERE id=? AND status='ready' AND lifecycle_active=1 AND lifecycle_archived=0",[$id]);
    if(!$v || !preg_match('~^([a-f0-9]{32})/original$~D',$v['object_key'],$m)) throw new RuntimeException('Active ready local video required');
    $dir=rb5dir($m[1]);$source=$dir.'/original';$log=$dir.'/quality-worker.log';
    if(!is_file($source)) throw new RuntimeException('Original missing');
    $info=json_decode(rbE1exec([env('FFPROBE_PATH','ffprobe'),'-v','error','-select_streams','v:0','-show_entries','stream=width,height:format=duration','-of','json',$source],$log),true,512,JSON_THROW_ON_ERROR);
    $height=(int)($info['streams'][0]['height']??0);$duration=(float)($info['format']['duration']??0);
    if($height<2 || $duration<=0) throw new RuntimeException('Invalid source metadata');
    $levels=array_filter([360=>800,480=>1400,720=>2800,1080=>5000],fn($k)=>$k<=$height,ARRAY_FILTER_USE_KEY);
    if(!$levels) $levels=[(int)(floor($height/2)*2)=>500];
    $generation='q-'.bin2hex(random_bytes(8));$rows=[];
    foreach($levels as $h=>$kb){
        $label=$h.'p';$rel=$generation.'/'.$label;$out=$dir.'/'.$rel;
        if(!mkdir($out,0700,true)) throw new RuntimeException('Cannot create quality directory');
        if (($argv[2]??'')==='--queued') {require_once dirname(__DIR__).'/functions/quality-e2.php';$job=qe2read($id);$job['label']=$label;$job['duration']=$duration;$job['progress_file']=$out.'/progress.txt';qe2write($id,$job);}
        echo "Generating $label (progress in $out/progress.txt)\n";
        rbE1exec([env('FFMPEG_PATH','ffmpeg'),'-nostdin','-y','-progress',$out.'/progress.txt','-i',$source,'-map','0:v:0','-map','0:a:0?','-vf','scale=-2:'.$h,'-c:v','libx264','-preset','veryfast','-pix_fmt','yuv420p','-b:v',$kb.'k','-maxrate',$kb.'k','-bufsize',($kb*2).'k','-c:a','aac','-b:a','128k','-force_key_frames','expr:gte(t,n_forced*6)','-hls_time','6','-hls_playlist_type','vod','-hls_flags','independent_segments','-hls_segment_filename',$out.'/seg%06d.ts',$out.'/index.m3u8'],$log);
        $playlist=file_get_contents($out.'/index.m3u8');
        if(!str_contains($playlist,'#EXT-X-ENDLIST')) throw new RuntimeException('Incomplete rendition');
        $segments=glob($out.'/seg*.ts');if(!$segments) throw new RuntimeException('No segments');
        $size=0;foreach($segments as $s)$size+=filesize($s);
        $probe=json_decode(rbE1exec([env('FFPROBE_PATH','ffprobe'),'-v','error','-select_streams','v:0','-show_entries','stream=width,height','-of','json',$out.'/index.m3u8'],$log),true);
        $width=(int)($probe['streams'][0]['width']??0);if(!$width)throw new RuntimeException('Cannot verify rendition');
        $rows[]=[$id,$v['provider_id'],$label,$m[1].'/'.$rel.'/index.m3u8',($kb+128)*1000,$width,$h,$size];
        echo "$label ready: $size bytes\n";
    }
    db()->begin_transaction();try{
        foreach($rows as $r)run('INSERT INTO video_qualities(video_id,provider_id,quality,playlist_key,bitrate,width,height,size_bytes) VALUES(?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE playlist_key=VALUES(playlist_key),bitrate=VALUES(bitrate),width=VALUES(width),height=VALUES(height),size_bytes=VALUES(size_bytes)',$r);
        run('UPDATE video_files SET duration_ms=? WHERE id=?',[(int)round($duration*1000),$id]);db()->commit();
    }catch(Throwable $e){db()->rollback();throw $e;}
    echo "All renditions registered. Existing playback unchanged.\n";
}catch(Throwable $e){fwrite(STDERR,$e->getMessage()."\n");exit(1);}
