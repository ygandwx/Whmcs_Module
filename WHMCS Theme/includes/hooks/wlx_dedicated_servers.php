<?php

use WHMCS\Database\Capsule;

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly.');
}

/*
 * Legacy fallback for products without recognizable visible bandwidth text.
 *
 * Keys are the group codes shown in the list (HK, SG, JP, US ...); 'default'
 * covers any other group. Visible specifications take priority; a bandwidth=
 * line in hidden metadata overrides only these fallback values, for example:
 *
 * <!--WLX
 * bandwidth=10 TB @ 1 Gbps
 * -->
 */
if (!function_exists('wlxV47BandwidthDefaults')) {
    function wlxV47BandwidthDefaults()
    {
        return array(
            'default' => '20 TB @ 1 Gbps',
            'HK' => '20 TB @ 1 Gbps',
        );
    }
}

if (!function_exists('wlxV15ParseMetadata')) {
    /**
     * Read a hidden metadata block from the WHMCS product description.
     *
     * Supported format:
     * <!--WLX
     * memory=192 GB DDR5
     * storage=1 x 4 TB NVMe
     * deploy=Instant Deploy
     * -->
     *
     * Optional keys: bandwidth= (Bandwidth column, overrides the group
     * default above), gpu= (GPU tag next to the server name, e.g. RTX 4070),
     * server= and detail= (Server column text).
     */
    function wlxV15ParseMetadata($description)
    {
        $metadata = array();
        $block = '';

        if (preg_match('/<!--\s*WLX\s*(.*?)-->/is', (string) $description, $matches)) {
            $block = $matches[1];
        } elseif (preg_match('/\[WLX\](.*?)\[\/WLX\]/is', (string) $description, $matches)) {
            $block = $matches[1];
        }

        if ($block === '') {
            return $metadata;
        }

        foreach (preg_split('/\R/', $block) as $line) {
            if (!preg_match('/^\s*([a-z0-9_-]+)\s*[:=]\s*(.*?)\s*$/i', $line, $parts)) {
                continue;
            }

            $key = strtolower(str_replace('-', '_', trim($parts[1])));
            $value = trim(html_entity_decode(strip_tags($parts[2]), ENT_QUOTES, 'UTF-8'));
            if ($value !== '') {
                $metadata[$key] = $value;
            }
        }

        return $metadata;
    }
}

if (!function_exists('wlxV15DescriptionText')) {
    function wlxV15DescriptionText($description)
    {
        $text = preg_replace('/<!--.*?-->/s', '', (string) $description);
        $text = preg_replace('/\[WLX\].*?\[\/WLX\]/is', '', $text);
        $text = preg_replace('/<\s*br\s*\/?>/i', "\n", $text);
        $text = preg_replace('/<\/\s*(?:p|li|div|tr)\s*>/i', "\n", $text);
        $text = html_entity_decode(strip_tags($text), ENT_QUOTES, 'UTF-8');
        $text = str_replace("\xC2\xA0", ' ', $text);
        return preg_replace('/[\t ]+/', ' ', $text);
    }
}

if (!function_exists('wlxV15DescriptionLines')) {
    function wlxV15DescriptionLines($description)
    {
        $lines = preg_split('/\R+|[\x{2022}\x{00B7}]/u', wlxV15DescriptionText($description));
        $result = array();

        foreach ($lines as $line) {
            $line = trim(preg_replace('/^[\s\x{2022}\x{00B7}\-*]+/u', '', $line));
            if ($line !== '') {
                $result[] = $line;
            }
        }

        return $result;
    }
}

if (!function_exists('wlxV15ExtractMemory')) {
    function wlxV15ExtractMemory($description)
    {
        foreach (wlxV15DescriptionLines($description) as $line) {
            if (!preg_match('/\b(?:memory|RAM|DDR[45])\b|内存|記憶體|內存/iu', $line)) {
                continue;
            }

            if (preg_match('/\b(\d+(?:\.\d+)?)\s*(GB|TB)\b/i', $line, $matches)) {
                $amount = (float) $matches[1];
                $number = floor($amount) == $amount ? (string) (int) $amount : rtrim(rtrim(number_format($amount, 3, '.', ''), '0'), '.');
                $generation = preg_match('/\b(DDR[45])\b/i', $line, $ddr) ? ' ' . strtoupper($ddr[1]) : '';
                return $number . strtoupper($matches[2]) . $generation;
            }
        }

        return '';
    }
}

