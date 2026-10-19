<?php

declare(strict_types=1);

use WHMCS\Database\Capsule;

/**
 * WLX Stripe invoice surcharge hook for WHMCS 8.13.
 *
 * This file does not modify or load the encrypted WHMCS Stripe module. It only
 * maintains a WHMCS invoice line while the selected gateway is Stripe and
 * removes the delimited fee note written by older hook versions.
 */

if (!defined('WHMCS')) {
    return;
}

if (!function_exists('wlx_stripe_fee_config')) {
    function wlx_stripe_fee_config(): array
    {
        return [
            // Change only the values in this array.
            'enabled' => true,
            'gateway' => 'stripe',
            'currency' => 'USD',
            'fixed_fee' => '0.50',
            'percentage_fee' => '3.90',
            'minimum_fee' => '0.00',
            'maximum_fee' => '0.00', // 0.00 means no maximum.
            'line_label' => 'Payment Processing Fee',
            'taxed' => false,
        ];
    }
}

if (!function_exists('wlx_stripe_fee_log')) {
    function wlx_stripe_fee_log(string $message): void
    {
        if (function_exists('logActivity')) {
            logActivity('[WLX Stripe Fee] ' . $message);
            return;
        }
        error_log('[WLX Stripe Fee] ' . $message);
    }
}

if (!function_exists('wlx_stripe_fee_money_to_cents')) {
    function wlx_stripe_fee_money_to_cents(string $amount): int
    {
        $amount = trim($amount);
        if (!preg_match('/^-?\d+(?:\.\d{1,2})?$/', $amount)) {
            throw new RuntimeException('Invalid monetary value: ' . $amount);
        }
        $negative = str_starts_with($amount, '-');
        $amount = ltrim($amount, '-');
        [$whole, $fraction] = array_pad(explode('.', $amount, 2), 2, '');
        $cents = ((int)$whole * 100) + (int)str_pad($fraction, 2, '0');
        return $negative ? -$cents : $cents;
    }
}

if (!function_exists('wlx_stripe_fee_cents_to_money')) {
    function wlx_stripe_fee_cents_to_money(int $cents): string
    {
        return number_format($cents / 100, 2, '.', '');
    }
}

if (!function_exists('wlx_stripe_fee_ensure_schema')) {
    function wlx_stripe_fee_ensure_schema(): void
    {
        $schema = Capsule::schema();
        if ($schema->hasTable('mod_wlx_stripe_fees')) {
            return;
        }
        $schema->create('mod_wlx_stripe_fees', static function ($table): void {
            $table->increments('id');
            $table->unsignedInteger('invoice_id')->unique();
            $table->unsignedInteger('line_item_id')->nullable();
            $table->unsignedBigInteger('amount_cents')->default(0);
            $table->unsignedBigInteger('balance_cents')->default(0);
            $table->string('config_hash', 64);
            $table->timestamps();
        });
    }
}

if (!function_exists('wlx_stripe_fee_get_invoice')) {
    function wlx_stripe_fee_get_invoice(int $invoiceId): array
    {
        $invoice = localAPI('GetInvoice', ['invoiceid' => $invoiceId]);
        if (($invoice['result'] ?? '') !== 'success') {
            throw new RuntimeException('Unable to load invoice #' . $invoiceId . '.');
        }
        return $invoice;
    }
}

if (!function_exists('wlx_stripe_fee_update_invoice')) {
    function wlx_stripe_fee_update_invoice(int $invoiceId, array $invoice, array $changes): void
    {
        $result = localAPI('UpdateInvoice', array_merge([
            'invoiceid' => $invoiceId,
            'status' => (string)($invoice['status'] ?? 'Unpaid'),
        ], $changes));
        if (($result['result'] ?? '') !== 'success') {
            throw new RuntimeException(
                'Unable to update Stripe surcharge: '
                . (string)($result['message'] ?? 'unknown WHMCS error')
            );
        }
    }
}

if (!function_exists('wlx_stripe_fee_strip_note')) {
    function wlx_stripe_fee_strip_note(string $notes): string
    {
        $notes = (string)preg_replace(
            '/(?:\h*\R)?\h*\[STRIPE_PAYMENT_FEE\][\s\S]*?\[\/STRIPE_PAYMENT_FEE\]\h*(?:\R+|\z)/i',
            '',
            $notes
        );
        return trim($notes);
    }
}

