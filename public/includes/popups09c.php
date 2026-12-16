<?php
foreach(rb06_cms('popups') as $popup):
$c=json_decode((string)$popup['config'],true); if(!is_array($c)) $c=[];
$freq=$c['frequency']??'session'; if(!in_array($freq,['session','daily','always'],true)) $freq='session';
$url=$c['button_url']??''; if(!is_string($url)||!preg_match('~^/(?!/)[a-zA-Z0-9/_?&=.%#-]*$~D',$url)) $url='';
?>
<dialog class="rb09c-popup" data-rb09c-id="<?= (int)$popup['id'] ?>" data-frequency="<?= h($freq) ?>" data-delay="<?= max(0,min(60,(int)($c['delay_seconds']??5))) ?>" aria-label="<?= h($popup['title']) ?>">
<form method="dialog"><button class="rb09c-close" aria-label="Close popup">×</button></form>
<?php if($popup['media_id']): ?><img src="<?= h(rb06_image_url($popup['media_id'])) ?>" alt=""><?php endif; ?>
<h2><?= h($popup['title']) ?></h2><p><?= h($popup['body']??'') ?></p><?php if($url && !empty($c['button_text'])): ?><a class="rb09c-cta" href="<?= h($url) ?>"><?= h((string)$c['button_text']) ?></a><?php endif; ?></dialog>
<?php endforeach; ?>
<script src="/assets/frontend/js/content09c.js" defer></script>
