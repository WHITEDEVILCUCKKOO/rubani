<?php
// Per-session secret; never exposed in the URL. Session logout invalidates it.
function rb77c_token(int $video): string {
    if (empty($_SESSION['rb77c_secret'])) $_SESSION['rb77c_secret']=bin2hex(random_bytes(32));
    return hash_hmac('sha256', (string)$video, $_SESSION['rb77c_secret']);
}
function rb77c_url(int $video): string {
    return '/video-stream.php?video='.$video.'&token='.rb77c_token($video);
}
