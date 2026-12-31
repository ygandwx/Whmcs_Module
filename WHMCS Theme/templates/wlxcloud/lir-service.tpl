{* /public/service/lir-service/ — IP and ASN services: introduction, live products and ordering. *}
<section class="wf-hero">
    <div class="wf-hero-in">
        <div class="wf-hero-copy">
            <h1 class="wf-h1 wf-rise-2">{$LANG.wlxC_ipTitle|default:'IPv4, IPv6 and ASN services'}</h1>
            <p class="wf-lead wf-rise-3">{$LANG.wlxC_ipLead|default:'WLX holds IP addresses from several Asia-Pacific countries, the United States and other regions. Lease them, let us help you buy your own, or register an ASN. Our LIR team handles the registry paperwork, RPKI and IRR.'}</p>
            <div class="wf-actions wf-rise-3">
                <a class="wf-btn wf-btn-primary wf-btn-lg" href="#plans">{$LANG.wlxC_tabPlans|default:'Plans and prices'}</a>
                <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/?service=ip">{$LANG.wlxC_askSize|default:'Ask for another size'}</a>
            </div>
        </div>
        <div class="wf-hero-media"><img src="{$WEB_ROOT}/templates/{$template}/img/art/ip.svg" alt="" width="640" height="480"></div>
    </div>
</section>

<nav class="wf-subnav" aria-label="{$LANG.wlxC_onThisPage|default:'On this page'|escape}" data-wf-subnav>
    <ul>
        <li><a href="#plans">{$LANG.wlxC_tabPlans|default:'Plans and prices'}</a></li>
        <li><a href="#regions">{$LANG.wlxC_tabRegions|default:'Regions and buying'}</a></li>
        <li><a href="#included">{$LANG.wlxC_tabIncluded|default:'What is included'}</a></li>
        <li><a href="#process">{$LANG.wlxC_tabProcess|default:'How it works'}</a></li>
        <li><a href="#faq">{$LANG.wlxC_tabFaq|default:'FAQ'}</a></li>
    </ul>
</nav>

<section class="wf-section" id="plans">
    <div class="wf-title"><h2 class="wf-h2">{$LANG.wlxC_ipChoose|default:'Choose a service'}</h2></div>
    {include file="$template/includes/wf-ipcards.tpl"}
</section>

<section class="wf-section" id="regions" data-reveal>
    <div class="wf-title">
        <h2 class="wf-h2">{$LANG.wlxC_areaTitle|default:'IP addresses from more than one region'}</h2>
        <p>{$LANG.wlxC_areaText|default:'Choose addresses by the country or region your service needs. We lease what we hold, and help you buy when you want your own.'}</p>
    </div>
    <div class="wf-grid cols-3">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="map"}</span><h3>{$LANG.wlxC_areaApac|default:'Asia-Pacific'}</h3><p>{$LANG.wlxC_areaApacText|default:'Addresses from several Asia-Pacific countries and regions, for services close to users there.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="globe"}</span><h3>{$LANG.wlxC_areaUs|default:'United States and beyond'}</h3><p>{$LANG.wlxC_areaUsText|default:'Addresses from the United States and other regions. Ask us for the country you need.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="doc"}</span><h3>{$LANG.wlxC_areaBuy|default:'Help buying IP addresses'}</h3><p>{$LANG.wlxC_areaBuyText|default:'Tell us the size, region and budget. We help you find a block and complete the registry transfer.'}</p></div>
    </div>
    <div class="wf-actions" style="justify-content:center"><a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/?service=ip">{$LANG.wlxC_areaAsk|default:'Ask about a region or a purchase'}</a></div>
</section>

<section class="wf-section" id="included" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_lirWhat|default:'What our LIR team does'}</h2>
    <div class="wf-grid">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="doc"}</span><h3>{$LANG.wlxC_incReg|default:'Registry paperwork'}</h3><p>{$LANG.wlxC_incRegText|default:'We prepare the documents the registry asks for and follow the request through.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="shield"}</span><h3>RPKI</h3><p>{$LANG.wlxC_incRpkiText|default:'ROAs created for your prefixes and origin AS.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="key"}</span><h3>{$LANG.wlxC_incIrr|default:'IRR and LOA'}</h3><p>{$LANG.wlxC_incIrrText|default:'Route objects and a letter of authority for your upstreams.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="route"}</span><h3>{$LANG.wlxC_incBgp|default:'BGP announcement'}</h3><p>{$LANG.wlxC_incBgpText|default:'Announce through WLX or from your own ASN.'}</p></div>
    </div>
</section>

<section class="wf-section" id="process" data-reveal>
    <h2 class="wf-h2">{$LANG.wlxF_lirHow|default:'How a request works'}</h2>
    <ol class="wf-steps">
        <li><h3>{$LANG.wlxF_lirStep1|default:'Tell us the need'}</h3><p>{$LANG.wlxF_lirStep1Text|default:'Country or region, prefix size, purpose, and whether you want to lease or buy.'}</p></li>
        <li><h3>{$LANG.wlxF_lirStep2|default:'Documentation'}</h3><p>{$LANG.wlxF_lirStep2Text|default:'We prepare the registry paperwork with you.'}</p></li>
        <li><h3>{$LANG.wlxF_lirStep3|default:'Registration'}</h3><p>{$LANG.wlxF_lirStep3Text|default:'Resources registered, with RPKI and IRR set up.'}</p></li>
        <li><h3>{$LANG.wlxF_lirStep4|default:'Routing'}</h3><p>{$LANG.wlxF_lirStep4Text|default:'Announced by WLX or handed to your ASN.'}</p></li>
    </ol>
</section>

<section class="wf-section" id="faq">
    <div class="wf-split is-top">
        <h2 class="wf-h2">{$LANG.wlxF_faqTitle|default:'Questions before you order'}</h2>
        <div class="wf-faq">
            <details open><summary>{$LANG.wlxC_ipQ1|default:'Is approval guaranteed?'}</summary><p>{$LANG.wlxC_ipA1|default:'No. Eligibility, documents and approval follow the rules of the registry, so contact us before you order.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ5|default:'Which countries are your addresses from?'}</summary><p>{$LANG.wlxC_ipA5|default:'Several Asia-Pacific countries, the United States and other regions. Availability changes, so tell us the country and size you need and we will confirm.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ6|default:'Can you help me buy IP addresses?'}</summary><p>{$LANG.wlxC_ipA6|default:'Yes. We help you find a suitable block and handle the transfer paperwork. The price depends on the block, and the registry decides whether to approve the transfer.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ2|default:'Can I get a refund?'}</summary><p>{$LANG.wlxC_ipA2|default:'IP and ASN services are non-refundable, and registry work cannot be reversed once it starts.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ3|default:'Can I move an existing ASN to WLX?'}</summary><p>{$LANG.wlxC_ipA3|default:'Yes. We take over sponsorship from other LIRs and handle the transfer with you.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ4|default:'Do I need a WLX server to use the addresses?'}</summary><p>{$LANG.wlxC_ipA4|default:'No. You can announce them from your own network, or ask us to announce them from ours.'}</p></details>
        </div>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxC_ipCtaTitle|default:'Need a different prefix or registry?' p=$LANG.wlxF_ctaLirText|default:'Tell us what you need and where it will be used. We reply within 24 hours.' svc="ip"}
