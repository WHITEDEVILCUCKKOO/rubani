<!-- =========================================
     COMMON FRONTEND TOP LINKS
========================================== -->

<!-- Basic Meta Tags -->
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">


<!-- Dynamic Favicon Start -->

<?php
$rb06Favicon = rb06_branding('favicon');

if (!empty($rb06Favicon['media_id'])):
?>

      <link rel="icon"
            type="<?= h($rb06Favicon['mime']) ?>"
            href="<?= h(rb06_image_url($rb06Favicon['media_id'])) ?>">

<?php endif; ?>

<!-- Dynamic Favicon End -->

<!-- Google Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
      rel="stylesheet">

<!-- Common Frontend CSS -->
<link rel="stylesheet"
      href="/assets/frontend/css/frontend.css">


<link rel="stylesheet"
      href="/assets/frontend/css/header-refresh.css">

<link rel="stylesheet" href="/assets/frontend/css/footer-social.css">

<script src="/assets/frontend/js/header-refresh.js"
      defer></script>

<!-- Add common CSS and CDN links below -->
<link rel="stylesheet" href="/assets/frontend/css/content09c.css">