if (!function_exists('wlxV15CleanStorageLine')) {
    function wlxV15CleanStorageLine($line)
    {
        $line = trim((string) $line);
        $line = preg_replace('/\s+SSD\s+Storage\s*$/i', '', $line);
        $line = preg_replace('/\s+Storage\s*$/i', '', $line);
        $line = preg_replace('/\s+SSD\s*$/i', '', $line);
        $line = preg_replace('/\s*[xX×]\s*/u', ' × ', $line);
        $line = preg_replace('/(\d)\s*(GB|TB)\b/i', '$1 $2', $line);
        return trim(preg_replace('/\s+/', ' ', $line));
    }
}

if (!function_exists('wlxV15ExtractStorage')) {
    function wlxV15ExtractStorage($description)
    {
        $matches = array();

        foreach (wlxV15DescriptionLines($description) as $line) {
            if (stripos($line, 'memory') !== false) {
                continue;
            }
            if (!preg_match('/\b\d+(?:\.\d+)?\s*(?:GB|TB)\b/i', $line)) {
                continue;
            }
            if (!preg_match('/\b(?:Storage|NVMe|SSD|HDD|SATA|SAS)\b|U\.2/i', $line)) {
                continue;
            }

            $cleaned = wlxV15CleanStorageLine($line);
            if ($cleaned !== '' && !in_array($cleaned, $matches, true)) {
                $matches[] = $cleaned;
            }
        }

        return implode(' + ', array_slice($matches, 0, 3));
    }
}

if (!function_exists('wlxV15ExtractNetwork')) {
    function wlxV15ExtractNetwork($description, $unlimitedLabel = 'Unlimited', $transferLabel = 'Transfer')
    {
        foreach (wlxV15DescriptionLines($description) as $line) {
            // Preserve the visible wording of unmetered plans, even without
            // a Bandwidth label. "Dedicated" alone does not mean unlimited.
            if (preg_match('/\b(?:Unmetered|Unlimited)\b/i', $line)) {
                return $line;
            }
            if (!preg_match('/\bBandwidth\b/i', $line)) {
                continue;
            }
            if (!preg_match('/\b(\d+(?:\.\d+)?)\s*(Mbps|Gbps)\b/i', $line, $matches)) {
                continue;
            }

            $amount = (float) $matches[1];
            $number = floor($amount) == $amount ? (string) (int) $amount : rtrim(rtrim(number_format($amount, 3, '.', ''), '0'), '.');
            $speed = $number . ucfirst(strtolower($matches[2]));
            if (preg_match('/\b(\d+(?:\.\d+)?)\s*(TB|GB|MB|PB)\b/i', $line, $transfer)) {
                return $transfer[1] . strtoupper($transfer[2]) . ' @ ' . $speed;
            }

            return $speed;
        }

        return '';
    }
}

if (!function_exists('wlxV50ExtractDelivery')) {
    function wlxV50ExtractDelivery($description)
    {
        foreach (wlxV15DescriptionLines($description) as $line) {
            // Stop at the first time unit in the Delivery clause; do not
            // accidentally pick up a support response time in a later sentence.
            if (preg_match('/\bDelivery\b[^.!?;\r\n]*?\b(\d+(?:\s*(?:[-–—−]|to)\s*\d+)?)\s*((?:(?:business|working|calendar)\s+)?)(days?|hours?)\b/iu', $line, $matches)) {
                $duration = preg_replace('/\s*(?:[-–—−]|to)\s*/iu', '-', $matches[1]);
                return 'Delivery in ' . $duration . ' ' . strtolower($matches[2]) . ucfirst(strtolower($matches[3]));
            }
        }

        return '';
    }
}

