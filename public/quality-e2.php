<?php
require dirname(__DIR__).'/bootstrap/app.php';require dirname(__DIR__).'/functions/quality-e2.php';
$u=require_permission('videos.view');if(!privileged((int)$u['id'])){http_response_code(403);exit;}
header('Content-Type: application/json');
$id=filter_var($_GET['video']??'',FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]);if(!$id){http_response_code(400);exit('{}');}
$v=one('SELECT id,status,lifecycle_active,lifecycle_archived FROM video_files WHERE id=?',[$id]);if(!$v){http_response_code(404);exit('{}');}
if($_SERVER['REQUEST_METHOD']==='POST'){post_guard();require_permission('videos.update');$lock=qe2lock($id);if(!$lock){http_response_code(409);exit('{}');}try{$j=qe2read($id);if(in_array($j['status']??'',['queued','processing'],true)||$v['status']!=='ready'||!$v['lifecycle_active']||$v['lifecycle_archived']){http_response_code(409);exit('{}');}qe2write($id,['status'=>'queued','actor'=>(int)$u['id'],'created'=>time()]);}finally{fclose($lock);}require_once dirname(__DIR__).'/functions/auto-video-worker.php';rbAutoWorker();}
$j=qe2read($id);$rows=[];foreach(run("SELECT quality,width,height,size_bytes FROM video_qualities WHERE video_id=? AND quality<>'master' ORDER BY height",[$id])->get_result() as $r)$rows[]=$r;
$progress=0;$label='';if(($j['status']??'')==='processing'&&isset($j['progress_file'],$j['duration'])){$label=$j['label']??'';$raw=(string)@file_get_contents($j['progress_file']);preg_match_all('/^out_time_us=(\d+)/m',$raw,$m);$us=(float)(end($m[1])?:0);$progress=min(99,max(0,(int)floor(100*$us/1000000/max(.001,$j['duration']))));}
echo json_encode(['status'=>$j['status']??($rows?'ready':'not generated'),'rows'=>$rows,'percent'=>$progress,'label'=>$label]);
