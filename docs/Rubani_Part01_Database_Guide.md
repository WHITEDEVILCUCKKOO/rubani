# My Rubani Project — Part 01

## Installation (fresh database only)
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin/ and create `my_rubani_db` with `utf8mb4_unicode_ci`. On hosting use the database assigned by the control panel.
3. Select that empty database, click Import, choose `my_rubani_db.sql`, then Go. Do not import twice or into an existing project database. If import fails, save the error and use a fresh empty database after diagnosis.
4. Verify `schema_migrations` contains version `1.0.0` and `roles` contains four roles. `users` should be empty.
5. Part 02 will supply `.env`, secure CLI owner creation, PHP functions and application-level security.

## Important decisions and limits
- Target MySQL 8.0.16+ or MariaDB 10.6+. No database server was available for an actual import test in this environment. Static dependency checks only.
- UTC timestamps; integer minor currency units; percentage discounts in basis points.
- NULL course validity means lifetime. Device defaults 3 login devices, 3 course devices, 1 stream are proposed and editable. Video defaults 5 GiB, 10 MiB chunks, 3 parallel uploads.
- No default users or passwords. No secrets in settings. Owner role is protected by future PHP authorization, not by a hidden account.
- PHP must enforce authorization, MFA, token hashing, transaction locks for redemptions/refunds/streams, cross-table ownership, valid status transitions, scheduling, retention and secure file access. Database alone does not implement these.
- PhonePe disabled until credentials and integration verified. Paid event checkout and recurring billing require further integration design. Certificates deferred.
- CMS aliases pages/banners/media_files consolidated into website_pages/website_banners/media_library.
- Production deployment and security audit pending.

## Table reference

