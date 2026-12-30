<?php
/**
 * WLX Stripe Invoice First - checkout-only placeholder gateway.
 * Never captures payments. A hook replaces it with real Stripe when the
 * customer opens the invoice.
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
    $invoiceId = (int)($params['invoiceid'] ?? 0);

    // Outside the invoice page, send the customer to it. The hook there adds
    // the fee and enables the real Stripe gateway.
    if ($invoiceId > 0 && basename((string)($_SERVER['SCRIPT_NAME'] ?? '')) !== 'viewinvoice.php') {
        $action = htmlspecialchars(rtrim((string)($params['systemurl'] ?? ''), '/') . '/viewinvoice.php', ENT_QUOTES);
        $label = htmlspecialchars((string)($params['langpaynow'] ?? '') ?: 'Pay Now', ENT_QUOTES);
        return '<form method="get" action="' . $action . '">'
            . '<input type="hidden" name="id" value="' . $invoiceId . '">'
            . '<button type="submit" class="btn btn-primary">' . $label . '</button>'
            . '</form>';
    }

    // Still on the placeholder on the invoice page: the change to Stripe
    // failed. Fail closed, so no card is charged without the fee.
    return '<div class="alert alert-warning">'
        . 'Card payment is being prepared. If the invoice still shows this notice, '
        . 'please contact support before making a payment.'
        . '</div>';
}
