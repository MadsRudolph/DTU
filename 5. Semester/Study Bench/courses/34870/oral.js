/* The Analogy Bench · oral exam: mock drawer + timer, the ten story arcs, and the benches the
   oral figure pack showed were missing (T-S read-off on our woofer, L-pad, directivity factor).
   Data: window.ORAL from oral_data.js (tools/export_oral.py ← Exam/mock + Lab D). */

(function () {
  const css = `
.om-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(190px, 1fr)); gap: 8px; margin: 10px 0; }
.om-t { display: flex; flex-direction: column; justify-content: flex-start; text-align: left; font: inherit; padding: 9px 11px; border: 1px solid var(--rule-2); border-radius: 6px; background: var(--surface); color: var(--ink); cursor: pointer; }
.om-t:hover { border-color: var(--ink-3); }
.om-t .n { display: block; font-family: var(--font-mono); font-size: 11px; color: var(--ink-3); text-transform: uppercase; letter-spacing: .04em; }
.om-t .t { display: block; font-size: 14px; margin: 2px 0 6px; }
.om-dot { display: inline-block; width: 8px; height: 8px; border-radius: 50%; margin-right: 2px; background: var(--rule-2); }
.om-dot.g { background: var(--ac); } .om-dot.p { background: var(--el); } .om-dot.b { background: var(--warn); }
.om-row { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; margin: 8px 0; }
.om-row label { font-size: 13px; color: var(--ink-2); }
.om-row input[type=number] { width: 4em; font: inherit; padding: 3px 5px; border: 1px solid var(--rule-2); border-radius: 4px; background: var(--surface); color: var(--ink); }
.om-btn { font: inherit; font-size: 14px; padding: 6px 14px; border: 1px solid var(--ink); border-radius: 4px; background: var(--ink); color: var(--bg); cursor: pointer; }
.om-btn.ghost { background: transparent; color: var(--ink); border-color: var(--rule-2); }
.om-timer { font-family: var(--font-mono); font-size: 44px; font-variant-numeric: tabular-nums; line-height: 1; }
.om-timer.low { color: var(--warn); } .om-timer.over { color: var(--el); }
.om-bar { height: 6px; background: var(--rule); border-radius: 3px; overflow: hidden; margin: 8px 0 12px; }
.om-bar i { display: block; height: 100%; width: 0; background: var(--ac); transition: width .3s; }
.om-q { font-size: 17px; margin: 8px 0; }
.om-ans { border-left: 3px solid var(--ac); padding: 6px 12px; margin: 10px 0; color: var(--ink-2); }
.om-tag { display: inline-block; font-family: var(--font-mono); font-size: 11px; padding: 1px 6px; border: 1px solid var(--rule-2); border-radius: 3px; margin-right: 4px; color: var(--ink-3); }
.om-hist td { padding: 2px 10px 2px 0; font-size: 13px; }
.arc { border: 1px solid var(--rule-2); border-radius: 6px; margin: 8px 0; background: var(--surface); }
.arc > summary { cursor: pointer; padding: 9px 12px; font-weight: 600; list-style: none; }
.arc > summary::-webkit-details-marker { display: none; }
.arc > summary .n { font-family: var(--font-mono); color: var(--ink-3); font-weight: 400; margin-right: 8px; }
.arc .in { padding: 0 14px 10px; }
.arc .in li { margin: 4px 0; }
.arc .go { font-size: 13px; color: var(--ink-3); }`;
  document.head.append(Object.assign(document.createElement("style"), { textContent: css }));
})();

const ORAL_LINKS = {
  1: [["#l1", "L1"], ["#l2", "L2"], ["#lumped", "LEM"], ["#labA", "Lab A"]],
  2: [["#l2", "L2"], ["#l3", "L3"], ["#l10", "L10"]],
  3: [["#l4", "L4"], ["#labA", "Lab A parts 3–4"], ["#bench-labD", "Lab D impedance"]],
  4: [["#l4", "L4"], ["#l5", "L5"], ["#bench-proximity", "proximity bench"]],
  5: [["#l5", "L5"], ["#l6", "L6"], ["#labB", "Lab B"]],
  6: [["#l6", "L6"], ["#labC", "Lab C"], ["#bench-uncert", "uncertainty"]],
  7: [["#l7", "L7"], ["#labD", "Lab D"], ["#bench-tsread", "T-S read-off"], ["#l11", "L11 §4"]],
  8: [["#l8", "L8"], ["#labD", "Lab D"], ["#bench-labDnear", "near field"]],
  9: [["#l9", "L9"], ["#bench-xover", "crossover sums"], ["#bench-lpad", "L-pad"], ["#labE", "Lab E"]],
  10: [["#l11", "L11"], ["#bench-dirfactor", "directivity factor"], ["#labE", "Lab E"]],
};

