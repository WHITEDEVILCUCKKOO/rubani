<?php
if(PHP_SAPI!=='cli')exit(1);require dirname(__DIR__).'/bootstrap/app.php';
db()->begin_transaction();try{
run("UPDATE crm_recycle_bin SET module_name='users_retired',snapshot='{}' WHERE module_name='users' AND expires_at<=UTC_TIMESTAMP()");
run("UPDATE crm_recycle_bin SET module_name='videos_retired',snapshot='{}' WHERE module_name='video_files' AND expires_at<=UTC_TIMESTAMP()");
$s=run("DELETE FROM crm_recycle_bin WHERE expires_at<=UTC_TIMESTAMP() AND module_name NOT IN ('users_retired','videos_retired')");db()->commit();echo 'Expired ordinary snapshots removed: '.$s->affected_rows.PHP_EOL;
}catch(Throwable $e){db()->rollback();throw $e;}
