<h1>Contact Messages</h1>
<section class="rb615-inbox" data-can-read="<?= allowed((int)$u['id'],'contacts.update') ? '1' : '0' ?>" data-csrf="<?= h(csrf()) ?>">
<p class="rb615-summary"><strong id="rb615-unread"><?= $unread ?></strong> unread messages</p>
<form method="get" class="rb04-filter"><input type="hidden" name="module" value="contact_messages"><input name="q" placeholder="Search messages" value="<?= h($q) ?>"><select name="status"><?php foreach ([''=>'All messages','new'=>'Unread','read'=>'Read','replied'=>'Replied','closed'=>'Closed'] as $k=>$v): ?><option value="<?= h($k) ?>" <?= $status===$k?'selected':'' ?>><?= h($v) ?></option><?php endforeach ?></select><button>Filter</button><a href="?module=contact_messages">Reset</a></form>
<p id="rb615-error" role="alert" hidden></p>
<div class="rb615-list">
<?php while ($r=$rows->fetch_assoc()): $mid=(int)$r['id']; ?>
<button type="button" class="rb615-message <?= $r['status']==='new'?'rb615-new':'' ?>" data-message="<?= $mid ?>">
<span class="rb615-avatar" aria-hidden="true">✉</span><span class="rb615-text"><strong><?= h($r['name']) ?></strong><span><?= h($r['subject'] ?? 'Contact enquiry') ?></span><small><?= h($r['email'] ?? '') ?></small></span><span class="rb615-state"><i class="rb615-dot" <?= $r['status']==='new'?'':'hidden' ?>></i><span class="rb615-label"><?= h(ucfirst($r['status'])) ?></span></span></button>
<dialog class="rb615-dialog" id="rb615-msg-<?= $mid ?>" aria-labelledby="rb615-title-<?= $mid ?>"><div class="rb615-modal-head"><h2 id="rb615-title-<?= $mid ?>">Message details</h2><button type="button" data-close aria-label="Close">×</button></div><dl><dt>Name</dt><dd><?= h($r['name']) ?></dd><dt>Email</dt><dd><?= h($r['email'] ?? '') ?></dd><dt>Phone</dt><dd><?= h($r['phone'] ?? '') ?></dd><dt>Subject</dt><dd><?= h($r['subject'] ?? 'Contact enquiry') ?></dd></dl><div class="rb615-body"><?= h($r['message']) ?></div><button type="button" data-close>Close</button></dialog>
<?php endwhile; if (!$total): ?><p>No messages found.</p><?php endif ?>
</div><div class="rb04-pagination"><span>Showing <?= $total?$offset+1:0 ?>–<?= min($offset+20,$total) ?> of <?= $total ?></span><?php if ($page>1): ?><a href="<?= h(rb04_page_link($t,$page-1)) ?>">Previous</a><?php endif ?><?php if ($page<$pages): ?><a href="<?= h(rb04_page_link($t,$page+1)) ?>">Next</a><?php endif ?></div></section>
