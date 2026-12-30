<?php
/**
 * Offline test for the invoice-first flow. No WHMCS, no Stripe, no network.
 * Setup:  composer require illuminate/database:^10   (in any empty folder)
 * Run:    php invoice_first_test.php /path/to/vendor/autoload.php [hook file]
 */
error_reporting(E_ALL & ~E_DEPRECATED);
require $argv[1];
use Illuminate\Database\Capsule\Manager;
class_alias(Manager::class, 'WHMCS\Database\Capsule');
use WHMCS\Database\Capsule;
define('WHMCS', true);

$db = new Manager();
$db->addConnection(['driver' => 'sqlite', 'database' => ':memory:']);
$db->setAsGlobal();
$s = Capsule::schema();
$s->create('tblinvoices', function ($t) { $t->increments('id'); $t->integer('userid'); $t->string('status'); $t->string('paymentmethod'); $t->text('notes')->nullable(); $t->decimal('credit')->default(0); $t->decimal('total')->default(0); });
$s->create('tblinvoiceitems', function ($t) { $t->increments('id'); $t->integer('invoiceid'); $t->string('type')->default(''); $t->integer('relid')->default(0); $t->string('description'); $t->decimal('amount'); });
$s->create('tblorders', function ($t) { $t->increments('id'); $t->integer('userid'); $t->integer('invoiceid'); $t->string('paymentmethod'); });
foreach (['tblhosting', 'tbldomains', 'tblhostingaddons'] as $n) $s->create($n, function ($t) { $t->increments('id'); $t->integer('orderid'); $t->string('paymentmethod'); });
$s->create('tblclients', function ($t) { $t->increments('id'); $t->integer('currency'); $t->string('defaultgateway'); });
$s->create('tblcurrencies', function ($t) { $t->increments('id'); $t->string('code'); });
Capsule::table('tblcurrencies')->insert([['code' => 'USD'], ['code' => 'HKD']]);

$hooks = []; $log = []; $redirect = null;
function add_hook($name, $prio, $fn) { $GLOBALS['hooks'][$name][] = [$prio, $fn]; }
function logActivity($m) { $GLOBALS['log'][] = $m; }
class Redirected extends Exception {}
function wlx_invoice_first_open_invoice(int $id, array $vars): void { throw new Redirected((string)$id); }
function run_hook($name, $vars) {
    $h = $GLOBALS['hooks'][$name] ?? [];
    usort($h, fn($a, $b) => $a[0] <=> $b[0]);
    foreach ($h as [$p, $fn]) $fn($vars);
}
function total($id) {
    $sum = (float)Capsule::table('tblinvoiceitems')->where('invoiceid', $id)->sum('amount');
    return $sum - (float)Capsule::table('tblinvoices')->where('id', $id)->value('credit');
}
function localAPI($cmd, $a) {
    if ($cmd === 'GetInvoice') {
        $i = Capsule::table('tblinvoices')->where('id', $a['invoiceid'])->first();
        return ['result' => 'success', 'status' => $i->status, 'notes' => (string)$i->notes, 'balance' => number_format($i->status === 'Paid' ? 0 : total($i->id), 2, '.', '')];
    }
    if ($cmd === 'UpdateInvoice') {
        foreach ($a['deletelineids'] ?? [] as $l) Capsule::table('tblinvoiceitems')->where('id', $l)->delete();
        foreach ($a['newitemdescription'] ?? [] as $k => $d) Capsule::table('tblinvoiceitems')->insert(['invoiceid' => $a['invoiceid'], 'description' => $d, 'amount' => $a['newitemamount'][$k]]);
        $u = array_intersect_key($a, ['paymentmethod' => 1, 'notes' => 1, 'status' => 1]);
        if ($u) Capsule::table('tblinvoices')->where('id', $a['invoiceid'])->update($u);
        return ['result' => 'success'];
    }
    $map = ['UpdateClientProduct' => ['tblhosting', 'serviceid', 'paymentmethod'], 'UpdateClientDomain' => ['tbldomains', 'domainid', 'paymentmethod'], 'UpdateClient' => ['tblclients', 'clientid', 'defaultgateway']];
    [$t, $id, $col] = $map[$cmd];
    Capsule::table($t)->where('id', $a[$id])->update([$col => $a['paymentmethod']]);
    return ['result' => 'success'];
}
$dir = dirname(__DIR__) . '/includes/hooks/';
require $dir . 'wlx_stripe_fee.php';
require $argv[2] ?? $dir . 'wlx_stripe_invoice_first.php';

