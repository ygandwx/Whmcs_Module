{include file="orderforms/standard_cart/common.tpl"}

<div id="order-standard_cart" class="wf-store">
    <div class="row">
        <div class="cart-body">

            <div class="header-lined">
                <h1>{if $productGroup.headline}{$productGroup.headline}{else}{$productGroup.name}{/if}</h1>
                {if $productGroup.tagline}<p>{$productGroup.tagline}</p>{/if}
            </div>

            {if $errormessage}
                <div class="alert alert-danger">{$errormessage}</div>
            {elseif !$productGroup}
                <div class="alert alert-info">{lang key='orderForm.selectCategory'}</div>
            {/if}

            {foreach $secondarySidebar as $panel}
                {if $panel->getName() == 'Categories' && $panel->hasChildren()}
                    <nav class="wf-store-tabs" aria-label="{$panel->getLabel()|escape}">
                        {foreach $panel->getChildren() as $child}
                            {if $child->getUri()}<a href="{$child->getUri()}"{if $child->isCurrent()} aria-current="page"{/if}>{$child->getLabel()}</a>{/if}
                        {/foreach}
                    </nav>
                {/if}
            {/foreach}

            <div id="products" class="wf-pcards cols-3">
                {foreach $products as $key => $product}
                    {$idPrefix = ($product.bid) ? ("bundle"|cat:$product.bid) : ("product"|cat:$product.pid)}
                    {$soldOut = $product.stockControlEnabled && $product.qty <= 0}
                    <article class="wf-pcard{if $soldOut} is-out{/if}" id="{$idPrefix}">
                        {if $product.stockControlEnabled}
                            <div class="wf-pcard-top">
                                {if $soldOut}
                                    <span class="wf-stock is-out">{$LANG.wlxV47Restocking|default:'Restocking'}</span>
                                {elseif $product.qty < 6}
                                    <span class="wf-stock is-low">{$LANG.wlxV40CartAlmostGone|default:'Almost gone'}</span>
                                {else}
                                    <span class="wf-stock">{$LANG.wlxV40CartAvailable|default:'In stock'}</span>
                                {/if}
                            </div>
                        {/if}
                        <h3 id="{$idPrefix}-name">{$product.name}</h3>
                        <div class="wf-pcard-desc" data-wf-tidy>
                            {if $product.featuresdesc}<div id="{$idPrefix}-description">{$product.featuresdesc}</div>{/if}
                            {if $product.features}
                                <ul>
                                    {foreach $product.features as $feature => $value}
                                        <li id="{$idPrefix}-feature{$value@iteration}"><span class="feature-value">{$value}</span> {$feature}</li>
                                    {/foreach}
                                </ul>
                            {/if}
                        </div>
                        <div class="wf-pcard-buy" id="{$idPrefix}-price">
                            {if $product.bid}
                                {if $product.displayprice}<span class="wf-pprice">{$product.displayprice}</span>{/if}
                                <span class="wf-pprice-note">{$LANG.bundledeal}</span>
                            {else}
                                {$cycle = $product.pricing.minprice.cycle}
                                <span class="wf-pprice">{$product.pricing.minprice.price}</span>
                                <span class="wf-pprice-note">{if $product.pricing.hasconfigoptions}{$LANG.startingfrom} · {/if}{if $cycle eq "monthly"}{$LANG.orderpaymenttermmonthly}{elseif $cycle eq "quarterly"}{$LANG.orderpaymenttermquarterly}{elseif $cycle eq "semiannually"}{$LANG.orderpaymenttermsemiannually}{elseif $cycle eq "annually"}{$LANG.orderpaymenttermannually}{elseif $cycle eq "biennially"}{$LANG.orderpaymenttermbiennially}{elseif $cycle eq "triennially"}{$LANG.orderpaymenttermtriennially}{/if}{if $product.pricing.minprice.setupFee} · {$product.pricing.minprice.setupFee->toPrefixed()} {$LANG.ordersetupfee}{/if}</span>
                            {/if}
                            {if $soldOut}
                                <a href="{$WEB_ROOT}/public/company/quote/?service=dedicated&amp;restock=1" class="wf-btn wf-btn-ghost">{$LANG.wlxV47NotifyMe|default:'Notify me'}</a>
                            {else}
                                <a href="{$product.productUrl}" class="wf-btn wf-btn-primary btn-order-now" id="{$idPrefix}-order-button"{if $product.hasRecommendations} data-has-recommendations="1"{/if}>{$LANG.wlxC_orderNow|default:'Order now'}</a>
                            {/if}
                        </div>
                    </article>
                {/foreach}
            </div>
        </div>
    </div>
</div>

{include file="orderforms/standard_cart/recommendations-modal.tpl"}
