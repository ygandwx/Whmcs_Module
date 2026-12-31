{* /public/service/colocation/ *}
<section class="wf-hero">
    <div class="wf-hero-in">
    <div class="wf-hero-copy">
        <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_coloTitle|default:'Asia-Pacific colocation, on our own network.'}</h1>
        <p class="wf-lead wf-rise-3">{$LANG.wlxF_coloLead|default:'Rack space with A + B power feeds, cross-connect planning, BGP and IP transit, and remote hands. Available now in Hong Kong, with more locations to follow.'}</p>
        <div class="wf-actions wf-rise-3">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/?service=colocation">{$LANG.wlxF_coloQuote|default:'Request a colocation quote'}</a>
            <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/contact/">{$LANG.wlxF_navContact|default:'Contact us'}</a>
        </div>
    </div>
    <div class="wf-hero-media">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/rack.svg" alt="" width="640" height="480">
    </div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_coloOptionsTitle|default:'Space that fits your footprint'}</h2>
    <div class="wf-cards">
        <div class="wf-card"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="rack"}</span><h3>{$LANG.wlxF_coloU|default:'Per U'}</h3><p>{$LANG.wlxF_coloUText|default:'For one or a few servers, with shared power and network.'}</p><div class="wf-card-foot"><span class="wf-card-price">{$LANG.wlxF_byQuote|default:'By quote'}</span><a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=colocation">{$LANG.wlxF_getQuote|default:'Get a quote'}</a></div></div>
        <div class="wf-card"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="rack"}</span><h3>{$LANG.wlxF_coloHalf|default:'Half rack'}</h3><p>{$LANG.wlxF_coloHalfText|default:'A lockable half cabinet with dedicated power feeds.'}</p><div class="wf-card-foot"><span class="wf-card-price">{$LANG.wlxF_byQuote|default:'By quote'}</span><a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=colocation">{$LANG.wlxF_getQuote|default:'Get a quote'}</a></div></div>
        <div class="wf-card"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="rack"}</span><h3>{$LANG.wlxF_coloFull|default:'Full rack'}</h3><p>{$LANG.wlxF_coloFullText|default:'A full cabinet with A + B power and your own cross-connects.'}</p><div class="wf-card-foot"><span class="wf-card-price">{$LANG.wlxF_byQuote|default:'By quote'}</span><a class="wf-link" href="{$WEB_ROOT}/public/company/quote/?service=colocation">{$LANG.wlxF_getQuote|default:'Get a quote'}</a></div></div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_coloGetsTitle|default:'What every colocation customer gets'}</h2>
    <div class="wf-grid">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="bolt"}</span><h3>{$LANG.wlxF_coloPower|default:'A + B power'}</h3><p>{$LANG.wlxF_coloPowerText|default:'Two independent power feeds to every rack.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="route"}</span><h3>{$LANG.wlxF_coloXc|default:'Cross-connects'}</h3><p>{$LANG.wlxF_coloXcText|default:'Planned and installed by our engineers.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="globe"}</span><h3>{$LANG.wlxF_coloBgp|default:'BGP &amp; IP transit'}</h3><p>{$LANG.wlxF_coloBgpText|default:'Blended transit, BGP sessions on request.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="hand"}</span><h3>{$LANG.wlxF_coloHands|default:'Remote hands'}</h3><p>{$LANG.wlxF_coloHandsText|default:'Reboots, swaps and cabling on your behalf.'}</p></div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <h2 class="wf-h2">{$LANG.wlxF_coloHowTitle|default:'From quote to live in four steps'}</h2>
    <ol class="wf-steps">
        <li><h3>{$LANG.wlxF_coloStep1|default:'Quote'}</h3><p>{$LANG.wlxF_coloStep1Text|default:'Tell us the space, power and network you need.'}</p></li>
        <li><h3>{$LANG.wlxF_coloStep2|default:'Agreement'}</h3><p>{$LANG.wlxF_coloStep2Text|default:'Agree on price, term and installation date.'}</p></li>
        <li><h3>{$LANG.wlxF_coloStep3|default:'Install'}</h3><p>{$LANG.wlxF_coloStep3Text|default:'Ship your hardware; we rack and cable it.'}</p></li>
        <li><h3>{$LANG.wlxF_coloStep4|default:'Go live'}</h3><p>{$LANG.wlxF_coloStep4Text|default:'BGP sessions up and remote hands on call.'}</p></li>
    </ol>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxF_ctaColoTitle|default:'Plan your colocation' p=$LANG.wlxF_ctaColoText|default:'Send us your rack, power and network requirements. We reply within 24 hours.' svc="colocation"}
