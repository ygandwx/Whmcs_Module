{* /public/network/ — network test console. Talks to the looking-glass endpoint on hk1.lg.wlx.hk
   through js/wlx-network.js (same data attributes as the previous theme). *}
<section class="wf-page-head">
    <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_netTitle|default:'Test our network from Hong Kong.'}</h1>
    <p class="wf-lead wf-rise-3">{$LANG.wlxV49NetHowTo|default:'Choose a location, then run ping, MTR, traceroute or NextTrace from it to your own IP or any public address.'}</p>
</section>

<section class="wf-section wf-section-tight" id="wlx-network">
    <div class="wf-console" data-reveal data-wlx-console
         data-api="https://hk1.lg.wlx.hk/wlx-lgtest.php"
         data-msg-running="{$LANG.wlxV47LgRunning|default:'Running %tool% to %target% from Hong Kong…'|escape}"
         data-msg-done="{$LANG.wlxV47LgDone|default:'Finished in %seconds%s.'|escape}"
         data-msg-timeout="{$LANG.wlxV47LgTimeout|default:'Stopped after 60 seconds.'|escape}"
         data-msg-invalid_tool="{$LANG.wlxV47LgInvalidTool|default:'Choose a test.'|escape}"
         data-msg-invalid_target="{$LANG.wlxV47LgInvalidTarget|default:'Enter a valid IP address or hostname.'|escape}"
         data-msg-unresolved="{$LANG.wlxV47LgUnresolved|default:'That hostname could not be resolved.'|escape}"
         data-msg-private_target="{$LANG.wlxV47LgPrivate|default:'Only public addresses can be tested.'|escape}"
         data-msg-rate_limited="{$LANG.wlxV47LgRateLimited|default:'Too many tests. Please wait a minute and try again.'|escape}"
         data-msg-busy="{$LANG.wlxV47LgBusy|default:'A test is already running for you. Wait for it to finish.'|escape}"
         data-msg-server_busy="{$LANG.wlxV47LgServerBusy|default:'The test server is busy. Please try again shortly.'|escape}"
         data-msg-unavailable="{$LANG.wlxV48ConsoleUnavailable|default:'The test service is unavailable right now. Please try again later.'|escape}"
         data-msg-network="{$LANG.wlxV47LgNetwork|default:'The connection to the test server was lost.'|escape}">
        <form class="wf-console-form" data-wlx-lg-form novalidate>
            <div class="wf-console-row">
                <label class="wf-field">
                    <span>{$LANG.wlxV47LgTarget|default:'Target IP or hostname'}</span>
                    <input type="text" name="target" maxlength="253" autocomplete="off" autocapitalize="off" spellcheck="false" placeholder="1.1.1.1" data-wlx-lg-target>
                </label>
                <label class="wf-field" style="flex:0 1 220px">
                    <span>{$LANG.wlxF_netFrom|default:'From'}</span>
                    <select disabled><option>HKG · {$LANG.wlxF_hongKong|default:'Hong Kong'}</option></select>
                </label>
                <button type="submit" class="wf-btn wf-btn-primary wf-btn-lg" data-wlx-lg-run>{$LANG.wlxV47LgRun|default:'Run test'}</button>
            </div>
            <fieldset class="wf-tools">
                <legend>{$LANG.wlxV47LgTool|default:'Test'}</legend>
                <label><input type="radio" name="tool" value="ping" checked><span>Ping</span></label>
                <label><input type="radio" name="tool" value="mtr"><span>MTR</span></label>
                <label><input type="radio" name="tool" value="traceroute"><span>Traceroute</span></label>
                <label><input type="radio" name="tool" value="nexttrace"><span>NextTrace</span></label>
            </fieldset>
        </form>
        <div class="wf-console-bar"><span>HKG</span><span>{$LANG.wlxV47LgOutput|default:'Test output'}</span></div>
        <pre class="wf-console-out" data-wlx-lg-output tabindex="0" aria-live="polite" aria-label="{$LANG.wlxV47LgOutput|default:'Test output'|escape}">{$LANG.wlxV47LgIdle|default:'Choose a test and press Run test. Results appear here line by line.'}</pre>
        <div class="wf-console-foot">
            <span data-wlx-lg-status role="status"></span>
            <button type="button" class="wf-mini-btn" data-wlx-copy-output data-copied="{$LANG.wlxV44Copied|default:'Copied'|escape}">{$LANG.wlxV47LgCopyOutput|default:'Copy result'}</button>
        </div>
    </div>
    <p class="wf-note">{$LANG.wlxV48ConsoleNote|default:'Tests run from our Hong Kong network. The target defaults to your IP address; up to 5 tests a minute.'}</p>
</section>

<section class="wf-section wf-section-tight" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:28px">{$LANG.wlxF_testIpsTitle|default:'Ping us from where you are'}</h2>
    <dl class="wf-testips">
        <div><div><dt>{$LANG.wlxV44TestIpv4|default:'Test IPv4'}</dt><dd>81.168.68.1</dd></div><button type="button" class="wf-mini-btn" data-wlx-copy="81.168.68.1" data-copied="{$LANG.wlxV44Copied|default:'Copied'|escape}">{$LANG.wlxV44Copy|default:'Copy'}</button></div>
        <div><div><dt>{$LANG.wlxV44TestIpv6|default:'Test IPv6'}</dt><dd>2402:6760:f118::fff</dd></div><button type="button" class="wf-mini-btn" data-wlx-copy="2402:6760:f118::fff" data-copied="{$LANG.wlxV44Copied|default:'Copied'|escape}">{$LANG.wlxV44Copy|default:'Copy'}</button></div>
    </dl>
</section>

<section class="wf-section">
    <div class="wf-split is-top">
        <div data-reveal>
            <h2 class="wf-h2">{$LANG.wlxF_trUpTitle|default:'Who we connect to'}</h2>
            <p class="wf-text">{$LANG.wlxF_trUpText|default:'Our network runs on blended transit with connectivity to major clouds and reach into the EIE and BBIX exchanges.'}</p>
            <div class="wf-actions">
                <a class="wf-btn wf-btn-ghost" href="{$WEB_ROOT}/serverstatus.php">{$LANG.wlxF_navStatus|default:'Network status'}</a>
            </div>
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

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxF_ctaTransitTitle|default:'Talk to our network team' p=$LANG.wlxF_ctaTransitText|default:'Tell us your traffic, prefixes and ASN. We reply within 24 hours.' svc="transit"}
<script src="{$WEB_ROOT}/templates/{$template}/js/wlx-network.js?v={$versionHash}" defer></script>
