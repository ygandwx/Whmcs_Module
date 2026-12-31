{* /public/company/about/ *}
<section class="wf-hero">
    <div class="wf-hero-in">
    <div class="wf-hero-copy">
        <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_aboutTitle|default:'Infrastructure for Asia-Pacific, on our own network.'}</h1>
        <p class="wf-lead wf-rise-3">{$LANG.wlxF_aboutLead|default:'We run dedicated servers, colocation, IP and network services on our own hardware and our own network. Hong Kong is our first location, and we are expanding across Asia-Pacific and beyond.'}</p>
        <div class="wf-actions wf-rise-3">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/contact/">{$LANG.wlxF_navContact|default:'Contact us'}</a>
            <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/network/">{$LANG.wlxF_viewNetwork|default:'View our network'}</a>
        </div>
    </div>
    <div class="wf-hero-media">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/city.svg" alt="" width="640" height="480">
    </div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <div class="wf-grid">
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="server"}</span><h3>{$LANG.wlxF_aboutHw|default:'Our hardware'}</h3><p>{$LANG.wlxF_aboutHwText|default:'The servers we rent are ours, starting with our first site in Hong Kong.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="globe"}</span><h3>{$LANG.wlxF_aboutNet|default:'Our network'}</h3><p>{$LANG.wlxF_aboutNetText|default:'Run by our own team, with blended upstream transit.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="ip"}</span><h3>{$LANG.wlxF_aboutLir|default:'Our LIR team'}</h3><p>{$LANG.wlxF_aboutLirText|default:'IP addresses, ASN, RPKI and IRR handled in-house.'}</p></div>
        <div><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="chat"}</span><h3>{$LANG.wlxF_aboutSupport|default:'Our support'}</h3><p>{$LANG.wlxF_aboutSupportText|default:'Engineers reply within the hour, in English and Chinese.'}</p></div>
    </div>
</section>

<section class="wf-section" id="locations" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_whereTitle|default:'Where we operate'}</h2>
    <div class="wf-locations">
        <div class="wf-location"><span class="wf-location-state is-live"><span class="wf-stock" style="margin:0">{$LANG.wlxF_live|default:'Live'}</span></span><h3>{$LANG.wlxF_hongKong|default:'Hong Kong'}</h3><p>HKG · Tsuen Wan</p></div>
        <div class="wf-location is-soon"><span class="wf-location-state">{$LANG.wlxF_comingSoon|default:'Coming soon'}</span><h3>{$LANG.wlxF_singapore|default:'Singapore'}</h3><p>SIN</p></div>
        <div class="wf-location is-soon"><span class="wf-location-state">{$LANG.wlxF_comingSoon|default:'Coming soon'}</span><h3>{$LANG.wlxF_tokyo|default:'Tokyo'}</h3><p>TYO</p></div>
        <div class="wf-location is-soon"><span class="wf-location-state">{$LANG.wlxF_comingSoon|default:'Coming soon'}</span><h3>{$LANG.wlxF_losAngeles|default:'Los Angeles'}</h3><p>LAX</p></div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <dl class="wf-facts">
        <div><dt>{$LANG.wlxF_company|default:'Company'}</dt><dd><strong>WLX Limited</strong>{$LANG.wlxF_registeredHk|default:'Registered in Hong Kong'}</dd></div>
        <div><dt>{$LANG.wlxF_network|default:'Network'}</dt><dd><strong>{$LANG.wlxF_trCarriers|default:'Transit includes'}</strong>PCCW Global, Cogent, Tata Communications, NTT</dd></div>
        <div><dt>{$LANG.wlxF_postal|default:'Postal address'}</dt><dd>Room 39, 3/F, 143 Wai Yip Street<br>Kwun Tong, Hong Kong</dd></div>
    </dl>
</section>
