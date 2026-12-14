<?php
// Read-only permission inventory; does not prove authorization coverage.
if (PHP_SAPI !== 'cli') { http_response_code(403); exit; }
$root = dirname(__DIR__);
$registry = require $root.'/config/permissions.php';
$codes = [];
foreach ($registry as $group=>$verbs) foreach ($verbs as $verb) $codes[$group.'.'.$verb]=true;
echo 'Registry entries: '.count($codes).PHP_EOL;
$unknown=[]; $review=[]; $count=0;
foreach (['public','functions'] as $folder) {
 foreach (new RecursiveIteratorIterator(new RecursiveDirectoryIterator($root.'/'.$folder, FilesystemIterator::SKIP_DOTS)) as $file) {
  if (!$file->isFile() || $file->getExtension()!=='php') continue;
  $path=$file->getPathname(); $rel=substr($path,strlen($root)+1); $src=file_get_contents($path); $count++;
  // Literal permission calls only; dynamic expressions need manual review.
  preg_match_all('~\b(?:require_permission\s*\(\s*|allowed\s*\([^,]+,\s*)[\'\"]([a-z_]+\.[a-z_]+)[\'\"]\s*\)~',$src,$matches);
  foreach ($matches[1] as $code) if (!isset($codes[$code])) $unknown[$code][]=$rel;
  if ($folder==='public' && dirname($path)===$root.'/public' && !preg_match('~\b(current_user|require_permission|allowed|rb71_role)\s*\(~',$src)) $review[]=$rel;
 }
}
echo "PHP files scanned: $count\nLiteral codes absent from registry: ".count($unknown)."\n";
foreach ($unknown as $code=>$paths) echo ' REVIEW '.$code.' : '.implode(', ',array_unique($paths)).PHP_EOL;
echo "Public entry points without recognized inline auth checks (may be intentionally public or use included guards):\n";
foreach ($review as $path) echo ' REVIEW '.$path.PHP_EOL;
echo "\nDatabase registry comparison:\n";
try {
 require $root.'/bootstrap/app.php';
 $rows=run('SELECT code FROM permissions',[])->get_result(); $dbCodes=[];
 while ($r=$rows->fetch_assoc()) $dbCodes[$r['code']]=true;
 foreach (array_diff_key($codes,$dbCodes) as $code=>$_) echo " MISSING IN DB $code\n";
 foreach (array_diff_key($dbCodes,$codes) as $code=>$_) echo " LEGACY/EXTRA $code\n";
 echo 'Missing registry entries in DB: '.count(array_diff_key($codes,$dbCodes)).PHP_EOL;
} catch(Throwable $e) { echo "Database check unavailable: ".get_class($e).PHP_EOL; }
echo "Audit inventory finished. Manual role, ownership, CSRF and direct URL tests still required.\n";
