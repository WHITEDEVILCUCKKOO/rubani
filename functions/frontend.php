<?php

// =========================================================
// MY RUBANI - PUBLIC WEBSITE HELPER FUNCTIONS
// Part 06.2
// =========================================================


// Fetch multiple records using prepared statements.

function rb06_rows(string $sql, array $args = []): array
{
    return run($sql, $args)
        ->get_result()
        ->fetch_all(MYSQLI_ASSOC);
}


// Validate public website links.

function rb06_url(string $url): ?string
{
    $url = trim($url);

    if (preg_match(
        '~^/(?!/)[a-zA-Z0-9/_?&=.%#-]*$~D',
        $url
    )) {
        return $url;
    }

    if (
        filter_var($url, FILTER_VALIDATE_URL) &&
        in_array(
            parse_url($url, PHP_URL_SCHEME),
            ['http', 'https'],
            true
        )
    ) {
        return $url;
    }

    return null;
}


// =========================================================
// WEBSITE CONTACTS
// Maximum 2 phone numbers and 2 email addresses.
// Only active records are displayed.
// =========================================================

function rb06_contacts(): array
{
    return rb06_rows(
        "SELECT kind, slot, value
         FROM website_contacts
         WHERE active = 1
         AND slot IN (1, 2)
         ORDER BY kind, slot"
    );
}


// =========================================================
// DYNAMIC NAVIGATION
// =========================================================

function rb06_navigation(string $code = 'header'): array
{
    return rb06_rows(
        "SELECT
            ni.id,
            ni.parent_id,
            ni.label,
            ni.url,
            ni.sort_order
         FROM navigation_items ni
         INNER JOIN navigation_menus nm
            ON nm.id = ni.menu_id
         WHERE nm.code = ?
         AND ni.active = 1
         ORDER BY ni.sort_order ASC, ni.id ASC",
        [$code]
    );
}


// =========================================================
// SOCIAL MEDIA LINKS
// =========================================================

function rb06_social_links(): array
{
    return rb06_rows(
        "SELECT platform, url
         FROM social_media_links
         WHERE active = 1
         ORDER BY sort_order ASC, id ASC"
    );
}


// =========================================================
// OFFICE LOCATIONS
// =========================================================

function rb06_offices(): array
{
    return rb06_rows(
        "SELECT name, address, map_url, whatsapp
         FROM office_locations
         WHERE active = 1
         ORDER BY id ASC"
    );
}


// =========================================================
// WEBSITE BRANDING
// Only publicly accessible media records.
// =========================================================

function rb06_branding(string $slot): ?array
{
    return one(
        "SELECT
            wb.slot,
            ml.id AS media_id,
            ml.provider_id,
            ml.object_key,
            ml.mime
         FROM website_branding wb
         INNER JOIN media_library ml
            ON ml.id = wb.media_id
         WHERE wb.slot = ?
         AND ml.visibility = 'public'
         LIMIT 1",
        [$slot]
    );
}


// =========================================================
// DYNAMIC CMS CONTENT
// Published content and automatic date scheduling.
// =========================================================

function rb06_cms(string $table): array
{
    $allowed = [
        'website_banners',
        'homepage_sections',
        'footer_sections',
        'website_pages',
        'faqs',
        'testimonials',
        'announcements',
        'popups'
    ];

    if (!in_array($table, $allowed, true)) {
        throw new InvalidArgumentException(
            'Invalid website section'
        );
    }

    return rb06_rows(
        "SELECT
            id,
            title,
            slug,
            body,
            media_id,
            config,
            sort_order
         FROM `$table`
         WHERE status = 'published'
         AND (
            starts_at IS NULL
            OR starts_at <= UTC_TIMESTAMP()
         )
         AND (
            ends_at IS NULL
            OR ends_at > UTC_TIMESTAMP()
         )
         ORDER BY sort_order ASC, id ASC
         LIMIT 100"
    );
}


// =========================================================
// DEFAULT NAVIGATION
// Used when admin has not configured a menu.
// =========================================================

function rb06_default_navigation(): array
{
    return [
        ['label' => 'Home', 'url' => '/'],
        ['label' => 'Courses', 'url' => '/courses.php'],
        ['label' => 'About Us', 'url' => '/about.php'],
        ['label' => 'Events', 'url' => '/events.php'],
        ['label' => 'Offers', 'url' => '/offers.php'],
        ['label' => 'Contact', 'url' => '/contact.php']
    ];
}

// Public image URLs are served through a validated local-media endpoint.
function rb06_image_url($id): string {
    return (int)$id > 0 ? '/public-image.php?id=' . (int)$id : '';
}
function rb06_site_name(): string {
    $r = one("SELECT setting_value FROM website_settings WHERE setting_key=?", ['site_name']);
    $name = json_decode((string)($r['setting_value'] ?? 'null'), true);
    return is_string($name) && trim($name) !== '' ? $name : 'My Rubani';
}
function rb06_menu_courses(): array {
    return rb06_rows("SELECT c.id,c.title,c.slug,ml.id AS thumbnail_id, ca.name AS category, sc.name AS subcategory
        FROM courses c JOIN categories ca ON ca.id=c.category_id
        LEFT JOIN subcategories sc ON sc.id=c.subcategory_id
        LEFT JOIN media_library ml ON ml.id=c.thumbnail_id AND ml.visibility='public'
        WHERE c.status='published' ORDER BY ca.sort_order, c.title, c.id");
}

// Public promotions: never expose private or expired codes.
function rb613_offers(): array {
 return rb06_rows("SELECT * FROM offers WHERE status IN ('active','scheduled') AND starts_at<=UTC_TIMESTAMP() AND ends_at>UTC_TIMESTAMP() ORDER BY priority DESC,id DESC");
}
function rb613_coupons(): array {
 return rb06_rows("SELECT c.*, (SELECT COUNT(*) FROM coupon_usage u WHERE u.promotion_id=c.id AND u.status IN ('reserved','redeemed','used','applied','completed')) AS used_count FROM coupons c WHERE c.active=1 AND c.show_website=1 AND (c.starts_at IS NULL OR c.starts_at<=UTC_TIMESTAMP()) AND (c.ends_at IS NULL OR c.ends_at>UTC_TIMESTAMP()) HAVING usage_limit IS NULL OR used_count<usage_limit ORDER BY id DESC");
}

// Public About page content, ordered and filtered on the server.
function rb614_sections(): array { return array_column(rb06_rows('SELECT * FROM about_sections WHERE active=1 ORDER BY sort_order,id'),null,'section_key'); }
function rb614_team(): array { return rb06_rows('SELECT * FROM about_team WHERE active=1 ORDER BY sort_order,id'); }
