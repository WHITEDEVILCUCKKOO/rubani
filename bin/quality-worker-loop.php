<?php
if(PHP_SAPI!=='cli')exit(1);
while(true){$p=proc_open([PHP_BINARY,__DIR__.'/video-worker.php'],[0=>STDIN,1=>STDOUT,2=>STDERR],$pipes);if(is_resource($p))proc_close($p);$p=proc_open([PHP_BINARY,__DIR__.'/quality-worker.php'],[0=>STDIN,1=>STDOUT,2=>STDERR],$pipes);if(is_resource($p))proc_close($p);sleep(5);}
