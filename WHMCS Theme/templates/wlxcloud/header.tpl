{include file="$template/includes/wf-mode.tpl"}
<!doctype html>
<html lang="{if $language|lower == 'chinese'}zh-Hant{else}en{/if}">
<head>
    <meta charset="{$charset}" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    {if $templatefile == 'homepage'}
        <title>{$LANG.wlxF_metaHomeTitle|default:'WLX Limited · Dedicated servers, IP resources and colocation in Asia-Pacific'}</title>
    {else}
        <title>{if $kbarticle.title}{$kbarticle.title} - {/if}{if $inShoppingCart}{$LANG.wlxC_orderTitle|default:'Order'}{else}{$pagetitle}{/if} · WLX</title>
    {/if}
    {if $wfMarketing}
        {if $wlxPublicPageKey == 'dedicated'}{assign var=wfDesc value=$LANG.wlxF_metaDedicated|default:'Dedicated servers for Asia-Pacific: AMD Ryzen, EPYC and Intel platforms with NVMe storage and 20 TB of transfer at 1 Gbps. First location: Hong Kong.'}
        {elseif $wlxPublicPageKey == 'gpu'}{assign var=wfDesc value=$LANG.wlxF_metaGpu|default:'GPU servers for AI inference and private models in Asia-Pacific, on dedicated hardware with fixed monthly pricing.'}
        {elseif $wlxPublicPageKey == 'colocation'}{assign var=wfDesc value=$LANG.wlxF_metaColo|default:'Colocation in Asia-Pacific with A + B power feeds, cross-connects, BGP and IP transit, and remote hands. Available now in Hong Kong.'}
        {elseif $wlxPublicPageKey == 'transit'}{assign var=wfDesc value=$LANG.wlxF_metaTransit|default:'IP transit for Asia-Pacific: blended upstream carriers, BGP sessions and RPKI-aware routing.'}
        {elseif $wlxPublicPageKey == 'lir'}{assign var=wfDesc value=$LANG.wlxF_metaLir|default:'Lease IPv4 and IPv6 addresses from Asia-Pacific, North America and other regions, or register an ASN. WLX is an LIR member of RIPE NCC, ARIN and APNIC.'}
        {elseif $wlxPublicSection == 'solutions'}{assign var=wfDesc value=$LANG.wlxF_metaSolutions|default:'Recommended WLX servers and network setups for AI, virtualisation and data-intensive workloads in Asia-Pacific.'}
        {elseif $wlxPublicPageKey == 'network'}{assign var=wfDesc value=$LANG.wlxF_metaNetwork|default:'Test the WLX network: run ping, MTR, traceroute and NextTrace to your own IP.'}
        {elseif $wlxPublicPageKey == 'contact' || $wlxPublicPageKey == 'quote'}{assign var=wfDesc value=$LANG.wlxF_metaContact|default:'Contact WLX Limited by email at wlx@wlx.hk. Quotes are answered within 24 hours.'}
        {elseif $wlxPublicPageKey == 'about'}{assign var=wfDesc value=$LANG.wlxF_metaAbout|default:'WLX Limited provides dedicated servers, colocation, IP and network services for Asia-Pacific on its own hardware and network.'}
        {else}{assign var=wfDesc value=$LANG.wlxF_metaHome|default:'WLX Limited provides dedicated servers, GPU servers, colocation, IP transit and IP resources across Asia-Pacific, starting in Hong Kong.'}{/if}
        <meta name="description" content="{$wfDesc|escape}">
        <meta property="og:type" content="website">
        <meta property="og:site_name" content="WLX Limited">
        <meta property="og:title" content="{if $templatefile == 'homepage'}WLX Limited{else}{$pagetitle|escape} · WLX Limited{/if}">
        <meta property="og:description" content="{$wfDesc|escape}">
        <meta property="og:image" content="{$systemurl}templates/{$template}/img/og.png?v=2">
        <meta name="twitter:card" content="summary_large_image">
    {/if}
    {include file="$template/includes/head.tpl"}
    {$headoutput}
