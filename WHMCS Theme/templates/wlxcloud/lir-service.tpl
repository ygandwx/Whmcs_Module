{* /public/service/lir-service/ — IP leasing and ASN registration. An enquiry page: every button opens a ticket.
   Prices come from $wlxIpPrices, set in includes/hooks/wlx_dedicated_servers.php (wlxCloudIpPrices). *}
<section class="wf-hero">
    <div class="wf-hero-in">
        <div class="wf-hero-copy">
            <p class="wf-badge wf-rise">{include file="$template/includes/wf-icon.tpl" i="shield"}{$LANG.wlxC_ipBadge|default:'LIR member of RIPE NCC, ARIN and APNIC'}</p>
            <h1 class="wf-h1 wf-rise-2">{$LANG.wlxC_ipTitle|default:'IPv4 and IPv6 leasing, and ASN registration'}</h1>
            <p class="wf-lead wf-rise-3">{$LANG.wlxC_ipLead|default:'Addresses from Asia-Pacific, North America and other regions, for your own network or your servers with us. Pick a size to see the price, then open a ticket and we take it from there.'}</p>
            <div class="wf-actions wf-rise-3">
                <a class="wf-btn wf-btn-primary wf-btn-lg" href="#prices">{$LANG.wlxC_ipSeePrices|default:'See prices'}</a>
                <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/submitticket.php?step=2&amp;deptid=1" data-wf-ticket data-subject="{$LANG.wlxC_tkIpSubject|default:'IP and ASN enquiry'|escape}" data-message="{$LANG.wlxC_tkIp|default:'Service (lease, buy or ASN): |Size: |Region: |Purpose: '|escape}">{$LANG.wlxC_openTicket|default:'Open a ticket'}</a>
            </div>
            <ul class="wf-points wf-rise-3">
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_ipChip1|default:'RPKI, ROA and IRR'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_ipChip2|default:'LOA for your upstreams'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_ipChip3|default:'Announce from your own ASN'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_ipChip4|default:'Help buying IP addresses'}</li>
            </ul>
        </div>
        <div class="wf-hero-media"><img src="{$WEB_ROOT}/templates/{$template}/img/art/ip.svg" alt="" width="640" height="480"></div>
    </div>
</section>

<nav class="wf-subnav" aria-label="{$LANG.wlxC_onThisPage|default:'On this page'|escape}" data-wf-subnav>
    <ul>
        <li><a href="#prices">{$LANG.wlxC_tabPrices|default:'Prices'}</a></li>
        <li><a href="#regions">{$LANG.wlxC_tabRegions|default:'Regions'}</a></li>
        <li><a href="#delivery">{$LANG.wlxC_tabDelivery|default:'Delivery'}</a></li>
        <li><a href="#terms">{$LANG.wlxC_tabLease|default:'Lease terms'}</a></li>
        <li><a href="#faq">{$LANG.wlxC_tabFaq|default:'FAQ'}</a></li>
    </ul>
</nav>

