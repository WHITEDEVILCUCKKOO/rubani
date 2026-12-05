<?php
require dirname(__DIR__).'/bootstrap/app.php';
$id = filter_input(INPUT_GET,'id',FILTER_VALIDATE_INT);
$r = $id > 0 ? one("SELECT ml.object_key,ml.mime FROM media_library ml JOIN storage_providers sp ON sp.id=ml.provider_id WHERE ml.id=? AND ml.visibility='public' AND sp.driver='local' AND sp.enabled=1",[$id]) : null;
if (!$r || !in_array($r['mime'],['image/jpeg','image/png','image/webp'],true) || !preg_match('~^public-images/[a-f0-9]{48}\.(jpg|png|webp)$~D',$r['object_key'])) {http_response_code(404);exit;}
$base=realpath(dirname(__DIR__).'/storage/public-images');
$path=realpath(dirname(__DIR__).'/storage/'.$r['object_key']);
if (!$base || !$path || dirname($path)!==$base || !is_file($path)) {http_response_code(404);exit;}
header('Content-Type: '.$r['mime']);
header('Content-Length: '.filesize($path));
header('X-Content-Type-Options: nosniff');
readfile($path);
