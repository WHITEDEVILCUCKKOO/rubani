<?php
require dirname(__DIR__).'/bootstrap/app.php';
$u=require_permission('videos.view');if(!privileged((int)$u['id'])){http_response_code(403);exit;}
$id=(int)($_GET['video']??0);
$v=one("SELECT original_name FROM video_files WHERE id=? AND status='ready'",[$id]);
if(!$v){http_response_code(404);exit('Video unavailable');}
?>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Video preview</title><link rel="stylesheet" href="assets/video.css"></head><body class="rb5-preview"><main><a class="rb5-action" href="videos.php">← Video Manager</a><h1>Video preview</h1><p><?=h($v['original_name'])?></p><video controls controlsList="nodownload" disablePictureInPicture playsinline preload="metadata" src="video-stream.php?video=<?=$id?>"></video><?php if(allowed((int)$u['id'],'videos.download')):?><p><a class="rb5-action" href="video-download.php?video=<?=$id?>">Download original</a></p><?php endif;?></main></body></html>
