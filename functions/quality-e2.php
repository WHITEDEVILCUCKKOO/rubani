<?php
// Private filesystem queue; one job per video. All writes protected by a per-job lock.
function qe2root(): string { $p=dirname(__DIR__).'/storage/quality-jobs'; if(!is_dir($p)&&!mkdir($p,0700,true)&&!is_dir($p))throw new RuntimeException('Queue unavailable'); return $p; }
function qe2read(int $id): array {return json_decode((string)@file_get_contents(qe2root().'/'.$id.'.json'),true)?:[];}
function qe2write(int $id,array $j): void {$p=qe2root().'/'.$id.'.json'; $tmp=$p.'.tmp'; if(file_put_contents($tmp,json_encode($j),LOCK_EX)===false||!rename($tmp,$p))throw new RuntimeException('Queue write failed');}
function qe2lock(int $id){$f=fopen(qe2root().'/'.$id.'.lock','c');if(!$f||!flock($f,LOCK_EX|LOCK_NB))return false;return $f;}
