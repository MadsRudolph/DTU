// One consistent sample point per formula, shared by test.js, gen_inverses.js and matlab_check.js.
// Inputs are drawn per domain from a seeded generator; the first draw where the formula's own unknown
// (vars[0]) has a real solution is kept, so every script checks the same point.
'use strict';
const { TOPICS, CONSTANTS } = require('./src/formulas.js');
const E = require('./src/engine.js');
const consts = Object.fromEntries(Object.entries(CONSTANTS).map(([k, v]) => [k, v.value]));

function rng(seed) { let s = seed >>> 0; return () => ((s = (s * 1664525 + 1013904223) >>> 0) / 4294967296); }
const DRAW = {
  pos: r => 0.3 + 3 * r(), any: r => -3 + 6 * r(), unit: r => 0.1 + 0.8 * r(), sym: r => -0.9 + 1.8 * r(),
  ge1: r => 1.1 + 3 * r(), deg90: r => 5 + 80 * r(), deg180: r => 5 + 170 * r(), degs: r => -80 + 160 * r(), int: r => 1 + 2 * Math.floor(3 * r()),
};
// formula-specific regimes (keys = topic/var0)
const FIX = {
  'diode/ID': v => { v.VD = 0.6 * v.n * v.VT; },
  'diode/VT': v => { v.TK = 300; },
  'diode/wr': v => { v.w0 = v.ad * 2; },
  'wave/RFx': v => { v.FF = 1.1 + v.FF; },
  'rect1/Vac': v => { v.Vrms = v.Vdc * 1.3; },
  'rect3/RF': v => { v.FF = 1.05 + v.FF; },
  'rectRL/HFi': v => { v.Is1 = 0.9 * v.Ia; },
  'ctrl1/HF': v => { v.Is1 = 0.9 * v.Ia; },
  'ctrl3/HF': v => { v.Is1 = 0.95 * v.Is; },
  'ctrl1/mu': v => { v.alpha = 30; v.Vm = 20 * v.Vm; },
  'ctrl3/mu': v => { v.alpha = 30; v.Vm = 20 * v.Vm; },
  'inv1/THDv': v => { v.Vo = 1.11 * v.Vo1; },
  'inv3/THDL': v => { v.VL = 1.05 * v.VL1; },
  'filter/RFc': v => { v.C = 3 * v.C; },
  'pwm/T0': v => { v.Ts = v.T1 + v.T2 + 1; },
  'multi/VDk': v => { v.m = v.kd + 2.5; },
  'thyr/IA': v => { v.al1 = 0.2; v.al2 = 0.3; },
  'acctrl/delta': v => { v.th = 15 + 0.6 * v.th; v.alpha = v.th + 10 + 0.5 * (170 - v.th - 10) * (v.alpha / 180); },
  'acctrl/Vo3': v => { v.alpha = v.alpha * 145 / 180; },
  'acctrl/VoL': v => { v.beta = v.alpha + 30; },
};

function samplePoint(T, F, i) {
  const r = rng(1000 + 97 * TOPICS.indexOf(T) + i);
  const lhs = F.vars[0];
  for (let trial = 0; trial < 60; trial++) {
    const vals = {};
    F.vars.slice(1).forEach(k => vals[k] = DRAW[T.vars[k][3] || 'pos'](r));
    if (FIX[`${T.id}/${lhs}`]) FIX[`${T.id}/${lhs}`](vals);
    const roots = E.solve1(x => F.f(Object.assign({}, consts, vals, { [lhs]: x })), T.vars[lhs][3]);
    if (roots.length) { vals[lhs] = roots[0]; return vals; }
  }
  return null;
}
module.exports = { samplePoint, consts };
