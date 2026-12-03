
<?php

/**
 * =====================================================
 * MY RUBANI PROJECT
 * Database Connection & Installation Check
 * =====================================================
 *
 * File: bin/check-db.php
 * Run: php bin/check-db.php
 *
 * This file checks:
 * 1. Composer dependencies
 * 2. ENV configuration
 * 3. Database connection
 * 4. Database version
 * 5. Total database tables
 * 6. Default roles
 * 7. Default permissions
 *
 * This script does not modify database records.
 */

// Allow execution from terminal only.
if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit('Access denied.');
}

// Project root directory.
$rootPath = dirname(__DIR__);

// Composer autoload file.
$autoloadPath = $rootPath . '/vendor/autoload.php';

// Check Composer installation.
if (!is_file($autoloadPath)) {
    echo "[ERROR] Composer dependencies not found.\n";
    echo "Please run: composer install\n";
    exit(1);
}

// Load Composer dependencies.
require_once $autoloadPath;

// Display script heading.
echo "\n";
echo "========================================\n";
echo " MY RUBANI - DATABASE CHECK\n";
echo "========================================\n\n";

$conn = null;

try {

    // Check whether the .env file exists.
    if (!is_file($rootPath . '/.env')) {
        throw new RuntimeException(
            '.env file not found.'
        );
    }

    // Load environment configuration.
    $dotenv = Dotenv\Dotenv::createImmutable($rootPath);
    $dotenv->load();

    echo "[SUCCESS] ENV configuration loaded.\n";

    // Check MySQLi extension.
    if (!extension_loaded('mysqli')) {
        throw new RuntimeException(
            'MySQLi extension is not enabled.'
        );
    }

    echo "[SUCCESS] MySQLi extension available.\n";

    // Enable MySQLi exception reporting.
    mysqli_report(
        MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT
    );

    // Read database configuration from .env.
    $host = $_ENV['DB_HOST'] ?? '127.0.0.1';
    $port = (int) ($_ENV['DB_PORT'] ?? 3306);
    $name = $_ENV['DB_DATABASE'] ?? 'my_rubani_db';
    $user = $_ENV['DB_USERNAME'] ?? 'root';
    $pass = $_ENV['DB_PASSWORD'] ?? '';

    // Establish database connection.
    $conn = new mysqli(
        $host,
        $user,
        $pass,
        $name,
        $port
    );

    // Set database character encoding.
    $conn->set_charset('utf8mb4');

    echo "[SUCCESS] Database connected.\n\n";

    // Display connection information.
    echo "----------------------------------------\n";
    echo " DATABASE INFORMATION\n";
    echo "----------------------------------------\n";

    echo "Host       : {$host}\n";
    echo "Port       : {$port}\n";
    echo "Database   : {$name}\n";
    echo "Username   : {$user}\n";
    echo "DB Version : {$conn->server_info}\n";
    echo "PHP Version: " . PHP_VERSION . "\n\n";

    // Count database tables.
    $result = $conn->query("
        SELECT COUNT(*) AS total
        FROM information_schema.TABLES
        WHERE TABLE_SCHEMA = DATABASE()
        AND TABLE_TYPE = 'BASE TABLE'
    ");

    $tables = (int) $result->fetch_assoc()['total'];

    // Count database roles.
    $result = $conn->query("
        SELECT COUNT(*) AS total
        FROM roles
    ");

    $roles = (int) $result->fetch_assoc()['total'];

    // Count database permissions.
    $result = $conn->query("
        SELECT COUNT(*) AS total
        FROM permissions
    ");

    $permissions = (int) $result->fetch_assoc()['total'];

    // Display database installation information.
    echo "----------------------------------------\n";
    echo " DATABASE INSTALLATION CHECK\n";
    echo "----------------------------------------\n";

    echo "Total tables      : {$tables}\n";
    echo "Total roles       : {$roles}\n";
    echo "Total permissions : {$permissions}\n\n";

    // Expected database counts from Part 01.
    $expectedTables = 111;
    $expectedRoles = 4;
    $expectedPermissions = 151;

    // Verify total tables.
    if ($tables === $expectedTables) {
        echo "[PASS] Database tables verified.\n";
    } else {
        echo "[WARNING] Expected {$expectedTables} tables.\n";
    }

    // Verify total roles.
    if ($roles === $expectedRoles) {
        echo "[PASS] Default roles verified.\n";
    } else {
        echo "[WARNING] Expected {$expectedRoles} roles.\n";
    }

    // Verify total permissions.
    if ($permissions === $expectedPermissions) {
        echo "[PASS] Default permissions verified.\n";
    } else {
        echo "[WARNING] Expected {$expectedPermissions} permissions.\n";
    }

    // Check final installation status.
    $installationValid = (
        $tables === $expectedTables &&
        $roles === $expectedRoles &&
        $permissions === $expectedPermissions
    );

    echo "\n========================================\n";

    if ($installationValid) {

        echo " [SUCCESS] DATABASE CHECK COMPLETED\n";
        echo " Database connection and counts are valid.\n";

    } else {

        echo " [WARNING] DATABASE CHECK COMPLETED\n";
        echo " Database counts require verification.\n";

    }

    echo "========================================\n\n";

    // Close database connection.
    $conn->close();

    exit($installationValid ? 0 : 1);

} catch (Throwable $e) {

    echo "\n========================================\n";
    echo " [ERROR] DATABASE CHECK FAILED\n";
    echo "========================================\n\n";

    echo "Reason: " . $e->getMessage() . "\n\n";

    echo "Please check:\n";
    echo "1. MySQL is running in XAMPP.\n";
    echo "2. Database port is correct.\n";
    echo "3. Database name is correct.\n";
    echo "4. Database username and password.\n";
    echo "5. SQL file has been imported.\n\n";

    exit(1);
}
