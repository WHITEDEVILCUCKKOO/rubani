<?php
require_once dirname(__DIR__,2).'/functions/frontend.php';
require_once dirname(__DIR__,2).'/functions/office-maps.php';
$rbFOffices=rb06_rows('SELECT * FROM office_locations WHERE active=1 AND show_footer=1 ORDER BY id');
$rbFName=rb06_site_name(); $rbFLogo=rb06_branding('logo');
$rbFSocialIcons = [
 'facebook' => ['#1877F2', '<path fill="currentColor" d="M14 21v-8h3l.5-3H14V8c0-1 .4-2 2-2h2V3h-3c-3 0-5 2-5 5v2H7v3h3v8z"/>'],
 'instagram' => ['#C13584', '<rect x="3" y="3" width="18" height="18" rx="5" fill="none" stroke="currentColor" stroke-width="2"/><circle cx="12" cy="12" r="4" fill="none" stroke="currentColor" stroke-width="2"/><circle cx="17.5" cy="6.5" r="1.2" fill="currentColor"/>'],
 'youtube' => ['#E00000', '<rect x="2" y="5" width="20" height="14" rx="4" fill="currentColor"/><path d="M10 8.5 16 12l-6 3.5z" fill="#E00000"/>'],
 'linkedin' => ['#0A66C2', '<path fill="currentColor" d="M3 9h4v12H3zM9 9h4v2c1-2 3-2 4-2 4 0 4 3 4 6v6h-4v-6c0-2-1-3-2-3s-2 1-2 3v6H9z"/><circle cx="5" cy="5" r="2" fill="currentColor"/>'],
 'x' => ['#000000', '<path fill="currentColor" d="M3 3h5l5 7 6-7h2l-7 9 7 9h-5l-5-7-6 7H3l7-9zM6 5l11 14h1L7 5z"/>'],
 'default' => ['#526579', '<path d="M10 13a4 4 0 0 0 6 0l4-4a4 4 0 0 0-6-6l-2 2M14 11a4 4 0 0 0-6 0l-4 4a4 4 0 0 0 6 6l2-2" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/>']
];
?>
<footer class="rb06f"><div class="rb06h-wrap rb06f-grid">
<div><a class="rb06f-brand" href="/"><?php if($rbFLogo): ?><img src="<?= h(rb06_image_url($rbFLogo['media_id'])) ?>" alt="<?= h($rbFName) ?>"><?php else: ?><?= h($rbFName) ?><?php endif; ?></a><p>Learn. Grow. Achieve.</p></div>
<div><h3>Quick links</h3><?php foreach(rb06_navigation('footer') ?: rb06_default_navigation() as $n): $url=rb06_url($n['url']); if($url): ?><a href="<?= h($url) ?>"><?= h($n['label']) ?></a><?php endif; endforeach; ?></div>
<div><h3>Contact us</h3><?php foreach(rb06_contacts() as $c): ?><a href="<?= h(($c['kind']==='phone'?'tel:':'mailto:').$c['value']) ?>"><?= h($c['value']) ?></a><?php endforeach; ?>
</div>
<div><h3>Follow us</h3>
<div class="rbFSocial26-list">
<?php foreach(rb06_social_links() as $s):
    $url=rb06_url($s['url']);
    if (!$url || !in_array(strtolower((string)parse_url($url, PHP_URL_SCHEME)), ['http','https'], true)) continue;
    $platform=trim((string)$s['platform']);
    $key=strtolower($platform);
    if (in_array($key,['twitter','x (twitter)','twitter (x)'],true)) $key='x';
    if (!isset($rbFSocialIcons[$key])) $key='default';
?>
<a class="rbFSocial26-icon rbFSocial26-<?= h($key) ?>" href="<?= h($url) ?>" target="_blank" rel="noopener noreferrer" aria-label="<?= h($platform) ?>" title="<?= h($platform) ?>">
<svg viewBox="0 0 24 24" width="22" height="22" aria-hidden="true" focusable="false"><?= $rbFSocialIcons[$key][1] ?></svg>
</a>
<?php endforeach; ?>
</div>
<?php foreach(rb06_cms('footer_sections') as $s): ?><h3><?= h($s['title']) ?></h3><p><?= h($s['body']??'') ?></p><?php endforeach; ?></div>
</div><?php if($rbFOffices): ?><div class="rb06h-wrap rb6152-footer-grid"><?php foreach($rbFOffices as $o): ?><section><h3><?= h($o['name']) ?></h3><?php if($embed=rb6152_google_url($o['map_url']??'',true)): ?><iframe class="rb6152-footer-map" title="<?= h($o['name']) ?> map" loading="lazy" src="<?= h($embed) ?>" referrerpolicy="strict-origin-when-cross-origin"></iframe><?php endif ?><?php if($o['show_address']): ?><p><?= nl2br(h($o['address'])) ?></p><?php endif ?><?php if($url=rb6152_direction($o)): ?><a href="<?= h($url) ?>" target="_blank" rel="noopener noreferrer">Get directions →</a><?php endif ?></section><?php endforeach ?></div><?php endif ?><div class="rb06f-bottom">© <?= date('Y') ?> <?= h($rbFName) ?>. All rights reserved.</div></footer>
