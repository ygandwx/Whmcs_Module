{* /public/company/quote/ — handled by public/company/quote/index.php (opens a WHMCS ticket).
   Field names, the token, the honeypot (website) and consent must stay as they are. *}
<section class="wf-page-head">
    <h1 class="wf-h1 wf-rise-2">{$LANG.wlxV44QuoteTitle|default:'Tell us what you need. We reply within 24 hours.'}</h1>
    <p class="wf-lead wf-rise-3">{$LANG.wlxV44QuoteText|default:'Share the configuration, network, and budget you have in mind. A Hong Kong engineer checks stock and routing and sends a written quote to your email.'}</p>
</section>

<section class="wf-section">
    <div class="wf-quote">
        {if $wlxQuoteSubmitted}
            <article class="wf-form wf-success" role="status">
                <span class="wf-success-mark" aria-hidden="true">
                    <svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="22" fill="none" stroke="currentColor" stroke-width="2"/><path d="M14 24.5 21 31.5 34 17.5" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/></svg>
                </span>
                <h2 class="wf-h2" style="margin-top:0">{$LANG.wlxV44QuoteSuccessTitle|default:'Request received.'}</h2>
                <p>{$LANG.wlxV44QuoteSuccessText|default:'We have sent a confirmation to your email. An engineer will reply with a quote within 24 hours.'}</p>
                {if $wlxQuoteTicket}<p class="wf-note">{$LANG.wlxV44QuoteReference|default:'Reference'} <strong>#{$wlxQuoteTicket|escape}</strong></p>{/if}
                <div class="wf-actions" style="justify-content:center">
                    <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/home/">{$LANG.wlxV44BackHome|default:'Back to home'}</a>
                    <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/">{$LANG.wlxV44QuoteAnother|default:'Send another request'}</a>
                </div>
            </article>
        {else}
            <form class="wf-form" method="post" action="{$WEB_ROOT}/public/company/quote/" novalidate data-wlx-quote-form>
                <input type="hidden" name="token" value="{$token}">
                {if $wlxQuoteRestock}
                    <input type="hidden" name="restock" value="1">
                    <p class="wf-notice" role="status">{$LANG.wlxV47RestockBanner|default:'This server is sold out right now. Send the form and we will email you as soon as it is back in stock, together with a quote.'}</p>
                {/if}
                <div class="wf-hp" aria-hidden="true">
                    <label>Website <input type="text" name="website" tabindex="-1" autocomplete="off"></label>
                </div>

                {* A sold-out server links here with ?cpu=; keep it so the ticket names the server. *}
                {if $wlxQuoteValues.cpu}<input type="hidden" name="cpu" value="{$wlxQuoteValues.cpu|escape}">{/if}

                {if !empty($wlxQuoteErrors)}
                    <div class="wf-alert" role="alert">
                        <strong>{$LANG.wlxV44QuoteFixErrors|default:'Please check the highlighted fields.'}</strong>
                        {if $wlxQuoteErrors.form}<p>{$wlxQuoteErrors.form|escape}</p>{/if}
                    </div>
                {/if}

                <fieldset>
                    <legend><span>01</span>{$LANG.wlxV44QuoteStepContact|default:'Contact'}</legend>
                    <div class="wf-fields">
                        <label class="wf-field{if $wlxQuoteErrors.name} has-error{/if}"><span>{$LANG.wlxV44QuoteFName|default:'Full name'}<em aria-hidden="true">*</em></span><input type="text" name="name" value="{$wlxQuoteValues.name|escape}" autocomplete="name" required>{if $wlxQuoteErrors.name}<p class="wf-field-error">{$wlxQuoteErrors.name|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.email} has-error{/if}"><span>{$LANG.wlxV44QuoteFEmail|default:'Email'}<em aria-hidden="true">*</em></span><input type="email" name="email" value="{$wlxQuoteValues.email|escape}" placeholder="{$LANG.wlxV44QuoteFEmailPh|default:'name@company.com'|escape}" autocomplete="email" required>{if $wlxQuoteErrors.email}<p class="wf-field-error">{$wlxQuoteErrors.email|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.company} has-error{/if}"><span>{$LANG.wlxV44QuoteFCompany|default:'Company'}</span><input type="text" name="company" value="{$wlxQuoteValues.company|escape}" autocomplete="organization">{if $wlxQuoteErrors.company}<p class="wf-field-error">{$wlxQuoteErrors.company|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.messenger} has-error{/if}"><span>{$LANG.wlxV44QuoteFMessenger|default:'WeChat / other contact'}</span><input type="text" name="messenger" value="{$wlxQuoteValues.messenger|escape}" placeholder="{$LANG.wlxV44QuoteFMessengerPh|default:'WeChat ID or phone'|escape}">{if $wlxQuoteErrors.messenger}<p class="wf-field-error">{$wlxQuoteErrors.messenger|escape}</p>{/if}</label>
                    </div>
                </fieldset>

                <fieldset>
                    <legend><span>02</span>{$LANG.wlxV44QuoteStepService|default:'Service'}<em aria-hidden="true">*</em></legend>
                    <div class="wf-choices is-4" role="radiogroup" aria-label="{$LANG.wlxV44QuoteFService|default:'Service'|escape}"><label class="wf-choice"><input type="radio" name="service" value="dedicated"{if $wlxQuoteValues.service == 'dedicated' || $wlxQuoteValues.service == 'gpu'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceODedicated|default:'Dedicated server'}</strong><small>{$LANG.wlxV44QuoteFServiceODedicatedDesc|default:'Bare metal, single tenant'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="colocation"{if $wlxQuoteValues.service == 'colocation'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOColocation|default:'Colocation'}</strong><small>{$LANG.wlxV44QuoteFServiceOColocationDesc|default:'Your hardware, our racks'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="ip"{if $wlxQuoteValues.service == 'ip'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOIp|default:'IP resources'}</strong><small>{$LANG.wlxV44QuoteFServiceOIpDesc|default:'IPv4, IPv6, ASN'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="other"{if $wlxQuoteValues.service == 'other' || $wlxQuoteValues.service == 'transit'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOOther|default:'Something else'}</strong><small>{$LANG.wlxV44QuoteFServiceOOtherDesc|default:'Describe it below'}</small></span></label></div>
                    {if $wlxQuoteErrors.service}<p class="wf-field-error">{$wlxQuoteErrors.service|escape}</p>{/if}
                    <div class="wf-fields">
                        <label class="wf-field{if $wlxQuoteErrors.quantity} has-error{/if}"><span>{$LANG.wlxV44QuoteFQuantity|default:'Quantity'}</span><input type="number" name="quantity" value="{$wlxQuoteValues.quantity|escape}" placeholder="{$LANG.wlxV44QuoteFQuantityPh|default:'1'|escape}" min="1" max="999">{if $wlxQuoteErrors.quantity}<p class="wf-field-error">{$wlxQuoteErrors.quantity|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.timeline} has-error{/if}"><span>{$LANG.wlxV44QuoteFTimeline|default:'Needed by'}</span><select name="timeline"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="asap"{if $wlxQuoteValues.timeline == 'asap'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOAsap|default:'As soon as possible'}</option><option value="week"{if $wlxQuoteValues.timeline == 'week'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOWeek|default:'Within 1 week'}</option><option value="month"{if $wlxQuoteValues.timeline == 'month'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOMonth|default:'Within 1 month'}</option><option value="planning"{if $wlxQuoteValues.timeline == 'planning'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOPlanning|default:'Planning stage'}</option></select></label>
                    </div>
                </fieldset>

                <fieldset>
                    <legend><span>03</span>{$LANG.wlxV44QuoteStepBudget|default:'Budget &amp; notes'}</legend>
                    <div class="wf-fields cols-1">
                        <label class="wf-field{if $wlxQuoteErrors.budget} has-error{/if}"><span>{$LANG.wlxV44QuoteFBudget|default:'Monthly budget (USD)'}</span><select name="budget"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="lt200"{if $wlxQuoteValues.budget == 'lt200'} selected{/if}>{$LANG.wlxV44QuoteFBudgetOLt200|default:'Under 200'}</option><option value="200-500"{if $wlxQuoteValues.budget == '200-500'} selected{/if}>{$LANG.wlxV44QuoteFBudgetO200500|default:'200 – 500'}</option><option value="500-1000"{if $wlxQuoteValues.budget == '500-1000'} selected{/if}>{$LANG.wlxV44QuoteFBudgetO5001000|default:'500 – 1,000'}</option><option value="1000-3000"{if $wlxQuoteValues.budget == '1000-3000'} selected{/if}>{$LANG.wlxV44QuoteFBudgetO10003000|default:'1,000 – 3,000'}</option><option value="gt3000"{if $wlxQuoteValues.budget == 'gt3000'} selected{/if}>{$LANG.wlxV44QuoteFBudgetOGt3000|default:'Over 3,000'}</option><option value="unsure"{if $wlxQuoteValues.budget == 'unsure'} selected{/if}>{$LANG.wlxV44QuoteFBudgetOUnsure|default:'Not sure yet'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.notes} has-error{/if}"><span>{$LANG.wlxV44QuoteFNotes|default:'Workload and other requirements'}</span><textarea name="notes" rows="5" maxlength="4000" placeholder="{$LANG.wlxV44QuoteFNotesPh|default:'e.g. AI inference, game servers, CDN nodes, mainland China access requirements'|escape}">{$wlxQuoteValues.notes|escape}</textarea></label>
                    </div>
                </fieldset>

                <div class="wf-submit">
                    <label class="wf-checkline{if $wlxQuoteErrors.consent} has-error{/if}">
                        <input type="checkbox" name="consent" value="yes" required{if $smarty.post.consent} checked{/if}>
                        <span>{$LANG.wlxV44QuoteConsent|default:'WLX may contact me by email or messenger about this request, as described in the'} <a href="{$WEB_ROOT}/public/legal/privacy/" target="_blank" rel="noopener">{$LANG.wlxFooterPrivacyPolicy|default:'Privacy Policy'}</a>.</span>
                    </label>
                    {if $wlxQuoteErrors.consent}<p class="wf-field-error">{$wlxQuoteErrors.consent|escape}</p>{/if}
                    <button type="submit" class="wf-btn wf-btn-primary wf-btn-lg" data-wlx-submit>{$LANG.wlxV44QuoteSubmit|default:'Send request'}</button>
                    <p class="wf-note">{$LANG.wlxV44QuoteSubmitNote|default:'You will receive a confirmation email right away and a quote within 24 hours.'}</p>
                </div>
            </form>
        {/if}
        <p class="wf-quote-direct">{$LANG.wlxV44QuoteDirect|default:'Prefer to talk directly?'} <a href="mailto:wlx@wlx.hk">wlx@wlx.hk</a></p>
    </div>
</section>
<script src="{$WEB_ROOT}/templates/{$template}/js/wlx-network.js?v={$versionHash}" defer></script>
