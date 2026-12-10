<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/frontend.php';
$sections=rb614_sections(); $team=rb614_team(); $banner=$sections['banner']??[]; $logo=rb06_branding('logo');
?>
<!doctype html><html lang="en"><head>
<!-- SEO CODE START -->
<title>About Us | <?= h(rb06_site_name()) ?></title><meta name="description" content="Discover our mission, vision and team."><meta name="robots" content="index, follow">
<!-- SEO CODE END -->
<?php require __DIR__.'/includes/top-links.php'; ?>
<link rel="stylesheet" href="/assets/frontend/css/about-614.css"><script defer src="/assets/frontend/js/about-614.js"></script>
</head><body class="rb06-site"><?php require __DIR__.'/includes/header.php'; ?>
<main class="rb614">
<?php if ($banner): ?><section id="banner" class="rb614-hero">
<?php if (!empty($banner['media_id'])): ?><img class="rb614-back" src="<?= h(rb06_image_url($banner['media_id'])) ?>" alt=""><?php endif ?>
<?php if (!empty($banner['video_id'])): ?><video class="rb614-back" autoplay muted loop playsinline preload="metadata" src="/about-video.php?id=<?= (int)$banner['video_id'] ?>"></video><?php endif ?>
<div class="rb614-hero-content"><small>ABOUT US</small><h1><?= h($banner['title']) ?></h1><p><?= nl2br(h($banner['body']??'')) ?></p></div>
<?php if (!empty($banner['video_id'])): ?><div class="rb614-controls"><button type="button" data-play>Pause</button><button type="button" data-mute>Unmute</button></div><?php endif ?></section><?php else: ?><section id="banner" class="rb614-hero"><div class="rb614-hero-content"><h1>About Us</h1></div></section><?php endif ?>
<?php if (isset($sections['mission']) || isset($sections['vision'])): ?><section class="rb614-wrap rb614-reveal"><div class="rb614-brand"><?php if ($logo): ?><img src="<?= h(rb06_image_url($logo['media_id'])) ?>" alt="<?= h(rb06_site_name()) ?>"><?php endif ?><small>OUR PURPOSE</small><h2>Mission &amp; Vision</h2></div><div class="rb614-grid"><?php foreach (['mission','vision'] as $key): if (!isset($sections[$key])) continue; $r=$sections[$key]; ?><article id="<?= h($key) ?>" class="rb614-card"><span class="rb614-number"><?= $key==='mission'?'01':'02' ?></span><h3><?= h($r['title']) ?></h3><p><?= nl2br(h($r['body']??'')) ?></p></article><?php endforeach ?></div></section><?php endif ?>
<?php $customIndex = 0; foreach ($sections as $key=>$r): if (in_array($key,['banner','mission','vision'],true)) continue; $customIndex++; ?>
<section id="<?= h($key) ?>" class="rb614-wrap rb614-reveal"><article class="rb614-card rb614-custom <?= $customIndex % 2 === 0 ? 'rb614-custom-reverse' : '' ?> <?= !empty($r['media_id'])?'rb614-custom-image':'' ?>"><div><small>ABOUT US</small><h2><?= h($r['title']) ?></h2><p><?= nl2br(h($r['body']??'')) ?></p></div><?php if (!empty($r['media_id'])): ?><img loading="lazy" src="<?= h(rb06_image_url($r['media_id'])) ?>" alt="<?= h($r['title']) ?>"><?php endif ?></article></section>
<?php endforeach ?>
<?php if ($team): ?><section id="team" class="rb614-wrap rb614-reveal"><div class="rb614-brand"><small>OUR PEOPLE</small><h2>Meet Our Team</h2></div><div class="rb614-team"><?php foreach ($team as $r): ?><article class="rb614-card rb614-member"><?php if ($r['media_id']): ?><img loading="lazy" src="<?= h(rb06_image_url($r['media_id'])) ?>" alt="<?= h($r['name']) ?>"><?php endif ?><div><h3><?= h($r['name']) ?></h3><strong><?= h($r['designation']) ?></strong><p><?= nl2br(h($r['introduction']??'')) ?></p><?php if ($r['description']): ?><details><summary>Read more</summary><p><?= nl2br(h($r['description'])) ?></p></details><?php endif ?><?php if ($url=rb06_url($r['social_url']??'')): ?><a href="<?= h($url) ?>" rel="noopener noreferrer">Profile</a><?php endif ?></div></article><?php endforeach ?></div></section><?php endif ?>
</main><?php require __DIR__.'/includes/footer.php'; require __DIR__.'/includes/bottom-links.php'; ?></body></html>
