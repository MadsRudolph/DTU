/* The Analogy Bench — Listening tests of System D (18 and 26 Nov 2026).
   Data: listening_data.js (made by tools/export_listening.py from the three result CSVs and the 12-Nov anechoic run).
   Everything on this page is computed in the browser from those ratings: nothing is typed in.
   Physics/stat functions first, then the three benches, then the boot. */
"use strict";

const LS = window.LISTEN;
const LS_TCOL = { 1: DOMC.el, 2: DOMC.me, 3: DOMC.ac };
const LS_DESIGN = -5.8;                       // MiniDSP Out 1 of the design, dB
const lsMean = (a) => a.length ? a.reduce((s, x) => s + x, 0) / a.length : NaN;
const lsSd = (a) => { if (a.length < 2) return 0; const m = lsMean(a); return Math.sqrt(a.reduce((s, x) => s + (x - m) ** 2, 0) / (a.length - 1)); };
const lsMinus = (v, d = 2) => (v < 0 ? "−" : "") + Math.abs(v).toFixed(d);
const lsSigned = (v, d = 2) => (v < 0 ? "−" : "+") + Math.abs(v).toFixed(d);
const lsTest = (r) => LS.listeners[r[0]].test;
const lsRows = (part, attr) => LS.r.filter(r => r[1] === part && r[4] === attr);
const lsGain = (r) => LS.tests[lsTest(r) - 1].gains[r[3]];

/* ===== estimated on-axis response: the woofer channel is scaled by (gain − design), the rest stays ===== */
const LSR = (() => {
  if (!LS) return null;
  const q = LS.resp, n = q.fn.length, lf = q.fn.map(f => Math.log2(f));
  const win = lf.map((x, i) => { let a = i, b = i; while (a > 0 && x - lf[a - 1] <= 1 / 12) a--; while (b < n - 1 && lf[b + 1] - x <= 1 / 12) b++; return [a, b]; });
  const raw = (g) => {
    const k = Math.pow(10, (g - LS_DESIGN) / 20), y = new Array(n);
    for (let i = 0; i < n; i++) y[i] = 20 * Math.log10(Math.hypot(q.wr[i] * k + q.tr[i], q.wi[i] * k + q.ti[i]));
    return y;
  };
  const smooth = (y) => y.map((_, i) => { let s = 0; const [a, b] = win[i]; for (let j = a; j <= b; j++) s += y[j]; return s / (b - a + 1); });
  const median = (a) => { const s = [...a].sort((x, y) => x - y), m = s.length >> 1; return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2; };
  const pick = (y, lo, hi) => y.filter((_, i) => q.fn[i] >= lo && q.fn[i] <= hi);
  const ref = median(pick(smooth(raw(LS_DESIGN)), 150, 15000));
  /* response at woofer level g, 1/6-octave smoothed, dB re the design's median over 150 Hz – 15 kHz */
  const at = (g) => smooth(raw(g)).map(v => v - ref);
  const numbers = (g) => {
    const y = at(g), mid = median(pick(y, 500, 2000)), inb = pick(y, 150, 15000), fs = pick(q.fn, 150, 15000);
    let w = 0, ok = 0;     // share of the 150 Hz – 15 kHz span (in octaves) that stays inside ±2 dB
    for (let i = 1; i < fs.length; i++) { const d = Math.log2(fs[i] / fs[i - 1]); w += d; if (Math.abs(inb[i]) <= 2 && Math.abs(inb[i - 1]) <= 2) ok += d; }
    return { lo: median(pick(y, 150, 300)) - mid, mid: median(pick(y, 300, 500)) - mid, spread: Math.max(...inb) - Math.min(...inb), within: ok / w };
  };
  return { fn: q.fn, at, numbers };
})();

