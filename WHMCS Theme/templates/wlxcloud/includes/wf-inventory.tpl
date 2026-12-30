{* Live inventory from includes/hooks/wlx_dedicated_servers.php ($wlxDedicatedGroups).
   Params: mode = 'home' | 'full', preset = optional filter (all, amd, intel, gpu, large). *}
<div class="wf-inventory" data-wf-inventory{if $preset} data-wf-preset="{$preset}"{/if}>
{if !empty($wlxDedicatedGroups)}
    <div class="wf-filters">
        {if $mode == 'full'}
            <div class="wf-tabs" role="group" aria-label="{$LANG.wlxF_invFilter|default:'Filter servers'|escape}">
                <button type="button" class="wf-tab" data-wf-filter="all" aria-selected="true">{$LANG.wlxF_invAll|default:'All'}</button>
                <button type="button" class="wf-tab" data-wf-filter="amd" aria-selected="false">AMD</button>
                <button type="button" class="wf-tab" data-wf-filter="intel" aria-selected="false">Intel</button>
                <button type="button" class="wf-tab" data-wf-filter="gpu" aria-selected="false">GPU</button>
                <button type="button" class="wf-tab" data-wf-filter="large" aria-selected="false">{$LANG.wlxF_invLarge|default:'Large memory'}</button>
            </div>
        {/if}
        <div class="wf-locs" role="group" aria-label="{$LANG.wlxF_invLocations|default:'Locations'|escape}">
            {foreach $wlxDedicatedGroups as $group}
                <button type="button" class="wf-loc{if $group@first} is-live{/if}" data-wf-group-tab="{$group.id}" aria-selected="{if $group@first}true{else}false{/if}">{if $group.code == 'HK'}{$LANG.wlxF_hongKong|default:'Hong Kong'}{else}{$group.location|escape}{/if}</button>
            {/foreach}
            {* Shown until these locations have their own product groups. *}
            <span class="wf-loc">{$LANG.wlxF_singapore|default:'Singapore'} · {$LANG.wlxF_soon|default:'soon'}</span>
            <span class="wf-loc">{$LANG.wlxF_tokyo|default:'Tokyo'} · {$LANG.wlxF_soon|default:'soon'}</span>
            <span class="wf-loc">{$LANG.wlxF_losAngeles|default:'Los Angeles'} · {$LANG.wlxF_soon|default:'soon'}</span>
        </div>
    </div>

    {foreach $wlxDedicatedGroups as $group}
        <div data-wf-group="{$group.id}"{if !$group@first} hidden{/if}>
            <div class="wf-table-wrap">
                <table class="wf-table">
                    <thead>
                        <tr>
                            <th scope="col">{$LANG.wlxF_colServer|default:'Server'}</th>
                            <th scope="col">{$LANG.wlxF_colMemory|default:'Memory'}</th>
                            <th scope="col">{$LANG.wlxF_colStorage|default:'Storage'}</th>
                            {if $mode == 'full'}<th scope="col">{$LANG.wlxF_colTransfer|default:'Transfer'}</th>{/if}
                            <th scope="col" class="is-right">{$LANG.wlxF_colMonthly|default:'Monthly'}{if $group.currency} · {$group.currency|escape}{/if}</th>
                            <th scope="col" class="is-right"><span class="sr-only">{$LANG.wlxF_order|default:'Order'}</span></th>
                        </tr>
                    </thead>
                    <tbody>
                    {foreach $group.products as $product}
                        <tr data-wf-row data-server="{$product.server|escape}" data-memory="{$product.memory|escape}" data-gpu="{if $product.gpu}1{else}0{/if}"{if !$product.available} class="wf-sold"{/if}>
                            <th scope="row">
                                <span class="wf-srv">{$product.server|escape}{if $product.gpu}<span class="wf-tag">{$product.gpu|escape}</span>{/if}{if $product.detail}<small>{$product.detail|escape}</small>{/if}</span>
                                <span class="wf-stock{if $product.stockState == 'low'} is-low{elseif $product.stockState == 'out'} is-out{/if}">{if $product.stockState == 'low'}{$LANG.wlxV41StockAlmostGone|default:'Almost gone'}{elseif $product.stockState == 'out'}{$LANG.wlxV47Restocking|default:'Restocking'}{else}{$LANG.wlxV41StockIn|default:'In stock'}{/if}{if $product.available && $product.deploy} · {if $language|lower == 'chinese'}{$product.deploy|regex_replace:'/^Delivery in /i':''|regex_replace:'/\s*(business|working) days?/i':' 個工作天'|regex_replace:'/\s*days?$/i':' 天'|regex_replace:'/\s*hours?$/i':' 小時'|cat:($product.deploy|regex_replace:'/^Delivery in .*/i':'交付'|regex_replace:'/^(?!交付$).*/u':'')|escape}{else}{$product.deploy|replace:'Days':'days'|replace:'Day':'day'|replace:'Hour':'hour'|escape}{/if}{/if}</span>
                            </th>
                            <td data-label="{$LANG.wlxF_colMemory|default:'Memory'|escape}">{$product.memory|escape}</td>
                            <td data-label="{$LANG.wlxF_colStorage|default:'Storage'|escape}">{$product.storage|escape}</td>
                            {if $mode == 'full'}<td data-label="{$LANG.wlxF_colTransfer|default:'Transfer'|escape}">{if $product.bandwidth}{$product.bandwidth|escape}{else}—{/if}</td>{/if}
                            <td class="is-right" data-label="{$LANG.wlxF_colMonthly|default:'Monthly'|escape}">
                                <span class="wf-price">{if $product.priceShort}{$product.priceShort}{else}{$product.price}{/if}{if $product.perMonth}<small>/{$LANG.wlxV47PerMonth|default:'mo'}</small>{/if}</span>
                                {if $product.billingNote}<span class="wf-price-sub">{$product.billingNote|escape}</span>{/if}
                                {if $product.setupFee}<span class="wf-price-sub">+ {$product.setupFee} {$LANG.wlxF_setup|default:'setup'}</span>{/if}
                            </td>
                            <td class="is-right">
                                {if $product.available}
                                    <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/cart.php?a=add&amp;pid={$product.id}">{$LANG.wlxC_orderNow|default:'Order now'}</a>
                                {else}
                                    <a class="wf-btn wf-btn-ghost" href="{$WEB_ROOT}/public/company/quote/?service=dedicated&amp;restock=1{if $product.quoteCpu}&amp;cpu={$product.quoteCpu|escape:'url'}{/if}">{$LANG.wlxV47NotifyMe|default:'Notify me'}</a>
                                {/if}
                            </td>
                        </tr>
                    {foreachelse}
                        <tr><td colspan="{if $mode == 'full'}6{else}5{/if}">{$LANG.wlxF_invNone|default:'No servers in this location right now.'}</td></tr>
                    {/foreach}
                    </tbody>
                </table>
            </div>
            <p class="wf-empty" data-wf-filter-empty hidden>{$LANG.wlxF_invNoMatch|default:'No servers match this filter right now.'} <a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=dedicated">{$LANG.wlxF_requestCustom|default:'Request a custom build'}</a></p>
        </div>
    {/foreach}
{else}
    <div class="wf-empty">
        <p>{$LANG.wlxF_invUpdating|default:'Our server inventory is being updated. Ask us for current availability and custom configurations.'}</p>
        <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/company/quote/?service=dedicated">{$LANG.wlxF_requestQuote|default:'Request a quote'}</a>
    </div>
{/if}
</div>
