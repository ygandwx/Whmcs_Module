<?php
/**
 * WLX Stripe Invoice First v1.2 for WHMCS 8.13.
 * Checkout uses a non-card placeholder. When the customer opens the invoice,
 * the WLX Stripe fee is added and the invoice is changed to real Stripe.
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

/**
 * v1.2: move an invoice from the placeholder to the real Stripe gateway.
 *
 * The Stripe fee is added first. Only then is the gateway changed, so an
 * invoice can never be paid by card without the fee. Returns true only when
 * the invoice is stored with gateway "stripe".
 */
if (!function_exists('wlx_invoice_first_convert')) {
    function wlx_invoice_first_convert(int $invoiceId): bool
    {
        $placeholder = 'wlxstripeinvoice';
        try {
            if (!function_exists('wlx_stripe_fee_handle') || !function_exists('wlx_stripe_fee_config')) {
                throw new RuntimeException('WLX Stripe surcharge hook functions not loaded.');
            }
            $original = Capsule::table('tblinvoices')
                ->where('id', $invoiceId)
                ->first(['id', 'userid', 'status', 'paymentmethod']);
            if (!$original) {
                throw new RuntimeException('Invoice was not found.');
            }
            $current = strtolower((string)$original->paymentmethod);
            if ($current === 'stripe') {
                return true; // Already converted by an earlier request.
            }
            if ($current !== $placeholder) {
                return false; // The customer picked another gateway.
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

                // Add the fee while the invoice still uses the placeholder.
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
        } catch (Throwable $e) {
            // A failed conversion leaves the placeholder in place, so no card
            // can be charged. Support should read this log entry first.
            wlx_invoice_first_log("Invoice #{$invoiceId}: conversion blocked: " . $e->getMessage());
            return false;
        }

        // The invoice is ready. A problem below must not stop the customer.
        try {
            wlx_invoice_first_align_records($invoiceId, 0, (int)$original->userid);
        } catch (Throwable $e) {
            wlx_invoice_first_log("Invoice #{$invoiceId}: renewal records not updated: " . $e->getMessage());
        }
        wlx_invoice_first_log(
            "Invoice #{$invoiceId}: " . ($status === 'Paid' ? 'already Paid, no fee applied' : 'surcharge applied')
            . '; gateway now Stripe.'
        );
        return true;
    }
}

/**
 * Point the order, services, addons, domains and client default at the real
 * gateway, so renewals never use the placeholder. Only records that still
 * hold the placeholder are changed.
 */
if (!function_exists('wlx_invoice_first_align_records')) {
    function wlx_invoice_first_align_records(int $invoiceId, int $orderId, int $clientId): void
    {
        $placeholder = 'wlxstripeinvoice';
        $orderIds = $orderId > 0 ? [$orderId] : [];
        $byType = ['Hosting' => [], 'Addon' => [], 'Domain' => []];
        if ($invoiceId > 0) {
            foreach (Capsule::table('tblorders')->where('invoiceid', $invoiceId)->pluck('id') as $id) {
                $orderIds[] = (int)$id;
            }
            $items = Capsule::table('tblinvoiceitems')->where('invoiceid', $invoiceId)
                ->where('relid', '>', 0)->get(['type', 'relid']);
            foreach ($items as $item) {
                $type = strpos((string)$item->type, 'Domain') === 0 ? 'Domain' : (string)$item->type;
                if (isset($byType[$type])) {
                    $byType[$type][] = (int)$item->relid;
                }
            }
        }
        $orderIds = array_values(array_unique($orderIds));
        if ($orderIds) {
            Capsule::table('tblorders')->whereIn('id', $orderIds)
                ->where('paymentmethod', $placeholder)
                ->update(['paymentmethod' => 'stripe']);
        }

        $targets = [
            ['tblhosting', 'Hosting', 'UpdateClientProduct', 'serviceid'],
            ['tbldomains', 'Domain', 'UpdateClientDomain', 'domainid'],
            ['tblhostingaddons', 'Addon', null, null],
        ];
        foreach ($targets as [$table, $type, $command, $idField]) {
            if (!Capsule::schema()->hasColumn($table, 'paymentmethod')) {
                continue;
            }
            $ids = [];
            foreach (['orderid' => $orderIds, 'id' => array_unique($byType[$type])] as $column => $values) {
                if ($values) {
                    foreach (Capsule::table($table)->whereIn($column, $values)
                        ->where('paymentmethod', $placeholder)->pluck('id') as $id) {
                        $ids[(int)$id] = (int)$id;
                    }
                }
            }
            if (!$ids) {
                continue;
            }
            if ($command === null) {
                Capsule::table($table)->whereIn('id', array_values($ids))
                    ->update(['paymentmethod' => 'stripe']);
                continue;
            }
            foreach ($ids as $id) {
                $updated = localAPI($command, [$idField => $id, 'paymentmethod' => 'stripe']);
                if (($updated['result'] ?? '') !== 'success') {
                    wlx_invoice_first_log("{$type} #{$id} payment method update failed.");
                }
            }
        }

        // Set the client's default only if WHMCS chose our placeholder.
        if ($clientId > 0) {
            $clientDefault = (string)Capsule::table('tblclients')
                ->where('id', $clientId)->value('defaultgateway');
            if ($clientDefault === $placeholder) {
                $updated = localAPI('UpdateClient', ['clientid' => $clientId, 'paymentmethod' => 'stripe']);
                if (($updated['result'] ?? '') !== 'success') {
                    wlx_invoice_first_log("Client #{$clientId} default gateway update failed.");
                }
            }
        }
    }
}

if (!function_exists('wlx_invoice_first_open_invoice')) {
    function wlx_invoice_first_open_invoice(int $invoiceId, array $vars): void
    {
        $root = rtrim((string)($vars['WEB_ROOT'] ?? ''), '/');
        header('Location: ' . $root . '/viewinvoice.php?id=' . $invoiceId, true, 302);
        exit;
    }
}

/**
 * v1.2: an unpaid invoice KEEPS the placeholder here.
 *
 * Until v1.1 the gateway was changed to Stripe at this point, while WHMCS was
 * still finishing the checkout. WHMCS then saw a card gateway and charged the
 * customer's saved card at once, before the customer reached the invoice. The
 * change now happens when the customer opens the invoice (see below).
 */
add_hook('AfterShoppingCartCheckout', 1, static function (array $vars): void {
    $paymentMethod = strtolower((string)($vars['PaymentMethod'] ?? $vars['paymentmethod'] ?? ''));
    if ($paymentMethod !== 'wlxstripeinvoice') {
        return;
    }
    $invoiceId = (int)($vars['InvoiceID'] ?? $vars['invoiceid'] ?? 0);
    $orderId = (int)($vars['OrderID'] ?? $vars['orderid'] ?? 0);
    try {
        if ($invoiceId <= 0) {
            // Free order: nothing to pay, but renewals need the real gateway.
            $clientId = (int)Capsule::table('tblorders')->where('id', $orderId)->value('userid');
            wlx_invoice_first_align_records(0, $orderId, $clientId);
            return;
        }
        $status = (string)Capsule::table('tblinvoices')->where('id', $invoiceId)->value('status');
        if ($status === 'Paid') {
            // Fully covered by account credit: no charge can follow.
            wlx_invoice_first_convert($invoiceId);
        }
    } catch (Throwable $e) {
        wlx_invoice_first_log("Invoice #{$invoiceId}, order #{$orderId}: " . $e->getMessage());
    }
});

/**
 * v1.2: after checkout, go straight to the invoice instead of the WHMCS
 * "order complete" page. Runs after WHMCS has finished the order.
 */
add_hook('ClientAreaPageCart', 1, static function (array $vars): array {
    $invoiceId = (int)($vars['invoiceid'] ?? 0);
    if (($vars['templatefile'] ?? '') !== 'complete' || $invoiceId <= 0) {
        return [];
    }
    $invoice = Capsule::table('tblinvoices')->where('id', $invoiceId)->first(['status', 'paymentmethod']);
    if ($invoice && $invoice->status === 'Unpaid' && $invoice->paymentmethod === 'wlxstripeinvoice') {
        wlx_invoice_first_open_invoice($invoiceId, $vars);
    }
    return [];
});

/**
 * v1.2: the customer has opened the invoice. Add the fee, enable Stripe and
 * reload once, so that the page shows the final total and the card button.
 * Runs before the fee hooks (lowest priority number first). It also covers
 * invoices made outside the cart, such as "add funds".
 */
add_hook('ClientAreaPageViewInvoice', -100, static function (array $vars): array {
    $invoiceId = (int)($vars['invoiceid'] ?? ($_GET['id'] ?? 0));
    if ($invoiceId <= 0 || !empty($vars['invalidInvoiceIdRequested'])) {
        return [];
    }
    $invoice = Capsule::table('tblinvoices')->where('id', $invoiceId)->first(['status', 'paymentmethod']);
    if (!$invoice || $invoice->paymentmethod !== 'wlxstripeinvoice'
        || !in_array($invoice->status, ['Unpaid', 'Payment Pending'], true)) {
        return [];
    }
    // Reload only after a stored change; a failure must not cause a loop.
    if (wlx_invoice_first_convert($invoiceId)) {
        wlx_invoice_first_open_invoice($invoiceId, $vars);
    }
    return [];
});

/**
 * v1.2: an invoice settled in another way (for example, marked paid by staff)
 * before the customer opened it must not leave the placeholder on renewals.
 */
add_hook('InvoicePaid', 50, static function (array $vars): void {
    $invoiceId = (int)($vars['invoiceid'] ?? 0);
    try {
        $invoice = Capsule::table('tblinvoices')->where('id', $invoiceId)->first(['userid', 'paymentmethod']);
        if ($invoice && $invoice->paymentmethod === 'wlxstripeinvoice') {
            wlx_invoice_first_align_records($invoiceId, 0, (int)$invoice->userid);
        }
    } catch (Throwable $e) {
        wlx_invoice_first_log("Invoice #{$invoiceId}: " . $e->getMessage());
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
