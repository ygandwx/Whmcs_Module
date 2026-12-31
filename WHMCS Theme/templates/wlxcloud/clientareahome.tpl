{* WLX 2026 — client area dashboard (replaces Twenty-One's tile + panel grid) *}
{include file="$template/includes/flashmessage.tpl"}

{function name=wfPanel}
    <section class="wf-dash-card{if $item->getClass()} {$item->getClass()}{/if}" menuItemName="{$item->getName()}"{if $item->getAttribute('id')} id="{$item->getAttribute('id')}"{/if}>
        <header class="wf-dash-card-head">
            <h2>{if $item->hasIcon()}<i class="{$item->getIcon()}" aria-hidden="true"></i>{/if}{$item->getLabel()}{if $item->hasBadge()}<span class="wf-dash-count">{$item->getBadge()}</span>{/if}</h2>
            {if $item->getExtra('btn-link') && $item->getExtra('btn-text')}
                <a href="{$item->getExtra('btn-link')}" class="wf-dash-link">{$item->getExtra('btn-text')}{include file="$template/includes/wf-icon.tpl" i="arrow"}</a>
            {/if}
        </header>
        {if $item->hasBodyHtml()}
            <div class="wf-dash-card-body">{$item->getBodyHtml()}</div>
        {/if}
        {if $item->hasChildren()}
            <div class="list-group wf-dash-list">
                {foreach $item->getChildren() as $childItem}
                    {if $childItem->getUri()}
                        <a menuItemName="{$childItem->getName()}" href="{$childItem->getUri()}" class="list-group-item list-group-item-action{if $childItem->getClass()} {$childItem->getClass()}{/if}"{if $childItem->getAttribute('target')} target="{$childItem->getAttribute('target')}"{/if} id="{$childItem->getId()}">
                            {if $childItem->hasIcon()}<i class="{$childItem->getIcon()}"></i>&nbsp;{/if}{$childItem->getLabel()}{if $childItem->hasBadge()}&nbsp;<span class="badge">{$childItem->getBadge()}</span>{/if}
                        </a>
                    {else}
                        <div menuItemName="{$childItem->getName()}" class="list-group-item{if $childItem->getClass()} {$childItem->getClass()}{/if}" id="{$childItem->getId()}">
                            {if $childItem->hasIcon()}<i class="{$childItem->getIcon()}"></i>&nbsp;{/if}{$childItem->getLabel()}{if $childItem->hasBadge()}&nbsp;<span class="badge">{$childItem->getBadge()}</span>{/if}
                        </div>
                    {/if}
                {/foreach}
            </div>
        {/if}
        {if $item->hasFooterHtml()}
            <footer class="wf-dash-card-foot">{$item->getFooterHtml()}</footer>
        {/if}
    </section>
{/function}

<div class="wf-dash">

    <div class="wf-dash-hero">
        <div>
            <h1>{$LANG.wlxF_dashHello|default:'Welcome back'}{if $clientsdetails.firstname}, {$clientsdetails.firstname|escape}{/if}</h1>
            <p class="wf-dash-lead">{$LANG.wlxF_dashLead|default:'Manage your servers, invoices and support requests in one place.'}</p>
        </div>
        <div class="wf-dash-actions">
            {if $clientsstats.numunpaidinvoices > 0}
                <a class="wf-btn wf-btn-ghost" href="clientarea.php?action=invoices">{include file="$template/includes/wf-icon.tpl" i="doc"}{$LANG.wlxF_dashPay|default:'Pay invoices'}</a>
            {/if}
            <a class="wf-btn wf-btn-ghost" href="submitticket.php">{include file="$template/includes/wf-icon.tpl" i="chat"}{$LANG.wlxF_dashTicket|default:'Open a ticket'}</a>
            <a class="wf-btn wf-btn-ghost" href="{$WEB_ROOT}/public/service/lir-service/">{include file="$template/includes/wf-icon.tpl" i="ip"}{$LANG.wlxC_dashOrderIp|default:'IP and ASN enquiry'}</a>
            <a class="wf-btn wf-btn-primary" href="{$WEB_ROOT}/public/service/dedicated-servers/">{include file="$template/includes/wf-icon.tpl" i="server"}{$LANG.wlxF_dashOrder|default:'Order a server'}</a>
        </div>
    </div>

    <div class="wf-dash-stats">
        <a class="wf-dash-stat" href="clientarea.php?action=services">
            <span class="wf-dash-stat-icon">{include file="$template/includes/wf-icon.tpl" i="server"}</span>
            <span class="wf-dash-stat-label">{$LANG.wlxF_statServices|default:'Active services'}</span>
            <span class="wf-dash-stat-value">{$clientsstats.productsnumactive|default:0}</span>
        </a>
        <a class="wf-dash-stat{if $clientsstats.numunpaidinvoices > 0} is-alert{/if}" href="clientarea.php?action=invoices">
            <span class="wf-dash-stat-icon">{include file="$template/includes/wf-icon.tpl" i="doc"}</span>
            <span class="wf-dash-stat-label">{$LANG.wlxF_statInvoices|default:'Unpaid invoices'}</span>
            <span class="wf-dash-stat-value">{$clientsstats.numunpaidinvoices|default:0}</span>
            {if $clientsstats.numunpaidinvoices > 0 && $clientsstats.unpaidinvoicesamount}<span class="wf-dash-stat-note">{$clientsstats.unpaidinvoicesamount} {$LANG.wlxF_statDue|default:'due'}</span>{/if}
        </a>
        <a class="wf-dash-stat" href="supporttickets.php">
            <span class="wf-dash-stat-icon">{include file="$template/includes/wf-icon.tpl" i="chat"}</span>
            <span class="wf-dash-stat-label">{$LANG.wlxF_statTickets|default:'Open tickets'}</span>
            <span class="wf-dash-stat-value">{$clientsstats.numactivetickets|default:0}</span>
        </a>
        {if isset($clientsstats.creditbalance)}
            <a class="wf-dash-stat" href="{if $condlinks.addfunds}clientarea.php?action=addfunds{else}clientarea.php?action=invoices{/if}">
                <span class="wf-dash-stat-icon">{include file="$template/includes/wf-icon.tpl" i="wallet"}</span>
                <span class="wf-dash-stat-label">{$LANG.wlxF_statCredit|default:'Account credit'}</span>
                <span class="wf-dash-stat-value wf-dash-stat-money">{$clientsstats.creditbalance}</span>
            </a>
        {else}
            <a class="wf-dash-stat" href="clientarea.php?action=quotes">
                <span class="wf-dash-stat-icon">{include file="$template/includes/wf-icon.tpl" i="quote"}</span>
                <span class="wf-dash-stat-label">{lang key='quotes'}</span>
                <span class="wf-dash-stat-value">{$clientsstats.numquotes|default:0}</span>
            </a>
        {/if}
    </div>

    {foreach $addons_html as $addon_html}
        <div class="wf-dash-addon">{$addon_html}</div>
    {/foreach}

    {if $captchaError}
        <div class="alert alert-danger">{$captchaError}</div>
    {/if}

    {assign var=wfMainPanels value=['Active Products/Services', 'Unpaid Invoices', 'Overdue Invoices', 'Recent Support Tickets', 'Domains Expiring Soon', 'Active Domains', 'Service Renewals']}

    <div class="wf-dash-grid">
        <div class="wf-dash-main">
            {foreach $panels as $item}
                {if in_array($item->getName(), $wfMainPanels)}
                    {wfPanel item=$item}
                {/if}
            {/foreach}
        </div>

        <aside class="wf-dash-side">
            <section class="wf-dash-card wf-dash-account">
                <header class="wf-dash-card-head">
                    <h2>{$LANG.wlxF_dashAccount|default:'Account'}</h2>
                    <a href="clientarea.php?action=details" class="wf-dash-link">{$LANG.wlxF_dashEditDetails|default:'Edit'}{include file="$template/includes/wf-icon.tpl" i="arrow"}</a>
                </header>
                <div class="wf-dash-card-body">
                    <div class="wf-dash-avatar" aria-hidden="true">{$clientsdetails.firstname|truncate:1:''|upper}{$clientsdetails.lastname|truncate:1:''|upper}</div>
                    <div class="wf-dash-who">
                        <strong>{$clientsdetails.firstname|escape} {$clientsdetails.lastname|escape}</strong>
                        {if $clientsdetails.companyname}<span>{$clientsdetails.companyname|escape}</span>{/if}
                        <span>{$clientsdetails.email|escape}</span>
                    </div>
                    {if $clientsdetails.address1 || $clientsdetails.city}
                        <address class="wf-dash-address">
                            {if $clientsdetails.address1}{$clientsdetails.address1|escape}{/if}{if $clientsdetails.address2}, {$clientsdetails.address2|escape}{/if}<br>
                            {if $clientsdetails.city}{$clientsdetails.city|escape}{/if}{if $clientsdetails.postcode} {$clientsdetails.postcode|escape}{/if}{if $clientsdetails.countryname}, {$clientsdetails.countryname|escape}{/if}
                        </address>
                    {/if}
                </div>
            </section>

            <section class="wf-dash-card">
                <header class="wf-dash-card-head"><h2>{$LANG.wlxF_dashQuick|default:'Quick links'}</h2></header>
                <nav class="wf-dash-quick" aria-label="{$LANG.wlxF_dashQuick|default:'Quick links'}">
                    <a href="{$WEB_ROOT}/cart.php">{include file="$template/includes/wf-icon.tpl" i="cart"}<span>{$LANG.wlxF_dashOrderNew|default:'Order new services'}</span></a>
                    {if $condlinks.addfunds}
                        <a href="clientarea.php?action=addfunds">{include file="$template/includes/wf-icon.tpl" i="wallet"}<span>{$LANG.wlxF_dashAddFunds|default:'Add funds'}</span></a>
                    {/if}
                    <a href="{$WEB_ROOT}/public/network/">{include file="$template/includes/wf-icon.tpl" i="globe"}<span>{$LANG.wlxF_dashLG|default:'Network & looking glass'}</span></a>
                    <a href="serverstatus.php">{include file="$template/includes/wf-icon.tpl" i="pulse"}<span>{$LANG.wlxF_dashNetStatus|default:'Network status'}</span></a>
                    <a href="{routePath('knowledgebase-index')}">{include file="$template/includes/wf-icon.tpl" i="doc"}<span>{$LANG.wlxF_dashKB|default:'Knowledgebase'}</span></a>
                    <a href="{routePath('user-security')}">{include file="$template/includes/wf-icon.tpl" i="shield"}<span>{$LANG.wlxF_dashSecurity|default:'Security settings'}</span></a>
                </nav>
            </section>

            {foreach $panels as $item}
                {if !in_array($item->getName(), $wfMainPanels)}
                    {wfPanel item=$item}
                {/if}
            {/foreach}
        </aside>
    </div>
</div>
