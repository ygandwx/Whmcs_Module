<?php
/**
 * WHMCS 8.13: submit checkout with a non-card placeholder; then add the
 * existing WLX Stripe fee BEFORE changing the invoice to real Stripe.
 * Requires the existing hook defining wlx_stripe_fee_handle() and
 * wlx_stripe_fee_config(). Never loads or alters the encrypted Stripe module.
 */
if (!defined('WHMCS')) {
    return;
}

use WHMCS\Database\Capsule;

if (!function_exists('wlx_invoice_first_log')) {
    function wlx_invoice_first_log(string $message): void
    {
        if (function_exists('logActivity')) {
            logActivity('[WLX Invoice First] ' . $message);
        } else {
            error_log('[WLX Invoice First] ' . $message);
        }
    }
}

// Not a security control by itself; the server-side checkout validation below
// rejects attempts to select the real Stripe gateway directly at checkout.
add_hook('ClientAreaFooterOutput', 1, static function (array $vars): string {
    if (($vars['filename'] ?? '') !== 'cart') {
        return '';
    }

    return <<<'HTML'
<script>
(function () {
    function useInvoiceFirstAtCheckout() {
        var form = document.getElementById('frmCheckout');
        if (!form) return;
        var real = form.querySelector('input[name="paymentmethod"][value="stripe"]');
        var delayed = form.querySelector('input[name="paymentmethod"][value="wlxstripeinvoice"]');
        if (!delayed) return;
        if (real) {
            var label = real.closest('label');
            if (label) label.style.display = 'none';
        }
        // Preserve legitimate Alipay/Cryptomus/Bank Transfer selections.
        var checked = form.querySelector('input[name="paymentmethod"]:checked');
        if (!checked || checked === real) {
            delayed.click(); // Fires normal WHMCS gateway-change handlers.
        }
        var ccFields = form.querySelector('#creditCardInputFields');
        if (ccFields && (!real || !real.checked)) {
            ccFields.style.display = 'none';
        }
    }
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', useInvoiceFirstAtCheckout);
    } else {
        useInvoiceFirstAtCheckout();
    }
}());
</script>
HTML;
});

add_hook('ShoppingCartValidateCheckout', 1, static function (array $vars): array {
    if (strtolower((string)($vars['paymentmethod'] ?? '')) === 'stripe') {
        return ['Please choose "Credit / Debit Card (Pay on Invoice)" to complete the order, then pay securely on the invoice page.'];
    }
    return [];
});

