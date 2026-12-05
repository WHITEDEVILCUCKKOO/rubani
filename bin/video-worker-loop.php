<?php
// Local CLI worker supervisor. Keep this terminal open; Ctrl+C stops it.
if(PHP_SAPI!=='cli')exit;
while(true){$p=proc_open([PHP_BINARY,__DIR__.'/video-worker.php'],[0=>STDIN,1=>STDOUT,2=>STDERR],$pipes);if(!is_resource($p))exit(1);$code=proc_close($p);if($code!==0)fwrite(STDERR,"Worker returned $code; check logs.\n");sleep(5);}
