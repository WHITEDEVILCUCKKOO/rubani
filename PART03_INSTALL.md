# Rubani Part 03 — Owner console
Overlay these folders onto the updated Part 02 root (do not replace existing folders). Requires Part 01 SQL, PHP 8.2, Composer dependencies, the local OTP patch (or working SMTP) and owner account from bin/create-owner.php. Sign in via public/index.php and complete email OTP if enabled, then open public/owner.php (or /owner.php when public is document root). No SQL migration. Theme follows core profile.

Owner-only boundary checks role and MFA, not owner.manage permission. Owner accounts cannot be modified through this console. Built-in protected roles cannot be edited; custom roles can be created and their existing permission grants edited. Non-owner roles can be assigned/removed. Per-user allow/deny/inherit, block/unblock and session revocation are supported. Changes are transactional and audited. Permission identifiers are seeded in Part 01, not created here. No direct account creation, role deletion, feature flag editing, backup/restore or system settings editor in this release. Use core registration for accounts; staff onboarding and remaining admin features need later implementation. Do not expose database or config files; document root must be public. Other future modules must independently enforce owner protection and permissions. No live database/browser/SMTP tests performed.

## Manual acceptance tests
1. Owner with verified email and OTP opens console; anonymous, student and admin receive 403 even with owner.manage grant.
2. Create custom role, save grants, assign to verified test account; old session revoked. Test allowed/denied actions in later modules.
3. Try forged owner target, owner role assignment, protected role grant edits and missing CSRF; all rejected.
4. Block active test account, verify login fails, unblock verified account; check activity log.
5. Check mobile layout and day/night via core profile. Test concurrent role changes and database rollback on invalid permission.

Local setup: retain LOCAL_SKIP_OTP=true and APP_ENV=local. Owner access accepts the existing local-only authenticated session, never a non-owner session. Open http://rubani.local/owner.php. No changes to index.php, auth.php, .env or SQL. PHP syntax checked; live tests pending.