/* ---------- the ten story arcs ---------- */
function oralArcs() {
  const root = document.getElementById("oral-arcs");
  if (!root || !window.ORAL) return;
  for (const [n, t] of Object.entries(ORAL.topics)) {
    const links = (ORAL_LINKS[n] || []).map(([href, l]) => `<a href="${href}">${l}</a>`).join(" · ");
    root.append(h("details", { class: "arc", html:
      `<summary><span class="n">${n}</span>${t.title}</summary><div class="in">
        <p><b>Opening line:</b> ${t.opener}</p>
        <ol>${t.arc.map(a => `<li>${a}</li>`).join("")}</ol>
        <p><b>At the board:</b> ${t.draw}</p>
        <p><b>Traps:</b></p><ul>${t.traps.map(a => `<li>${a}</li>`).join("")}</ul>
        <p class="go">On this site: ${links}</p></div>` }));
  }
}

/* ---------- mock drawer + timer (same logic as Exam/mock/index.html) ---------- */
const OM_NEIGH = { 1: [2, 3], 2: [1, 3, 10], 3: [1, 4, 7], 4: [3, 5, 7], 5: [4, 6, 10], 6: [5, 3], 7: [3, 8, 4], 8: [7, 9, 2], 9: [7, 8, 10], 10: [5, 9, 2] };
function omShuffle(a) { for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; } return a; }
// pure: pick the follow-ups for topic n (60 % own, examiners' and follow-ups alternating, weak first; then neighbours; one cross-topic last)
function oralPick(D, n, total, ratings) {
  const nos = Object.keys(D.topics).map(Number);
  const pri = (q) => ({ b: 0, p: 1, g: 3 }[ratings[q.id]] ?? 2) + Math.random();
  const own = D.topics[n].qs;
  const E = own.filter(q => q.kind === "E").sort((a, b) => pri(a) - pri(b));
  const F = own.filter(q => q.kind === "F").sort((a, b) => pri(a) - pri(b));
  const nOwn = Math.max(2, Math.round(total * 0.6)), picked = [];
  while (picked.length < nOwn && (E.length || F.length)) { const src = (picked.length % 2 === 0 && E.length) || !F.length ? E : F; picked.push({ ...src.shift(), from: n }); }
  const nb = OM_NEIGH[n] || [], away = [];
  for (const m of omShuffle([...nb])) away.push(...D.topics[m].qs.map(q => ({ ...q, from: m })));
  for (const m of omShuffle(nos.filter(m => m !== n && !nb.includes(m)))) away.push(...omShuffle(D.topics[m].qs.map(q => ({ ...q, from: m }))));
  const near = omShuffle(away.slice(0, nb.length * 3)), pool = [...near, ...away.slice(near.length)];
  for (let i = 0; i < pool.length && picked.length < total - 1; i++) if (!picked.some(p => p.id === pool[i].id)) picked.push(pool[i]);
  const xi = Math.floor(Math.random() * D.cross.length);
  picked.push({ ...D.cross[xi], id: "X" + xi, from: 0 });
  return picked.slice(0, total);
}
function oralMock() {
  const root = document.getElementById("oral-mock");
  if (!root || !window.ORAL) return;
  root.classList.add("bench");
  const D = ORAL, nos = Object.keys(D.topics).map(Number).sort((a, b) => a - b);
  const RK = "analogy-bench-oral-ratings", HK = "analogy-bench-oral-history";
  const ld = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) || d; } catch { return d; } };
  const sv = (k, v) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch { } };
  let ratings = ld(RK, {}), hist = ld(HK, []), cur = null, timer = null, qclock = null, qstart = 0;
  const strip = (s) => { const d = document.createElement("div"); d.innerHTML = s; return d.textContent; };
  const head = h("div", { class: "bench-head" }, h("h4", { html: "Mock oral: draw a topic, talk for five minutes, take the follow-ups" }), h("span", { class: "eyebrow", html: "the same drawer as Exam/mock/index.html · ratings stay in this browser" }));
  const body = h("div", { style: "padding:14px 16px" });
  root.append(head, body);

  function home() {
    clearInterval(timer); clearInterval(qclock);
    const grid = h("div", { class: "om-grid" });
    for (const n of nos) {
      const t = D.topics[n];
      grid.append(h("button", { type: "button", class: "om-t", onclick: () => present(n), html:
        `<span class="n">topic ${n}</span><span class="t">${t.title}</span>${t.qs.map(q => `<span class="om-dot ${ratings[q.id] || ""}"></span>`).join("")}` }));
    }
    const mins = h("input", { type: "number", min: 1, max: 15, value: 5, id: "om-mins" }), nq = h("input", { type: "number", min: 2, max: 15, value: 7, id: "om-nq" });
    body.innerHTML = "";
    body.append(h("div", { class: "om-row" }, h("button", { type: "button", class: "om-btn", onclick: draw }, "Draw a topic"),
      h("label", {}, "minutes ", mins), h("label", {}, "follow-ups ", nq),
      h("button", { type: "button", class: "om-btn ghost", onclick: () => { ratings = {}; hist = []; sv(RK, ratings); sv(HK, hist); home(); } }, "clear ratings")), grid);
    body.append(h("p", { class: "small", html: "Dots: one per question of the topic; <span class='ac'>●</span> got it, <span class='el'>●</span> partly, <span style='color:var(--warn)'>●</span> not yet. The draw favours topics you have practised least, and the follow-ups put your weak ones first." }));
    if (hist.length) body.append(h("table", { class: "om-hist", html: hist.slice().reverse().slice(0, 10).map(r => `<tr><td>${r.date}</td><td>topic ${r.topic}</td><td>${r.talk}</td><td>${r.score}</td></tr>`).join("") }));
  }
  function draw() {
    const c = {}; nos.forEach(n => (c[n] = 0)); hist.forEach(r => (c[r.topic] = (c[r.topic] || 0) + 1));
    const w = nos.map(n => 1 / (1 + c[n])); let x = Math.random() * w.reduce((a, b) => a + b), i = 0;
    while ((x -= w[i]) > 0 && i < nos.length - 1) i++;
    present(nos[i]);
  }
  function beepN(n, f) { for (let i = 0; i < n; i++) setTimeout(() => beep(f, 0.18), i * 280); }
  function present(n) {
    const t = D.topics[n], secs = 60 * Math.max(1, +(document.getElementById("om-mins")?.value) || 5);
    const nq = Math.max(2, +(document.getElementById("om-nq")?.value) || 7);
    cur = { n, t, secs, left: secs, talked: 0, peek: false, nq, qs: [], i: -1, log: [] };
    body.innerHTML = "";
    const tm = h("div", { class: "om-timer" }), bar = h("div", { class: "om-bar" }, h("i"));
    const plan = h("details", { class: "arc", html: `<summary>The plan (peek only if stuck)</summary><div class="in"><p><b>Opening line:</b> ${t.opener}</p><ol>${t.arc.map(a => `<li>${a}</li>`).join("")}</ol><p><b>At the board:</b> ${t.draw}</p></div>` });
    plan.addEventListener("toggle", () => { if (plan.open) cur.peek = true; });
    const paint = () => { const l = cur.left, a = Math.abs(l); tm.textContent = (l < 0 ? "+" : "") + Math.floor(a / 60) + ":" + String(a % 60).padStart(2, "0"); tm.className = "om-timer" + (l < 0 ? " over" : l <= 60 ? " low" : ""); bar.firstChild.style.width = Math.min(100, 100 * (cur.secs - l) / cur.secs) + "%"; };
    const go = h("button", { type: "button", class: "om-btn" }, "Start talking"), pause = h("button", { type: "button", class: "om-btn ghost", style: "display:none" }, "Pause"), done = h("button", { type: "button", class: "om-btn ghost", style: "display:none" }, "Done → questions");
    const run = (on) => { clearInterval(timer); cur.running = on; pause.textContent = on ? "Pause" : "Resume"; if (on) timer = setInterval(() => { const b4 = cur.left; cur.left--; cur.talked++; if (b4 > 60 && cur.left <= 60) beepN(1, 660); if (b4 > 0 && cur.left <= 0) beepN(3, 880); paint(); }, 1000); };
    go.onclick = () => { beepN(1, 520); go.style.display = "none"; pause.style.display = done.style.display = ""; run(true); };
    pause.onclick = () => run(!cur.running);
    done.onclick = () => { run(false); cur.qs = oralPick(D, n, cur.nq, ratings); nextQ(); };
    body.append(h("div", { class: "eyebrow", html: `topic ${n} of 10` }), h("h3", { html: t.title, style: "margin:4px 0 10px" }), tm, bar,
      h("div", { class: "om-row" }, go, pause, done, h("button", { type: "button", class: "om-btn ghost", onclick: home }, "back")), plan);
    paint();
  }
  function nextQ() {
    clearInterval(qclock);
    cur.i++;
    if (cur.i >= cur.qs.length) return finish();
    const q = cur.qs[cur.i];
    const kind = q.kind === "E" ? "examiners' example" : q.kind === "F" ? "follow-up" : "connection";
    const where = q.from === 0 ? "across topics" : q.from === cur.n ? `topic ${q.from}` : `topic ${q.from}: ${strip(D.topics[q.from].title)}`;
    body.innerHTML = "";
    const clock = h("span", { class: "small" }), ans = h("div", { class: "om-ans", style: "display:none", html: q.a });
    const rate = (r) => { if (r !== "n" && q.from !== 0) { ratings[q.id] = r; sv(RK, ratings); } cur.log.push({ q, r, s: Math.round((Date.now() - qstart) / 1000) }); nextQ(); };
    const rateRow = h("div", { class: "om-row", style: "display:none" }, h("span", { class: "small" }, "How did it go?"),
      h("button", { type: "button", class: "om-btn ghost", onclick: () => rate("g") }, "1 · got it"), h("button", { type: "button", class: "om-btn ghost", onclick: () => rate("p") }, "2 · partly"), h("button", { type: "button", class: "om-btn ghost", onclick: () => rate("b") }, "3 · not yet"));
    const show = h("button", { type: "button", class: "om-btn", onclick: () => { ans.style.display = ""; rateRow.style.display = ""; show.style.display = "none"; renderMath(ans); } }, "Show the model answer");
    body.append(h("div", { class: "eyebrow", html: `question ${cur.i + 1} of ${cur.qs.length} · topic ${cur.n}` }),
      h("div", { html: `<span class="om-tag">${kind}</span><span class="om-tag">${where}</span>` + (q.tag ? `<span class="om-tag">${strip(q.tag)}</span>` : "") }),
      h("div", { class: "om-q", html: q.q }), h("div", { class: "om-row" }, show, h("button", { type: "button", class: "om-btn ghost", onclick: () => rate("n") }, "skip"), clock), ans, rateRow);
    qstart = Date.now();
    qclock = setInterval(() => { const s = Math.round((Date.now() - qstart) / 1000); clock.textContent = `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")} on this one`; }, 500);
  }
  function finish() {
    const pts = { g: 2, p: 1, b: 0 }, rated = cur.log.filter(l => l.r !== "n");
    const score = rated.length ? Math.round(100 * rated.reduce((a, l) => a + pts[l.r], 0) / (2 * rated.length)) : 0;
    const talk = `${Math.floor(cur.talked / 60)}:${String(cur.talked % 60).padStart(2, "0")}`;
    hist.push({ date: new Date().toISOString().slice(0, 16).replace("T", " "), topic: cur.n, score: score + " %", talk }); sv(HK, hist);
    body.innerHTML = "";
    body.append(h("h3", { html: `Topic ${cur.n}: ${cur.t.title}` }),
      h("p", { html: `Presented for <b>${talk}</b> (target ${cur.secs / 60}:00)${cur.peek ? ", peeked at the plan" : ""}. Follow-ups: <b>${score} %</b> of the points on ${rated.length} rated questions.` + (cur.talked < cur.secs * 0.6 ? " The presentation was short: next time add the figure and one derivation." : "") }),
      h("table", { class: "om-hist", html: cur.log.map(l => `<tr><td><span class="om-dot ${l.r === "n" ? "" : l.r}"></span></td><td>${l.q.q}</td><td>${l.s} s</td></tr>`).join("") }),
      h("div", { class: "om-row" }, h("button", { type: "button", class: "om-btn", onclick: draw }, "Draw another"), h("button", { type: "button", class: "om-btn ghost", onclick: home }, "all topics")));
  }
  home();
}

