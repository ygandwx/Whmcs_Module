{* IP and ASN products from $wlxIpProducts (includes/hooks/wlx_dedicated_servers.php). *}
{if !empty($wlxIpProducts)}
<div class="wf-pcards cols-3">
{foreach $wlxIpProducts as $item}
    <article class="wf-pcard" id="{$item.kind|escape}">
        <h3>{if $item.kind == 'ipv4'}{$LANG.wlxC_ipv4Title|default:'IPv4 leasing'}{elseif $item.kind == 'ipv6'}{$LANG.wlxC_ipv6Title|default:'IPv6 leasing'}{elseif $item.kind == 'asn'}{$LANG.wlxC_asnTitle|default:'ASN registration'}{else}{$item.name|escape}{/if}</h3>
        <p class="wf-pcard-text">{if $item.kind == 'ipv4'}{$LANG.wlxC_ipv4Text|default:'IPv4 blocks for your servers or your own network, from Asia-Pacific, the United States and other regions.'}{elseif $item.kind == 'ipv6'}{$LANG.wlxC_ipv6Text|default:'IPv6 blocks from a single site up to provider scale, ready to announce.'}{elseif $item.kind == 'asn'}{$LANG.wlxC_asnText|default:'Get your own AS number under WLX sponsorship, for ISPs, hosting providers and enterprises.'}{else}{$item.summary|escape}{/if}</p>
        {if $item.tiers}
            <table class="wf-tiers">
                <tbody>
                {foreach $item.tiers as $tier}
                    <tr><th scope="row">{$tier.size|escape}</th><td><b>{$tier.price|escape}</b> / {if $tier.cycle == 'year'}{$LANG.wlxC_year|default:'year'}{elseif $tier.cycle == 'month'}{$LANG.wlxC_month|default:'month'}{else}{$tier.cycle|escape}{/if}</td></tr>
                {/foreach}
                </tbody>
            </table>
        {/if}
        <ul class="wf-ticks">
            {if $item.kind == 'asn'}
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_asnTick1|default:'RIPE registration and sponsorship'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_asnTick2|default:'Sponsorship transfers from other LIRs'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_asnTick3|default:'Help with the paperwork from start to finish'}</li>
            {/if}
            {foreach $item.ranges as $range}
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$range.registry|escape}: {$range.sizes|escape}</li>
            {/foreach}
            {if in_array('rpki', $item.features)}<li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_featRpki|default:'RPKI and IRR route objects'}</li>{/if}
            {if in_array('loa', $item.features)}<li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_featLoa|default:'LOA included'}</li>{/if}
            {if in_array('bgp', $item.features)}<li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_featBgp|default:'BGP announcement available'}</li>{/if}
        </ul>
        <div class="wf-pcard-buy">
            <span class="wf-pprice">{$item.priceShort}{if $item.cycle}<small>/{if $item.cycle == 'year'}{$LANG.wlxC_year|default:'year'}{elseif $item.cycle == 'month'}{$LANG.wlxC_month|default:'month'}{else}{$item.cycle|escape}{/if}</small>{/if}</span>
            <span class="wf-pprice-note">{if $item.setupFee}+ {$item.setupFee} {$LANG.wlxF_setup|default:'setup'}{elseif $item.tiers|count > 1}{$LANG.wlxC_startingPrice|default:'Starting price'}{/if}</span>
            {if $item.available}
                <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/cart.php?a=add&amp;pid={$item.id}">{$LANG.wlxC_orderNow|default:'Order now'}</a>
            {else}
                <a class="wf-btn wf-btn-ghost" href="{$WEB_ROOT}/public/company/quote/?service=ip">{$LANG.wlxF_requestQuote|default:'Request a quote'}</a>
            {/if}
        </div>
    </article>
{/foreach}
</div>
<p class="wf-fineprint">{$LANG.wlxC_ipNote|default:'IP and ASN services are non-refundable. Not sure what you need? Contact us before you order.'}</p>
{else}
<div class="wf-empty">
    <p>{$LANG.wlxC_ipEmpty|default:'Tell us the prefix size or ASN you need and we will reply with availability and a price.'}</p>
    <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/company/quote/?service=ip">{$LANG.wlxF_lirRequest|default:'Request IP resources'}</a>
</div>
{/if}
