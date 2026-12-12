<?php if($p): ?>
<section class="rb77-panel rbD3" id="rbD3" data-course="<?=(int)$cid?>" data-part="<?=(int)$p['id']?>" data-csrf="<?=h(csrf())?>">
<nav class="rbD3-tabs" aria-label="Learning materials"><button type="button" data-tab="overview">Overview</button><button type="button" data-tab="resources">Resources</button><button type="button" data-tab="notes">My Notes</button><button type="button" data-tab="reviews">★ Reviews</button></nav>
<div data-pane="overview"><h3>About this lecture</h3><p><?=h($p['module'])?> / <?=h($p['lecture'])?></p></div>
<div data-pane="resources" hidden><h3>Study materials &amp; Instructor Notes</h3>
<?php require_once dirname(__DIR__,2).'/functions/materials-d4.php'; $materials=rbd4_materials((int)$p['lecture_id']); ?>
<?php if(!$materials): ?><p>No published materials for this lecture yet.</p><?php endif; ?>
<?php foreach($materials as $mat): ?>
<article class="rbD4-card"><strong><?= $mat['kind']==='note'?'📝':'📄' ?> <?=h($mat['title'])?></strong><p><?=nl2br(h($mat['body']??''))?></p>
<?php if($mat['kind']==='note'||rbd4_supported($mat)): ?>
<form method="post" action="/material-download.php"><input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="course" value="<?=(int)$cid?>"><input type="hidden" name="part" value="<?=(int)$p['id']?>"><input type="hidden" name="material" value="<?=(int)$mat['id']?>">
<?php if($mat['allow_preview']):?><button name="mode" value="preview" formtarget="_blank">Preview</button><?php endif;?> <?php if($mat['allow_download']):?><button name="mode" value="download">Download protected copy</button><?php endif;?></form>
<?php else: ?><p>Protected download unavailable for this file format.</p><?php endif; ?></article><?php endforeach; ?></div>
<div data-pane="notes" hidden><h3>My personal notes <small>Private</small></h3><form id="rbD3-form"><input type="hidden" name="id" value="0"><input type="hidden" name="position" value="0"><label>Video timestamp <button type="button" id="rbD3-time">Capture current time</button></label><output id="rbD3-clock">00:00</output><label>Note title<input name="title" maxlength="191" required></label><label>Note<textarea name="body" maxlength="10000" rows="5" required></textarea></label><button type="submit">Save Note</button> <button type="reset">New Note</button></form><p id="rbD3-status" role="status"></p><label>Search notes<input id="rbD3-search" type="search"></label><div id="rbD3-list"></div></div>
<?php require __DIR__.'/review-d5.php'; ?></section><?php endif; ?>
