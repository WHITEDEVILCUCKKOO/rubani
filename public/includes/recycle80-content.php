<section class="rb80-bin">
<?php if(!$rb80Owner):?><h1>Recycle Bin</h1><?php endif;?>
<p>Recovery period: 30 days. Linked accounts and video media are retained.</p>
<?php if($rb80Error):?><p role="alert"><?=h($rb80Error)?></p><?php endif;?>
<?php if($rb80Flash):?><p role="status"><?=h($rb80Flash)?></p><?php endif;?>
<div class="rb80-stat"><small>Matching deleted records</small><strong><?=$rb80Total?></strong></div>
<form method="get" class="rb80-search"><input type="hidden" name="<?=$rb80Owner?'tab':'module'?>" value="<?=$rb80Owner?'recycle':'recycle_bin'?>"><input name="q" value="<?=h($rb80Q)?>" placeholder="Search module or record ID"><button>Search</button><a href="<?=h($rb80Url)?>">Reset</a></form>
<div class="rb80-table"><table><thead><tr><th>Module</th><th>Record ID</th><th>Deleted by</th><th>Deleted (IST)</th><th>Expires (IST)</th><th>Actions</th></tr></thead><tbody>
<?php foreach($rb80Rows as $rb80Row):?><tr><td><?=h(ucwords(str_replace('_',' ',$rb80Row['module_name'])))?></td><td><?=(int)$rb80Row['record_id']?></td><td><?=(int)$rb80Row['deleted_by']?></td><?php foreach(['deleted_at','expires_at'] as $rb80Date):?><td><?=h((new DateTimeImmutable($rb80Row[$rb80Date],new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y, h:i A'))?></td><?php endforeach;?><td><div class="rb80-actions">
<?php foreach(['restore'=>'Restore','purge'=>'Delete permanently'] as $rb80Action=>$rb80Label):
if(!allowed($rb80Actor,'recycle_bin.'.($rb80Action==='purge'?'delete':'restore')))continue;
if($rb80Action==='restore' && strtotime($rb80Row['expires_at'].' UTC')<=time())continue;
if($rb80Row['module_name']==='video_files' && !allowed($rb80Actor,$rb80Action==='restore'?'videos.update':'videos.delete'))continue;
if($rb80Action==='purge' && in_array($rb80Row['module_name'],['users','video_files'],true))$rb80Label='Discard recovery (retain '.($rb80Row['module_name']==='users'?'account':'video').')';
?><form method="post" action="<?=h($rb80Url)?>" class="<?=$rb80Action==='purge'?'rb75-delete':''?>"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="id" value="<?=(int)$rb80Row['id']?>"><input type="hidden" name="confirmation" value=""><button name="action" value="<?=$rb80Action?>"><?=h($rb80Label)?></button></form><?php endforeach;?></div></td></tr><?php endforeach;?>
<?php if(!$rb80Total):?><tr><td colspan="6">No deleted records found.</td></tr><?php endif;?></tbody></table></div>
<div class="rb80-pages"><?php if($rb80Page>1):?><a href="<?=h($rb80Url.'&'.http_build_query(['q'=>$rb80Q,'page'=>$rb80Page-1]))?>">Previous</a><?php endif;?> Page <?=$rb80Page?> / <?=$rb80Pages?> <?php if($rb80Page<$rb80Pages):?><a href="<?=h($rb80Url.'&'.http_build_query(['q'=>$rb80Q,'page'=>$rb80Page+1]))?>">Next</a><?php endif;?></div></section>
