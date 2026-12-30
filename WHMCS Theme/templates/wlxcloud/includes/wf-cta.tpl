{* Closing call to action. Params: t = title, p = text, svc = quote service key. *}
<section class="wf-cta-band">
    <h2 class="wf-h2">{$t}</h2>
    <p>{$p}</p>
    <div class="wf-actions">
        <a class="wf-btn wf-btn-primary wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/{if $svc}?service={$svc}{/if}">{$LANG.wlxF_requestQuote|default:'Request a quote'}</a>
        <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/contact/">{$LANG.wlxF_navContact|default:'Contact us'}</a>
    </div>
</section>
