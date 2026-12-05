// node test.js: every formula solved for every variable, plus spot values from the course examples and the exams.
'use strict';
const { TOPICS, CONSTANTS, COURSE_DIR, EXAM_NOTES } = require('./src/formulas.js');
const E = require('./src/engine.js');
const C = require('./src/calc.js');
const { samplePoint, consts } = require('./sample.js');
let pass = 0, fail = 0;
const ok = (cond, msg) => { if (cond) pass++; else { fail++; console.log('FAIL', msg); } };
const close = (a, b, tol, msg) => ok(Number.isFinite(a) && Math.abs(a - b) <= tol * Math.max(1, Math.abs(b)), `${msg}: got ${a}, want ${b}`);

// 1. round trip: a consistent sample point, then every other variable solved back from the rest
const keys = new Set();
for (const T of TOPICS) {
  ok(!keys.has(T.id), `duplicate topic id ${T.id}`); keys.add(T.id);
  for (const k of Object.keys(T.vars)) ok(!(k in CONSTANTS), `${T.id}: variable ${k} shadows a constant`);
  T.formulas.forEach((F, i) => {
    for (const k of F.vars) ok(k in T.vars, `${T.id}/${F.name}: unknown variable ${k}`);
    ok(new RegExp('\\b' + F.vars[0] + '\\b').test(F.txt), `${T.id}/${F.name}: txt lacks ${F.vars[0]}`);
    const vals = samplePoint(T, F, i);
    if (!vals) { ok(false, `${T.id}/${F.name}: no sample point`); return; }
    ok(Math.abs(F.f(Object.assign({}, consts, vals))) < 1e-6 * Math.max(1, ...F.vars.map(k => Math.abs(vals[k]))), `${T.id}/${F.name}: residual at the sample`);
    for (const k of F.vars.slice(1)) {
      if ((T.vars[k][3] || 'pos') === 'int') continue;
      const want = vals[k];
      const rest = Object.assign({}, consts, vals); delete rest[k];
      const roots = E.solve1(x => F.f(Object.assign({}, rest, { [k]: x })), T.vars[k][3]);
      ok(roots.some(x => Math.abs(x - want) <= 1e-5 * Math.max(1, Math.abs(want))), `${T.id}/${F.name}: solve ${k} back (want ${want}, got ${roots})`);
    }
  });
}

