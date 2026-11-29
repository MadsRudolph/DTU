/* The Sound Bench — exam-prep benches (29-Nov-2026), built from the 34840 exam toolkit
   (Exam/toolkit T16–T19) and the quick tables (Exam/formulas/src/tables.js, copied here as
   tables.js by tools/sync_exam_material.py). Every start value reproduces a toolkit check.
   Loaded after l9to12.js, so it reuses singleWall() and SI from there; all new top-level
   names carry an X suffix so nothing collides with the other bench files. */
"use strict";

const RHOX = 1.2, CX = 343, GX = 9.81;

/* ===== L11 · springs, payload (Week 11 P1, P2) ===== */
function springsX(p) {                       // p: {n, s [N/m], par, m [kg], M [kg]}
  const seq = p.par ? p.n * p.s : p.s / p.n;
  const f0 = Math.sqrt(seq / p.m) / TAU, f0L = Math.sqrt(seq / (p.m + p.M)) / TAU;
  return { seq, f0, f0L, sag: p.M * GX / seq, sagAll: (p.m + p.M) * GX / seq, drop: f0 / f0L };
}

function benchSprings11() {
  const b = bench("bench-springs11", "Springs side by side or in a chain, and what a payload does", "lecture 11 · problems 1–2 · toolkit T16 A–B"); if (!b) return;
  const st = { n: 4, s: 500, par: true, m: 0.018, M: 0.2 };
  const chips = h("div", { class: "chips" });
  const presets = [["P2: exciter on 4 leaf springs", { n: 4, s: 500, par: true, m: 0.018, M: 0.2 }],
    ["P1 (a): 2 springs side by side", { n: 2, s: 1000, par: true, m: 1, M: 0 }],
    ["P1 (c): 2 springs in a chain", { n: 2, s: 1000, par: false, m: 1, M: 0 }],
    ["P1 (b): 1 spring, 2 masses", { n: 1, s: 1000, par: true, m: 2, M: 0 }]];
  const sl = {};
  const pick = (e, p) => { Object.assign(st, p); sl.n.set(p.n); sl.s.set(p.s); sl.m.set(p.m * 1000); sl.M.set(p.M * 1000); arr.textContent = st.par ? "arrangement: side by side (parallel)" : "arrangement: in a chain (series)"; chips.querySelectorAll(".chip").forEach(x => x.classList.toggle("on", x === e.target)); upd(); };
  presets.forEach(([n, p], i) => chips.append(h("button", { type: "button", class: "chip me" + (i === 0 ? " on" : ""), onclick: (e) => pick(e, p) }, n)));
  b.ctl.append(chips);
  sl.n = slider(b.ctl, { label: "number of springs <b>n</b>", min: 1, max: 8, step: 1, value: st.n, dom: "me", fmt: v => v.toFixed(0), onchange: v => { st.n = v; upd(); } });
  sl.s = slider(b.ctl, { label: "stiffness of each spring <b>s</b>", min: 100, max: 5000, step: 10, value: st.s, unit: "N/m", dom: "me", fmt: v => v.toFixed(0), onchange: v => { st.s = v; upd(); } });
  const arr = h("button", { type: "button", class: "chip me on" }, "arrangement: side by side (parallel)");
  arr.addEventListener("click", () => { st.par = !st.par; arr.textContent = st.par ? "arrangement: side by side (parallel)" : "arrangement: in a chain (series)"; upd(); });
  b.ctl.append(h("div", { class: "chips" }, arr));
  sl.m = slider(b.ctl, { label: "moving mass <b>m</b>", min: 5, max: 3000, value: st.m * 1000, log: true, unit: "g", dom: "me", fmt: v => v.toFixed(0), onchange: v => { st.m = v / 1000; upd(); } });
  sl.M = slider(b.ctl, { label: "payload <b>M</b>", min: 0, max: 1000, step: 1, value: st.M * 1000, unit: "g", dom: "el", fmt: v => v.toFixed(0), onchange: v => { st.M = v / 1000; upd(); } });
  const ro = readouts(b.ctl, [{ id: "seq", label: "s_eq (parallel adds, series adds 1/s)", dom: "me" }, { id: "f0", label: "f₀ without / with the payload", dom: "warn" }, { id: "sag", label: "extra sag from the payload Mg/s_eq", dom: "el" }, { id: "drop", label: "f₀ falls by √((m+M)/m)" }]);
  const plot = new Plot(b.plot, { h: 260, xlog: false, xmin: 0, xmax: 1000, ymin: 0, ymax: 80, xlabel: "payload M (g)", xfmt: v => v.toFixed(0) + " g", ylabel: "natural frequency (Hz)", yfmt: v => v.toFixed(1), yunit: " Hz" });
  function upd() {
    const r = springsX(st), Ms = linspace(0, 1000, 201);
    const top = Math.max(10, Math.ceil(r.f0 * 1.15 / 10) * 10);
    plot.set({ ymax: top, series: [{ name: "f₀ = (1/2π)√(s_eq/(m+M))", color: DOMC.me, pts: Ms.map(M => [M, springsX({ ...st, M: M / 1000 }).f0L]) }],
      markers: [{ x: st.M * 1000, y: r.f0L, label: hz(r.f0L), color: DOMC.el }] });
    ro({ seq: `${r.seq.toFixed(0)} N/m`, f0: `${r.f0.toFixed(2)} / ${r.f0L.toFixed(2)} Hz`, sag: `${(r.sag * 1000).toFixed(3)} mm`, drop: `× ${r.drop.toFixed(2)}` });
  }
  upd();
  b.note.innerHTML = `<p>Side by side the springs share the deflection, so the stiffnesses add: <span class="m">s_{par}=s_1+s_2</span>. In a chain they share the force, so the compliances add: <span class="m">1/s_{ser}=1/s_1+1/s_2</span>. A mass held between a spring to the ceiling and one to the floor is <b>parallel</b>: both push back. Problem 1: (a) and (d) sit exactly <b>one octave</b> (×2) above (b) and (c); compare the first two chips with the last two. Problem 2 (start values): four 0.5 N/mm leaf springs carry 18 g: <b>53.05 Hz</b>; a 200 g payload sags it <b>0.981 mm</b> and pulls f₀ down to <b>15.24 Hz</b>. Official: 53 Hz, about 1 mm, 15.2 Hz.</p><p><b>Try:</b> the payload is 11× the moving mass, so f₀ falls by √12.1 = 3.5. A light shaker cannot be calibrated with a heavy test object on it.</p>`;
  renderMath(b.note);
}