if (!function_exists('wlx_stripe_fee_clear')) {
    function wlx_stripe_fee_clear(int $invoiceId, array $invoice, array $config): array
    {
        if (!in_array((string)($invoice['status'] ?? ''), ['Unpaid', 'Payment Pending'], true)) {
            return $invoice;
        }

        $currentPrefix = trim((string)$config['line_label']) . ' (Credit Card)';
        $lineIds = Capsule::table('tblinvoiceitems')
            ->where('invoiceid', $invoiceId)
            ->where(static function ($query) use ($currentPrefix): void {
                $query->where('description', 'like', $currentPrefix . ' - %')
                    ->orWhere('description', $currentPrefix)
                    ->orWhere('description', 'like', 'Payment Processing Fee (Credit Card) - %')
                    ->orWhere('description', 'Payment Processing Fee (Credit Card)')
                    ->orWhere('description', 'Payment Processing Fee (Stripe)');
            })
            ->pluck('id')
            ->map(static fn ($id): int => (int)$id)
            ->all();

        if (Capsule::schema()->hasTable('mod_wlx_stripe_fees')) {
            $mappedId = (int)(Capsule::table('mod_wlx_stripe_fees')
                ->where('invoice_id', $invoiceId)
                ->value('line_item_id') ?? 0);
            if ($mappedId > 0) {
                $lineIds[] = $mappedId;
            }
        }
        $lineIds = array_values(array_unique(array_filter($lineIds)));

        $storedNotes = (string)(Capsule::table('tblinvoices')
            ->where('id', $invoiceId)
            ->value('notes') ?? '');
        $cleanNotes = wlx_stripe_fee_strip_note($storedNotes);
        if ($lineIds || $cleanNotes !== trim($storedNotes)) {
            $changes = ['notes' => $cleanNotes];
            if ($lineIds) {
                $changes['deletelineids'] = $lineIds;
            }
            wlx_stripe_fee_update_invoice($invoiceId, $invoice, $changes);
        }

        // Verify the authoritative database value because some custom invoice
        // hooks retain stale Local API/template notes during a gateway switch.
        $persistedNotes = (string)(Capsule::table('tblinvoices')
            ->where('id', $invoiceId)
            ->value('notes') ?? '');
        $verifiedNotes = wlx_stripe_fee_strip_note($persistedNotes);
        if ($verifiedNotes !== trim($persistedNotes)) {
            Capsule::table('tblinvoices')
                ->where('id', $invoiceId)
                ->update(['notes' => $verifiedNotes]);
        }
        if (Capsule::schema()->hasTable('mod_wlx_stripe_fees')) {
            Capsule::table('mod_wlx_stripe_fees')->where('invoice_id', $invoiceId)->delete();
        }

        return wlx_stripe_fee_get_invoice($invoiceId);
    }
}

if (!function_exists('wlx_stripe_fee_clear_antom_before_add')) {
    function wlx_stripe_fee_clear_antom_before_add(int $invoiceId): void
    {
        $root = dirname(__DIR__, 2);
        $bootstrap = $root . '/modules/gateways/antom/bootstrap.php';
        if (is_file($bootstrap)) {
            try {
                if (!function_exists('getGatewayVariables')) {
                    require_once $root . '/includes/gatewayfunctions.php';
                }
                require_once $bootstrap;
                \AntomWhmcs\Repository::ensureSchema();
                \AntomWhmcs\FeeManager::sync($invoiceId, getGatewayVariables('antom'), false);
                return;
            } catch (Throwable $e) {
                wlx_stripe_fee_log(
                    'Antom cleanup helper failed for invoice #' . $invoiceId
                    . '; using fallback cleanup: ' . $e->getMessage()
                );
            }
        }

        // Fallback for an older/missing Antom runtime. This removes only the
        // Antom module's delimited note and recognisable Antom fee items.
        $invoice = wlx_stripe_fee_get_invoice($invoiceId);
        $lineIds = Capsule::table('tblinvoiceitems')
            ->where('invoiceid', $invoiceId)
            ->where(static function ($query): void {
                $query->where('description', 'like', '%(Antom / Alipay+)')
                    ->orWhere('description', 'like', '%(Alipay) - USD %')
                    ->orWhere('description', 'like', '%[ANTOM-FEE]%');
            })
            ->pluck('id')
            ->map(static fn ($id): int => (int)$id)
            ->all();
        if (Capsule::schema()->hasTable('mod_antom_fees')) {
            $mappedId = (int)(Capsule::table('mod_antom_fees')
                ->where('invoice_id', $invoiceId)
                ->value('line_item_id') ?? 0);
            if ($mappedId > 0) {
                $lineIds[] = $mappedId;
            }
        }
        $lineIds = array_values(array_unique(array_filter($lineIds)));
        $notes = (string)(Capsule::table('tblinvoices')
            ->where('id', $invoiceId)
            ->value('notes') ?? '');
        $cleanNotes = (string)preg_replace(
            '/(?:\h*\R)?\h*\[ANTOM_PAYMENT_FEE\][\s\S]*?\[\/ANTOM_PAYMENT_FEE\]\h*(?:\R+|\z)/i',
            '',
            $notes
        );
        $cleanNotes = trim($cleanNotes);
        if ($lineIds || $cleanNotes !== trim($notes)) {
            $changes = ['notes' => $cleanNotes];
            if ($lineIds) {
                $changes['deletelineids'] = $lineIds;
            }
            wlx_stripe_fee_update_invoice($invoiceId, $invoice, $changes);
        }
        if (Capsule::schema()->hasTable('mod_antom_fees')) {
            Capsule::table('mod_antom_fees')->where('invoice_id', $invoiceId)->delete();
        }
    }
}