// 2. spot values: course examples (Rashid) and the sample exams, as worked in the topic notes
const topic = id => TOPICS.find(t => t.id === id);
const run = (id, given) => E.propagate(topic(id), given, consts).values;
let v = run('wave', { Ip: 100, T0: 10e-3, T: 20e-3 });
close(v.Iav_s, 31.83, 1e-3, '2023 Q1c half-sine average'); close(v.Irms_s, 50, 1e-6, '2023 Q1c half-sine rms');
v = run('wave', { Ip: 100, T0: 20e-3, T: 20e-3 });
close(v.Iav_s, 63.66, 1e-3, 'full-wave average'); close(v.Irms_s, 70.71, 1e-3, 'full-wave rms');
v = run('diode', { trr: 6e-6, SF: 0.5, didt: 80e6 });
close(v.IRR, 320, 1e-6, '2023 Q1d IRR'); close(v.QRR, 960e-6, 1e-6, '2023 Q1d QRR');
v = run('diode', { Is: 1e-15, n: 1, VT: 0.025, VD: 1 });
close(v.ID, 235.385, 1e-4, '2022 Q1d I at 1 V');
v = run('diode', { TK: 298.15 });
close(v.VT, 0.025693, 1e-4, 'VT at 25 °C');
v = run('diode', { VDt: 5000, Rsh: 100e3, IS1: 30e-3, IS2: 35e-3 });
close(v.VD1, 2750, 1e-6, 'A2.1a VD1'); close(v.VD2, 2250, 1e-6, 'A2.1a VD2');
v = run('diode', { VDt: 5000, R1: 100e3, IS1: 30e-3, IS2: 35e-3 });
close(v.R2, 125e3, 1e-6, 'A2.1b R2 for R1 = 100 k');
v = run('diode', { Vs: 0, Vc0: 220, C: 20e-6, L: 80e-6 });
close(Math.abs(v.IpLC), 110, 1e-6, 'A2.4 peak'); close(v.t1, 125.66e-6, 1e-4, 'A2.4 time'); close(v.Vcf, -220, 1e-6, 'A2.4 final');
v = run('rect1', { Vm: 230, R: 10 });
close(v.Vdc, 146.42, 1e-4, '2023 Q2a Vdc'); close(v.eta, 0.8106, 1e-3, 'η'); close(v.FF, 1.1107, 1e-4, 'FF'); close(v.RF, 0.4834, 1e-3, 'RF');
close(v.TUF, 0.8106, 1e-3, 'TUF bridge'); close(v.CF, Math.SQRT2, 1e-6, 'CF'); close(v.PF, 1, 1e-9, 'PF'); close(v.TUFct, 0.5732, 1e-3, 'TUF centre-tap');
v = run('rectRL', { Vs: 230, f: 50, R: 2.5, L: 6.5e-3, E: 10 });
close(v.I0, 62.53, 1e-3, '2022 Q2c I0');
v = run('rectRL', { Vs: 120, f: 60, R: 2.5, L: 6.5e-3, E: 10 });
close(v.I0, 32.8, 2e-3, 'Rashid ex 3.? I0 at 60 Hz (32.8 A)');
v = run('rectRL', { th: 30 }); close(v.xb, 0.4368, 1e-3, 'boundary at 30°');
v = run('rectRL', { Ia: 1 }); close(v.HFi, 0.4834, 1e-3, 'HF square wave'); close(v.PFi, 0.9003, 1e-3, 'PF square wave');
v = run('rect3', { Vm: 1, R: 1 });
close(v.Vdc, 1.654, 1e-3, '3ph Vdc'); close(v.eta, 0.9983, 1e-3, '3ph η'); close(v.RF, 0.04, 2e-2, '3ph RF'); close(v.TUF, 0.9542, 1e-3, '3ph TUF');
close(v.Idrms / v.Im, 0.5518, 1e-3, 'diode rms'); close(v.Is / v.Im, 0.7804, 1e-3, 'line rms');
v = run('rect3', { Vm: 1, q: 6 }); close(v.Vdcq, 0.9549, 1e-3, '6-phase star');
v = run('chopper', { Vs: 220, R: 10, L: 15e-3, f: 50e3, k: 0.8, E: 20 });
close(v.I1, 15.577, 1e-4, '2023 Q3b I1'); close(v.I2, 15.623, 1e-4, '2023 Q3b I2'); close(v.Ia, 15.6, 1e-6, '2023 Q3b Ia');
close(v.dImax, 0.0733, 2e-3, '2023 Q3b worst ripple'); close(v.Ri, 17.63, 1e-3, '2023 Q3b Ri');
v = run('chopper', { Vs: 230, R: 10, L: 10e-3, f: 10e3, k: 0.5, E: 0 });
close(v.I1, 11.213, 1e-4, '2022 Q3 I1'); close(v.I2, 11.787, 1e-4, '2022 Q3 I2'); close(v.dI, 0.575, 1e-3, '2022 Q3 ripple'); close(v.Ri, 40, 1e-3, '2022 Q3 Ri');
v = run('chopper', { Vs: 220, R: 5, L: 7.5e-3, f: 1e3, k: 0.5, E: 0 });
close(v.I1, 18.37, 1e-3, 'A5.2 I1'); close(v.I2, 25.63, 1e-3, 'A5.2 I2'); close(v.IR, 15.63, 2e-3, 'A5.2 IR (sqrt(k)*Io)');
v = run('chopper', { Vs: 218, k: 0.5 }); close(v.V1, 98.13, 1e-3, 'A5.1 fundamental');
v = run('chopper', { Vs: 10, f: 1e3, R: 5, L: 6.5e-3, E: 0, k: 0.5 }); close(v.I1u, 3.64, 2e-3, 'A5.4 I1'); close(v.I2u, 4.41, 2e-3, 'A5.4 I2');
v = run('buck', { Vs: 12, Va: 5, f: 25e3, L: 150e-6, C: 220e-6, Ia: 1.25 }); close(v.k, 0.41667, 1e-4, 'buck k');
v = run('boost', { Vs: 5, Va: 15, f: 25e3, L: 150e-6, R: 15 / 0.5 }); close(v.Lc, 44.4e-6, 2e-3, 'A3.6 boost Lc (corrected)');
v = run('buckboost', { Vs: 12, k: 0.25, f: 25e3, L: 150e-6, R: 4 / 1.25 }); close(v.Va, 4, 1e-9, 'A3.7 |Va|'); close(v.Lc, 36e-6, 1e-3, 'A3.7 Lc (corrected)');
v = run('inv1', { nb: 1, Vs: 48, R: 2.4 }); close(v.Vo1, 21.61, 1e-3, 'A6.1 Vo1'); close(v.Po, 240, 1e-6, 'A6.1 Po'); close(v.THDv, 0.4834, 1e-3, 'THD sq');
v = run('inv1', { nb: 2, Vs: 48, R: 5 }); close(v.Vo1, 43.22, 1e-3, '2022 Q4c Vo1 (full)'); close(v.Po, 460.8, 1e-6, '2022 Q4c Po'); close(v.Is, 9.6, 1e-6, '2022 Q4c Is');
v = run('inv3', { Vs: 220 }); close(v.VL, 179.63, 1e-4, 'A6.4 VL'); close(v.VL1, 171.53, 1e-4, 'A6.4 VL1'); close(v.THDL, 0.3108, 1e-3, '3ph THD');
v = run('pwm', { Vs: 1, n: 3, a1: 23.62, a2: 33.30 }); close(v.Bn / (4 / (3 * Math.PI)), 0, 2e-3, 'A6.5 notch kills the 3rd');
v = run('pwm', { Vs: 600, Vref: 300, Ts: 1e-4, thv: 30 }); close(v.T1, v.T2, 1e-9, 'SVPWM symmetric at 30°');
v = run('multi', { m: 5, Vdc: 400 }); close(v.Em, 100, 1e-9, 'Em'); close(v.Nd, 12, 1e-9, 'clamping diodes 5-level'); close(v.Nsw, 8, 1e-9, 'switches 5-level');
v = run('multi', { s: 3 }); close(v.m, 7, 1e-9, '7-level = 3 bridges');
v = run('ctrl1', { Vp: 220, ntr: 2, alpha: 45 }); close(v.Vdc, 70.03, 1e-3, '2022 Q6c Vdc'); close(v.Vrms, 110, 1e-6, '2022 Q6c Vrms'); close(v.DF, 0.7071, 1e-3, 'DF'); close(v.Vn, Math.cos(Math.PI / 4), 1e-6, 'Vn');
v = run('ctrl1', { Vp: 220, ntr: 1, alpha: 45, R: 10 }); close(v.VdcR, 169.06, 1e-4, '2023 Q3d Vdc'); close(v.VrmsR, 209.77, 1e-4, '2023 Q3d Vrms');
v = run('ctrl1', { Vp: 220, ntr: 1, alpha: 30, R: 10 }); close(v.VdcR, 184.80, 1e-4, '2022 Q5f Vdc'); close(v.VrmsR, 216.81, 1e-4, '2022 Q5f Vrms');
v = run('ctrl1', { Ia: 1, alpha: 45 }); close(v.PF, 0.6366, 1e-3, 'PF'); close(v.HF, 0.4834, 1e-3, 'HF');
v = run('ctrl1', { Vp: 120, ntr: 1, f: 60, R: 0.5, L: 6.5e-3, E: 10, alpha: 60 }); close(v.ILo, 49.34, 1e-3, 'A7.2 ILo (Rashid, 60 Hz)');
v = run('ctrl1', { Vp: 120, ntr: 1, f: 60, R: 0.5, L: 6.5e-3, E: 10, ILo: 0 }); close(v.alpha, 73.23, 1e-3, 'A7.2 critical α (Rashid, 60 Hz)');
v = run('ctrl1', { Vp: 120, ntr: 1, f: 50, R: 0.5, L: 6.5e-3, E: 10, ILo: 0 }); close(v.alpha, 71.03, 1e-3, 'A7.2 critical α at 50 Hz');
v = run('ctrl3', { Vm: 1, alpha: 0, Ia: 1 }); close(v.Vdc, 1.654, 1e-3, '3ph Vdc α=0'); close(v.PF, 0.9549, 1e-3, '3ph PF'); close(v.HF, 0.3108, 1e-3, '3ph HF');
v = run('thyr', { Vs: 220, didt: 100e6 }); close(v.Ls, 2.2e-6, 1e-9, 'di/dt inductor');
v = run('acctrl', { Vs: 120, R: 10, alpha: 90 }); close(v.Vo, 84.85, 1e-4, 'A7.9 Vo'); close(v.PF, 0.7071, 1e-4, 'A7.9 PF'); close(v.IA, 2.70, 1e-3, 'A7.9 IA'); close(v.IR, 6.00, 1e-4, 'A7.9 IR');
v = run('acctrl', { Vs: 230, f: 50, R: 10, L: 30e-3, alpha: 60 }); close(v.th, 43.30, 1e-4, 'AC RL theta'); close(v.beta, 222.49, 1e-4, 'AC RL beta'); close(v.VoL, 216.01, 1e-4, 'AC RL Vo');
v = run('acctrl', { Vs: 1, alpha: 60 }); close(v.Vo3, 0.84068, 1e-4, '3φ star 60°');
v = run('acctrl', { Vs: 1, alpha: 90 }); close(v.Vo3, 0.54153, 1e-4, '3φ star 90°');
v = run('acctrl', { Vs: 230, non: 25, moff: 75 }); close(v.VoOn, 115, 1e-9, 'on-off Vo'); close(v.PFon, 0.5, 1e-9, 'on-off PF');

