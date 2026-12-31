<!-- Styling -->
{literal}<script>document.documentElement.className+=' js';setTimeout(function(){if(!window.wfReady){document.documentElement.className+=' wf-reveal-all';}},4000);</script>{/literal}
<link rel="preload" href="{$WEB_ROOT}/templates/{$template}/fonts/inter-latin-wght-normal.woff2" as="font" type="font/woff2" crossorigin>
<link href="{assetPath file='all.min.css'}?v={$versionHash}" rel="stylesheet">
<link href="{assetPath file='theme.min.css'}?v={$versionHash}" rel="stylesheet">
<link href="{$WEB_ROOT}/assets/css/fontawesome-all.min.css" rel="stylesheet">
<link href="{$WEB_ROOT}/templates/{$template}/css/wlx.css?v={$versionHash}-wc11" rel="stylesheet">
{assetExists file="custom.css"}
<link href="{$__assetPath__}" rel="stylesheet">
{/assetExists}
<link rel="icon" type="image/png" sizes="32x32" href="{$WEB_ROOT}/templates/{$template}/img/favicon-32.png?v=2">
<link rel="icon" type="image/svg+xml" sizes="any" href="{$WEB_ROOT}/templates/{$template}/img/wlx-mark.svg?v=2">
<link rel="apple-touch-icon" href="{$WEB_ROOT}/templates/{$template}/img/apple-touch-icon.png?v=2">
<meta name="theme-color" content="#FFFFFF">

<script>
    var csrfToken = '{$token}',
        markdownGuide = '{lang|addslashes key="markdown.title"}',
        locale = '{if !empty($mdeLocale)}{$mdeLocale}{else}en{/if}',
        saved = '{lang|addslashes key="markdown.saved"}',
        saving = '{lang|addslashes key="markdown.saving"}',
        whmcsBaseUrl = "{\WHMCS\Utility\Environment\WebHelper::getBaseUrl()}";
    {if $captcha}{$captcha->getPageJs()}{/if}
</script>
<script src="{assetPath file='scripts.min.js'}?v={$versionHash}"></script>

{if $templatefile == "viewticket" && !$loggedin}
  <meta name="robots" content="noindex" />
{/if}
