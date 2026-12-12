<?php
require_once __DIR__.'/progress77.php';
function rbd5_threshold(int $cid): int { $r=one('SELECT minimum_percent FROM learning_review_settings WHERE course_id IN (0,?) ORDER BY course_id DESC LIMIT 1',[$cid]); return (int)($r['minimum_percent']??80); }
function rbd5_review(int $uid,int $cid): ?array {return one('SELECT rating,body,status FROM reviews WHERE user_id=? AND course_id=?',[$uid,$cid]) ?: null;}
