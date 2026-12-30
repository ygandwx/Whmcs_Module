{* /public/service/lir-service/ — IP and ASN services: introduction, live products and ordering. *}
<section class="wf-hero">
    <div class="wf-hero-in">
        <div class="wf-hero-copy">
            <h1 class="wf-h1 wf-rise-2">{$LANG.wlxC_ipTitle|default:'IPv4, IPv6 and ASN services'}</h1>
            <p class="wf-lead wf-rise-3">{$LANG.wlxC_ipLead|default:'Lease address space or register your own AS number. Our LIR team prepares the registry paperwork, RPKI and IRR records, and can announce your prefixes from Hong Kong.'}</p>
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
        <li><a href="#included">{$LANG.wlxC_tabIncluded|default:'What is included'}</a></li>
        <li><a href="#process">{$LANG.wlxC_tabProcess|default:'How it works'}</a></li>
        <li><a href="#faq">{$LANG.wlxC_tabFaq|default:'FAQ'}</a></li>
    </ul>
</nav>

<section class="wf-section" id="plans">
    <div class="wf-title"><h2 class="wf-h2">{$LANG.wlxC_ipChoose|default:'Choose a service'}</h2></div>
    {include file="$template/includes/wf-ipcards.tpl"}
</section>

<section class="wf-section" id="included" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_lirWhat|default:'What our LIR team does'}</h2>
    <div class="wf-grid">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="doc"}</span><h3>{$LANG.wlxC_incReg|default:'Registry paperwork'}</h3><p>{$LANG.wlxC_incRegText|default:'We prepare the documents the registry asks for and follow the request through.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="shield"}</span><h3>RPKI</h3><p>{$LANG.wlxC_incRpkiText|default:'ROAs created for your prefixes and origin AS.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="key"}</span><h3>{$LANG.wlxC_incIrr|default:'IRR and LOA'}</h3><p>{$LANG.wlxC_incIrrText|default:'Route objects and a letter of authority for your upstreams.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="route"}</span><h3>{$LANG.wlxC_incBgp|default:'BGP in Hong Kong'}</h3><p>{$LANG.wlxC_incBgpText|default:'Announce through WLX or from your own ASN.'}</p></div>
    </div>
</section>

<section class="wf-section" id="process" data-reveal>
    <h2 class="wf-h2">{$LANG.wlxF_lirHow|default:'How a request works'}</h2>
    <ol class="wf-steps">
        <li><h3>{$LANG.wlxF_lirStep1|default:'Tell us the need'}</h3><p>{$LANG.wlxF_lirStep1Text|default:'Prefix size, purpose and where it will be announced.'}</p></li>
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
            <details><summary>{$LANG.wlxC_ipQ2|default:'Can I get a refund?'}</summary><p>{$LANG.wlxC_ipA2|default:'IP and ASN services are non-refundable, and registry work cannot be reversed once it starts.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ3|default:'Can I move an existing ASN to WLX?'}</summary><p>{$LANG.wlxC_ipA3|default:'Yes. We take over sponsorship from other LIRs and handle the transfer with you.'}</p></details>
            <details><summary>{$LANG.wlxC_ipQ4|default:'Do I need a WLX server to use the addresses?'}</summary><p>{$LANG.wlxC_ipA4|default:'No. You can announce them from your own network, or ask us to announce them in Hong Kong.'}</p></details>
        </div>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxC_ipCtaTitle|default:'Need a different prefix or registry?' p=$LANG.wlxF_ctaLirText|default:'Tell us what you need and where it will be used. We reply within 24 hours.' svc="ip"}