if (!function_exists('wlxV15ExtractLabel')) {
    function wlxV15ExtractLabel($description, array $labels)
    {
        $text = wlxV15DescriptionText($description);
        $quotedLabels = array_map(function ($label) {
            return preg_quote($label, '/');
        }, $labels);
        $pattern = '/(?:^|\R)\s*(?:' . implode('|', $quotedLabels) . ')\s*[:=\-]\s*([^\r\n]+)/iu';

        if (preg_match($pattern, $text, $matches)) {
            return trim($matches[1]);
        }

        return '';
    }
}

if (!function_exists('wlxV15GroupIdentity')) {
    function wlxV15GroupIdentity($name)
    {
        $name = trim((string) $name);
        $code = '';

        if (preg_match('/^\s*\[([a-z0-9]{2,6})\]\s*/i', $name, $matches)) {
            $code = strtoupper($matches[1]);
            $name = preg_replace('/^\s*\[[a-z0-9]{2,6}\]\s*/i', '', $name);
        }

        $location = preg_replace('/\bdedicated\s+servers?\b|\bdedicated\b/i', '', $name);
        $location = trim(preg_replace('/\s+/', ' ', $location), " \t\n\r\0\x0B-–—|:/");
        if ($location === '') {
            $location = $name;
        }

        // "HK, CN" or "HK Hong Kong": a leading 2-3 letter uppercase code.
        if ($code === '' && preg_match('/^([A-Z]{2,3})(?:[\s,\/|-]|$)/', $location, $matches)) {
            $code = $matches[1];
        }

        if ($code === '') {
            preg_match_all('/[\p{L}\p{N}]+/u', $location, $words);
            foreach (array_slice($words[0], 0, 3) as $word) {
                $code .= function_exists('mb_substr') ? mb_substr($word, 0, 1, 'UTF-8') : substr($word, 0, 1);
            }
            $code = strtoupper($code ?: 'DC');
        }

        return array($location, $code);
    }
}

if (!function_exists('wlxV15FormatPrice')) {
    function wlxV15FormatPrice($amount, $currencyId)
    {
        if (function_exists('formatCurrency')) {
            try {
                return (string) formatCurrency((float) $amount, (int) $currencyId);
            } catch (Throwable $exception) {
                // Use the conservative fallback below.
            }
        }

        return '$' . number_format((float) $amount, 2);
    }
}

if (!function_exists('wlxV47ShortPrice')) {
    /**
     * "$199.00 USD" -> array('$199', 'USD'); "HK$1,580.50" -> array('HK$1,580.50', '').
     * Text without digits ("Contact us") is returned unchanged.
     */
    function wlxV47ShortPrice($formatted)
    {
        $formatted = trim((string) $formatted);
        if (!preg_match('/\d/', $formatted)) {
            return array($formatted, '');
        }

        $code = '';
        if (preg_match('/^(.*?\d.*?)\s+([A-Z]{3})$/', $formatted, $matches)) {
            $formatted = $matches[1];
            $code = $matches[2];
        }

        return array(preg_replace('/[.,]00(?=\D*$)/', '', $formatted), $code);
    }
}

if (!function_exists('wlxV47QuoteCpu')) {
    // Processor key understood by the quote form (?cpu=), or '' when unknown.
    function wlxV47QuoteCpu($server)
    {
        $compact = strtolower(preg_replace('/\s+/', '', (string) $server));
        foreach (array('285hx', '9955hx', '9950x', '5950x', '7663', '7b13') as $key) {
            if (strpos($compact, $key) !== false) {
                return $key;
            }
        }

        return '';
    }
}

