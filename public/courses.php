<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/frontend.php';
// Validate public filters and use bound parameters for all user values.
function rb691_param($key) { return is_string($_GET[$key] ?? null) ? trim(substr($_GET[$key],0,200)) : ''; }
$q=rb691_param('q'); $category=rb691_param('category'); $sub=rb691_param('subcategory');
$min=rb691_param('min'); $max=rb691_param('max'); $sort=rb691_param('sort');
foreach (['min','max'] as $key) { if (!preg_match('/^\d{1,8}(\.\d{1,2})?$/D', $$key)) $$key=''; }
if ($min!=='' && $max!=='' && (float)$min>(float)$max) { [$min,$max]=[$max,$min]; }
$orders=['latest'=>'c.published_at DESC,c.id DESC','low'=>'c.price_minor ASC,c.id DESC','high'=>'c.price_minor DESC,c.id DESC','popular'=>'popularity DESC,c.id DESC'];
if (!isset($orders[$sort])) $sort='latest';
$categories=rb06_rows('SELECT name,slug FROM categories WHERE active=1 ORDER BY sort_order,id');
$subs=rb06_rows('SELECT s.name,s.slug,ca.slug AS category FROM subcategories s JOIN categories ca ON ca.id=s.category_id WHERE s.active=1 AND ca.active=1 ORDER BY s.sort_order,s.id');
$from=" FROM courses c JOIN categories ca ON ca.id=c.category_id LEFT JOIN subcategories sc ON sc.id=c.subcategory_id LEFT JOIN media_library ml ON ml.id=c.thumbnail_id AND ml.visibility='public' AND ml.mime LIKE 'image/%' WHERE c.status='published' AND ca.active=1 AND (c.subcategory_id IS NULL OR (sc.active=1 AND sc.category_id=c.category_id))";
$args=[];
if ($q!=='') { $from.=' AND (c.title LIKE ? OR c.description LIKE ?)'; $args[]='%'.$q.'%'; $args[]='%'.$q.'%'; }
if ($category!=='') { $from.=' AND ca.slug=?'; $args[]=$category; }
if ($sub!=='') { $from.=' AND sc.slug=?'; $args[]=$sub; }
if ($min!=='') { $from.=" AND c.currency='INR' AND c.price_minor>=?"; $args[]=(int)round((float)$min*100); }
if ($max!=='') { $from.=" AND c.currency='INR' AND c.price_minor<=?"; $args[]=(int)round((float)$max*100); }
$total=(int)rb06_rows('SELECT COUNT(*) AS n'.$from,$args)[0]['n'];
$pages=max(1,(int)ceil($total/20)); $page=max(1,min($pages,(int)rb691_param('page'))); $offset=($page-1)*20;
$sql="SELECT c.title,c.slug,c.description,c.price_minor,c.currency,c.validity_days,ca.name AS category,sc.name AS subcategory,ml.id AS image_id,
(SELECT COUNT(*) FROM course_modules m JOIN course_lectures l ON l.module_id=m.id WHERE m.course_id=c.id AND m.status='published' AND l.status='published') AS lectures,
(SELECT COUNT(DISTINCT e.user_id) FROM enrollments e WHERE e.course_id=c.id AND e.revoked_at IS NULL AND e.starts_at<=UTC_TIMESTAMP() AND (e.ends_at IS NULL OR e.ends_at>UTC_TIMESTAMP())) AS popularity,
(SELECT CASE WHEN COUNT(*)=COUNT(v.duration_ms) THEN SUM(v.duration_ms) ELSE NULL END FROM course_modules m JOIN course_lectures l ON l.module_id=m.id JOIN lecture_videos lv ON lv.lecture_id=l.id JOIN video_files v ON v.id=lv.video_id WHERE m.course_id=c.id AND m.status='published' AND l.status='published' AND lv.published_at IS NOT NULL AND lv.published_at<=UTC_TIMESTAMP() AND lv.retired_at IS NULL AND v.status='ready') AS duration_ms";
$courses=rb06_rows($sql.$from.' ORDER BY '.$orders[$sort].' LIMIT 20 OFFSET '.$offset,$args);
function rb691_page_url($page) { global $q,$category,$sub,$min,$max,$sort; return '/courses.php?'.http_build_query(['q'=>$q,'category'=>$category,'subcategory'=>$sub,'min'=>$min,'max'=>$max,'sort'=>$sort,'page'=>$page]); }
?>
<!DOCTYPE html>
<html lang="en"><head>
<!-- SEO CODE START -->
<title>Explore Courses | <?= h(rb06_site_name()) ?></title>
<meta name="description" content="Explore online courses and learn at your own pace.">
<meta name="robots" content="index, follow">
<!-- SEO CODE END -->
<?php require __DIR__.'/includes/top-links.php'; ?>
<link rel="stylesheet" href="/assets/frontend/css/courses-list.css">
<script src="/assets/frontend/js/courses-list.js" defer></script>
</head><body class="rb06-site">
<?php require __DIR__.'/includes/header.php'; ?>
<main class="rb69-courses">
<section class="rb69-hero"><div class="rb69-wrap"><span>YOUR NEXT STEP</span><h1>Explore our courses</h1><p>Build practical skills and learn at your own pace.</p></div></section>
<section class="rb69-wrap rb69-content">
<button class="rb691-mobile" type="button" aria-controls="rb691-filters" aria-expanded="false">Filters & sorting</button>
<div class="rb691-layout">
<aside id="rb691-filters" class="rb691-sidebar"><form class="rb69-filter" method="get" action="/courses.php">
<h2>Filter courses</h2><button class="rb691-close" type="button">Close filters</button>
<label>Search courses<input name="q" value="<?= h($q) ?>" placeholder="Search by course name"></label>
<label>Category<select name="category"><option value="">All categories</option><?php foreach($categories as $cat): ?><option value="<?= h($cat['slug']) ?>" <?= $category===$cat['slug']?'selected':'' ?>><?= h($cat['name']) ?></option><?php endforeach; ?></select></label>
<label>Subcategory<select name="subcategory"><option value="">All subcategories</option><?php foreach($subs as $item): ?><option data-category="<?= h($item['category']) ?>" value="<?= h($item['slug']) ?>" <?= $sub===$item['slug'] && ($category==='' || $category===$item['category'])?'selected':'' ?>><?= h($item['name']) ?></option><?php endforeach; ?></select></label>
<label>Minimum price (₹)<input type="number" min="0" step="0.01" name="min" value="<?= h($min) ?>" placeholder="0"></label>
<label>Maximum price (₹)<input type="number" min="0" step="0.01" name="max" value="<?= h($max) ?>" placeholder="Any"></label>
<label>Sort by<select name="sort"><?php foreach(['latest'=>'Latest','popular'=>'Popular','low'=>'Price: low to high','high'=>'Price: high to low'] as $key=>$label): ?><option value="<?= h($key) ?>" <?= $sort===$key?'selected':'' ?>><?= h($label) ?></option><?php endforeach; ?></select></label>
<button type="submit">Apply filters</button><a class="rb691-reset" href="/courses.php">Reset filters</a></form></aside>
<div class="rb691-results"><div class="rb691-resultbar"><strong><?= $total ?> course<?= $total===1?'':'s' ?> found</strong><span>Page <?= $page ?> of <?= $pages ?></span></div>
<div class="rb69-grid"><?php foreach($courses as $course): ?><article class="rb69-card"><a class="rb69-image" href="/course-details.php?slug=<?= rawurlencode($course['slug']) ?>"><?php if($course['image_id']): ?><img loading="lazy" src="<?= h(rb06_image_url($course['image_id'])) ?>" alt="<?= h($course['title']) ?>"><?php else: ?><span aria-hidden="true">▶</span><?php endif; ?></a><div class="rb69-body"><small><?= h($course['category']) ?></small><h2><?= h($course['title']) ?></h2><p><?= h(strip_tags($course['description'] ?? '')) ?></p><div class="rb691-facts"><span><?= (int)$course['lectures'] ?> lectures</span><?php if($course['duration_ms']>0): ?><span><?= (int)ceil($course['duration_ms']/60000) ?> min video</span><?php endif; ?></div><div class="rb69-meta"><strong><?= $course['price_minor']==0?'Free':h(($course['currency']==='INR'?'₹':$course['currency'].' ').number_format($course['price_minor']/100,2)) ?></strong><?php if($course['validity_days']): ?><span><?= (int)$course['validity_days'] ?> days access</span><?php endif; ?></div><a class="rb69-btn" href="/course-details.php?slug=<?= rawurlencode($course['slug']) ?>">View Course</a></div></article><?php endforeach; ?></div>
<?php if(!$courses): ?><div class="rb691-empty"><h2>No courses found</h2><p>Try changing your search or filters.</p><a href="/courses.php">Clear filters</a></div><?php endif; ?>
<?php if($pages>1): ?><nav class="rb691-pagination" aria-label="Course pages"><?php if($page>1): ?><a href="<?= h(rb691_page_url($page-1)) ?>">Previous</a><?php endif; ?><?php for($i=max(1,$page-2);$i<=min($pages,$page+2);$i++): ?><a <?= $i===$page?'aria-current="page"':'' ?> href="<?= h(rb691_page_url($i)) ?>"><?= $i ?></a><?php endfor; ?><?php if($page<$pages): ?><a href="<?= h(rb691_page_url($page+1)) ?>">Next</a><?php endif; ?></nav><?php endif; ?></div></div>
</section></main>
<?php require __DIR__.'/includes/footer.php'; ?>
<?php require __DIR__.'/includes/bottom-links.php'; ?>
</body></html>
