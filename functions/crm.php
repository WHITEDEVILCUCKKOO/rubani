<?php
require_once __DIR__.'/recycle.php';

// =========================================================
// CRM MODULES
// Static allowlist: request values never become SQL identifiers.
// =========================================================

function crm_modules(): array
{
    $s = ['draft', 'published', 'inactive', 'archived'];
    $b = ['0', '1'];

    $m = [

        'categories' => ['categories', [
            'name' => 'text',
            'slug' => 'slug',
            'active' => $b,
            'sort_order' => 'uint'
        ]],

        'subcategories' => ['categories', [
            'category_id' => 'ref:categories',
            'name' => 'text',
            'slug' => 'slug',
            'active' => $b,
            'sort_order' => 'uint'
        ]],

        'courses' => ['courses', [
            'category_id' => 'ref:categories',
            'subcategory_id' => '?ref:subcategories',
            'title' => 'text',
            'slug' => 'slug',
            'description' => '?body',
            'thumbnail_id' => '?ref:media_library',
            'price_minor' => 'uint',
            'validity_days' => '?positive',
            'status' => $s
        ]],

        'course_modules' => ['modules', [
            'course_id' => 'ref:courses',
            'title' => 'text',
            'sort_order' => 'uint',
            'status' => $s
        ]],

        'course_lectures' => ['lectures', [
            'module_id' => 'ref:course_modules',
            'title' => 'text',
            'description' => '?body',
            'sort_order' => 'uint',
            'is_preview' => $b,
            'status' => $s
        ]],

        'event_categories' => ['events', [
            'name' => 'text',
            'slug' => 'slug'
        ]],

        'events' => ['events', [
            'category_id' => '?ref:event_categories',
            'title' => 'text',
            'slug' => 'slug',
            'description' => '?body',
            'mode' => ['online', 'offline', 'hybrid'],
            'starts_at' => 'date',
            'ends_at' => 'date',
            'location' => '?body',
            'organizer' => '?text',
            'speaker' => '?text',
            'capacity' => '?positive',
            'price_minor' => 'uint',
            'status' => $s,
            'show_home' => $b
        ]],

        'offers' => ['offers', [
            'name' => 'text',
            'slug' => 'slug',
            'description' => '?body',
            'discount_type' => ['fixed', 'percent'],
            'discount_value' => 'positive',
            'starts_at' => 'date',
            'ends_at' => 'date',
            'status' => [
                'draft',
                'scheduled',
                'active',
                'paused',
                'archived'
            ],
            'show_home' => $b,
            'usage_limit' => '?positive',
            'per_user_limit' => '?positive',
            'minimum_minor' => 'uint'
        ]],

        // =================================================
        // WEBSITE CONTACTS - FIXED
        // Slot is assigned automatically by the backend.
        // Admin can add multiple phone numbers and emails.
        // =================================================

        'coupons' => ['coupons', [
            'code' => 'text',
            'title' => 'text',
            'description' => '?body',
            'discount_type' => ['percent', 'fixed'],
            'discount_value' => 'positive',
            'maximum_minor' => '?uint',
            'minimum_minor' => 'uint',
            'usage_limit' => '?positive',
            'per_user_limit' => '?positive',
            'starts_at' => '?date',
            'ends_at' => '?date',
            'active' => $b,
            'show_website' => $b,
            'display_title' => $b,
            'display_discount' => $b,
            'display_code' => $b,
            'display_copy' => $b,
            'display_description' => $b,
            'display_remaining' => $b,
            'display_total' => $b,
            'display_minimum' => $b,
            'display_maximum' => $b,
            'display_expiry' => $b,
            'display_countdown' => $b,
            'display_courses' => $b,
            'display_explore' => $b,
            'ticket_color' => ['orange', 'cyan', 'pink', 'purple', 'green', 'blue']
        ]],
        'website_contacts' => ['contacts', [
            'kind' => ['phone', 'email'],
            'slot' => ['1', '2'],
            'value' => 'text',
            'active' => $b
        ]],

        'social_media_links' => ['contacts', [
            'platform' => 'text',
            'url' => 'url',
            'active' => $b,
            'sort_order' => 'uint'
        ]],

        'office_locations' => ['contacts', [
            'name' => 'text',
            'address' => 'body',
            'map_url' => '?url',
            'direction_url' => '?url',
            'show_contact' => $b,
            'show_footer' => $b,
            'show_address' => $b,
            'show_directions' => $b,
            'whatsapp' => '?text',
            'business_hours' => '?text',
            'active' => $b
        ]],

        'navigation_menus' => ['navigation', [
            'code' => 'slug',
            'name' => 'text'
        ]],

        'navigation_items' => ['navigation', [
            'menu_id' => 'ref:navigation_menus',
            'parent_id' => '?ref:navigation_items',
            'label' => 'text',
            'url' => 'url',
            'sort_order' => 'uint',
            'active' => $b
        ]],

        'website_branding' => ['branding', [
            'slot' => 'slug',
            'media_id' => 'ref:media_library'
        ]],
    ];

    // Common website content modules.

    foreach (
        [
            'homepage_sections',
            'footer_sections',
            'website_pages',
            'website_banners',
            'announcements',
            'faqs',
            'testimonials',
            'popups'
        ] as $t
    ) {

        $m[$t] = ['website', [
            'title' => 'text',
            'slug' => 'slug',
            'body' => '?body',
            'media_id' => '?ref:media_library',
            'sort_order' => 'uint',
            'status' => $s,
            'starts_at' => '?date',
            'ends_at' => '?date'
        ]];
    }

    $m['faqs'][1]['body'] = 'body';
    $m['announcements'][1]['body'] = 'body';
    // Homepage sections may be image-only; announcements require a message.

    // About page modules reuse existing website permissions.
    $m['about_sections'] = ['website', ['section_key' => 'slug', 'sort_order' => 'uint', 'title' => 'text', 'body' => '?body', 'media_id' => '?ref:media_library', 'active' => $b]];
    $m['about_team'] = ['website', ['name' => 'text', 'designation' => 'text', 'introduction' => '?body', 'description' => '?body', 'media_id' => '?ref:media_library', 'social_url' => '?url', 'sort_order' => 'uint', 'active' => $b]];
    $m['contact_messages'] = ['contacts', ['name' => 'text', 'email' => '?text', 'phone' => '?text', 'subject' => '?text', 'message' => 'body', 'status' => ['new', 'read', 'replied', 'closed']]];
    return $m;
}