if (!function_exists('wlx_stripe_fee_sync')) {
    function wlx_stripe_fee_sync(int $invoiceId, bool $usingStripe): array
    {
        static $busy = [];
        if ($invoiceId <= 0 || isset($busy[$invoiceId])) {
            return [];
        }
        $busy[$invoiceId] = true;

        try {
            $config = wlx_stripe_fee_config();
            wlx_stripe_fee_ensure_schema();
            $invoice = wlx_stripe_fee_get_invoice($invoiceId);
            if (!in_array((string)($invoice['status'] ?? ''), ['Unpaid', 'Payment Pending'], true)) {
                return $invoice;
            }

            $fixedCents = wlx_stripe_fee_money_to_cents((string)$config['fixed_fee']);
            $percentage = max(0.0, min(100.0, (float)$config['percentage_fee']));
            $hasCharge = $fixedCents > 0 || $percentage > 0.0;
            if (!$usingStripe || !$config['enabled'] || !$hasCharge) {
                return wlx_stripe_fee_clear($invoiceId, $invoice, $config);
            }

            $currency = (string)(Capsule::table('tblinvoices')
                ->join('tblclients', 'tblclients.id', '=', 'tblinvoices.userid')
                ->join('tblcurrencies', 'tblcurrencies.id', '=', 'tblclients.currency')
                ->where('tblinvoices.id', $invoiceId)
                ->value('tblcurrencies.code') ?? '');
            if ($currency !== (string)$config['currency']) {
                throw new RuntimeException(
                    'Invoice currency ' . ($currency ?: '(unknown)')
                    . ' does not match configured surcharge currency ' . $config['currency'] . '.'
                );
            }

            // The Stripe hook runs before the Antom gateway-change hook. Remove
            // any Antom surcharge first so percentages never compound while the
            // customer switches from Antom to Stripe.
            wlx_stripe_fee_clear_antom_before_add($invoiceId);
            $invoice = wlx_stripe_fee_get_invoice($invoiceId);

            $configHash = hash('sha256', json_encode([
                'format_version' => 2,
                'currency' => $config['currency'],
                'fixed' => $fixedCents,
                'percentage' => $percentage,
                'minimum' => (string)$config['minimum_fee'],
                'maximum' => (string)$config['maximum_fee'],
                'label' => (string)$config['line_label'],
                'taxed' => (bool)$config['taxed'],
            ], JSON_UNESCAPED_SLASHES));
            $mapping = Capsule::table('mod_wlx_stripe_fees')
                ->where('invoice_id', $invoiceId)
                ->first();
            if ($mapping) {
                $lineExists = (int)$mapping->line_item_id > 0
                    && Capsule::table('tblinvoiceitems')->where('id', (int)$mapping->line_item_id)->exists();
                $currentBalance = wlx_stripe_fee_money_to_cents((string)($invoice['balance'] ?? '0'));
                if (
                    $lineExists
                    && hash_equals((string)$mapping->config_hash, $configHash)
                    && $currentBalance === (int)$mapping->balance_cents
                ) {
                    return $invoice;
                }
            }

            // Rebuild from the invoice balance without an old Stripe fee so
            // repeated page loads and changed settings cannot compound the fee.
            $invoice = wlx_stripe_fee_clear($invoiceId, $invoice, $config);
            $baseCents = max(0, wlx_stripe_fee_money_to_cents((string)($invoice['balance'] ?? '0')));
            $feeCents = $baseCents > 0
                ? $fixedCents + (int)round($baseCents * $percentage / 100)
                : 0;
            $minimumCents = wlx_stripe_fee_money_to_cents((string)$config['minimum_fee']);
            $maximumCents = wlx_stripe_fee_money_to_cents((string)$config['maximum_fee']);
            if ($feeCents > 0) {
                $feeCents = max($feeCents, $minimumCents);
                if ($maximumCents > 0) {
                    $feeCents = min($feeCents, $maximumCents);
                }
            }
            if ($feeCents <= 0) {
                return $invoice;
            }

       //     $description = trim((string)$config['line_label']) . ' (Credit Card) - '
        //        . (string)$config['currency'] . ' ' . wlx_stripe_fee_cents_to_money($fixedCents)
        //        . ' + ' . number_format($percentage, 2) . '%';
        
            $description = trim((string)$config['line_label']) . ' (Credit Card)';
            wlx_stripe_fee_update_invoice($invoiceId, $invoice, [
                'newitemdescription' => [$description],
                'newitemamount' => [wlx_stripe_fee_cents_to_money($feeCents)],
                'newitemtaxed' => [(bool)$config['taxed']],
            ]);

            $lineId = (int)(Capsule::table('tblinvoiceitems')
                ->where('invoiceid', $invoiceId)
                ->where('description', $description)
                ->orderByDesc('id')
                ->value('id') ?? 0);
            $updated = wlx_stripe_fee_get_invoice($invoiceId);
            $balanceCents = wlx_stripe_fee_money_to_cents((string)($updated['balance'] ?? '0'));
            Capsule::table('mod_wlx_stripe_fees')->updateOrInsert(
                ['invoice_id' => $invoiceId],
                [
                    'line_item_id' => $lineId ?: null,
                    'amount_cents' => $feeCents,
                    'balance_cents' => $balanceCents,
                    'config_hash' => $configHash,
                    'updated_at' => date('Y-m-d H:i:s'),
                    'created_at' => date('Y-m-d H:i:s'),
                ]
            );
            return $updated;
        } finally {
            unset($busy[$invoiceId]);
        }
    }
}