{if !empty($wlxIpPrices)}
<section class="wf-section" id="prices">
    <div class="wf-title"><h2 class="wf-h2">{$LANG.wlxC_calcTitle|default:'Reference prices'}</h2><p>{$LANG.wlxC_calcText|default:'Drag the slider to a size or a term. The ticket button carries your choice, so you only add the details.'}</p></div>

    {assign var=first value=$wlxIpPrices.ipv4.0}
    <div class="wf-calc is-wide" id="ipv4" data-wf-calc>
        <div class="wf-calc-head">
            <h3>{$LANG.wlxC_ipv4Title|default:'IPv4 leasing'}</h3>
            <fieldset class="wf-calc-region">
                <legend>{$LANG.wlxC_calcRegion|default:'Preferred region'}</legend>
                <label><input type="radio" name="wf-region" value="{$LANG.wlxC_regionAny|default:'No preference'|escape}" checked><span>{$LANG.wlxC_regionAny|default:'No preference'}</span></label>
                <label><input type="radio" name="wf-region" value="{$LANG.wlxC_regionApac|default:'Asia-Pacific'|escape}"><span>{$LANG.wlxC_regionApac|default:'Asia-Pacific'}</span></label>
                <label><input type="radio" name="wf-region" value="{$LANG.wlxC_regionNa|default:'North America'|escape}"><span>{$LANG.wlxC_regionNa|default:'North America'}</span></label>
                <label><input type="radio" name="wf-region" value="{$LANG.wlxC_regionOther|default:'Other'|escape}"><span>{$LANG.wlxC_regionOther|default:'Other'}</span></label>
            </fieldset>
        </div>
        <div class="wf-slider" style="--n:{$wlxIpPrices.ipv4|count}">
            <input type="range" min="0" max="{$wlxIpPrices.ipv4|count - 1}" step="1" value="0" aria-label="{$LANG.wlxC_calcV4|default:'IPv4 block size'|escape}" aria-valuetext="{$first.size}">
            <div class="wf-slider-stops">
                {foreach $wlxIpPrices.ipv4 as $s}<button type="button" tabindex="-1" data-size="{$s.size}" data-count="{$s.count}" data-price="{$s.price}" data-month="{$s.month}" data-unit="{$s.unit}" data-label="{$s.size}"><b>{$s.size}</b><small>{$s.count} {$LANG.wlxC_calcIps|default:'IPs'}</small></button>{/foreach}
            </div>
        </div>
        <div class="wf-calc-body" aria-live="polite">
            <dl class="wf-calc-tiles">
                <div><dt>{$LANG.wlxC_calcSize|default:'Prefix'}</dt><dd data-out="size">{$first.size}</dd></div>
                <div><dt>{$LANG.wlxC_calcCount|default:'IPv4 addresses'}</dt><dd data-out="count">{$first.count}</dd></div>
                <div class="is-accent"><dt>{$LANG.wlxC_calcUnit|default:'Per IP, per month'}</dt><dd data-out="unit" data-quote="{$LANG.wlxC_calcByQuote|default:'By quote'|escape}">{$first.unit}</dd></div>
            </dl>
            <div class="wf-calc-price">
                <p class="wf-calc-label">{$LANG.wlxC_calcTotal|default:'Annual price'}</p>
                <p class="wf-calc-total"><span data-out="price" data-quote="{$LANG.wlxC_calcByQuote|default:'By quote'|escape}">{$first.price}</span><small data-if-price>/{$LANG.wlxC_year|default:'year'}</small></p>
                <p class="wf-calc-sub" data-if-price>{$LANG.wlxC_calcMonth|default:'Equal to'} <b data-out="month">{$first.month}</b>{if $language != 'chinese'} {/if}{$LANG.wlxC_calcMonthEnd|default:'a month, paid annually'}</p>
                <p class="wf-calc-sub" data-if-price>{$LANG.wlxC_calcMonthly|default:'Monthly payment is possible with a deposit of one extra month.'}</p>
                <p class="wf-calc-sub" data-if-quote hidden>{$LANG.wlxC_calcQuoteNote|default:'Open a ticket and we reply with availability and a price.'}</p>
                <div class="wf-calc-go"><a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/submitticket.php?step=2&amp;deptid=1" data-wf-ticket data-subject="{$LANG.wlxC_tkV4Subject|default:'IPv4 lease [size]'|escape}" data-message="{$LANG.wlxC_tkV4|default:'Service: IPv4 lease|Size: [size] ([count] IPs)|Region: [region]|Purpose: |Announced from (your ASN or WLX): |Start date: '|escape}">{$LANG.wlxC_calcAsk|default:'Ask about this size'}</a></div>
            </div>
        </div>
    </div>

    <div class="wf-calc-pair">
        {assign var=first value=$wlxIpPrices.ipv6.0}
        <div class="wf-calc" id="ipv6" data-wf-calc>
            <h3>{$LANG.wlxC_ipv6Title|default:'IPv6 leasing'}</h3>
            <p class="wf-calc-text">{$LANG.wlxC_ipv6Text|default:'IPv6 blocks up to /32, ready to announce.'}</p>
            <div class="wf-slider" style="--n:{$wlxIpPrices.ipv6|count}">
                <input type="range" min="0" max="{$wlxIpPrices.ipv6|count - 1}" step="1" value="0" aria-label="{$LANG.wlxC_calcV6|default:'IPv6 block size'|escape}" aria-valuetext="{$first.size}">
                <div class="wf-slider-stops">
                    {foreach $wlxIpPrices.ipv6 as $s}<button type="button" tabindex="-1" data-size="{$s.size}" data-count="{$s.count}" data-price="{$s.price}" data-label="{$s.size}"><b>{$s.size}</b></button>{/foreach}
                </div>
            </div>
            <div class="wf-calc-price" aria-live="polite">
                <p class="wf-calc-total"><span data-out="price" data-quote="{$LANG.wlxC_calcByQuote|default:'By quote'|escape}">{$first.price}</span><small data-if-price>/{$LANG.wlxC_year|default:'year'}</small></p>
                <p class="wf-calc-sub"><b data-out="count">{$first.count}</b> {$LANG.wlxC_calcSites|default:'/48 networks included'}</p>
                <div class="wf-calc-go"><a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/submitticket.php?step=2&amp;deptid=1" data-wf-ticket data-subject="{$LANG.wlxC_tkV6Subject|default:'IPv6 lease [size]'|escape}" data-message="{$LANG.wlxC_tkV6|default:'Service: IPv6 lease|Size: [size]|Region: |Purpose: |Announced from (your ASN or WLX): '|escape}">{$LANG.wlxC_calcAsk|default:'Ask about this size'}</a></div>
            </div>
        </div>

        {assign var=first value=$wlxIpPrices.asn.0}
        <div class="wf-calc" id="asn" data-wf-calc>
            <h3>{$LANG.wlxC_asnTitle|default:'ASN registration'}</h3>
            <p class="wf-calc-text">{$LANG.wlxC_asnText|default:'Get your own AS number under WLX sponsorship, for ISPs, hosting providers and enterprises.'}</p>
            <div class="wf-slider" style="--n:{$wlxIpPrices.asn|count}">
                <input type="range" min="0" max="{$wlxIpPrices.asn|count - 1}" step="1" value="0" aria-label="{$LANG.wlxC_calcTerm|default:'Registration term'|escape}" aria-valuetext="{$LANG.wlxC_yearOne|default:'1 year'|escape}">
                <div class="wf-slider-stops">
                    {foreach $wlxIpPrices.asn as $s}<button type="button" tabindex="-1" data-term="{if $s.years == 1}{$LANG.wlxC_yearOne|default:'1 year'}{elseif $s.years == 2}{$LANG.wlxC_yearTwo|default:'2 years'}{else}{$LANG.wlxC_yearThree|default:'3 years'}{/if}" data-price="{$s.price}" data-year="{$s.perYear}" data-save="{if $s.years > 1}{$s.save}{/if}" data-label="{if $s.years == 1}{$LANG.wlxC_yearOne|default:'1 year'}{elseif $s.years == 2}{$LANG.wlxC_yearTwo|default:'2 years'}{else}{$LANG.wlxC_yearThree|default:'3 years'}{/if}"><b>{if $s.years == 1}{$LANG.wlxC_yearOne|default:'1 year'}{elseif $s.years == 2}{$LANG.wlxC_yearTwo|default:'2 years'}{else}{$LANG.wlxC_yearThree|default:'3 years'}{/if}</b></button>{/foreach}
                </div>
            </div>
            <div class="wf-calc-price" aria-live="polite">
                <p class="wf-calc-total"><span data-out="price" data-quote="{$LANG.wlxC_calcByQuote|default:'By quote'|escape}">{$first.price}</span><small data-if-price>/<span data-out="term">{$LANG.wlxC_yearOne|default:'1 year'}</span></small><em class="wf-calc-save" data-if="save" hidden>{if $language == 'chinese'}{$LANG.wlxC_calcSave|default:'saved'} <span data-out="save"></span>{else}<span data-out="save"></span> {$LANG.wlxC_calcSave|default:'saved'}{/if}</em></p>
                <p class="wf-calc-sub">{if $language == 'chinese'}{$LANG.wlxC_calcAvg|default:'a year on average'} <b data-out="year">{$first.perYear}</b>{else}<b data-out="year">{$first.perYear}</b> {$LANG.wlxC_calcAvg|default:'a year on average'}{/if}</p>
                <div class="wf-calc-go"><a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/submitticket.php?step=2&amp;deptid=1" data-wf-ticket data-subject="{$LANG.wlxC_tkAsnSubject|default:'ASN registration, [term]'|escape}" data-message="{$LANG.wlxC_tkAsn|default:'Service: ASN registration|Term: [term]|Company or person: |Country: |Upstream networks: '|escape}">{$LANG.wlxC_calcAskAsn|default:'Ask about an ASN'}</a></div>
            </div>
        </div>
    </div>
    <p class="wf-fineprint">{$LANG.wlxC_calcNote|default:'Prices are in USD and for reference. We confirm availability, region and the final price in your ticket. Need an IPv4 block larger than /20? Tell us the size.'}</p>
