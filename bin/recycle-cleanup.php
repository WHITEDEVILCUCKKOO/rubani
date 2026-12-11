<?php
if(PHP_SAPI!=='cli')exit(1);require dirname(__DIR__).'/bootstrap/app.php';
run("UPDATE crm_recycle_bin SET module_name='users_retired',snapshot='{}' WHERE module_name='users' AND expires_at<=UTC_TIMESTAMP()");
run("UPDATE crm_recycle_bin SET module_name='videos_retired',snapshot='{}' WHERE module_name='video_files' AND expires_at<=UTC_TIMESTAMP()");
$s=run("DELETE FROM crm_recycle_bin WHERE module_name NOT IN ('users','users_retired','video_files','videos_retired') AND expires_at<=UTC_TIMESTAMP()");echo 'Expired snapshots removed: '.$s->affected_rows.PHP_EOL;
