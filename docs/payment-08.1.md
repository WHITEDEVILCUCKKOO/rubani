# Payment foundation
Merge files into project root; no existing files need replacing. Keep payments disabled.
Add the following keys to the existing .env only if absent; never commit .env.

    PAYMENT_ENABLED=false
    PAYMENT_GATEWAY=mock
    PAYMENT_MODE=test
    PAYMENT_CURRENCY=INR
    PAYMENT_LOCK_SECONDS=1800

Run php bin/payment-foundation-check.php. Expected Failures: 0. Existing schema is reused; no migration in this step. No checkout or gateway is active. The adapter interface is a contract for later steps, not a working payment service. All amounts use integer paise. Existing tables and unique indexes are checked read-only. Runtime validation on the target database is required. Do not commit SQL dumps or secrets.