</section>
{/if}

<section class="wf-section" id="regions" data-reveal>
    <div class="wf-title">
        <h2 class="wf-h2">{$LANG.wlxC_areaTitle|default:'Addresses from several regions'}</h2>
        <p>{$LANG.wlxC_areaText|default:'WLX is a member of three regional registries, so you can choose addresses by the region your service needs.'}</p>
    </div>
    <div class="wf-grid is-regions">
        <div><p class="wf-region-tag">APNIC</p><h3>{$LANG.wlxC_areaApac|default:'Asia-Pacific'}</h3><p>{$LANG.wlxC_areaApacText|default:'Addresses from several countries and regions, for services close to users there.'}</p></div>
        <div><p class="wf-region-tag">ARIN</p><h3>{$LANG.wlxC_areaUs|default:'North America'}</h3><p>{$LANG.wlxC_areaUsText|default:'Addresses from the United States and the rest of the ARIN region.'}</p></div>
        <div><p class="wf-region-tag">RIPE NCC</p><h3>{$LANG.wlxC_areaEu|default:'Europe and the Middle East'}</h3><p>{$LANG.wlxC_areaEuText|default:'Addresses in the RIPE NCC region, and ASN registration under our sponsorship.'}</p></div>
        <div><p class="wf-region-tag">{$LANG.wlxC_areaBuyTag|default:'Any region'}</p><h3>{$LANG.wlxC_areaBuy|default:'Help buying'}</h3><p>{$LANG.wlxC_areaBuyText|default:'Tell us the size, region and budget. We help you find a block and complete the registry transfer.'}</p></div>
    </div>