// 3. harmonic tables
let r = C.invload({ Vs: 230, nb: 2, R: 10, L: 0.05, C: 200e-6, f: 50, nmax: 1999 });
close(r.I1, 20.70, 1e-3, '2023 Q4c Io1'); close(r.THDi, 0.0837, 2e-3, '2023 Q4c THD'); close(r.P0, 4316, 1e-3, '2023 Q4c P0'); close(r.P01, 4286, 1e-3, '2023 Q4c P01');
close(r.Is, 18.77, 1e-3, '2023 Q4c Is'); close(r.IQrms, 14.69, 1e-3, '2023 Q4c IQ rms'); close(r.peak, 29.27, 2e-3, '2023 Q4c peak'); close(r.sum9, 32.94, 2e-3, '2023 Q4c Rashid peak');
close(r.THDv, 0.4834, 1e-3, 'square-wave THD (exact rms)'); close(r.DFv, 0.0380, 2e-3, 'square-wave DF');
r = C.invload({ Vs: 220, R: 5, L: 23e-3, f: 60, nmax: 1999, three: true }); close(r.THDv, 0.3108, 1e-3, 'six-step THD'); close(r.I1, 0.4502 * 220 / Math.hypot(5, 2 * Math.PI * 60 * 23e-3), 2e-3, 'A6.4-type fundamental line current (60 Hz)');
const el = C.eliminate(5, 0.8);
[6.57, 18.94, 27.18, 45.14, 62.24].forEach((a, j) => close(el.angles[j], a, 1e-3, `A6.7 angle ${j + 1}`));
const st = C.stair(1, el.angles, 999); close(st.B1, 0.8 * 4 * 5 / Math.PI, 1e-9, 'A6.7 B1');

