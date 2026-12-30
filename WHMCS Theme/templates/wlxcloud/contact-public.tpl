{* /public/company/contact/ *}
<section class="wf-page-head">
    <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_contactTitle|default:'Talk to WLX.'}</h1>
    <p class="wf-lead wf-rise-3">{$LANG.wlxF_contactLead|default:'Email wlx@wlx.hk or send a quote request. Quotes are answered within 24 hours.'}</p>
</section>

<section class="wf-section">
    <div class="wf-split is-top">
        <div data-reveal>
            <div class="wf-routes">
                <a class="wf-route" href="{$WEB_ROOT}/public/company/quote/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="bolt"}</span><span><b>{$LANG.wlxF_routeNew|default:'New project'}</b><span class="wf-route-text">{$LANG.wlxF_routeNewText|default:'Quotes for servers, colocation, transit or IP resources.'}</span></span></a>
                <a class="wf-route" href="{$WEB_ROOT}/submitticket.php"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="wrench"}</span><span><b>{$LANG.wlxF_routeExisting|default:'Existing service'}</b><span class="wf-route-text">{$LANG.wlxF_routeExistingText|default:'Open a ticket from the client portal for the fastest reply.'}</span></span></a>
                <a class="wf-route" href="mailto:wlx@wlx.hk"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="doc"}</span><span><b>{$LANG.wlxF_routeCompany|default:'Company matters'}</b><span class="wf-route-text">{$LANG.wlxF_routeCompanyText|default:'Billing, contracts and partnership enquiries by email.'}</span></span></a>
            </div>
        </div>
        <div data-reveal data-reveal-delay="1">
            <div class="wf-form">
                <h2 class="wf-h3" style="font-size:28px;margin-top:14px">WLX Limited</h2>
                <dl class="wf-facts" style="border:0;padding:0;margin-top:24px;grid-template-columns:1fr">
                    <div><dt>{$LANG.wlxF_postal|default:'Postal address'}</dt><dd>Room 39, 3/F, 143 Wai Yip Street<br>Kwun Tong, Hong Kong</dd></div>
                    <div><dt>{$LANG.wlxF_email|default:'Email'}</dt><dd><a href="mailto:wlx@wlx.hk">wlx@wlx.hk</a></dd></div>
                    <div><dt>{$LANG.wlxF_phone|default:'Phone'}</dt><dd><a href="tel:+15057388898">+1 505-738-8898</a></dd></div>
                </dl>
                <div class="wf-actions" style="margin-top:28px">
                    <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/">{$LANG.wlxF_requestQuote|default:'Request a quote'}</a>
                    <a class="wf-btn wf-btn-ghost wf-btn-lg" href="mailto:wlx@wlx.hk">{include file="$template/includes/wf-icon.tpl" i="mail"}{$LANG.wlxF_emailUs|default:'Email us'}</a>
                </div>
            </div>
        </div>
    </div>
</section>
