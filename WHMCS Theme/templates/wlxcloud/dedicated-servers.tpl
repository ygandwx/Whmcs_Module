{* /public/service/dedicated-servers/ *}
<section class="wf-hero">
    <div class="wf-hero-in">
    <div class="wf-hero-copy">
        <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_dedTitle|default:'Dedicated servers for Asia-Pacific, built for production.'}</h1>
        <p class="wf-lead wf-rise-3">{$LANG.wlxF_dedLead|default:'High-performance bare metal, large-memory systems and GPU-capable servers for AI inference, private models, virtualisation and data-intensive applications.'}</p>
        <div class="wf-actions wf-rise-3">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="#inventory">{$LANG.wlxF_seeStock|default:'See live stock'}</a>
            <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/?service=dedicated">{$LANG.wlxF_requestCustom|default:'Request a custom build'}</a>
        </div>
    </div>
    <div class="wf-hero-media">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/server.svg" alt="" width="640" height="480">
    </div>
    </div>
</section>

<nav class="wf-subnav" aria-label="{$LANG.wlxC_onThisPage|default:'On this page'|escape}" data-wf-subnav>
    <ul>
        <li><a href="#inventory">{$LANG.wlxC_tabPlans|default:'Plans and prices'}</a></li>
        <li><a href="#included">{$LANG.wlxC_tabIncluded|default:'What is included'}</a></li>
        <li><a href="#faq">{$LANG.wlxC_tabFaq|default:'FAQ'}</a></li>
    </ul>
</nav>

<section class="wf-section" id="inventory">
    <div class="wf-title" data-reveal>
        <h2 class="wf-h2">{$LANG.wlxF_dedChoose|default:'Choose your server'}</h2>
    </div>
    <div data-reveal data-reveal-delay="1">
        {include file="$template/includes/wf-inventory.tpl" mode="full"}
        <p class="wf-note">{$LANG.wlxF_dedNote|default:'Prices update live from our billing system. Sold-out servers can be reserved with Notify me.'}</p>
    </div>
</section>

<section class="wf-section" id="included" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_includedTitle|default:'Every server comes with'}</h2>
    <div class="wf-grid">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="route"}</span><h3>{$LANG.wlxF_incTransfer|default:'20 TB at 1 Gbps'}</h3><p>{$LANG.wlxF_incTransferText|default:'Transfer on our own network.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="wrench"}</span><h3>{$LANG.wlxF_featSwap|default:'24-hour hardware swap'}</h3><p>{$LANG.wlxF_incSwapText|default:'Failed parts are replaced within a day.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="db"}</span><h3>{$LANG.wlxF_incNvme|default:'All-NVMe storage'}</h3><p>{$LANG.wlxF_incNvmeText|default:'Fast NVMe drives across the standard line-up.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="chat"}</span><h3>{$LANG.wlxF_incSupport|default:'Bilingual support'}</h3><p>{$LANG.wlxF_incSupportText|default:'Tickets answered within the hour, in English and Chinese.'}</p></div>
    </div>
</section>

<section class="wf-section" id="faq">
    <div class="wf-split is-top">
        <div data-reveal>
            <h2 class="wf-h2">{$LANG.wlxF_faqTitle|default:'Questions before you order'}</h2>
        </div>
        <div class="wf-faq" data-reveal data-reveal-delay="1">
            <details open><summary>{$LANG.wlxF_faqQ1|default:'How quickly is a server delivered?'}</summary><p>{$LANG.wlxF_faqA1|default:'Each plan shows its delivery time before you order. In-stock servers are handed over within that time.'}</p></details>
            <details><summary>{$LANG.wlxF_faqQ2|default:'Can I get a different CPU, memory or GPU?'}</summary><p>{$LANG.wlxF_faqA2|default:'Yes. Request a quote with the configuration you need and we reply within 24 hours.'}</p></details>
            <details><summary>{$LANG.wlxF_faqQ3|default:'Where are the servers located?'}</summary><p>{$LANG.wlxF_faqA3|default:'Hong Kong is our first location. Singapore, Tokyo and Los Angeles are coming soon.'}</p></details>
            <details><summary>{$LANG.wlxF_faqQ4|default:'Which payment methods do you accept?'}</summary><p>{$LANG.wlxF_faqA4|default:'Alipay, Visa, Mastercard and other bank cards, Bitcoin, USDT and bank transfer.'}</p></details>
            <details><summary>{$LANG.wlxF_faqQ5|default:'Can I test the network first?'}</summary><p>{$LANG.wlxF_faqA5|default:'Yes. Run ping, MTR or traceroute from our network to your own IP on our network page.'} <a href="{$WEB_ROOT}/public/network/">{$LANG.wlxF_navNetwork|default:'Network &amp; looking glass'}</a></p></details>
        </div>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxF_ctaCustomTitle|default:'Need a custom build?' p=$LANG.wlxF_ctaCustomText|default:'Tell us the CPU, memory, GPU and network you need. We reply within 24 hours.' svc="dedicated"}
