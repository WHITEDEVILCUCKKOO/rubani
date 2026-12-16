<?php

require_once dirname(__DIR__) . '/bootstrap/app.php';

$tables = [
    'orders',
    'order_items',
    'payments',
    'payment_order_billing',
    'payment_saved_billing',
    'payment_webhooks',
    'coupon_usage'
];

foreach ($tables as $table) {

    echo PHP_EOL;
    echo "====================================" . PHP_EOL;
    echo "TABLE: " . $table . PHP_EOL;
    echo "====================================" . PHP_EOL;

    try {

        $result = db()->query(
            "SHOW CREATE TABLE `" . $table . "`"
        );

        $row = $result->fetch_assoc();

        echo $row['Create Table'] . PHP_EOL;

    } catch (Throwable $e) {

        echo "FAIL: " . $e->getMessage() . PHP_EOL;

    }
}
