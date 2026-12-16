<?php
declare(strict_types=1);

/* =========================================================
   MY RUBANI - PAYMENT DATABASE READINESS CHECK
   Part 08.4.5.4

   Read-only database inspection.
   No inserts, updates or external API calls.
   ========================================================= */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

require_once dirname(__DIR__) . '/bootstrap/app.php';
require_once dirname(__DIR__) . '/config/payment.php';

echo PHP_EOL;
echo "========================================" . PHP_EOL;
echo " MY RUBANI - PAYMENT DATABASE READINESS" . PHP_EOL;
echo "========================================" . PHP_EOL;

try {

    $config = rb81_config();

    // Stop if the environment is not safe for local testing.
    if (
        env('APP_ENV') !== 'local' ||
        $config['mode'] !== 'test' ||
        $config['enabled'] !== false
    ) {
        throw new DomainException(
            'Local environment with disabled payments required.'
        );
    }

    echo "PASS Local test environment" . PHP_EOL;
    echo "PASS Public payments disabled" . PHP_EOL;

    $db = db();

    // Confirm transactional database engines.
    $tables = [
        'users',
        'orders',
        'order_items',
        'payments'
    ];

    foreach ($tables as $table) {

        $result = one(
            "SELECT ENGINE AS engine
             FROM information_schema.TABLES
             WHERE TABLE_SCHEMA = DATABASE()
             AND TABLE_NAME = ?",
            [$table]
        );

        if (
            !$result ||
            strtolower($result['engine'] ?? '') !== 'innodb'
        ) {
            throw new RuntimeException(
                'InnoDB required for table: ' . $table
            );
        }

        echo "PASS InnoDB: " . $table . PHP_EOL;
    }

    // Find eligible pending orders without payment attempts.
    // Do not print personal information or billing details.
    $result = $db->query(
        "SELECT
            o.id,
            o.user_id,
            o.total_minor,
            o.currency
         FROM orders o
         INNER JOIN users u ON u.id = o.user_id
         WHERE o.status = 'pending'
         AND o.currency = 'INR'
         AND o.total_minor >= 100
         AND u.status = 'active'
         AND NOT EXISTS (
             SELECT 1
             FROM payments p
             WHERE p.order_id = o.id
         )
         ORDER BY o.id DESC
         LIMIT 100"
    );

    $eligible = 0;

    while ($order = $result->fetch_assoc()) {

        $userId = (int) $order['user_id'];

        if (
            !rb71_role($userId, 'student') ||
            !allowed($userId, 'student.purchase')
        ) {
            continue;
        }

        $eligible++;
    }

    echo "----------------------------------------" . PHP_EOL;

    echo "Eligible pending orders: "
        . $eligible
        . PHP_EOL;

    // Check how many orders already have payment attempts.
    $attempts = one(
        "SELECT COUNT(*) AS total FROM payments"
    );

    echo "Existing payment attempts: "
        . (int) $attempts['total']
        . PHP_EOL;

    echo "No database records modified." . PHP_EOL;
    echo "No external API calls made." . PHP_EOL;

    echo "Failures: 0" . PHP_EOL;

    echo "PAYMENT DATABASE READINESS CHECK SUCCESSFUL"
        . PHP_EOL;

    exit(0);

} catch (Throwable $e) {

    echo "FAIL Database readiness check stopped."
        . PHP_EOL;

    if ($e instanceof DomainException) {
        echo $e->getMessage() . PHP_EOL;
    }

    echo "Failures: 1" . PHP_EOL;

    exit(1);
}
