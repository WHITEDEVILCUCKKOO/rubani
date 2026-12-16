<?php
// Shared read-only result search and pagination; callers already enforce CRM permissions.
function rb9r_get(string $key): string {return is_string($_GET[$key]??null)?trim(mb_substr($_GET[$key],0,150)):'';}
function rb9r_list(bool $quiz,int $id,int $pass=0): array {
 $q=rb9r_get('student_q');$status=rb9r_get('result_status');$page=max(1,min(100000,(int)rb9r_get('result_page')));
 $table=$quiz?'quiz_attempts':'assignment_submissions';$fk=$quiz?'quiz_id':'assignment_id';
 $where="s.$fk=?";$args=[$id];
 if($q!==''){$where.=' AND (u.username LIKE ? OR CAST(s.user_id AS CHAR)=?)';$args[]='%'.$q.'%';$args[]=$q;}
 if($status==='pending')$where.=' AND s.score IS NULL';
 if(!$quiz&&$status==='graded')$where.=' AND s.score IS NOT NULL';
 if($quiz&&in_array($status,['passed','failed'],true)){$where.=' AND s.score IS NOT NULL AND s.score '.($status==='passed'?'>=':'<').' ?';$args[]=$pass;}
 $from=" FROM $table s LEFT JOIN users u ON u.id=s.user_id WHERE $where";
 $total=(int)one('SELECT COUNT(*) n'.$from,$args)['n'];$pages=max(1,(int)ceil($total/20));$page=min($page,$pages);
 $rows=run('SELECT s.*,u.username'.$from.' ORDER BY s.id DESC LIMIT 20 OFFSET ?',[...$args,($page-1)*20])->get_result()->fetch_all(MYSQLI_ASSOC);
 return [$rows,$q,$status,$page,$pages,$total];
}
function rb9r_url(bool $quiz,int $id,array $extra=[]):string{return '/crm.php?'.http_build_query(['module'=>$quiz?'quiz_manager':'assignment_manager','id'=>$id,'view'=>$quiz?'results':'submissions']+$extra).($quiz?'#rb9q-detail':'#rb9a-detail');}
function rb9r_filters(bool $quiz,int $id,string $q,string $status,int $total):void { ?>
<form method="get" action="/crm.php" class="rb9r-filter"><input type="hidden" name="module" value="<?=$quiz?'quiz_manager':'assignment_manager'?>"><input type="hidden" name="id" value="<?=$id?>"><input type="hidden" name="view" value="<?=$quiz?'results':'submissions'?>"><label>Search student<input name="student_q" placeholder="Username or student ID" value="<?=h($q)?>"></label><label>Status<select name="result_status"><option value="">All statuses</option><?php foreach(($quiz?['passed'=>'Passed','failed'=>'Failed','pending'=>'Pending']:['graded'=>'Graded','pending'=>'Not graded']) as $k=>$v):?><option value="<?=$k?>" <?=$status===$k?'selected':''?>><?=h($v)?></option><?php endforeach;?></select></label><button type="submit">Search</button><a href="<?=h(rb9r_url($quiz,$id))?>">Reset</a></form><p class="rb9ag-muted"><?=$total?> matching records · 20 per page</p><?php }
function rb9r_pages(bool $quiz,int $id,string $q,string $status,int $page,int $pages):void { ?><div class="rb9r-pages"><?php if($page>1):?><a href="<?=h(rb9r_url($quiz,$id,['student_q'=>$q,'result_status'=>$status,'result_page'=>$page-1]))?>">Previous</a><?php endif;?><span>Page <?=$page?> of <?=$pages?></span><?php if($page<$pages):?><a href="<?=h(rb9r_url($quiz,$id,['student_q'=>$q,'result_status'=>$status,'result_page'=>$page+1]))?>">Next</a><?php endif;?></div><?php }
