<!-- event-details --><?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/frontend.php';
// Select public fields only; never expose private meeting credentials.
$rb612Slug=is_string($_GET['slug']??null)?trim($_GET['slug']):'';
$rb612Select="SELECT e.id,e.category_id,e.title,e.slug,e.description,e.mode,e.starts_at,e.ends_at,e.location,e.organizer,e.speaker,e.capacity,e.price_minor,e.currency,ec.name AS category,(SELECT ei.media_id FROM event_images ei JOIN media_library ml ON ml.id=ei.media_id WHERE ei.event_id=e.id AND ml.visibility='public' AND ml.mime LIKE 'image/%' ORDER BY CASE WHEN ei.slot='cover' THEN 0 ELSE 1 END,ei.sort_order,ei.id LIMIT 1) AS image_id FROM events e LEFT JOIN event_categories ec ON ec.id=e.category_id WHERE e.status='published' AND e.ends_at>=e.starts_at";
$rb612Event=strlen($rb612Slug)<=191 && $rb612Slug!=='' ? one($rb612Select.' AND e.slug=? LIMIT 1',[$rb612Slug]):null;
function rb612_date($v): DateTimeImmutable {return (new DateTimeImmutable($v,new DateTimeZone('UTC')))->setTimezone(new DateTimeZone('Asia/Kolkata'));}
function rb612_price($e): string {return (int)$e['price_minor']===0?'Free':($e['currency']==='INR'?'₹':$e['currency'].' ').number_format($e['price_minor']/100,2);}
if(!$rb612Event){http_response_code(404);}else{
 $rb612Start=rb612_date($rb612Event['starts_at']); $rb612End=rb612_date($rb612Event['ends_at']);
 $rb612Now=time(); $rb612Status=$rb612Now >= $rb612End->getTimestamp()?'Completed':($rb612Now >= $rb612Start->getTimestamp()?'Ongoing':'Upcoming');
 $rb612Related=rb06_rows($rb612Select.' AND e.id<>? AND e.category_id=? AND e.ends_at>UTC_TIMESTAMP() ORDER BY e.starts_at LIMIT 3',[$rb612Event['id'],$rb612Event['category_id']]);
}
?>
<!doctype html><html lang="en"><head>
<!-- SEO CODE START -->
<title><?= h(($rb612Event['title']??'Event not found').' | '.rb06_site_name()) ?></title>
<meta name="description" content="<?= h(mb_substr(strip_tags($rb612Event['description']??'Explore our learning events.'),0,160)) ?>">
<meta name="robots" content="<?= $rb612Event?'index, follow':'noindex, follow' ?>">
<!-- SEO CODE END -->
<?php require __DIR__.'/includes/top-links.php'; ?>
<link rel="stylesheet" href="/assets/frontend/css/event-details.css?v=612">
<script defer src="/assets/frontend/js/event-details.js?v=612"></script>
</head><body class="rb06-site">
<?php require __DIR__.'/includes/header.php'; ?>
<main class="rb612">
<?php if(!$rb612Event): ?><section class="rb612-wrap rb612-panel"><h1>Event not found</h1><a href="/events.php">Browse events</a></section><?php else: ?>
<section class="rb612-hero"><div class="rb612-wrap"><nav aria-label="Breadcrumb"><a href="/">Home</a> / <a href="/events.php">Events</a></nav><div class="rb612-hero-grid"><div><p class="rb612-kicker"><?= h($rb612Event['category']??'Event') ?> · <?= h(ucfirst($rb612Event['mode'])) ?></p><h1><?= h($rb612Event['title']) ?></h1><p><?= h($rb612Start->format('d M Y, g:i A')) ?> IST</p><span class="rb612-badge" data-rb612-status><?= h($rb612Status) ?></span></div><div class="rb612-cover"><?php if($rb612Event['image_id']): ?><img src="<?= h(rb06_image_url($rb612Event['image_id'])) ?>" alt="<?= h($rb612Event['title']) ?>"><?php else: ?><span>LEARN · CONNECT · GROW</span><?php endif; ?></div></div></div></section>
<section class="rb612-wrap rb612-layout" data-rb612-start="<?= $rb612Start->getTimestamp() ?>" data-rb612-end="<?= $rb612End->getTimestamp() ?>" data-rb612-paid="<?= (int)$rb612Event['price_minor']>0?'1':'0' ?>">
<div class="rb612-main"><section class="rb612-panel"><p class="rb612-kicker" data-rb612-clock-label><?= $rb612Status==='Upcoming'?'Event starts in':($rb612Status==='Ongoing'?'Event ends in':'Event completed') ?></p><div class="rb612-clock" <?= $rb612Status==='Completed'?'hidden':'' ?>><?php foreach(['Days','Hours','Minutes','Seconds'] as $rb612Unit): ?><div><strong data-rb612-unit="<?= strtolower($rb612Unit) ?>">00</strong><small><?= $rb612Unit ?></small></div><?php endforeach; ?></div></section>
<section class="rb612-panel"><h2>About this event</h2><p class="rb612-description"><?= nl2br(h($rb612Event['description']?:'More information will be available soon.')) ?></p></section>
<?php if($rb612Event['speaker']||$rb612Event['organizer']): ?><section class="rb612-panel"><h2>Meet your hosts</h2><?php foreach(['speaker'=>'Speaker','organizer'=>'Organizer'] as $rb612Key=>$rb612Label): if($rb612Event[$rb612Key]): ?><div class="rb612-host"><span class="rb612-avatar" aria-hidden="true"><?= h(mb_substr($rb612Event[$rb612Key],0,1)) ?></span><div><small><?= $rb612Label ?></small><strong><?= h($rb612Event[$rb612Key]) ?></strong></div></div><?php endif; endforeach; ?></section><?php endif; ?></div>
<aside class="rb612-panel rb612-book"><p class="rb612-kicker">EVENT REGISTRATION</p><h2><?= h(rb612_price($rb612Event)) ?></h2><button type="button" disabled data-rb612-book><?= $rb612Status==='Upcoming'?((int)$rb612Event['price_minor']>0?'Book Now':'Register Now'):($rb612Status==='Ongoing'?'Event is Live':'Event Ended') ?></button><small>Online registration is not available yet.</small><dl><dt>Starts</dt><dd><?= h($rb612Start->format('d M Y, g:i A')) ?> IST</dd><dt>Ends</dt><dd><?= h($rb612End->format('d M Y, g:i A')) ?> IST</dd><dt>Mode</dt><dd><?= h(ucfirst($rb612Event['mode'])) ?></dd><dt>Location</dt><dd><?= h($rb612Event['location']?:($rb612Event['mode']==='online'?'Online':'To be announced')) ?></dd><?php if($rb612Event['capacity']): ?><dt>Total capacity</dt><dd><?= (int)$rb612Event['capacity'] ?> participants</dd><?php endif; ?></dl><div class="rb612-share"><button type="button" data-rb612-copy>Copy link</button><button type="button" data-rb612-whatsapp>WhatsApp</button></div><small data-rb612-feedback role="status"></small></aside></section>
<?php if($rb612Related): ?><section class="rb612-wrap rb612-related"><h2>Related events</h2><div class="rb612-related-grid"><?php foreach($rb612Related as $rb612Item): ?><a class="rb612-panel" href="/event-details.php?slug=<?= rawurlencode($rb612Item['slug']) ?>"><?php if($rb612Item['image_id']): ?><img loading="lazy" src="<?= h(rb06_image_url($rb612Item['image_id'])) ?>" alt=""><?php endif; ?><small><?= h(rb612_date($rb612Item['starts_at'])->format('d M Y')) ?></small><h3><?= h($rb612Item['title']) ?></h3><strong><?= h(rb612_price($rb612Item)) ?></strong></a><?php endforeach; ?></div></section><?php endif; ?>
<?php endif; ?></main>
<?php require __DIR__.'/includes/footer.php'; require __DIR__.'/includes/bottom-links.php'; ?>
</body></html>
