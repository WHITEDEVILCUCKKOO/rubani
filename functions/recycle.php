<?php
// Initial supported leaf modules. Never accept arbitrary SQL identifiers.
function rb75_modules(): array {
 $names=['categories','subcategories','courses','course_modules','course_lectures','event_categories','events','offers','coupons','website_contacts','social_media_links','office_locations','navigation_menus','navigation_items','website_branding','homepage_sections','footer_sections','website_pages','website_banners','announcements','faqs','testimonials','popups','about_sections','about_team'];
 return array_fill_keys($names,true);
}
function rb75_log(int $uid,string $event,string $module,int $id): void {
 run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$uid,$event,$module,$id,ip(),rb_log_details()]);
}
function rb75_move(int $uid,string $t,int $id,array $old): void {
 if (!isset(rb75_modules()[$t]) || !allowed($uid,crm_modules()[$t][0].'.delete')) throw new DomainException('Recycle deletion is not available for this module.');
 if (field('confirmation') !== 'DELETE') throw new DomainException('Type DELETE to confirm.');
 // Block every incoming FK, including cascades; no dependent data is removed.
 $refs=run('SELECT TABLE_NAME,COLUMN_NAME,REFERENCED_COLUMN_NAME FROM information_schema.KEY_COLUMN_USAGE WHERE REFERENCED_TABLE_SCHEMA=DATABASE() AND REFERENCED_TABLE_NAME=? AND TABLE_SCHEMA=DATABASE()',[$t])->get_result();
 while($r=$refs->fetch_assoc()) { $a=$r['TABLE_NAME'];$b=$r['COLUMN_NAME'];$c=$r['REFERENCED_COLUMN_NAME']; if(!preg_match('/^[a-zA-Z0-9_]+$/D',$a)||!preg_match('/^[a-zA-Z0-9_]+$/D',$b)||!array_key_exists($c,$old)) throw new DomainException('Dependency cannot be verified.'); if(one("SELECT 1 FROM `$a` WHERE `$b`=? LIMIT 1 FOR UPDATE",[$old[$c]])) throw new DomainException('Linked records prevent deletion.'); }
 run('INSERT INTO crm_recycle_bin(module_name,record_id,snapshot,deleted_by,expires_at) VALUES(?,?,?,?,DATE_ADD(UTC_TIMESTAMP(),INTERVAL 30 DAY))',[$t,$id,json_encode($old,JSON_THROW_ON_ERROR),$uid]);
 run("DELETE FROM `$t` WHERE id=?",[$id]); rb75_log($uid,'recycle_move',$t,$id);
}
function rb75_action(int $uid,int $id,string $action): void {
 if(!in_array($action,['restore','purge'],true)||!allowed($uid,'recycle_bin.'.($action==='purge'?'delete':'restore'))) throw new DomainException('Permission denied');
 if($action==='purge' && field('confirmation')!=='DELETE') throw new DomainException('Type DELETE to confirm.');
 db()->begin_transaction();try { $r=one('SELECT * FROM crm_recycle_bin WHERE id=? FOR UPDATE',[$id]); if(!$r) throw new DomainException('Record unavailable'); $t=$r['module_name']; if($t==='users'){
 if(!has_role($uid,'owner')) throw new DomainException('Owner only.');
 $target=(int)$r['record_id'];$account=one('SELECT status FROM users WHERE id=? FOR UPDATE',[$target]);
 if(!$account || has_role($target,'owner') || $account['status']!=='archived') throw new DomainException('Protected or changed account.');
 if($action==='restore'){if(strtotime($r['expires_at'].' UTC')<=time()) throw new DomainException('Recovery period expired');$v=json_decode($r['snapshot'],true,512,JSON_THROW_ON_ERROR);$status=$v['status']??'';if(!in_array($status,['active','blocked','pending','archived'],true)) throw new DomainException('Invalid snapshot');run('UPDATE users SET status=?,auth_version=auth_version+1 WHERE id=?',[$status,$target]);}
 if($action==='purge') run("UPDATE crm_recycle_bin SET module_name='users_retired',snapshot='{}' WHERE id=?",[$id]);else run('DELETE FROM crm_recycle_bin WHERE id=?',[$id]);rb75_log($uid,'recycle_'.$action,'users',$target);db()->commit();return;
 } if($t==='video_files'){
 if(!privileged($uid)||!allowed($uid,$action==='restore'?'videos.archive':'videos.delete')) throw new DomainException('Video permission required');
 $target=(int)$r['record_id'];
 $video=one('SELECT * FROM video_files WHERE id=? FOR UPDATE',[$target]);
 if(!$video || (int)$video['lifecycle_active']!==0 || in_array($video['status'],['uploaded','processing'],true)) throw new DomainException('Video unavailable or changed');
 if($action==='restore'){
  if(strtotime($r['expires_at'].' UTC')<=time()) throw new DomainException('Recovery period expired');
  $v=json_decode($r['snapshot'],true,512,JSON_THROW_ON_ERROR);
  if(!in_array($v['active']??null,[0,1],true)) throw new DomainException('Invalid video snapshot');
  $active=$video['status']==='ready' && !(int)$video['lifecycle_archived'] ? $v['active'] : 0;
  run('UPDATE video_files SET lifecycle_active=? WHERE id=?',[$active,$target]);
  run('DELETE FROM crm_recycle_bin WHERE id=?',[$id]);
 } else {run("UPDATE crm_recycle_bin SET module_name='videos_retired',snapshot='{}' WHERE id=?",[$id]);}
 rb75_log($uid,'recycle_'.$action,$t,$target);db()->commit();return;
 } if(!isset(rb75_modules()[$t])) throw new DomainException('Unsupported module');
 if($action==='restore'){ if(strtotime($r['expires_at'].' UTC')<=time()) throw new DomainException('Recovery period expired'); if(!allowed($uid,crm_modules()[$t][0].'.create')) throw new DomainException('Module create permission required'); $v=json_decode($r['snapshot'],true,512,JSON_THROW_ON_ERROR); $cols=array_keys($v); foreach($cols as $c) if(!preg_match('/^[a-zA-Z0-9_]+$/D',$c)) throw new DomainException('Invalid snapshot'); run("INSERT INTO `$t` (`".implode('`,`',$cols).'`) VALUES ('.implode(',',array_fill(0,count($cols),'?')).')',array_values($v)); }
 run('DELETE FROM crm_recycle_bin WHERE id=?',[$id]); rb75_log($uid,'recycle_'.$action,$t,(int)$r['record_id']); db()->commit(); }catch(Throwable $e){db()->rollback();throw $e;}
}
