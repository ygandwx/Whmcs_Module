{* IP and ASN reference prices from $wlxIpPrices (includes/hooks/wlx_dedicated_servers.php). Sold by ticket. *}
{if !empty($wlxIpPrices)}
<div class="wf-pcards cols-3">
    <article class="wf-pcard">
        <h3>{$LANG.wlxC_ipv4Title|default:'IPv4 leasing'}</h3>
        <p class="wf-pcard-text">{$LANG.wlxC_ipv4Text|default:'IPv4 blocks for your servers or your own network, from Asia-Pacific, the United States and other regions.'}</p>
        <table class="wf-tiers"><tbody>
            {foreach $wlxIpPrices.ipv4 as $s}{if $s.price && $s@iteration <= 3}<tr><th scope="row">{$s.size}</th><td><b>{$s.price}</b> / {$LANG.wlxC_year|default:'year'}</td></tr>{/if}{/foreach}
        </tbody></table>
        <div class="wf-pcard-buy"><a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/service/lir-service/#ipv4" aria-label="{$LANG.wlxC_ipv4Title|default:'IPv4 leasing'}: {$LANG.wlxC_ipCardMore|default:'Prices and enquiry'|escape}">{$LANG.wlxC_ipCardMore|default:'Prices and enquiry'}</a></div>
    </article>
    <article class="wf-pcard">
        <h3>{$LANG.wlxC_ipv6Title|default:'IPv6 leasing'}</h3>
        <p class="wf-pcard-text">{$LANG.wlxC_ipv6Text|default:'IPv6 blocks up to /32, ready to announce.'}</p>
        <table class="wf-tiers"><tbody>
            {foreach $wlxIpPrices.ipv6 as $s}{if $s.price && $s@iteration <= 3}<tr><th scope="row">{$s.size}</th><td><b>{$s.price}</b> / {$LANG.wlxC_year|default:'year'}</td></tr>{/if}{/foreach}
        </tbody></table>
        <div class="wf-pcard-buy"><a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/service/lir-service/#ipv6" aria-label="{$LANG.wlxC_ipv6Title|default:'IPv6 leasing'}: {$LANG.wlxC_ipCardMore|default:'Prices and enquiry'|escape}">{$LANG.wlxC_ipCardMore|default:'Prices and enquiry'}</a></div>
    </article>
    <article class="wf-pcard">
        <h3>{$LANG.wlxC_asnTitle|default:'ASN registration'}</h3>
        <p class="wf-pcard-text">{$LANG.wlxC_asnText|default:'Get your own AS number under WLX sponsorship, for ISPs, hosting providers and enterprises.'}</p>
        <table class="wf-tiers"><tbody>
            {foreach $wlxIpPrices.asn as $s}{if $s.price && $s@iteration <= 3}<tr><th scope="row">{if $s.years == 1}{$LANG.wlxC_yearOne|default:'1 year'}{elseif $s.years == 2}{$LANG.wlxC_yearTwo|default:'2 years'}{else}{$LANG.wlxC_yearThree|default:'3 years'}{/if}</th><td><b>{$s.price}</b></td></tr>{/if}{/foreach}
        </tbody></table>
        <div class="wf-pcard-buy"><a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/service/lir-service/#asn" aria-label="{$LANG.wlxC_asnTitle|default:'ASN registration'}: {$LANG.wlxC_ipCardMore|default:'Prices and enquiry'|escape}">{$LANG.wlxC_ipCardMore|default:'Prices and enquiry'}</a></div>
    </article>
</div>
{/if}
