{* Registration: the stock form (all fields and validation unchanged) inside the WLX layout. *}
<div class="wf-reg-head">
    <h1>{$LANG.wlxC_regTitle|default:'Create your WLX account'}</h1>
    <p>{$LANG.wlxC_regText|default:'Already have one?'} <a href="{$WEB_ROOT}/clientarea.php">{$LANG.wlxC_signIn|default:'Sign in'}</a></p>
</div>
<div class="wf-reg">
    <div>{include file="twenty-one/clientregister.tpl"}</div>
    <aside class="wf-reg-aside">
        <img src="{$WEB_ROOT}/templates/{$template}/img/art/ip.svg" alt="" width="640" height="480" style="width:100%;height:auto">
        <h2>{$LANG.wlxC_authAsideTitle|default:'One account for everything on WLX'}</h2>
        {include file="$template/includes/wf-authticks.tpl"}
    </aside>
</div>
