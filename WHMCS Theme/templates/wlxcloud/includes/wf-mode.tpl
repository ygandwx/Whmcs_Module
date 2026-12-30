{* Decides whether a page uses the full-width marketing layout or the
   WHMCS client-area layout. Included by header.tpl and footer.tpl. *}
{assign var=wfMarketing value=false scope=global}
{if $templatefile == 'homepage' || $wlxPublicPage || in_array($templatefile, ['dedicated-servers', 'gpu-servers', 'colocation', 'ip-transit', 'lir-service', 'solutions', 'about', 'contact-public', 'quote-request', 'network', 'legal-terms', 'legal-privacy'])}
    {assign var=wfMarketing value=true scope=global}
{/if}
{assign var=wfSection value='' scope=global}
{if $wlxPublicSection}{assign var=wfSection value=$wlxPublicSection scope=global}{/if}
{if $templatefile == 'homepage' && !$wlxPublicSection}{assign var=wfSection value='home' scope=global}{/if}
{if in_array($templatefile, ['announcements', 'viewannouncement'])}{assign var=wfSection value='news' scope=global}{/if}
{* Sign-in pages use a centred layout without breadcrumb, sidebar or console bar. *}
{assign var=wfAuth value=false scope=global}
{if in_array($templatefile, ['login', 'clientregister', 'password-reset-container', 'two-factor-challenge', 'two-factor-new-backup-code', 'user-invite-accept', 'logout'])}
    {assign var=wfAuth value=true scope=global}
{/if}