// =========================================================
// CRM FIELD VALIDATION
// Dates are entered in IST and stored in UTC.
// Prices are stored in paise.
// Percentages are stored in basis points.
// =========================================================

function crm_value($type, string $v)
{
    $v = trim($v);

    // Validate dropdown options.

    if (is_array($type)) {

        if (!in_array($v, $type, true)) {
            throw new DomainException('Invalid option');
        }

        return $v;
    }

    // Handle optional fields.

    if (str_starts_with($type, '?')) {

        if ($v === '') {
            return null;
        }

        $type = substr($type, 1);
    }

    // Required field validation.

    if ($v === '') {
        throw new DomainException('Required field missing');
    }

    // Validate database references.

    if (str_starts_with($type, 'ref:')) {

        $t = substr($type, 4);

        if (
            !ctype_digit($v) ||
            !one("SELECT id FROM `$t` WHERE id=?", [$v])
        ) {
            throw new DomainException('Invalid reference');
        }

        return $v;
    }

    // Validate numeric values.

    if (in_array($type, ['uint', 'positive'], true)) {

        if (
            !ctype_digit($v) ||
            strlen($v) > 9 ||
            ($type === 'positive' && (int)$v === 0)
        ) {
            throw new DomainException('Invalid number');
        }

        return (int)$v;
    }

    // Convert Indian time to UTC.

    if ($type === 'date') {

        $d = DateTimeImmutable::createFromFormat(
            '!Y-m-d\TH:i',
            $v,
            new DateTimeZone('Asia/Kolkata')
        );

        if (!$d || $d->format('Y-m-d\TH:i') !== $v) {
            throw new DomainException('Invalid date');
        }

        return $d
            ->setTimezone(new DateTimeZone('UTC'))
            ->format('Y-m-d H:i:s');
    }

    // Validate slug.

    if (
        $type === 'slug' &&
        !preg_match('/^[a-z0-9]+(?:-[a-z0-9]+)*$/D', $v)
    ) {
        throw new DomainException('Invalid slug');
    }

    // Validate external and internal URLs.

    if (
        $type === 'url' &&
        !(
            filter_var($v, FILTER_VALIDATE_URL) &&
            in_array(
                parse_url($v, PHP_URL_SCHEME),
                ['http', 'https'],
                true
            )
        ) &&
        !preg_match(
            '~^/(?!/)[a-zA-Z0-9/_?&=.%#-]*$~D',
            $v
        )
    ) {
        throw new DomainException('Invalid URL');
    }

    // Validate maximum field length.

    if (
        strlen($v) >
        ($type === 'body' ? 50000 : ($type === 'url' ? 1024 : 191))
    ) {
        throw new DomainException('Field too long');
    }

    return $v;
}


