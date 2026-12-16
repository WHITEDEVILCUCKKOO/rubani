<?php
// Validate popup configuration independently of the CRM form.
function rb09b_popup_config(array $old, string $label, string $url, string $delay, string $frequency): string
{
    $label = trim($label); $url = trim($url);
    if (strlen($label) > 100 || strlen($url) > 500 || (($label === '') !== ($url === ''))) throw new DomainException('Enter both button text and URL, or leave both empty.');
    if ($url !== '' && !preg_match('~^/(?!/)[a-zA-Z0-9/_?&=.%#-]*$~D', $url)) throw new DomainException('Use an internal URL such as /courses.php.');
    if (!preg_match('/^[0-9]{1,2}$/D', $delay) || (int)$delay > 60) throw new DomainException('Delay must be 0 to 60 seconds.');
    if (!in_array($frequency, ['session','daily','always'], true)) throw new DomainException('Invalid popup frequency.');
    $config = json_decode((string)($old['config'] ?? '{}'), true);
    if (!is_array($config)) $config = [];
    return json_encode(array_replace($config, ['button_text'=>$label,'button_url'=>$url,'delay_seconds'=>(int)$delay,'frequency'=>$frequency]), JSON_THROW_ON_ERROR);
}
