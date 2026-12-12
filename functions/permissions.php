<?php
// Synchronize trusted registry only; never accept permission definitions from HTTP input.
function rb79_sync(): array {
    $registry = require dirname(__DIR__).'/config/permissions.php';
    $wanted = [];
    foreach ($registry as $group => $actions) {
        foreach ($actions as $action) {
            $code = $group.'.'.$action;
            if (!preg_match('/^[a-z][a-z0-9_]*\.[a-z][a-z0-9_]*$/D', $code) || strlen($code)>191) {
                throw new RuntimeException('Invalid permission registry code');
            }
            $wanted[$code] = ucfirst(str_replace(['_', '.'], [' ', ' / '], $code));
        }
    }
    $existing = [];
    $rows = run('SELECT code FROM permissions')->get_result();
    while ($row = $rows->fetch_assoc()) $existing[$row['code']] = true;
    $added = [];
    foreach (array_diff_key($wanted, $existing) as $code => $description) {
        $stmt = run('INSERT INTO permissions(code,description) VALUES(?,?) ON DUPLICATE KEY UPDATE code=code', [$code,$description]);
        if ($stmt->affected_rows === 1) $added[] = $code;
    }
    return ['registered'=>count($wanted),'added'=>$added];
}
