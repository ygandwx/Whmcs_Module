/* WLX Cloud theme — navigation, reveal motion, inventory filters, checkout icons. */
(function () {
    'use strict';

    var doc = document;
    var root = doc.documentElement;
    var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var desktop = window.matchMedia ? window.matchMedia('(min-width: 1200px) and (hover: hover)') : { matches: false };
    var script = doc.currentScript || doc.querySelector('script[src*="/js/wlx.js"]');
    var themeBase = script ? script.src.replace(/js\/wlx\.js.*$/, '') : '';

    root.classList.add('js');
    window.wfReady = true;

    /* ---------- Mega menus ---------- */
    var menuButtons = Array.prototype.slice.call(doc.querySelectorAll('[data-wf-menu]'));
    var closeTimer = null;

    function setOpen(item, open) {
        if (!item) { return; }
        item.classList.toggle('is-open', open);
        var button = item.querySelector('[data-wf-menu]');
        if (button) { button.setAttribute('aria-expanded', open ? 'true' : 'false'); }
    }

    function closeAll(except) {
        menuButtons.forEach(function (button) {
            var item = button.closest('.wf-nav-item');
            if (item !== except) { setOpen(item, false); }
        });
    }

    menuButtons.forEach(function (button) {
        var item = button.closest('.wf-nav-item');
        var openedAt = 0;
        button.addEventListener('click', function (event) {
            event.preventDefault();
            /* Hover already opened this menu a moment ago: keep it open instead of toggling it shut. */
            if (desktop.matches && event.detail > 0 && Date.now() - openedAt < 600) { return; }
            var open = !item.classList.contains('is-open');
            closeAll(item);
            setOpen(item, open);
        });
        item.addEventListener('mouseenter', function () {
            if (!desktop.matches) { return; }
            clearTimeout(closeTimer);
            closeAll(item);
            if (!item.classList.contains('is-open')) { openedAt = Date.now(); }
            setOpen(item, true);
        });
        item.addEventListener('mouseleave', function () {
            if (!desktop.matches) { return; }
            closeTimer = setTimeout(function () { setOpen(item, false); }, 160);
        });
    });

    doc.addEventListener('click', function (event) {
        if (!event.target.closest('.wf-nav-item')) { closeAll(null); }
    });

    doc.addEventListener('keydown', function (event) {
        if (event.key !== 'Escape') { return; }
        var openItem = doc.querySelector('.wf-nav-item.is-open');
        if (openItem) {
            setOpen(openItem, false);
            var button = openItem.querySelector('[data-wf-menu]');
            if (button) { button.focus(); }
        } else if (nav && nav.classList.contains('is-open')) {
            toggleNav(false);
        }
    });

    /* ---------- Client-area menu toggle (mobile) ---------- */
    var appToggle = doc.querySelector('[data-wf-appbar-toggle]');
    if (appToggle) {
        appToggle.addEventListener('click', function () {
            var bar = appToggle.closest('.wf-appbar');
            var open = !bar.classList.contains('is-open');
            bar.classList.toggle('is-open', open);
            appToggle.setAttribute('aria-expanded', open ? 'true' : 'false');
        });
    }

    /* ---------- Mobile navigation ---------- */
    var burger = doc.querySelector('[data-wf-burger]');
    var nav = doc.getElementById('wfNav');
    var header = doc.getElementById('header');

    function toggleNav(open) {
        if (!nav || !burger) { return; }
        if (open && header) {
            nav.style.setProperty('--wf-nav-top', Math.max(0, Math.round(header.getBoundingClientRect().bottom)) + 'px');
        }
        nav.classList.toggle('is-open', open);
        burger.setAttribute('aria-expanded', open ? 'true' : 'false');
        doc.body.classList.toggle('wf-nav-open', open);
        if (!open) { closeAll(null); }
    }

    if (burger && nav) {
        burger.addEventListener('click', function () {
            toggleNav(!nav.classList.contains('is-open'));
        });
        if (desktop.addEventListener) {
            desktop.addEventListener('change', function () { toggleNav(false); });
        }
    }

    /* ---------- Reveal on scroll ---------- */
    var revealItems = Array.prototype.slice.call(doc.querySelectorAll('[data-reveal]'));
    if (!('IntersectionObserver' in window) || reduceMotion) {
        revealItems.forEach(function (el) { el.classList.add('is-visible'); });
    } else {
        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add('is-visible');
                    observer.unobserve(entry.target);
                }
            });
        }, { rootMargin: '0px 0px -8% 0px', threshold: 0.08 });
        revealItems.forEach(function (el) { observer.observe(el); });
    }

    /* ---------- In-page tabs: mark the section in view ---------- */
    var subnav = doc.querySelector('[data-wf-subnav]');
    if (subnav) {
        var subLinks = Array.prototype.slice.call(subnav.querySelectorAll('a[href^="#"]'));
        var markSub = function () {
            var current = subLinks[0];
            subLinks.forEach(function (link) {
                var target = doc.getElementById(link.getAttribute('href').slice(1));
                if (target && target.getBoundingClientRect().top < 220) { current = link; }
            });
            subLinks.forEach(function (link) { link.classList.toggle('is-active', link === current); });
        };
        window.addEventListener('scroll', markSub, { passive: true });
        markSub();
    }

    /* ---------- IP and ASN price sliders, and ticket links that carry the choice ---------- */
    function ticketLink(link, values) {
        var fill = function (text) {
            return (text || '').replace(/\[(\w+)\]/g, function (all, key) { return values[key] || ''; });
        };
        var base = link.getAttribute('href').split('&subject=')[0];
        link.setAttribute('href', base + '&subject=' + encodeURIComponent(fill(link.getAttribute('data-subject'))) +
            '&message=' + encodeURIComponent(fill(link.getAttribute('data-message')).split('|').join('\n')));
    }

    Array.prototype.slice.call(doc.querySelectorAll('[data-wf-calc]')).forEach(function (box) {
        var range = box.querySelector('input[type="range"]');
        var stops = Array.prototype.slice.call(box.querySelectorAll('.wf-slider-stops button'));
        var link = box.querySelector('[data-wf-ticket]');

        function show(selector, visible) {
            Array.prototype.slice.call(box.querySelectorAll(selector)).forEach(function (el) { el.hidden = !visible(el); });
        }

        function update() {
            var stop = stops[+range.value];
            var values = {};
            Object.keys(stop.dataset).forEach(function (key) { values[key] = stop.dataset[key]; });
            var region = box.querySelector('input[type="radio"]:checked');
            if (region) { values.region = region.value; }

            stops.forEach(function (other, index) {
                other.classList.toggle('is-on', other === stop);
                other.classList.toggle('is-past', index < +range.value);
            });
            range.style.setProperty('--fill', (100 * range.value / range.max) + '%');
            range.setAttribute('aria-valuetext', values.label);
            Array.prototype.slice.call(box.querySelectorAll('[data-out]')).forEach(function (el) {
                el.textContent = values[el.getAttribute('data-out')] || el.getAttribute('data-quote') || '';
            });
            show('[data-if-price]', function () { return !!values.price; });
            show('[data-if-quote]', function () { return !values.price; });
            show('[data-if]', function (el) { return !!values[el.getAttribute('data-if')]; });
            box.classList.toggle('is-quote', !values.price);
            if (link) { ticketLink(link, values); }
        }

        stops.forEach(function (stop, index) {
            stop.addEventListener('click', function () { range.value = index; update(); });
        });
        box.addEventListener('input', update);
        box.addEventListener('change', update);
        update();
    });

    Array.prototype.slice.call(doc.querySelectorAll('[data-wf-ticket]')).forEach(function (link) {
        if (!link.closest('[data-wf-calc]')) { ticketLink(link, {}); }
    });

    /* ---------- Inventory: location tabs and filters ---------- */
    Array.prototype.slice.call(doc.querySelectorAll('[data-wf-inventory]')).forEach(function (box) {
        var groupTabs = Array.prototype.slice.call(box.querySelectorAll('[data-wf-group-tab]'));
        var panels = Array.prototype.slice.call(box.querySelectorAll('[data-wf-group]'));
        var filterTabs = Array.prototype.slice.call(box.querySelectorAll('[data-wf-filter]'));
        var filter = 'all';

        function vendorOf(text) {
            text = (text || '').toLowerCase();
            if (/amd|ryzen|epyc|threadripper/.test(text)) { return 'amd'; }
            if (/intel|xeon|core/.test(text)) { return 'intel'; }
            return 'other';
        }

        function applyFilter() {
            panels.forEach(function (panel) {
                var shown = 0;
                Array.prototype.slice.call(panel.querySelectorAll('[data-wf-row]')).forEach(function (row) {
                    var server = row.getAttribute('data-server') || '';
                    var memory = parseFloat(row.getAttribute('data-memory') || '0');
                    if (/TB/i.test(row.getAttribute('data-memory') || '')) { memory = memory * 1024; }
                    var hasGpu = row.getAttribute('data-gpu') === '1';
                    var ok = filter === 'all' ||
                        (filter === 'gpu' && hasGpu) ||
                        (filter === 'large' && memory >= 256) ||
                        ((filter === 'amd' || filter === 'intel') && vendorOf(server) === filter);
                    row.hidden = !ok;
                    if (ok) { shown++; }
                });
                var empty = panel.querySelector('[data-wf-filter-empty]');
                if (empty) { empty.hidden = shown !== 0; }
            });
        }

        filterTabs.forEach(function (tab) {
            tab.addEventListener('click', function () {
                filter = tab.getAttribute('data-wf-filter');
                filterTabs.forEach(function (other) { other.setAttribute('aria-selected', other === tab ? 'true' : 'false'); });
                applyFilter();
            });
        });

        groupTabs.forEach(function (tab) {
            tab.addEventListener('click', function () {
                var id = tab.getAttribute('data-wf-group-tab');
                groupTabs.forEach(function (other) {
                    var active = other === tab;
                    other.setAttribute('aria-selected', active ? 'true' : 'false');
                    other.classList.toggle('is-live', active);
                });
                panels.forEach(function (panel) { panel.hidden = panel.getAttribute('data-wf-group') !== id; });
            });
        });

        // Preselect a filter from the page (for example the GPU page) or from ?filter=.
        var preset = box.getAttribute('data-wf-preset') || (window.location.search.match(/[?&]filter=(\w+)/) || [])[1];
        if (preset) {
            var presetTab = box.querySelector('[data-wf-filter="' + preset + '"]');
            if (presetTab) { presetTab.click(); }
        }
    });


    /* ---------- Configure product: option cards, hidden NS fields ---------- */
    var cfgForm = doc.getElementById('frmConfigureProduct');
    if (cfgForm) {
        var $ = window.jQuery;
        var pricePattern = /^(.*?)\s*((?:\+\s*)?(?:[$€£¥]|HK\$|US\$)\s?[\d.,]+.*|[\d.,]+\s?(?:USD|HKD|CNY|RMB|EUR).*)$/;

        var setSelect = function (select, value) {
            if ($) { $(select).val(value).trigger('change'); return; }
            select.value = value;
            select.dispatchEvent(new Event('change', { bubbles: true }));
        };

        var splitLabel = function (text) {
            var clean = text.replace(/\s+/g, ' ').trim();
            var m = clean.match(pricePattern);
            if (m && m[1]) { return { title: m[1], meta: m[2] }; }
            return { title: clean, meta: '' };
        };

        var cycleLabel = function (text) {
            var clean = text.replace(/\s+/g, ' ').trim();
            var m = clean.match(/^(.*?[\d.,]+\s?(?:[A-Z]{3})?)\s+(.+)$/);
            if (m) { return { title: m[2], meta: m[1] }; }
            return { title: clean, meta: '' };
        };

        var buildCards = function (select, labeller, modifier) {
            if (!select || select.dataset.wfCards || select.options.length < 2 || select.options.length > 12) { return; }
            select.dataset.wfCards = '1';
            var grid = doc.createElement('div');
            grid.className = 'wf-opt-grid' + (modifier ? ' ' + modifier : '');
            grid.setAttribute('role', 'radiogroup');
            var label = select.id ? doc.querySelector('label[for="' + select.id + '"]') : null;
            if (label) {
                if (!label.id) { label.id = select.id + 'Label'; }
                grid.setAttribute('aria-labelledby', label.id);
            }
            Array.prototype.forEach.call(select.options, function (opt) {
                var parts = labeller(opt.textContent);
                var card = doc.createElement('button');
                card.type = 'button';
                card.className = 'wf-opt';
                card.setAttribute('role', 'radio');
                card.dataset.value = opt.value;
                var t = doc.createElement('span');
                t.className = 'wf-opt-title';
                t.textContent = parts.title;
                card.appendChild(t);
                if (parts.meta) {
                    var mEl = doc.createElement('span');
                    mEl.className = 'wf-opt-meta';
                    mEl.textContent = parts.meta;
                    card.appendChild(mEl);
                }
                card.addEventListener('click', function () {
                    if (select.value !== opt.value) { setSelect(select, opt.value); }
                    sync();
                });
                grid.appendChild(card);
            });
            var sync = function () {
                Array.prototype.forEach.call(grid.children, function (card) {
                    var on = card.dataset.value === select.value;
                    card.classList.toggle('is-selected', on);
                    card.setAttribute('aria-checked', on ? 'true' : 'false');
                });
            };
            select.addEventListener('change', sync);
            select.classList.add('wf-opt-source');
            select.setAttribute('tabindex', '-1');
            select.setAttribute('aria-hidden', 'true');
            select.parentNode.insertBefore(grid, select.nextSibling);
            var col = select.closest('[class*="col-"]');
            if (col) { col.className = 'col-12'; }
            sync();
        };

        var enhanceOptions = function () {
            var box = doc.getElementById('productConfigurableOptions');
            if (!box) { return; }
            Array.prototype.forEach.call(box.querySelectorAll('select'), function (sel) {
                buildCards(sel, splitLabel, '');
            });
        };

        buildCards(doc.getElementById('inputBillingcycle'), cycleLabel, 'wf-opt-grid-cycle');
        enhanceOptions();
        var optBox = doc.getElementById('productConfigurableOptions');
        if (optBox && window.MutationObserver) {
            new MutationObserver(function () { enhanceOptions(); }).observe(optBox, { childList: true, subtree: true });
        }

        // Nameserver prefixes are not needed for dedicated servers: fill defaults and hide them.
        [['inputNs1prefix', 'ns1'], ['inputNs2prefix', 'ns2']].forEach(function (pair) {
            var field = doc.getElementById(pair[0]);
            if (!field) { return; }
            if (!field.value) { field.value = pair[1]; }
            var row = field.closest('.row');
            if (row) { row.classList.add('wf-hidden-row'); } else { field.closest('.form-group').classList.add('wf-hidden-row'); }
        });

        // Collapse long runs of blank lines in the product description.
        var info = cfgForm.querySelector('.product-info');
        if (info) {
            info.innerHTML = info.innerHTML.replace(/(<br\s*\/?>\s*){3,}/gi, '<br><br>').replace(/(<br\s*\/?>\s*)+(<\/p>)/gi, '$2');
        }
    }

    // Store cards: the same clean-up for descriptions entered in the admin area.
    Array.prototype.forEach.call(doc.querySelectorAll('[data-wf-tidy]'), function (box) {
        box.innerHTML = box.innerHTML.replace(/(<br\s*\/?>\s*){3,}/gi, '<br><br>').replace(/(<br\s*\/?>\s*)+(<\/(?:p|div)>)/gi, '$2');
    });

    /* ---------- Checkout: payment method cards with icons ---------- */
    var gatewayBox = doc.getElementById('paymentGatewaysContainer');
    if (gatewayBox) {
        var rules = [
            { test: /alipay|支付宝|支付寶/i, icons: ['alipay'] },
            { test: /crypto|coin|usdt|tether|bitcoin|btc|eth|加密|虚拟|虛擬/i, icons: ['bitcoin', 'tether'] },
            { test: /bank ?transfer|banktransfer|wire|transfer|银行转账|銀行轉帳|轉賬|电汇|電匯/i, icons: ['bank'] },
            { test: /stripe|card|visa|master|credit|debit|信用卡|银行卡|銀行卡|借记|扣帳/i, icons: ['visa', 'mastercard', 'card'] }
        ];
        var labels = Array.prototype.slice.call(gatewayBox.querySelectorAll('label.radio-inline'));

        function syncChecked() {
            labels.forEach(function (label) {
                var input = label.querySelector('input');
                label.classList.toggle('is-checked', !!(input && input.checked));
            });
        }

        labels.forEach(function (label) {
            var input = label.querySelector('input');
            var key = ((input ? input.value : '') + ' ' + label.textContent).trim();
            var match = null;
            for (var i = 0; i < rules.length; i++) {
                if (rules[i].test.test(key)) { match = rules[i]; break; }
            }
            if (match && themeBase && !label.querySelector('.wf-pay-icons')) {
                var holder = doc.createElement('span');
                holder.className = 'wf-pay-icons';
                match.icons.forEach(function (name) {
                    var img = doc.createElement('img');
                    img.src = themeBase + 'img/payments/' + name + '.svg';
                    img.alt = '';
                    img.width = 18;
                    img.height = 18;
                    holder.appendChild(img);
                });
                if (input && input.nextSibling) {
                    label.insertBefore(holder, input.nextSibling);
                } else {
                    label.appendChild(holder);
                }
            }
            if (input) { input.addEventListener('change', syncChecked); }
        });
        // iCheck (used by standard_cart) fires its own events.
        if (window.jQuery) {
            window.jQuery(gatewayBox).on('ifChecked ifChanged change', 'input', syncChecked);
        }
        syncChecked();
    }
})();