if (!function_exists('wlxV15ProductPrice')) {
    function wlxV15ProductPrice($productType, $pricing, $currencyId, array $language = array())
    {
        $translate = function ($key, $fallback) use ($language) {
            return isset($language[$key]) && $language[$key] !== '' ? $language[$key] : $fallback;
        };
        $result = array(
            'price' => $translate('wlxV16PriceContact', 'Contact us'),
            'billingNote' => '',
            'setupFee' => '',
            // Used to sort the list and to decide whether "/mo" is shown.
            'amount' => PHP_INT_MAX,
            'perMonth' => false,
        );

        if (!$pricing) {
            return $result;
        }

        if ($productType === 'free') {
            $result['price'] = $translate('wlxV16PriceFree', 'Free');
            $result['amount'] = 0;
            return $result;
        }

        if ($productType === 'onetime') {
            if (isset($pricing->monthly) && (float) $pricing->monthly >= 0) {
                $result['price'] = wlxV15FormatPrice((float) $pricing->monthly, $currencyId);
                $result['billingNote'] = $translate('wlxV16BillingOneTime', 'one-time');
                $result['amount'] = (float) $pricing->monthly;
                if (isset($pricing->msetupfee) && (float) $pricing->msetupfee > 0) {
                    $result['setupFee'] = wlxV15FormatPrice((float) $pricing->msetupfee, $currencyId);
                }
            }
            return $result;
        }

        $cycles = array(
            array('field' => 'monthly', 'setup' => 'msetupfee', 'months' => 1, 'noteKey' => '', 'note' => ''),
            array('field' => 'quarterly', 'setup' => 'qsetupfee', 'months' => 3, 'noteKey' => 'wlxV16BillingQuarterly', 'note' => 'billed quarterly'),
            array('field' => 'semiannually', 'setup' => 'ssetupfee', 'months' => 6, 'noteKey' => 'wlxV16BillingSemiAnnually', 'note' => 'billed semi-annually'),
            array('field' => 'annually', 'setup' => 'asetupfee', 'months' => 12, 'noteKey' => 'wlxV16BillingAnnually', 'note' => 'billed annually'),
            array('field' => 'biennially', 'setup' => 'bsetupfee', 'months' => 24, 'noteKey' => 'wlxV16BillingBiennially', 'note' => 'billed biennially'),
            array('field' => 'triennially', 'setup' => 'tsetupfee', 'months' => 36, 'noteKey' => 'wlxV16BillingTriennially', 'note' => 'billed triennially'),
        );

        foreach ($cycles as $cycle) {
            $field = $cycle['field'];
            if (!isset($pricing->{$field}) || (float) $pricing->{$field} < 0) {
                continue;
            }

            $monthlyEquivalent = (float) $pricing->{$field} / $cycle['months'];
            $result['price'] = wlxV15FormatPrice($monthlyEquivalent, $currencyId);
            $result['billingNote'] = $cycle['noteKey'] ? $translate($cycle['noteKey'], $cycle['note']) : '';
            $result['amount'] = $monthlyEquivalent;
            $result['perMonth'] = true;
            $setupField = $cycle['setup'];
            if (isset($pricing->{$setupField}) && (float) $pricing->{$setupField} > 0) {
                $result['setupFee'] = wlxV15FormatPrice((float) $pricing->{$setupField}, $currencyId);
            }
            break;
        }

        return $result;
    }
}

