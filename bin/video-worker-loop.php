<?php
// CLI supervisor: one instance, both queues, no changes to encoding workers.
if (PHP_SAPI !== 'cli') exit(1);
$storage=dirname(__DIR__).'/storage/videos';
if (!is_dir($storage) && !mkdir($storage,0700,true) && !is_dir($storage)) exit(1);
$lock=fopen($storage.'/supervisor.lock','c');
if (!$lock) exit(1);
$acquired=false;
for ($i=0;$i<20;$i++) { if (flock($lock,LOCK_EX|LOCK_NB)) { $acquired=true; break; } usleep(250000); }
if (!$acquired) { fclose($lock); exit(0); }
$workers=['video-worker.php','quality-worker.php'];
foreach ($workers as $worker) if (!is_file(__DIR__.'/'.$worker)) { fwrite(STDERR,"Missing worker: $worker\n"); exit(1); }
while (true) {
    foreach ($workers as $worker) {
        $p=proc_open([PHP_BINARY,__DIR__.'/'.$worker],[0=>STDIN,1=>['file',$storage.'/auto-worker.log','a'],2=>['file',$storage.'/auto-worker.log','a']],$pipes);
        if (!is_resource($p)) { error_log("Cannot start $worker"); continue; }
        $code=proc_close($p);
        if ($code!==0) error_log("$worker returned $code; check auto-worker.log");
    }
    sleep(5);
}
