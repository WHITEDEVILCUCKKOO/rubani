<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') { http_response_code(403); exit; }
require dirname(__DIR__).'/bootstrap/app.php';
require dirname(__DIR__).'/functions/payments/gateway.php';
// Read-only schema checks against the existing database. No data is printed.
$expected=json_decode('{"orders":["id","user_id","order_no","currency","subtotal_minor","discount_minor","tax_minor","total_minor","status","idempotency_key","created_at","updated_at"],"order_items":["id","order_id","course_id","plan_id","title_snapshot","price_minor","discount_minor","tax_minor","validity_days","created_at","updated_at"],"payments":["id","order_id","provider","merchant_txn_id","gateway_txn_id","amount_minor","currency","status","verified_at","created_at","updated_at"],"payment_settings":["id","provider","enabled","mode","config","created_at","updated_at"],"payment_webhooks":["id","provider","event_key","payment_id","status","payload_redacted","processed_at","created_at","updated_at"],"refunds":["id","payment_id","refund_no","amount_minor","status","reason","requested_by","gateway_ref","created_at","updated_at"],"invoices":["id","order_id","invoice_no","billing_snapshot","issued_at","created_at","updated_at"],"coupons":["id","code","discount_type","discount_value","currency","starts_at","ends_at","usage_limit","per_user_limit","minimum_minor","active","created_at","updated_at","title","description","maximum_minor","show_website","display_title","display_discount","display_code","display_copy","display_description","display_remaining","display_total","display_minimum","display_maximum","display_expiry","display_countdown","display_courses","display_explore","ticket_color"],"coupon_targets":["id","promotion_id","course_id","category_id","plan_id","created_at","updated_at"],"coupon_usage":["id","promotion_id","order_id","user_id","discount_minor","status","created_at","updated_at"],"subscription_plans":["id","name","slug","price_minor","currency","duration_days","active","created_at","updated_at"],"subscription_plan_courses":["id","plan_id","course_id","created_at","updated_at"],"user_subscriptions":["id","user_id","plan_id","order_item_id","starts_at","ends_at","status","auto_renew","gateway_mandate_ref","created_at","updated_at"],"subscription_transactions":["id","subscription_id","payment_id","created_at","updated_at"],"subscription_logs":["id","subscription_id","event","details","created_at","updated_at"],"enrollments":["id","user_id","course_id","order_item_id","subscription_id","source","grant_key","starts_at","ends_at","revoked_at","created_at","updated_at"]}',true,512,JSON_THROW_ON_ERROR);
$unique=json_decode('{"orders":["order_no","idempotency_key"],"payments":["merchant_txn_id","provider,gateway_txn_id"],"payment_settings":["provider"],"payment_webhooks":["provider,event_key"],"refunds":["refund_no"],"invoices":["invoice_no","order_id"],"coupons":["code"],"coupon_usage":["promotion_id,order_id"],"subscription_plans":["slug"],"subscription_plan_courses":["plan_id,course_id"],"subscription_transactions":["subscription_id,payment_id"],"enrollments":["grant_key"]}',true,512,JSON_THROW_ON_ERROR);
$fail=0;
foreach ($expected as $table=>$columns) {
    $r=run('SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=?',[$table])->get_result();
    $actual=array_column($r->fetch_all(MYSQLI_ASSOC),'COLUMN_NAME');
    $missing=array_diff($columns,$actual);
    $engine=one('SELECT ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=?',[$table]);
    $r=run('SELECT GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX SEPARATOR ",") AS cols FROM information_schema.STATISTICS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=? AND NON_UNIQUE=0 GROUP BY INDEX_NAME',[$table])->get_result();
    $missingKeys=array_diff($unique[$table]??[],array_column($r->fetch_all(MYSQLI_ASSOC),'cols'));
    $ok=!$missing && !$missingKeys && ($engine['ENGINE']??'')==='InnoDB';
    echo ($ok?'PASS ':'FAIL ').$table.PHP_EOL;
    if (!$ok) { $fail++; echo ' Missing columns: '.implode(',',$missing).' Missing unique keys: '.implode(';',$missingKeys).PHP_EOL; }
}
try { $c=rb81_config(); if ($c['enabled']) throw new RuntimeException('Keep PAYMENT_ENABLED=false during foundation'); echo "PASS payment disabled\n"; } catch(Throwable $e) { $fail++; echo "FAIL payment configuration\n"; }
echo 'Failures: '.$fail.PHP_EOL;
exit($fail?1:0);
