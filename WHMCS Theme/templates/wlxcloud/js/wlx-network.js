/* WLX v44 — live network status, network test console (v47), SLA counters, quote form. */
(function () {
    'use strict';

    var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var lang = (document.documentElement.getAttribute('lang') || 'en').toLowerCase();

    /* ---------- Live network status ---------- */

    var statusBlocks = Array.prototype.slice.call(document.querySelectorAll('[data-wlx-netstatus]'));
    // Below this many samples the 30-day figure is not meaningful yet.
    var MIN_SAMPLES = 60;

    function formatMs(ms) {
        if (ms === null || ms === undefined || isNaN(ms)) {
            return null;
        }
        return ms < 10 ? ms.toFixed(1) : String(Math.round(ms));
    }

    function formatTime(iso) {
        var date = new Date(iso);
        if (isNaN(date.getTime())) {
            return '';
        }
        try {
            return date.toLocaleTimeString(lang.indexOf('zh') === 0 ? 'zh-HK' : 'en-GB', {
                hour: '2-digit', minute: '2-digit', hourCycle: 'h23', timeZone: 'Asia/Hong_Kong'
            }) + ' HKT';
        } catch (e) {
            return date.toISOString().slice(11, 16) + ' UTC';
        }
    }

    function render(block, data) {
        var offline = block.getAttribute('data-offline') || '—';
        var collecting = block.getAttribute('data-collecting') || '—';

        block.querySelectorAll('[data-wlx-ms]').forEach(function (node) {
            var key = node.getAttribute('data-wlx-ms');
            var target = data && data.targets ? data.targets[key] : null;
            var value = target ? formatMs(target.ms) : null;
            node.textContent = value === null ? '—' : value;
            node.parentNode.classList.toggle('is-down', !!(data && data.ok && value === null));
        });

        block.querySelectorAll('[data-wlx-uptime]').forEach(function (node) {
            var availability = data && data.availability;
            if (!data || !data.ok) {
                node.textContent = offline;
            } else if (!availability || availability.percent === null || availability.samples < MIN_SAMPLES) {
                node.textContent = collecting;
            } else {
                node.textContent = availability.percent.toFixed(availability.percent >= 99.995 ? 2 : 3).replace(/0+$/, '').replace(/\.$/, '') + '%';
            }
            node.classList.toggle('is-text', !/%$/.test(node.textContent));
        });

        block.querySelectorAll('[data-wlx-checked]').forEach(function (node) {
            node.textContent = data && data.ok ? formatTime(data.checked_at) : offline;
        });

        block.querySelectorAll('[data-wlx-up]').forEach(function (node) {
            node.classList.toggle('is-down', !(data && data.ok && data.up));
        });

        block.classList.toggle('is-loaded', !!(data && data.ok));
    }

    function refresh() {
        var endpoints = {};
        statusBlocks.forEach(function (block) {
            var url = block.getAttribute('data-endpoint');
            if (url) {
                (endpoints[url] = endpoints[url] || []).push(block);
            }
        });

        Object.keys(endpoints).forEach(function (url) {
            if (!window.fetch) {
                return;
            }
            fetch(url, { credentials: 'omit', cache: 'no-store' })
                .then(function (response) { return response.ok ? response.json() : null; })
                .catch(function () { return null; })
                .then(function (data) {
                    endpoints[url].forEach(function (block) { render(block, data); });
                });
        });
    }

    if (statusBlocks.length) {
        refresh();
        setInterval(function () {
            if (!document.hidden) {
                refresh();
            }
        }, 60000);
    }

    /* ---------- SLA counters ---------- */

    function countUp(node) {
        var target = parseFloat(node.getAttribute('data-wlx-count'));
        var decimals = parseInt(node.getAttribute('data-decimals') || '0', 10);
        if (isNaN(target) || reduceMotion) {
            return;
        }
        var start = null;
        var duration = 1400;
        function step(time) {
            if (start === null) {
                start = time;
            }
            var progress = Math.min(1, (time - start) / duration);
            var eased = 1 - Math.pow(1 - progress, 3);
            node.textContent = (target * eased).toFixed(decimals);
            if (progress < 1) {
                requestAnimationFrame(step);
            } else {
                node.textContent = target.toFixed(decimals);
            }
        }
        requestAnimationFrame(step);
    }

    var counters = document.querySelectorAll('[data-wlx-count]');
    if (counters.length && 'IntersectionObserver' in window) {
        var counterObserver = new IntersectionObserver(function (entries, observer) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    countUp(entry.target);
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.6 });
        counters.forEach(function (node) { counterObserver.observe(node); });
    }

    /* ---------- Network test console (v47) ---------- */

    function copyText(value, onDone) {
        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(value).then(onDone, function () {});
            return;
        }
        var input = document.createElement('textarea');
        input.value = value;
        input.setAttribute('readonly', '');
        input.style.position = 'absolute';
        input.style.left = '-9999px';
        document.body.appendChild(input);
        input.select();
        try { document.execCommand('copy'); onDone(); } catch (e) {}
        document.body.removeChild(input);
    }

    // One console per network location; each one talks to its own endpoint.
    document.querySelectorAll('[data-wlx-console]').forEach(function (frame) {
        var api = frame.getAttribute('data-api');
        var form = frame.querySelector('[data-wlx-lg-form]');
        var input = frame.querySelector('[data-wlx-lg-target]');
        var output = frame.querySelector('[data-wlx-lg-output]');
        var status = frame.querySelector('[data-wlx-lg-status]');
        var runButton = frame.querySelector('[data-wlx-lg-run]');
        var copyButton = frame.querySelector('[data-wlx-copy-output]');
        var panel = frame.closest('[role="tabpanel"]') || frame.closest('section') || document;
        var source = null;
        var running = false;
        var prefilled = false;

        function message(name, values) {
            var text = frame.getAttribute('data-msg-' + name) || frame.getAttribute('data-msg-unavailable') || '';
            Object.keys(values || {}).forEach(function (key) {
                text = text.split('%' + key + '%').join(values[key]);
            });
            return text;
        }

        function setStatus(text, state) {
            if (status) {
                status.textContent = text;
            }
            frame.setAttribute('data-state', state || '');
        }

        function stop() {
            if (source) {
                source.close();
                source = null;
            }
            running = false;
            if (runButton) {
                runButton.disabled = false;
                runButton.removeAttribute('aria-busy');
            }
        }

        function append(line) {
            output.textContent += line + '\n';
            output.scrollTop = output.scrollHeight;
        }

        function parse(event) {
            try {
                return JSON.parse(event.data) || {};
            } catch (e) {
                return {};
            }
        }

        // Fill in the visitor's own address the first time the console is on screen.
        function prefill() {
            if (prefilled || !api || !input || !window.fetch) {
                return;
            }
            prefilled = true;
            fetch(api + '?action=ip', { cache: 'no-store' })
                .then(function (response) { return response.ok ? response.json() : null; })
                .then(function (data) {
                    if (data && data.ip && !input.value) {
                        input.value = data.ip;
                    }
                })
                .catch(function () {});
        }

        if ('IntersectionObserver' in window) {
            var seen = new IntersectionObserver(function (entries, observer) {
                if (entries.some(function (entry) { return entry.isIntersecting; })) {
                    prefill();
                    observer.disconnect();
                }
            });
            seen.observe(frame);
        } else {
            prefill();
        }

        // "Run a test" in the location's test card scrolls to this console.
        panel.querySelectorAll('[data-wlx-console-jump]').forEach(function (button) {
            button.addEventListener('click', function () {
                frame.scrollIntoView({ behavior: reduceMotion ? 'auto' : 'smooth', block: 'center' });
                prefill();
                if (input) {
                    setTimeout(function () { input.focus({ preventScroll: true }); }, reduceMotion ? 0 : 400);
                }
            });
        });

        if (copyButton) {
            var copyLabel = copyButton.textContent;
            copyButton.addEventListener('click', function () {
                copyText(output.textContent, function () {
                    copyButton.textContent = copyButton.getAttribute('data-copied') || copyLabel;
                    setTimeout(function () { copyButton.textContent = copyLabel; }, 1600);
                });
            });
        }

        if (!form || !input || !output || !api) {
            return;
        }

        form.addEventListener('submit', function (event) {
            event.preventDefault();
            var target = input.value.trim();
            var checked = form.querySelector('input[name="tool"]:checked');
            if (!checked) {
                setStatus(message('invalid_tool'), 'error');
                return;
            }
            if (!target) {
                setStatus(message('invalid_target'), 'error');
                input.focus();
                return;
            }
            if (!window.EventSource) {
                setStatus(message('unavailable'), 'error');
                return;
            }

            var tool = checked.value;
            var toolLabel = checked.nextElementSibling ? checked.nextElementSibling.textContent : tool;

            stop();
            running = true;
            runButton.disabled = true;
            runButton.setAttribute('aria-busy', 'true');
            output.textContent = '';
            append('$ ' + tool + ' ' + target);
            setStatus(message('running', { tool: toolLabel, target: target }), 'running');

            source = new EventSource(api + '?tool=' + encodeURIComponent(tool) + '&target=' + encodeURIComponent(target));
            source.onmessage = function (event) {
                var data = parse(event);
                if (typeof data.line === 'string') {
                    append(data.line);
                }
            };
            source.addEventListener('start', function (event) {
                var data = parse(event);
                if (data.ip && data.ip !== data.target) {
                    append('# ' + data.target + ' → ' + data.ip);
                }
            });
            source.addEventListener('done', function (event) {
                var data = parse(event);
                setStatus(data.timeout ? message('timeout') : message('done', { seconds: data.seconds }), data.timeout ? 'error' : 'done');
                stop();
            });
            source.addEventListener('fail', function (event) {
                setStatus(message(parse(event).error || 'unavailable'), 'error');
                stop();
            });
            source.onerror = function () {
                if (running) {
                    setStatus(message('network'), 'error');
                }
                stop();
            };
        });
    });

    /* ---------- Copy test addresses ---------- */

    document.querySelectorAll('[data-wlx-copy]').forEach(function (button) {
        var label = button.textContent;
        button.addEventListener('click', function () {
            copyText(button.getAttribute('data-wlx-copy'), function () {
                button.textContent = button.getAttribute('data-copied') || label;
                button.classList.add('is-copied');
                setTimeout(function () {
                    button.textContent = label;
                    button.classList.remove('is-copied');
                }, 1600);
            });
        });
    });

    /* ---------- Quote form ---------- */

    document.querySelectorAll('[data-wlx-quote-form]').forEach(function (form) {
        form.addEventListener('submit', function (event) {
            var button = form.querySelector('[data-wlx-submit]');
            if (form.getAttribute('data-sending') === '1') {
                event.preventDefault();
                return;
            }
            form.setAttribute('data-sending', '1');
            if (button) {
                button.classList.add('is-sending');
                button.setAttribute('aria-busy', 'true');
            }
        });
    });
})();
