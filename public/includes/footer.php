<?php
require_once dirname(__DIR__,2).'/functions/frontend.php';
$rbFName=rb06_site_name(); $rbFLogo=rb06_branding('logo');
?>
<footer class="rb06f"><div class="rb06h-wrap rb06f-grid">
<div><a class="rb06f-brand" href="/"><?php if($rbFLogo): ?><img src="<?= h(rb06_image_url($rbFLogo['media_id'])) ?>" alt="<?= h($rbFName) ?>"><?php else: ?><?= h($rbFName) ?><?php endif; ?></a><p>Learn. Grow. Achieve.</p></div>
<div><h3>Quick links</h3><?php foreach(rb06_navigation('footer') ?: rb06_default_navigation() as $n): $url=rb06_url($n['url']); if($url): ?><a href="<?= h($url) ?>"><?= h($n['label']) ?></a><?php endif; endforeach; ?></div>
<div><h3>Contact us</h3><?php foreach(rb06_contacts() as $c): ?><a href="<?= h(($c['kind']==='phone'?'tel:':'mailto:').$c['value']) ?>"><?= h($c['value']) ?></a><?php endforeach; ?>
<?php foreach(rb06_offices() as $o): ?><p><?= h($o['name']) ?> — <?= h($o['address']) ?></p><?php if($url=rb06_url($o['map_url']??'')): ?><a href="<?= h($url) ?>">View map</a><?php endif; endforeach; ?></div>
<div><h3>Follow us</h3><?php foreach(rb06_social_links() as $s): if($url=rb06_url($s['url'])): ?><a href="<?= h($url) ?>"><?= h($s['platform']) ?></a><?php endif; endforeach; ?><?php foreach(rb06_cms('footer_sections') as $s): ?><h3><?= h($s['title']) ?></h3><p><?= h($s['body']??'') ?></p><?php endforeach; ?></div>
</div><div class="rb06f-bottom">© <?= date('Y') ?> <?= h($rbFName) ?>. All rights reserved.</div></footer>
