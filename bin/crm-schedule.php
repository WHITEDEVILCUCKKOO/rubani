<?php
// Run every minute using Task Scheduler or cron. Public queries must also enforce time windows.
if(PHP_SAPI!=='cli'){http_response_code(403);exit;}
require dirname(__DIR__).'/bootstrap/app.php';
run("UPDATE offers SET status='expired' WHERE status IN ('scheduled','active') AND ends_at<=UTC_TIMESTAMP()");
run("UPDATE offers SET status='active' WHERE status='scheduled' AND starts_at<=UTC_TIMESTAMP() AND ends_at>UTC_TIMESTAMP()");
echo "Offer schedule updated\n";
