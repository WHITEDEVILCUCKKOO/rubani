<?php
declare(strict_types=1);

require_once __DIR__ . '/gateway.php';

/* =========================================================
   MY RUBANI - PAYMENT ATTEMPT MANAGEMENT
   Part 08.4.5.3

   Responsibilities:
   - Validate order ownership
   - Validate database payment amount
   - Generate unique merchant transaction ID
   - Prevent duplicate payment attempts
   - Reserve payment before calling gateway
   ========================================================= */


/**
 * Generate a unique merchant transaction ID.
 *
 * Uses cryptographically secure random bytes.
 * Compatible with PhonePe merchant ID format.
 */
function rb845_merchant_id(int $orderId): string
{
    if ($orderId <= 0) {
        throw new DomainException(
            'Invalid order ID.'
        );
    }

    return 'RB-PAY-'
        . $orderId
        . '-'
        . strtoupper(bin2hex(random_bytes(16)));
}


/**
 * Validate payment order amount and status.
 *
 * Amount must always come from the database.
 */
function rb845_validate_order(array $order): void
{
    if (($order['status'] ?? '') !== 'pending') {
        throw new DomainException(
            'This order is not available for payment.'
        );
    }

    if (($order['currency'] ?? '') !== 'INR') {
        throw new DomainException(
            'Unsupported payment currency.'
        );
    }

    $amount = filter_var(
        $order['total_minor'] ?? null,
        FILTER_VALIDATE_INT,
        [
            'options' => [
                'min_range' => 100
            ]
        ]
    );

    if ($amount === false) {
        throw new DomainException(
            'Invalid order payment amount.'
        );
    }
}


/* =========================================================
   RESERVE DATABASE PAYMENT ATTEMPT

   Important:
   This function does not contact PhonePe.

   Only the request that creates the new reservation
   may proceed to payment initiation in the next step.

   Existing attempts must be reconciled instead.
   ========================================================= */

function rb845_reserve_attempt(
    int $userId,
    int $orderId
): array {

    if ($userId <= 0 || $orderId <= 0) {
        throw new DomainException(
            'Invalid payment request.'
        );
    }

    // Validate active gateway and master switch.
    // Also restricts payment to local sandbox.
    rb81_gateway();

    $config = rb81_config();

    if ($config['gateway'] !== 'phonepe') {
        throw new DomainException(
            'PhonePe is not available.'
        );
    }

    $db = db();

    // Keep the transaction short.
    // Never perform external API calls inside it.
    $db->begin_transaction();

    try {

        /* ---------------------------------------------
           1. Validate and lock active student account
           --------------------------------------------- */

        $user = one(
            "SELECT id
             FROM users
             WHERE id = ?
             AND status = 'active'
             FOR UPDATE",
            [$userId]
        );

        if (!$user) {
            throw new DomainException(
                'Student account unavailable.'
            );
        }

        if (
            !rb71_role($userId, 'student') ||
            !allowed($userId, 'student.purchase')
        ) {
            throw new DomainException(
                'Payment permission denied.'
            );
        }


        /* ---------------------------------------------
           2. Validate ownership and lock order
           --------------------------------------------- */

        $order = one(
            "SELECT
                id,
                user_id,
                order_no,
                currency,
                total_minor,
                status
             FROM orders
             WHERE id = ?
             AND user_id = ?
             FOR UPDATE",
            [$orderId, $userId]
        );

        if (!$order) {
            throw new DomainException(
                'Order unavailable.'
            );
        }

        rb845_validate_order($order);


        /* ---------------------------------------------
           3. Check existing payment attempts

           For now, block all new attempts if any
           previous attempt exists for this order.

           Retry rules will be added after verified
           failure and cancellation handling.
           --------------------------------------------- */

        $existing = one(
            "SELECT
                id,
                order_id,
                provider,
                merchant_txn_id,
                gateway_txn_id,
                amount_minor,
                currency,
                status,
                verified_at
             FROM payments
             WHERE order_id = ?
             ORDER BY id DESC
             LIMIT 1
             FOR UPDATE",
            [$orderId]
        );

        if ($existing) {

            if (
                (int) $existing['amount_minor']
                    !== (int) $order['total_minor']
                ||
                $existing['currency']
                    !== $order['currency']
                ||
                $existing['provider'] !== 'phonepe'
            ) {
                throw new RuntimeException(
                    'Payment attempt requires reconciliation.'
                );
            }

            $db->commit();

            return [
                'created' => false,

                'requires_reconciliation' => true,

                'payment_id' =>
                    (int) $existing['id'],

                'order_id' =>
                    $orderId,

                'provider' =>
                    $existing['provider'],

                'merchant_txn_id' =>
                    $existing['merchant_txn_id'],

                'gateway_txn_id' =>
                    $existing['gateway_txn_id'],

                'amount_minor' =>
                    (int) $existing['amount_minor'],

                'currency' =>
                    $existing['currency'],

                'status' =>
                    $existing['status'],
            ];
        }


        /* ---------------------------------------------
           4. Generate unique transaction ID
           --------------------------------------------- */

        $merchantId = rb845_merchant_id(
            $orderId
        );

        rb84_phonepe_validate_order_id(
            $merchantId
        );

        $amountMinor = (int) $order['total_minor'];


        /* ---------------------------------------------
           5. Reserve payment attempt

           "initiating" does not mean that the
           gateway has accepted the payment.
           --------------------------------------------- */

        run(
            "INSERT INTO payments (
                order_id,
                provider,
                merchant_txn_id,
                amount_minor,
                currency,
                status
             ) VALUES (
                ?,
                'phonepe',
                ?,
                ?,
                'INR',
                'initiating'
             )",
            [
                $orderId,
                $merchantId,
                $amountMinor
            ]
        );

        $paymentId = (int) $db->insert_id;

        if ($paymentId <= 0) {
            throw new RuntimeException(
                'Unable to reserve payment attempt.'
            );
        }


        /* ---------------------------------------------
           6. Commit reservation before external API
           --------------------------------------------- */

        $db->commit();

        return [
            'created' => true,

            'requires_reconciliation' => false,

            'payment_id' => $paymentId,

            'order_id' => $orderId,

            'provider' => 'phonepe',

            'merchant_txn_id' => $merchantId,

            'gateway_txn_id' => null,

            'amount_minor' => $amountMinor,

            'currency' => 'INR',

            'status' => 'initiating',
        ];

    } catch (Throwable $e) {

        $db->rollback();

        throw $e;
    }
}
