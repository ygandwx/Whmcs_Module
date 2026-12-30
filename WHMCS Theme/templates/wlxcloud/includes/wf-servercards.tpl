{* Dedicated server cards from $wlxDedicatedGroups. Param: max = number of cards (default 4). *}
{assign var=wfLeft value=$max|default:4}
{if !empty($wlxDedicatedGroups)}
<div class="wf-pcards">
{foreach $wlxDedicatedGroups as $group}
    {foreach $group.products as $product}
        {if $wfLeft > 0}
        {assign var=wfLeft value=$wfLeft-1}
        <article class="wf-pcard{if !$product.available} is-out{/if}">
            <div class="wf-pcard-top">
                <span class="wf-stock{if $product.stockState == 'low'} is-low{elseif $product.stockState == 'out'} is-out{/if}">{if $product.stockState == 'low'}{$LANG.wlxV41StockAlmostGone|default:'Almost gone'}{elseif $product.stockState == 'out'}{$LANG.wlxV47Restocking|default:'Restocking'}{else}{$LANG.wlxV41StockIn|default:'In stock'}{/if}</span>
                <span>{if $group.code == 'HK'}{$LANG.wlxF_hongKong|default:'Hong Kong'}{else}{$group.location|escape}{/if}</span>
            </div>
            <h3>{$product.server|escape}</h3>
            <p class="wf-pcard-sub">{if $product.detail}{$product.detail|escape}{/if}{if $product.gpu} + {$product.gpu|escape}{/if}</p>
            <dl class="wf-pspec">
                <div><dt>{$LANG.wlxF_colMemory|default:'Memory'}</dt><dd>{$product.memory|escape}</dd></div>
                <div><dt>{$LANG.wlxF_colStorage|default:'Storage'}</dt><dd>{$product.storage|escape}</dd></div>
                {if $product.bandwidth}<div><dt>{$LANG.wlxF_colTransfer|default:'Transfer'}</dt><dd>{$product.bandwidth|escape}</dd></div>{/if}
                {if $product.available && $product.deploy}
                    {assign var=wfDeploy value=$product.deploy|regex_replace:'/^Delivery in /i':''}
                    {if $language|lower == 'chinese'}{assign var=wfDeploy value=$wfDeploy|regex_replace:'/\s*(business|working) days?/i':' 個工作天'|regex_replace:'/\s*days?$/i':' 天'|regex_replace:'/\s*hours?$/i':' 小時'}{else}{assign var=wfDeploy value=$wfDeploy|replace:'Day':'day'|replace:'Hour':'hour'}{/if}
                    <div><dt>{$LANG.wlxC_delivery|default:'Delivery'}</dt><dd>{$wfDeploy|escape}</dd></div>
                {/if}
            </dl>
            <div class="wf-pcard-buy">
                <span class="wf-pprice">{$product.priceShort|default:$product.price}{if $product.perMonth}<small>/{$LANG.wlxV47PerMonth|default:'mo'}</small>{/if}</span>
                <span class="wf-pprice-note">{if $product.setupFee}+ {$product.setupFee} {$LANG.wlxF_setup|default:'setup'}{elseif $product.billingNote}{$product.billingNote|escape}{/if}</span>
                {if $product.available}
                    <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/cart.php?a=add&amp;pid={$product.id}" aria-label="{$LANG.wlxC_orderNow|default:'Order now'|escape}: {$product.server|escape} {$product.memory|escape}">{$LANG.wlxC_orderNow|default:'Order now'}</a>
                {else}
                    <a class="wf-btn wf-btn-ghost" href="{$WEB_ROOT}/public/company/quote/?service=dedicated&amp;restock=1{if $product.quoteCpu}&amp;cpu={$product.quoteCpu|escape:'url'}{/if}">{$LANG.wlxV47NotifyMe|default:'Notify me'}</a>
                {/if}
            </div>
        </article>
        {/if}
    {/foreach}
{/foreach}
</div>
{else}
<div class="wf-empty">
    <p>{$LANG.wlxF_invUpdating|default:'Our server inventory is being updated. Ask us for current availability and custom configurations.'}</p>
    <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/company/quote/?service=dedicated">{$LANG.wlxF_requestQuote|default:'Request a quote'}</a>
</div>
{/if}