if (!function_exists('wlxV29BuildDedicatedGroups')) {
function wlxV29BuildDedicatedGroups($vars)
{
    // Themes that render the inventory: WLX, WLX 2026 and WLX Cloud.
    if (isset($vars['template']) && !in_array(strtolower((string) $vars['template']), array('wlx', 'wlx2026', 'wlxcloud'), true)) {
        return array();
    }

    try {
        $language = isset($vars['LANG']) && is_array($vars['LANG']) ? $vars['LANG'] : array();
        $translate = function ($key, $fallback) use ($language) {
            return isset($language[$key]) && $language[$key] !== '' ? $language[$key] : $fallback;
        };

        $groupRows = Capsule::table('tblproductgroups')
            ->where('hidden', 0)
            ->whereRaw('LOWER(name) LIKE ?', array('%dedicated%'))
            ->orderBy('order', 'asc')
            ->orderBy('id', 'asc')
            ->get(array('id', 'name'));

        if ($groupRows->isEmpty()) {
            return array('wlxDedicatedGroups' => array());
        }

        $groupIds = $groupRows->pluck('id')->map(function ($id) {
            return (int) $id;
        })->all();

        $productRows = Capsule::table('tblproducts')
            ->whereIn('gid', $groupIds)
            ->where('hidden', 0)
            ->orderBy('order', 'asc')
            ->orderBy('id', 'asc')
            ->get(array('id', 'gid', 'paytype', 'name', 'description', 'stockcontrol', 'qty'));

        $productIds = $productRows->pluck('id')->map(function ($id) {
            return (int) $id;
        })->all();

        $clientId = isset($_SESSION['uid']) ? (int) $_SESSION['uid'] : 0;
        $currencyData = function_exists('getCurrency') ? getCurrency($clientId) : array('id' => 1);
        $currencyId = isset($_SESSION['currency']) && (int) $_SESSION['currency'] > 0
            ? (int) $_SESSION['currency']
            : (int) (isset($currencyData['id']) ? $currencyData['id'] : 1);

        $pricingByProduct = array();
        if (!empty($productIds)) {
            $pricingRows = Capsule::table('tblpricing')
                ->where('type', 'product')
                ->where('currency', $currencyId)
                ->whereIn('relid', $productIds)
                ->get();

            foreach ($pricingRows as $pricingRow) {
                $pricingByProduct[(int) $pricingRow->relid] = $pricingRow;
            }
        }

        $bandwidthDefaults = wlxV47BandwidthDefaults();
        $groupCodes = array();
        foreach ($groupRows as $group) {
            list(, $groupCode) = wlxV15GroupIdentity($group->name);
            $groupCodes[(int) $group->id] = $groupCode;
        }

        $productsByGroup = array();
        foreach ($productRows as $product) {
            $metadata = wlxV15ParseMetadata($product->description);
            $productName = trim((string) $product->name);
            $nameParts = preg_split('/\s*\|\s*/', $productName, 2);

            if (count($nameParts) === 1 && preg_match('/^(.*?)\s*\(([^()]*)\)\s*$/u', $productName, $nameMatches)) {
                $nameParts[0] = trim($nameMatches[1]);
                $nameParts[1] = trim(preg_replace('/\s*\/\s*/', ' / ', $nameMatches[2]));
            }

            $server = isset($metadata['server']) ? $metadata['server'] : $nameParts[0];
            $detail = isset($metadata['detail'])
                ? $metadata['detail']
                : (isset($metadata['cpu']) ? $metadata['cpu'] : (isset($nameParts[1]) ? $nameParts[1] : ''));
            // "8P+16E+4070": the trailing number is the GPU, shown as its own tag.
            $gpu = isset($metadata['gpu']) ? $metadata['gpu'] : '';
            if (preg_match('/\s*\+\s*((?:RTX\s*)?[2-5]0[5-9]0(?:\s*Ti)?(?:\s*Super)?)\s*$/i', $detail, $gpuMatch)) {
                if ($gpu === '') {
                    $gpu = preg_match('/^RTX/i', $gpuMatch[1]) ? $gpuMatch[1] : 'RTX ' . $gpuMatch[1];
                }
                $detail = trim(substr($detail, 0, -strlen($gpuMatch[0])));
            }
            // "8P+16E" -> "24 Cores (8P+16E)" to match the other rows.
            if (preg_match('/^(\d+)\s*P\s*\+\s*(\d+)\s*E$/i', $detail, $coreMatch)) {
                $detail = ((int) $coreMatch[1] + (int) $coreMatch[2]) . ' Cores (' . (int) $coreMatch[1] . 'P+' . (int) $coreMatch[2] . 'E)';
            }

            $groupCode = isset($groupCodes[(int) $product->gid]) ? $groupCodes[(int) $product->gid] : '';
            $parsedBandwidth = wlxV15ExtractNetwork($product->description);
            if ($parsedBandwidth !== '') {
                $bandwidth = $parsedBandwidth;
            } elseif (isset($metadata['bandwidth'])) {
                $bandwidth = $metadata['bandwidth'];
            } elseif (isset($metadata['network'])) {
                $bandwidth = $metadata['network'];
            } elseif ($groupCode !== '' && isset($bandwidthDefaults[$groupCode])) {
                $bandwidth = $bandwidthDefaults[$groupCode];
            } else {
                $bandwidth = isset($bandwidthDefaults['default']) ? $bandwidthDefaults['default'] : '';
            }

            $memory = wlxV15ExtractMemory($product->description);
            if ($memory === '' && isset($metadata['memory'])) {
                $memory = $metadata['memory'];
            }
            $storage = isset($metadata['storage']) ? $metadata['storage'] : wlxV15ExtractStorage($product->description);
            $stockControlled = (bool) $product->stockcontrol;
            $quantity = (int) $product->qty;
            $available = !$stockControlled || $quantity > 0;
            if (!$stockControlled || $quantity >= 6) {
                $stockState = 'in';
                $stockClass = '';
            } elseif ($quantity <= 0) {
                $stockState = 'out';
                $stockClass = 'is-out';
            } else {
                $stockState = 'low';
                $stockClass = 'is-low';
            }

            // Only rows that can be ordered show a delivery time; sold-out rows
            // carry a single "Restocking" state in the price column.
            $deploy = '';
            if ($available) {
                $deploy = wlxV50ExtractDelivery($product->description);
                if ($deploy === '') {
                    $deploy = $translate('wlxV50DeliveryIn1Hour', 'Delivery in 1 hour');
                }
            }

            $priceData = wlxV15ProductPrice(
                strtolower((string) $product->paytype),
                isset($pricingByProduct[(int) $product->id]) ? $pricingByProduct[(int) $product->id] : null,
                $currencyId,
                $language
            );

            $groupId = (int) $product->gid;
            if (!isset($productsByGroup[$groupId])) {
                $productsByGroup[$groupId] = array();
            }
            $productsByGroup[$groupId][] = array_merge(array(
                'id' => (int) $product->id,
                'server' => $server ?: $product->name,
                'detail' => $detail,
                'memory' => $memory ?: '—',
                'storage' => $storage ?: '—',
                'bandwidth' => $bandwidth,
                'gpu' => $gpu,
                'quoteCpu' => wlxV47QuoteCpu($server),
                'order' => count($productsByGroup[$groupId]),
                'deploy' => $deploy,
                'available' => $available,
                /*
                 * Keep the stock state language-neutral. The inventory Smarty
                 * partial resolves the visible label from the active request's
                 * $LANG array so Home and Dedicated Servers can switch
                 * languages without rebuilding the database result.
                 */
                'stockState' => $stockState,
                'stockClass' => $stockClass,
            ), $priceData);
        }

        // Orderable first (in stock, then almost gone), sold out last; cheaper first within each.
        $stockRank = array('in' => 0, 'low' => 1, 'out' => 2);
        foreach ($productsByGroup as $groupId => $products) {
            foreach ($products as $index => $item) {
                list($productsByGroup[$groupId][$index]['priceShort'], $productsByGroup[$groupId][$index]['currency'])
                    = wlxV47ShortPrice($item['price']);
            }
            usort($productsByGroup[$groupId], function ($a, $b) use ($stockRank) {
                $rank = $stockRank[$a['stockState']] - $stockRank[$b['stockState']];
                if ($rank !== 0) {
                    return $rank;
                }
                if ($a['amount'] != $b['amount']) {
                    return $a['amount'] < $b['amount'] ? -1 : 1;
                }
                return $a['order'] - $b['order'];
            });
        }

        $groups = array();
        foreach ($groupRows as $group) {
            list($location, $code) = wlxV15GroupIdentity($group->name);
            $groupId = (int) $group->id;
            $currency = '';
            if (isset($productsByGroup[$groupId])) {
                foreach ($productsByGroup[$groupId] as $item) {
                    if ($item['currency'] !== '') {
                        $currency = $item['currency'];
                        break;
                    }
                }
            }
            $groups[] = array(
                'id' => $groupId,
                'name' => $group->name,
                'location' => $location,
                'code' => $code,
                'currency' => $currency,
                'subtitle' => $translate('wlxV16GroupSubtitle', 'Dedicated infrastructure'),
                'products' => isset($productsByGroup[$groupId]) ? $productsByGroup[$groupId] : array(),
            );
        }

        return array('wlxDedicatedGroups' => $groups);
    } catch (Throwable $exception) {
        return array('wlxDedicatedGroups' => array());
    }
}
}

