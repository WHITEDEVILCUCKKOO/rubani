<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/frontend.php';
// Homepage reads only public, published and currently scheduled content.
$homeName = rb06_site_name();
$banners = rb06_cms('website_banners');
$sections = rb06_cms('homepage_sections');
$reviews = array_filter(rb06_cms('testimonials'), static function($r) { $c=json_decode((string)$r['config'],true); return is_array($c) && ($c['testimonial_home']??false)===true; });
// Permit only the fixed YouTube privacy-enhanced embed host on this page.
foreach(headers_list() as $header) if(stripos($header,'Content-Security-Policy:')===0) { header(str_replace('frame-src \'self\' https://www.google.com;', 'frame-src \'self\' https://www.google.com https://www.youtube-nocookie.com;', $header),true); break; }
$faqs = rb06_cms('faqs');
$categories = rb06_rows('SELECT id,name,slug FROM categories WHERE active=1 ORDER BY sort_order,id LIMIT 12');
$courses = rb06_rows("SELECT c.title,c.slug,c.price_minor,c.currency,c.validity_days,ca.name AS category,ml.id AS image_id FROM courses c JOIN categories ca ON ca.id=c.category_id LEFT JOIN media_library ml ON ml.id=c.thumbnail_id AND ml.visibility='public' WHERE c.status='published' AND ca.active=1 ORDER BY c.published_at DESC,c.id DESC LIMIT 6");
$events = rb06_rows("SELECT title,slug,description,starts_at,mode FROM events WHERE status='published' AND show_home=1 AND ends_at>UTC_TIMESTAMP() ORDER BY starts_at LIMIT 6");
$offers = rb06_rows("SELECT name,description,discount_type,discount_value,currency FROM offers WHERE status IN ('scheduled','active') AND show_home=1 AND starts_at<=UTC_TIMESTAMP() AND ends_at>UTC_TIMESTAMP() ORDER BY priority DESC,id DESC LIMIT 6");
// The first scheduled banner is the hero; remaining banners appear below it.
$hero = $banners[0] ?? ['title'=>'Learn today. Lead tomorrow.','body'=>'Explore courses and build your skills at your own pace.','media_id'=>null];
function rb065_banner_button(array $banner): void {
    $cfg = json_decode((string)($banner['config'] ?? '{}'),true) ?: [];
    $label = $cfg['button_text'] ?? 'Explore Courses';
    $url = rb06_url((string)($cfg['button_url'] ?? '/courses.php'));
    if ($label !== '' && $url) echo '<a class="rb064-btn" href="'.h($url).'">'.h($label).'</a>';
}
function rb064_image($id, string $alt): void {
    if ((int)$id > 0 && one("SELECT id FROM media_library WHERE id=? AND visibility='public' AND mime LIKE 'image/%'",[(int)$id])) {
        echo '<img loading="lazy" src="'.h(rb06_image_url($id)).'" alt="'.h($alt).'">';
    } else { echo '<div class="rb064-placeholder" aria-hidden="true">&#9654;</div>'; }
}
function rb064_money($minor,$currency): string { return ($currency==='INR'?'₹':$currency.' ').number_format((int)$minor/100,2); }
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <!-- SEO CODE START: edit independently for this page -->
    <title><?= h($homeName) ?> | Online Learning</title>
    <meta name="description" content="Explore online courses, events and learning opportunities with <?= h($homeName) ?>.">
    <meta name="robots" content="index, follow">
    <!-- SEO CODE END -->
    <?php require __DIR__.'/includes/top-links.php'; ?>
    <link rel="stylesheet" href="/assets/frontend/css/homepage.css?v=1">
<link rel="stylesheet" href="/assets/frontend/css/hero-slider.css">
<script src="/assets/frontend/js/hero-slider.js" defer></script>
</head>
<body class="rb06-site">
<?php require __DIR__.'/includes/header.php'; ?>
<main class="rb064-home">
<!-- STYLE: homepage-only styles, no global selectors -->

