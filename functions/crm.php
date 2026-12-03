<?php
// Static allowlist: request values never become SQL identifiers.
function crm_modules(): array {
 $s=['draft','published','archived']; $b=['0','1'];
 $m=[
 'categories'=>['categories',['name'=>'text','slug'=>'slug','active'=>$b,'sort_order'=>'uint']],
 'subcategories'=>['categories',['category_id'=>'ref:categories','name'=>'text','slug'=>'slug','active'=>$b]],
 'courses'=>['courses',['category_id'=>'ref:categories','subcategory_id'=>'?ref:subcategories','title'=>'text','slug'=>'slug','description'=>'?body','price_minor'=>'uint','validity_days'=>'?positive','status'=>$s]],
 'course_modules'=>['modules',['course_id'=>'ref:courses','title'=>'text','sort_order'=>'uint','status'=>$s]],
 'course_lectures'=>['lectures',['module_id'=>'ref:course_modules','title'=>'text','description'=>'?body','sort_order'=>'uint','is_preview'=>$b,'status'=>$s]],
 'event_categories'=>['events',['name'=>'text','slug'=>'slug']],
 'events'=>['events',['category_id'=>'?ref:event_categories','title'=>'text','slug'=>'slug','description'=>'?body','mode'=>['online','offline','hybrid'],'starts_at'=>'date','ends_at'=>'date','location'=>'?body','organizer'=>'?text','speaker'=>'?text','capacity'=>'?positive','price_minor'=>'uint','status'=>$s,'show_home'=>$b]],
 'offers'=>['offers',['name'=>'text','slug'=>'slug','description'=>'?body','discount_type'=>['fixed','percent'],'discount_value'=>'positive','starts_at'=>'date','ends_at'=>'date','status'=>['draft','scheduled','paused','archived'],'show_home'=>$b,'usage_limit'=>'?positive','per_user_limit'=>'?positive','minimum_minor'=>'uint']],
 'website_contacts'=>['contacts',['kind'=>['phone','email'],'slot'=>['1','2'],'value'=>'text','active'=>$b]],
 'social_media_links'=>['contacts',['platform'=>'text','url'=>'url','active'=>$b,'sort_order'=>'uint']],
 'office_locations'=>['contacts',['name'=>'text','address'=>'body','map_url'=>'?url','whatsapp'=>'?text','active'=>$b]],
 'navigation_menus'=>['navigation',['code'=>'slug','name'=>'text']],
 'navigation_items'=>['navigation',['menu_id'=>'ref:navigation_menus','label'=>'text','url'=>'url','sort_order'=>'uint','active'=>$b]],
 'website_branding'=>['branding',['slot'=>'slug','media_id'=>'ref:media_library']],
 ];
 foreach(['homepage_sections','footer_sections','website_pages','website_banners','announcements','faqs','testimonials','popups'] as $t) $m[$t]=['website',['title'=>'text','slug'=>'slug','body'=>'?body','media_id'=>'?ref:media_library','sort_order'=>'uint','status'=>$s,'starts_at'=>'?date','ends_at'=>'?date']];
 return $m;
}
// All dates entered in UTC. Prices are integer paise; percentages are basis points.
function crm_value($type,string $v) {
 $v=trim($v); if(is_array($type)){if(!in_array($v,$type,true)) throw new DomainException('Invalid option');return $v;}
 if(str_starts_with($type,'?')){if($v==='')return null;$type=substr($type,1);} if($v==='')throw new DomainException('Required field missing');
 if(str_starts_with($type,'ref:')){ $t=substr($type,4); if(!ctype_digit($v)||!one("SELECT id FROM `$t` WHERE id=?",[$v]))throw new DomainException('Invalid reference');return $v; }
 if(in_array($type,['uint','positive'],true)){if(!ctype_digit($v)||strlen($v)>9||($type==='positive'&&(int)$v===0))throw new DomainException('Invalid number');return (int)$v;}
 if($type==='date'){ $d=DateTimeImmutable::createFromFormat('!Y-m-d\TH:i',$v,new DateTimeZone('Asia/Kolkata'));if(!$d||$d->format('Y-m-d\TH:i')!==$v)throw new DomainException('Invalid UTC date');return $d->setTimezone(new DateTimeZone('UTC'))->format('Y-m-d H:i:s');}
 if($type==='slug'&&!preg_match('/^[a-z0-9]+(?:-[a-z0-9]+)*$/D',$v))throw new DomainException('Invalid slug');
 if($type==='url'&&!(filter_var($v,FILTER_VALIDATE_URL)&&in_array(parse_url($v,PHP_URL_SCHEME),['http','https'],true))&&!preg_match('~^/(?!/)[a-zA-Z0-9/_?&=.%#-]*$~D',$v))throw new DomainException('Invalid URL');
 if(strlen($v)>($type==='body'?50000:($type==='url'?1024:191)))throw new DomainException('Field too long');return $v;
}
function crm_save(array $u,string $t,array $m,int $id): void {
 post_guard(); $action=field('action'); if(!in_array($action,['save','delete'],true))throw new DomainException('Invalid action');
 $verb=$action==='delete'?'delete':($id?'update':'create'); if(!allowed((int)$u['id'],$m[0].'.'.$verb))throw new DomainException('Permission denied');
 db()->begin_transaction();try{
 $old=$id?one("SELECT * FROM `$t` WHERE id=? FOR UPDATE",[$id]):null;if($id&&!$old)throw new DomainException('Record not found');
 if($action==='delete'){if(!$id)throw new DomainException('Missing ID');if(in_array($t,['courses','course_modules','course_lectures','offers','events'],true))run("UPDATE `$t` SET status='archived' WHERE id=?",[$id]);else run("DELETE FROM `$t` WHERE id=?",[$id]);}
 else { $v=[];foreach($m[1] as $k=>$type){$raw=field($k);if(str_ends_with($k,'_minor')){if(!preg_match('/^[0-9]{1,7}(?:\.[0-9]{1,2})?$/D',$raw))throw new DomainException('Invalid rupee amount');$parts=explode('.',$raw);$raw=(string)((int)$parts[0]*100+(int)str_pad($parts[1]??'',2,'0'));}$v[$k]=crm_value($type,$raw);}
 if(isset($v['starts_at'],$v['ends_at'])&&$v['ends_at']<=$v['starts_at'])throw new DomainException('End must follow start');
 if($t==='courses'){if(isset($v['subcategory_id'])&&!one('SELECT id FROM subcategories WHERE id=? AND category_id=?',[$v['subcategory_id'],$v['category_id']]))throw new DomainException('Subcategory mismatch');if($v['status']==='published'&&!allowed((int)$u['id'],'courses.publish'))throw new DomainException('Publish permission required');if($v['status']==='published'&&empty($old['published_at']))$v['published_at']=gmdate('Y-m-d H:i:s');}
 if($t==='offers'&&$v['discount_type']==='percent'&&$v['discount_value']>10000)throw new DomainException('Maximum 10000 basis points');
 if($t==='website_contacts'&&($v['kind']==='email'?!filter_var($v['value'],FILTER_VALIDATE_EMAIL):!preg_match('/^\+?[0-9]{7,15}$/D',$v['value'])))throw new DomainException('Invalid contact');
 $keys=array_keys($v);$args=array_values($v);if($id){$set=implode(',',array_map(fn($k)=>"`$k`=?",$keys));run("UPDATE `$t` SET $set WHERE id=?",[...$args,$id]);}else{$cols=implode(',',array_map(fn($k)=>"`$k`",$keys));$q=implode(',',array_fill(0,count($keys),'?'));run("INSERT INTO `$t` ($cols) VALUES ($q)",$args);$id=db()->insert_id;}}
 run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip) VALUES(?,?,?,?,?)',[$u['id'],'crm_'.$verb,$t,$id,ip()]);db()->commit();
 }catch(Throwable $e){db()->rollback();throw $e;}
}
