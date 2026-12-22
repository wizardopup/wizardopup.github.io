/* The star field. A few hundred of the stars drift into a maths curve, a different one for each section. */
window.MarginSky = () => {
  const c = document.createElement('canvas'); c.id = 'mp-sky'; c.setAttribute('aria-hidden', 'true'); document.body.prepend(c);
  const g = c.getContext('2d'), still = matchMedia('(prefers-reduced-motion:reduce)'), N = 230, P = Math.PI, { sin: S, cos: C } = Math;
  const R = (() => { let s = 7; return () => (s = (s * 16807) % 2147483647) / 2147483647; })();
  const far = Array.from({ length: 420 }, () => [R(), R(), .25 + R() * R() * 1.25, R() * 6.3, R()]);
  const SHAPES = {
    library: (t) => { const r = C(4 * t) * .5 + .5; return [r * C(t), r * S(t), .35 * S(4 * t)]; },
    madas: (t) => { const k = 1 / (1 + S(t) ** 2); return [1.15 * C(t) * k, 1.15 * S(t) * C(t) * k * 1.3, .5 * S(2 * t)]; },
    physics: (t) => { const o = Math.floor(t / (2 * P) * 3), a = (t * 3) % (2 * P), q = o * P / 3, x = C(a), y = .36 * S(a); return [x * C(q) - y * S(q), x * S(q) + y * C(q), .5 * S(a)]; },
  };
  let calm = 1, W, H, D, now = SHAPES.library, was = now, mix = 1, on = true, mx = 0, my = 0, ex = 0, ey = 0, last = 0, raf = 0;
  const size = () => { D = Math.min(1.5, devicePixelRatio || 1); W = c.width = innerWidth * D; H = c.height = innerHeight * D; draw(last || 1); };
  function draw(t) {
    g.clearRect(0, 0, W, H); ex += (mx - ex) * .05; ey += (my - ey) * .05; mix = Math.min(1, mix + .014);
    g.fillStyle = '#f4f1ea';
    for (const [x, y, r, p, d] of far) { g.globalAlpha = (.28 + .5 * d) * (.72 + .28 * S(t / 1300 + p)); const s = r * D * 1.5; g.fillRect(((x + t * 1.6e-6 * (1 + d)) % 1) * W + ex * d * 16 * D, y * H + ey * d * 16 * D, s, s); }
    const k = mix < .5 ? 4 * mix ** 3 : 1 - (-2 * mix + 2) ** 3 / 2, rot = t / 16000, tilt = .5 + .2 * S(t / 9000), wide = innerWidth > 820, cx = (wide ? .8 : .72) * W + ex * 26 * D, cy = (wide ? .3 : .2) * H + ey * 26 * D, Z = Math.min(W * (wide ? .27 : .5), H * .42), pts = [], dim = (now === SHAPES.library ? 1 : .5) * (wide ? 1 : .6); calm += (dim - calm) * .04;
    for (let i = 0; i <= N; i++) {
      const u = i / N * 2 * P, a = was(u), b = now(u), burst = S(k * P) * .5 * (((i * 37) % 17) / 17 - .3);
      const x = (a[0] + (b[0] - a[0]) * k) * (1 + burst), y = (a[1] + (b[1] - a[1]) * k) * (1 + burst), z = a[2] + (b[2] - a[2]) * k;
      const X = x * C(rot) - y * S(rot), Y0 = x * S(rot) + y * C(rot), Y = Y0 * C(tilt) - z * S(tilt), q = Y0 * S(tilt) + z * C(tilt), f = 1 / (1 - q * .28);
      pts.push([cx + X * Z * f, cy + Y * Z * f, f]);
    }
    g.strokeStyle = '#ff8d78'; g.lineWidth = D * .8; g.globalAlpha = .2 * calm * (1 - S(k * P)); g.beginPath(); pts.forEach((p, i) => { const q = pts[i - 1]; q && Math.hypot(p[0] - q[0], p[1] - q[1]) < Z * .2 ? g.lineTo(p[0], p[1]) : g.moveTo(p[0], p[1]); }); g.stroke();
    pts.forEach(([x, y, f], i) => { const big = i % 23 === 0, tw = .6 + .4 * S(t / 700 + i * 1.7); g.globalAlpha = Math.min(1, .55 * f * tw + (big ? .3 : 0)) * calm; g.fillStyle = big ? '#ff8d78' : '#fff6ea'; g.beginPath(); g.arc(x, y, D * (big ? 2.5 : 1.15) * f, 0, 7); g.fill(); });
    g.globalAlpha = 1;
  }
  const dark = () => document.documentElement.dataset.theme !== 'light';
  function tick(t) { raf = 0; if (!on || document.hidden || !dark()) return; if (t - last > 30) { last = t; draw(t); } if (!still.matches) raf = requestAnimationFrame(tick); }
  const wake = () => { if (!raf) raf = requestAnimationFrame(tick); };
  addEventListener('resize', size); document.addEventListener('visibilitychange', wake); new MutationObserver(wake).observe(document.documentElement, { attributes: true, attributeFilter: ['data-theme'] });
  addEventListener('pointermove', (e) => { if (e.pointerType === 'mouse') { mx = .5 - e.clientX / innerWidth; my = .5 - e.clientY / innerHeight; } }, { passive: true });
  size(); wake();
  return { shape(n) { const s = SHAPES[n]; if (!s || s === now) return; was = now; now = s; mix = still.matches ? 1 : 0; wake(); }, run(v) { if (on === v) return; on = v; v ? wake() : g.clearRect(0, 0, W, H); } };
};
