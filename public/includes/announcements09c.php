<?php
require_once dirname(__DIR__,2).'/functions/frontend.php';
$rb09cNotices=rb06_cms('announcements');
if ($rb09cNotices): ?>
<section class="rb09c-notices" aria-label="Announcements"><strong>Announcements</strong><?php foreach($rb09cNotices as $notice): ?><details><summary><?= h($notice['title']) ?></summary><p><?= h($notice['body']??'') ?></p></details><?php endforeach; ?></section>
<?php endif; ?>
