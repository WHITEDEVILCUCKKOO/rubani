<?php
require_once dirname(__DIR__,2).'/functions/frontend.php';
$rbName=rb06_site_name(); $rbLogo=rb06_branding('logo');
$rbNav=rb06_navigation('header') ?: rb06_default_navigation();
$rbCourses=rb06_menu_courses();
$rbUser=current_user();
$rbDash='/student-login';
?>
<header class="rb06h">
<div class="rb06h-top"><div class="rb06h-wrap rb06h-contacts">
<?php foreach(rb06_contacts() as $c): $phone=$c['kind']==='phone'; ?>
<a href="<?= h(($phone?'tel:':'mailto:').$c['value']) ?>"><span aria-hidden="true"><?= $phone?'☎':'✉' ?></span> <?= h($c['value']) ?></a>
<?php endforeach; ?><a href="/admin-login">Admin Login</a></div></div>
<div class="rb06h-wrap rb06h-main">
<a class="rb06h-brand" href="/" aria-label="<?= h($rbName) ?>"><?php if($rbLogo): ?><img src="<?= h(rb06_image_url($rbLogo['media_id'])) ?>" alt="<?= h($rbName) ?>"><?php else: ?><?= h($rbName) ?><?php endif; ?></a>
<button type="button" class="rb06h-toggle" aria-expanded="false" aria-controls="rb06h-nav">☰ Menu</button>
<nav id="rb06h-nav" class="rb06h-nav" aria-label="Main navigation">
<?php foreach($rbNav as $n): if(!empty($n['parent_id'])) continue; $url=rb06_url($n['url']); if(!$url) continue; ?>
<?php if(strtolower($n['label'])==='courses' || parse_url($url,PHP_URL_PATH)==='/courses.php'): ?>
<details class="rb06h-dropdown"><summary>Courses <span aria-hidden="true">⌄</span></summary><div class="rb06h-panel"><strong>Explore our courses</strong>
<?php foreach($rbCourses as $c): ?><a class="rb06h-course" href="/course-details.php?slug=<?= rawurlencode($c['slug']) ?>">
<?php if($c['thumbnail_id']): ?><img src="<?= h(rb06_image_url($c['thumbnail_id'])) ?>" alt="" loading="lazy"><?php else: ?><span class="rb06h-placeholder" aria-hidden="true">▶</span><?php endif; ?>
<span><b><?= h($c['title']) ?></b><small><?= h($c['category'].($c['subcategory']?' / '.$c['subcategory']:'')) ?></small></span></a><?php endforeach; ?>
<a class="rb06h-all" href="/courses.php">View all courses →</a></div></details>
<?php else: ?><a href="<?= h($url) ?>"><?= h($n['label']) ?></a><?php endif; endforeach; ?>
<a class="rb06h-dashboard" href="<?= h($rbDash) ?>"><?= $rbUser && ($_SESSION['portal']??'')==='student' ? 'Dashboard' : 'Student Login' ?></a></nav></div></header>

<?php require __DIR__.'/announcements09c.php'; ?>
