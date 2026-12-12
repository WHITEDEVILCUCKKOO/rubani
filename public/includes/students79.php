<?php
// Read-only student directory, separate from device configuration.
require_permission('students.view');
$q79=is_string($_GET['q']??null)?substr(trim($_GET['q']),0,150):'';
$st79=is_string($_GET['status']??null)?$_GET['status']:'';
$where79=" FROM users u LEFT JOIN user_profiles p ON p.user_id=u.id WHERE EXISTS (SELECT 1 FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE ur.user_id=u.id AND r.code='student') AND NOT EXISTS (SELECT 1 FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE ur.user_id=u.id AND r.code<>'student') AND NOT EXISTS (SELECT 1 FROM crm_recycle_bin b WHERE b.module_name IN ('users','users_retired') AND b.record_id=u.id)";
$a79=[];
if($q79!==''){$where79.=' AND (CAST(u.id AS CHAR) LIKE ? OR u.username LIKE ? OR p.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?)';$a79=array_fill(0,5,'%'.$q79.'%');}
if(in_array($st79,['active','pending','blocked','archived'],true)){$where79.=' AND u.status=?';$a79[]=$st79;}
$n79=(int)one('SELECT COUNT(*) AS n'.$where79,$a79)['n'];$pages79=max(1,(int)ceil($n79/20));$pg79=max(1,min($pages79,(int)($_GET['page']??1)));
$rows79=run('SELECT u.id,u.username,u.email,u.phone,u.status,p.full_name'.$where79.' ORDER BY u.id DESC LIMIT 20 OFFSET ?',[...$a79,($pg79-1)*20])->get_result();
?>
<h1>All Students</h1><form method="get" class="rb04-filter"><input type="hidden" name="module" value="students"><input name="q" value="<?=h($q79)?>" placeholder="Name, email, phone or ID"><select name="status"><option value="">All statuses</option><?php foreach(['active','pending','blocked','archived'] as $v):?><option value="<?=$v?>" <?=$st79===$v?'selected':''?>><?=ucfirst($v)?></option><?php endforeach;?></select><button>Search</button></form>
<div class="rb04-table"><table><thead><tr><th>ID</th><th>Student</th><th>Email</th><th>Phone</th><th>Status</th></tr></thead><tbody><?php while($r79=$rows79->fetch_assoc()):?><tr><td><?=(int)$r79['id']?></td><td><?=h($r79['full_name']?:$r79['username'])?></td><td><?=h($r79['email']??'')?></td><td><?=h($r79['phone']??'')?></td><td><?=h($r79['status'])?></td></tr><?php endwhile;?></tbody></table></div><p><?=$n79?> students · Page <?=$pg79?> / <?=$pages79?></p><?php foreach([$pg79-1=>'Previous',$pg79+1=>'Next'] as $i79=>$label79):if($i79>=1&&$i79<=$pages79):?><a href="?<?=h(http_build_query(['module'=>'students','q'=>$q79,'status'=>$st79,'page'=>$i79]))?>"><?=h($label79)?></a> <?php endif;endforeach;?>