</section>

<section class="wf-section" id="delivery" data-reveal>
    <div class="wf-title"><h2 class="wf-h2">{$LANG.wlxC_dlvTitle|default:'Two ways to use the addresses'}</h2></div>
    <div class="wf-pcards cols-2">
        <article class="wf-pcard">
            <span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="globe"}</span>
            <h3>{$LANG.wlxC_dlvOwn|default:'On your own network'}</h3>
            <p class="wf-pcard-text">{$LANG.wlxC_dlvOwnText|default:'You announce the block from your own ASN, or through your provider.'}</p>
            <ul class="wf-ticks">
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_dlvOwn1|default:'IPv4 from /24, the smallest block that is widely accepted in BGP'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_dlvOwn2|default:'ROA and IRR route objects set up for your origin ASN'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_dlvOwn3|default:'A signed LOA for your upstreams'}</li>
            </ul>
        </article>
        <article class="wf-pcard">
            <span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="server"}</span>
            <h3>{$LANG.wlxC_dlvWlx|default:'With WLX servers or colocation'}</h3>
            <p class="wf-pcard-text">{$LANG.wlxC_dlvWlxText|default:'We announce the block from our network and route it to your equipment.'}</p>
            <ul class="wf-ticks">
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_dlvWlx1|default:'No ASN or BGP setup needed on your side'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_dlvWlx2|default:'Works with dedicated servers and colocated hardware'}</li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}{$LANG.wlxC_dlvWlx3|default:'Routing and addresses handled by the same team'}</li>
            </ul>
        </article>
    </div>
</section>

