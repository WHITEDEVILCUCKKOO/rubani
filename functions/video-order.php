<?php
// Correct current video order without deleting historical versions or progress.
function rb792_order(int $uid): void {
    if (!privileged($uid) || !allowed($uid,'videos.update')) throw new DomainException('Permission denied');
    $pending=$_SESSION['rb792_swap']??null;
    unset($_SESSION['rb792_swap']);
    $choice=field('swap_choice');
    $confirm=$choice==='confirm';
    if ($choice==='cancel') return;
    if ($confirm && (!$pending || $pending['expires']<time() || !hash_equals($pending['token'],field('swap_token')))) throw new DomainException('Confirmation expired. Edit again.');
    $id=$confirm?$pending['id']:(int)field('video');
    $part=$confirm?$pending['part']:filter_var(field('part'),FILTER_VALIDATE_INT);
    $title=$confirm?$pending['title']:trim(field('title'));
    if (!$part || $part<1 || $part>9999 || mb_strlen($title)>191) throw new DomainException('Invalid part or title');
    db()->begin_transaction();
    try {
        $scope=one('SELECT lecture_id FROM upload_sessions WHERE video_id=? LIMIT 1',[$id]);
        if (!$scope) throw new DomainException('Lecture unavailable');
        $l=(int)$scope['lecture_id'];
        if (!one('SELECT id FROM course_lectures WHERE id=? FOR UPDATE',[$l])) throw new DomainException('Lecture unavailable');
        // Lock all existing videos in this lecture. Published versions and pending uploads share this scope.
        $rows=run("SELECT v.*, EXISTS(SELECT 1 FROM lecture_videos x WHERE x.video_id=v.id AND x.retired_at IS NULL) AS current_version, EXISTS(SELECT 1 FROM lecture_videos x WHERE x.video_id=v.id) AS history FROM video_files v WHERE EXISTS(SELECT 1 FROM upload_sessions s WHERE s.video_id=v.id AND s.lecture_id=?) AND NOT EXISTS(SELECT 1 FROM crm_recycle_bin b WHERE b.record_id=v.id AND b.module_name IN ('video_files','videos_retired')) ORDER BY v.id FOR UPDATE",[$l])->get_result()->fetch_all(MYSQLI_ASSOC);
        $byId=array_column($rows,null,'id'); $v=$byId[$id]??null;
        if (!$v || $v['status']==='archived' || $v['lifecycle_archived']) throw new DomainException('Video unavailable');
        $old=(int)$v['part_no']; $other=null;
        if ($old!==$part) {
            if(one("SELECT id FROM upload_sessions WHERE lecture_id=? AND reserved_part IN (?,?) AND status='queued' AND expires_at>UTC_TIMESTAMP() LIMIT 1",[$l,$old,$part])) throw new DomainException('Part reserved by an unfinished upload.');
            // Retired videos may be reordered without republishing or rewriting historical rows.
            if (in_array($v['status'],['uploaded','processing'],true)) throw new DomainException('Wait for processing to finish.');
            $matches=array_values(array_filter($rows,fn($r)=>(int)$r['id']!==$id && (int)$r['part_no']===$part && ($r['current_version'] || (!$r['history'] && !$r['lifecycle_archived'] && $r['status']!=='archived'))));
            // If no current or unpublished video occupies the target, allow a unique retired video to swap.
            if (!$matches) $matches=array_values(array_filter($rows,fn($r)=>(int)$r['id']!==$id && (int)$r['part_no']===$part && $r['history'] && !$r['current_version'] && !$r['lifecycle_archived'] && $r['status']!=='archived'));
            if (count($matches)>1) throw new DomainException('Multiple versions occupy this part. Resolve them before reordering.');
            $other=$matches[0]??null;
            if ($other && (in_array($other['status'],['uploaded','processing','archived'],true) || $other['lifecycle_archived'])) throw new DomainException('Target video is processing or archived.');
            if ($other) {
                foreach($rows as $r) if ((int)$r['id']!==$id && (int)$r['id']!==(int)$other['id'] && (int)$r['part_no']===$old && ($r['current_version'] || (!$r['history'] && !$r['lifecycle_archived'] && $r['status']!=='archived'))) throw new DomainException('Original part is occupied by another current or unpublished video. Choose a free part first.');
            }
        }
        if ($confirm && (!$other || $pending['old']!==$old || $pending['other']!==(int)$other['id'] || $pending['lecture']!==$l)) throw new DomainException('Video order changed. Please edit again.');
        if ($other && !$confirm) {
            db()->rollback();
            $_SESSION['rb792_swap']=['id'=>$id,'lecture'=>$l,'old'=>$old,'part'=>$part,'title'=>$title,'other'=>(int)$other['id'],'name'=>$v['part_title']?:$v['original_name'],'other_name'=>$other['part_title']?:$other['original_name'],'token'=>bin2hex(random_bytes(24)),'expires'=>time()+300];
            return;
        }
        // Do not change retired publication records. Current publication rows must belong to this lecture only.
        foreach(array_filter([$v,$other]) as $item) {
            if ($old!==$part && one('SELECT id FROM lecture_videos WHERE video_id=? AND retired_at IS NULL AND lecture_id<>? LIMIT 1',[$item['id'],$l])) throw new DomainException('Video linked to multiple lectures.');
        }
        if ($other) {
            run('UPDATE video_files SET part_no=? WHERE id=?',[$old,$other['id']]);
            run('UPDATE lecture_videos SET part_no=? WHERE video_id=? AND lecture_id=? AND retired_at IS NULL',[$old,$other['id'],$l]);
        }
        run('UPDATE video_files SET part_no=?,part_title=? WHERE id=?',[$part,$title,$id]);
        if ($old!==$part) run('UPDATE lecture_videos SET part_no=? WHERE video_id=? AND lecture_id=? AND retired_at IS NULL',[$part,$id,$l]);
        run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$uid,'video_metadata','video',$id,ip(),json_encode(['old_part'=>$old,'new_part'=>$part,'swap_video'=>$other['id']??null,'old_title'=>$v['part_title'],'new_title'=>$title],JSON_THROW_ON_ERROR)]);
        db()->commit();
        $_SESSION['rb5flash']=['error'=>false,'message'=>$other?'Video parts swapped successfully.':'Video details updated.'];
    } catch(Throwable $e) { db()->rollback(); throw $e; }
}