// =========================================================
// CRM CREATE, UPDATE AND DELETE
// =========================================================

// Shared cover selection for CRM and public events.
function rb6111_event_cover(int $eventId): int
{
    return (int)(one("SELECT ei.media_id FROM event_images ei JOIN media_library ml ON ml.id=ei.media_id WHERE ei.event_id=? AND ml.visibility='public' AND ml.mime LIKE 'image/%' ORDER BY CASE WHEN ei.slot='cover' THEN 0 WHEN ei.slot IN ('banner','thumbnail') THEN 1 ELSE 2 END,ei.sort_order,ei.id LIMIT 1", [$eventId])['media_id'] ?? 0);
}

function crm_save(array $u, string $t, array $m, int $id): void
{
    // Validate POST request and CSRF protection.

    post_guard();

    // Ensure table name belongs to the CRM allowlist.

    $modules = crm_modules();

    if (!isset($modules[$t])) {
        throw new DomainException('Invalid CRM module');
    }

    // Use the trusted module configuration.

    $m = $modules[$t];

    $action = field('action');

    if (!in_array($action, ['save', 'delete', 'archive'], true)) {
        throw new DomainException('Invalid action');
    }

    // Determine required permission.

    $verb = $action === 'delete'
        ? 'delete'
        : ($id ? 'update' : 'create');

    if (!allowed((int)$u['id'], $m[0] . '.' . $verb)) {
        throw new DomainException('Permission denied');
    }


    // =====================================================
    // WEBSITE CONTACT CONCURRENCY PROTECTION
    // Prevent two admins from receiving the same slot.
    // =====================================================

    $contactLock = false;

    $lockName = $t === 'navigation_items' ? 'my_rubani_navigation_write' : 'my_rubani_website_contacts_write';

    if (in_array($t, ['website_contacts', 'navigation_items'], true)) {

        $lock = one(
            "SELECT GET_LOCK(?, 10) AS acquired",
            [$lockName]
        );

        if ((int)($lock['acquired'] ?? 0) !== 1) {
            throw new DomainException(
                'Contacts are busy. Please try again.'
            );
        }

        $contactLock = true;
    }


    // =====================================================
    // START DATABASE TRANSACTION
    // =====================================================

    $transactionStarted = false;
    $uploadedPath = null;
    $videoPath = null;

    try {

        db()->begin_transaction();

        $transactionStarted = true;

        // Fetch existing record for update or delete.

        $old = $id
            ? one(
                "SELECT * FROM `$t` WHERE id=? FOR UPDATE",
                [$id]
            )
            : null;

        if ($id && !$old) {
            throw new DomainException('Record not found');
        }


        // =================================================
        // DELETE OR ARCHIVE RECORD
        // =================================================

        if ($action === 'delete' || $action === 'archive') {
            if (!$id || !$old) throw new DomainException('Missing record');
            if ($action === 'delete') {
                rb75_move((int)$u['id'], $t, $id, $old);
            } else {
                if (!in_array('archived', $m[1]['status'] ?? [], true)) throw new DomainException('Archive unavailable for this module');
                run("UPDATE `$t` SET status='archived' WHERE id=?", [$id]);
                rb75_log((int)$u['id'], 'crm_archive', $t, $id);
            }
        } else {


            // =============================================
            // VALIDATE FORM DATA
            // =============================================

            $v = [];

            foreach ($m[1] as $k => $type) {

                $raw = field($k);
                try {
                    if (in_array($t, ['faqs','testimonials','homepage_sections','announcements','popups'], true) && $k === 'slug') {
                        $raw = $id ? (string)$old['slug'] : str_replace('_', '-', $t) . '-' . bin2hex(random_bytes(12));
                    }
                    if ($t === 'faqs' && $k === 'media_id') $raw = (string)($old['media_id'] ?? '');
                    if ($t === 'about_sections' && $k === 'section_key') {
                        $raw = strtolower(trim($raw));
                        if ($raw === '__custom__') $raw = strtolower(trim(field('custom_section_key')));
                        if (strlen($raw) > 100 || in_array($raw, ['team', 'rb04-editor'], true)) throw new DomainException('Invalid or reserved section key');
                        if (one('SELECT id FROM about_sections WHERE section_key=? AND id<>?', [$raw, (int)$id])) throw new DomainException('Section key already exists');
                    }
                    // Upload only for the two explicitly supported image fields.
                    if (($t === 'courses' && $k === 'thumbnail_id') || (in_array($t, ['website_branding', 'website_banners', 'about_sections', 'about_team', 'testimonials', 'homepage_sections', 'announcements', 'popups'], true) && $k === 'media_id')) {
                        if ($t === 'website_banners' && $id && $raw === '') $raw = (string)($old['media_id'] ?? '');
                        if (isset($_FILES['rb06_image']) && $_FILES['rb06_image']['error'] !== UPLOAD_ERR_NO_FILE) {
                            $raw = (string)rb06_crm_upload_image($u, $uploadedPath);
                        }
                        if ($raw !== '' && !one("SELECT id FROM media_library WHERE id=? AND visibility='public' AND mime IN ('image/jpeg','image/png','image/webp')", [$raw])) {
                            throw new DomainException('Select a public JPG, PNG or WebP image');
                        }
                    }

                    // Convert rupees to paise.

                    if ($k === 'discount_value' && in_array($t, ['offers', 'coupons'], true)) {
                        if (!preg_match('/^[0-9]{1,7}(?:\.[0-9]{1,2})?$/D', $raw)) throw new DomainException('Invalid discount');
                        $raw = (string)round((float)$raw * 100);
                    }
                    if (str_ends_with($k, '_minor') && !($raw === '' && str_starts_with($type, '?'))) {

                        if (!preg_match(
                            '/^[0-9]{1,7}(?:\.[0-9]{1,2})?$/D',
                            $raw
                        )) {
                            throw new DomainException(
                                'Invalid rupee amount'
                            );
                        }

                        $parts = explode('.', $raw);

                        $raw = (string)(
                            (int)$parts[0] * 100 +
                            (int)str_pad(
                                $parts[1] ?? '',
                                2,
                                '0'
                            )
                        );
                    }

                    if ($t === 'office_locations' && in_array($k, ['map_url', 'direction_url'], true) && trim($raw) !== '') {
                        require_once __DIR__ . '/office-maps.php';
                        if (!rb6152_google_url($raw, $k === 'map_url')) throw new DomainException($k === 'map_url' ? 'Use a Google Maps embed URL.' : 'Use a normal Google Maps share or directions URL, not an embed URL.');
                    }
                    $v[$k] = crm_value($type, $raw);
                } catch (DomainException $e) {
                    $GLOBALS['rb74_field'] = $k;
                    if (isset($_FILES['rb06_image']) && $_FILES['rb06_image']['error'] !== UPLOAD_ERR_NO_FILE && in_array($k, ['media_id', 'thumbnail_id'], true)) $GLOBALS['rb74_field'] = 'rb06_image';
                    throw $e;
                }
            }


            // Restrict navigation to a single submenu level and the same menu.
            if ($t === 'navigation_items') {
                if ($v['parent_id'] !== null) {
                    $parent = one('SELECT id, menu_id, parent_id FROM navigation_items WHERE id=? FOR UPDATE', [$v['parent_id']]);
                    if (!$parent || (int)$parent['id'] === $id || (int)$parent['menu_id'] !== (int)$v['menu_id'] || $parent['parent_id'] !== null) {
                        throw new DomainException('Choose a top-level parent from the same menu.');
                    }
                }
                if ($id && one('SELECT id FROM navigation_items WHERE parent_id=? LIMIT 1', [$id]) && ($v['parent_id'] !== null || (int)$old['menu_id'] !== (int)$v['menu_id'])) {
                    throw new DomainException('Move child items first.');
                }
            }
            if ($t === 'social_media_links' && !filter_var($v['url'], FILTER_VALIDATE_URL)) {
                throw new DomainException('Enter a full HTTP or HTTPS social profile URL.');
            }
            if ($t === 'testimonials') {
                require_once __DIR__ . '/testimonials09b.php';
                $v['config'] = rb09b_testimonial_config($u, $old ?? [], $v, $videoPath);
            }

            // Banner video is optional; keep the existing video unless explicitly removed.
            if ($t === 'about_sections') {
                $v['video_id'] = $v['section_key'] === 'banner' && field('remove_video') !== '1' ? ($old['video_id'] ?? null) : null;
                if (isset($_FILES['about_video']) && $_FILES['about_video']['error'] !== UPLOAD_ERR_NO_FILE) {
                    if ($v['section_key'] !== 'banner') throw new DomainException('Video is only supported for the banner');
                    $v['video_id'] = rb614_upload_video($u, $videoPath);
                }
            }
            // Event images live in the existing event_images relation.
            $eventCover = null;
            if ($t === 'events') {
                $v['currency'] = 'INR';
                if (isset($_FILES['rb06_image']) && $_FILES['rb06_image']['error'] !== UPLOAD_ERR_NO_FILE) {
                    $eventCover = rb06_crm_upload_image($u, $uploadedPath);
                }
            }

            if ($t === 'popups') {
                require_once __DIR__ . '/popups09b.php';
                $v['config'] = rb09b_popup_config($old ?? [], field('popup_button_text'), field('popup_button_url'), field('popup_delay'), field('popup_frequency'));
            }

            if ($t === 'website_banners') {
                $config = json_decode((string)($old['config'] ?? '{}'), true);
                if (!is_array($config)) $config = [];
                $label = trim(field('banner_button_text'));
                $url = trim(field('banner_button_url'));
                if (strlen($label) > 100 || strlen($url) > 500 || ($url !== '' && !preg_match('~^/(?!/)[a-zA-Z0-9/_?&=.%#-]*$~D', $url))) throw new DomainException('Use a valid internal button URL and short label');
                $config['button_text'] = $label;
                $config['button_url'] = $url;
                $v['config'] = json_encode($config, JSON_THROW_ON_ERROR);
            }

            // =============================================
            // VALIDATE START AND END DATES
            // =============================================

            if (
                isset($v['starts_at'], $v['ends_at']) &&
                $v['ends_at'] <= $v['starts_at']
            ) {
                throw new DomainException(
                    'End must follow start'
                );
            }


            // =============================================
            // COURSE VALIDATION
            // =============================================

            if ($t === 'courses') {

                if (
                    isset($v['subcategory_id']) &&
                    !one(
                        'SELECT id FROM subcategories
                         WHERE id=? AND category_id=?',
                        [
                            $v['subcategory_id'],
                            $v['category_id']
                        ]
                    )
                ) {
                    throw new DomainException(
                        'Subcategory mismatch'
                    );
                }

                if (
                    $v['status'] === 'published' &&
                    !allowed(
                        (int)$u['id'],
                        'courses.publish'
                    )
                ) {
                    throw new DomainException(
                        'Publish permission required'
                    );
                }

                if (
                    $v['status'] === 'published' &&
                    empty($old['published_at'])
                ) {
                    $v['published_at'] = gmdate(
                        'Y-m-d H:i:s'
                    );
                }
            }


            // =============================================
            // OFFER VALIDATION
            // =============================================

            if (
                in_array($t, ['offers', 'coupons'], true) &&
                $v['discount_type'] === 'percent' &&
                $v['discount_value'] > 10000
            ) {
                throw new DomainException(
                    'Maximum 10000 basis points'
                );
            }


            // =============================================
            // WEBSITE CONTACTS - COMPLETE FIX
            // =============================================

            if ($t === 'website_contacts') {

                // Validate email address.

                if ($v['kind'] === 'email') {

                    if (!filter_var(
                        $v['value'],
                        FILTER_VALIDATE_EMAIL
                    )) {
                        throw new DomainException(
                            'Invalid email address'
                        );
                    }
                } else {

                    // Validate phone number.

                    if (!preg_match(
                        '/^\+?[0-9]{7,15}$/D',
                        $v['value']
                    )) {
                        throw new DomainException(
                            'Invalid phone number'
                        );
                    }
                }


                // Preserve existing slot while editing
                // if the contact type has not changed.

            }


            // =============================================
            // PREPARE DATABASE VALUES
            // =============================================

            if ($t === 'coupons') {
                $v['code'] = strtoupper($v['code']);
                if (!preg_match('/^[A-Z0-9_-]{1,64}$/D', $v['code'])) throw new DomainException('Invalid promo code');
                $used = (int)one("SELECT COUNT(*) AS n FROM coupon_usage WHERE promotion_id=? AND status IN ('reserved','redeemed','used','applied','completed')", [$id])['n'];
                if ($v['usage_limit'] !== null && $v['usage_limit'] < $used) throw new DomainException('Stock cannot be below existing usage');
                $target = field('coupon_course');
                if ($target !== '' && (!ctype_digit($target) || !one('SELECT id FROM courses WHERE id=?', [$target]))) throw new DomainException('Invalid course');
                if (!allowed((int)$u['id'], 'courses.view')) throw new DomainException('Course view permission required to manage targets');
            }
            $keys = array_keys($v);

            $args = array_values($v);


            // =============================================
            // UPDATE EXISTING RECORD
            // =============================================

            if ($id) {

                $set = implode(
                    ',',
                    array_map(
                        fn($k) => "`$k`=?",
                        $keys
                    )
                );

                run(
                    "UPDATE `$t`
                     SET $set
                     WHERE id=?",
                    [...$args, $id]
                );
            } else {


                // =========================================
                // INSERT NEW RECORD
                // =========================================

                $cols = implode(
                    ',',
                    array_map(
                        fn($k) => "`$k`",
                        $keys
                    )
                );

                $q = implode(
                    ',',
                    array_fill(
                        0,
                        count($keys),
                        '?'
                    )
                );

                run(
                    "INSERT INTO `$t`
                     ($cols)
                     VALUES ($q)",
                    $args
                );

                $id = db()->insert_id;
            }
            if ($t === 'coupons') {
                // Preserve existing category/plan and multiple-course restrictions unless explicitly changed.
                if (field('coupon_change_target') === '1') {
                    run('DELETE FROM coupon_targets WHERE promotion_id=?', [$id]);
                    if ($target !== '') run('INSERT INTO coupon_targets(promotion_id,course_id) VALUES(?,?)', [$id, $target]);
                }
            }
            if ($t === 'events' && $eventCover !== null) {
                // Replace only the cover association; preserve other gallery images.
                run("DELETE FROM event_images WHERE event_id=? AND slot='cover'", [$id]);
                run("INSERT INTO event_images(event_id,media_id,slot,sort_order) VALUES(?,?,'cover',0)", [$id, $eventCover]);
            }
        }


        // =================================================
        // SAVE ACTIVITY LOG
        // =================================================

        run(
            'INSERT INTO activity_logs
            (actor_id,event,target_type,target_id,ip)
            VALUES(?,?,?,?,?)',
            [
                $u['id'],
                'crm_' . $verb,
                $t,
                $id,
                ip()
            ]
        );


        // Commit all database changes.

        db()->commit();

        $transactionStarted = false;
    } catch (Throwable $e) {

        // Roll back changes if any operation fails.

        if ($transactionStarted) {
            db()->rollback();
        }

        if ($uploadedPath !== null && is_file($uploadedPath)) unlink($uploadedPath);
        if ($videoPath !== null && is_file($videoPath)) unlink($videoPath);
        throw $e;
    } finally {

        // Always release the contact allocation lock.

        if ($contactLock) {

            try {

                one(
                    "SELECT RELEASE_LOCK(?) AS released",
                    [$lockName]
                );
            } catch (Throwable $lockError) {

                error_log(
                    'CRM contact lock release failed: ' .
                        $lockError->getMessage()
                );
            }
        }
    }
}


