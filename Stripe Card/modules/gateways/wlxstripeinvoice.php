<?php
/**
 * WLX Stripe Invoice First - checkout-only placeholder gateway.
 * Never captures payments. After checkout a hook replaces it with real Stripe.
 */
if (!defined('WHMCS')) {
    exit('Access denied');
}

function wlxstripeinvoice_config(): array
{
    return [
        'FriendlyName' => [
            'Type' => 'System',
            'Value' => 'WLX Card Payment (Invoice First)',
        ],
    ];
}

function wlxstripeinvoice_link(array $params): string
{
    // Fail closed: if the post-checkout conversion failed, no direct charge
    // can accidentally occur against an invoice with a missing fee.
    return '<div class="alert alert-warning">'
        . 'Card payment is being prepared. If the invoice still shows this notice, '
        . 'please contact support before making a payment.'
        . '</div>';
}
