{* WLX Cloud — homepage (index.php and /public/home/) *}
<section class="wf-home-hero">
    <div class="wf-globe" aria-hidden="true"><canvas data-wf-globe></canvas></div>
    <div class="wf-home-hero-in">
        <div class="wf-home-hero-copy">
            <h1 class="wf-h1 wf-rise">{$LANG.wlxC_homeTitle|default:'Dedicated servers and IP resources for Asia-Pacific'}</h1>
            <p class="wf-lead wf-rise-2">{$LANG.wlxC_homeLead|default:'Rent bare metal, lease or buy IP addresses, and register your own ASN, all from one team. Hong Kong is our first location, with more to follow.'}</p>
            <div class="wf-actions wf-rise-3">
                <a class="wf-btn wf-btn-primary wf-btn-lg" href="#servers">{$LANG.wlxC_shopServers|default:'Choose a server'}</a>
                <a class="wf-btn wf-btn-ghost wf-btn-lg" href="#ip-asn">{$LANG.wlxC_shopIp|default:'IP and ASN services'}</a>
            </div>
        </div>
    </div>
</section>

<nav class="wf-entry" aria-label="{$LANG.wlxC_navProducts|default:'Products'|escape}">
    <ul>
        <li><a href="{$WEB_ROOT}/public/service/dedicated-servers/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="server"}</span><b>{$LANG.wlxF_navDedicated|default:'Dedicated servers'}</b><span class="wf-entry-price">{if $wlxDedicatedFrom}{$LANG.wlxC_from|default:'From'} <strong>{$wlxDedicatedFrom}</strong>/{$LANG.wlxV47PerMonth|default:'mo'}{else}{$LANG.wlxC_seeStock|default:'See live stock'}{/if}</span></a></li>
        {if !empty($wlxIpPrices)}
            <li><a href="{$WEB_ROOT}/public/service/lir-service/#ipv4"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="ip"}</span><b>{$LANG.wlxC_ipv4Title|default:'IPv4 leasing'}</b><span class="wf-entry-price">{$LANG.wlxC_from|default:'From'} <strong>{$wlxIpPrices.ipv4.0.price}</strong>/{$LANG.wlxC_year|default:'year'}</span></a></li>
            <li><a href="{$WEB_ROOT}/public/service/lir-service/#ipv6"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="layers"}</span><b>{$LANG.wlxC_ipv6Title|default:'IPv6 leasing'}</b><span class="wf-entry-price">{$LANG.wlxC_from|default:'From'} <strong>{$wlxIpPrices.ipv6.0.price}</strong>/{$LANG.wlxC_year|default:'year'}</span></a></li>
            <li><a href="{$WEB_ROOT}/public/service/lir-service/#asn"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="key"}</span><b>{$LANG.wlxC_asnTitle|default:'ASN registration'}</b><span class="wf-entry-price">{$LANG.wlxC_from|default:'From'} <strong>{$wlxIpPrices.asn.0.price}</strong>/{$LANG.wlxC_year|default:'year'}</span></a></li>
        {else}
            <li><a href="{$WEB_ROOT}/public/service/lir-service/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="ip"}</span><b>{$LANG.wlxC_navIp|default:'IP and ASN'}</b><span class="wf-entry-price">{$LANG.wlxF_byQuote|default:'By quote'}</span></a></li>
            <li><a href="{$WEB_ROOT}/public/service/ip-transit/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="route"}</span><b>{$LANG.wlxF_navTransit|default:'IP transit'}</b><span class="wf-entry-price">{$LANG.wlxF_byQuote|default:'By quote'}</span></a></li>
            <li><a href="{$WEB_ROOT}/public/service/colocation/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="rack"}</span><b>{$LANG.wlxF_navColo|default:'Colocation'}</b><span class="wf-entry-price">{$LANG.wlxF_byQuote|default:'By quote'}</span></a></li>
        {/if}
    </ul>
</nav>

<section class="wf-section" id="servers">
    <div class="wf-title is-row">
        <div>
            <h2 class="wf-h2">{$LANG.wlxF_navDedicated|default:'Dedicated servers'}</h2>
            <p>{$LANG.wlxC_homeServersText|default:'Live stock and prices. Every server includes IPv4, IPv6 and transfer on our own network.'}</p>
        </div>
        <a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/">{$LANG.wlxC_allServers|default:'Compare all servers'}</a>
    </div>
    {include file="$template/includes/wf-servercards.tpl" max=4}
</section>

<div class="wf-tint">
    <section class="wf-section" id="ip-asn">
        <div class="wf-title is-row">
            <div>
                <h2 class="wf-h2">{$LANG.wlxC_navIp|default:'IP and ASN'}</h2>
                <p>{$LANG.wlxC_homeIpText|default:'Lease addresses from Asia-Pacific, the United States and other regions, get help buying your own, or register an AS number.'}</p>
            </div>
            <a class="wf-link" href="{$WEB_ROOT}/public/service/lir-service/">{$LANG.wlxC_ipDetails|default:'How it works'}</a>
        </div>
        {include file="$template/includes/wf-ipcards.tpl"}
    </section>
</div>

