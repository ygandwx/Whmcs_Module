<ol class="breadcrumb">
    {foreach $breadcrumb as $item}
        <li class="breadcrumb-item{if $item@last} active{/if}"{if $item@last} aria-current="page"{/if}>
            {if !$item@last}<a href="{if $item@first && $loggedin}{$WEB_ROOT}/clientarea.php{else}{$item.link}{/if}">{/if}
            {if $item@first && !$item@last}{if $loggedin}{$LANG.wlxF_console|default:'Console'}{else}WLX{/if}{else}{$item.label}{/if}
            {if !$item@last}</a>{/if}
        </li>
    {/foreach}
</ol>
{if in_array($templatefile, ['clientareaproducts', 'clientareainvoices', 'clientareadomains', 'supportticketslist', 'clientareaquotes', 'clientareaemails'])}
    <h1 class="wf-app-title">{$pagetitle}</h1>
{/if}