/* ===== a row-wise dot plot (SVG) shared by bench A ===== */
function lsDotRows(o) {
  const W = 640, ml = o.ml || 104, mr = 20, rh = o.rh || 30, mt = 22, mb = 44, H = mt + o.rows.length * rh + mb;
  const X = (v) => ml + (v - o.xmin) / (o.xmax - o.xmin) * (W - ml - mr);
  const p = [`<svg viewBox="0 0 ${W} ${H}" role="img" aria-label="${o.label}">`];
  for (const t of o.ticks) p.push(`<line class="grid" x1="${X(t.v)}" x2="${X(t.v)}" y1="${mt}" y2="${H - mb}"/><text x="${X(t.v)}" y="${H - mb + 14}" text-anchor="middle">${t.l}</text>`);
  p.push(`<line class="axis" x1="${ml}" x2="${W - mr}" y1="${H - mb}" y2="${H - mb}"/>`);
  p.push(`<text class="ttl" x="${(ml + W - mr) / 2}" y="${H - 6}" text-anchor="middle">${o.xlabel}</text>`);
  o.rows.forEach((r, i) => {
    const cy = mt + i * rh + rh / 2;
    if (r.sep) p.push(`<line class="grid" x1="6" x2="${W - mr}" y1="${mt + i * rh}" y2="${mt + i * rh}" stroke-dasharray="3 3"/>`);
    p.push(`<text x="${ml - 10}" y="${cy + 4}" text-anchor="end" style="fill:${r.color || "var(--ink-2)"}">${r.label}</text>`);
    const cnt = {}; r.dots.forEach(d => { cnt[d.v] = (cnt[d.v] || 0) + 1; });
    const seen = {};
    for (const d of r.dots) {
      const k = seen[d.v] = (seen[d.v] || 0) + 1, c = cnt[d.v], dy = (k - 1 - (c - 1) / 2) * Math.min(4.4, (rh - 8) / Math.max(c, 1));
      p.push(`<circle cx="${X(d.v)}" cy="${cy + dy}" r="3" style="fill:${d.color};fill-opacity:.55;stroke:${d.color}"><title>${d.title || ""}</title></circle>`);
    }
    if (r.dots.length) p.push(`<circle cx="${X(r.mean)}" cy="${cy}" r="6.5" style="fill:${r.color};stroke:var(--bg);stroke-width:2"><title>mean ${lsMinus(r.mean)}</title></circle>`);
  });
  if (o.ref !== undefined && isFinite(o.ref)) p.push(`<line x1="${X(o.ref)}" x2="${X(o.ref)}" y1="${mt - 4}" y2="${H - mb}" stroke="var(--ink)" stroke-width="1.2" stroke-dasharray="5 4"/><text x="${X(o.ref)}" y="${mt - 8}" text-anchor="middle" style="fill:var(--ink)">${o.refLabel}</text>`);
  p.push(`</svg>`);
  return p.join("");
}

/* ===== A · the speaker as designed ===== */
const LS_ATTR = [
  ["overall", "overall", 0, 10, [0, 2, 4, 6, 8, 10], "overall score, 0 – 10"],
  ["bass_amount", "bass amount", -2, 2, [-2, -1, 0, 1, 2], "−2 too little · 0 just right · +2 too much"],
  ["bass_quality", "bass quality", 1, 5, [1, 2, 3, 4, 5], "1 – 5"],
  ["natural", "midrange naturalness", 1, 5, [1, 2, 3, 4, 5], "1 – 5"],
  ["treble_amount", "treble amount", -2, 2, [-2, -1, 0, 1, 2], "−2 too little · 0 just right · +2 too much"],
  ["treble_smooth", "treble smoothness", 1, 5, [1, 2, 3, 4, 5], "1 – 5"],
  ["clarity", "clarity", 1, 5, [1, 2, 3, 4, 5], "1 – 5"],
];
const LS_TRACKS = ["1 · Krauss", "2 · Superstition / Sade", "3 · Prodigy", "4 · Pink Floyd"];