</head>
<body class="wf-body {if $wfMarketing}wf-marketing{else}wf-app{/if}{if $wfAuth} wf-auth{/if}{if $wlxPublicPageKey} wf-page-{$wlxPublicPageKey|escape}{/if} primary-bg-color" data-phone-cc-input="{$phoneNumberInputStyle}">
    {if $captcha}{$captcha->getMarkup()}{/if}
    {$headeroutput}
    <a class="wf-skip" href="#wf-main">{$LANG.wlxF_skip|default:'Skip to content'}</a>

    <header id="header" class="wf-header">
        <div class="wf-container wf-header-inner">
            <a class="wf-logo" href="{$WEB_ROOT}/" aria-label="WLX Limited">
                <span class="wf-logo-mark" aria-hidden="true"><img src="{$WEB_ROOT}/templates/{$template}/img/wlx-mark.svg" alt="" width="24" height="24"></span><span class="wf-logo-word">WLX</span>
            </a>

            <nav class="wf-nav" id="wfNav" aria-label="{$LANG.wlxF_primaryNav|default:'Main menu'|escape}">
                <ul class="wf-nav-list">
                    <li class="wf-nav-item"><a class="wf-nav-link{if $wlxPublicPageKey == 'dedicated'} is-current{/if}" href="{$WEB_ROOT}/public/service/dedicated-servers/">{$LANG.wlxF_navDedicated|default:'Dedicated servers'}</a></li>
                    <li class="wf-nav-item"><a class="wf-nav-link{if $wlxPublicPageKey == 'lir'} is-current{/if}" href="{$WEB_ROOT}/public/service/lir-service/">{$LANG.wlxC_navIp|default:'IP and ASN'}</a></li>
                    <li class="wf-nav-item">
                        <button type="button" class="wf-nav-link{if in_array($wlxPublicPageKey, ['gpu', 'colocation', 'transit'])} is-current{/if}" aria-expanded="false" aria-controls="wfMegaProducts" data-wf-menu>{$LANG.wlxC_navAll|default:'All products'}{include file="$template/includes/wf-icon.tpl" i="chevron-down"}</button>
                        <div class="wf-mega" id="wfMegaProducts">
                            <div class="wf-container wf-mega-cols">
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxC_colServers|default:'Servers'}</p>
                                    <a href="{$WEB_ROOT}/public/service/dedicated-servers/"{if $wlxPublicPageKey == 'dedicated'} aria-current="page"{/if}><b>{$LANG.wlxF_navDedicated|default:'Dedicated servers'}</b><span>{$LANG.wlxC_megaDedicated|default:'Ryzen, EPYC and Core Ultra with live stock'}</span></a>
                                    <a href="{$WEB_ROOT}/public/service/gpu-servers/"{if $wlxPublicPageKey == 'gpu'} aria-current="page"{/if}><b>{$LANG.wlxF_navGpu|default:'GPU servers'}</b><span>{$LANG.wlxC_megaGpu|default:'For inference and private models'}</span></a>
                                </div>
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxC_navIp|default:'IP and ASN'}</p>
                                    <a href="{$WEB_ROOT}/public/service/lir-service/#ipv4"><b>{$LANG.wlxC_ipv4Title|default:'IPv4 leasing'}</b><span>{$LANG.wlxC_megaV4|default:'Blocks from /24'}</span></a>
                                    <a href="{$WEB_ROOT}/public/service/lir-service/#ipv6"><b>{$LANG.wlxC_ipv6Title|default:'IPv6 leasing'}</b><span>{$LANG.wlxC_megaV6|default:'From /40 up to /32'}</span></a>
                                    <a href="{$WEB_ROOT}/public/service/lir-service/#asn"><b>{$LANG.wlxC_asnTitle|default:'ASN registration'}</b><span>{$LANG.wlxC_megaAsn|default:'RIPE registration and sponsorship'}</span></a>
                                </div>
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxC_colNetwork|default:'Network'}</p>
                                    <a href="{$WEB_ROOT}/public/network/"{if $wlxPublicPageKey == 'network'} aria-current="page"{/if}><b>{$LANG.wlxF_navNetwork|default:'Network &amp; looking glass'}</b><span>{$LANG.wlxC_megaLg|default:'Run ping, MTR and traceroute'}</span></a>
                                </div>
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxC_colDc|default:'Data centre'}</p>
                                    <a href="{$WEB_ROOT}/public/service/colocation/"{if $wlxPublicPageKey == 'colocation'} aria-current="page"{/if}><b>{$LANG.wlxF_navColo|default:'Colocation'}</b><span>{$LANG.wlxC_megaColo|default:'From one unit to a full rack'}</span></a>
                                </div>
                            </div>
                        </div>
                    </li>
                    <li class="wf-nav-item">
                        <button type="button" class="wf-nav-link{if $wfSection == 'solutions' || $wfSection == 'company' || $wfSection == 'network' || $wfSection == 'news'} is-current{/if}" aria-expanded="false" aria-controls="wfMegaMore" data-wf-menu>{$LANG.wlxC_navMore|default:'Solutions and company'}{include file="$template/includes/wf-icon.tpl" i="chevron-down"}</button>
                        <div class="wf-mega" id="wfMegaMore">
                            <div class="wf-container wf-mega-cols cols-3">
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxF_navSolutions|default:'Solutions'}</p>
                                    <a href="{$WEB_ROOT}/public/solutions/ai/"{if $wlxPublicPageKey == 'ai'} aria-current="page"{/if}><b>{$LANG.wlxF_navSolAi|default:'AI inference &amp; private models'}</b></a>
                                    <a href="{$WEB_ROOT}/public/solutions/virtualisation/"{if $wlxPublicPageKey == 'virtualisation'} aria-current="page"{/if}><b>{$LANG.wlxF_navSolVirt|default:'Virtualisation &amp; private cloud'}</b></a>
                                    <a href="{$WEB_ROOT}/public/solutions/data/"{if $wlxPublicPageKey == 'data'} aria-current="page"{/if}><b>{$LANG.wlxF_navSolData|default:'Data-intensive applications'}</b></a>
                                </div>
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxF_navCompany|default:'Company'}</p>
                                    <a href="{$WEB_ROOT}/public/company/about/"{if $wlxPublicPageKey == 'about'} aria-current="page"{/if}><b>{$LANG.wlxF_navAbout|default:'About WLX'}</b></a>
                                    <a href="{$WEB_ROOT}/public/company/about/#locations"><b>{$LANG.wlxF_navLocations|default:'Locations'}</b></a>
                                    <a href="{routePath('announcement-index')}"{if $wfSection == 'news'} aria-current="page"{/if}><b>{$LANG.wlxF_navNews|default:'News'}</b></a>
                                </div>
                                <div class="wf-mega-col">
                                    <p class="wf-mega-title">{$LANG.wlxF_navContact|default:'Contact us'}</p>
                                    <a href="{$WEB_ROOT}/public/company/contact/"{if $wlxPublicPageKey == 'contact'} aria-current="page"{/if}><b>{$LANG.wlxC_contactInfo|default:'Contact details'}</b></a>
                                    <a href="{$WEB_ROOT}/public/company/quote/"{if $wlxPublicPageKey == 'quote'} aria-current="page"{/if}><b>{$LANG.wlxF_navQuote|default:'Request a quote'}</b></a>
                                </div>
                            </div>
                        </div>
                    </li>
                </ul>
                <div class="wf-nav-mobile-actions">
                    {if $loggedin}
                        <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/clientarea.php">{$LANG.wlxF_console|default:'Console'}</a>
                    {else}
                        <a class="wf-btn wf-btn-ghost" href="{$WEB_ROOT}/clientarea.php">{$LANG.wlxC_signIn|default:'Sign in'}</a>
                        <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/register.php">{$LANG.wlxC_signUp|default:'Create account'}</a>
                    {/if}
                </div>
                <div class="wf-nav-mobile-actions"><span class="wf-lang"><a href="{$currentpagelinkback}language=english"{if $language|lower != 'chinese'} aria-current="true"{/if}>English</a><span aria-hidden="true">/</span><a href="{$currentpagelinkback}language=chinese" lang="zh-Hant"{if $language|lower == 'chinese'} aria-current="true"{/if}>中文</a></span></div>
            </nav>

            <div class="wf-header-actions">
                <span class="wf-lang wf-hide-sm" role="group" aria-label="{$LANG.wlxF_language|default:'Language'|escape}"><a href="{$currentpagelinkback}language=english"{if $language|lower != 'chinese'} aria-current="true"{/if}>EN</a><span aria-hidden="true">/</span><a href="{$currentpagelinkback}language=chinese" lang="zh-Hant"{if $language|lower == 'chinese'} aria-current="true"{/if}>中文</a></span>
                <a class="wf-icon-btn" href="{$WEB_ROOT}/cart.php?a=view" aria-label="{lang key='carttitle'}">{include file="$template/includes/wf-icon.tpl" i="cart"}<span id="cartItemCount" class="wf-count{if !$cartitemcount} is-empty{/if}">{$cartitemcount}</span></a>
                {if $loggedin}
                    <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/clientarea.php">{$LANG.wlxF_console|default:'Console'}</a>
                {else}
                    <a class="wf-btn wf-btn-ghost wf-login-link wf-hide-sm" href="{$WEB_ROOT}/clientarea.php">{$LANG.wlxC_signIn|default:'Sign in'}</a>
                    <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/register.php">{$LANG.wlxC_signUp|default:'Create account'}</a>
                {/if}
                <button type="button" class="wf-burger" aria-controls="wfNav" aria-expanded="false" aria-label="{$LANG.wlxF_menu|default:'Menu'|escape}" data-wf-burger><span></span><span></span><span></span></button>
            </div>
        </div>

        {if !$wfMarketing && !$wfAuth && $loggedin}
            <div class="wf-appbar">
                <div class="wf-container wf-appbar-inner">
                    <ul class="wf-cnav" aria-label="{$LANG.wlxF_console|default:'Console'|escape}">
                        <li><a href="{$WEB_ROOT}/clientarea.php"{if $templatefile == 'clientareahome'} aria-current="page"{/if}>{include file="$template/includes/wf-icon.tpl" i="layers"}{$LANG.wlxC_cOverview|default:'Overview'}</a></li>
                        <li><a href="{$WEB_ROOT}/clientarea.php?action=services"{if in_array($templatefile, ['clientareaproducts', 'clientareaproductdetails', 'clientareacancelrequest', 'upgrade'])} aria-current="page"{/if}>{include file="$template/includes/wf-icon.tpl" i="server"}{$LANG.wlxC_cServices|default:'My services'}</a></li>
                        <li><a href="{$WEB_ROOT}/clientarea.php?action=invoices"{if in_array($templatefile, ['clientareainvoices', 'clientareaaddfunds', 'clientareaquotes', 'masspay', 'account-paymentmethods'])} aria-current="page"{/if}>{include file="$template/includes/wf-icon.tpl" i="wallet"}{$LANG.wlxC_cBilling|default:'Billing'}</a></li>
                        <li><a href="{$WEB_ROOT}/supporttickets.php"{if in_array($templatefile, ['supportticketslist', 'viewticket', 'supportticketsubmit-stepone', 'supportticketsubmit-steptwo', 'supportticketsubmit-confirm'])} aria-current="page"{/if}>{include file="$template/includes/wf-icon.tpl" i="chat"}{$LANG.wlxC_cSupport|default:'Support'}</a></li>
                        <li><a href="{$WEB_ROOT}/serverstatus.php"{if $templatefile == 'serverstatus'} aria-current="page"{/if}>{include file="$template/includes/wf-icon.tpl" i="pulse"}{$LANG.wlxF_navStatus|default:'Network status'}</a></li>
                    </ul>
                    <ul class="navbar-nav wf-appnav wf-appnav-right">
                        {if $loggedin}
                            <li class="wf-appnav-tools">
                                <button type="button" class="btn wf-notify" data-toggle="popover" id="accountNotifications" data-placement="bottom" aria-label="{lang key='notifications'}">
                                    {include file="$template/includes/wf-icon.tpl" i="bell"}<span class="wf-count{if count($clientAlerts) == 0} is-empty{/if}">{count($clientAlerts)}</span>
                                </button>
                                <div id="accountNotificationsContent" class="w-hidden">
                                    <ul class="client-alerts">
                                    {foreach $clientAlerts as $alert}
                                        <li>
                                            <a href="{$alert->getLink()}">
                                                <i class="fas fa-fw fa-{if $alert->getSeverity() == 'danger'}exclamation-circle{elseif $alert->getSeverity() == 'warning'}exclamation-triangle{elseif $alert->getSeverity() == 'info'}info-circle{else}check-circle{/if}"></i>
                                                <div class="message">{$alert->getMessage()}</div>
                                            </a>
                                        </li>
                                    {foreachelse}
                                        <li class="none">{lang key='notificationsnone'}</li>
                                    {/foreach}
                                    </ul>
                                </div>
                                <a href="{routePath('user-accounts')}" class="btn wf-switch" data-toggle="tooltip" data-placement="bottom" title="{$LANG.wlxF_switchAccount|default:'Switch account'|escape}" aria-label="{$LANG.wlxF_switchAccount|default:'Switch account'|escape}"><i class="fas fa-random"></i></a>
                                {if $adminMasqueradingAsClient || $adminLoggedIn}
                                    <a href="{$WEB_ROOT}/logout.php?returntoadmin=1" class="btn wf-switch" data-toggle="tooltip" data-placement="bottom" title="{if $adminMasqueradingAsClient}{lang key='adminmasqueradingasclient'} {lang key='logoutandreturntoadminarea'}{else}{lang key='adminloggedin'} {lang key='returntoadminarea'}{/if}"><i class="fas fa-redo-alt"></i></a>
                                {/if}
                            </li>
                        {/if}
                        {include file="$template/includes/navbar.tpl" navbar=$secondaryNavbar rightDrop=true}
                    </ul>
                </div>
            </div>
        {/if}
    </header>

    {include file="$template/includes/network-issues-notifications.tpl"}
    {include file="$template/includes/validateuser.tpl"}
    {include file="$template/includes/verifyemail.tpl"}

    {if $wfMarketing}
    <main id="wf-main" class="wf-main">
    {else}
    {if !$wfAuth && !$inShoppingCart && $templatefile != 'clientareahome'}
    <nav class="master-breadcrumb wf-crumbs" aria-label="breadcrumb">
        <div class="container">
            {include file="$template/includes/breadcrumb.tpl"}
        </div>
    </nav>
    {/if}

    <section id="main-body">
        <a id="wf-main" tabindex="-1"></a>
        <div class="{if !$skipMainBodyContainer}container{/if}">
            <div class="row">

            {if $templatefile == 'clientareahome' || $wfAuth}{assign var=wfNoSidebar value=true scope=global}{/if}
            {if !$inShoppingCart && !$wfNoSidebar && ($primarySidebar->hasChildren() || $secondarySidebar->hasChildren())}
                <div class="col-lg-4 col-xl-3">
                    <div class="sidebar">
                        {include file="$template/includes/sidebar.tpl" sidebar=$primarySidebar}
                    </div>
                    {if !$inShoppingCart && $secondarySidebar->hasChildren()}
                        <div class="d-none d-lg-block sidebar">
                            {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
                        </div>
                    {/if}
                </div>
            {/if}
            <div class="{if !$inShoppingCart && !$wfNoSidebar && ($primarySidebar->hasChildren() || $secondarySidebar->hasChildren())}col-lg-8 col-xl-9{else}col-12{/if} primary-content">
    {/if}
