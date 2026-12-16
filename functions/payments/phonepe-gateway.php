<?php
declare(strict_types=1);

require_once __DIR__ . '/gateway.php';
require_once __DIR__ . '/phonepe-api.php';

/* =========================================================
   MY RUBANI - PHONEPE GATEWAY ADAPTER
   Part 08.4.5.1

   Connects the common payment gateway interface
   with PhonePe Standard Checkout V2.
   ========================================================= */

final class RubaniPhonePeGateway implements RubaniPaymentGateway
{
    /**
     * Validate payment configuration.
     *
     * Production payments are not allowed yet.
     */
    private function assertAvailable(): void
    {
        $config = rb81_config();

        if (!$config['enabled']) {
            throw new DomainException(
                'Payments are currently disabled.'
            );
        }

        if ($config['gateway'] !== 'phonepe') {
            throw new DomainException(
                'PhonePe is not the active payment gateway.'
            );
        }

        if (
            $config['mode'] !== 'test' ||
            env('APP_ENV') !== 'local'
        ) {
            throw new DomainException(
                'Only local sandbox payments are allowed.'
            );
        }

        // Validate PhonePe credentials and environment.
        rb84_phonepe_config();
    }


    /**
     * Initiate a PhonePe payment.
     *
     * Amount must be supplied in integer paise.
     * Merchant ID must come from the server.
     *
     * This method does not mark an order as paid.
     */
    public function initiate(
        string $merchantId,
        int $amountMinor,
        string $currency
    ): array {

        $this->assertAvailable();

        if ($currency !== 'INR') {
            throw new DomainException(
                'Unsupported payment currency.'
            );
        }

        if ($amountMinor < 100) {
            throw new DomainException(
                'Minimum payment amount is INR 1.'
            );
        }

        rb84_phonepe_validate_order_id(
            $merchantId
        );

        // Existing secure PhonePe API service.
        $result = rb84_phonepe_create_payment(
            $merchantId,
            $amountMinor,
            $currency
        );

        return [

            'provider' => 'phonepe',

            'merchant_txn_id' =>
                $result['merchant_order_id'],

            'gateway_order_id' =>
                $result['gateway_order_id'],

            'amount_minor' =>
                $result['amount_minor'],

            'currency' =>
                $result['currency'],

            'status' =>
                strtolower($result['state']),

            'redirect_url' =>
                $result['redirect_url'],

            'expires_at' =>
                $result['expires_at'],
        ];
    }


    /**
     * Fetch payment status directly from PhonePe.
     *
     * Never trust payment status supplied by
     * browser query parameters.
     *
     * This method does not update the database
     * or grant course access.
     */
    public function verify(
        string $merchantId
    ): array {

        $this->assertAvailable();

        rb84_phonepe_validate_order_id(
            $merchantId
        );

        $result = rb84_phonepe_order_status(
            $merchantId
        );

        return [

            'provider' => 'phonepe',

            'merchant_txn_id' =>
                $result['merchant_order_id'],

            'gateway_order_id' =>
                $result['gateway_order_id'],

            'amount_minor' =>
                $result['amount_minor'],

            'status' =>
                strtolower($result['state']),

            'expires_at' =>
                $result['expires_at'],
        ];
    }
}
