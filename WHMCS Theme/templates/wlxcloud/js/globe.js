/* Dotted globe on the homepage hero, centred on Hong Kong. Land mask: Natural Earth 110m (public domain), 2-degree grid. */
(function () {
    'use strict';
    var canvas = document.querySelector('[data-wf-globe]');
    if (!canvas || !canvas.getContext) { return; }
    var LAND = '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007f800ffc0000000000000000000000000000000000017ff3fffffe00000000000004000000000000000000061df0ffffff0000f8000000003c000000000000000030027c3ffffff80002000000000060000000000000000038afc007ffff00000000030007ffc001d80000000000e88b7b003fffe000000000c003ffffec00000080180009fc33fc00fffa00000300041dffffffffffffe00ffffffffffffffffffffffe00fff1200000000000201fffffffffffffffffffffff800140020000000000000cfffffffffffffffffffffff06140000000000000000000fffffffff8034078000003e7fffffffffffffffffff01fdffffffe01e0038000007e7ffffffffffffffff2f0007807ffffe01e4000000007e3ffffffffffffff82200001001fffff80fe000000182c7fffffffffffffe00f000080007fffff9ff8000003820ffffffffffffffc00e000000007fffff9ffc000006cfffffffffffffffffc08000000003ffffffffc000000dfffffffffffffffff4000000000017ffffff460000007fffffffffffffffff400000000000fffffffc10000007ffffffffffffffffe400000000000fffffff600000007f7f97cffffffffffc000000000000ffffffe00000007f19f03cffffffffff8c00000000000ffffffc00000003c26f7fe7ffffffffe0800000000000ffffff000000007c02dffe7fffffff8408000000000007fffff0000000018740ffe7fffffffe630000000000003fffff000000001fe022ffffffffffc4f0000000000001ffffc000000003ff000ffffffffffc180000000000000ffff8000000007ffef7ffffffffffe0000000000000003fc04000000007ffffffdffffffffe0000000000000005f80400000001fffffefe7fffffffc0000000000000002f80000000001fffffe7f41ffffffc0000000000000000780c00000003ffffff7ff07fffff20000000000000000786100000007ffffffbfe07fcff0000000000000000003cc020000003ffffff9fe03f07e8000000000000000000fc000000003ffffff9f801e07f02000000000000000000f000000007ffffffde001c01f020000000000000000003000000003ffffffe8001c01f8200000000000000000010f0000003fffffff3000c013008000000000000000000aff000001fffffffe000a0120000000000000000000001ff800000fffffffe00020000080000000000000000001fff00000687ffffc000002c1800000000000000000001fff80000001ffff800000143800000000000000000003fff80000001ffff000000187a00000000000000000003fffe0000003fffe0000000c7818000000000000000003ffffc000001fffc00000006762b800000000000000007fffff000000fffc000000020101e00000000000000003fffff800000fffc00000001c001f08000000000000001fffff000000fffc000000000880d02000000000000001ffffe0000007ffc000000000000000000000000000000ffffe000000fffc20000000001c400000000000000000ffffe000000fffc2000000000fc6004000000000000003fffc000000fff8e000000001fe6000000000000000001fffc000000fff0e000000001ffe000000000000000001fffc0000007ff0c00000000ffff808000000000000001fff00000007ff0c00000001ffff800000000000000001ffc00000007fe0800000001ffffc00000000000000001ffc00000003fc0000000001ffffe00000000000000003ff800000003fc0000000001ffffe00000000000000003ff800000001f80000000000ffffe00000000000000003ff000000001f00000000000f07fc00000000000000003f8000000000000000000000801f800800000000000007fc000000000000000000000000f800400000000000007e00000000000000000000000000000600000000000007a00000000000000000000000003000c00000000000003c0000000000000000000000000100180000000000000780000000000000000000000000000300000000000000780000000000000000000000000000000000000000000f00000000000000000800000000000000000000000000e000000000000000000000000000000000000000000007000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000c00000000000001e00020ff9ffe000000000000000000c0000000000013fff87fffffffff00000000000000003e00000001ffffffff3fffffffffffc000000000038400f000001ffffffffffffffffffffffe000000ffff4ffffc000007ffffffffffffffffffffff800001ffffffffe000001ffffffffffffffffffffffff00004fffffffffe00070fffffffffffffffffffffffff000000fffffffffe0080ffffffffffffffffffffffffc000007fffffffffffffffffffffffffffffffffffffff80007fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
    var ctx = canvas.getContext('2d');
    var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var RAD = Math.PI / 180;
    var dots = [];
    var row, col, lat, lon, step;

    function isLand(la, lo) {
        var r = Math.min(89, Math.max(0, Math.floor((90 - la) / 2)));
        var c = Math.min(179, Math.max(0, Math.floor((lo + 180) / 2)));
        var nibble = parseInt(LAND.charAt(r * 45 + (c >> 2)), 16);
        return (nibble >> (3 - (c & 3))) & 1;
    }
    // Even spacing: fewer dots per ring towards the poles.
    for (lat = -86; lat <= 86; lat += 2.4) {
        step = 2.4 / Math.max(0.12, Math.cos(lat * RAD));
        for (lon = -180; lon < 180; lon += step) {
            if (isLand(lat, lon)) { dots.push([lat * RAD, lon * RAD]); }
        }
    }

    var HK = [22.3, 114.2];
    var routes = [[1.35, 103.8], [35.7, 139.7], [34, -118.2], [50.1, 8.7], [-33.9, 151.2]];
    var size = 0, ratio = 1, R = 0, cx = 0, cy = 0, lon0 = 0, tilt = 14 * RAD, visible = true, started = 0;

    function resize() {
        ratio = Math.min(2, window.devicePixelRatio || 1);
        size = canvas.clientWidth;
        canvas.width = canvas.height = Math.round(size * ratio);
        R = size * 0.46; cx = cy = size / 2;
    }

    function project(la, lo, radius) {
        var l = lo - lon0, cl = Math.cos(la);
        var x = cl * Math.sin(l), y = Math.sin(la), z = cl * Math.cos(l);
        var y2 = y * Math.cos(tilt) - z * Math.sin(tilt);
        var z2 = y * Math.sin(tilt) + z * Math.cos(tilt);
        return [cx + x * R * radius, cy - y2 * R * radius, z2];
    }

    function vec(la, lo) { return [Math.cos(la) * Math.cos(lo), Math.cos(la) * Math.sin(lo), Math.sin(la)]; }

    function route(from, to, t) {
        var a = vec(from[0] * RAD, from[1] * RAD), b = vec(to[0] * RAD, to[1] * RAD);
        var dot = Math.min(1, a[0] * b[0] + a[1] * b[1] + a[2] * b[2]), om = Math.acos(dot), N = 48, i;
        var head = (t * 0.22) % 1.4;
        for (i = 0; i < N; i++) {
            var seg = [i / N, (i + 1) / N].map(function (k) {
                var s1 = Math.sin((1 - k) * om) / Math.sin(om), s2 = Math.sin(k * om) / Math.sin(om);
                var x = a[0] * s1 + b[0] * s2, y = a[1] * s1 + b[1] * s2, z = a[2] * s1 + b[2] * s2;
                return project(Math.asin(z), Math.atan2(y, x), 1 + Math.sin(k * Math.PI) * om * 0.16);
            });
            if (seg[0][2] < -0.05) { continue; }
            var near = Math.max(0, 1 - Math.abs(i / N - head) * 7);
            ctx.strokeStyle = 'rgba(255,255,255,' + (0.45 + near * 0.55) + ')';
            ctx.lineWidth = 1.3 + near * 1.6;
            ctx.beginPath(); ctx.moveTo(seg[0][0], seg[0][1]); ctx.lineTo(seg[1][0], seg[1][1]); ctx.stroke();
        }
        var p = project(to[0] * RAD, to[1] * RAD, 1);
        if (p[2] > 0) { ctx.fillStyle = '#fff'; ctx.beginPath(); ctx.arc(p[0], p[1], 3.4, 0, 7); ctx.fill(); }
    }

    function draw(t) {
        ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
        ctx.clearRect(0, 0, size, size);
        lon0 = (104 + Math.sin(t * 0.13) * 20) * RAD;
        var g = ctx.createRadialGradient(cx - R * 0.45, cy - R * 0.5, R * 0.1, cx, cy, R);
        g.addColorStop(0, '#CFE4FF'); g.addColorStop(0.45, '#86B2FF'); g.addColorStop(0.85, '#4C7DFB'); g.addColorStop(1, '#3E6CF2');
        ctx.fillStyle = g; ctx.beginPath(); ctx.arc(cx, cy, R, 0, 7); ctx.fill();
        // graticule
        ctx.strokeStyle = 'rgba(255,255,255,.22)'; ctx.lineWidth = 1;
        var a, b, p, pen;
        for (a = -180; a < 180; a += 30) { ctx.beginPath(); pen = false; for (b = -90; b <= 90; b += 5) { p = project(b * RAD, a * RAD, 1); if (p[2] > 0) { if (pen) { ctx.lineTo(p[0], p[1]); } else { ctx.moveTo(p[0], p[1]); pen = true; } } else { pen = false; } } ctx.stroke(); }
        for (a = -60; a <= 60; a += 30) { ctx.beginPath(); pen = false; for (b = -180; b <= 180; b += 5) { p = project(a * RAD, b * RAD, 1); if (p[2] > 0) { if (pen) { ctx.lineTo(p[0], p[1]); } else { ctx.moveTo(p[0], p[1]); pen = true; } } else { pen = false; } } ctx.stroke(); }
        // land
        ctx.fillStyle = '#fff';
        for (var i = 0; i < dots.length; i++) {
            p = project(dots[i][0], dots[i][1], 1);
            if (p[2] <= 0.02) { continue; }
            ctx.globalAlpha = 0.35 + p[2] * 0.6;
            var r = size / 720 * (1.1 + p[2] * 1.9);
            ctx.beginPath(); ctx.arc(p[0], p[1], r, 0, 6.3); ctx.fill();
        }
        ctx.globalAlpha = 1;
        routes.forEach(function (to, n) { route(HK, to, t + n * 1.3); });
        // Hong Kong
        p = project(HK[0] * RAD, HK[1] * RAD, 1);
        var pulse = (t * 0.6) % 1;
        ctx.strokeStyle = 'rgba(7,18,74,' + (0.55 * (1 - pulse)) + ')'; ctx.lineWidth = 2;
        ctx.beginPath(); ctx.arc(p[0], p[1], 7 + pulse * 20, 0, 7); ctx.stroke();
        ctx.fillStyle = '#07124A'; ctx.beginPath(); ctx.arc(p[0], p[1], 7, 0, 7); ctx.fill();
        ctx.fillStyle = '#fff'; ctx.beginPath(); ctx.arc(p[0], p[1], 2.6, 0, 7); ctx.fill();
    }

    var last = 0;
    function loop(now) {
        if (!visible) { started = 0; return; }
        if (now - last > 32) { last = now; draw(now / 1000); }
        window.requestAnimationFrame(loop);
    }
    function start() { if (!started) { started = 1; window.requestAnimationFrame(loop); } }

    resize(); draw(2);
    window.addEventListener('resize', function () { resize(); draw(performance.now() / 1000); });
    if (reduce) { return; }
    if ('IntersectionObserver' in window) {
        new IntersectionObserver(function (e) { visible = e[0].isIntersecting && !document.hidden; if (visible) { start(); } }).observe(canvas);
    }
    document.addEventListener('visibilitychange', function () { visible = !document.hidden; if (visible) { start(); } });
    start();
})();
