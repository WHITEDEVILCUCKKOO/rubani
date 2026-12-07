<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/frontend.php';
$rb613Offers=rb613_offers(); $rb613Coupons=rb613_coupons();
function rb613_discount(array $r): string { return ($r['discount_type']==='fixed'?'₹':'').rtrim(rtrim(number_format($r['discount_value']/100,2,'.',''),'0'),'.').($r['discount_type']==='percent'?'%':''); }
?>
<!doctype html><html lang="en"><head>
<title>Offers &amp; Promo Codes | <?= h(rb06_site_name()) ?></title><meta name="description" content="Explore learning offers and promo codes."><meta name="robots" content="index, follow">
<?php require __DIR__.'/includes/top-links.php'; ?>
<link rel="stylesheet" href="/assets/frontend/css/offers-613.css?v=6131"><script defer src="/assets/frontend/js/offers-613.js?v=6131"></script></head><body class="rb06-site">
<?php require __DIR__.'/includes/header.php'; ?>
<main class="rb613"><section class="rb613-hero"><div><small>LEARN MORE · SAVE MORE</small><h1>Offers &amp; Promo Codes</h1><p>Discover savings on your next learning journey.</p></div></section>
<section class="rb613-wrap"><h2>Latest offers</h2><div class="rb613-grid"><?php foreach($rb613Offers as $r): ?><article class="rb613-offer"><small>LEARNING OFFER</small><h3><?= h(rb613_discount($r)) ?> OFF</h3><h4><?= h($r['name']) ?></h4><p><?= h($r['description']??'') ?></p><a href="/courses.php">Explore courses →</a></article><?php endforeach ?></div><?php if(!$rb613Offers): ?><p>No active offers right now.</p><?php endif ?>
<h2>Promo codes</h2><div class="rb613-grid"><?php foreach($rb613Coupons as $r): ?><?php $color=in_array($r['ticket_color'],['orange','cyan','pink','purple','green','blue'],true)?$r['ticket_color']:'purple'; ?>
<article class="rb613-ticket rb613-color-<?= h($color) ?>"><div class="rb613-ticket-head"><div class="rb613-ticket-main">
<?php if($r['display_title']): ?><small><?= h($r['title']) ?></small><?php endif ?>
<?php if($r['display_discount']): ?><h3><?= h(rb613_discount($r)) ?> OFF</h3><?php endif ?>
<?php if($r['display_code']): ?><strong class="rb613-ticket-code"><?= h($r['code']) ?></strong><?php endif ?>
</div><?php if($r['display_copy'] && $r['display_code']): ?><div class="rb613-stub"><button type="button" data-code="<?= h($r['code']) ?>">Copy<br>Code</button><span role="status" class="rb613-message"></span></div><?php endif ?></div>
<?php if($r['display_description'] || $r['display_remaining'] || $r['display_total'] || $r['display_minimum'] || $r['display_maximum'] || $r['display_expiry'] || $r['display_countdown'] || $r['display_courses'] || $r['display_explore']): ?><div class="rb613-ticket-body">
<?php if($r['display_description']): ?><p><?= h($r['description']??'') ?></p><?php endif ?>
<?php if($r['display_remaining']): ?><p>Available: <?= $r['usage_limit']===null?'Unlimited':max(0,(int)$r['usage_limit']-(int)$r['used_count']) ?></p><?php endif ?>
<?php if($r['display_total']): ?><p>Total stock: <?= $r['usage_limit']===null?'Unlimited':(int)$r['usage_limit'] ?></p><?php endif ?>
<?php if($r['display_minimum']): ?><p>Minimum purchase ₹<?= number_format($r['minimum_minor']/100,2) ?></p><?php endif ?>
<?php if($r['display_maximum'] && $r['maximum_minor']!==null): ?><p>Maximum discount ₹<?= number_format($r['maximum_minor']/100,2) ?></p><?php endif ?>
<?php if($r['ends_at'] && ($r['display_expiry'] || $r['display_countdown'])): $expiry=new DateTimeImmutable($r['ends_at'],new DateTimeZone('UTC')); ?><?php if($r['display_expiry']): ?><p>Expires <?= h($expiry->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y, g:i A')) ?> IST</p><?php endif ?><?php if($r['display_countdown']): ?><p data-rb613-expiry="<?= $expiry->getTimestamp() ?>"></p><?php endif ?><?php endif ?>
<?php if($r['display_courses']): $targets=rb06_rows('SELECT course_id FROM coupon_targets WHERE promotion_id=?',[(int)$r['id']]); ?><p><?= $targets?'Selected eligible purchases only':'All eligible courses' ?></p><?php endif ?>
<?php if($r['display_explore']): ?><a href="/courses.php">Explore courses →</a><?php endif ?></div><?php endif ?></article><?php endforeach ?></div><?php if(!$rb613Coupons): ?><p>No public promo codes available right now.</p><?php endif ?><p>Discount redemption will be available after checkout integration.</p></section></main>
<?php require __DIR__.'/includes/footer.php'; require __DIR__.'/includes/bottom-links.php'; ?></body></html>