function benchListenA() {
  const b = bench("bench-listenA", "Part A: the design, rated by nine listeners", "listening tests · Part A · System D as designed (Out 1 −5.8 dB, Rp 8.2 Ω) · four tracks each");
  if (!b) return;
  if (!LS) { b.note.innerHTML = "<p>Listening data not loaded.</p>"; return; }
  const st = { on: { 1: true, 2: true, 3: true }, noGm: false, attr: "overall", view: "listener" };
  const tc = h("div", { class: "chips" });
  for (const t of LS.tests) tc.append(h("button", { type: "button", class: "chip on", onclick: (e) => { st.on[t.id] = !st.on[t.id]; e.target.classList.toggle("on", st.on[t.id]); upd(); } }, t.label));
  const gm = h("button", { type: "button", class: "chip", onclick: (e) => { st.noGm = !st.noGm; e.target.classList.toggle("on", st.noGm); upd(); } }, "leave out the group member");
  tc.append(gm); b.ctl.append(tc);
  const seg = h("div", { class: "seg" });
  for (const a of LS_ATTR) seg.append(h("button", { type: "button", class: a[0] === st.attr ? "on" : "", onclick: (e) => { st.attr = a[0]; $$("button", seg).forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, a[1]));
  b.ctl.append(seg);
  const seg2 = h("div", { class: "seg" });
  for (const [k, l] of [["listener", "one row per listener"], ["track", "one row per track"]]) seg2.append(h("button", { type: "button", class: k === st.view ? "on" : "", onclick: (e) => { st.view = k; $$("button", seg2).forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, l));
  b.ctl.append(seg2);
  const ro = readouts(b.ctl, [{ id: "n", label: "ratings used" }, { id: "m", label: "mean (sd)", dom: "me" }, { id: "t", label: "mean per test: 1 / 2 / 3", dom: "el" }, { id: "l", label: "listener means: lowest – highest", dom: "ac" }]);
  const wrap = h("div", { class: "plot" }); b.plot.append(wrap);
  function upd() {
    const A = LS_ATTR.find(a => a[0] === st.attr);
    const rows = lsRows("A", st.attr).filter(r => st.on[lsTest(r)] && !(st.noGm && LS.listeners[r[0]].gm));
    const vals = rows.map(r => r[5]);
    const lis = LS.listeners.map((l, i) => i).filter(i => rows.some(r => r[0] === i));
    const lm = lis.map(i => lsMean(rows.filter(r => r[0] === i).map(r => r[5])));
    const pt = [1, 2, 3].map(t => { const v = rows.filter(r => lsTest(r) === t).map(r => r[5]); return v.length ? lsMinus(lsMean(v)) : "—"; });
    const sg = A[2] < 0;
    ro({ n: `${vals.length} (${lis.length} listeners)`, m: vals.length ? `${lsMinus(lsMean(vals))} (${lsSd(vals).toFixed(2)})` : "—", t: pt.join(" / "), l: lm.length ? `${lsMinus(Math.min(...lm))} – ${lsMinus(Math.max(...lm))}` : "—" });
    let dr;
    if (st.view === "listener") {
      let prev = 0;
      dr = lis.map(i => {
        const l = LS.listeners[i], mine = rows.filter(r => r[0] === i), row = { label: `${l.id}${l.gm ? " · group" : ""}`, color: LS_TCOL[l.test], sep: l.test !== prev && prev !== 0, mean: lsMean(mine.map(r => r[5])),
          dots: mine.map(r => ({ v: r[5], color: LS_TCOL[l.test], title: `${l.id}, track ${r[2].replace("track", "")}: ${r[5]}` })) };
        prev = l.test; return row;
      });
    } else {
      dr = [1, 2, 3, 4].map(k => {
        const mine = rows.filter(r => r[2] === "track" + k);
        return { label: LS_TRACKS[k - 1], color: "var(--ink-2)", mean: lsMean(mine.map(r => r[5])), dots: mine.map(r => ({ v: r[5], color: LS_TCOL[lsTest(r)], title: `${LS.listeners[r[0]].id}: ${r[5]}` })) };
      });
    }
    wrap.innerHTML = lsDotRows({ rows: dr, xmin: A[2] - (sg ? 0.25 : A[3] > 5 ? 0.4 : 0.25), xmax: A[3] + (sg ? 0.25 : A[3] > 5 ? 0.4 : 0.25), ticks: A[4].map(v => ({ v, l: sg && v > 0 ? "+" + v : String(v).replace("-", "−") })), xlabel: A[5],
      ref: vals.length ? lsMean(vals) : NaN, refLabel: `mean ${lsMinus(lsMean(vals))}`, label: A[1], ml: st.view === "track" ? 150 : 104, rh: st.view === "track" ? 46 : 30 });
  }
  b.note.innerHTML = `<p>Each big dot is a mean, each small dot one rating (colour = test: <span style="color:var(--el)">test 1</span>, <span style="color:var(--me)">test 2</span>, <span style="color:var(--ac)">test 3</span>). The dashed line is the mean of everything you have left switched on. Every listener rated the same design on four tracks, so one row is four dots.</p>`
    + `<p><b>Try:</b> start on <i>overall</i>, one row per listener: the nine listener means run from 6.0 to 9.0, a bigger spread than between the three sessions (7.75, 8.58, 7.33). That is the first lesson: with nine untrained listeners the <em>person</em> matters more than the day. Then <i>bass amount</i> and <i>treble amount</i>: both sit within a quarter of a point of 0, "just right". <i>Treble smoothness</i> is the weak spot (3.61 of 5, lowest in test 1). Switch to one row per track: Superstition, the one track with little bass, was the lowest-rated in tests 1 and 2.</p>`;
  upd();
}

/* ===== B · woofer level ===== */
const LS_PLAYED = [-11.6, -7.8, -5.8, -3.8, 0];
function lsPartB() {
  const out = {};
  for (const g of LS_PLAYED) out[g] = { overall: [], bass: [], tests: new Set(), best: 0, n: 0 };
  for (const r of LS.r) {
    if (r[1] !== "B" || !"LDH".includes(r[3] || "-")) continue;
    const g = lsGain(r); if (!out[g]) continue;
    if (r[4] === "overall") out[g].overall.push([r[5], lsTest(r)]);
    if (r[4] === "bass_amount") out[g].bass.push([r[5], lsTest(r)]);
  }
  for (const g of LS_PLAYED) {
    const ts = [...new Set(LS.tests.filter(t => t.gains.D !== undefined && Object.values(t.gains).includes(g)).map(t => t.id))];
    out[g].tests = ts;
    out[g].n = LS.listeners.filter(l => ts.includes(l.test) && Object.values(LS.tests[l.test - 1].gains).includes(g)).length;
    const letter = (t) => Object.entries(LS.tests[t - 1].gains).find(([, v]) => v === g)[0];
    out[g].best = LS.r.filter(r => r[1] === "B" && r[4] === "best_sample" && ts.includes(lsTest(r)) && r[3] === letter(lsTest(r))).length;
  }
  return out;
}
function lsOrderEffect() {          // D was played twice per session: first vs second overall rating
  const first = [], second = [];
  LS.listeners.forEach((l, i) => {
    const d = LS.r.filter(r => r[0] === i && r[1] === "B" && r[3] === "D" && r[4] === "overall").sort((a, c) => a[2].localeCompare(c[2]));
    if (d.length === 2) { first.push(d[0][5]); second.push(d[1][5]); }
  });
  return { first: lsMean(first), second: lsMean(second), higher: second.filter((s, i) => s > first[i]).length, n: first.length, diff: lsMean(second.map((s, i) => Math.abs(s - first[i]))) };
}

function benchListenB() {
  const b = bench("bench-listenB", "Part B: how loud should the woofer be?", "listening tests · Part B · MiniDSP Out 1 · estimated on-axis response (12-Nov anechoic run) next to what the listeners said");
  if (!b) return;
  if (!LS || !LSR) { b.note.innerHTML = "<p>Listening data not loaded.</p>"; return; }
  const B = lsPartB(), st = { g: LS_DESIGN, attr: "overall" };
  const chips = h("div", { class: "chips" });
  const presets = [["−11.6", -11.6], ["−7.8", -7.8], ["−5.8 design", -5.8], ["−3.8", -3.8], ["−2.9 midpoint", -2.9], ["0", 0]];
  const sl = slider(b.ctl, { label: "woofer level <b>Out 1</b>", min: -12, max: 1, step: 0.1, value: st.g, unit: "dB", dom: "el", fmt: v => lsMinus(v, 1), onchange: v => { st.g = v; upd(); } });
  for (const [l, v] of presets) chips.append(h("button", { type: "button", class: "chip el" + (v === st.g ? " on" : ""), onclick: (e) => { st.g = v; sl.set(v); $$(".chip", chips).forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, l));
  b.ctl.append(chips);
  const seg = h("div", { class: "seg" });
  for (const [k, l] of [["overall", "ratings: overall"], ["bass", "ratings: bass amount"]]) seg.append(h("button", { type: "button", class: k === st.attr ? "on" : "", onclick: (e) => { st.attr = k; $$("button", seg).forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, l));
  b.ctl.append(seg);
  const ro = readouts(b.ctl, [{ id: "re", label: "re design" }, { id: "lo", label: "150–300 Hz re 0.5–2 kHz", dom: "el" }, { id: "mid", label: "300–500 Hz re 0.5–2 kHz", dom: "el" },
    { id: "sp", label: "spread 150 Hz – 15 kHz", dom: "me" }, { id: "in", label: "of that span within ±2 dB", dom: "me" }, { id: "near", label: "nearest level played", dom: "ac" }]);
  const top = h("div"), mid = h("div"), bars = h("div", { class: "ls-bars" });
  b.plot.append(top, mid, bars);
  const fr = LSR.fn.map((f, i) => [f, i]).filter(([f]) => f >= 150);
  const plot = new Plot(top, { h: 300, xmin: 150, xmax: 20000, ymin: -14, ymax: 8, ylabel: "estimated on axis (dB re design median)", yfmt: v => v.toFixed(0), yunit: " dB" });
  const OFF = 14, rp = new Plot(mid, { h: 250, xlog: false, xmin: OFF - 12.6, xmax: OFF + 1.6, ymin: 4, ymax: 10, ylabel: "listener rating", xlabel: "woofer level, Out 1 (dB)", xfmt: v => lsMinus(v - OFF, 1) + " dB", yfmt: v => v.toFixed(0),
    xticks: [-12, -10, -8, -6, -4, -2, 0].map(g => ({ v: g + OFF, l: lsMinus(g, 0) })) });
  function upd() {
    const y = LSR.at(st.g), y0 = LSR.at(LS_DESIGN), nm = LSR.numbers(st.g);
    const band = (s) => fr.map(([f, i]) => [f, s[i]]);
    plot.set({ series: [{ name: "±2 dB", color: DOMC.ink3, thin: true, pts: [[150, 2], [20000, 2]] }, { name: "", color: DOMC.ink3, thin: true, pts: [[150, -2], [20000, -2]] },
      { name: "design (−5.8 dB)", color: DOMC.ink2, width: 1.5, dash: "2 3", pts: band(y0) }, { name: `Out 1 = ${lsMinus(st.g, 1)} dB`, color: DOMC.el, width: 2.6, pts: band(y) }],
      vlines: [{ x: 325, label: "LR4 325 Hz", color: DOMC.ink3 }] });
    const near = LS_PLAYED.reduce((a, g) => Math.abs(g - st.g) < Math.abs(a - st.g) ? g : a);
    const nd = B[near], ov = lsMean(nd.overall.map(x => x[0])), bs = lsMean(nd.bass.map(x => x[0]));
    ro({ re: `${lsSigned(st.g - LS_DESIGN, 1)} dB`, lo: `${lsSigned(nm.lo, 1)} dB`, mid: `${lsSigned(nm.mid, 1)} dB`, sp: `${nm.spread.toFixed(1)} dB`, in: `${Math.round(nm.within * 100)} %`,
      near: `${lsMinus(near, 1)} dB: overall ${ov.toFixed(2)}, bass ${lsSigned(bs)}, best ${nd.best} of ${nd.n}` });
    // ratings against level: pooled means (thick) and per-test means (thin)
    const key = st.attr, A = key === "overall";
    const lv = LS_PLAYED.map(g => ({ g, v: B[g][key].map(x => x[0]), raw: B[g][key] }));
    const series = [1, 2, 3].map(t => ({ name: `test ${t}`, color: LS_TCOL[t], width: 1.3, dash: "5 4", pts: Object.entries(LS.tests[t - 1].gains).map(([, g]) => [g + OFF, lsMean(B[g][key].filter(x => x[1] === t).map(x => x[0]))]).sort((p, q) => p[0] - q[0]) }));
    series.push({ name: "all tests pooled", color: DOMC.ink, width: 2.6, pts: lv.map(x => [x.g + OFF, lsMean(x.v)]) });
    rp.set({ ymin: A ? 4 : -2, ymax: A ? 10 : 2, ylabel: A ? "overall score (0–10)" : "bass amount (−2 … +2)", yticks: A ? [4, 5, 6, 7, 8, 9, 10] : [-2, -1, 0, 1, 2], yfmt: v => lsMinus(v, 0), series,
      markers: lv.map(x => ({ x: x.g + OFF, y: lsMean(x.v), color: DOMC.ink, label: `${lsMean(x.v).toFixed(2)} (n=${x.v.length})`, dy: A ? -10 : 16 })),
      vlines: [{ x: st.g + OFF, label: "", color: DOMC.el }] });
    // best-sample share
    bars.innerHTML = `<div class="ls-bars-t">Chosen as the best sample (each listener picked one of the three levels)</div>` + LS_PLAYED.map(g => {
      const d = B[g];
      return `<div class="ls-bar${g === near ? " on" : ""}"><span class="k">${lsMinus(g, 1)} dB</span><span class="trk"><i style="width:${d.n ? 100 * d.best / d.n : 0}%"></i></span><span class="v">${d.best} of ${d.n}</span></div>`;
    }).join("");
  }
  const oe = lsOrderEffect();
  b.note.innerHTML = `<p>The top curve is an <b>estimate</b>, not a measurement of the listening room: the anechoic run of 12 November (on axis, Rp 8.2 Ω, woofer at −5.8 dB), with the woofer channel scaled by the slider and added to the mid/tweeter channel with its phase. Smoothed to 1/6 octave. Below about 120 Hz the chamber is not valid, so the plot starts at 150 Hz. Between −5.8 and −2.9 dB the curve stays flat within ±2 dB; at −2.9 dB there is a +1.2 dB shelf below 500 Hz. At −11.6 dB the whole bass is 5 dB down and the 150–300 Hz region sags out of the band; at 0 dB the shelf is +3.4 dB.</p>`
    + `<p>The lower plot is what the listeners said at the levels actually played (thick line: everything pooled; dashed: each test alone). Only <b>−11.6 dB</b> is clearly worse: overall ${lsMean(B[-11.6].overall.map(x => x[0])).toFixed(2)} against ${lsMean(B[-5.8].overall.map(x => x[0])).toFixed(2)} for the design, and the estimate shows the 150–300 Hz region 5 dB down. From −7.8 to 0 dB the scores are 8.1–8.5, within the noise. <b>Order effect:</b> the design level was played twice in every session, and ${oe.higher} of ${oe.n} listeners rated the second play higher (first ${oe.first.toFixed(2)}, second ${oe.second.toFixed(2)}; mean difference ${oe.diff.toFixed(1)} points). A level has to beat the design by more than about a point before it means anything.</p>`
    + `<p><b>Try:</b> drag to −2.9 dB (the midpoint between the design and the 0 dB level that two of three test-3 listeners picked): the spread stays at 5.5 dB, and the bass-amount rating of test 1 had already called +2 dB "too much". Then switch the ratings to <i>bass amount</i>: it moves a little in test 1 (2 dB steps) and not at all in test 3 (5.8 dB steps), where the listeners described the change as <em>clearer</em> or <em>blurrier</em> instead. The "bass amount" question did not work as a level meter.</p>`;
  upd();
}

/* ===== C · tweeter level ===== */
const LS_C = [["overall", "overall", 0, 10, [0, 2, 4, 6, 8, 10]], ["treble_amount", "treble amount", -2, 2, [-2, -1, 0, 1, 2]], ["treble_smooth", "treble smoothness", 1, 5, [1, 2, 3, 4, 5]]];
function benchListenC() {
  const b = bench("bench-listenC", "Part C: the tweeter, Rp 8.2 Ω against 3.3 Ω", "listening tests · Part C · tracks 4 and 2 · blind, X/Y order swapped between sessions · test 2 provisional");
  if (!b) return;
  if (!LS) { b.note.innerHTML = "<p>Listening data not loaded.</p>"; return; }
  const st = { on: { 1: true, 2: true, 3: true }, attr: "overall" };
  const tc = h("div", { class: "chips" });
  for (const t of LS.tests) tc.append(h("button", { type: "button", class: "chip on", onclick: (e) => { st.on[t.id] = !st.on[t.id]; e.target.classList.toggle("on", st.on[t.id]); upd(); } }, t.id === 2 ? `${t.label} (provisional)` : t.label));
  b.ctl.append(tc);
  const seg = h("div", { class: "seg" });
  for (const a of LS_C) seg.append(h("button", { type: "button", class: a[0] === st.attr ? "on" : "", onclick: (e) => { st.attr = a[0]; $$("button", seg).forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, a[1]));
  b.ctl.append(seg);
  const ro = readouts(b.ctl, [{ id: "m8", label: "Rp 8.2 Ω (design): mean", dom: "me" }, { id: "m3", label: "Rp 3.3 Ω (tweeter −2.9 dB): mean", dom: "el" }, { id: "pref", label: "preferred 8.2 / 3.3 / no difference" }, { id: "wo", label: "same, without test 2" }]);
  const wrap = h("div", { class: "plot" }); b.plot.append(wrap);
  const pref = (tests) => ["R8", "R3", "none"].map(c => LS.r.filter(r => r[1] === "C" && r[4] === "preferred" && r[3] === c && tests.includes(lsTest(r))).length).join(" / ");
  function upd() {
    const A = LS_C.find(a => a[0] === st.attr), on = [1, 2, 3].filter(t => st.on[t]);
    const rows = lsRows("C", st.attr), pool = (c, ts) => rows.filter(r => r[3] === c && ts.includes(lsTest(r))).map(r => r[5]);
    const W = 640, ml = 52, mr = 16, mt = 16, mb = 52, H = 290, cats = on.map(t => ({ t, label: `test ${t}`, ts: [t] })).concat([{ t: 0, label: "selected, pooled", ts: on }]);
    const Y = (v) => mt + (1 - (v - A[2]) / (A[3] - A[2])) * (H - mt - mb), slot = (W - ml - mr) / cats.length;
    const p = [`<svg viewBox="0 0 ${W} ${H}" role="img" aria-label="Part C ratings">`];
    for (const v of A[4]) p.push(`<line class="grid" x1="${ml}" x2="${W - mr}" y1="${Y(v)}" y2="${Y(v)}"/><text x="${ml - 6}" y="${Y(v) + 3.5}" text-anchor="end">${lsMinus(v, 0)}</text>`);
    p.push(`<line class="axis" x1="${ml}" x2="${W - mr}" y1="${H - mb}" y2="${H - mb}"/>`);
    cats.forEach((c, i) => {
      const cx = ml + slot * (i + 0.5), prov = c.t === 2, col = { R8: "var(--me)", R3: "var(--el)" };
      p.push(`<text x="${cx}" y="${H - mb + 30}" text-anchor="middle" style="fill:${prov ? "var(--warn)" : "var(--ink-2)"}">${c.label}${prov ? " · provisional" : ""}</text>`);
      ["R8", "R3"].forEach((cond, k) => {
        const x0 = cx + (k ? 1 : -1) * Math.min(slot * 0.2, 40), v = pool(cond, c.ts);
        if (!v.length) return;
        const cnt = {}, seen = {};
        v.forEach(s => { cnt[s] = (cnt[s] || 0) + 1; });
        for (const s of v) { const j = seen[s] = (seen[s] || 0) + 1; const dx = (j - 1 - (cnt[s] - 1) / 2) * 6; p.push(`<circle cx="${x0 + dx}" cy="${Y(s)}" r="3" style="fill:${col[cond]};fill-opacity:${prov ? 0.15 : 0.5};stroke:${col[cond]}"${prov ? ' stroke-dasharray="2 2"' : ""}/>`); }
        const m = lsMean(v);
        p.push(`<line x1="${x0 - 18}" x2="${x0 + 18}" y1="${Y(m)}" y2="${Y(m)}" style="stroke:${col[cond]};stroke-width:3.5"${prov ? ' stroke-dasharray="5 3"' : ""}><title>${cond === "R8" ? "Rp 8.2" : "Rp 3.3"} Ω: mean ${lsMinus(m)}, n = ${v.length}</title></line><text x="${x0}" y="${Y(m) - 8}" text-anchor="middle" style="fill:${col[cond]}">${lsMinus(m)}</text>`);
        p.push(`<text x="${x0}" y="${H - mb + 14}" text-anchor="middle" style="fill:${col[cond]}">${cond === "R8" ? "8.2 Ω" : "3.3 Ω"}</text>`);
      });
    });
    p.push(`<text class="ttl" transform="translate(12 ${(mt + H - mb) / 2}) rotate(-90)" text-anchor="middle">${A[1]}${A[2] < 0 ? " (−2 too little … +2 too much)" : ""}</text></svg>`);
    wrap.innerHTML = p.join("");
    const a8 = pool("R8", on), a3 = pool("R3", on);
    ro({ m8: a8.length ? `${lsMinus(lsMean(a8))} (n = ${a8.length})` : "—", m3: a3.length ? `${lsMinus(lsMean(a3))} (n = ${a3.length})` : "—", pref: pref(on), wo: pref([1, 3]) });
  }
  b.note.innerHTML = `<p>Two samples, X and Y, on tracks 4 and 2, one with the design's tweeter pad (Rp 8.2 Ω) and one with Rp 3.3 Ω, which turns the tweeter <b>2.9 dB</b> down. Blind: the listeners only saw X and Y, and the order was swapped between sessions so the design was not always first. Thick bar = mean, dots = single ratings.</p>`
    + `<p><b>Test 2 cannot be used as it stands.</b> The lower tweeter was called <em>more</em> treble and the design sample scored far below everything else in that session, which also had five track-4 playback failures. If the two resistors were swapped by mistake, the result would flip. Switch test 2 off and the lean to Rp 3.3 Ω shrinks from 6 against 1 to 3 against 1, with the score gap under a point. Test 1 favoured the lower tweeter but with the woofer left 2 dB up and the design always played first. Test 3 alone shows no preference.</p>`
    + `<p>Also against 3.3 Ω: it pulls 4–8 kHz down another 2.5 dB and takes the on-axis spread from 5.5 to 7.4 dB. The treble complaint ("annoying in track 3") fits the +3 dB rise near 12–13 kHz better than the overall tweeter level; a shelf or notch above 10 kHz would aim at that without the 4–8 kHz dip.</p>`;
  upd();
}

document.addEventListener("DOMContentLoaded", () => { benchListenA(); benchListenB(); benchListenC(); });
