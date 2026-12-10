<?php
// Shared URL validation for admin and public map rendering.
function rb6152_google_url($value, bool $embed): ?string {
    $url=trim((string)$value); if(!filter_var($url,FILTER_VALIDATE_URL)) return null;
    $p=parse_url($url); if(($p['scheme']??'')!=='https'||isset($p['user'])||isset($p['pass'])||isset($p['port'])) return null;
    $host=strtolower($p['host']??''); $path=$p['path']??'';
    if($embed) return $host==='www.google.com' && $path==='/maps/embed' && !empty($p['query']) ? $url:null;
    return (($host==='maps.app.goo.gl' && $path!=='/') || (in_array($host,['www.google.com','google.com','maps.google.com'],true) && ($path==='/maps'||str_starts_with($path,'/maps/')) && !str_starts_with($path,'/maps/embed'))) ? $url:null;
}
function rb6152_direction(array $o): ?string {
    if(empty($o['show_directions'])) return null;
    return rb6152_google_url($o['direction_url']??'',false);
}
function rb6152_frame_policy(): void {
    foreach(headers_list() as $header) if(stripos($header,'Content-Security-Policy:')===0 && stripos($header,'frame-src')===false) {header(rtrim($header,';').'; frame-src https://www.google.com',true); break;}
}