<section class="wf-section">
    <div class="wf-title"><h2 class="wf-h2">{$LANG.wlxC_moreTitle|default:'More ways to run on our network'}</h2></div>
    <div class="wf-more">
        <a href="{$WEB_ROOT}/public/service/gpu-servers/"><div><h3>{$LANG.wlxF_navGpu|default:'GPU servers'}</h3><p>{$LANG.wlxC_moreGpu|default:'Dedicated GPUs for inference and private models, at a fixed monthly price.'}</p><span class="wf-link">{$LANG.wlxC_view|default:'View'}</span></div><img src="{$WEB_ROOT}/templates/{$template}/img/art/gpu.svg" alt="" width="640" height="480" loading="lazy"></a>
        <a href="{$WEB_ROOT}/public/service/colocation/"><div><h3>{$LANG.wlxF_navColo|default:'Colocation'}</h3><p>{$LANG.wlxC_moreColo|default:'Rack space with A + B power, cross-connects and remote hands.'}</p><span class="wf-link">{$LANG.wlxC_view|default:'View'}</span></div><img src="{$WEB_ROOT}/templates/{$template}/img/art/rack.svg" alt="" width="640" height="480" loading="lazy"></a>
    </div>
</section>

<section class="wf-section">
    <div class="wf-title">
        <h2 class="wf-h2">{$LANG.wlxC_netTitle|default:'Our own network'}</h2>
        <p>{$LANG.wlxC_netText|default:'We run the servers, the racks and the routing ourselves, so one team answers when something needs fixing.'}</p>
    </div>
    <dl class="wf-figs">
        <div>{include file="$template/includes/wf-icon.tpl" i="globe"}<dt>{$LANG.wlxC_figSla|default:'Network SLA'}</dt><dd>99.9%</dd></div>
        <div>{include file="$template/includes/wf-icon.tpl" i="map"}<dt>{$LANG.wlxC_figRegion|default:'Optimized network'}</dt><dd>{$LANG.wlxC_figRegionValue|default:'Asia-Pacific'}</dd></div>
        <div>{include file="$template/includes/wf-icon.tpl" i="route"}<dt>{$LANG.wlxC_figStack|default:'Dual-stack BGP routing'}</dt><dd>IPv4 + IPv6</dd></div>
        <div>{include file="$template/includes/wf-icon.tpl" i="bolt"}<dt>{$LANG.wlxC_figPower|default:'Independent power feeds'}</dt><dd>A + B</dd></div>
    </dl>
    <div class="wf-carriers">
        <p>{$LANG.wlxC_carriers|default:'Blended transit and cloud connectivity'}</p>
        {* One loop of ten: the top row runs left, the bottom row runs right with the same logos in
           reverse order, so a logo that leaves the top row on the left comes back in the bottom row. *}
        {capture name="wfCarriers"}
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/pccw.svg" alt="PCCW Global" width="156" height="18" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/cogent.webp" alt="Cogent" width="119" height="38" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/tata.svg" alt="Tata" width="102" height="26" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/ntt.webp" alt="NTT" width="118" height="36" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/he.svg" alt="Hurricane Electric" width="54" height="54" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/equinix.svg" alt="Equinix" width="108" height="52" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/lumen.svg" alt="Lumen" width="132" height="19" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/cloudflare.svg" alt="Cloudflare" width="148" height="22" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/aws.svg" alt="AWS" width="62" height="37" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/google.svg" alt="Google" width="104" height="34" decoding="async"></li>
        {/capture}
        {capture name="wfCarriersBack"}
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/google.svg" alt="Google" width="104" height="34" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/aws.svg" alt="AWS" width="62" height="37" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/cloudflare.svg" alt="Cloudflare" width="148" height="22" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/lumen.svg" alt="Lumen" width="132" height="19" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/equinix.svg" alt="Equinix" width="108" height="52" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/he.svg" alt="Hurricane Electric" width="54" height="54" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/ntt.webp" alt="NTT" width="118" height="36" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/tata.svg" alt="Tata" width="102" height="26" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/cogent.webp" alt="Cogent" width="119" height="38" decoding="async"></li>
            <li><img src="{$WEB_ROOT}/templates/{$template}/img/carriers/pccw.svg" alt="PCCW Global" width="156" height="18" decoding="async"></li>
        {/capture}
        <div class="wf-marquee">
            <div class="wf-marquee-track">
                <ul>{$smarty.capture.wfCarriers nofilter}</ul>
                <ul aria-hidden="true">{$smarty.capture.wfCarriers nofilter}</ul>
            </div>
            <div class="wf-marquee-track is-back" aria-hidden="true">
                <ul>{$smarty.capture.wfCarriersBack nofilter}</ul>
                <ul>{$smarty.capture.wfCarriersBack nofilter}</ul>
            </div>
        </div>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxC_ctaTitle|default:'Need something we do not list?' p=$LANG.wlxC_ctaText|default:'Tell us the hardware, prefix or bandwidth you need. We reply with a configuration and price within 24 hours.' svc=""}
<script src="{$WEB_ROOT}/templates/{$template}/js/globe.js?v={$versionHash}-wc1" defer></script>
