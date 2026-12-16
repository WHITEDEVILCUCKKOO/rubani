<?php $rbTitles = ['students' => 'All Students', 'learning_progress' => 'Learning Progress', 'student_sessions' => 'Active Sessions', 'student_activity' => 'Student Activity']; ?>
<link rel="stylesheet" href="/assets/student-management792b.css">
<div class="rb792b-management">
    <h1><?= h($rbTitles[$t]) ?></h1>
    <?php if (isset($_SESSION['rb792b_message'])): ?><p role="status"><?= h($_SESSION['rb792b_message']) ?></p><?php unset($_SESSION['rb792b_message']);
                                                                                                        endif; ?>
    <form method="get" class="rb04-filter"><input type="hidden" name="module" value="<?= h($t) ?>"><input name="q" value="<?= h($rbQ) ?>" placeholder="Name, email, phone or ID"><?php if ($t === 'students'): ?><select name="status">
                <option value="">All statuses</option><?php foreach (['active', 'pending', 'blocked', 'archived'] as $v): ?><option value="<?= $v ?>" <?= $rbStatus === $v ? 'selected' : '' ?>><?= ucfirst($v) ?></option><?php endforeach; ?>
            </select><?php endif; ?><button>Search</button><a href="?module=<?= h($t) ?>">Reset</a></form>
    <?php if ($t === 'students' && $rbPanel !== ''): ?>
        <section class="rb04-table rb792b-panel">
            <h2><?= $rbPanel === 'edit' ? 'Edit student' : 'Student details' ?></h2>
            <?php if (!$rbSelected): ?><p>Student unavailable.</p><?php else: ?>
                <p class="rb792b-summary">Student #<?= (int)$rbSelected['id'] ?> · <?= h($rbSelected['status']) ?></p>
                <?php if ($rbPanel === 'edit'): ?>
                    <form method="post" class="rb04-form rb792b-edit">
                        <input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="student_id" value="<?= (int)$rbSelected['id'] ?>"><input type="hidden" name="record_id" value="0">
                        <label>Full name<input name="full_name" maxlength="191" required value="<?= h($rbSelected['full_name'] ?: $rbSelected['username']) ?>"></label>
                        <label>Username<input name="username" maxlength="191" required value="<?= h($rbSelected['username']) ?>"></label>
                        <label>Email (student verification required)<input type="email" readonly value="<?= h($rbSelected['email'] ?? '') ?>"></label>
                        <label>Phone<input name="phone" maxlength="20" value="<?= h($rbSelected['phone'] ?? '') ?>"></label>
                        <button name="action" value="edit">Save changes</button>
                    </form>
                <?php else: ?>
                    <div class="rb792b-details">
                        <p>Name: <?= h($rbSelected['full_name'] ?: $rbSelected['username']) ?></p>
                        <p>Username: <?= h($rbSelected['username']) ?></p>
                        <p>Email: <?= h($rbSelected['email'] ?? '—') ?></p>
                        <p>Phone: <?= h($rbSelected['phone'] ?? '—') ?></p>
                    </div>
                <?php require __DIR__.'/student-details09a.php'; ?>
                <?php endif; ?>
                <?php foreach (['device_settings' => 'devices.view', 'enrollments' => 'enrollments.view', 'student_sessions' => 'student_sessions.view', 'student_activity' => 'student_activity.view'] as $module => $permission): if ($module === 'device_settings' || !allowed($rbActor, $permission)) continue; ?>
                    <a href="?<?= h(http_build_query(($module==='enrollments'?['module'=>$module,'student_id'=>(int)$rbSelected['id']]:['module'=>$module,'q'=>$rbSelected['username']]))) ?>"><?= h(ucwords(str_replace('_', ' ', $module))) ?></a>
                <?php endforeach; ?>
            <?php endif; ?><a href="?module=students">Back to students</a>
        </section>
    <?php endif; ?>
    <div class="rb04-table rb792b-table">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Student</th>
                    <th>Details</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($r = $rbRows->fetch_assoc()): ?><tr>
                        <td><?= (int)$r['student_id'] ?></td>
                        <td><?= h($r['full_name'] ?: $r['username']) ?></td>
                        <td>
                            <?php foreach ($r as $k => $v): if (in_array($k, ['student_id', 'username', 'full_name', 'record_id'], true)) continue; ?><div><?= h(ucfirst(str_replace('_', ' ', $k))) ?>: <?= h((string)($v ?? '—')) ?></div><?php endforeach; ?></td>
                        <td>
                            <?php if ($t === 'students'): ?><a href="?module=students&amp;view=<?= (int)$r['student_id'] ?>">View</a> <?php if ($r['status'] !== 'archived' && allowed($rbActor, 'students.update')): ?><a href="?module=students&amp;edit=<?= (int)$r['student_id'] ?>">Edit</a><?php endif; ?><?php endif; ?>
                                    <?php foreach ($rbActions[$t] as $a => $permission): if ($a === 'edit' || !allowed($rbActor, $permission)) continue;
                                        if ($t === 'students' && ($r['status'] === 'archived' || ($a === 'activate' && $r['status'] !== 'blocked') || ($a === 'block' && $r['status'] !== 'active'))) continue; ?>
                                        <form method="post" class="rb04-filter rb792b-action"><input type="hidden" name="csrf" value="<?= h(csrf()) ?>"><input type="hidden" name="student_id" value="<?= (int)$r['student_id'] ?>"><input type="hidden" name="record_id" value="<?= (int)($r['record_id'] ?? 0) ?>">
                                            <?php if ($a === 'reset'): ?><input name="confirmation" placeholder="Type RESET" required><?php endif; ?><button name="action" value="<?= h($a) ?>"><?= h(ucfirst($a)) ?></button></form><?php endforeach; ?>
                        </td>
                    </tr><?php endwhile; ?>
                <?php if (!$rbTotal): ?><tr>
                        <td colspan="4">No records found.</td>
                    </tr><?php endif; ?></tbody>
        </table>
    </div>
    <p><?= $rbTotal ?> records · Page <?= $rbPage ?> / <?= $rbPages ?></p><?php foreach ([$rbPage - 1 => 'Previous', $rbPage + 1 => 'Next'] as $n => $label): if ($n < 1 || $n > $rbPages) continue; ?><a href="?<?= h(http_build_query(['module' => $t, 'q' => $rbQ, 'status' => $rbStatus, 'page' => $n])) ?>"><?= h($label) ?></a> <?php endforeach; ?>

</div>