<section class="wf-section" id="terms" data-reveal>
    <div class="wf-split is-top">
        <div>
            <h2 class="wf-h2">{$LANG.wlxC_leaseTitle|default:'Lease terms at a glance'}</h2>
            <p class="wf-lease-more">{$LANG.wlxC_leaseText|default:'The full rules are in the'} <a href="{$WEB_ROOT}/public/legal/terms/">{$LANG.wlxF_terms|default:'Terms of Service'}</a>{if $language == 'chinese'}。{else}.{/if}</p>
        </div>
        <dl class="wf-lease">
            <div><dt>{$LANG.wlxC_leasePay|default:'Payment'}</dt><dd>{$LANG.wlxC_leasePayText|default:'Annual by default. Monthly payment needs a deposit of one extra month, returned after the lease ends less any fees due.'}</dd></div>
            <div><dt>{$LANG.wlxC_leaseRenew|default:'Renewal'}</dt><dd>{$LANG.wlxC_leaseRenewText|default:'Paid at least 7 days before the term ends.'}</dd></div>
            <div><dt>{$LANG.wlxC_leaseEnd|default:'Ending a lease'}</dt><dd>{$LANG.wlxC_leaseEndText|default:'Tell us by ticket at least 14 days ahead.'}</dd></div>
            <div><dt>{$LANG.wlxC_leaseAbuse|default:'Abuse and blocklists'}</dt><dd>{$LANG.wlxC_leaseAbuseText|default:'Reply and act within 24 hours. Otherwise a fee applies: $10 per routine complaint, $25 per confirmed case.'}</dd></div>
        </dl>
    </div>
</section>

<section class="wf-section" id="process" data-reveal>
    <h2 class="wf-h2">{$LANG.wlxF_lirHow|default:'How a request works'}</h2>
    <ol class="wf-steps">
        <li><h3>{$LANG.wlxF_lirStep1|default:'Open a ticket'}</h3><p>{$LANG.wlxF_lirStep1Text|default:'Region, size, purpose, and whether you want to lease or buy.'}</p></li>
        <li><h3>{$LANG.wlxF_lirStep2|default:'Confirm the block and price'}</h3><p>{$LANG.wlxF_lirStep2Text|default:'We reply within 24 hours with what is available.'}</p></li>
        <li><h3>{$LANG.wlxF_lirStep3|default:'Paperwork and payment'}</h3><p>{$LANG.wlxF_lirStep3Text|default:'We prepare the documents and send your invoice.'}</p></li>
        <li><h3>{$LANG.wlxF_lirStep4|default:'Go live'}</h3><p>{$LANG.wlxF_lirStep4Text|default:'RPKI, IRR and LOA ready, then you or WLX announce it.'}</p></li>
    </ol>
</section>

<section class="wf-section" id="faq">
    <div class="wf-split is-top">
        <h2 class="wf-h2">{$LANG.wlxC_ipFaqTitle|default:'Common questions'}</h2>
        <div class="wf-faq">
            <details open><summary>{$LANG.wlxC_ipQ7|default:'How do I order?'}</summary><p>{$LANG.wlxC_ipA7|default:'Open a ticket with the size and region you need. We confirm availability and price, then send an invoice. You do not need an account to open a ticket.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ1|default:'Is approval guaranteed?'}</summary><p>{$LANG.wlxC_ipA1|default:'No. Eligibility, documents and approval follow the rules of the registry. Tell us your case in a ticket and we will say what is needed.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ5|default:'Which countries are your addresses from?'}</summary><p>{$LANG.wlxC_ipA5|default:'Several Asia-Pacific countries, the United States and other regions. Availability changes, so tell us the country and size you need and we will confirm.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ6|default:'Can you help me buy IP addresses?'}</summary><p>{$LANG.wlxC_ipA6|default:'Yes. We help you find a suitable block and handle the transfer paperwork. The price depends on the block, and the registry decides whether to approve the transfer.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ2|default:'Can I get a refund?'}</summary><p>{$LANG.wlxC_ipA2|default:'IP and ASN services are non-refundable, and registry work cannot be reversed once it starts.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ3|default:'Can I move an existing ASN to WLX?'}</summary><p>{$LANG.wlxC_ipA3|default:'Yes. We take over sponsorship from other LIRs and handle the transfer with you.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ4|default:'Do I need a WLX server to use the addresses?'}</summary><p>{$LANG.wlxC_ipA4|default:'No. You can announce them from your own network, or ask us to announce them from ours.'}</p></details>
        </div>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxC_ipCtaTitle|default:'Tell us which addresses you need' p=$LANG.wlxF_ctaLirText|default:'Tell us what you need and where it will be used. We reply within 24 hours.' ticket=true}
