<?php
// Lifecycle is independent of encoding status. Never remove linked media/history.
function rb76_video_action(int $uid,int $id,string $action):void {
 if(!in_array($action,['activate','deactivate','archive','restore_archive','delete'],true)||!privileged($uid)||!allowed($uid,$action==='delete'?'videos.delete':'videos.update'))throw new DomainException('Permission denied');
 if($action==='delete'&&field('confirmation')!=='DELETE')throw new DomainException('Type DELETE to confirm.');
 require_once __DIR__.'/video.php';
 $lock=fopen(rb5root().'/worker-global.lock','c');if(!$lock||!flock($lock,LOCK_EX|LOCK_NB))throw new DomainException('Worker busy; retry after conversion.');
 try{db()->begin_transaction();try{
 $v=one('SELECT * FROM video_files WHERE id=? FOR UPDATE',[$id]);
 if(!$v||in_array($v['status'],['uploaded','processing'],true)||one("SELECT id FROM video_processing_jobs WHERE video_id=? AND status IN ('queued','processing') LIMIT 1",[$id])||one("SELECT id FROM crm_recycle_bin WHERE record_id=? AND module_name IN ('video_files','videos_retired') LIMIT 1",[$id]))throw new DomainException('Video unavailable or processing.');
 if($action==='delete'){run("INSERT INTO crm_recycle_bin(module_name,record_id,snapshot,deleted_by,expires_at) VALUES('video_files',?,?,?,DATE_ADD(UTC_TIMESTAMP(),INTERVAL 30 DAY))",[$id,json_encode(['active'=>(int)$v['lifecycle_active']],JSON_THROW_ON_ERROR),$uid]);run('UPDATE video_files SET lifecycle_active=0 WHERE id=?',[$id]);}
 elseif($action==='archive'){run('UPDATE video_files SET lifecycle_archived=1,lifecycle_active=0 WHERE id=?',[$id]);}
 elseif($action==='restore_archive'){run('UPDATE video_files SET lifecycle_archived=0,lifecycle_active=0 WHERE id=?',[$id]);}
 elseif($action==='activate'){if($v['status']!=='ready'||$v['lifecycle_archived'])throw new DomainException('Restore archive first; video must be ready.');run('UPDATE video_files SET lifecycle_active=1 WHERE id=?',[$id]);}
 else run('UPDATE video_files SET lifecycle_active=0 WHERE id=?',[$id]);
 run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$uid,'video_'.$action,'video',$id,ip(),rb_log_details()]);db()->commit();
 }catch(Throwable $e){db()->rollback();throw $e;}}finally{flock($lock,LOCK_UN);fclose($lock);}
}