/** Checkout as WHMCS does it: a card gateway with a saved card is charged at once. */
function checkout(string $gateway, bool $savedCard, float $price = 100.0, string $status = 'Unpaid', int $currency = 1): array {
    $c = Capsule::table('tblclients')->insertGetId(['currency' => $currency, 'defaultgateway' => $gateway]);
    $i = Capsule::table('tblinvoices')->insertGetId(['userid' => $c, 'status' => $status, 'paymentmethod' => $gateway]);
    $o = Capsule::table('tblorders')->insertGetId(['userid' => $c, 'invoiceid' => $i, 'paymentmethod' => $gateway]);
    $h = Capsule::table('tblhosting')->insertGetId(['orderid' => $o, 'paymentmethod' => $gateway]);
    $ad = Capsule::table('tblhostingaddons')->insertGetId(['orderid' => $o, 'paymentmethod' => $gateway]);
    $d = Capsule::table('tbldomains')->insertGetId(['orderid' => $o, 'paymentmethod' => $gateway]);
    Capsule::table('tblinvoiceitems')->insert(['invoiceid' => $i, 'type' => 'Hosting', 'relid' => $h, 'description' => 'Server', 'amount' => $price]);
    run_hook('InvoiceCreation', ['invoiceid' => $i]);
    run_hook('AfterShoppingCartCheckout', ['InvoiceID' => $i, 'OrderID' => $o, 'PaymentMethod' => $gateway, 'ServiceIDs' => [$h], 'AddonIDs' => [$ad], 'DomainIDs' => [$d]]);
    $inv = Capsule::table('tblinvoices')->find($i);
    $charged = $savedCard && $inv->paymentmethod === 'stripe' && $inv->status === 'Unpaid';
    $jump = visit('ClientAreaPageCart', ['templatefile' => 'complete', 'invoiceid' => $i]);
    return compact('c', 'i', 'o', 'h', 'ad', 'd', 'charged', 'jump');
}
function visit(string $hook, array $vars) { try { run_hook($hook, $vars); return null; } catch (Redirected $e) { return (int)$e->getMessage(); } }
function method($t, $id, $col = 'paymentmethod') { return Capsule::table($t)->where('id', $id)->value($col); }
function fees($i) { return Capsule::table('tblinvoiceitems')->where('invoiceid', $i)->where('description', 'like', 'Payment Processing Fee%')->pluck('amount')->map(fn($x) => (float)$x)->all(); }

$fail = 0;
function check(string $what, bool $ok) { echo ($ok ? 'PASS ' : 'FAIL ') . $what . "\n"; if (!$ok) $GLOBALS['fail']++; }

$x = checkout('wlxstripeinvoice', true);
check('saved card is NOT charged when the order is placed', !$x['charged']);
check('checkout goes to the invoice', $x['jump'] === $x['i']);
check('first invoice view converts and reloads', visit('ClientAreaPageViewInvoice', ['invoiceid' => $x['i']]) === $x['i']);
check('invoice now uses stripe', method('tblinvoices', $x['i']) === 'stripe');
check('one fee line of 4.40 on 100.00', fees($x['i']) === [4.4]);
check('order, service, addon, domain and client default use stripe', [method('tblorders', $x['o']), method('tblhosting', $x['h']), method('tblhostingaddons', $x['ad']), method('tbldomains', $x['d']), method('tblclients', $x['c'], 'defaultgateway')] === array_fill(0, 5, 'stripe'));
check('second view does not reload', visit('ClientAreaPageViewInvoice', ['invoiceid' => $x['i']]) === null);
check('still one fee line', fees($x['i']) === [4.4]);

$x = checkout('antom', true);
check('other gateways are untouched', !$x['charged'] && $x['jump'] === null && visit('ClientAreaPageViewInvoice', ['invoiceid' => $x['i']]) === null && method('tblinvoices', $x['i']) === 'antom' && fees($x['i']) === []);

$x = checkout('wlxstripeinvoice', true, 100, 'Paid');
check('order paid by credit: no fee, no charge, renewals use stripe', !$x['charged'] && $x['jump'] === null && fees($x['i']) === [] && method('tblhosting', $x['h']) === 'stripe');

$x = checkout('wlxstripeinvoice', true, 100, 'Unpaid', 2);
check('fee failure (HKD client): stays on placeholder, no loop, logged', visit('ClientAreaPageViewInvoice', ['invoiceid' => $x['i']]) === null && method('tblinvoices', $x['i']) === 'wlxstripeinvoice' && strpos(end($log), 'conversion blocked') !== false);

$c = Capsule::table('tblclients')->insertGetId(['currency' => 1, 'defaultgateway' => 'antom']);
$i = Capsule::table('tblinvoices')->insertGetId(['userid' => $c, 'status' => 'Unpaid', 'paymentmethod' => 'wlxstripeinvoice']);
Capsule::table('tblinvoiceitems')->insert(['invoiceid' => $i, 'type' => 'AddFunds', 'relid' => 0, 'description' => 'Add funds', 'amount' => 50]);
check('add-funds invoice becomes payable', visit('ClientAreaPageViewInvoice', ['invoiceid' => $i]) === $i && method('tblinvoices', $i) === 'stripe' && fees($i) === [2.45] && method('tblclients', $c, 'defaultgateway') === 'antom');

$x = checkout('wlxstripeinvoice', false);
Capsule::table('tblinvoices')->where('id', $x['i'])->update(['status' => 'Paid']);
run_hook('InvoicePaid', ['invoiceid' => $x['i']]);
check('marked paid by staff before viewing: renewals use stripe', method('tblhosting', $x['h']) === 'stripe');

$x = checkout('wlxstripeinvoice', false);
check('invoice of another customer is not converted', visit('ClientAreaPageViewInvoice', ['invoiceid' => $x['i'], 'invalidInvoiceIdRequested' => true]) === null && method('tblinvoices', $x['i']) === 'wlxstripeinvoice');

require dirname(__DIR__) . '/modules/gateways/wlxstripeinvoice.php';
$_SERVER['SCRIPT_NAME'] = '/cart.php';
check('gateway button opens the invoice', strpos(wlxstripeinvoice_link(['invoiceid' => 7, 'systemurl' => 'https://x.test/']), 'action="https://x.test/viewinvoice.php"') !== false);
$_SERVER['SCRIPT_NAME'] = '/viewinvoice.php';
check('gateway shows the notice on the invoice page', strpos(wlxstripeinvoice_link(['invoiceid' => 7]), 'alert-warning') !== false);

echo $fail ? "\n{$fail} failed\n" : "\nall passed\n";
exit($fail ? 1 : 0);
