<nav id="rb04-nav" aria-label="CRM modules">
            <div class="rb04-nav-title">WORKSPACE</div><?php if(allowed((int)$u['id'],'recycle_bin.view')): ?><a href="crm.php?module=recycle_bin" class="<?= !empty($rb80Recycle) ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M3 6h18M8 6V3h8v3M5 6l1 15h12l1-15M10 10v7m4-7v7"/></svg>Recycle Bin</a><?php endif; ?><a href="crm.php?module=dashboard" class="<?= $dashboard ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24">
                    <path d="M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z" />
                </svg><span>Dashboard</span></a><?php if (allowed((int)$u['id'], 'videos.view')): ?><a href="videos.php" class="<?= !empty($rb5page) ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24">
                        <rect x="3" y="5" width="18" height="14" rx="3" />
                        <path d="m10 9 5 3-5 3z" />
                    </svg><span>Video Manager</span></a><?php endif; ?><?php $lastGroup = ''; $d2NavShown = false;
                                                                        foreach ($modules as $key => $mod): if ($key === 'enrollments') continue; $group = in_array($key, ['categories', 'subcategories', 'courses', 'course_modules', 'course_lectures', 'enrollments'], true) ? 'Learning' : (in_array($key, ['event_categories', 'events', 'offers', 'coupons'], true) ? 'Marketing' : 'Website & settings');
                                                                            if ($group !== $lastGroup): if ($lastGroup !== '') echo '</details>';
                                                                                if (!$d2NavShown && $group !== 'Learning') { require __DIR__.'/learning-d2-nav.php'; $d2NavShown = true; }
                                                                                $lastGroup = $group; ?><details class="rb04-nav-group" open>
                    <summary class="rb04-group"><?= h($group) ?></summary><?php endif; ?><a class="<?= $key === $t ? 'rb04-active' : '' ?>" <?= $key === $t ? 'aria-current="page"' : '' ?> href="crm.php?module=<?= h($key) ?>"><svg viewBox="0 0 24 24" aria-hidden="true"><?php if ($group === 'Learning'): ?>
                            <path d="M4 5h16v14H4zM8 9h8M8 13h5" /><?php elseif ($group === 'Marketing'): ?>
                            <path d="M4 10v4h4l10 5V5L8 10zM8 14l2 6" /><?php else: ?>
                            <rect x="4" y="4" width="16" height="16" rx="3" />
                            <path d="M4 9h16M9 9v11" /><?php endif ?>
                    </svg><span><?= h(($key === 'coupons' ? 'Promo Codes' : ucwords(str_replace('_', ' ', $key)))) ?></span><?php if ($key === 'contact_messages'): ?><small class="rb615-count" id="rb615-nav-count" <?= $unread ? '' : 'hidden' ?>><?= $unread ?></small><?php endif ?></a><?php endforeach;
                                                                                        if ($lastGroup !== '') echo '</details>'; if (!$d2NavShown) require __DIR__.'/learning-d2-nav.php'; ?>
<?php if (allowed((int)$u['id'],'students.view') || allowed((int)$u['id'],'devices.view') || isset($modules['enrollments']) || allowed((int)$u['id'],'learning_progress.view') || allowed((int)$u['id'],'student_sessions.view') || allowed((int)$u['id'],'student_activity.view')): ?>
<details class="rb04-nav-group" open><summary class="rb04-group">Student Management</summary>
<?php if (allowed((int)$u['id'],'devices.view')): ?><a href="crm.php?module=device_settings" class="<?= $device78 ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24"><path d="M12 3l8 4v5c0 5-8 9-8 9s-8-4-8-9V7zM8 12l3 3 5-5"/></svg><span>Device Settings</span></a><?php endif; ?>
<?php if (allowed((int)$u['id'],'students.view')): ?><a href="crm.php?module=students" class="<?= $rb79Students ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24"><circle cx="12" cy="7" r="4"/><path d="M4 21v-3a8 8 0 0 1 16 0v3"/></svg><span>All Students</span></a><?php endif; ?>
<?php if (isset($modules['enrollments'])): ?><a href="crm.php?module=enrollments" class="<?= $enrollment ? 'rb04-active' : '' ?>"><svg viewBox="0 0 24 24"><path d="M4 5h16v14H4zM8 9h8M8 13h5"/></svg><span>Enrollments</span></a><?php endif; ?>
<?php foreach (['learning_progress'=>['learning_progress.view','Learning Progress'],'student_sessions'=>['student_sessions.view','Active Sessions'],'student_activity'=>['student_activity.view','Student Activity']] as $rbLink=>$rbMeta): if(allowed((int)$u['id'],$rbMeta[0])): ?><a href="crm.php?module=<?=h($rbLink)?>" class="<?=$t===$rbLink?'rb04-active':''?>"><span><?=h($rbMeta[1])?></span></a><?php endif; endforeach; ?></details><?php endif; ?>
        </nav>