if (!function_exists('wlxCloudBuildIpProducts')) {
    /**
     * IP and ASN products for the WLX Cloud theme ($wlxIpProducts), read from
     * visible product groups whose name mentions IP, ASN or LIR, plus the lowest
     * dedicated server price ($wlxDedicatedFrom).
     *
     * Size lines in the product description become a price list:
     *   IPv4 /24 — $1,200 / Year
     * Block lines become the available ranges:
     *   RIPE NCC IPv4 Blocks (/18 – /24)
     */
    function wlxCloudBuildIpProducts($vars, array $dedicatedGroups)
    {
        if (!isset($vars['template']) || strtolower((string) $vars['template']) !== 'wlxcloud') {
            return array();
        }

        $result = array('wlxIpProducts' => array(), 'wlxDedicatedFrom' => '');

        $lowest = null;
        foreach ($dedicatedGroups as $group) {
            foreach ($group['products'] as $item) {
                if (!$item['available'] || !$item['perMonth'] || ($lowest !== null && $item['amount'] >= $lowest)) {
                    continue;
                }
                $lowest = $item['amount'];
                $result['wlxDedicatedFrom'] = $item['priceShort'];
            }
        }

        try {
            $groupIds = array();
            foreach (Capsule::table('tblproductgroups')->where('hidden', 0)->orderBy('order', 'asc')->get(array('id', 'name')) as $group) {
                if (preg_match('/\b(?:ASN|IP|IPv4|IPv6|LIR)\b/i', $group->name) && !preg_match('/dedicated|transit/i', $group->name)) {
                    $groupIds[] = (int) $group->id;
                }
            }
            if (!$groupIds) {
                return $result;
            }

            $clientId = isset($_SESSION['uid']) ? (int) $_SESSION['uid'] : 0;
            $currencyData = function_exists('getCurrency') ? getCurrency($clientId) : array('id' => 1);
            $currencyId = isset($_SESSION['currency']) && (int) $_SESSION['currency'] > 0
                ? (int) $_SESSION['currency']
                : (int) (isset($currencyData['id']) ? $currencyData['id'] : 1);

            $products = Capsule::table('tblproducts')->whereIn('gid', $groupIds)->where('hidden', 0)
                ->orderBy('order', 'asc')->orderBy('id', 'asc')
                ->get(array('id', 'paytype', 'name', 'description', 'stockcontrol', 'qty'));

            $cycles = array(
                array('monthly', 'msetupfee', 'month', 1), array('quarterly', 'qsetupfee', '3 months', 3),
                array('semiannually', 'ssetupfee', '6 months', 6), array('annually', 'asetupfee', 'year', 12),
                array('biennially', 'bsetupfee', '2 years', 24), array('triennially', 'tsetupfee', '3 years', 36),
            );
            $icons = array('ipv4' => 'ip', 'ipv6' => 'layers', 'asn' => 'key');

            foreach ($products as $product) {
                $pricing = Capsule::table('tblpricing')->where('type', 'product')
                    ->where('currency', $currencyId)->where('relid', (int) $product->id)->first();
                $kind = preg_match('/IPv?6/i', $product->name) ? 'ipv6'
                    : (preg_match('/IPv?4/i', $product->name) ? 'ipv4'
                    : (preg_match('/\bASN?\b/i', $product->name) ? 'asn' : 'ip-' . (int) $product->id));

                $price = '';
                $cycleName = '';
                $setup = '';
                foreach ($cycles as $cycle) {
                    if (!$pricing || !isset($pricing->{$cycle[0]}) || (float) $pricing->{$cycle[0]} < 0) {
                        continue;
                    }
                    $price = wlxV15FormatPrice((float) $pricing->{$cycle[0]}, $currencyId);
                    $cycleName = strtolower((string) $product->paytype) === 'recurring' ? $cycle[2] : '';
                    if (isset($pricing->{$cycle[1]}) && (float) $pricing->{$cycle[1]} > 0) {
                        $setup = wlxV15FormatPrice((float) $pricing->{$cycle[1]}, $currencyId);
                    }
                    break;
                }

                $tiers = array();
                $ranges = array();
                $features = array();
                $summary = '';
                foreach (wlxV15DescriptionLines($product->description) as $line) {
                    if (preg_match('/^(?:IPv[46]\s*)?(\/\d{1,3})\s*[—–:-]+\s*(\S*\d[\d.,]*(?:\s?[A-Z]{3})?)\s*\/\s*([a-z]+)/iu', $line, $m)) {
                        $unit = strtolower($m[3]);
                        $tiers[] = array('size' => $m[1], 'price' => $m[2], 'cycle' => $unit === 'yr' ? 'year' : ($unit === 'mo' ? 'month' : $unit));
                    } elseif (preg_match('/^(.+?)\s+IPv[46]\s+Blocks?\s*\(([^)]+)\)/iu', $line, $m)) {
                        $ranges[] = array('registry' => $m[1], 'sizes' => $m[2]);
                    } elseif ($summary === '' && strlen($line) > 40) {
                        $summary = $line;
                    }
                    foreach (array('rpki' => '/\bRPKI\b/i', 'loa' => '/\bLOA\b/i', 'bgp' => '/\bBGP announcements?\b/i') as $feature => $pattern) {
                        if (preg_match($pattern, $line) && !in_array($feature, $features, true)) {
                            $features[] = $feature;
                        }
                    }
                }

                list($priceShort) = wlxV47ShortPrice($price);
                list($setupShort) = wlxV47ShortPrice($setup);
                $result['wlxIpProducts'][] = array(
                    'id' => (int) $product->id,
                    'kind' => $kind,
                    'icon' => isset($icons[$kind]) ? $icons[$kind] : 'ip',
                    'name' => $product->name,
                    'summary' => $summary,
                    'priceShort' => $priceShort,
                    'cycle' => $cycleName,
                    'setupFee' => $setupShort,
                    'tiers' => $tiers,
                    'ranges' => $ranges,
                    'features' => $features,
                    'available' => $price !== '' && (!(bool) $product->stockcontrol || (int) $product->qty > 0),
                );
            }
        } catch (Throwable $exception) {
            $result['wlxIpProducts'] = array();
        }

        return $result;
    }
}

if (!function_exists('wlxCloudPageVars')) {
    function wlxCloudPageVars($vars)
    {
        $dedicated = wlxV29BuildDedicatedGroups($vars);
        $groups = isset($dedicated['wlxDedicatedGroups']) ? $dedicated['wlxDedicatedGroups'] : array();
        return array_merge($dedicated, wlxCloudBuildIpProducts($vars, $groups));
    }
}

add_hook('ClientAreaPage', 1, function ($vars) {
    $requestPath = isset($_SERVER['REQUEST_URI'])
        ? (string) parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH)
        : '';

    // Pages that show live products (home, dedicated, GPU and IP services, solutions).
    if (
        strpos($requestPath, '/public/service/dedicated-servers') === false
        && strpos($requestPath, '/public/service/gpu-servers') === false
        && strpos($requestPath, '/public/service/lir-service') === false
        && strpos($requestPath, '/public/solutions') === false
        && strpos($requestPath, '/public/home') === false
    ) {
        return array();
    }

    return wlxCloudPageVars($vars);
});

add_hook('ClientAreaPageHome', 1, function ($vars) {
    return wlxCloudPageVars($vars);
});
