# My Rubani Project – Part 02 (core baseline)
## Installation (XAMPP)
1. Import Part 01 SQL into my_rubani_db. Do not reimport over existing data.
2. Extract into C:\xampp\htdocs\my-rubani. Set an Apache virtual host with DocumentRoot C:/xampp/htdocs/my-rubani/public and ServerName rubani.local; allow access to that public directory only. Add 127.0.0.1 rubani.local to Windows hosts file and restart Apache. Ensure private paths cannot be accessed via the default localhost host (root .htaccess denies access; verify). If inherited denial blocks the virtual host, configure explicit Apache Directory authorization for public only.
3. Install PHP 8.2+ with mysqli/mysqlnd, sodium, openssl and Composer. In project root run `composer install` then `composer audit`. Copy `.env.example` to `.env`. Run `php bin/generate-key.php` and paste output into APP_KEY. Set DB_PORT to actual MySQL port and SMTP credentials. Keep .env private. Ensure storage/logs writable only by application account.
4. Run `php bin/create-owner.php` in a private terminal. Use an email you control. No default password exists. Owner email is asserted by CLI operator; login requires actual email OTP.
5. Open http://rubani.local. Test registration, verification, login, logout, password reset and owner OTP. For expired login OTP, wait 60 seconds and sign in again. Use the same browser for OTP challenge.
## File map
- bootstrap/app.php: configuration, security headers, cookies and blocked IP checks.
- config/app.php: environment and application key.
- functions/db.php: prepared queries and settings.
- functions/security.php: CSRF, escaping, password hashing, rate limits, login logs.
- functions/auth.php: roles, permissions, registration and revocable sessions.
- functions/otp.php: SMTP, email challenge and password recovery.
- public/index.php: core forms and authenticated landing page.
- bin/: CLI owner provisioning and key generation.
## Limitations and release gates
This is a core baseline, not a production-certified release. SMS adapter, TOTP/recovery codes, remember-me, device limits, profile/password change while signed in, security dashboard and portal routing are not implemented yet. Email OTP is the current privileged second step, not TOTP. No Composer lock/vendor included because Composer is unavailable in build environment. SMTP and database integration not tested. Configure HTTPS and APP_ENV=production, private document root, least-privilege database account, log rotation, rate-limit cleanup, WAF and backups before public deployment. Test authorization and concurrent requests against real DB. Do not expose this baseline to public traffic before security review.
