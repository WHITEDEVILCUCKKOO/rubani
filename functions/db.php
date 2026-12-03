<?php
// Shared prepared statement helpers. Never interpolate user input into SQL.
function db(): mysqli {static $db; if (!$db) {mysqli_report(MYSQLI_REPORT_ERROR|MYSQLI_REPORT_STRICT); $db=new mysqli(env('DB_HOST'),env('DB_USERNAME'),env('DB_PASSWORD'),env('DB_DATABASE'),(int)env('DB_PORT','3306')); $db->set_charset('utf8mb4'); $db->query("SET time_zone='+00:00'");} return $db;}
function run(string $sql,array $args=[]): mysqli_stmt {$s=db()->prepare($sql); $s->execute($args); return $s;}
function one(string $sql,array $args=[]): ?array {return run($sql,$args)->get_result()->fetch_assoc() ?: null;}
function setting(string $key,int $fallback): int {$r=one('SELECT setting_value FROM system_settings WHERE setting_key=?',[$key]); return $r ? (int)json_decode($r['setting_value'],true) : $fallback;}
