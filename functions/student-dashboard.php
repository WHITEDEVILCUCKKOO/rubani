<?php
// Dashboard reads only the authenticated student's records.
function rb76d_rows(string $sql,array $args=[]): array {return run($sql,$args)->get_result()->fetch_all(MYSQLI_ASSOC);}
function rb76d_recommend(int $uid): array {
 $rows=rb76d_rows("SELECT c.id,c.title,c.slug,c.price_minor,c.currency,c.validity_days,ca.name category,c.category_id,ml.id image_id,
 EXISTS(SELECT 1 FROM enrollments e JOIN courses old ON old.id=e.course_id WHERE e.user_id=? AND e.revoked_at IS NULL AND old.category_id=c.category_id) AS related,
 EXISTS(SELECT 1 FROM enrollments e JOIN courses old ON old.id=e.course_id WHERE e.user_id=? AND e.revoked_at IS NULL AND old.subcategory_id=c.subcategory_id) AS related_sub
 FROM courses c JOIN categories ca ON ca.id=c.category_id LEFT JOIN subcategories sc ON sc.id=c.subcategory_id LEFT JOIN media_library ml ON ml.id=c.thumbnail_id AND ml.visibility='public' AND ml.mime LIKE 'image/%' WHERE c.status='published' AND ca.active=1 AND (c.subcategory_id IS NULL OR (sc.active=1 AND sc.category_id=c.category_id)) AND NOT EXISTS(SELECT 1 FROM enrollments e WHERE e.user_id=? AND e.course_id=c.id) ORDER BY related_sub DESC,related DESC,c.published_at DESC,c.id DESC",[$uid,$uid,$uid]);
 $out=[];$seen=[];$hasHistory=(bool)one('SELECT id FROM enrollments WHERE user_id=? LIMIT 1',[$uid]);
 foreach($rows as $r){if(!$hasHistory && isset($seen[$r['category_id']]))continue;$seen[$r['category_id']]=true;$out[]=$r;if($hasHistory && count($out)>=6)break;}return $out;
}
function rb76d_activity(int $uid): array {
 $rows=rb76d_rows("SELECT DISTINCT DATE(DATE_ADD(created_at,INTERVAL 330 MINUTE)) AS day FROM login_logs WHERE actor_id=? AND event='login_success' ORDER BY day",[$uid]);
 $days=array_column($rows,'day');$set=array_fill_keys($days,true);$tz=new DateTimeZone('Asia/Kolkata');$today=new DateTimeImmutable('today',$tz);$longest=0;$streak=0;$prev=null;
 foreach($days as $day){$d=new DateTimeImmutable($day,$tz);$streak=$prev && $prev->modify('+1 day')->format('Y-m-d')===$day?$streak+1:1;$longest=max($longest,$streak);$prev=$d;}
 $cursor=$today;if(!isset($set[$cursor->format('Y-m-d')]))$cursor=$cursor->modify('-1 day');$current=0;while(isset($set[$cursor->format('Y-m-d')])){$current++;$cursor=$cursor->modify('-1 day');}
 return ['days'=>$set,'today'=>$today,'current'=>$current,'longest'=>$longest,'total'=>count($days)];
}