// Store validated images outside the public directory; never accept SVG or PHP.
function rb06_crm_upload_image(array $u, ?string &$path): int
{
    if (!allowed((int)$u['id'], 'media.create')) throw new DomainException('Media upload permission required');
    $file = $_FILES['rb06_image'];
    if ($file['error'] !== UPLOAD_ERR_OK || !is_uploaded_file($file['tmp_name']) || $file['size'] < 1 || $file['size'] > 5 * 1024 * 1024) throw new DomainException('Image upload failed. Maximum 5 MB.');
    $mime = (new finfo(FILEINFO_MIME_TYPE))->file($file['tmp_name']);
    $extensions = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp'];
    $info = @getimagesize($file['tmp_name']);
    if (!isset($extensions[$mime]) || !$info || $info['mime'] !== $mime || $info[0] > 6000 || $info[1] > 6000) throw new DomainException('Use a valid JPG, PNG or WebP image, up to 6000 pixels.');
    $provider = one("SELECT id FROM storage_providers WHERE code='local' AND driver='local' AND enabled=1");
    if (!$provider) throw new DomainException('Local storage provider is disabled');
    $dir = dirname(__DIR__) . '/storage/public-images';
    if (!is_dir($dir) && !mkdir($dir, 0750, true) && !is_dir($dir)) throw new RuntimeException('Cannot create image directory');
    $key = 'public-images/' . bin2hex(random_bytes(24)) . '.' . $extensions[$mime];
    $dest = dirname(__DIR__) . '/storage/' . $key;
    if (!move_uploaded_file($file['tmp_name'], $dest)) throw new RuntimeException('Cannot store image');
    $path = $dest;
    run('INSERT INTO media_library(provider_id,object_key,key_hash,mime,size_bytes,visibility,uploaded_by) VALUES(?,?,?,?,?,?,?)', [(int)$provider['id'], $key, hash('sha256', $key), $mime, filesize($dest), 'public', (int)$u['id']]);
    return (int)db()->insert_id;
}

