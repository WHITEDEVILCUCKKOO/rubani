<?php
// Best-effort Windows background launch. Never turn a committed upload into a failed response.
function rbAutoWorker(): void {
    try {
        if (PHP_OS_FAMILY !== 'Windows') return; // Production needs its own service/cron.
        $root = dirname(__DIR__);
        $storage = $root.'/storage/videos';
        if (!is_dir($storage) && !mkdir($storage,0700,true) && !is_dir($storage)) throw new RuntimeException('Worker storage unavailable');
        $lock = fopen($storage.'/supervisor.lock','c');
        if (!$lock) throw new RuntimeException('Supervisor lock unavailable');
        if (!flock($lock,LOCK_EX|LOCK_NB)) { fclose($lock); return; }
        // The CLI supervisor takes this same lock for its lifetime.
        try {
            $ini = php_ini_loaded_file();
            $candidates = [$ini ? dirname($ini).'/php.exe' : '', PHP_BINDIR.'/php.exe'];
            $php = null;
            foreach ($candidates as $candidate) if ($candidate && is_file($candidate)) { $php = $candidate; break; }
            if (!$php) throw new RuntimeException('PHP CLI executable not found');
            $script = $root.'/bin/video-worker-loop.php';
            if (!is_file($script)) throw new RuntimeException('Supervisor missing');
            $ps = (getenv('SystemRoot') ?: 'C:\\Windows').'/System32/WindowsPowerShell/v1.0/powershell.exe';
            if (!is_file($ps)) throw new RuntimeException('Windows PowerShell unavailable');
            $quote = static fn(string $s): string => "'".str_replace("'","''",$s)."'";
            $command = '$ErrorActionPreference = "Stop"; Start-Process -FilePath '.$quote($php).' -ArgumentList '.$quote('"'.$script.'"').' -WorkingDirectory '.$quote($root).' -WindowStyle Hidden';
            $encoded = base64_encode(mb_convert_encoding($command,'UTF-16LE','UTF-8'));
            // No browser-supplied values are used in the process command.
            $p = proc_open([$ps,'-NoProfile','-NonInteractive','-EncodedCommand',$encoded], [0=>['file','NUL','r'],1=>['file',$storage.'/auto-worker.log','a'],2=>['file',$storage.'/auto-worker.log','a']],$pipes,$root);
            if (!is_resource($p) || proc_close($p)!==0) throw new RuntimeException('Background launch failed; see auto-worker.log');
        } finally { flock($lock,LOCK_UN); fclose($lock); }
    } catch (Throwable $e) { error_log('Automatic video worker: '.$e->getMessage()); }
}