add_hook('AfterShoppingCartCheckout', 1, static function (array $vars): void {
    $placeholder = 'wlxstripeinvoice';
    $paymentMethod = strtolower((string)($vars['PaymentMethod'] ?? $vars['paymentmethod'] ?? ''));
    if ($paymentMethod !== $placeholder) {
        return;
    }
    $invoiceId = (int)($vars['InvoiceID'] ?? $vars['invoiceid'] ?? 0);
    $orderId = (int)($vars['OrderID'] ?? $vars['orderid'] ?? 0);
    if ($invoiceId <= 0 || $orderId <= 0) {
        wlx_invoice_first_log('Missing invoice/order ID for checkout conversion.');
        return;
    }

    try {
        // Do not assume checkout completion means fee has been applied.
        if (!function_exists('wlx_stripe_fee_handle') || !function_exists('wlx_stripe_fee_config')) {
            throw new RuntimeException('WLX Stripe surcharge hook functions not loaded.');
        }
        $original = Capsule::table('tblinvoices')
            ->where('id', $invoiceId)
            ->first(['id', 'userid', 'status', 'paymentmethod']);
        if (!$original) {
            throw new RuntimeException('Invoice was not found.');
        }
        if (strtolower((string)$original->paymentmethod) !== $placeholder) {
            throw new RuntimeException('Invoice is not assigned to the placeholder gateway.');
        }
        $status = (string)$original->status;
        if (!in_array($status, ['Unpaid', 'Payment Pending', 'Paid'], true)) {
            throw new RuntimeException('Unsupported invoice status: ' . $status);
        }

        if ($status !== 'Paid') {
            $feeSettings = wlx_stripe_fee_config();
            if (empty($feeSettings['enabled']) || (string)($feeSettings['gateway'] ?? '') !== 'stripe') {
                throw new RuntimeException('Stripe fee configuration is disabled or mismatched.');
            }

            // Force the existing hook to calculate the Stripe fee while the invoice
            // still uses the non-card placeholder. Only then enable Stripe payment.
            $synced = wlx_stripe_fee_handle($invoiceId, 'stripe');
            if (!$synced || ($synced['result'] ?? '') !== 'success') {
                throw new RuntimeException('Stripe surcharge sync failed.');
            }

            $feeRow = Capsule::table('mod_wlx_stripe_fees')
                ->where('invoice_id', $invoiceId)->first();
            $hasFee = $feeRow
                && (int)$feeRow->line_item_id > 0
                && (int)$feeRow->amount_cents > 0
                && Capsule::table('tblinvoiceitems')
                    ->where('id', (int)$feeRow->line_item_id)
                    ->where('invoiceid', $invoiceId)
                    ->exists();

            $balance = (float)($synced['balance'] ?? 0);
            if ($balance > 0 && !$hasFee) {
                throw new RuntimeException('Fee line is missing: refusing to enable Stripe on this invoice.');
            }
        } else {
            // A 100%-credit-funded checkout is already paid; do not charge a
            // processing fee, but correct the selected gateway for renewals.
            wlx_invoice_first_log("Invoice #{$invoiceId} already Paid; no new Stripe fee applied.");
        }
        $result = localAPI('UpdateInvoice', [
            'invoiceid' => $invoiceId,
            'paymentmethod' => 'stripe',
        ]);
        if (($result['result'] ?? '') !== 'success') {
            throw new RuntimeException('UpdateInvoice failed: ' . ($result['message'] ?? 'unknown error'));
        }
        $actual = (string)Capsule::table('tblinvoices')
            ->where('id', $invoiceId)->value('paymentmethod');
        if ($actual !== 'stripe') {
            throw new RuntimeException('Invoice gateway change was not persisted.');
        }

        // Keep renewal records aligned with the real gateway; avoid leaving
        // future recurring invoices assigned to the non-paying placeholder.
        Capsule::table('tblorders')->where('id', $orderId)
            ->where('paymentmethod', $placeholder)
            ->update(['paymentmethod' => 'stripe']);

        $serviceIds = (array)($vars['ServiceIDs'] ?? $vars['serviceids'] ?? []);
        foreach (array_unique(array_map('intval', $serviceIds)) as $serviceId) {
            if ($serviceId < 1) continue;
            $updated = localAPI('UpdateClientProduct', [
                'serviceid' => $serviceId,
                'paymentmethod' => 'stripe',
            ]);
            if (($updated['result'] ?? '') !== 'success') {
                wlx_invoice_first_log("Service #{$serviceId} payment method update failed.");
            }
        }
        $domainIds = (array)($vars['DomainIDs'] ?? $vars['domainids'] ?? []);
        foreach (array_unique(array_map('intval', $domainIds)) as $domainId) {
            if ($domainId < 1) continue;
            $updated = localAPI('UpdateClientDomain', [
                'domainid' => $domainId,
                'paymentmethod' => 'stripe',
            ]);
            if (($updated['result'] ?? '') !== 'success') {
                wlx_invoice_first_log("Domain #{$domainId} payment method update failed.");
            }
        }
        if (Capsule::schema()->hasColumn('tblhostingaddons', 'paymentmethod')) {
            $addonIds = array_filter(array_map('intval',
                (array)($vars['AddonIDs'] ?? $vars['addonids'] ?? [])
            ));
            if ($addonIds) {
                Capsule::table('tblhostingaddons')->whereIn('id', $addonIds)
                    ->where('paymentmethod', $placeholder)
                    ->update(['paymentmethod' => 'stripe']);
            }
        }
        // Set the client's default only if WHMCS chose our placeholder.
        $clientId = (int)$original->userid;
        $clientDefault = (string)Capsule::table('tblclients')
            ->where('id', $clientId)->value('defaultgateway');
        if ($clientDefault === $placeholder) {
            $updated = localAPI('UpdateClient', [
                'clientid' => $clientId,
                'paymentmethod' => 'stripe',
            ]);
            if (($updated['result'] ?? '') !== 'success') {
                wlx_invoice_first_log("Client #{$clientId} default gateway update failed.");
            }
        }
        wlx_invoice_first_log("Invoice #{$invoiceId}, order #{$orderId}: surcharge applied; gateway now Stripe.");
    } catch (Throwable $e) {
        // IMPORTANT: A failed conversion does not trigger a live card charge.
        // Support should investigate the logged exception before manually
        // switching the placeholder gateway to real Stripe.
        wlx_invoice_first_log("Invoice #{$invoiceId}: conversion blocked: " . $e->getMessage());
    }
});


/**
 * v1.1: The placeholder is a checkout-only gateway, not a user-selectable
 * invoice payment method. Hide it in both Six and Twenty-One invoice themes.
 *
 * This changes template display variables only. It does NOT disable the
 * gateway in WHMCS (which would break the checkout flow).
 */
add_hook('ClientAreaPageViewInvoice', 50, static function (array $vars): array {
    $placeholder = 'wlxstripeinvoice';
    $changes = [];

    // Twenty-One and compatible invoice templates use this array.
    if (isset($vars['availableGateways']) && is_array($vars['availableGateways'])) {
        $gateways = $vars['availableGateways'];
        unset($gateways[$placeholder]);
        $changes['availableGateways'] = $gateways;
    }

    // Six and compatible templates render this pre-built <select> HTML.
    if (isset($vars['gatewaydropdown']) && is_string($vars['gatewaydropdown'])) {
        $dropdown = preg_replace(
            '~<option\b(?=[^>]*\bvalue\s*=\s*(["\'])wlxstripeinvoice\1)[^>]*>.*?</option>~is',
            '',
            $vars['gatewaydropdown']
        );
        if ($dropdown !== null) {
            $changes['gatewaydropdown'] = $dropdown;
        }
    }

    return $changes;
});
