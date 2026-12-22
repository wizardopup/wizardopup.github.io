/* Margin Plus: the space design, the Madas section and the Physics section.
   Load in <head>, before Margin's own script:  <script src="margin-plus/plus.js"></script>
   Booklets open from madasmaths.com. Marks, and any booklets you save, stay in this browser. */
(() => {
  const BASE = new URL('.', document.currentScript.src).href, D = document, $ = (s, r = D) => r.querySelector(s), $$ = (s, r = D) => [...r.querySelectorAll(s)];
  D.head.append(Object.assign(D.createElement('link'), { rel: 'stylesheet', href: BASE + 'plus.css' }));
  const script = (f) => new Promise((ok, no) => { const s = D.createElement('script'); s.src = BASE + f; s.onload = ok; s.onerror = () => no(new Error(f + ' did not load')); D.head.append(s); });
  const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
  const save = (k, v) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch {} };
  if (load('mp-look', 0) !== 2) { try { localStorage.setItem('margin-theme', 'dark'); } catch {} D.documentElement.dataset.theme = 'dark'; save('mp-look', 2); }
  const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]);
  const plural = (n, w) => `${n} ${w}${n === 1 ? '' : 's'}`;

  const ICON = { library: '<path d="M4 4h4v16H4zM10 4h4v16h-4zM16.500 4.500l3.800-.9 3 15.300-3.800.9z" transform="translate(-1)"/>', tmua: '<circle cx="12" cy="13" r="8"/><path d="M12 9v4l3 2M9 2h6"/>', exam: '<path d="M6 3h9l4 4v14H6zM15 3v4h4M9 12h7M9 16h5"/>', madas: '<path d="M12 3l2.600 5.700 6.200.6-4.700 4.100 1.400 6.100L12 16.300 6.500 19.500l1.400-6.100-4.700-4.100 6.200-.6z"/>', physics: '<ellipse cx="12" cy="12" rx="10" ry="4"/><ellipse cx="12" cy="12" rx="10" ry="4" transform="rotate(60 12 12)"/><ellipse cx="12" cy="12" rx="10" ry="4" transform="rotate(120 12 12)"/>' };
  const NAMES = { library: 'Library', exam: 'Exam practice', tmua: 'TMUA', madas: 'Madas', physics: 'Physics' };
  const COURSES = [['m', 'Maths'], ['f', 'Further Maths'], ['p', 'Practice papers'], ['b', 'Beyond A level']];
  const HOST = 'https://www.madasmaths.com/archive/';
  let T = [], PAPERS = [], PHYS = [], ALL = new Map();
  const urlOf = (id) => HOST + (id.startsWith('paper/') ? id.replace(/^paper\/(\w+?)_/, 'iygb_practice_papers/$1_practice_papers/$1_') : 'maths_booklets/' + id) + '.pdf';

  /* ---------- Storage ---------- */
  let dbp;
  const db = () => dbp ||= new Promise((ok, no) => { const r = indexedDB.open('margin-plus', 1); r.onupgradeneeded = () => r.result.createObjectStore('booklets', { keyPath: 'id' }); r.onsuccess = () => ok(r.result); r.onerror = () => no(r.error); });
  const tx = async (mode, f) => { const s = (await db()).transaction('booklets', mode).objectStore('booklets'); return new Promise((ok, no) => { const r = f(s); r.onsuccess = () => ok(r.result); r.onerror = () => no(r.error); }); };

  /* ---------- Splitting a booklet into questions ---------- */
  let pdfp;
  const pdfjs = () => pdfp ||= script('pdf.min.js').then(() => { window.pdfjsLib.GlobalWorkerOptions.workerSrc = BASE + 'pdf.worker.min.js'; return window.pdfjsLib; }).catch((e) => { pdfp = null; throw e; });
  async function split(id, name, data) {
    const lib = await pdfjs(), doc = await lib.getDocument({ data: data.slice(0) }).promise, heads = [], pages = [];
    for (let p = 1; p <= doc.numPages; p++) {
      const pg = await doc.getPage(p), vp = pg.getViewport({ scale: 1 }), tc = await pg.getTextContent(), rows = [];
      for (const it of tc.items) {
        if (!it.str.trim() || Math.abs(it.transform[1]) > .01) continue; // slanted text is the author's watermark: left on the page, ignored here
        const [x, y] = vp.convertToViewportPoint(it.transform[4], it.transform[5]), row = rows.find((r) => Math.abs(r.y - y) < 4);
        row ? row.i.push([x, it.str]) : rows.push({ y, h: Math.abs(it.transform[3]) || 12, i: [[x, it.str]] });
      }
      rows.sort((a, b) => a.y - b.y);
      rows.forEach((r) => { r.i.sort((a, b) => a[0] - b[0]); r.x = r.i[0][0]; r.s = r.i.map((i) => i[1]).join(' ').replace(/\s+/g, ' ').trim(); });
      pages.push({ h: vp.height, w: vp.width, rows: rows.filter((r) => r.y > vp.height * .055 && r.y < vp.height * .95 && !/created by/i.test(r.s)) });
      for (const r of rows) { const m = r.s.match(/^Question\s*(\d+)\b\s*(?:\(\s*([*★+\s]+)\))?/i); if (m) heads.push({ n: +m[1], stars: (m[2] || '').replace(/\s/g, '').replace(/\*/g, '★'), p, y: r.y - r.h - 6, below: r.s.length < 26 ? r.y + r.h * .45 : 0 }); }
    }
    const qs = heads.map((a, i) => {
      const b = heads[i + 1], last = b ? b.p : pages.length, segs = []; let cut = null;
      for (let p = a.p; p <= last; p++) {
        const pg = pages[p - 1], y0 = p === a.p ? Math.max(0, a.below || a.y) : pg.h * .05, y1 = b && p === b.p ? b.y - 2 : pg.h * .955; if (y1 - y0 < 24) continue;
        const t = pg.rows.filter((r) => r.y > y0 && r.y < y1);
        // Answers sit at the right, under the question. Hide those lines with the working.
        let ans = null; while (t.length > 1 && t[t.length - 1].x > pg.w * .5 && t[t.length - 1].y - t[t.length - 2].y > 14) ans = t.pop();
        if (t.length) cut = { s: segs.length, y: Math.min(y1, t[t.length - 1].y + 18, ans ? ans.y - ans.h * 1.1 : 1e9) };
        segs.push({ p, y0, y1 });
      }
      return { n: a.n, stars: a.stars, segs, cut };
    });
    doc.destroy();
    const left = Math.min(.12, ...qs.flatMap((q) => q.segs.flatMap((s) => pages[s.p - 1].rows.map((r) => r.x / pages[s.p - 1].w))));
    return { id, name, trim: Math.max(0, left - .03), qs, data };
  }

  /* ---------- State ---------- */
  let saved = new Map(), view = 'library', page = null, course = load('mp-course', 'm'), find = '', note = '', busy = false, direct = null;
  let marks = load('mp-marks', {}), watched = load('mp-watched', {}), mine = load('mp-videos', {}), len = load('mp-len', {}), recent = load('mp-recent', {});
  let phys = { t: load('mp-phys', 'mech'), v: null, on: false }, secs = 0, running = false, nav, box, sky, tests = {};
  const topicOf = (id) => T.find((t) => t[0] === id);
  const counts = (id) => { const pre = id + '#', r = { right: 0, wrong: 0, again: 0, all: 0 }; for (const k in marks) if (k.startsWith(pre)) { r[marks[k]]++; r.all++; } return r; };
  const numbers = (id) => { const s = saved.get(id); return s?.qs.length ? s.qs.map((q) => q.n) : Array.from({ length: len[id] || 20 }, (_, i) => i + 1); };
  const groups = (t) => [...PHYS.find((x) => x[0] === t)[3], ...(mine[t]?.length ? [['Added by you', mine[t].map((v) => [v.v || v.p, v.t, '', v.p ? 1 : 0, 1])]] : [])];
  const flat = (t) => groups(t).flatMap((g) => g[1]);
  const vids = () => PHYS.flatMap((x) => flat(x[0]));

  /* ---------- Madas pages ---------- */
  const card = (t) => { const d = t[4].reduce((n, b) => n + counts(b[1]).all, 0), k = t[4].reduce((n, b) => n + (saved.get(b[1])?.qs.length || 0), 0), started = t[4].filter((b) => counts(b[1]).all).length;
    return `<button class="mp-topic" data-a="topic" data-v="${t[0]}" style="--p:${k ? d / k : started / t[4].length}"><b>${t[1]}</b><small><span>${plural(t[4].length, 'booklet')}</span><span>${d ? `${d} marked` : ''}</span></small><i></i></button>`; };
  function topicsHtml() {
    const f = find.trim().toLowerCase();
    if (f) {
      const hit = T.flatMap((t) => t[4].filter((b) => (b[0] + ' ' + t[1]).toLowerCase().includes(f)).map((b) => row(b, t, true)));
      return hit.length ? `<div class="mp-rows">${hit.join('')}</div>` : '<p class="mp-dim">No booklet matches that. Try a shorter word.</p>';
    }
    if (course === 'p') return PAPERS.map((p) => `<section class="mp-group" id="mp-set-${p[0]}"><h2>${p[1]} <span class="mp-dim">${p[2]}</span></h2><div class="mp-letters">${[...'abcdefghijklmnopqrstuvwxyz'].map((l) => { const id = `paper/${p[0]}_${l}`, d = counts(id).all; return `<div class="${d ? 'done' : ''}"><b>${l.toUpperCase()}</b><button data-a="paper" data-v="${id}">Paper</button><button data-a="paper" data-v="${id}_solutions">Solutions</button></div>`; }).join('')}</div></section>`).join('');
    const list = T.filter((t) => t[2] === course);
    return [...new Set(list.map((t) => t[3]))].map((g) => `<section class="mp-group"><h2>${g}</h2><div class="mp-topics">${list.filter((t) => t[3] === g).map(card).join('')}</div></section>`).join('');
  }
  const row = (b, t, named) => { const c = counts(b[1]), s = saved.get(b[1]); return `<div class="mp-row"><button data-a="book" data-v="${b[1]}"><b>${esc(b[0])}</b><small>${[named ? t[1] : '', s?.qs.length ? plural(s.qs.length, 'question') : '', c.all ? `${c.right} right, ${c.wrong} wrong, ${c.again} to revisit` : 'Not started'].filter(Boolean).join(' · ')}</small></button><span class="alt">${b.slice(2).map((x) => `<a class="mp-chip" href="${urlOf(x)}" target="_blank" rel="noopener">${/condense/.test(x) ? 'Condensed' : 'Without answers'}</a>`).join(' ')}</span><button class="mp-chip" data-a="book" data-v="${b[1]}">${c.all ? 'Continue' : 'Open'}</button></div>`; };
  function madas() {
    const n = T.reduce((a, t) => a + t[4].length, 0), done = Object.keys(marks).length;
    return `<header class="mp-head"><div><h1>Madas</h1><p>${n} booklets and ${PAPERS.length * 26} practice papers by T. Madas, sorted by topic. ${done ? `${plural(done, 'question')} marked so far.` : 'Pick a topic to start.'}</p></div><input class="mp-input" id="mp-find" type="search" placeholder="Search every booklet" aria-label="Search every booklet" value="${esc(find)}"></header>
      <div class="mp-seg">${COURSES.map(([v, t]) => `<button data-a="course" data-v="${v}" aria-pressed="${course === v}">${t}</button>`).join('')}</div>
      <div id="mp-list">${topicsHtml()}</div>
      <details class="mp-help" id="mp-help"><summary>${saved.size ? `${plural(saved.size, 'booklet')} split into single questions` : 'Turn the booklets into separate questions'}</summary>
        <ol><li>On a Windows computer, download the file below and open it. It saves the booklets from madasmaths.com into a folder called Madas booklets, for your own use.</li><li>Choose that folder here. Margin files each booklet under its topic and puts every question on its own card with the answer hidden. You only do this once per device.</li></ol>
        <div class="mp-tools"><a class="mp-chip" href="${BASE}get-madas-booklets.cmd" download>Get the downloader</a><button class="mp-chip" data-a="folder">Choose the folder</button><button class="mp-chip" data-a="pick">Choose PDFs</button>${direct ? '<button class="mp-chip" data-a="saveall">Save every booklet now</button>' : ''}</div></details>
      <p id="mp-note" class="mp-dim" role="status" style="margin-top:14px">${esc(note)}</p>`;
  }
  function topicPage(t) {
    const qs = topicQs(t), lv = [...new Set(qs.map((x) => level(x.q.stars)))].filter(Boolean).sort(), have = t[4].filter((b) => saved.get(b[1])?.qs.length), opt = (v, n, c) => `<option value="${esc(v)}" ${String(c) === String(v) ? 'selected' : ''}>${esc(n)}</option>`;
    const list = `<div class="mp-rows">${t[4].map((b) => row(b, t)).join('')}</div>`;
    return `<button class="mp-back" data-a="home">← All topics</button><header class="mp-head"><div><h1>${t[1]}</h1><p>${qs.length ? `<span id="mp-fcount"></span>` : `${plural(t[4].length, 'booklet')}`}</p></div><div class="mp-tools"><button class="btn ghost mp-clock" data-a="clock" aria-label="Start or pause the timer">${clock()}</button>${qs.length ? `<select class="mp-input" id="mp-f-l" aria-label="Difficulty">${opt(0, 'Any difficulty', F.l)}${lv.map((n) => opt(n, '★'.repeat(n), F.l)).join('')}</select><select class="mp-input" id="mp-f-s" aria-label="Status">${[['all', 'All questions'], ['new', 'Not done'], ['wrong', 'Got wrong'], ['again', 'To revisit'], ['right', 'Got right']].map(([v, n]) => opt(v, n, F.s)).join('')}</select><select class="mp-input" id="mp-f-b" aria-label="Booklet">${opt('', 'Every booklet', F.b)}${have.map((b) => opt(b[1], b[0], F.b)).join('')}</select><button class="mp-chip" data-a="mix">${F.mix ? 'Booklet order' : 'Shuffle'}</button>` : ''}</div></header>
      ${qs.length ? `<div class="mp-feed" id="mp-feed"></div><details class="mp-help"><summary>Booklets in this topic${have.length < t[4].length ? `, ${t[4].length - have.length} not split yet` : ''}</summary>${list}</details>` : list}`;
  }

  /* ---------- One booklet ---------- */
  const title = (id) => { if (!id.startsWith('paper/')) return ALL.get(id)?.b[0] || saved.get(id)?.name || id; const m = id.match(/paper\/(\w+?)_(\w)(_solutions)?$/); return `${m[1].toUpperCase()} paper ${m[2].toUpperCase()}${m[3] ? ' solutions' : ''}`; };
  function side() {
    const ns = numbers(page.b), c = counts(page.b), n = ns[page.i], m = marks[`${page.b}#${n}`], known = saved.get(page.b)?.qs.length;
    return `<aside class="mp-side"><div class="mp-count"><div><b>${c.right}</b><span>Right</span></div><div><b>${c.wrong}</b><span>Wrong</span></div><div><b>${c.again}</b><span>Revisit</span></div></div>
      <p style="margin-top:20px;font-weight:600">Question ${n}</p><div class="mp-acts" style="margin-top:8px;gap:7px">${[['right', 'Right'], ['wrong', 'Wrong'], ['again', 'Revisit']].map(([k, t]) => `<button class="btn ghost ${m === k ? 'mp-on' : ''}" style="flex:1 1 66px;padding:0 6px" data-a="mark" data-v="${k}" aria-pressed="${m === k}">${t}</button>`).join('')}</div>
      <div class="mp-cells">${ns.map((x, i) => `<button data-a="go" data-v="${i}" class="${marks[`${page.b}#${x}`] || ''}" ${i === page.i ? 'aria-current="true"' : ''} aria-label="Question ${x}">${x}</button>`).join('')}</div>
      ${known ? '' : '<button class="mp-chip" data-a="more">Add 10 more numbers</button>'}<p class="mp-dim mp-keys" style="margin-top:12px;font-size:14px">Keys: ← → to move, 1 right, 2 wrong, 3 revisit${known ? ', Space for the answer' : ''}.</p></aside>`;
  }
  function bookPage() {
    const s = saved.get(page.b), q = s?.qs[page.i], t = ALL.get(page.b)?.t, paper = page.b.startsWith('paper/');
    return `<button class="mp-back" data-a="${t ? 'topic' : 'home'}" data-v="${t ? t[0] : ''}">← ${t ? t[1] : paper ? 'Practice papers' : 'All topics'}</button>
      <div class="mp-qhead"><h1>${esc(title(page.b))}</h1><div class="mp-tools"><button class="btn ghost mp-clock" data-a="clock">${clock()}</button><a class="mp-chip" href="${urlOf(page.b)}" target="_blank" rel="noopener">Open PDF</a>${paper && !/_solutions$/.test(page.b) ? `<a class="mp-chip" href="${urlOf(page.b + '_solutions')}" target="_blank" rel="noopener">Solutions</a>` : ''}</div></div>
      <div class="mp-q"><div>${q ? `<div class="mp-qhead"><h2>Question ${q.n} <span class="mp-stars" title="Difficulty">${esc(q.stars)}</span></h2></div><div class="mp-card ${page.white ? '' : 'dark'}" id="mp-card"><div class="mp-load">Opening the page</div></div>
        <div class="mp-acts"><button class="btn ghost" data-a="rest" id="mp-restb">Show answer</button><button class="btn ghost" data-a="pen" aria-pressed="false">Write</button><button class="btn ghost" data-a="wipe" hidden>Clear</button><button class="btn ghost" data-a="paper-tone">${page.white ? 'Dark page' : 'White page'}</button><button class="btn ghost push" data-a="step" data-v="-1" ${page.i ? '' : 'disabled'}>Back</button><button class="btn primary" data-a="step" data-v="1" ${page.i < s.qs.length - 1 ? '' : 'disabled'}>Next</button></div>`
        : `<div class="mp-card mp-frame ${page.white ? '' : 'dark'}" id="mp-frame"><div class="mp-load">Opening the booklet</div></div><div class="mp-acts"><button class="btn ghost" data-a="paper-tone">${page.white ? 'Dark page' : 'White page'}</button></div>`}</div>${side()}</div>`;
  }
  async function openBook() {
    const id = page.b; if (saved.has(id)) return drawQuestion();
    // Try to read the booklet straight from his site. If the site doesn't allow that, show it in a viewer instead.
    if (direct !== false && !tests[id]) {
      tests[id] = 1;
      try { const b = await fetchBook(id); direct = true; if (b.qs.length) { await keep(b); if (page?.b === id) render(false); return; } } catch (e) { if (e instanceof TypeError) direct = false; }
    }
    const f = $('#mp-frame', box); if (!f || page?.b !== id) return;
    const ios = /iP(hone|ad|od)/.test(navigator.userAgent) || (navigator.maxTouchPoints > 1 && /Mac/.test(navigator.platform));
    if (ios || navigator.pdfViewerEnabled === false || window.MP_NO_FRAMES) f.innerHTML = `<div class="mp-load"><p style="margin-bottom:16px">${window.MP_NO_FRAMES ? "This preview can't show other websites. On your own site the booklet is set to open here." : 'This device opens PDFs in their own tab. Keep Margin open to mark your answers.'}</p><a class="btn primary" href="${urlOf(id)}" target="_blank" rel="noopener">Open the booklet</a></div>`, f.style.height = 'auto', f.style.minHeight = '0', f.classList.add('dark');
    else f.innerHTML = `<iframe src="${urlOf(id)}#view=FitH" title="${esc(title(id))}"></iframe>`;
  }
  async function fetchBook(id) { const c = new AbortController(), t = setTimeout(() => c.abort(), 30000); try { const r = await fetch(urlOf(id), { signal: c.signal }); if (!r.ok) throw new Error('HTTP ' + r.status); return await split(id, title(id), await r.arrayBuffer()); } finally { clearTimeout(t); } }
  const keep = async (b) => { saved.set(b.id, b); await tx('readwrite', (s) => s.put(b)); navigator.storage?.persist?.(); };

  let ticket = 0, queue = Promise.resolve(); const inks = {}, docs = new Map();
  async function docOf(b) { const lib = await pdfjs(); if (docs.has(b.id)) { const d = docs.get(b.id); docs.delete(b.id); docs.set(b.id, d); return d; } const d = await lib.getDocument({ data: b.data.slice(0) }).promise; docs.set(b.id, d); if (docs.size > 4) { const [k, o] = docs.entries().next().value; docs.delete(k); setTimeout(() => o.destroy(), 4000); } return d; }
  // Finds the printed part of a strip of page, so blank space is cut away. Pale grey (the watermark) doesn't count as print.
  function ink(c) { const w = c.width, h = c.height, d = c.getContext('2d').getImageData(0, 0, w, h).data; let t = h, b = -1, l = w, r = -1; for (let y = 0; y < h; y += 2) for (let x = 0; x < w; x += 2) { const i = (y * w + x) * 4; if (d[i] * .3 + d[i + 1] * .6 + d[i + 2] * .1 < 135) { if (y < t) t = y; if (y > b) b = y; if (x < l) l = x; if (x > r) r = x; } } return b < 0 ? null : { t, b, l, r }; }
  // One question as clean strips: { top: the question, rest: the answer and working }
  const sheets = (b, q, width) => queue = queue.catch(() => {}).then(async () => {
    const doc = await docOf(b), dpr = Math.min(2.5, Math.max(1.6, devicePixelRatio || 1)), top = [], rest = [];
    for (const [i, g] of q.segs.entries()) {
      const pg = await doc.getPage(g.p), k = width * dpr / (pg.getViewport({ scale: 1 }).width * (1 - 2 * b.trim)), vp = pg.getViewport({ scale: k }), full = D.createElement('canvas');
      full.width = vp.width; full.height = vp.height; await pg.render({ canvasContext: full.getContext('2d', { willReadFrequently: true }), viewport: vp }).promise;
      const slice = (y0, y1, to) => { if (y1 - y0 < 4) return; const c = D.createElement('canvas'); c.width = Math.round(full.width * (1 - 2 * b.trim)); c.height = Math.round((y1 - y0) * k); c.getContext('2d', { willReadFrequently: true }).drawImage(full, Math.round(full.width * b.trim), Math.round(y0 * k), c.width, c.height, 0, 0, c.width, c.height); const m = ink(c); if (m) to.push([c, m]); };
      const cs = q.cut ? q.cut.s : q.segs.length;
      if (i < cs) slice(g.y0, g.y1, top); else if (i === cs) { slice(g.y0, q.cut.y, top); slice(q.cut.y, g.y1, rest); } else slice(g.y0, g.y1, rest);
      full.width = 0;
    }
    const pad = 12 * dpr, left = Math.max(0, Math.min(...[...top, ...rest].map((x) => x[1].l)) - pad);
    const trim = ([c, m]) => { const y = Math.max(0, m.t - pad), h = Math.min(c.height, m.b + pad) - y, o = D.createElement('canvas'); o.className = 'sheet'; o.width = c.width - left; o.height = h; o.style.width = 100 * o.width / c.width + '%'; o.getContext('2d').drawImage(c, left, y, o.width, h, 0, 0, o.width, h); return o; };
    return { top: top.map(trim), rest: rest.map(trim) };
  });
  const restBox = (list) => { const r = D.createElement('div'), i = D.createElement('div'); r.className = 'mp-rest'; i.append(...list); r.append(i); return r; };
  async function drawQuestion() {
    const me = ++ticket, b = saved.get(page.b), q = b.qs[page.i], card = $('#mp-card', box); if (!card || !q) return;
    try {
      const { top, rest } = await sheets(b, q, card.clientWidth - 24); if (me !== ticket) return;
      card.replaceChildren(...top, restBox(rest)); $('#mp-restb', box).disabled = !rest.length;
      const layer = D.createElement('canvas'); layer.className = 'mp-ink'; card.append(layer); pen(layer, `${b.id}#${q.n}`);
      if (page.dir) { card.classList.add(page.dir > 0 ? 'mp-slide-r' : 'mp-slide-l'); page.dir = 0; }
    } catch (e) { if (me === ticket) card.innerHTML = `<div class="mp-load">This page didn't open. ${esc(e.message || '')}</div>`; }
  }

  /* ---------- A whole topic as separate question cards ---------- */
  const level = (st) => (st.match(/★/g) || []).length, F = { l: 0, s: 'all', b: '', mix: 0 };
  const topicQs = (t) => t[4].flatMap((b) => { const s = saved.get(b[1]); return s ? s.qs.map((q) => ({ s, q, name: b[0], key: `${b[1]}#${q.n}` })) : []; });
  function feedList(t) {
    let l = topicQs(t).filter((x) => (!F.l || level(x.q.stars) === F.l) && (!F.b || x.s.id === F.b) && (F.s === 'all' || (F.s === 'new' ? !marks[x.key] : marks[x.key] === F.s)));
    if (F.mix) { const h = (k) => { let n = F.mix; for (const c of k) n = Math.imul(n ^ c.charCodeAt(0), 16777619); n ^= n >>> 15; n = Math.imul(n, 2246822507); return (n ^ n >>> 13) >>> 0; }; l = l.map((x) => [h(x.key), x]).sort((a, b) => a[0] - b[0]).map((x) => x[1]); }
    return l;
  }
  const feedCard = (x, i) => { const m = marks[x.key]; return `<article class="mp-item ${m || ''}" data-i="${i}"><header><h3>Question ${x.q.n}</h3><span class="mp-stars" aria-label="Difficulty ${esc(x.q.stars)}">${esc(x.q.stars)}</span><small>${esc(x.name)}</small></header><div class="mp-body" data-a="big" title="Tap to enlarge"></div><footer><button class="btn ghost" data-a="ans">Show answer</button><span></span>${[['right', 'Right'], ['wrong', 'Wrong'], ['again', 'Revisit']].map(([k, n]) => `<button class="btn ghost ${m === k ? 'mp-on' : ''}" data-a="fmark" data-v="${k}" aria-pressed="${m === k}">${n}</button>`).join('')}</footer></article>`; };
  let feed = [], seer;
  function drawFeed(t) {
    const el = $('#mp-feed', box); if (!el) return; feed = feedList(t); const all = topicQs(t).length; $('#mp-fcount', box).textContent = feed.length === all ? plural(all, 'question') : `${feed.length} of ${plural(all, 'question')}`;
    el.innerHTML = feed.map(feedCard).join('') || '<p class="mp-dim">No questions match those filters.</p>'; seer?.disconnect();
    seer = new IntersectionObserver((es) => es.forEach(async (e) => {
      const a = e.target, bd = $('.mp-body', a);
      if (!e.isIntersecting) { if (a.dataset.on === '2') { bd.style.minHeight = bd.offsetHeight + 'px'; bd.replaceChildren(); a.dataset.on = ''; $('[data-a=ans]', a).textContent = 'Show answer'; } return; }
      if (a.dataset.on) return; a.dataset.on = '1'; const x = feed[a.dataset.i];
      try { const { top, rest } = await sheets(x.s, x.q, bd.clientWidth); if (!a.isConnected) return; bd.replaceChildren(...top, restBox(rest)); bd.style.minHeight = ''; $('[data-a=ans]', a).disabled = !rest.length; a.dataset.on = '2'; } catch { bd.textContent = "This question didn't open."; a.dataset.on = '3'; }
    }), { root: box, rootMargin: '900px 0px' }); $$('.mp-item', el).forEach((a) => seer.observe(a));
  }
  // Fills a topic from his site when the site lets Margin read the files.
  async function fillTopic(t) { if (direct === false || busy) return; for (const b of t[4]) { if (page?.t !== t[0]) return; if (saved.has(b[1]) || tests[b[1]]) continue; tests[b[1]] = 1; try { const x = await fetchBook(b[1]); direct = true; if (x.qs.length) { await keep(x); if (page?.t === t[0]) render(false); } } catch (e) { if (e instanceof TypeError) { direct = false; return; } } } }

  function pen(c, key) {
    const card = c.parentElement, lines = inks[key] ||= [], g = c.getContext('2d'); let line = null;
    const paint = () => { g.clearRect(0, 0, c.width, c.height); g.lineCap = g.lineJoin = 'round'; g.lineWidth = 2.4 * (c.width / card.clientWidth); g.strokeStyle = card.classList.contains('dark') && D.documentElement.dataset.theme !== 'light' ? '#ff9a86' : '#1f4fa8'; for (const l of lines) { g.beginPath(); l.forEach(([x, y], i) => i ? g.lineTo(x * c.width, y * c.width) : g.moveTo(x * c.width, y * c.width)); g.stroke(); } };
    const size = () => { c.width = card.clientWidth * 2; c.height = card.clientHeight * 2; paint(); }; size(); c.repaint = paint; new ResizeObserver(() => c.isConnected && size()).observe(card);
    const at = (e) => { const r = c.getBoundingClientRect(); return [(e.clientX - r.left) / r.width, (e.clientY - r.top) / r.width]; };
    c.onpointerdown = (e) => { c.setPointerCapture(e.pointerId); lines.push(line = [at(e)]); }; c.onpointermove = (e) => { if (!line) return; for (const x of e.getCoalescedEvents?.() || [e]) line.push(at(x)); paint(); }; c.onpointerup = c.onpointercancel = () => { line = null; };
  }

  /* ---------- Physics page ---------- */
  function physics() {
    const t = PHYS.find((x) => x[0] === phys.t), list = flat(phys.t), whole = [t[2], `${t[1]}: the full Edexcel playlist`, 'Nutshell Physics', 1];
    const v = phys.v === t[2] ? whole : list.find((x) => x[0] === phys.v) || list[0], i = list.indexOf(v), seen = list.filter((x) => watched[x[0]]).length;
    const item = (x) => `<li><button class="mp-vid" data-a="video" data-v="${x[0]}" ${x[0] === v[0] ? 'aria-current="true"' : ''}><span>${esc(x[1])}</span>${x[2] || x[3] ? `<small>${esc([x[3] ? 'Playlist' : '', x[2]].filter(Boolean).join(', '))}</small>` : ''}</button><button class="mp-tick" data-a="seen" data-v="${x[0]}" aria-pressed="${!!watched[x[0]]}" aria-label="Watched ${esc(x[1])}"><svg viewBox="0 0 26 26"><circle cx="13" cy="13" r="11"/><path d="M8 13.500l3.500 3.500L18.500 9.500"/></svg></button></li>`;
    return `<header class="mp-head"><div><h1>Physics</h1><p id="mp-seen">${seen} of ${list.length} ${t[1]} videos watched. Lessons follow the Edexcel topic order.</p></div></header>
      <div class="mp-seg">${PHYS.map((x) => `<button data-a="ptopic" data-v="${x[0]}" aria-pressed="${x[0] === phys.t}">${x[1]}</button>`).join('')}</div>
      <div class="mp-watch"><div class="mp-player"><div class="mp-screen">${phys.on && !window.MP_NO_FRAMES
        ? `<iframe src="https://www.youtube-nocookie.com/embed/${v[3] ? `videoseries?list=${v[0]}&` : v[0] + '?'}autoplay=1&rel=0" title="${esc(v[1])}" allow="autoplay; encrypted-media; picture-in-picture; fullscreen" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>`
        : phys.on ? '<div class="mp-load" style="height:100%">This preview can\'t play YouTube. On your own site the video is set to play here.</div>'
        : `<button data-a="play" aria-label="Play ${esc(v[1])}">${v[3] ? '' : `<img src="https://i.ytimg.com/vi/${v[0]}/hqdefault.jpg" alt="" onerror="this.remove()">`}<svg viewBox="0 0 20 22" aria-hidden="true"><path d="M1 1l18 10L1 21z" fill="#fff"/></svg></button>`}</div>
        <div class="mp-now"><div><h2>${esc(v[1])}</h2><p>${esc(v[2] || groups(phys.t).find((g) => g[1].includes(v))?.[0] || '')}</p></div><div class="mp-tools"><a class="mp-chip" href="https://www.youtube.com/${v[3] ? 'playlist?list=' : 'watch?v='}${v[0]}" target="_blank" rel="noopener">Open on YouTube</a>${v[4] ? '<button class="mp-chip" data-a="unvideo">Remove</button>' : ''}${i >= 0 && i < list.length - 1 ? `<button class="btn primary" data-a="video" data-v="${list[i + 1][0]}">Next lesson</button>` : ''}</div></div></div>
        <div class="mp-lessons"><section><h2>Full playlist</h2><ul>${item(whole)}</ul></section>${groups(phys.t).map((g) => `<section><h2>${esc(g[0])}</h2><ul>${g[1].map(item).join('')}</ul></section>`).join('')}
        <form class="mp-add" id="mp-add"><label for="mp-url">Add your own video or playlist</label><input class="mp-input" id="mp-url" placeholder="YouTube link" autocomplete="off"><input class="mp-input" id="mp-name" placeholder="Name" aria-label="Name" autocomplete="off"><button class="btn ghost">Add</button><p id="mp-err" role="status" class="mp-dim"></p></form></div></div>`;
  }

  /* ---------- Library hero and the side menu ---------- */
  const ring = (p) => `<svg class="mp-ring" viewBox="0 0 48 48" style="--p:${Math.min(1, p || 0)}" aria-hidden="true"><circle cx="24" cy="24" r="20"/><circle cx="24" cy="24" r="20"/></svg>`;
  function hero(home) {
    let h = $('#mp-hero', home); const hr = new Date().getHours(), b = recent.book, all = vids(), v = all.find((x) => x[0] === recent.video), seen = all.filter((x) => watched[x[0]]).length, done = Object.keys(marks).length;
    const html = `<h1>Good ${hr < 5 ? 'evening' : hr < 12 ? 'morning' : hr < 18 ? 'afternoon' : 'evening'}</h1><p>${done || seen ? `${plural(done, 'question')} marked and ${plural(seen, 'video')} watched so far.` : 'Your books, every Madas booklet and the physics lessons, in one place.'}</p><div class="mp-next">
      <button data-go="${b ? 'book' : 'madas'}">${ring(b ? counts(b).all / numbers(b).length : 0)}<span><b>${esc(b ? title(b) : 'Start a Madas topic')}</b><small>${b ? 'Carry on with this booklet' : plural(ALL.size, 'booklet')}</small></span></button>
      <button data-go="${v ? 'video' : 'physics'}">${ring(seen / all.length)}<span><b>${esc(v ? v[1] : 'Start Mechanics')}</b><small>${v ? 'Carry on with physics' : plural(all.length, 'lesson')}</small></span></button></div>`;
    if (!h) { h = D.createElement('section'); h.id = 'mp-hero'; home.append(h); h.onclick = (e) => { const g = e.target.closest('[data-go]')?.dataset.go; if (g === 'book') open(recent.book); else if (g === 'video') { phys = { t: PHYS.find((x) => flat(x[0]).some((y) => y[0] === recent.video))[0], v: recent.video, on: false }; show('physics'); } else if (g) show(g); }; }
    if (h.dataset.s !== html) { h.innerHTML = html; h.dataset.s = html; }
  }
  function menu() {
    const items = ['library', ...($('#root .exam-tab') ? ['exam', 'tmua'] : []), 'madas', 'physics'], main = $('.mp-main', nav), key = items.join();
    if (main.dataset.k !== key) { main.dataset.k = key; main.innerHTML = '<i></i>' + items.map((v) => `<button data-n="${v}"><svg viewBox="0 0 24 24" aria-hidden="true">${ICON[v]}</svg><span>${NAMES[v]}</span></button>`).join(''); }
    let tree = '';
    if (view === 'madas') tree = COURSES.filter((c) => c[0] === (page?.b && ALL.get(page.b) ? ALL.get(page.b).t[2] : page?.t ? topicOf(page.t)[2] : course)).map(([c, n]) => c === 'p' ? `<h3>${n}</h3>` + PAPERS.map((p) => `<button data-set="${p[0]}"><span>${p[1]} ${p[2]}</span><small>26</small></button>`).join('') : `<h3>${n}</h3>` + T.filter((t) => t[2] === c).map((t) => `<button data-topic="${t[0]}" ${(page?.t || ALL.get(page?.b)?.t[0]) === t[0] ? 'aria-current="true"' : ''}><span>${t[1]}</span><small>${t[4].length}</small></button>`).join('')).join('');
    else if (view === 'physics') tree = PHYS.map((p) => `<h3>${p[1]}</h3>` + groups(p[0]).map((g, i) => `<button data-les="${p[0]}|${g[1][0][0]}" ${g[1].some((x) => x[0] === phys.v) ? 'aria-current="true"' : ''}><span>${esc(g[0])}</span><small>${g[1].filter((x) => watched[x[0]]).length}/${g[1].length}</small></button>`).join('')).join('');
    else tree = $$('#root .section').map((s) => { const ts = $$('.tile:not(.add-tile)', s); return ts.length ? `<h3>${esc($('h2', s).textContent)}</h3>` + ts.map((t) => `<button data-open="${esc($('.tome', t)?.getAttribute('aria-label') || '')}"><span>${esc($('.tile-title', t)?.textContent || '')}</span></button>`).join('') : ''; }).join('');
    const box2 = $('.mp-tree', nav); if (box2.dataset.s !== tree) { const y = box2.dataset.v === view ? box2.scrollTop : 0; box2.innerHTML = tree; box2.dataset.s = tree; box2.dataset.v = view; box2.scrollTop = y; $('[aria-current]', box2)?.scrollIntoView({ block: 'nearest' }); }
    $$('button', main).forEach((b) => b.dataset.n === view ? b.setAttribute('aria-current', 'page') : b.removeAttribute('aria-current')); slide();
  }
  function slide() { const b = $(`.mp-main [data-n=${view}]`, nav), i = $('.mp-main i', nav); if (b?.offsetWidth) { i.style.width = b.offsetWidth + 'px'; i.style.transform = `translate(${b.offsetLeft}px,${b.offsetTop}px)`; } }

  /* ---------- Showing things ---------- */
  const clock = () => `${running ? 'Pause' : 'Start'} ${String(Math.floor(secs / 60)).padStart(2, '0')}:${String(secs % 60).padStart(2, '0')}`;
  setInterval(() => { if (running && page && !D.hidden) { secs++; const c = $('.mp-clock', box); if (c) c.textContent = clock(); } }, 1000);
  function render(anim = true) {
    if (!box) return; const sec = view !== 'library'; D.body.classList.toggle('mp-on-section', sec); box.hidden = !sec; menu(); sky?.shape(view);
    if (!sec) { box.innerHTML = ''; const h = $('#root .home'); if (h) hero(h); return; }
    const y = box.scrollTop; box.innerHTML = `<div class="mp-page ${anim ? 'in' : ''}">${view === 'physics' ? physics() : page?.b ? bookPage() : page?.t ? topicPage(topicOf(page.t)) : madas()}</div>`; box.scrollTop = anim ? 0 : y;
    if (view === 'madas' && page?.b) openBook(); else if (view === 'madas' && page?.t) { const t = topicOf(page.t); drawFeed(t); fillTopic(t); } else seer?.disconnect();
  }
  function show(v, p = null, push = true) {
    view = v; page = p; phys.on = false; running = false; if (p) secs = 0; if (p?.t && p.t !== F.t) Object.assign(F, { t: p.t, l: 0, s: 'all', b: '', mix: 0 });
    const h = v === 'library' ? '' : '#' + v + (p?.t ? '-' + p.t : v === 'physics' ? '-' + phys.t : '');
    if (push && location.hash !== h) history.pushState({ mp: 1 }, '', location.pathname + location.search + h); render();
  }
  function open(id) { const ns = numbers(id), i = ns.findIndex((n) => !marks[`${id}#${n}`]); if (ALL.has(id)) { recent.book = id; save('mp-recent', recent); } show('madas', { b: id, i: Math.max(0, i) }); }
  function route() { const [, v, t] = location.hash.match(/^#(madas|physics)(?:-(\w+))?$/) || []; if (v === 'physics') { if (PHYS.some((x) => x[0] === t)) phys.t = t; show('physics', null, false); } else if (v) show('madas', topicOf(t) ? { t } : null, false); else if (view !== 'library') show('library', null, false); }
  const go = (i) => { if (!page?.b || i < 0 || i >= numbers(page.b).length || i === page.i) return; page.dir = i > page.i ? 1 : -1; page.i = i; saved.has(page.b) ? render(false) : redo(); };
  const redo = (pop) => { const d = D.createElement('div'), y = $('.mp-cells', box).scrollTop; d.innerHTML = side(); $('.mp-side', box).replaceWith(d.firstElementChild); const c = $('.mp-cells', box); c.scrollTop = y; const a = $('[aria-current]', c); if (pop) a.classList.add('pop'); if (a.offsetTop < c.scrollTop + c.offsetTop || a.offsetTop > c.scrollTop + c.offsetTop + c.clientHeight - 44) c.scrollTop = a.offsetTop - c.offsetTop - 90; };
  const mark = (k) => { const q = `${page.b}#${numbers(page.b)[page.i]}`; marks[q] === k ? delete marks[q] : marks[q] = k; save('mp-marks', marks); redo(true); };
  const rest = () => { const r = $('.mp-rest', box), b = $('#mp-restb', box); if (r && !b.disabled) b.textContent = r.classList.toggle('open') ? 'Hide answer' : 'Show answer'; };
  const say = (s) => { note = s; const n = $('#mp-note', box); if (n) n.textContent = s; };
  async function add(files) {
    files = [...files].filter((f) => /\.pdf$/i.test(f.name)); if (!files.length || busy) return; busy = true; let ok = 0, qn = 0; const odd = [], bad = [];
    for (const [i, f] of files.entries()) {
      say(`Reading ${i + 1} of ${files.length}: ${f.name}`); const base = f.name.replace(/\.pdf$/i, '').replace(/ \(\d+\)$/, ''), id = [...ALL.keys()].find((k) => k.endsWith('/' + base));
      if (!id) { if (!/student_version/.test(base)) odd.push(f.name); continue; }
      try { const b = await split(id, title(id), await f.arrayBuffer()); if (b.qs.length) { await keep(b); ok++; qn += b.qs.length; } } catch (e) { bad.push(f.name + (e?.name === 'QuotaExceededError' ? ' (this browser is out of space)' : '')); }
    }
    busy = false; note = `Added ${plural(ok, 'booklet')} with ${plural(qn, 'question')}.${odd.length ? ` Not a Madas booklet I know: ${odd.slice(0, 5).join(', ')}.` : ''}${bad.length ? ` Could not read: ${bad.slice(0, 5).join(', ')}.` : ''}`; if (view === 'madas') render(false);
  }
  async function saveAll() { if (busy) return; busy = true; const ids = [...ALL.keys()].filter((k) => !saved.has(k)); let n = 0, miss = 0; for (const id of ids) { say(`Saving ${++n} of ${ids.length}: ${title(id)}`); try { const b = await fetchBook(id); if (b.qs.length) await keep(b); } catch { miss++; } await new Promise((r) => setTimeout(r, 1000)); } busy = false; note = `Saved. ${plural(saved.size, 'booklet')} split into questions${miss ? `, ${miss} could not be fetched` : ''}.`; if (view === 'madas') render(false); }

  const act = {
    home: () => show('madas'), topic: (v) => show('madas', { t: v }), book: open, paper: open, course: (v) => { course = v; find = ''; save('mp-course', v); render(); },
    go: (v) => go(+v), step: (v) => go(page.i + +v), mark, rest, more: () => { len[page.b] = numbers(page.b).length + 10; save('mp-len', len); redo(); },
    clock: () => { running = !running; $('.mp-clock', box).textContent = clock(); },
    pen: (v, b) => { const on = $('.mp-ink', box)?.classList.toggle('on'); b.classList.toggle('mp-on', on); b.setAttribute('aria-pressed', !!on); $('[data-a=wipe]', box).hidden = !on; },
    wipe: () => { inks[`${page.b}#${numbers(page.b)[page.i]}`].length = 0; $('.mp-ink', box).repaint(); },
    'paper-tone': (v, b) => { page.white = !page.white; $('.mp-card', box).classList.toggle('dark', !page.white); b.textContent = page.white ? 'Dark page' : 'White page'; $('.mp-ink', box)?.repaint(); },
    pick: () => picker.click(), folder: () => folder.click(), saveall: saveAll,
    ans: (v, b) => { const o = $('.mp-rest', b.closest('.mp-item'))?.classList.toggle('open'); b.textContent = o ? 'Hide answer' : 'Show answer'; },
    big: (v, b) => b.classList.toggle('big'),
    fmark: (v, b) => { const a = b.closest('.mp-item'), k = feed[a.dataset.i].key; marks[k] === v ? delete marks[k] : marks[k] = v; save('mp-marks', marks); a.className = 'mp-item ' + (marks[k] || ''); $$('[data-a=fmark]', a).forEach((x) => { const on = marks[k] === x.dataset.v; x.classList.toggle('mp-on', on); x.setAttribute('aria-pressed', on); }); },
    mix: (v, b) => { F.mix = F.mix ? 0 : 1 + Math.floor(Math.random() * 1e6); b.textContent = F.mix ? 'Booklet order' : 'Shuffle'; drawFeed(topicOf(page.t)); },
    ptopic: (v) => { phys = { t: v, v: null, on: false }; save('mp-phys', v); show('physics'); },
    video: (v) => { phys.v = v; phys.on = true; if (!/^PL/.test(v)) { recent.video = v; save('mp-recent', recent); } render(false); if (innerWidth <= 1080) $('.mp-screen', box).scrollIntoView({ block: 'center', behavior: 'smooth' }); },
    play: () => { phys.on = true; phys.v ||= flat(phys.t)[0][0]; recent.video = phys.v; save('mp-recent', recent); render(false); },
    seen: (v, b) => { watched[v] ? delete watched[v] : watched[v] = 1; save('mp-watched', watched); b.setAttribute('aria-pressed', !!watched[v]); const l = flat(phys.t); $('#mp-seen', box).textContent = `${l.filter((x) => watched[x[0]]).length} of ${l.length} ${PHYS.find((x) => x[0] === phys.t)[1]} videos watched. Lessons follow the Edexcel topic order.`; menu(); },
    unvideo: () => { mine[phys.t] = mine[phys.t].filter((x) => (x.v || x.p) !== phys.v); save('mp-videos', mine); phys.v = null; phys.on = false; render(false); },
  };

  // Opens Margin's own exam section, on the A level papers or on TMUA.
  function exam(which) { show('library'); $('#root .exam-tab')?.click(); let n = 0; const t = setInterval(() => { const b = $$('#root .qual-switch button').find((x) => /tmua/i.test(x.textContent) === (which === 'tmua')); if (b || n++ > 60) clearInterval(t); if (b && b.getAttribute('aria-checked') !== 'true') b.click(); }, 50); }
  function watch() {
    const home = $('#root .home'), atHome = !!home && !$('#root .reader, #root .exam'); if (home && !$('#mp-hero', home) && T.length) hero(home);
    if (nav.hidden === atHome) { nav.hidden = !atHome; sky?.run(atHome); if (!atHome && view !== 'library') show('library', null, false); }
    if (atHome && view === 'library') menu();
  }
  addEventListener('keydown', (e) => {
    if (view === 'library' || !box) return; if (/INPUT|SELECT|TEXTAREA/.test(e.target.tagName)) { e.stopImmediatePropagation(); return; } if (e.metaKey || e.ctrlKey || e.altKey) return;
    e.stopImmediatePropagation(); // Margin's own shortcuts stay quiet while a section is open
    if (e.key === 'Escape') { page?.b && ALL.get(page.b) ? show('madas', { t: ALL.get(page.b).t[0] }) : page ? show('madas') : show('library'); return; } if (!page?.b) return;
    if (e.key === 'ArrowRight') go(page.i + 1); else if (e.key === 'ArrowLeft') go(page.i - 1); else if (e.key === ' ' && e.target.tagName !== 'BUTTON') { e.preventDefault(); rest(); } else if ('123'.includes(e.key)) mark(['right', 'wrong', 'again'][e.key - 1]);
  }, true);
  for (const n of ['dragenter', 'dragover', 'dragleave', 'drop']) addEventListener(n, (e) => { if (view === 'library') return; e.preventDefault(); e.stopImmediatePropagation(); if (n === 'drop' && view === 'madas') { if (page) show('madas'); add(e.dataTransfer.files); } }, true);
  const input = (id, dir) => { const i = Object.assign(D.createElement('input'), { type: 'file', multiple: true, hidden: true, id }); dir ? i.setAttribute('webkitdirectory', '') : i.accept = '.pdf,application/pdf'; i.onchange = () => { const f = [...i.files]; i.value = ''; add(f); }; return i; };
  const picker = input('mp-picker'), folder = input('mp-folder', true);

  async function start() {
    await Promise.all([script('data.js'), script('sky.js')]); ({ topics: T, papers: PAPERS, physics: PHYS } = window.MARGIN_DATA); for (const t of T) for (const b of t[4]) ALL.set(b[1], { t, b });
    if (!PHYS.some((x) => x[0] === phys.t)) phys.t = 'mech';
    nav = D.createElement('nav'); nav.id = 'mp-nav'; nav.hidden = true; nav.setAttribute('aria-label', 'Sections'); nav.innerHTML = '<strong>Margin</strong><div class="mp-main"></div><div class="mp-tree"></div>';
    nav.onclick = (e) => { const b = e.target.closest('button'), d = b?.dataset; if (!b) return; if (d.n === 'exam' || d.n === 'tmua') exam(d.n); else if (d.n) show(d.n); else if (d.set) $('#mp-set-' + d.set, box)?.scrollIntoView({ behavior: 'smooth' }); else if (d.topic) show('madas', { t: d.topic }); else if (d.les) { const [t, v] = d.les.split('|'); phys = { t, v, on: false }; save('mp-phys', t); show('physics'); } else if (d.open) $$('#root .tome').find((x) => x.getAttribute('aria-label') === d.open)?.click(); };
    box = D.createElement('div'); box.id = 'mp-view'; box.hidden = true;
    box.addEventListener('click', (e) => { const b = e.target.closest('[data-a]'); if (b) act[b.dataset.a](b.dataset.v, b); });
    box.addEventListener('input', (e) => { if (e.target.id === 'mp-find') { find = e.target.value; $('#mp-list', box).innerHTML = topicsHtml(); } });
    box.addEventListener('change', (e) => { const k = e.target.id.match(/^mp-f-(\w)$/)?.[1]; if (k) { F[k] = k === 'l' ? +e.target.value : e.target.value; drawFeed(topicOf(page.t)); } });
    box.addEventListener('submit', (e) => { e.preventDefault(); const u = $('#mp-url', box).value.trim(), v = u.match(/(?:v=|youtu\.be\/|embed\/|shorts\/|live\/)([\w-]{11})/)?.[1], p = u.match(/[?&]list=([\w-]{12,})/)?.[1], err = $('#mp-err', box);
      if (!/youtu\.?be/.test(u) || !(v || p)) { err.textContent = "That isn't a YouTube video or playlist link."; return; } if (flat(phys.t).some((x) => x[0] === (v || p))) { err.textContent = 'That one is already in the list.'; return; }
      (mine[phys.t] ||= []).push({ ...(v ? { v } : { p }), t: $('#mp-name', box).value.trim() || (v ? 'My video' : 'My playlist') }); save('mp-videos', mine); phys.v = v || p; phys.on = false; render(false); });
    D.body.append(box, nav, picker, folder); sky = window.MarginSky();
    try { for (const b of await tx('readonly', (s) => s.getAll())) if (b.qs) saved.set(b.id, b); } catch { note = "This browser is blocking storage, so saved booklets won't be remembered."; }
    new MutationObserver(watch).observe($('#root') || D.body, { childList: true, subtree: true }); watch(); render();
    addEventListener('resize', slide); addEventListener('popstate', route); addEventListener('hashchange', route); if (/^#(madas|physics)/.test(location.hash)) route();
  }
  D.readyState === 'loading' ? addEventListener('DOMContentLoaded', start) : start();
})();
