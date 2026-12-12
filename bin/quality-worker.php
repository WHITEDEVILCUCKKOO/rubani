<?php
if(PHP_SAPI!=='cli')exit(1);
require dirname(__DIR__).'/functions/quality-e2.php';
foreach(glob(qe2root().'/*.json') as $file){$id=(int)basename($file,'.json');if(!$id)continue;$lock=qe2lock($id);if(!$lock)continue;try{$j=qe2read($id);if(!in_array($j['status']??'',['queued','processing'],true))continue;if($j['status']==='processing'){$j['status']='failed';qe2write($id,$j);continue;}$j['status']='processing';qe2write($id,$j);$p=proc_open([PHP_BINARY,__DIR__.'/generate-qualities.php',(string)$id,'--queued'],[0=>STDIN,1=>STDOUT,2=>STDERR],$pipes);$code=is_resource($p)?proc_close($p):1;$j=qe2read($id);$j['status']=$code===0?'ready':'failed';unset($j['progress_file']);qe2write($id,$j);break;}finally{fclose($lock);}}
