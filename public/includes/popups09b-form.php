<?php
$popupConfig = json_decode((string)($record['config'] ?? '{}'), true);
if (!is_array($popupConfig)) $popupConfig = [];
?>
<label>Button text (optional)<input name="popup_button_text" maxlength="100" value="<?= h((string)($popupConfig['button_text'] ?? '')) ?>"></label>
<label>Button URL (internal)<input name="popup_button_url" maxlength="500" placeholder="/courses.php" value="<?= h((string)($popupConfig['button_url'] ?? '')) ?>"></label>
<label>Display delay (seconds)<input type="number" name="popup_delay" min="0" max="60" required value="<?= h((string)($popupConfig['delay_seconds'] ?? 5)) ?>"></label>
<label>Display frequency<select name="popup_frequency"><?php foreach (['session'=>'Once per session','daily'=>'Once per day','always'=>'Every visit'] as $key=>$label): ?><option value="<?= h($key) ?>" <?= ($popupConfig['frequency'] ?? 'session') === $key ? 'selected' : '' ?>><?= h($label) ?></option><?php endforeach ?></select></label>
<p>Display rules are saved here; public website integration is planned for Part 09C.</p>
