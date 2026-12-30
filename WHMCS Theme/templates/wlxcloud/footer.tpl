{include file="$template/includes/wf-mode.tpl"}
    {if $wfMarketing}
    </main>
    {else}
                    </div>

                    </div>
                    {if !$inShoppingCart && !$wfNoSidebar && $secondarySidebar->hasChildren()}
                        <div class="d-lg-none sidebar sidebar-secondary">
                            {include file="$template/includes/sidebar.tpl" sidebar=$secondarySidebar}
                        </div>
                    {/if}
                <div class="clearfix"></div>
            </div>
        </div>
    </section>
    {/if}

    <footer id="footer" class="wf-footer">
        <div class="wf-container">
            <div class="wf-footer-grid">
                <div class="wf-footer-col">
                    <a class="wf-logo" href="{$WEB_ROOT}/" aria-label="WLX Limited"><span class="wf-logo-mark" aria-hidden="true"><img src="{$WEB_ROOT}/templates/{$template}/img/wlx-mark.svg" alt="" width="22" height="22"></span><span class="wf-logo-word">WLX</span></a>
                    <p class="wf-footer-about">{$LANG.wlxF_footerAbout|default:'Dedicated servers, colocation, IP transit and IP resources in Hong Kong.'}</p>
                    <ul class="wf-footer-contact">
                        <li><a href="mailto:wlx@wlx.hk">{include file="$template/includes/wf-icon.tpl" i="mail"}wlx@wlx.hk</a></li>
                        <li><a href="tel:+15057388898">{include file="$template/includes/wf-icon.tpl" i="phone"}+1 505-738-8898</a></li>
                    </ul>
                </div>
                <nav class="wf-footer-col" aria-label="{$LANG.wlxC_navProducts|default:'Products'|escape}">
                    <p class="wf-footer-title">{$LANG.wlxC_navProducts|default:'Products'}</p>
                    <a href="{$WEB_ROOT}/public/service/dedicated-servers/">{$LANG.wlxF_navDedicated|default:'Dedicated servers'}</a>
                    <a href="{$WEB_ROOT}/public/service/lir-service/">{$LANG.wlxC_navIpFull|default:'IP and ASN services'}</a>
                    <a href="{$WEB_ROOT}/public/service/gpu-servers/">{$LANG.wlxF_navGpu|default:'GPU servers'}</a>
                    <a href="{$WEB_ROOT}/public/service/colocation/">{$LANG.wlxF_navColo|default:'Colocation'}</a>
                    <a href="{$WEB_ROOT}/public/service/ip-transit/">{$LANG.wlxF_navTransit|default:'IP transit'}</a>
                </nav>
                <nav class="wf-footer-col" aria-label="{$LANG.wlxF_navSolutions|default:'Solutions'|escape}">
                    <p class="wf-footer-title">{$LANG.wlxF_navSolutions|default:'Solutions'}</p>
                    <a href="{$WEB_ROOT}/public/solutions/ai/">{$LANG.wlxF_navSolAiShort|default:'AI inference'}</a>
                    <a href="{$WEB_ROOT}/public/solutions/virtualisation/">{$LANG.wlxF_navSolVirtShort|default:'Virtualisation'}</a>
                    <a href="{$WEB_ROOT}/public/solutions/data/">{$LANG.wlxF_navSolDataShort|default:'Data-intensive apps'}</a>
                    <a href="{$WEB_ROOT}/public/service/ip-transit/">{$LANG.wlxF_navSolNet|default:'Network &amp; BGP'}</a>
                </nav>
                <nav class="wf-footer-col" aria-label="{$LANG.wlxF_navCompany|default:'Company'|escape}">
                    <p class="wf-footer-title">{$LANG.wlxF_navCompany|default:'Company'}</p>
                    <a href="{$WEB_ROOT}/public/company/about/">{$LANG.wlxF_navAbout|default:'About WLX'}</a>
                    <a href="{$WEB_ROOT}/public/network/">{$LANG.wlxF_navNetwork|default:'Network &amp; looking glass'}</a>
                    <a href="{$WEB_ROOT}/serverstatus.php">{$LANG.wlxF_navStatus|default:'Network status'}</a>
                    <a href="{routePath('announcement-index')}">{$LANG.wlxF_navNews|default:'News'}</a>
                    <a href="{$WEB_ROOT}/public/company/contact/">{$LANG.wlxF_navContact|default:'Contact us'}</a>
                </nav>
                <nav class="wf-footer-col" aria-label="{$LANG.wlxC_account|default:'Account'|escape}">
                    <p class="wf-footer-title">{$LANG.wlxC_account|default:'Account'}</p>
                    {if $loggedin}
                        <a href="{$WEB_ROOT}/clientarea.php">{$LANG.wlxF_console|default:'Console'}</a>
                        <a href="{$WEB_ROOT}/clientarea.php?action=invoices">{lang key='invoices'}</a>
                    {else}
                        <a href="{$WEB_ROOT}/clientarea.php">{lang key='login'}</a>
                        <a href="{$WEB_ROOT}/register.php">{$LANG.wlxF_createAccount|default:'Create an account'}</a>
                    {/if}
                    <a href="{$WEB_ROOT}/submitticket.php">{lang key='navopenticket'}</a>
                    <a href="{routePath('knowledgebase-index')}">{lang key='knowledgebasetitle'}</a>
                </nav>
            </div>

            <div class="wf-paystrip">
                <span class="wf-paystrip-label">{$LANG.wlxF_paymentsAccepted|default:'Payments accepted'}</span>
                <ul class="wf-paylist">
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/alipay.svg" alt="" width="20" height="20">{$LANG.wlxF_payAlipay|default:'Alipay'}</li>
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/visa.svg" alt="" width="20" height="20">Visa</li>
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/mastercard.svg" alt="" width="20" height="20">Mastercard</li>
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/card.svg" alt="" width="20" height="20">{$LANG.wlxF_payCard|default:'Bank card'}</li>
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/bitcoin.svg" alt="" width="20" height="20">Bitcoin</li>
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/tether.svg" alt="" width="20" height="20">USDT</li>
                    <li><img src="{$WEB_ROOT}/templates/{$template}/img/payments/bank.svg" alt="" width="20" height="20">{$LANG.wlxF_payBank|default:'Bank transfer'}</li>
                </ul>
            </div>

            <div class="wf-footer-bottom">
                <p>{lang key="copyrightFooterNotice" year=$date_year company=$companyname} · {$LANG.wlxF_hongKong|default:'Hong Kong'}</p>
                <div class="wf-footer-legal">
                    <a href="{$WEB_ROOT}/public/legal/privacy/">{$LANG.wlxF_privacy|default:'Privacy Policy'}</a>
                    <a href="{$WEB_ROOT}/public/legal/terms/">{$LANG.wlxF_terms|default:'Terms of Service'}</a>
                </div>
            </div>
        </div>
    </footer>

    <div id="fullpage-overlay" class="w-hidden">
        <div class="outer-wrapper">
            <div class="inner-wrapper">
                <img src="{$WEB_ROOT}/assets/img/overlay-spinner.svg" alt="">
                <br>
                <span class="msg"></span>
            </div>
        </div>
    </div>

    <div class="modal system-modal fade" id="modalAjax" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"></h5>
                    <button type="button" class="close" data-dismiss="modal">
                        <span aria-hidden="true">&times;</span>
                        <span class="sr-only">{lang key='close'}</span>
                    </button>
                </div>
                <div class="modal-body">
                    {lang key='loading'}
                </div>
                <div class="modal-footer">
                    <div class="float-left loader">
                        <i class="fas fa-circle-notch fa-spin"></i>
                        {lang key='loading'}
                    </div>
                    <button type="button" class="btn btn-default" data-dismiss="modal">
                        {lang key='close'}
                    </button>
                    <button type="button" class="btn btn-primary modal-submit">
                        {lang key='submit'}
                    </button>
                </div>
            </div>
        </div>
    </div>

    {if !$loggedin && $adminLoggedIn}
        <a href="{$WEB_ROOT}/logout.php?returntoadmin=1" class="btn btn-return-to-admin" data-toggle="tooltip" data-placement="bottom" title="{if $adminMasqueradingAsClient}{lang key='adminmasqueradingasclient'} {lang key='logoutandreturntoadminarea'}{else}{lang key='adminloggedin'} {lang key='returntoadminarea'}{/if}">
            <i class="fas fa-redo-alt"></i>
            <span class="d-none d-md-inline-block">{lang key="admin.returnToAdmin"}</span>
        </a>
    {/if}

    {include file="$template/includes/generate-password.tpl"}

    <script src="{$WEB_ROOT}/templates/{$template}/js/wlx.js?v={$versionHash}-wc1" defer></script>
    {$footeroutput}

</body>
</html>