/* ===== L11 · isolator design for X dB, and the floor that spoils it (Week 11 P4, T16 D, T17 D) ===== */
const slabMobilityX = (E, rhoM, nu, h) => { const B = E * h ** 3 / (12 * (1 - nu * nu)); return 1 / (8 * Math.sqrt(B * rhoM * h)); };
function isoDesignX(p) {                    // p: {m, f, dB}: undamped mount that gives dB of isolation at f
  const T = Math.pow(10, -p.dB / 20), f0 = p.f / Math.sqrt(1 + 1 / T), w0 = TAU * f0;
  return { T, f0, s: p.m * w0 * w0, xi: GX / (w0 * w0) };
}
function eisoX(f, m, s, YR) {               // isolator effectiveness |1 + Y_I/(Y_S + Y_R)|² in dB, Y_R real (plate)
  const w = TAU * f, YI = cx(0, w / s), YS = cx(0, -1 / (w * m));
  return 10 * Math.log10(Math.pow(Math.hypot(...Object.values(cadd(cx(1, 0), cdiv(YI, cadd(YS, cx(YR, 0)))))), 2));
}

function benchIsoDesign11() {
  const b = bench("bench-isodesign11", "Design the mount: which spring gives X dB, and does the floor let it?", "lecture 11 · problem 4 · toolkit T16 D + T17 D"); if (!b) return;
  const Yslab = slabMobilityX(2.6e10, 2300, 0.2, 0.14);
  const st = { m: 1.5, f: 25, dB: 20, YR: 0 };
  const sl = {};
  const chips = h("div", { class: "chips" });
  const presets = [["P4: instrument on a train floor", { m: 1.5, f: 25, dB: 20 }], ["L11: 100 kg machine, 100 Hz", { m: 100, f: 100, dB: 52.07 }]];
  const pick = (e, p) => { Object.assign(st, p); sl.m.set(p.m); sl.f.set(p.f); sl.dB.set(p.dB); chips.querySelectorAll(".chip").forEach(x => x.classList.toggle("on", x === e.target)); upd(); };
  presets.forEach(([n, p], i) => chips.append(h("button", { type: "button", class: "chip me" + (i === 0 ? " on" : ""), onclick: (e) => pick(e, p) }, n)));
  b.ctl.append(chips);
  sl.m = slider(b.ctl, { label: "machine / instrument mass <b>m</b>", min: 0.5, max: 2000, value: st.m, log: true, unit: "kg", dom: "me", fmt: v => v < 10 ? v.toFixed(2) : v.toFixed(0), onchange: v => { st.m = v; upd(); } });
  sl.f = slider(b.ctl, { label: "forcing frequency <b>f</b>", min: 5, max: 500, value: st.f, log: true, dom: "el", fmt: v => hz(v), onchange: v => { st.f = v; upd(); } });
  sl.dB = slider(b.ctl, { label: "isolation wanted at f", min: 3, max: 60, step: 0.01, value: st.dB, unit: "dB", dom: "ac", fmt: v => v.toFixed(1), onchange: v => { st.dB = v; upd(); } });
  const floors = h("div", { class: "chips" });
  [["rigid floor", 0], ["140 mm concrete slab", Yslab], ["light floor (100× the slab)", 100 * Yslab]].forEach(([n, Y], i) =>
    floors.append(h("button", { type: "button", class: "chip ac" + (i === 0 ? " on" : ""), onclick: (e) => { st.YR = Y; floors.querySelectorAll(".chip").forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, n)));
  b.ctl.append(floors);
  const ro = readouts(b.ctl, [{ id: "f0", label: "mount resonance f₀ = f/√(1 + 1/T)", dom: "warn" }, { id: "s", label: "total stiffness s = m(2πf₀)²", dom: "me" }, { id: "xi", label: "static deflection g/(2πf₀)²", dom: "me" }, { id: "e", label: "E_iso at f: rigid / this floor", dom: "ac" }, { id: "y", label: "floor mobility Y_R (plate, 1/8√(B′m″))" }]);
  const plot = new Plot(b.plot, { h: 280, xmin: 1, xmax: 1000, ymin: -30, ymax: 100, xlabel: "frequency", ylabel: "isolator effectiveness E_iso (dB)", yfmt: v => v.toFixed(1), yunit: " dB" });
  function upd() {
    const d = isoDesignX(st), fs = logspace(1, 1000, 400);
    const er = eisoX(st.f, st.m, d.s, 0), ef = eisoX(st.f, st.m, d.s, st.YR);
    const series = [{ name: "rigid floor", color: DOMC.me, pts: fs.map(f => [f, eisoX(f, st.m, d.s, 0)]) }];
    if (st.YR > 0) series.push({ name: "on the chosen floor", color: DOMC.ac, pts: fs.map(f => [f, eisoX(f, st.m, d.s, st.YR)]) });
    plot.set({ series, vlines: [{ x: d.f0, label: "f₀", color: DOMC.warn }, { x: st.f, label: "f", color: DOMC.el }], markers: [{ x: st.f, y: st.YR > 0 ? ef : er, color: DOMC.el }] });
    ro({ f0: hz(d.f0), s: d.s >= 1e4 ? `${(d.s / 1000).toFixed(1)} kN/m` : `${d.s.toFixed(0)} N/m`, xi: `${(d.xi * 1000).toFixed(2)} mm`, e: `${er.toFixed(1)} / ${ef.toFixed(1)} dB`, y: st.YR > 0 ? `${sci(st.YR)} m/(N·s)` : "0 (rigid)" });
  }
  upd();
  b.note.innerHTML = `<p>Undamped, above √2·f₀: <span class="m">T=1/(\\Omega^2-1)</span>, so the wanted isolation fixes <span class="m">\\Omega^2=1+1/T</span> and then <span class="m">s=m(2\\pi f_0)^2</span>, <span class="m">\\xi_0=g/(2\\pi f_0)^2</span>. Problem 4 (start values): 20 dB at 25 Hz for 1.5 kg needs <b>f₀ = 7.54 Hz</b>, <b>s = 3365 N/m</b> and <b>4.37 mm</b> of static deflection (official 4.4 mm with g = 9.82), and the train must not shake it at 7.54 Hz. On a rigid floor <span class="m">E_{iso}=|1+Y_I/Y_S|^2=(\\Omega^2-1)^2</span>, the same number.</p><p>A real floor has its own mobility: <span class="m">E_{iso}=|1+Y_I/(Y_S+Y_R)|^2</span>. Pick the L11 preset (100 kg, 98 kN/m, 100 Hz) and the 140 mm slab (<span class="m">Y_R=2.8\\cdot10^{-6}</span>): <b>52.1 dB rigid, 51.9 dB on the slab</b>, almost no loss, because the spring is far more mobile than the slab. <b>Try:</b> the light floor: once <span class="m">Y_R</span> approaches <span class="m">Y_I</span> the mount stops working. The isolator must be the most mobile element in the chain.</p>`;
  renderMath(b.note);
}

/* ===== L11 · bending waves from E, ρ_M, ν (course Table 6.3.1, T17 A–B) ===== */
const MATX = [["Steel", 2.0e11, 7800, 0.28, 0.002], ["Aluminium", 7.1e10, 2700, 0.33, 0.003], ["Glass", 6.0e10, 2400, 0.24, 0.004],
  ["Concrete, dense", 2.6e10, 2300, 0.2, 0.1], ["Concrete, light", 3.8e9, 1300, 0.3, 0.1], ["Brick", 1.6e10, 2000, 0.3, 0.11],
  ["Plaster (gypsum)", 7.0e9, 1200, 0.3, 0.013], ["Plywood", 5.4e9, 600, 0.3, 0.012], ["Chipboard", 4.6e9, 650, 0.3, 0.016], ["Perspex", 5.6e9, 1200, 0.4, 0.005]];
function plateX(p) {                        // p: {E, rhoM, nu, h, f}
  const B = p.E * p.h ** 3 / (12 * (1 - p.nu * p.nu)), m = p.rhoM * p.h, cL = Math.sqrt(p.E / (p.rhoM * (1 - p.nu * p.nu)));
  const cB = (f) => Math.sqrt(TAU * f) * Math.pow(B / m, 0.25);
  const fc = CX * CX / TAU * Math.sqrt(m / B), fcRule = CX * CX / (1.8 * cL * p.h);
  return { B, m, cL, cB, fc, fcRule, lamB: cB(p.f) / p.f };
}

function benchBending11() {
  const b = bench("bench-bend11", "Bending waves and the critical frequency, from the material data", "lecture 11 · course text Table 6.3.1 · toolkit T17 A–B"); if (!b) return;
  const st = { E: 6.0e10, rhoM: 2400, nu: 0.24, h: 0.004, f: 1000 };
  const sl = {};
  const chips = h("div", { class: "chips" });
  const pick = (e, x) => { st.E = x[1]; st.rhoM = x[2]; st.nu = x[3]; st.h = x[4]; sl.E.set(x[1] / 1e9); sl.r.set(x[2]); sl.nu.set(x[3]); sl.h.set(x[4] * 1000); chips.querySelectorAll(".chip").forEach(c => c.classList.toggle("on", c === e.target)); upd(); };
  MATX.forEach(x => chips.append(h("button", { type: "button", class: "chip me" + (x[0] === "Glass" ? " on" : ""), onclick: (e) => pick(e, x) }, `${x[0]} ${x[4] * 1000} mm`)));
  b.ctl.append(chips);
  sl.h = slider(b.ctl, { label: "thickness <b>h</b>", min: 1, max: 300, value: st.h * 1000, log: true, unit: "mm", dom: "me", fmt: v => v.toFixed(1), onchange: v => { st.h = v / 1000; upd(); } });
  sl.E = slider(b.ctl, { label: "Young's modulus <b>E</b>", min: 1, max: 250, value: st.E / 1e9, log: true, unit: "GPa", dom: "me", fmt: v => v < 10 ? v.toFixed(1) : v.toFixed(0), onchange: v => { st.E = v * 1e9; upd(); } });
  sl.r = slider(b.ctl, { label: "density <b>ρ_M</b>", min: 300, max: 9000, step: 10, value: st.rhoM, unit: "kg/m³", dom: "me", fmt: v => v.toFixed(0), onchange: v => { st.rhoM = v; upd(); } });
  sl.nu = slider(b.ctl, { label: "Poisson's ratio <b>ν</b>", min: 0, max: 0.45, step: 0.01, value: st.nu, dom: "me", fmt: v => v.toFixed(2), onchange: v => { st.nu = v; upd(); } });
  slider(b.ctl, { label: "frequency for c_B, λ_B", min: 20, max: 20000, value: st.f, log: true, dom: "el", fmt: v => hz(v), onchange: v => { st.f = v; upd(); } });
  const ro = readouts(b.ctl, [{ id: "cl", label: "c_L plate = √(E/ρ_M(1−ν²))", dom: "me" }, { id: "mb", label: "m″ = ρ_M h · B′ = Eh³/12(1−ν²)" }, { id: "fc", label: "f_c exact / 1.8 rule (c = 343)", dom: "ac" }, { id: "cb", label: "c_B and λ_B at f", dom: "me" }, { id: "thin", label: "thin-plate check λ_B > 6h" }]);
  const plot = new Plot(b.plot, { h: 260, xmin: 20, xmax: 20000, ymin: 0, ymax: 1000, xlabel: "frequency", ylabel: "wave speed (m/s)", yfmt: v => v.toFixed(0), yunit: " m/s" });
  function upd() {
    const r = plateX(st), fs = logspace(20, 20000, 300), cb = r.cB(st.f);
    plot.set({ series: [{ name: "bending wave c_B = √ω (B′/m″)^¼", color: DOMC.me, pts: fs.map(f => [f, r.cB(f)]) }, { name: "sound in air, 343 m/s", color: DOMC.ac, pts: [[20, CX], [20000, CX]] }],
      vlines: [{ x: r.fc, label: "f_c", color: DOMC.warn }], markers: [{ x: st.f, y: Math.min(1000, cb), color: DOMC.el }] });
    ro({ cl: `${r.cL.toFixed(0)} m/s`, mb: `${r.m.toFixed(1)} kg/m² · ${sci(r.B)} N·m`, fc: `${hz(r.fc)} / ${hz(r.fcRule)}`, cb: `${cb.toFixed(0)} m/s · ${(r.lamB * 100).toFixed(1)} cm`, thin: r.lamB > 6 * st.h ? `yes (${(r.lamB / st.h).toFixed(0)} h)` : `no: thick-plate range (${(r.lamB / st.h).toFixed(1)} h)` });
  }
  upd();
  b.note.innerHTML = `<p>Bending waves are dispersive: <span class="m">c_B=\\sqrt\\omega\\,(B'/m'')^{1/4}\\approx\\sqrt{1.8\\,c_L h f}</span> grows with √f. Where c_B reaches the speed of sound in air the plate couples perfectly to the air: the <b>critical (coincidence) frequency</b> <span class="m">f_c=\\frac{c^2}{2\\pi}\\sqrt{m''/B'}\\approx c^2/(1.8\\,c_L h)</span>. With the table data and c = 343: <b>4 mm glass 3148 Hz</b>, <b>100 mm dense concrete 189 Hz</b>, 200 mm 94.5 Hz; the 1.8 rule lands within 1 %. Steel: c_L 5275 m/s in a plate (5064 in a rod; table 5270 / 5060).</p><p><b>Try:</b> double h: f_c halves (B′ ∝ h³, m″ ∝ h). This is the dip in the sound-insulation curve of lecture 12. Push the frequency up until the thin-plate check fails: the formulas stop holding there.</p>`;
  renderMath(b.note);
}

/* ===== L12 · the noisy factory (sheet "Problems 11" P2, T18 B) ===== */
function factoryX(p) {                       // p: {L1, R, S, r, Lmeas, Llim, aNew} for the 16×16×14 m hall, T = 2.5 s, ceiling 256 m² at α 0.05
  const db = (x) => 10 * Math.log10(x), pw = (L) => Math.pow(10, L / 10);
  const Lwin = p.L1 - p.R - db(8 * Math.PI * p.r * p.r / p.S);
  const bgP = pw(p.Lmeas) - pw(Lwin), Lbg = bgP > 0 ? db(bgP) : -Infinity;
  const allowP = pw(p.Llim) - (bgP > 0 ? bgP : 0), Lallow = allowP > 0 ? db(allowP) : -Infinity;
  const V = 16 * 16 * 14, Aold = 55.3 * V / (CX * 2.5), Anew = Aold + 256 * (p.aNew - 0.05), dLc = db(Anew / Aold);
  const need = Lwin - Lallow;
  return { Lwin, Lbg, Lallow, need, Aold, Anew, dLc, Rnew: p.R + need - dLc };
}

function benchFactory12() {
  const b = bench("bench-factory12", "A noisy factory: how good must the new windows be?", "lecture 12 · sheet problem 2 · toolkit T18 B"); if (!b) return;
  const st = { L1: 89, R: 17, S: 32, r: 40, Lmeas: 43, Llim: 40, aNew: 0.85 };
  for (const [k, label, min, max, step, unit, dom] of [["L1", "level inside the hall L₁", 70, 110, 1, "dB(A)", "ac"], ["R", "today's window R", 5, 40, 1, "dB", "el"], ["S", "window area S", 2, 100, 1, "m²", "me"], ["r", "distance to the neighbour r", 5, 200, 1, "m", "ac"], ["Lmeas", "measured at the neighbour", 30, 60, 0.5, "dB(A)", "ac"], ["Llim", "allowed at the neighbour", 30, 55, 0.5, "dB(A)", "warn"], ["aNew", "new ceiling α (256 m², was 0.05)", 0.05, 1, 0.01, "", "me"]])
    slider(b.ctl, { label, min, max, step, value: st[k], unit, dom, fmt: v => k === "aNew" ? v.toFixed(2) : String(v), onchange: v => { st[k] = v; upd(); } });
  const ro = readouts(b.ctl, [{ id: "w", label: "window path now L₁ − R − 10log(8πr²/S)", dom: "el" }, { id: "bg", label: "background = 43 dB minus the window share", dom: "ac" }, { id: "al", label: "window share allowed (limit minus background)", dom: "warn" }, { id: "c", label: "ceiling: A 231 → … m², inside lower by", dom: "me" }, { id: "rn", label: "R the new windows need", dom: "el" }]);
  const plot = new Plot(b.plot, { h: 240, xlog: false, xmin: 0.05, xmax: 1, ymin: 10, ymax: 40, xlabel: "new ceiling absorption α", xfmt: v => v.toFixed(2), ylabel: "R the new windows need (dB)", yfmt: v => v.toFixed(1), yunit: " dB" });
  function upd() {
    const r = factoryX(st), as = linspace(0.05, 1, 96);
    plot.set({ series: [{ name: "needed R", color: DOMC.el, pts: as.map(a => [a, factoryX({ ...st, aNew: a }).Rnew]) }], markers: [{ x: st.aNew, y: r.Rnew, label: `${r.Rnew.toFixed(1)} dB`, color: DOMC.el }] });
    const ok = isFinite(r.Lbg) && isFinite(r.Lallow);
    ro({ w: `${r.Lwin.toFixed(1)} dB(A)`, bg: isFinite(r.Lbg) ? `${r.Lbg.toFixed(1)} dB(A)` : "none: the windows explain it all", al: isFinite(r.Lallow) ? `${r.Lallow.toFixed(1)} dB(A) → ${r.need.toFixed(1)} dB less` : "impossible: background alone is over the limit", c: `${r.Anew.toFixed(0)} m², ${r.dLc.toFixed(1)} dB`, rn: ok ? `${r.Rnew.toFixed(1)} dB` : "—" });
  }
  upd();
  b.note.innerHTML = `<p>Diffuse field inside, a half-space point source outside (the windows radiate into Q = 2): <span class="m">L_2=L_1-R-10\\log(8\\pi r^2/S)</span>. Start values are the sheet: the windows put <b>41.0 dB(A)</b> at 40 m, so the measured 43 dB(A) hides <b>38.7 dB(A)</b> of background that no window can remove. The window share must fall to 34.2 dB(A), 6.8 dB less. The absorbing ceiling adds the <i>change</i> in absorption, 256·(0.85 − 0.05) = 205 m², to the 231 m² the hall has (A = 55.3V/cT): 2.8 dB lower inside. So the windows only need 4 dB more: <b>R = 21 dB</b>, as the official solution.</p><p><b>Try:</b> raise the background (measured 44 dB): the job gets much harder, because the limit is close to the background. Set the ceiling α back to 0.05 to see what the ceiling saves.</p>`;
  renderMath(b.note);
}

/* ===== L12 · the R_w shifter (ISO 717-1, T18 C) ===== */
const RW_F = [100, 125, 160, 200, 250, 315, 400, 500, 630, 800, 1000, 1250, 1600, 2000, 2500, 3150];
const RW_REF52 = [33, 36, 39, 42, 45, 48, 51, 52, 53, 54, 55, 56, 56, 56, 56, 56];
const rwShortfallX = (R, pos) => RW_REF52.reduce((a, v, i) => a + Math.max(v + pos - 52 - R[i], 0), 0);
function rwX(R) {                            // highest curve position (value at 500 Hz) with shortfalls ≤ 32 dB
  for (let pos = 120; pos >= 0; pos--) if (rwShortfallX(R, pos) <= 32) return { Rw: pos, sum: rwShortfallX(R, pos) };
  return { Rw: NaN, sum: NaN };
}

function benchRw12() {
  const b = bench("bench-rw12", "R_w: slide the reference curve until the shortfalls reach 32 dB", "lecture 12 · ISO 717-1 · toolkit T18 C"); if (!b) return;
  const presets = [["Week 12 extra 12", [37.0, 36.8, 33.0, 32.2, 35.1, 38.1, 41.2, 44.1, 47.2, 50.3, 53.2, 56.1, 59.3, 62.2, 65.1, 68.1]],
    ["10 cm concrete (wall model)", RW_F.map(f => singleWall(f, { h: 0.10, rhoM: 2300, E: 2.6e10, nu: 0.2, eta: 0.02 }).R)],
    ["12.5 mm gypsum board (model)", RW_F.map(f => singleWall(f, { h: 0.0125, rhoM: 800, E: 2.5e9, nu: 0.3, eta: 0.02 }).R)]];
  const st = { R: presets[0][1].slice(), pos: 52 };
  const chips = h("div", { class: "chips" });
  presets.forEach(([n, R], i) => chips.append(h("button", { type: "button", class: "chip el" + (i === 0 ? " on" : ""), onclick: (e) => { st.R = R.slice(); chips.querySelectorAll(".chip").forEach(x => x.classList.toggle("on", x === e.target)); upd(); } }, n)));
  b.ctl.append(chips);
  const sp = slider(b.ctl, { label: "reference curve position (its value at 500 Hz)", min: 20, max: 80, step: 1, value: st.pos, unit: "dB", dom: "ac", fmt: v => v.toFixed(0), onchange: v => { st.pos = v; upd(); } });
  const fit = h("button", { type: "button", class: "chip ac" }, "jump to R_w");
  fit.addEventListener("click", () => { st.pos = rwX(st.R).Rw; sp.set(st.pos); upd(); });
  b.ctl.append(h("div", { class: "chips" }, fit));
  const ro = readouts(b.ctl, [{ id: "sum", label: "sum of shortfalls at this position", dom: "warn" }, { id: "ok", label: "≤ 32 dB?" }, { id: "rw", label: "R_w (highest position that passes)", dom: "ac" }]);
  const plot = new Plot(b.plot, { h: 280, xmin: 80, xmax: 4000, ymin: 0, ymax: 90, xticks: [100, 250, 500, 1000, 2000, 3150].map(v => ({ v, l: hz(v) })), xlabel: "third-octave band", ylabel: "R (dB)", yfmt: v => v.toFixed(1), yunit: " dB" });
  function upd() {
    const sum = rwShortfallX(st.R, st.pos), rw = rwX(st.R);
    const ref = RW_REF52.map((v, i) => [RW_F[i], v + st.pos - 52]);
    const short = RW_F.map((f, i) => ({ f, d: RW_REF52[i] + st.pos - 52 - st.R[i] })).filter(x => x.d > 0);
    plot.set({ series: [{ name: "R of the wall", color: DOMC.el, pts: RW_F.map((f, i) => [f, st.R[i]]) }, { name: "ISO 717 reference curve", color: DOMC.ac, pts: ref }],
      markers: short.map(x => ({ x: x.f, y: st.R[RW_F.indexOf(x.f)], color: DOMC.warn })), vlines: [{ x: 500, label: "500 Hz", color: DOMC.ink3 }] });
    ro({ sum: `${sum.toFixed(1)} dB in ${short.length} bands`, ok: sum <= 32 ? "yes: may go higher?" : "no: move it down", rw: `${rw.Rw} dB (shortfalls ${rw.sum.toFixed(1)} dB)` });
  }
  upd();
  b.note.innerHTML = `<p>R_w is one number for 16 third-octave bands (100–3150 Hz). Shift the reference curve in 1 dB steps; at each position add up the <b>shortfalls</b>, the dB by which R falls <i>below</i> the curve (circled bands); bands where R is above it count nothing. The highest position with a sum of at most <b>32 dB</b> wins, and R_w is the curve's value at 500 Hz. Week 12 extra 12: at 49 the sum is over 32, at <b>48 it is 31.1 dB, so R_w = 48 dB</b>.</p><p><b>Try:</b> the concrete model: its coincidence dip at 189 Hz sits right where the curve is low, so it costs little. Gypsum's dip at 2.6 kHz falls under the flat top of the curve and pulls R_w down. Impact sound L_n,w is the mirror image: a falling curve, deviations where L_n is <i>above</i> it, lower is better.</p>`;
  renderMath(b.note);
}

/* ===== L9 · roex filter, off-frequency masking, ERB number (T19 A–C) ===== */
const erbX = (f) => 24.7 * (4.37 * f / 1000 + 1);
const roexW = (f, fc) => { const p = 4 * fc / erbX(fc), g = Math.abs(f - fc) / fc; return (1 + p * g) * Math.exp(-p * g); };
const camX = (f) => 21.4 * Math.log10(4.37 * f / 1000 + 1);
function roexX(p) {                          // p: {fc, fm, Lm, k}
  const E = erbX(p.fc), pp = 4 * p.fc / E, W = roexW(p.fm, p.fc);
  return { E, p: pp, bw3: 2 * 1.678 * p.fc / pp, WdB: 10 * Math.log10(W), Ls: p.Lm + 10 * Math.log10(W) + 10 * Math.log10(p.k), camC: camX(p.fc), camM: camX(p.fm) };
}

function benchRoex9() {
  const b = bench("bench-roex9", "The roex auditory filter: masking off frequency, and the ERB-number scale", "lecture 9 · §5–6 · toolkit T19 A–C"); if (!b) return;
  const st = { fc: 1000, fm: 1200, Lm: 70, k: 0.3 };
  slider(b.ctl, { label: "signal / filter centre <b>f_c</b>", min: 100, max: 10000, value: st.fc, log: true, dom: "el", fmt: v => hz(v), onchange: v => { st.fc = v; upd(); } });
  slider(b.ctl, { label: "masker at <b>f_c × </b>", min: 0.5, max: 2, step: 0.01, value: st.fm / st.fc, dom: "ac", fmt: v => v.toFixed(2), onchange: v => { st.ratio = v; upd(); } });
  slider(b.ctl, { label: "masker level (narrowband)", min: 20, max: 100, step: 1, value: st.Lm, unit: "dB SPL", dom: "ac", fmt: v => v.toFixed(0), onchange: v => { st.Lm = v; upd(); } });
  st.ratio = 1.2;
  const ro = readouts(b.ctl, [{ id: "erb", label: "ERB and p = 4f_c/ERB", dom: "el" }, { id: "bw", label: "3 dB bandwidth (0.84 ERB)" }, { id: "w", label: "filter gain at the masker W(g)", dom: "ac" }, { id: "ls", label: "masked threshold L_m + 10log W + 10log k", dom: "ac" }, { id: "cam", label: "ERB number of f_c / masker → apart", dom: "me" }]);
  const plot = new Plot(b.plot, { h: 260, xmin: 50, xmax: 20000, ymin: -60, ymax: 3, xlabel: "frequency", ylabel: "filter gain (dB)", yfmt: v => v.toFixed(1), yunit: " dB" });
  const plot2 = new Plot(b.plot, { h: 190, xmin: 20, xmax: 20000, ymin: 0, ymax: 45, xlabel: "frequency", ylabel: "ERB number (Cam)", yfmt: v => v.toFixed(1), yunit: " Cam" });
  function upd() {
    st.fm = st.fc * st.ratio;
    const r = roexX(st), fs = logspace(st.fc / 2.2, st.fc * 2.2, 400);
    plot.set({ xmin: st.fc / 2.2, xmax: st.fc * 2.2, series: [{ name: "roex W(g) = (1+pg)e^(−pg)", color: DOMC.el, pts: fs.map(f => [f, 10 * Math.log10(roexW(f, st.fc))]) },
      { name: "rectangle of width ERB", color: DOMC.ink3, thin: true, pts: fs.map(f => [f, Math.abs(f - st.fc) <= r.E / 2 ? 0 : -60]) }],
      vlines: [{ x: st.fm, label: "masker", color: DOMC.ac }], markers: [{ x: st.fm, y: r.WdB, color: DOMC.ac }] });
    const ff = logspace(20, 20000, 300);
    plot2.set({ series: [{ name: "E = 21.4 log(4.37F + 1)", color: DOMC.me, pts: ff.map(f => [f, camX(f)]) }], markers: [{ x: st.fc, y: r.camC, label: `${r.camC.toFixed(1)}`, color: DOMC.el }, { x: st.fm, y: r.camM, color: DOMC.ac }] });
    const dE = r.camM - r.camC;
    ro({ erb: `${r.E.toFixed(1)} Hz, p = ${r.p.toFixed(1)}`, bw: `${r.bw3.toFixed(0)} Hz`, w: `${r.WdB.toFixed(1)} dB`, ls: `${r.Ls.toFixed(1)} dB SPL`, cam: `${r.camC.toFixed(1)} / ${r.camM.toFixed(1)} → ${dE.toFixed(2)} ERB ≈ ${(0.89 * Math.abs(dE)).toFixed(2)} mm` });
  }
  upd();
  b.note.innerHTML = `<p>The rounded-exponential filter <span class="m">W(g)=(1+pg)e^{-pg}</span>, <span class="m">g=|f-f_c|/f_c</span>, has the same ERB as a rectangle when <span class="m">p=4f_c/\\mathrm{ERB}</span>: <b>p = 30.2 at 1 kHz</b>, and its 3 dB bandwidth is 0.84 ERB (111 Hz). A narrowband masker away from f_c is attenuated by W before it masks: start values (70 dB at 1.2 kHz, signal at 1 kHz, k = 0.3) give W = −17.7 dB and a masked threshold of <b>47.0 dB SPL</b>. The ERB-number scale counts filters: <span class="m">E=21.4\\log_{10}(4.37F+1)</span>, F in kHz: 15.6 at 1 kHz, <b>41.7 ERBs up to 20 kHz</b>, about 0.89 mm of basilar membrane each (37 mm).</p><p><b>Try:</b> masker at 0.85× and 0.90× of 1 kHz (2022 MC14: 850 and 900 Hz): 0.42 ERB apart, the same filter, so they beat rather than sound as two tones. This symmetric roex cannot show the upward spread of masking; real filters broaden on the low side at high levels.</p>`;
  renderMath(b.note);
}

/* ===== Quick tables (from tables.js, a copy of Exam/formulas/src/tables.js) ===== */
function renderQuickTablesX() {
  const root = document.getElementById("quick-tables"); if (!root || !window.TABLES) return;
  for (const t of TABLES.build()) {
    const card = h("div", { class: "qt-card", id: `qt-${t.id}` });
    card.append(h("h4", {}, t.title));
    if (t.note) card.append(h("p", { class: "small" }, t.note));
    const tbl = h("table");
    tbl.append(h("tr", {}, ...t.head.map(c => h("th", {}, c))));
    t.rows.forEach((r, i) => tbl.append(h("tr", { class: t.bold && t.bold[i] ? "bold" : "" }, ...r.map(c => h("td", {}, c)))));
    card.append(h("div", { class: "table-wrap" }, tbl));
    root.append(card);
  }
}

document.addEventListener("DOMContentLoaded", () => { benchSprings11(); benchIsoDesign11(); benchFactory12(); benchRw12(); benchRoex9(); renderQuickTablesX(); renderMath(); });
