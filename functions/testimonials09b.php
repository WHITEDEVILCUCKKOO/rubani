<?php
// Dedicated testimonial metadata; never accepts arbitrary embed HTML.
function rb09b_youtube_id(string $url): string {
    $p=parse_url(trim($url));
    if (!$p || ($p['scheme']??'')!=='https' || isset($p['user'],$p['pass']) || isset($p['port'])) throw new DomainException('Use an HTTPS YouTube link');
    $host=strtolower($p['host']??''); $path=$p['path']??''; $id='';
    if ($host==='youtu.be') $id=trim($path,'/');
    elseif (in_array($host,['youtube.com','www.youtube.com','m.youtube.com'],true)) {
        if ($path==='/watch') {parse_str($p['query']??'',$q); $id=$q['v']??'';}
        elseif (preg_match('~^/(shorts|embed)/([^/]+)$~D',$path,$m)) $id=$m[2];
    }
    if (!is_string($id)||!preg_match('/^[A-Za-z0-9_-]{11}$/D',$id)) throw new DomainException('Invalid YouTube video link');
    return $id;
}
function rb09b_testimonial_config(array $u,array $old,array $v,?string &$path): string {
    $c=json_decode((string)($old['config']??'{}'),true); if (!is_array($c)) $c=[];
    $type=field('testimonial_type'); if (!in_array($type,['text','youtube','upload'],true)) throw new DomainException('Invalid testimonial type');
    $rating=field('testimonial_rating'); if (!in_array($rating,['0','1','2','3','4','5'],true)) throw new DomainException('Invalid rating');
    $home=field('testimonial_home'); if (!in_array($home,['0','1'],true)) throw new DomainException('Invalid homepage option');
    $designation=trim(field('testimonial_designation')); $course=trim(field('testimonial_course'));
    if (strlen($designation)>191 || strlen($course)>191) throw new DomainException('Designation or course is too long');
    $video=null; $youtube=null;
    if ($type==='text' && trim((string)($v['body']??''))==='') throw new DomainException('Enter testimonial text');
    if ($type==='youtube') $youtube=rb09b_youtube_id(field('testimonial_youtube'));
    if ($type==='upload') {
        $video=(int)($c['testimonial_video_id']??0);
        if (isset($_FILES['testimonial_video']) && $_FILES['testimonial_video']['error']!==UPLOAD_ERR_NO_FILE) {
            // Reuse the existing validated MP4 uploader with a separate storage directory.
            $video=rb09b_upload_testimonial($u,$path);
        }
        if (!$video || !one("SELECT id FROM media_library WHERE id=? AND mime='video/mp4' AND visibility='public' AND object_key LIKE 'testimonial-videos/%'",[$video])) throw new DomainException('Upload a testimonial MP4');
    } elseif (isset($_FILES['testimonial_video']) && $_FILES['testimonial_video']['error']!==UPLOAD_ERR_NO_FILE) throw new DomainException('Select uploaded video type first');
    return json_encode(array_merge($c,['testimonial_type'=>$type,'testimonial_rating'=>(int)$rating,'testimonial_home'=>$home==='1','testimonial_designation'=>$designation,'testimonial_course'=>$course,'testimonial_youtube_id'=>$youtube,'testimonial_video_id'=>$video]),JSON_THROW_ON_ERROR);
}
function rb09b_upload_testimonial(array $u,?string &$path): int {
    if (!allowed((int)$u['id'],'media.create')) throw new DomainException('Media upload permission required');
    $f=$_FILES['testimonial_video'];
    if ($f['error']!==UPLOAD_ERR_OK || !is_uploaded_file($f['tmp_name']) || $f['size']<1 || $f['size']>100*1024*1024 || (new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name'])!=='video/mp4') throw new DomainException('Upload a valid MP4 up to 100 MB');
    $provider=one("SELECT id FROM storage_providers WHERE code='local' AND driver='local' AND enabled=1"); if (!$provider) throw new DomainException('Local storage disabled');
    $dir=dirname(__DIR__).'/storage/testimonial-videos'; if (!is_dir($dir)&&!mkdir($dir,0750,true)&&!is_dir($dir)) throw new RuntimeException('Cannot create video directory');
    $key='testimonial-videos/'.bin2hex(random_bytes(24)).'.mp4'; $dest=dirname(__DIR__).'/storage/'.$key;
    if (!move_uploaded_file($f['tmp_name'],$dest)) throw new RuntimeException('Cannot store video'); $path=$dest;
    run('INSERT INTO media_library(provider_id,object_key,key_hash,mime,size_bytes,visibility,uploaded_by) VALUES(?,?,?,?,?,?,?)',[(int)$provider['id'],$key,hash('sha256',$key),'video/mp4',filesize($dest),'public',(int)$u['id']]); return (int)db()->insert_id;
}
