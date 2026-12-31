{* /public/solutions/{ai|virtualisation|data}/ — one template, content chosen by $wlxPublicPageKey. *}
{if $wlxPublicPageKey == 'virtualisation'}
    {assign var=wfSolEyebrow value=$LANG.wlxF_solVirtEyebrow|default:'Solutions · Virtualisation'}
    {assign var=wfSolTitle value=$LANG.wlxF_solVirtTitle|default:'Your own private cloud, on dedicated hardware.'}
    {assign var=wfSolLead value=$LANG.wlxF_solVirtLead|default:'Run your hypervisor of choice on large-memory servers, with extra IPv4 and IPv6 for your virtual machines.'}
    {assign var=wfSolArt value='layers'}
{elseif $wlxPublicPageKey == 'data'}
    {assign var=wfSolEyebrow value=$LANG.wlxF_solDataEyebrow|default:'Solutions · Data'}
    {assign var=wfSolTitle value=$LANG.wlxF_solDataTitle|default:'Memory and NVMe for data-heavy applications.'}
    {assign var=wfSolLead value=$LANG.wlxF_solDataLead|default:'Databases, analytics and caches on servers with up to 512 GB of memory and fast NVMe storage.'}
    {assign var=wfSolArt value='server'}
{else}
    {assign var=wfSolEyebrow value=$LANG.wlxF_solAiEyebrow|default:'Solutions · AI'}
    {assign var=wfSolTitle value=$LANG.wlxF_solAiTitle|default:'AI inference and private models, on hardware you control.'}
    {assign var=wfSolLead value=$LANG.wlxF_solAiLead|default:'Serve models, run RAG pipelines and keep your data on dedicated servers close to users in Asia-Pacific, with predictable monthly pricing.'}
    {assign var=wfSolArt value='gpu'}
{/if}

<section class="wf-hero">
    <div class="wf-hero-in">
    <div class="wf-hero-copy">
        <h1 class="wf-h1 wf-rise-2">{$wfSolTitle}</h1>
        <p class="wf-lead wf-rise-3">{$wfSolLead}</p>
        <div class="wf-actions wf-rise-3">
            <a class="wf-btn wf-btn-primary wf-btn-lg" href="#recommended">{$LANG.wlxF_solSeeServers|default:'See recommended servers'}</a>
            <a class="wf-btn wf-btn-ghost wf-btn-lg" href="{$WEB_ROOT}/public/company/quote/">{$LANG.wlxF_talkEngineer|default:'Talk to an engineer'}</a>
        </div>
    </div>
    <div class="wf-hero-media">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/{$wfSolArt}.svg" alt="" width="640" height="480">
    </div>
    </div>
</section>