/* ---------- T-S read-off on our measured woofer (Lab D, free air) ---------- */
// pure: everything the slide-15 recipe reads off one |Z| curve
function tsReadoff(f, Z, RE, level) {
  let i = 0; for (let k = 1; k < Z.length; k++) if (Z[k] > Z[i]) i = k;
  // parabola through the three top points in log f (as Exam/figures/make_figures.py F05)
  const x = [Math.log(f[i - 1]), Math.log(f[i]), Math.log(f[i + 1])], y = [Z[i - 1], Z[i], Z[i + 1]];
  const d = (x[0] - x[1]) * (x[0] - x[2]) * (x[1] - x[2]);
  const A = (x[2] * (y[1] - y[0]) + x[1] * (y[0] - y[2]) + x[0] * (y[2] - y[1])) / d;
  const B = (x[2] * x[2] * (y[0] - y[1]) + x[1] * x[1] * (y[2] - y[0]) + x[0] * x[0] * (y[1] - y[2])) / d;
  const C = y[0] - A * x[0] * x[0] - B * x[0];
  const xs = -B / (2 * A), fs = Math.exp(xs), Zmax = A * xs * xs + B * xs + C;
  const r0 = Zmax / RE, lev = level ?? Math.sqrt(RE * Zmax);
  const cross = (j) => Math.exp(Math.log(f[j]) + (lev - Z[j]) / (Z[j + 1] - Z[j]) * (Math.log(f[j + 1]) - Math.log(f[j])));
  let f1 = NaN, f2 = NaN;
  for (let j = i - 1; j >= 0; j--) if (Z[j] < lev && Z[j + 1] >= lev) { f1 = cross(j); break; }
  for (let j = i; j < Z.length - 1; j++) if (Z[j] >= lev && Z[j + 1] < lev) { f2 = cross(j); break; }
  // Q_MS from the bandwidth at that level: f2 − f1 = (fs/Q_MS)·√((r0² − r1²)/(r1² − 1)), r1 = lev/RE (Beranek); = fs√r0/Q_MS at r1 = √r0
  const r1 = lev / RE, Qms = fs / (f2 - f1) * Math.sqrt((r0 * r0 - r1 * r1) / (r1 * r1 - 1));
  const Qes = Qms / (r0 - 1), Qts = Qms * Qes / (Qms + Qes);
  return { fs, Zmax, r0, lev, f1, f2, Qms, Qes, Qts };
}
function benchTSRead() {
  const b = bench("bench-tsread", "Our woofer, measured: read the T-S parameters off the curve yourself", "Lab D · labD_woofer_free · ScanSpeak 26W/8534G00 · oral topic 7");
  if (!b || !window.ORAL || !ORAL.labD) return;
  const L = ORAL.labD, st = { RE: L.RE, k: 0.5, fC: L.fC };
  slider(b.ctl, { label: "<b>R<sub>E</sub></b> (DC resistance used)", min: 5.0, max: 6.5, step: 0.05, value: L.RE, unit: "Ω", dom: "el", fmt: v => v.toFixed(2), onchange: v => { st.RE = v; upd(); } });
  slider(b.ctl, { label: "read-off level: <b>R<sub>E</sub>·r₀<sup>k</sup></b>, k", min: 0.2, max: 0.8, step: 0.01, value: 0.5, dom: "el", fmt: v => v.toFixed(2) + (Math.abs(v - 0.5) < 0.005 ? " (√, the recipe)" : ""), onchange: v => { st.k = v; upd(); } });
  slider(b.ctl, { label: "closed-box resonance <b>f<sub>C</sub></b> (88 L, filling out)", min: 35, max: 50, step: 0.1, value: L.fC, unit: "Hz", dom: "ac", fmt: v => v.toFixed(1), onchange: v => { st.fC = v; upd(); } });
  const ro = readouts(b.ctl, [{ id: "fs", label: "f_S · Z_max", dom: "me" }, { id: "r0", label: "r₀ = Z_max / R_E", dom: "el" }, { id: "lv", label: "read-off level", dom: "el" }, { id: "f12", label: "f₁ · f₂" }, { id: "Q", label: "Q_MS · Q_ES · Q_TS" }, { id: "V", label: "V_AS = V_B[(f_C/f_S)² − 1]", dom: "ac" }]);
  const plot = new Plot(b.plot, { h: 320, xmin: 8, xmax: 300, ymin: 0, ymax: 125, ylabel: "|Z_E|  (Ω)", yfmt: v => v.toFixed(1), yunit: " Ω" });
  const pts = L.f.map((f, i) => [f, L.Z[i]]);
  function upd() {
    const r0 = tsReadoff(L.f, L.Z, st.RE).r0, lev = st.RE * Math.pow(r0, st.k), t = tsReadoff(L.f, L.Z, st.RE, lev);
    plot.set({ series: [{ name: "measured |Z_E|, free air (6 Oct)", color: DOMC.el, pts }, { name: "read-off level", color: DOMC.ink3, thin: true, pts: [[8, lev], [300, lev]] }, { name: "R_E", color: DOMC.ink3, thin: true, pts: [[8, st.RE], [300, st.RE]] }],
      markers: [{ x: t.fs, y: t.Zmax, label: `f_S ${hz(t.fs)}`, color: DOMC.me }, { x: t.f1, y: lev, label: `f₁ ${t.f1.toFixed(2)} Hz`, color: DOMC.ink2, dx: -6, anchor: "end" }, { x: t.f2, y: lev, label: `f₂ ${t.f2.toFixed(2)} Hz`, color: DOMC.ink2 }] });
    const Vas = L.VB * ((st.fC / t.fs) ** 2 - 1);
    ro({ fs: `${t.fs.toFixed(2)} Hz · ${t.Zmax.toFixed(1)} Ω`, r0: t.r0.toFixed(2), lv: `${lev.toFixed(1)} Ω`, f12: `${t.f1.toFixed(2)} · ${t.f2.toFixed(2)} Hz`, Q: `${t.Qms.toFixed(2)} · ${t.Qes.toFixed(3)} · ${t.Qts.toFixed(3)}`, V: `${(Vas * 1000).toFixed(0)} L` });
  }
  upd();
  b.note.innerHTML = `<p>This is <b>our</b> free-air curve from Lab D (amplifier voltage = 2·AI0, see the Lab D log), not a model. With R<sub>E</sub> = 5.7 Ω and the level at <span class="mono">√(R_E·Z_max)</span> it gives f<sub>S</sub> = <b>22.72 Hz</b>, Z<sub>max</sub> = 116.8 Ω, f₁/f₂ = 17.95/28.28 Hz and <b>Q<sub>MS</sub> 9.95, Q<sub>ES</sub> 0.511, Q<sub>TS</sub> 0.486</b>; with f<sub>C</sub> = 42.0 Hz in the 88 L box, <b>V<sub>AS</sub> ≈ 213 L</b> (data sheet 165 L). Those are the oral figure pack's numbers.</p><p><b>Try:</b> move the level off √: f₁ and f₂ move, but the general bandwidth formula keeps Q<sub>MS</sub> close, so the √ level is a convenience, not magic. Then move R<sub>E</sub> by 0.3 Ω: Q<sub>ES</sub> and Q<sub>TS</sub> shift by several per cent, so a hot voice coil or the wrong lead resistance is a real uncertainty term (topic 6). And shift f<sub>C</sub> by 1 Hz: V<sub>AS</sub> moves by ~14 L, which is why our 213 L vs 165 L is less alarming than it sounds.</p>`;
}

