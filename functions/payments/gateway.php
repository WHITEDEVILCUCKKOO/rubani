<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2)
    . '/config/payment.php';

/* =========================================================
   MY RUBANI - COMMON PAYMENT GATEWAY INTERFACE

   All payment providers must implement this interface.
   ========================================================= */

interface RubaniPaymentGateway
{
    /**
     * Initiate a payment using a server-generated order ID.
     */
    public function initiate(
        string $merchantId,
        int $amountMinor,
        string $currency
    ): array;


    /**
     * Fetch payment status directly from the provider.
     */
    public function verify(
        string $merchantId
    ): array;
}


/* =========================================================
   PAYMENT GATEWAY FACTORY
   ========================================================= */

function rb81_gateway(): RubaniPaymentGateway
{
    $config = rb81_config();

    // Master payment switch.
    if (!$config['enabled']) {

        throw new DomainException(
            'Payments are disabled.'
        );
    }

    // Production payments remain blocked.
    if (
        env('APP_ENV') !== 'local' ||
        $config['mode'] !== 'test'
    ) {

        throw new DomainException(
            'Only local test payments are allowed.'
        );
    }

    // Prevent remote access to sandbox initiation.
    if (
        PHP_SAPI !== 'cli' &&
        !in_array(
            $_SERVER['REMOTE_ADDR'] ?? '',
            ['127.0.0.1', '::1'],
            true
        )
    ) {

        throw new DomainException(
            'Sandbox payments are restricted to local access.'
        );
    }

    switch ($config['gateway']) {

        case 'phonepe':

            require_once __DIR__
                . '/phonepe-gateway.php';

            rb84_phonepe_config();

            return new RubaniPhonePeGateway();


        case 'mock':

            throw new DomainException(
                'Mock payment adapter is not installed.'
            );


        default:

            throw new DomainException(
                'Unsupported payment gateway.'
            );
    }
}
