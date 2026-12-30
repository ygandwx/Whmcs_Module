{* /public/service/gpu-servers/ — GPU products come from the same inventory hook (products with a gpu tag). *}
<section class="wf-hero">
    <div class="wf-hero-in">
    <div class="wf-hero-copy">
        <h1 class="wf-h1 wf-rise-2">{$LANG.wlxF_gpuTitle|default:'GPU servers for inference, close to Asia.'}</h1>
        <p class="wf-lead wf-rise-3">{$LANG.wlxF_gpuLead|default:'Dedicated GPU servers for LLM inference, RAG and private models — on hardware nobody else shares, at a fixed monthly price.'}</p>
        <div class="wf-actions wf-rise-3">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="#inventory">{$LANG.wlxF_gpuSee|default:'See GPU servers'}</a>
            <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/?service=gpu">{$LANG.wlxF_gpuCustom|default:'Plan a custom build'}</a>
        </div>
    </div>
    <div class="wf-hero-media">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/gpu.svg" alt="" width="640" height="480">
    </div>
    </div>
</section>

<section class="wf-section" id="inventory">
    <div class="wf-title" data-reveal>
        <h2 class="wf-h2">{$LANG.wlxF_gpuInStock|default:'GPU configurations'}</h2>
    </div>
    <div data-reveal data-reveal-delay="1">
        {include file="$template/includes/wf-inventory.tpl" mode="full" preset="gpu"}
    </div>
</section>

<section class="wf-section">
    <div class="wf-split">
        <div data-reveal>
            <h2 class="wf-h2">{$LANG.wlxF_workloadsTitle|default:'What customers run on GPU servers'}</h2>
            <ul class="wf-checks">
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_wl1|default:'LLM inference'}</b><span>{$LANG.wlxF_wl1Text|default:'Serve open-weight models behind your own API, without per-token fees.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_wl2|default:'RAG and vector search'}</b><span>{$LANG.wlxF_wl2Text|default:'Pair the GPU with large memory for embeddings and retrieval.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_wl3|default:'Private models'}</b><span>{$LANG.wlxF_wl3Text|default:'Keep weights and data on hardware only you control.'}</span></div></li>
            </ul>
        </div>
        <div data-reveal data-reveal-delay="1">
            <figure class="wf-art"><img src="{$WEB_ROOT}/templates/{$template}/img/art/rack.svg" alt="" width="640" height="480"></figure>
        </div>
    </div>
</section>

<section class="wf-section" data-reveal>
    <h2 class="wf-h2">{$LANG.wlxF_gpuBuildTitle|default:'Need a different GPU?'}</h2>
    <p class="wf-text is-center">{$LANG.wlxF_gpuBuildText|default:'Tell us the model, context length and throughput you need, and we will spec a server around it.'}</p>
    <ol class="wf-steps cols-3">
        <li><h3>{$LANG.wlxF_gpuStep1|default:'Tell us the workload'}</h3><p>{$LANG.wlxF_gpuStep1Text|default:'Model, batch size, memory and network needs.'}</p></li>
        <li><h3>{$LANG.wlxF_gpuStep2|default:'Get a proposal'}</h3><p>{$LANG.wlxF_gpuStep2Text|default:'A configuration and monthly price within 24 hours.'}</p></li>
        <li><h3>{$LANG.wlxF_gpuStep3|default:'Deploy in Hong Kong'}</h3><p>{$LANG.wlxF_gpuStep3Text|default:'Racked, cabled and connected to our network.'}</p></li>
    </ol>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxF_ctaAiTitle|default:'Plan an AI deployment' p=$LANG.wlxF_ctaAiText|default:'Talk to an engineer about GPUs, memory and network for your model.' svc="gpu"}