/* ---------- L-pad ---------- */
function lpadDesign(R, attdB) { const k = Math.pow(10, -attdB / 20); return { k, Rs: R * (1 - k), Rp: R * k / (1 - k) }; }
function lpadCheck(R, Rs, Rp) { const Rpar = Rp * R / (Rp + R); return { att: 20 * Math.log10(Rpar / (Rs + Rpar)), Rin: Rs + Rpar }; }
function benchLpad() {
  const b = bench("bench-lpad", "L-pad: take the tweeter down without changing what the filter sees", "lecture 9 · slide 21 · System D tweeter · oral topic 9");
  if (!b) return;
  const st = { R: 6, att: 3, Rs: 4.7, Rp: 3.3 };
  b.ctl.append(h("div", { class: "eyebrow", html: "design" }));
  slider(b.ctl, { label: "driver resistance <b>R</b> (nominal)", min: 2, max: 16, step: 0.1, value: 6, unit: "Ω", dom: "el", fmt: v => v.toFixed(1), onchange: v => { st.R = v; upd(); } });
  slider(b.ctl, { label: "wanted attenuation", min: 0.5, max: 20, step: 0.1, value: 3, unit: "dB", dom: "el", fmt: v => v.toFixed(1), onchange: v => { st.att = v; upd(); } });
  const ro1 = readouts(b.ctl, [{ id: "k", label: "κ = 10^(−A/20)" }, { id: "Rs", label: "series R_s = R(1 − κ)", dom: "el" }, { id: "Rp", label: "parallel R_p = κR/(1 − κ)", dom: "el" }]);
  b.ctl.append(h("div", { class: "eyebrow", html: "check a pair (our design: 4.7 Ω + 3.3 Ω, lab-day proposal R<sub>p</sub> 8.2 Ω)" }));
  const chips = h("div", { class: "chips" });
  for (const [l, rs, rp] of [["design 4.7 / 3.3", 4.7, 3.3], ["proposal 4.7 / 8.2", 4.7, 8.2]]) chips.append(h("button", { type: "button", class: "chip", onclick: () => { st.Rs = rs; st.Rp = rp; sRs.set(rs); sRp.set(rp); upd(); } }, l));
  b.ctl.append(chips);
  const sRs = slider(b.ctl, { label: "<b>R<sub>s</sub></b>", min: 0.5, max: 15, step: 0.1, value: 4.7, unit: "Ω", dom: "el", fmt: v => v.toFixed(1), onchange: v => { st.Rs = v; upd(); } });
  const sRp = slider(b.ctl, { label: "<b>R<sub>p</sub></b>", min: 0.5, max: 50, step: 0.1, value: 3.3, unit: "Ω", dom: "el", fmt: v => v.toFixed(1), onchange: v => { st.Rp = v; upd(); } });
  const ro2 = readouts(b.ctl, [{ id: "a", label: "attenuation of the pair", dom: "el" }, { id: "rin", label: "what the filter sees" }, { id: "d", label: "vs. our 4.7 / 3.3" }]);
  const plot = new Plot(b.plot, { h: 300, xlog: false, xmin: 0.5, xmax: 30, ymin: -20, ymax: 0, xlabel: "R_p  (Ω), with R_s fixed", xfmt: v => v.toFixed(0) + " Ω", ylabel: "attenuation  (dB)", yfmt: v => v.toFixed(2), yunit: " dB" });
  const X = linspace(0.5, 30, 300);
  function upd() {
    const d = lpadDesign(st.R, st.att), c = lpadCheck(st.R, st.Rs, st.Rp), ref = lpadCheck(st.R, 4.7, 3.3);
    ro1({ k: d.k.toFixed(3), Rs: `${d.Rs.toFixed(2)} Ω`, Rp: `${d.Rp.toFixed(2)} Ω` });
    ro2({ a: `${c.att.toFixed(2)} dB`, rin: `${c.Rin.toFixed(2)} Ω (R = ${st.R.toFixed(1)} Ω)`, d: `${c.att - ref.att >= 0 ? "+" : ""}${(c.att - ref.att).toFixed(2)} dB` });
    plot.set({ series: [{ name: `attenuation, R_s = ${st.Rs.toFixed(1)} Ω`, color: DOMC.el, pts: X.map(x => [x, lpadCheck(st.R, st.Rs, x).att]) }],
      markers: [{ x: st.Rp, y: c.att, label: `${c.att.toFixed(1)} dB`, color: DOMC.el }] });
  }
  upd();
  b.note.innerHTML = `<p>A true L-pad attenuates by κ and still shows R to the crossover, so the filter's corner does not move. Slide 21's example: 6 Ω, −3 dB → <b>1.75 Ω + 14.5 Ω</b>. Our tweeter pad 4.7 / 3.3 Ω gives <b>−10.1 dB</b> into a resistive 6 Ω; the lab day found the tweeter 2.7 dB low, and R<sub>p</sub> 3.3 → 8.2 Ω gives <b>−7.4 dB, +2.7 dB</b> (checked in <span class="mono">Exam/checks/check_numbers.py</span>). Note it is <i>not</i> a true L-pad: the filter then sees 8.2 Ω instead of 6.8 Ω, so the high-pass corner moves a little; the lab-day prediction used the real units, not this resistor model.</p><p><b>Try:</b> set the design slider to 10.1 dB and compare with 4.7 / 3.3: the true L-pad would be 4.1 / 2.7 Ω. Then ask why we never pad a woofer: the series resistor adds to R<sub>E</sub>, Q<sub>ES</sub> rises and the box tuning goes.</p>`;
}

