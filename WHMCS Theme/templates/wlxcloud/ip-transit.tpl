{* /public/service/ip-transit/ *}
<section class="wf-hero">
    <div class="wf-hero-in">
    <div class="wf-hero-copy">
        <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_transitTitle|default:'IP transit for Asia-Pacific.'}</h1>
        <p class="wf-lead wf-rise-3">{$LANG.wlxF_transitLead|default:'Blended multi-carrier transit with BGP sessions for servers, racks and networks. Available now in Hong Kong, with more locations to follow.'}</p>
        <div class="wf-actions wf-rise-3">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/?service=transit">{$LANG.wlxF_transitQuote|default:'Request transit pricing'}</a>
            <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/network/">{$LANG.wlxF_testNetwork|default:'Test our network'}</a>
        </div>
    </div>
    <div class="wf-hero-media">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/transit.svg" alt="" width="640" height="480">
    </div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <div class="wf-grid">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="route"}</span><h3>{$LANG.wlxF_trBlend|default:'Blended upstreams'}</h3><p>{$LANG.wlxF_trBlendText|default:'Several carriers behind one session.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="globe"}</span><h3>{$LANG.wlxF_trBgp|default:'BGP sessions'}</h3><p>{$LANG.wlxF_trBgpText|default:'Announce your prefixes through WLX or from your own ASN.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="shield"}</span><h3>RPKI</h3><p>{$LANG.wlxF_trRpkiText|default:'ROAs and IRR objects set up with your addresses.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="chat"}</span><h3>{$LANG.wlxF_trEng|default:'Engineers on call'}</h3><p>{$LANG.wlxF_trEngText|default:'Routing questions answered within the hour.'}</p></div>
    </div>
</section>

<section class="wf-section">
    <div class="wf-split is-top">
        <div data-reveal>
            <h2 class="wf-h2">{$LANG.wlxF_trUpTitle|default:'Who we connect to'}</h2>
            <p class="wf-text">{$LANG.wlxF_trUpText|default:'Our network runs on blended transit with connectivity to major clouds and reach into the EIE and BBIX exchanges.'}</p>
        </div>
        <div data-reveal data-reveal-delay="1">
            <p class="wf-label">{$LANG.wlxF_trCarriers|default:'Transit includes'}</p>
            <ul class="wf-chips"><li>PCCW Global</li><li>Cogent</li><li>Tata Communications</li><li>NTT</li><li>Hurricane Electric</li></ul>
            <p class="wf-label" style="margin-top:28px">{$LANG.wlxF_trClouds|default:'Cloud connectivity'}</p>
            <ul class="wf-chips"><li>Cloudflare</li><li>AWS</li><li>Google</li><li>SG.GS</li><li>Zenlayer</li></ul>
            <p class="wf-label" style="margin-top:28px">{$LANG.wlxF_trIx|default:'Exchanges'}</p>
            <ul class="wf-chips"><li>EIE</li><li>BBIX</li></ul>
        </div>
    </div>
</section>

<section class="wf-section">
    <div class="wf-split is-top">
        <div data-reveal>
            <h2 class="wf-h2">{$LANG.wlxF_trPortsTitle|default:'Port options'}</h2>
            <p class="wf-text">{$LANG.wlxF_trPortsText|default:'Pricing depends on port speed, commit and term. Send us your traffic profile for a quote.'}</p>
        </div>
        <div class="wf-table-wrap" data-reveal data-reveal-delay="1">
            <table class="wf-table">
                <thead><tr><th scope="col">{$LANG.wlxF_colPort|default:'Port'}</th><th scope="col">{$LANG.wlxF_colCommit|default:'Billing'}</th><th scope="col" class="is-right"><span class="sr-only">{$LANG.wlxF_getQuote|default:'Get a quote'}</span></th></tr></thead>
                <tbody>
                    <tr><th scope="row" class="wf-srv">1 Gbps</th><td>{$LANG.wlxF_trBill1|default:'Commit or flat rate'}</td><td class="is-right"><a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=transit">{$LANG.wlxF_getQuote|default:'Get a quote'}</a></td></tr>
                    <tr><th scope="row" class="wf-srv">10 Gbps</th><td>{$LANG.wlxF_trBill2|default:'Commit or 95th percentile'}</td><td class="is-right"><a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=transit">{$LANG.wlxF_getQuote|default:'Get a quote'}</a></td></tr>
                    <tr><th scope="row" class="wf-srv">{$LANG.wlxF_custom|default:'Custom'}</th><td>{$LANG.wlxF_trBill3|default:'Tell us what you need'}</td><td class="is-right"><a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=transit">{$LANG.wlxF_getQuote|default:'Get a quote'}</a></td></tr>
                </tbody>
            </table>
        </div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <div class="wf-cta">
        <div>
            <h2 class="wf-h2">{$LANG.wlxC_netTitle|default:'Our own network'}</h2>
            <p>{$LANG.wlxF_peerText|default:'Run ping, MTR or traceroute from our network to check your route.'}</p>
        </div>
        <div class="wf-actions is-flush">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/network/">{$LANG.wlxF_openLg|default:'Open looking glass'}</a>
        </div>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxF_ctaTransitTitle|default:'Talk to our network team' p=$LANG.wlxF_ctaTransitText|default:'Tell us your traffic, prefixes and ASN. We reply within 24 hours.' svc="transit"}