if (!function_exists('wlx_stripe_fee_handle')) {
    function wlx_stripe_fee_handle(int $invoiceId, ?string $selectedGateway = null): array
    {
        try {
            $config = wlx_stripe_fee_config();
            if ($selectedGateway === null) {
                $selectedGateway = (string)(Capsule::table('tblinvoices')
                    ->where('id', $invoiceId)
                    ->value('paymentmethod') ?? '');
            }
            return wlx_stripe_fee_sync(
                $invoiceId,
                strtolower($selectedGateway) === strtolower((string)$config['gateway'])
            );
        } catch (Throwable $e) {
            wlx_stripe_fee_log('Invoice #' . $invoiceId . ': ' . $e->getMessage());
            return [];
        }
    }
}

// Priority 0 is intentional. When moving from Stripe to Antom, the Stripe fee
// must be removed before the Antom hook calculates its own percentage.
add_hook('InvoiceChangeGateway', 0, static function (array $vars): void {
    wlx_stripe_fee_handle(
        (int)($vars['invoiceid'] ?? 0),
        (string)($vars['paymentmethod'] ?? '')
    );
});

// Covers orders, recurring invoices, and Add Funds invoices whose initial
// payment method is already Stripe and therefore never "changes" gateway.
add_hook('InvoiceCreation', 0, static function (array $vars): void {
    wlx_stripe_fee_handle((int)($vars['invoiceid'] ?? 0));
});

// Some creation paths expose the final balance only after InvoiceCreation.
// This idempotent fallback covers those paths before the client pays.
add_hook('InvoiceCreated', 0, static function (array $vars): void {
    wlx_stripe_fee_handle((int)($vars['invoiceid'] ?? 0));
});

// Self-heals old invoices, configuration-file changes, and AJAX themes. The
// mapping hash prevents unchanged invoice views from deleting/recreating items.
add_hook('ClientAreaPageViewInvoice', 0, static function (array $vars): array {
    $invoiceId = (int)($vars['invoiceid'] ?? ($_GET['id'] ?? 0));
    $updated = wlx_stripe_fee_handle($invoiceId);
    if (array_key_exists('notes', $updated)) {
        return ['notes' => (string)$updated['notes']];
    }
    return [];
});