| Table | Purpose |
|---|---|
| `users` | Shared identity; protected owner accounts are created by CLI, never seeded with a password. |
| `user_profiles` | Editable profile and theme. |
| `roles` | Dynamic roles; protected roles cannot be edited by ordinary administrators. |
| `permissions` | Stable backend permission identifiers. |
| `role_permissions` | Role permission grants. |
| `user_roles` | User role membership. |
| `user_permissions` | Explicit user grants or denials; owner protection enforced in PHP. |
| `user_devices` | Registered browser/device tokens, not hardware fingerprints. |
| `user_sessions` | Hashed session identifier and revocation state. |
| `remember_tokens` | Rotating persistent login token hashes. |
| `otp_requests` | Store keyed OTP digest, never plaintext; enforce attempts atomically. |
| `password_resets` | Single-use reset token hashes. |
| `mfa_factors` | Encrypted TOTP secret; encryption key outside database. |
| `mfa_recovery_codes` | One-time hashed recovery codes. |
| `rate_limits` | Atomic rate-limit buckets. |
| `blocked_ips` | Temporary or permanent network blocks. |
| `blocked_devices` | Device-level access blocks. |
| `activity_logs` | Audit actor and target changes; never store credentials, OTPs or raw tokens. |
| `login_logs` | Authentication success and failure; never store credentials, OTPs or raw tokens. |
| `security_logs` | Security events and alerts; never store credentials, OTPs or raw tokens. |
| `error_logs` | Redacted application errors; never store credentials, OTPs or raw tokens. |
| `device_activity_logs` | Device and session activity; never store credentials, OTPs or raw tokens. |
| `email_logs` | Email delivery metadata only; never store credentials, OTPs or raw tokens. |
| `sms_logs` | SMS delivery metadata only; never store credentials, OTPs or raw tokens. |
| `scheduler_logs` | Scheduled job outcomes; never store credentials, OTPs or raw tokens. |
| `backup_logs` | Backup and restore metadata; never store credentials, OTPs or raw tokens. |
| `system_settings` | Non-secret application configuration. |
| `feature_flags` | Feature rollout switches. |
| `storage_providers` | Storage adapter metadata; credentials referenced from environment only. |
| `media_library` | CMS and private resource object metadata. |
| `categories` | Course categories. |
| `subcategories` | Course subcategories. |
| `courses` | Course catalogue and individual purchase terms. |
| `course_instructors` | Course instructor assignment. |
| `course_modules` | Ordered course sections. |
| `course_lectures` | Ordered lessons and preview settings. |
| `lecture_resources` | Private lesson downloads. |
| `video_files` | Original video and processing lifecycle. |
| `lecture_videos` | Versioned video assignment; switch active version atomically in PHP. |
| `video_qualities` | HLS rendition metadata, including master playlist as quality=master. |
| `upload_batches` | Single or bulk upload queue. |
| `upload_sessions` | Resumable upload state; token is hashed. |
| `upload_chunks` | Idempotent chunk receipt and checksum. |
| `video_processing_jobs` | Worker queue with leases and retry tracking. |
| `video_processing_logs` | Processing diagnostics. |
| `video_captions` | Subtitle tracks. |
| `subscription_plans` | Subscription pricing and duration. |
| `subscription_plan_courses` | Courses included in a plan. |
| `coupons` | Coupon validity and redemption constraints. |
| `offers` | Scheduled promotions; percent values in basis points (10000 = 100%). |
| `offer_targets` | Target one course, category, plan, or all (all targets NULL). |
| `coupon_targets` | Target one course, category, plan, or all (all targets NULL). |
| `orders` | Immutable checkout totals after creation; server calculates amounts. |
| `order_items` | Purchased item and pricing/validity snapshot. |
| `payments` | Gateway attempts; no card data or gateway secrets. |
| `payment_webhooks` | Deduplicate verified gateway events; redact payload. |
| `invoices` | Invoice snapshot and numbering. |
| `refunds` | Refund requests and verified outcomes. |
| `coupon_usage` | Promotion redemption; enforce caps transactionally. |
| `offer_usage` | Promotion redemption; enforce caps transactionally. |
| `offer_activity_logs` | Promotion scheduling audit. |
| `user_subscriptions` | Subscription entitlement and renewal state. |
| `subscription_transactions` | Subscription purchase or renewal payment links. |
| `subscription_logs` | Subscription lifecycle audit. |
| `enrollments` | Separate grants for purchases, subscriptions or manual enrollment. |
| `enrollment_logs` | Grant lifecycle audit. |
| `course_progress` | Aggregate student course progress. |
| `lecture_progress` | Resume position and completion. |
| `device_settings` | Device policy; student > course > global; NULL inherits. |
| `course_device_settings` | Device policy; student > course > global; NULL inherits. |
| `student_device_settings` | Device policy; student > course > global; NULL inherits. |
| `streaming_sessions` | Short-lived playback authorization and heartbeat. |
| `video_watch_logs` | Playback/access audit and throttled telemetry. |
| `video_access_logs` | Playback/access audit and throttled telemetry. |
| `assignments` | Lesson assignments. |
| `assignment_submissions` | Student submission and grading. |
| `quizzes` | Lesson quiz settings. |
| `quiz_questions` | Quiz questions. |
| `quiz_options` | Answer options; correctness never exposed to students before grading. |
| `quiz_attempts` | Student quiz attempts. |
| `quiz_answers` | Selected options for an attempt. |
| `wishlists` | Student saved courses or cart. |
| `cart_items` | Student saved courses or cart. |
| `reviews` | Moderated course reviews. |
| `notifications` | User notifications. |
| `support_tickets` | Student support requests. |
| `ticket_replies` | Support conversation. |
| `website_settings` | Public business configuration. |
| `website_branding` | Logo and favicon assets by slot. |
| `website_contacts` | At most two phone and two email slots; hide inactive/empty entries. |
| `office_locations` | Office address, map and WhatsApp. |
| `social_media_links` | Public social links. |
| `navigation_menus` | Named navigation areas. |
| `navigation_items` | Menu links and nesting. |
| `footer_sections` | Editable CMS content; sanitize rich HTML on server. |
| `homepage_sections` | Editable CMS content; sanitize rich HTML on server. |
| `website_pages` | Editable CMS content; sanitize rich HTML on server. |
| `website_banners` | Editable CMS content; sanitize rich HTML on server. |
| `announcements` | Editable CMS content; sanitize rich HTML on server. |
| `faqs` | Editable CMS content; sanitize rich HTML on server. |
| `testimonials` | Editable CMS content; sanitize rich HTML on server. |
| `popups` | Editable CMS content; sanitize rich HTML on server. |
| `seo_settings` | Per-route metadata. |
| `content_revisions` | CMS revision snapshots; target is polymorphic. |
| `event_categories` | Event categories. |
| `events` | Scheduled online/offline/hybrid events. |
| `event_images` | Event media. |
| `event_registrations` | Event attendance and registration. |
| `contact_messages` | Public contact form submissions. |
| `payment_settings` | Non-secret gateway configuration only. |
| `schema_migrations` | Track applied database releases. |
