{* Closing call to action. Params: t = title, p = text, svc = quote service key,
   ticket = true to open an IP enquiry ticket instead of the quote form. *}
<section class="wf-cta-band">
    <h2 class="wf-h2">{$t}</h2>
    <p>{$p}</p>
    <div class="wf-actions">
        {if $ticket}<a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/submitticket.php?step=2&amp;deptid=1" data-wf-ticket data-subject="{$LANG.wlxC_tkIpSubject|default:'IP and ASN enquiry'|escape}" data-message="{$LANG.wlxC_tkIp|default:'Service (lease, buy or ASN): |Size: |Region: |Purpose: '|escape}">{$LANG.wlxC_openTicket|default:'Open a ticket'}</a>{else}<a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/{if $svc}?service={$svc}{/if}">{$LANG.wlxF_requestQuote|default:'Request a quote'}</a>{/if}
        <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/contact/">{$LANG.wlxF_navContact|default:'Contact us'}</a>
    </div>
</section>
