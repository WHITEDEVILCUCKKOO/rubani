<?php if($r['status']==='ready' && !$r['lifecycle_archived']): ?>
<details class="qe2-panel" data-video="<?= (int)$r['id'] ?>"><summary>Video Qualities</summary><p class="qe2-status" role="status">Loading…</p><div class="qe2-rows"></div><progress max="100" value="0" hidden></progress><?php if(allowed($uid,'videos.update') && $r['lifecycle_active']):?><button type="button" class="qe2-generate" data-csrf="<?=h(csrf())?>">Generate / Regenerate Qualities</button><?php endif;?></details>
<?php endif;?>
