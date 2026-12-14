<?php
require dirname(__DIR__).'/bootstrap/app.php';require dirname(__DIR__).'/functions/video.php';
$u=require_permission('videos.download');$uid=(int)$u['id'];if(!privileged($uid)||!allowed($uid,'videos.view')){http_response_code(403);exit;}
$id=(int)($_GET['video']??0);$v=one("SELECT object_key,original_name FROM video_files WHERE id=? AND status IN ('uploaded','processing','ready','failed') AND NOT EXISTS(SELECT 1 FROM crm_recycle_bin b WHERE b.record_id=video_files.id AND b.module_name IN ('video_files','videos_retired'))",[$id]);
if(!$v||!preg_match('~^[a-f0-9]{32}/original$~D',$v['object_key'])){http_response_code(404);exit;}
$p=rb5root().'/'.$v['object_key'];if(!is_file($p)){http_response_code(404);exit;}
run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$uid,'video_download','video',$id,ip(),rb_log_details()]);session_write_close();header('Cache-Control: private, no-store');header('Content-Type: application/octet-stream');header("Content-Disposition: attachment; filename=video; filename*=UTF-8''".rawurlencode($v['original_name']));header('Content-Length: '.filesize($p));readfile($p);