<section class="wf-section">
    <div class="wf-split is-top">
        <div data-reveal>
            {if $wlxPublicPageKey == 'virtualisation'}
                <h2 class="wf-h2">{$LANG.wlxF_solVirtWhy|default:'No noisy neighbours, no resource limits'}</h2>
            {elseif $wlxPublicPageKey == 'data'}
                <h2 class="wf-h2">{$LANG.wlxF_solDataWhy|default:'Consistent performance for every query'}</h2>
            {else}
                <h2 class="wf-h2">{$LANG.wlxF_solAiWhy|default:'No shared GPUs, no per-token bills'}</h2>
            {/if}
        </div>
        <ul class="wf-checks" data-reveal data-reveal-delay="1" style="margin-top:0">
            {if $wlxPublicPageKey == 'virtualisation'}
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_virt1|default:'Every core is yours'}</b><span>{$LANG.wlxF_virt1Text|default:'Split the whole server into the VMs you need.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_virt2|default:'Addresses for your VMs'}</b><span>{$LANG.wlxF_virt2Text|default:'Add IPv4 blocks and IPv6 from our LIR team.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_virt3|default:'Room to grow'}</b><span>{$LANG.wlxF_virt3Text|default:'Add another server or move to a larger one when you need it.'}</span></div></li>
            {elseif $wlxPublicPageKey == 'data'}
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_data1|default:'Large memory'}</b><span>{$LANG.wlxF_data1Text|default:'Up to 512 GB of memory to keep working sets in RAM.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_data2|default:'All-NVMe storage'}</b><span>{$LANG.wlxF_data2Text|default:'Fast local NVMe for databases and logs.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_data3|default:'20 TB of transfer'}</b><span>{$LANG.wlxF_data3Text|default:'Move data in and out at 1 Gbps on every plan.'}</span></div></li>
            {else}
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_ai1|default:'Predictable cost'}</b><span>{$LANG.wlxF_ai1Text|default:'A fixed monthly price instead of usage-based fees.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_ai2|default:'Data stays put'}</b><span>{$LANG.wlxF_ai2Text|default:'Models and data stay on hardware only you use.'}</span></div></li>
                <li>{include file="$template/includes/wf-icon.tpl" i="check"}<div><b>{$LANG.wlxF_ai3|default:'Room to grow'}</b><span>{$LANG.wlxF_ai3Text|default:'Add memory, storage or another server when you need it.'}</span></div></li>
            {/if}
        </ul>
    </div>
</section>

<section class="wf-section" id="recommended" data-reveal>
    <h2 class="wf-h2" style="margin-bottom:40px">{$LANG.wlxF_recTitle|default:'Servers we suggest for this workload'}</h2>
    <div class="wf-cards">
        {if $wlxPublicPageKey == 'virtualisation'}
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recVirt1Tag|default:'Large hosts'}</span><h3>AMD EPYC 7A23 · 512 GB</h3><p>{$LANG.wlxF_recVirt1|default:'512 GB of memory for dense virtual machine hosts.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=large#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recVirt2Tag|default:'Balanced'}</span><h3>AMD EPYC 7A23 · 256 GB</h3><p>{$LANG.wlxF_recVirt2|default:'256 GB of memory and 3.84 TB NVMe for mid-sized clusters.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=amd#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recVirt3Tag|default:'Fast cores'}</span><h3>AMD Ryzen 9 9955HX</h3><p>{$LANG.wlxF_recVirt3|default:'High clock speeds for latency-sensitive guests.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=amd#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
        {elseif $wlxPublicPageKey == 'data'}
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recData1Tag|default:'In-memory'}</span><h3>AMD EPYC 7A23 · 512 GB</h3><p>{$LANG.wlxF_recData1|default:'512 GB of memory and 7.68 TB NVMe for large datasets.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=large#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recData2Tag|default:'Databases'}</span><h3>AMD EPYC 7A23 · 256 GB</h3><p>{$LANG.wlxF_recData2|default:'256 GB of memory for relational and analytical databases.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=large#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recData3Tag|default:'App tier'}</span><h3>AMD Ryzen 9 9955HX</h3><p>{$LANG.wlxF_recData3|default:'Fast cores for the services in front of your data.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=amd#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
        {else}
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recAi1Tag|default:'GPU inference'}</span><h3>Core Ultra 9 285HX + RTX 4070</h3><p>{$LANG.wlxF_recAi1|default:'192 GB of memory for serving models on the GPU.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/gpu-servers/#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recAi2Tag|default:'Vector databases'}</span><h3>AMD EPYC 7A23 · 512 GB</h3><p>{$LANG.wlxF_recAi2|default:'512 GB of memory and 7.68 TB NVMe for large indexes.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=large#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
            <div class="wf-card"><span class="wf-card-tag">{$LANG.wlxF_recAi3Tag|default:'API &amp; app servers'}</span><h3>AMD Ryzen 9 9955HX</h3><p>{$LANG.wlxF_recAi3|default:'Fast single-thread cores for the services around your model.'}</p><div class="wf-card-foot"><a class="wf-link" href="{$WEB_ROOT}/public/service/dedicated-servers/?filter=amd#inventory">{$LANG.wlxF_seeInventory|default:'See in inventory'}</a></div></div>
        {/if}
    </div>
</section>

<section class="wf-section wf-section-tight" data-reveal>
    <div class="wf-cards" style="margin-top:24px">
        {if $wlxPublicPageKey != 'ai'}<a class="wf-route" href="{$WEB_ROOT}/public/solutions/ai/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="ai"}</span><span><b>{$LANG.wlxF_navSolAi|default:'AI inference &amp; private models'}</b></span></a>{/if}
        {if $wlxPublicPageKey != 'virtualisation'}<a class="wf-route" href="{$WEB_ROOT}/public/solutions/virtualisation/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="layers"}</span><span><b>{$LANG.wlxF_navSolVirt|default:'Virtualisation &amp; private cloud'}</b></span></a>{/if}
        {if $wlxPublicPageKey != 'data'}<a class="wf-route" href="{$WEB_ROOT}/public/solutions/data/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="db"}</span><span><b>{$LANG.wlxF_navSolData|default:'Data-intensive applications'}</b></span></a>{/if}
        <a class="wf-route" href="{$WEB_ROOT}/public/service/ip-transit/"><span class="wf-ico">{include file="$template/includes/wf-icon.tpl" i="globe"}</span><span><b>{$LANG.wlxF_navSolNet|default:'Network &amp; BGP'}</b></span></a>
    </div>
</section>

{include file="$template/includes/wf-cta.tpl" t=$LANG.wlxF_ctaSolTitle|default:'Plan your deployment' p=$LANG.wlxF_ctaSolText|default:'Tell us about your workload and traffic. We reply within 24 hours with a configuration.' svc="dedicated"}
