<?php
// Serialize lease acquisition per student using the existing user row.
function rb78c_lease(array $u, string $key, bool $release=false): bool {
    if (!preg_match('/^[a-f0-9]{64}$/D', $key)) return false;
    $uid=(int)$u['id']; $sid=(int)$u['sid'];
    db()->begin_transaction();
    try {
        $account=one('SELECT status FROM users WHERE id=? FOR UPDATE',[$uid]);
        $session=one('SELECT id FROM user_sessions WHERE id=? AND user_id=? AND revoked_at IS NULL AND expires_at>UTC_TIMESTAMP()',[$sid,$uid]);
        if (!$account || $account['status']!=='active' || !$session) { db()->rollback(); return false; }
        $lock=one('SELECT *, expires_at>UTC_TIMESTAMP() AS live FROM student_playback_locks WHERE user_id=?',[$uid]);
        $own=$lock && (int)$lock['session_id']===$sid && hash_equals($lock['player_key'],$key);
        if ($release) {
            if ($own) run('DELETE FROM student_playback_locks WHERE user_id=?',[$uid]);
            db()->commit(); return true;
        }
        if ($lock && $lock['live'] && !$own && one('SELECT id FROM user_sessions WHERE id=? AND user_id=? AND revoked_at IS NULL AND expires_at>UTC_TIMESTAMP()',[$lock['session_id'],$uid])) { db()->commit(); return false; }
        run('INSERT INTO student_playback_locks(user_id,session_id,player_key,expires_at) VALUES(?,?,?,DATE_ADD(UTC_TIMESTAMP(),INTERVAL 60 SECOND)) ON DUPLICATE KEY UPDATE session_id=VALUES(session_id),player_key=VALUES(player_key),expires_at=VALUES(expires_at)',[$uid,$sid,$key]);
        db()->commit(); return true;
    } catch(Throwable $e) { db()->rollback(); throw $e; }
}