<!-- SECTION: hero slider -->
<section class="rb064-hero rb66-slider" aria-label="Featured banners">
<?php foreach ($banners ?: [$hero] as $i=>$slide): ?>
<div class="rb064-wrap rb064-split rb66-slide" <?= $i ? 'hidden' : '' ?>><div><span class="rb064-tag">Welcome to <?= h($homeName) ?></span><h1><?= h($slide['title']) ?></h1><p><?= h($slide['body'] ?? '') ?></p><?php rb065_banner_button($slide); ?></div><div><?php rb064_image($slide['media_id'], $slide['title']); ?></div></div>
<?php endforeach; ?>
<?php if(count($banners)>1): ?><div class="rb66-controls" hidden><button type="button" data-prev aria-label="Previous banner">‹</button><?php foreach($banners as $i=>$slide): ?><button type="button" data-slide="<?= $i ?>" aria-label="Banner <?= $i+1 ?>">●</button><?php endforeach; ?><button type="button" data-next aria-label="Next banner">›</button><button type="button" data-pause>Pause</button></div><?php endif; ?>
</section>
<!-- SECTION: categories -->
<?php if($categories): ?><section class="rb064-block"><div class="rb064-wrap"><h2>Explore Categories</h2><div class="rb064-grid"><?php foreach($categories as $c): ?><article class="rb064-card rb064-pad rb064-reveal"><h3><?= h($c['name']) ?></h3><a class="rb064-btn" href="/courses.php">Browse Courses</a></article><?php endforeach; ?></div></div></section><?php endif; ?>
<!-- SECTION: latest published courses -->
<section class="rb064-block rb064-soft"><div class="rb064-wrap"><h2>Explore Our Courses</h2><div class="rb064-grid"><?php foreach($courses as $c): ?><article class="rb064-card rb064-reveal"><?php rb064_image($c['image_id'],$c['title']); ?><div class="rb064-pad"><span class="rb064-tag"><?= h($c['category']) ?></span><h3><?= h($c['title']) ?></h3><p class="rb064-price"><?= h((int)$c['price_minor']===0?'Free':rb064_money($c['price_minor'],$c['currency'])) ?></p><?php if($c['validity_days']): ?><p><?= (int)$c['validity_days'] ?> days access</p><?php endif; ?><a class="rb064-btn" href="/course-details.php?slug=<?= h(rawurlencode($c['slug'])) ?>">View Course</a></div></article><?php endforeach; ?></div><?php if(!$courses): ?><p>New courses will be available soon.</p><?php endif; ?><p class="rb064-all-courses"><a class="rb064-btn" href="/courses.php">View All Courses</a></p></div></section>
<!-- SECTION: events and offers -->
<?php if($events): ?><section class="rb064-block"><div class="rb064-wrap"><h2>Upcoming &amp; Current Events</h2><div class="rb064-grid"><?php foreach($events as $e): ?><article class="rb064-card rb064-pad rb064-reveal"><span class="rb064-tag"><?= h($e['mode']) ?></span><h3><?= h($e['title']) ?></h3><p><?= h((new DateTimeImmutable($e['starts_at'],new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'))->format('d M Y, h:i A')) ?> IST</p><a class="rb064-btn" href="/event-details.php?slug=<?= h(rawurlencode($e['slug'])) ?>">Event Details</a></article><?php endforeach; ?></div></div></section><?php endif; ?>
<?php if($offers): ?><section class="rb064-block rb064-soft"><div class="rb064-wrap"><h2>Active Offers</h2><div class="rb064-grid"><?php foreach($offers as $o): ?><article class="rb064-card rb064-pad rb064-reveal"><span class="rb064-tag"><?= h($o['discount_type']==='percent'?number_format($o['discount_value']/100,2).'% off':rb064_money($o['discount_value'],$o['currency']).' off') ?></span><h3><?= h($o['name']) ?></h3><p><?= h($o['description']??'') ?></p><a class="rb064-btn" href="/offers.php">View Offers</a></article><?php endforeach; ?></div></div></section><?php endif; ?>
<!-- SECTION: admin-managed homepage content, including About Us -->
<?php foreach($sections as $s): ?><section class="rb064-block"><div class="rb064-wrap rb064-split rb064-reveal"><div><h2><?= h($s['title']) ?></h2><p><?= h($s['body']??'') ?></p></div><?php if($s['media_id']): ?><div><?php rb064_image($s['media_id'],$s['title']); ?></div><?php endif; ?></div></section><?php endforeach; ?>
<!-- SECTION: testimonials -->
<?php if($reviews): ?><section class="rb064-block rb064-soft"><div class="rb064-wrap"><h2>Student Testimonials</h2><div class="rb09c-reviews" tabindex="0" aria-label="Student testimonials, scroll horizontally"><?php foreach($reviews as $r): $c=json_decode((string)$r['config'],true); $type=$c['testimonial_type']??'text'; ?><article class="rb064-card rb064-pad">
<?php if($r['media_id']): rb064_image($r['media_id'],$r['title']); endif; ?>
<?php if($type==='youtube' && preg_match('/^[A-Za-z0-9_-]{11}$/D',(string)($c['testimonial_youtube_id']??''))): ?><iframe loading="lazy" title="<?= h($r['title']) ?>" src="https://www.youtube-nocookie.com/embed/<?= h($c['testimonial_youtube_id']) ?>" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe><?php elseif($type==='upload'): ?><video controls preload="none" src="/testimonial-video.php?id=<?= (int)$r['id'] ?>"></video><?php endif; ?>
<h3><?= h($r['title']) ?></h3><p><?= h($c['testimonial_designation']??'') ?> <?= h($c['testimonial_course']??'') ?></p><p class="rb09c-rating" aria-label="Rating out of five"><?= str_repeat('★',max(0,min(5,(int)($c['testimonial_rating']??0)))) ?></p><p><?= h($r['body']??'') ?></p></article><?php endforeach; ?></div></div></section><?php endif; ?>
<!-- SECTION: FAQs -->
<?php if($faqs): ?><section class="rb064-block"><div class="rb064-wrap"><h2>Frequently Asked Questions</h2><?php foreach($faqs as $f): ?><details class="rb064-faq"><summary><?= h($f['title']) ?></summary><p><?= h($f['body']??'') ?></p></details><?php endforeach; ?></div></section><?php endif; ?>
<!-- SCRIPT: homepage scroll reveal, with no-JS fallback -->
<script src="/assets/frontend/js/homepage.js?v=1" defer></script>
</main>
<?php require __DIR__.'/includes/footer.php'; ?>
<?php require __DIR__.'/includes/bottom-links.php'; ?>
</body>
</html>
