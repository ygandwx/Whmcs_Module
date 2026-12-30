{* /public/company/quote/ — handled by public/company/quote/index.php (opens a WHMCS ticket).
   Field names, the token, the honeypot (website) and consent must stay as they are. *}
<section class="wf-page-head">
    <h1 class="wf-h1 wf-rise-2">{$LANG.wlxV44QuoteTitle|default:'Tell us what you need. We reply within 24 hours.'}</h1>
    <p class="wf-lead wf-rise-3">{$LANG.wlxV44QuoteText|default:'Share the configuration, network, and budget you have in mind. A Hong Kong engineer checks stock and routing and sends a written quote to your email.'}</p>
</section>

<section class="wf-section">
    <div class="wf-split is-top">
        <div style="flex:999 1 620px">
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
                    <div class="wf-choices" role="radiogroup" aria-label="{$LANG.wlxV44QuoteFService|default:'Service'|escape}"><label class="wf-choice"><input type="radio" name="service" value="dedicated"{if $wlxQuoteValues.service == 'dedicated'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceODedicated|default:'Dedicated server'}</strong><small>{$LANG.wlxV44QuoteFServiceODedicatedDesc|default:'Bare metal, single tenant'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="gpu"{if $wlxQuoteValues.service == 'gpu'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOGpu|default:'GPU server'}</strong><small>{$LANG.wlxV44QuoteFServiceOGpuDesc|default:'AI inference and rendering'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="colocation"{if $wlxQuoteValues.service == 'colocation'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOColocation|default:'Colocation'}</strong><small>{$LANG.wlxV44QuoteFServiceOColocationDesc|default:'Your hardware, our racks'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="transit"{if $wlxQuoteValues.service == 'transit'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOTransit|default:'IP transit'}</strong><small>{$LANG.wlxV44QuoteFServiceOTransitDesc|default:'Bandwidth and BGP sessions'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="ip"{if $wlxQuoteValues.service == 'ip'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOIp|default:'IP resources'}</strong><small>{$LANG.wlxV44QuoteFServiceOIpDesc|default:'IPv4, IPv6, ASN'}</small></span></label><label class="wf-choice"><input type="radio" name="service" value="other"{if $wlxQuoteValues.service == 'other'} checked{/if}><span><strong>{$LANG.wlxV44QuoteFServiceOOther|default:'Something else'}</strong><small>{$LANG.wlxV44QuoteFServiceOOtherDesc|default:'Describe it below'}</small></span></label></div>
                    {if $wlxQuoteErrors.service}<p class="wf-field-error">{$wlxQuoteErrors.service|escape}</p>{/if}
                    <div class="wf-fields cols-3">
                        <label class="wf-field{if $wlxQuoteErrors.quantity} has-error{/if}"><span>{$LANG.wlxV44QuoteFQuantity|default:'Quantity'}</span><input type="number" name="quantity" value="{$wlxQuoteValues.quantity|escape}" placeholder="{$LANG.wlxV44QuoteFQuantityPh|default:'1'|escape}" min="1" max="999">{if $wlxQuoteErrors.quantity}<p class="wf-field-error">{$wlxQuoteErrors.quantity|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.timeline} has-error{/if}"><span>{$LANG.wlxV44QuoteFTimeline|default:'Needed by'}</span><select name="timeline"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="asap"{if $wlxQuoteValues.timeline == 'asap'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOAsap|default:'As soon as possible'}</option><option value="week"{if $wlxQuoteValues.timeline == 'week'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOWeek|default:'Within 1 week'}</option><option value="month"{if $wlxQuoteValues.timeline == 'month'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOMonth|default:'Within 1 month'}</option><option value="planning"{if $wlxQuoteValues.timeline == 'planning'} selected{/if}>{$LANG.wlxV44QuoteFTimelineOPlanning|default:'Planning stage'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.term} has-error{/if}"><span>{$LANG.wlxV44QuoteFTerm|default:'Contract term'}</span><select name="term"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="monthly"{if $wlxQuoteValues.term == 'monthly'} selected{/if}>{$LANG.wlxV44QuoteFTermOMonthly|default:'Monthly'}</option><option value="quarterly"{if $wlxQuoteValues.term == 'quarterly'} selected{/if}>{$LANG.wlxV44QuoteFTermOQuarterly|default:'Quarterly'}</option><option value="annual"{if $wlxQuoteValues.term == 'annual'} selected{/if}>{$LANG.wlxV44QuoteFTermOAnnual|default:'Annual'}</option><option value="multi"{if $wlxQuoteValues.term == 'multi'} selected{/if}>{$LANG.wlxV44QuoteFTermOMulti|default:'Multi-year'}</option></select></label>
                    </div>
                </fieldset>

                <fieldset>
                    <legend><span>03</span>{$LANG.wlxV44QuoteStepHardware|default:'Hardware'}</legend>
                    <div class="wf-fields">
                        <label class="wf-field{if $wlxQuoteErrors.cpu} has-error{/if}"><span>{$LANG.wlxV44QuoteFCpu|default:'Processor'}</span><select name="cpu"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="285hx"{if $wlxQuoteValues.cpu == '285hx'} selected{/if}>{$LANG.wlxV44QuoteFCpuO285hx|default:'Intel Core Ultra 9 285HX'}</option><option value="9955hx"{if $wlxQuoteValues.cpu == '9955hx'} selected{/if}>{$LANG.wlxV44QuoteFCpuO9955hx|default:'AMD Ryzen 9 9955HX'}</option><option value="9950x"{if $wlxQuoteValues.cpu == '9950x'} selected{/if}>{$LANG.wlxV44QuoteFCpuO9950x|default:'AMD Ryzen 9 9950X'}</option><option value="5950x"{if $wlxQuoteValues.cpu == '5950x'} selected{/if}>{$LANG.wlxV44QuoteFCpuO5950x|default:'AMD Ryzen 9 5950X'}</option><option value="7663"{if $wlxQuoteValues.cpu == '7663'} selected{/if}>{$LANG.wlxV44QuoteFCpuO7663|default:'AMD EPYC 7663'}</option><option value="7b13"{if $wlxQuoteValues.cpu == '7b13'} selected{/if}>{$LANG.wlxV44QuoteFCpuO7b13|default:'AMD EPYC 7B13'}</option><option value="epyc"{if $wlxQuoteValues.cpu == 'epyc'} selected{/if}>{$LANG.wlxV44QuoteFCpuOEpyc|default:'Other AMD EPYC'}</option><option value="xeon"{if $wlxQuoteValues.cpu == 'xeon'} selected{/if}>{$LANG.wlxV44QuoteFCpuOXeon|default:'Intel Xeon'}</option><option value="unsure"{if $wlxQuoteValues.cpu == 'unsure'} selected{/if}>{$LANG.wlxV44QuoteFCpuOUnsure|default:'Recommend for me'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.memory} has-error{/if}"><span>{$LANG.wlxV44QuoteFMemory|default:'Memory'}</span><select name="memory"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="32"{if $wlxQuoteValues.memory == '32'} selected{/if}>{$LANG.wlxV44QuoteFMemoryO32|default:'32 GB'}</option><option value="64"{if $wlxQuoteValues.memory == '64'} selected{/if}>{$LANG.wlxV44QuoteFMemoryO64|default:'64 GB'}</option><option value="128"{if $wlxQuoteValues.memory == '128'} selected{/if}>{$LANG.wlxV44QuoteFMemoryO128|default:'128 GB'}</option><option value="192"{if $wlxQuoteValues.memory == '192'} selected{/if}>{$LANG.wlxV44QuoteFMemoryO192|default:'192 GB'}</option><option value="256"{if $wlxQuoteValues.memory == '256'} selected{/if}>{$LANG.wlxV44QuoteFMemoryO256|default:'256 GB or more'}</option><option value="custom"{if $wlxQuoteValues.memory == 'custom'} selected{/if}>{$LANG.wlxV44QuoteFMemoryOCustom|default:'Custom'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.cpu_other} has-error{/if}"><span>{$LANG.wlxV44QuoteFCpuOther|default:'Other processor or requirement'}</span><input type="text" name="cpu_other" value="{$wlxQuoteValues.cpu_other|escape}" placeholder="{$LANG.wlxV44QuoteFCpuOtherPh|default:'e.g. ECC memory required'|escape}">{if $wlxQuoteErrors.cpu_other}<p class="wf-field-error">{$wlxQuoteErrors.cpu_other|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.storage} has-error{/if}"><span>{$LANG.wlxV44QuoteFStorage|default:'Storage'}</span><input type="text" name="storage" value="{$wlxQuoteValues.storage|escape}" placeholder="{$LANG.wlxV44QuoteFStoragePh|default:'2 × 3.84 TB NVMe'|escape}">{if $wlxQuoteErrors.storage}<p class="wf-field-error">{$wlxQuoteErrors.storage|escape}</p>{/if}</label>
                        <label class="wf-field{if $wlxQuoteErrors.gpu} has-error{/if}"><span>{$LANG.wlxV44QuoteFGpu|default:'GPU'}</span><input type="text" name="gpu" value="{$wlxQuoteValues.gpu|escape}" placeholder="{$LANG.wlxV44QuoteFGpuPh|default:'RTX 4090 × 2'|escape}">{if $wlxQuoteErrors.gpu}<p class="wf-field-error">{$wlxQuoteErrors.gpu|escape}</p>{/if}</label>
                    </div>
                </fieldset>

                <fieldset>
                    <legend><span>04</span>{$LANG.wlxV44QuoteStepNetwork|default:'Network &amp; IP'}</legend>
                    <div class="wf-fields">
                        <label class="wf-field{if $wlxQuoteErrors.port} has-error{/if}"><span>{$LANG.wlxV44QuoteFPort|default:'Port speed'}</span><select name="port"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="100m"{if $wlxQuoteValues.port == '100m'} selected{/if}>{$LANG.wlxV44QuoteFPortO100m|default:'100 Mbps'}</option><option value="1g"{if $wlxQuoteValues.port == '1g'} selected{/if}>{$LANG.wlxV44QuoteFPortO1g|default:'1 Gbps'}</option><option value="10g"{if $wlxQuoteValues.port == '10g'} selected{/if}>{$LANG.wlxV44QuoteFPortO10g|default:'10 Gbps'}</option><option value="custom"{if $wlxQuoteValues.port == 'custom'} selected{/if}>{$LANG.wlxV44QuoteFPortOCustom|default:'Custom'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.bandwidth} has-error{/if}"><span>{$LANG.wlxV44QuoteFBandwidth|default:'Bandwidth billing'}</span><select name="bandwidth"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="unmetered"{if $wlxQuoteValues.bandwidth == 'unmetered'} selected{/if}>{$LANG.wlxV44QuoteFBandwidthOUnmetered|default:'Unmetered / dedicated'}</option><option value="transfer"{if $wlxQuoteValues.bandwidth == 'transfer'} selected{/if}>{$LANG.wlxV44QuoteFBandwidthOTransfer|default:'Monthly transfer'}</option><option value="95th"{if $wlxQuoteValues.bandwidth == '95th'} selected{/if}>{$LANG.wlxV44QuoteFBandwidthO95th|default:'95th percentile'}</option><option value="unsure"{if $wlxQuoteValues.bandwidth == 'unsure'} selected{/if}>{$LANG.wlxV44QuoteFBandwidthOUnsure|default:'Not sure'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.route} has-error{/if}"><span>{$LANG.wlxV44QuoteFRoute|default:'Main audience'}</span><select name="route"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="international"{if $wlxQuoteValues.route == 'international'} selected{/if}>{$LANG.wlxV44QuoteFRouteOInternational|default:'International'}</option><option value="china"{if $wlxQuoteValues.route == 'china'} selected{/if}>{$LANG.wlxV44QuoteFRouteOChina|default:'Mainland China'}</option><option value="mixed"{if $wlxQuoteValues.route == 'mixed'} selected{/if}>{$LANG.wlxV44QuoteFRouteOMixed|default:'Both'}</option><option value="unsure"{if $wlxQuoteValues.route == 'unsure'} selected{/if}>{$LANG.wlxV44QuoteFRouteOUnsure|default:'Not sure'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.ipv4} has-error{/if}"><span>{$LANG.wlxV44QuoteFIpv4|default:'IPv4 addresses'}</span><select name="ipv4"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="1"{if $wlxQuoteValues.ipv4 == '1'} selected{/if}>{$LANG.wlxV44QuoteFIpv4O1|default:'1 (/32)'}</option><option value="8"{if $wlxQuoteValues.ipv4 == '8'} selected{/if}>{$LANG.wlxV44QuoteFIpv4O8|default:'8 (/29)'}</option><option value="16"{if $wlxQuoteValues.ipv4 == '16'} selected{/if}>{$LANG.wlxV44QuoteFIpv4O16|default:'16 (/28)'}</option><option value="32"{if $wlxQuoteValues.ipv4 == '32'} selected{/if}>{$LANG.wlxV44QuoteFIpv4O32|default:'32 (/27)'}</option><option value="256"{if $wlxQuoteValues.ipv4 == '256'} selected{/if}>{$LANG.wlxV44QuoteFIpv4O256|default:'256 (/24)'}</option><option value="custom"{if $wlxQuoteValues.ipv4 == 'custom'} selected{/if}>{$LANG.wlxV44QuoteFIpv4OCustom|default:'Custom'}</option></select></label>
                    </div>
                    <div class="wf-checklines">
                        <label class="wf-checkline"><input type="checkbox" name="ipv6" value="yes"{if $wlxQuoteValues.ipv6 == 'yes'} checked{/if}><span>{$LANG.wlxV44QuoteFIpv6|default:'IPv6 required'}</span></label>
                        <label class="wf-checkline"><input type="checkbox" name="ddos" value="yes"{if $wlxQuoteValues.ddos == 'yes'} checked{/if}><span>{$LANG.wlxV44QuoteFDdos|default:'DDoS protection required'}</span></label>
                    </div>
                </fieldset>

                <fieldset>
                    <legend><span>05</span>{$LANG.wlxV44QuoteStepBudget|default:'Budget &amp; notes'}</legend>
                    <div class="wf-fields cols-1">
                        <label class="wf-field{if $wlxQuoteErrors.budget} has-error{/if}"><span>{$LANG.wlxV44QuoteFBudget|default:'Monthly budget (USD)'}</span><select name="budget"><option value="">{$LANG.wlxV44QuoteChoose|default:'Select…'}</option><option value="lt200"{if $wlxQuoteValues.budget == 'lt200'} selected{/if}>{$LANG.wlxV44QuoteFBudgetOLt200|default:'Under 200'}</option><option value="200-500"{if $wlxQuoteValues.budget == '200-500'} selected{/if}>{$LANG.wlxV44QuoteFBudgetO200500|default:'200 – 500'}</option><option value="500-1000"{if $wlxQuoteValues.budget == '500-1000'} selected{/if}>{$LANG.wlxV44QuoteFBudgetO5001000|default:'500 – 1,000'}</option><option value="1000-3000"{if $wlxQuoteValues.budget == '1000-3000'} selected{/if}>{$LANG.wlxV44QuoteFBudgetO10003000|default:'1,000 – 3,000'}</option><option value="gt3000"{if $wlxQuoteValues.budget == 'gt3000'} selected{/if}>{$LANG.wlxV44QuoteFBudgetOGt3000|default:'Over 3,000'}</option><option value="unsure"{if $wlxQuoteValues.budget == 'unsure'} selected{/if}>{$LANG.wlxV44QuoteFBudgetOUnsure|default:'Not sure yet'}</option></select></label>
                        <label class="wf-field{if $wlxQuoteErrors.notes} has-error{/if}"><span>{$LANG.wlxV44QuoteFNotes|default:'Workload and other requirements'}</span><textarea name="notes" rows="6" maxlength="4000" placeholder="{$LANG.wlxV44QuoteFNotesPh|default:'e.g. AI inference, game servers, CDN nodes, mainland China access requirements'|escape}">{$wlxQuoteValues.notes|escape}</textarea></label>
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
        </div>
        <aside class="wf-aside" style="flex:1 1 300px">
            <div class="wf-aside-card">
                <div class="wf-big">24h</div>
                <p class="wf-note" style="margin-top:10px">{$LANG.wlxV44QuotePromise|default:'Quote turnaround after we receive your request.'}</p>
            </div>
            <div class="wf-aside-card">
                <ol class="wf-steps cols-3" style="grid-template-columns:1fr;margin:0">
                    <li><p>{$LANG.wlxV44QuoteFlowOne|default:'Send your requirement'}</p></li>
                    <li><p>{$LANG.wlxV44QuoteFlowTwo|default:'We confirm stock, routing, and IP resources'}</p></li>
                    <li><p>{$LANG.wlxV44QuoteFlowThree|default:'Written quote by email within 24 hours'}</p></li>
                </ol>
            </div>
            <div class="wf-aside-card">
                <p class="wf-label">{$LANG.wlxV44QuoteDirect|default:'Prefer to talk directly?'}</p>
                <ul class="wf-footer-contact" style="margin-top:16px">
                    <li><a href="mailto:wlx@wlx.hk">{include file="$template/includes/wf-icon.tpl" i="mail"}wlx@wlx.hk</a></li>
                </ul>
            </div>
        </aside>
    </div>
</section>
<script src="{$WEB_ROOT}/templates/{$template}/js/wlx-network.js?v={$versionHash}" defer></script>