// 4. input parser
close(E.parseInput('220*sqrt(2)'), 311.127, 1e-6, 'expression');
close(E.parseInput('2.2k'), 2200, 0, 'k suffix');
close(E.parseInput('80e6'), 8e7, 0, 'exponent');
close(E.parseInput('50mH'), 0.05, 1e-15, 'mH');
close(E.parseInput('200uF'), 200e-6, 1e-18, 'uF');
close(E.parseInput('200 µF'), 200e-6, 1e-18, 'µF with space');
close(E.parseInput('200μF'), 200e-6, 1e-18, 'Greek mu');
close(E.parseInput('6us'), 6e-6, 1e-18, 'us');
close(E.parseInput('15e-3'), 0.015, 1e-15, 'exponent with minus');
close(E.parseInput('10Ω'), 10, 0, 'ohm sign');
close(E.parseInput('2.2kΩ'), 2200, 1e-9, 'kOhm');
close(E.parseInput('50Hz'), 50, 0, 'Hz');
close(E.parseInput('50 kHz'), 50e3, 1e-9, 'kHz');
close(E.parseInput('230 V'), 230, 0, 'V');
close(E.parseInput('80%'), 0.8, 1e-15, 'percent');
close(E.parseInput('45°'), 45, 0, 'degree');
close(E.parseInput('220*sqrt(2) V'), 311.127, 1e-3, 'expression with unit');
close(E.parseInput('2M'), 2e6, 0, 'M suffix');
close(E.parseInput('1e9'), 1e9, 0, 'big exponent');
if (!Number.isNaN(E.parseInput('5mx'))) { console.log('FAIL junk accepted'); process.exitCode = 1; }
if (E.matlabInput('6us') !== '6e-6' || E.matlabInput('50kHz') !== '50000' || E.matlabInput('50mH') !== '0.05' || E.matlabInput('220*sqrt(2)') !== '220*sqrt(2)') { console.log('FAIL matlabInput', E.matlabInput('50mH')); process.exitCode = 1; }
ok(Number.isNaN(E.parseInput('alert(1)')), 'rejects code');

// 5. every Obsidian link points at an existing note (the exam notes may still be on their way)
const fs = require('fs');
for (const T of TOPICS) for (const [, rel] of T.notes || []) ok(fs.existsSync(COURSE_DIR + rel), `missing note ${rel}`);
for (const [, rel] of EXAM_NOTES) if (!fs.existsSync(COURSE_DIR + rel)) console.log('note: exam note not written yet:', rel);
ok(TOPICS.every(T => (T.notes || []).length), 'every topic has notes');

console.log(`${pass} passed, ${fail} failed`);
process.exit(fail ? 1 : 0);