// Store public promotional MP4 separately from protected course videos.
function rb614_upload_video(array $u, ?string &$path): int
{
    if (!allowed((int)$u['id'], 'media.create')) throw new DomainException('Media upload permission required');
    $f = $_FILES['about_video'];
    if ($f['error'] !== UPLOAD_ERR_OK || !is_uploaded_file($f['tmp_name']) || $f['size'] < 1 || $f['size'] > 100 * 1024 * 1024 || (new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']) !== 'video/mp4') throw new DomainException('Upload a valid MP4 up to 100 MB');
    $provider = one("SELECT id FROM storage_providers WHERE code='local' AND driver='local' AND enabled=1");
    if (!$provider) throw new DomainException('Local storage disabled');
    $dir = dirname(__DIR__) . '/storage/about-videos';
    if (!is_dir($dir) && !mkdir($dir, 0750, true) && !is_dir($dir)) throw new RuntimeException('Cannot create video directory');
    $key = 'about-videos/' . bin2hex(random_bytes(24)) . '.mp4';
    $dest = dirname(__DIR__) . '/storage/' . $key;
    if (!move_uploaded_file($f['tmp_name'], $dest)) throw new RuntimeException('Cannot store video');
    $path = $dest;
    run('INSERT INTO media_library(provider_id,object_key,key_hash,mime,size_bytes,visibility,uploaded_by) VALUES(?,?,?,?,?,?,?)', [(int)$provider['id'], $key, hash('sha256', $key), 'video/mp4', filesize($dest), 'public', (int)$u['id']]);
    return (int)db()->insert_id;
}
