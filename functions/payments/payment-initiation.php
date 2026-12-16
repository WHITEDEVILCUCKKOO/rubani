<?php
declare(strict_types=1);

require_once __DIR__ . '/payment-attempt.php';

/* =========================================================
   MY RUBANI - PAYMENT INITIATION SERVICE
   Part 08.4.5.6

   - Secure database payment reservation
   - PhonePe gateway initiation
   - Duplicate API request prevention
   - Gateway response validation
   - Uncertain payment state handling

   Local sandbox testing only.
   ========================================================= */


/**
 * Mark an uncertain payment attempt.
 *
 * Never overwrite a verified or completed payment.
 */
function rb846_mark_unknown(
    int $paymentId,
    string $merchantId
): void {

    run(
        "UPDATE payments
         SET status = 'unknown'
         WHERE id = ?
         AND merchant_txn_id = ?
         AND provider = 'phonepe'
         AND status = 'initiating'
         AND verified_at IS NULL",
        [
            $paymentId,
            $merchantId
        ]
    );
}


/**
 * Validate the gateway response against the
 * original database payment reservation.
 */
function rb846_validate_response(
    array $attempt,
    array $response
): void {

    if (
        ($response['provider'] ?? null)
            !== 'phonepe'
    ) {
        throw new RuntimeException(
            'Invalid payment provider.'
        );
    }

    if (
        ($response['merchant_txn_id'] ?? null)
            !== $attempt['merchant_txn_id']
    ) {
        throw new RuntimeException(
            'Merchant transaction ID mismatch.'
        );
    }

    if (
        ($response['amount_minor'] ?? null)
            !== $attempt['amount_minor']
    ) {
        throw new RuntimeException(
            'Payment amount mismatch.'
        );
    }

    if (
        ($response['currency'] ?? null)
            !== $attempt['currency']
    ) {
        throw new RuntimeException(
            'Payment currency mismatch.'
        );
    }

    if (
        ($response['status'] ?? null)
            !== 'pending'
    ) {
        throw new RuntimeException(
            'Unexpected gateway payment status.'
        );
    }

    $gatewayId =
        $response['gateway_order_id'] ?? null;

    if (
        !is_string($gatewayId) ||
        !preg_match(
            '/^[A-Za-z0-9_-]{1,191}$/D',
            $gatewayId
        )
    ) {
        throw new RuntimeException(
            'Invalid gateway order ID.'
        );
    }

    $redirectUrl =
        $response['redirect_url'] ?? null;

    if (
        !is_string($redirectUrl) ||
        !rb84_phonepe_validate_redirect(
            $redirectUrl
        )
    ) {
        throw new RuntimeException(
            'Invalid payment checkout URL.'
        );
    }
}


/**
 * Store the accepted gateway payment response.
 *
 * This does not mark the payment as successful.
 */
function rb846_store_gateway_response(
    array $attempt,
    array $response
): void {

    rb846_validate_response(
        $attempt,
        $response
    );

    $statement = run(
        "UPDATE payments
         SET
            gateway_txn_id = ?,
            status = 'pending'
         WHERE id = ?
         AND order_id = ?
         AND merchant_txn_id = ?
         AND provider = 'phonepe'
         AND amount_minor = ?
         AND currency = 'INR'
         AND status = 'initiating'
         AND gateway_txn_id IS NULL
         AND verified_at IS NULL",
        [
            $response['gateway_order_id'],
            $attempt['payment_id'],
            $attempt['order_id'],
            $attempt['merchant_txn_id'],
            $attempt['amount_minor']
        ]
    );

    if ($statement->affected_rows !== 1) {

        throw new RuntimeException(
            'Payment response requires reconciliation.'
        );
    }
}


/* =========================================================
   MAIN PAYMENT INITIATION SERVICE
   ========================================================= */

function rb846_initiate_payment(
    int $userId,
    int $orderId
): array {

    // The gateway factory enforces local sandbox and master switch.
    if (PHP_SAPI !== 'cli' && !in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1','::1'], true)) {
        throw new DomainException('Local sandbox access required.');
    }

    $gateway = rb81_gateway();

    /* ---------------------------------------------
       1. Reserve payment attempt

       This function commits its transaction
       before returning.
       --------------------------------------------- */

    $attempt = rb845_reserve_attempt(
        $userId,
        $orderId
    );


    /* ---------------------------------------------
       2. Prevent duplicate gateway API requests
       --------------------------------------------- */

    if ($attempt['created'] !== true) {

        return [
            'created' => false,

            'requires_reconciliation' => true,

            'payment_id' =>
                $attempt['payment_id'],

            'order_id' =>
                $attempt['order_id'],

            'merchant_txn_id' =>
                $attempt['merchant_txn_id'],

            'status' =>
                $attempt['status'],

            'redirect_url' => null,
        ];
    }


    /* ---------------------------------------------
       3. Contact PhonePe outside DB transaction
       --------------------------------------------- */

    try {

        $response = $gateway->initiate(
            $attempt['merchant_txn_id'],
            $attempt['amount_minor'],
            $attempt['currency']
        );


        /* -----------------------------------------
           4. Validate and store gateway response
           ----------------------------------------- */

        rb846_store_gateway_response(
            $attempt,
            $response
        );


        /* -----------------------------------------
           5. Return validated checkout information
           ----------------------------------------- */

        return [
            'created' => true,

            'requires_reconciliation' => false,

            'payment_id' =>
                $attempt['payment_id'],

            'order_id' =>
                $attempt['order_id'],

            'merchant_txn_id' =>
                $attempt['merchant_txn_id'],

            'gateway_order_id' =>
                $response['gateway_order_id'],

            'amount_minor' =>
                $attempt['amount_minor'],

            'currency' =>
                $attempt['currency'],

            'status' => 'pending',

            'redirect_url' =>
                $response['redirect_url'],

            'expires_at' =>
                $response['expires_at'] ?? null,
        ];

    } catch (Throwable $e) {

        /* -----------------------------------------
           6. Handle uncertain gateway response

           PhonePe may have accepted the request
           even if our application received an error.

           Never automatically create another order.
           ----------------------------------------- */

        try {

            rb846_mark_unknown(
                $attempt['payment_id'],
                $attempt['merchant_txn_id']
            );

        } catch (Throwable $databaseError) {

            // The original initiating record remains
            // available for later reconciliation.

            throw new RuntimeException(
                'Payment state could not be updated. '
                . 'Reconciliation is required.'
            );
        }

        // Do not expose raw gateway response,
        // checkout URL or credentials.
        throw new RuntimeException(
            'Payment initiation could not be confirmed. '
            . 'Verify the existing payment before retrying.'
        );
    }
}
