<?php if (allowed((int)$u['id'],'learning_resources.view') || allowed((int)$u['id'],'instructor_notes.view')): ?>
<details class="rb04-nav-group" open><summary class="rb04-group">Learning Management</summary>
<?php foreach(['resource'=>['learning_resources','Course Resources'],'note'=>['instructor_notes','Instructor Notes']] as $k=>$item): if(!allowed((int)$u['id'],$item[0].'.view')) continue; ?>
<a class="<?= $t===$item[0]?'rb04-active':'' ?>" href="/crm.php?module=<?= h($item[0]) ?>"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M4 4h16v16H4zM8 8h8M8 12h8M8 16h5"/></svg><span><?= h($item[1]) ?></span></a>
<?php endforeach; ?></details><?php endif; ?>
