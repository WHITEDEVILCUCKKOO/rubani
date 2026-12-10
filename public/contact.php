<?php
require_once dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/frontend.php';
// Validate and save enquiries before rendering; redirect after successful POST.
$error=''; $values=[];
if ($_SERVER['REQUEST_METHOD']==='POST') {
    post_guard();
    try {
        limit('contact_form', $_SERVER['REMOTE_ADDR']??'unknown', 5, 600);
        foreach (['name','email','phone','subject','message'] as $k) $values[$k]=trim(field($k));
        if (field('website')!=='') throw new DomainException('Unable to submit.');
        if (strlen($values['name'])<2 || strlen($values['name'])>191 || !filter_var($values['email'],FILTER_VALIDATE_EMAIL) || strlen($values['email'])>191 || !preg_match('/^\+?[0-9 ()-]{7,20}$/D',$values['phone']) || strlen($values['subject'])<2 || strlen($values['subject'])>191 || strlen($values['message'])<10 || strlen($values['message'])>5000) throw new DomainException('Please enter valid contact details and a message of 10–5000 characters.');
        run('INSERT INTO contact_messages(name,email,phone,subject,message,status) VALUES(?,?,?,?,?,?)',[$values['name'],$values['email'],$values['phone'],$values['subject'],$values['message'],'new']);
        $_SESSION['rb615_success']=true; header('Location: /contact.php#contact-form',true,303); exit;
    } catch (DomainException $e) { $error=$e->getMessage(); } catch (Throwable $e) { error_log('Contact submission failed: '.$e->getMessage()); $error='Unable to submit right now. Please try again later.'; }
}
$success=!empty($_SESSION['rb615_success']); unset($_SESSION['rb615_success']);
$contacts=rb06_contacts(); $social=rb06_social_links();
require_once dirname(__DIR__).'/functions/office-maps.php';
$offices=rb06_rows('SELECT * FROM office_locations WHERE active=1 AND show_contact=1 ORDER BY id');
$office=$offices[0]??[]; $banner=[];
foreach(rb06_cms('website_pages') as $page) if($page['slug']==='contact') {$banner=$page;break;}
$wa=preg_replace('/\D/','',(string)($office['whatsapp']??'')); if(strlen($wa)===10) $wa='91'.$wa;
rb6152_frame_policy();
?>
<!doctype html><html lang="en"><head>
<!-- SEO CODE START -->
<title>Contact Us | <?= h(rb06_site_name()) ?></title><meta name="description" content="Contact our team for course enquiries and student support."><meta name="robots" content="index, follow">
<!-- SEO CODE END -->
<?php require __DIR__.'/includes/top-links.php'; ?>
<link rel="stylesheet" href="/assets/frontend/css/contact-615.css"><script defer src="/assets/frontend/js/contact-615.js"></script>
</head><body class="rb06-site"><?php require __DIR__.'/includes/header.php'; ?>
<main class="rb615">
<section class="rb615-hero"><div class="rb615-wrap"><small>WE ARE HERE TO HELP</small><h1><?= h($banner['title']??'Let’s Get in Touch') ?></h1><p><?= h($banner['body']??'Have questions about our courses? We would love to hear from you.') ?></p></div></section>
<section class="rb615-wrap rb615-cards" aria-label="Contact details">
<?php foreach(['phone'=>'Call Us','email'=>'Email Us'] as $kind=>$label): ?><article class="rb615-card rb615-reveal"><span class="rb615-icon" aria-hidden="true"><?= $kind==='phone'?'☎':'✉' ?></span><h2><?= h($label) ?></h2><?php $found=false; foreach($contacts as $c): if($c['kind']!==$kind) continue; $v=$c['value']; if($kind==='email'&&!filter_var($v,FILTER_VALIDATE_EMAIL))continue; if($kind==='phone'&&!preg_match('/^\+?[0-9 ()-]{7,20}$/D',$v))continue; $found=true; ?><a href="<?= h(($kind==='phone'?'tel:':'mailto:').$v) ?>"><?= h($v) ?></a><?php endforeach; if(!$found): ?><p>Details coming soon.</p><?php endif ?></article><?php endforeach ?>
<article class="rb615-card rb615-reveal"><span class="rb615-icon" aria-hidden="true">⌖</span><h2>Visit Us</h2><p><?= nl2br(h(!empty($office['show_address']) ? $office['address'] : 'Office details available on request.')) ?></p><?php if($map=rb6152_direction($office)): ?><a href="<?= h($map) ?>" target="_blank" rel="noopener noreferrer">Get directions →</a><?php endif ?></article></section>
<section class="rb615-wrap rb615-split rb615-reveal" id="contact-form"><aside><small>CONNECT WITH US</small><h2>Contact Information</h2><p>Our team is here to help with course enquiries and student support.</p><?php if(!empty($office['business_hours'])): ?><h3>Business Hours</h3><p><?= h($office['business_hours']) ?></p><?php endif ?><?php if(strlen($wa)>=8&&strlen($wa)<=15): ?><a class="rb615-btn" href="https://wa.me/<?= h($wa) ?>" target="_blank" rel="noopener noreferrer">WhatsApp Us →</a><?php endif ?><?php if($social): ?><h3>Follow Us</h3><div class="rb615-social"><?php foreach($social as $s): if($url=rb06_url($s['url'])): ?><a href="<?= h($url) ?>" target="_blank" rel="noopener noreferrer"><?= h(ucfirst($s['platform'])) ?></a><?php endif; endforeach ?></div><?php endif ?></aside>
<div class="rb615-form"><h2>Send a Message</h2><p>Fill in the details below.</p><?php if($success): ?><p class="rb615-success" role="status">Thank you! Your enquiry has been received.</p><?php endif ?><?php if($error): ?><p class="rb615-error" role="alert"><?= h($error) ?></p><?php endif ?>
<form method="post" action="/contact.php#contact-form"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><div class="rb615-trap" aria-hidden="true"><label>Website<input name="website" tabindex="-1" autocomplete="off"></label></div><div class="rb615-fields">
<?php foreach(['name'=>['Full Name','text',191],'phone'=>['Phone Number','tel',20],'email'=>['Email Address','email',191],'subject'=>['Subject','text',191]] as $k=>$f): ?><label><?= h($f[0]) ?><input required name="<?= h($k) ?>" type="<?= h($f[1]) ?>" maxlength="<?= $f[2] ?>" value="<?= h($values[$k]??'') ?>"></label><?php endforeach ?></div><label>Message<textarea name="message" required minlength="10" maxlength="5000" rows="5"><?= h($values['message']??'') ?></textarea></label><button class="rb615-btn" type="submit">Send Message →</button></form></div></section>
<?php if($offices): ?><section class="rb615-wrap rb615-locations rb615-reveal"><small>OUR LOCATIONS</small><h2>Find Our Office</h2><div class="rb6152-grid"><?php foreach($offices as $o): ?><article class="rb6152-location"><?php if($embed=rb6152_google_url($o['map_url']??'',true)): ?><iframe class="rb6152-map" title="<?= h($o['name']) ?> map" loading="lazy" referrerpolicy="strict-origin-when-cross-origin" src="<?= h($embed) ?>" allowfullscreen></iframe><?php endif ?><div class="rb6152-info"><small>OFFICE LOCATION</small><h3><?= h($o['name']) ?></h3><?php if($o['show_address']): ?><p><?= nl2br(h($o['address'])) ?></p><?php endif ?><?php if(!empty($o['business_hours'])): ?><p><?= h($o['business_hours']) ?></p><?php endif ?><?php if($map=rb6152_direction($o)): ?><a class="rb615-btn" href="<?= h($map) ?>" target="_blank" rel="noopener noreferrer">Get directions →</a><?php endif ?></div></article><?php endforeach ?></div></section><?php endif ?>
</main><?php require __DIR__.'/includes/footer.php'; require __DIR__.'/includes/bottom-links.php'; ?></body></html>