/* ---------- directivity factor vs ka (baffled piston) ---------- */
function pistonQ(ka) { return ka < 1e-3 ? 2 : (ka * ka) / (1 - besselJ1(2 * ka) / ka); }
function pistonCoverage(ka) { return ka > 2.2151 ? 2 * Math.asin(2.2151 / ka) * 180 / Math.PI : 180; }   // −6 dB where 2J1(x)/x = 0.5
function benchDirFactor() {
  const b = bench("bench-dirfactor", "Directivity factor Q and coverage: one number for how much it beams", "lecture 11 · §1 · Beranek 13.7 · oral topic 10");
  if (!b) return;
  const st = { a: L11_AW, f: 1000 };
  const chips = h("div", { class: "chips" });
  for (const [l, a] of [["System D woofer 10.55 cm", L11_AW], ["mid 5.25 cm", 0.0525], ["tweeter 1.25 cm", 0.0125], ["IEC 3 cm piston", 0.03]]) chips.append(h("button", { type: "button", class: "chip", onclick: () => { st.a = a; sa.set(a * 100); upd(); } }, l));
  b.ctl.append(chips);
  const sa = slider(b.ctl, { label: "piston radius <b>a</b>", min: 0.5, max: 20, step: 0.05, value: L11_AW * 100, unit: "cm", dom: "me", fmt: v => v.toFixed(2), onchange: v => { st.a = v / 100; upd(); } });
  slider(b.ctl, { label: "frequency <b>f</b>", min: 20, max: 20000, log: true, value: 1000, dom: "ac", fmt: hz, onchange: v => { st.f = v; upd(); } });
  const ro = readouts(b.ctl, [{ id: "ka", label: "ka", dom: "ac" }, { id: "Q", label: "Q · DI = 10 log Q" }, { id: "cov", label: "coverage (−6 dB, full angle)" }, { id: "k1", label: "ka = 1 · coverage < 90° from" }]);
  const plot = new Plot(b.plot, { h: 300, xmin: 0.1, xmax: 20, ymin: 0, ymax: 26, xlabel: "ka", xfmt: v => Number(v.toPrecision(2)) + "", ylabel: "DI  (dB)", yfmt: v => v.toFixed(2), yunit: " dB" });
  const K = logspace(0.1, 20, 400);
  function upd() {
    const ka = TAU * st.f / C0 * st.a, Q = pistonQ(ka);
    plot.set({ series: [{ name: "DI = 10 log Q, piston in a baffle", color: DOMC.ac, pts: K.map(k => [k, 10 * Math.log10(pistonQ(k))]) }, { name: "DI ≈ 20 log ka (high-ka limit)", color: DOMC.ink3, thin: true, pts: K.filter(k => k > 1.2).map(k => [k, 20 * Math.log10(k)]) }],
      markers: [{ x: ka, y: 10 * Math.log10(Q), label: `${hz(st.f)}: DI ${(10 * Math.log10(Q)).toFixed(1)} dB`, color: DOMC.me }],
      regions: [{ from: 0.1, to: 1, color: DOMC.ac, label: "half space, Q = 2" }, { from: 1, to: 20, color: DOMC.el, label: "beaming" }] });
    const fk1 = C0 / (TAU * st.a), f90 = C0 * 2.2151 / Math.sin(Math.PI / 4) / (TAU * st.a);
    ro({ ka: ka.toFixed(3), Q: `${Q.toFixed(2)} · ${(10 * Math.log10(Q)).toFixed(2)} dB`, cov: ka > 2.2151 ? `${pistonCoverage(ka).toFixed(0)}°` : "none (no −6 dB point)", k1: `${hz(fk1)} · ${hz(f90)}` });
  }
  upd();
  b.note.innerHTML = `<p>The directivity factor compares the on-axis intensity with that of a point source radiating the same power, so for a piston in an infinite baffle <span class="mono">Q = (ka)² / (1 − J₁(2ka)/ka)</span>: <b>2 (DI 3 dB)</b> at low ka because the baffle already halves the space, and ≈ (ka)² once it beams. The denominator is the normalised radiation resistance: Q is "on-axis pressure, which keeps rising" over "power, which stops rising at ka ≈ 1" (the same R<sub>A</sub> as L3 and L11 §1). <b>Coverage</b> is the full angle between the −6 dB points of 2J₁(ka sin θ)/(ka sin θ), which exist only above ka = 2.215.</p><p><b>Try:</b> the woofer at its 325 Hz crossover: ka = 0.63, Q ≈ 2.1, no beaming yet. The same woofer at 3 kHz: DI ≈ 15 dB, coverage ≈ 45°. Then the IEC 3 cm piston of Lab E: its 60° −3 dB point is 3.4 kHz and its 60° null 8.1 kHz in theory; the <b>measured</b> values were 3.45 and 7.96 kHz.</p>`;
}

document.addEventListener("DOMContentLoaded", () => { oralArcs(); oralMock(); benchTSRead(); benchLpad(); benchDirFactor(); });
