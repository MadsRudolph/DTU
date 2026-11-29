// Quick look-up tables for the 34840 exam. One source for the app page (widget "quicktables")
// and for the printable PDF / Obsidian note (gen_tables.js). Computed rows use c = 343, rho = 1.2.
(function (root) {
  'use strict';
  const L10 = Math.log10, PI = Math.PI;
  const r1 = x => (Math.round(x * 10) / 10).toFixed(1);
  const r2 = x => (Math.round(x * 100) / 100).toFixed(2);
  const fk = f => f >= 1000 ? (f / 1000) + 'k' : String(f);
  const c = 343, rho = 1.2, rc = rho * c;

  // course text Table 1.3.2 (A and C, third-octave nominal centres)
  const WEIGHT = [
    [20, -50.5, -6.2], [25, -44.7, -4.4], [31.5, -39.4, -3.0], [40, -34.6, -2.0], [50, -30.2, -1.3], [63, -26.2, -0.8], [80, -22.5, -0.5],
    [100, -19.1, -0.3], [125, -16.1, -0.2], [160, -13.4, -0.1], [200, -10.9, 0.0], [250, -8.6, 0.0], [315, -6.6, 0.0], [400, -4.8, 0.0],
    [500, -3.2, 0.0], [630, -1.9, 0.0], [800, -0.8, 0.0], [1000, 0.0, 0.0], [1250, 0.6, 0.0], [1600, 1.0, -0.1], [2000, 1.2, -0.2],
    [2500, 1.3, -0.3], [3150, 1.2, -0.5], [4000, 1.0, -0.8], [5000, 0.5, -1.3], [6300, -0.1, -2.0], [8000, -1.1, -3.0],
    [10000, -2.5, -4.4], [12500, -4.3, -6.2], [16000, -6.6, -8.5], [20000, -9.3, -11.2]];
  const OCTAVES = [31.5, 63, 125, 250, 500, 1000, 2000, 4000, 8000, 16000];

  // course text Table 6.3.1 (E, rho, nu; nu = 0.3 assumed where the table has none, marked *)
  const MATERIALS = [
    ['Steel', 2.0e11, 7800, 0.28, false], ['Aluminium', 7.1e10, 2700, 0.33, false], ['Glass', 6.0e10, 2400, 0.24, false],
    ['Concrete, dense', 2.6e10, 2300, 0.2, true], ['Concrete, light', 3.8e9, 1300, 0.3, true], ['Brick', 1.6e10, 2000, 0.3, true],
    ['Plaster (gypsum)', 7.0e9, 1200, 0.3, true], ['Plywood', 5.4e9, 600, 0.3, true], ['Chipboard', 4.6e9, 650, 0.3, true], ['Perspex', 5.6e9, 1200, 0.4, false]];

  function build() {
    const T = [];
    // 1. dB addition / subtraction
    const add = [], sub = [];
    for (let d = 0; d <= 20; d++) add.push([String(d), r1(10 * L10(1 + 10 ** (-d / 10)))]);
    for (let d = 1; d <= 15; d++) sub.push([String(d), r1(-10 * L10(1 - 10 ** (-d / 10)))]);
    T.push({ id: 'dbadd', title: 'Adding two incoherent levels', note: 'Add this to the higher level. Two equal: +3.0. N equal sources: +10 log N.',
      head: ['L₁ − L₂ (dB)', 'add (dB)'], rows: add });
    T.push({ id: 'dbsub', title: 'Subtracting background noise', note: 'Total − background = ΔL; subtract this from the total. Below 3 dB the measurement is unreliable.',
      head: ['L_tot − L_bg (dB)', 'subtract (dB)'], rows: sub });
    T.push({ id: 'coh', title: 'Two equal coherent tones', note: 'Same frequency, phase difference φ, relative to one tone alone: 10 log(2 + 2 cos φ).',
      head: ['φ (°)', 'change (dB)'], rows: [0, 30, 60, 90, 120, 150, 170, 180].map(p => [String(p), p === 180 ? '−∞' : r1(10 * L10(2 + 2 * Math.cos(p * PI / 180)))]) });
    T.push({ id: 'leq', title: 'L_eq of an on/off source', note: 'L_eq = L_on + 10 log(fraction of the time on).',
      head: ['fraction on', 'correction (dB)'], rows: [['1/2', 1 / 2], ['1/3', 1 / 3], ['1/4', 1 / 4], ['1/6 (4 h of 24)', 1 / 6], ['1/8', 1 / 8], ['1/10', 1 / 10], ['1/24 (1 h of 24)', 1 / 24]].map(([s, x]) => [s, r1(10 * L10(x))]) });
    // 2. weighting and bands
    T.push({ id: 'weight', title: 'A and C weighting, third-octave bands, with band edges', note: 'Weights: course text Table 1.3.2. Edges = nominal centre × 2^(∓1/6) (what the exams use); octave rows in bold in print.',
      head: ['f_c (Hz)', 'A (dB)', 'C (dB)', 'lower (Hz)', 'upper (Hz)'],
      rows: WEIGHT.map(([f, a, cw]) => [fk(f), r1(a), r1(cw), String(Math.round(f * 2 ** (-1 / 6) * 10) / 10), String(Math.round(f * 2 ** (1 / 6) * 10) / 10)]),
      bold: WEIGHT.map(([f]) => OCTAVES.includes(f)) });
    T.push({ id: 'oct', title: 'Octave bands', note: 'Edges = f_c/√2 … f_c·√2. Bandwidth 0.707 f_c (third octave 0.232 f_c). A and C at the octave centre.',
      head: ['f_c (Hz)', 'lower (Hz)', 'upper (Hz)', 'A (dB)', 'C (dB)'],
      rows: OCTAVES.map(f => { const w = WEIGHT.find(x => x[0] === f); return [fk(f), String(Math.round(f / Math.SQRT2)), String(Math.round(f * Math.SQRT2)), r1(w[1]), r1(w[2])]; }) });
    // 3. mass law
    const ms = [5, 10, 20, 50, 100, 200, 400], fs = [125, 250, 500, 1000, 2000, 4000];
    T.push({ id: 'masslaw', title: 'Mass law R₀ (normal incidence)', note: 'R₀ = 20 log(ωm/2ρc) = 20 log(f·m) − 42.4 dB. Field incidence: subtract 5 dB. Valid below f_c.',
      head: ['m (kg/m²)', ...fs.map(fk)], rows: ms.map(m => [String(m), ...fs.map(f => r1(20 * L10(2 * PI * f * m / (2 * rc))))]) });
    // 4. materials
    T.push({ id: 'mat', title: 'Materials: wave speed, mass and critical frequency', note: 'From course text Table 6.3.1. f_c·h = (c²/2π)√(12ρ_M(1−ν²)/E), so f_c = (this)/h. * ν = 0.3 assumed (not in the table); concrete 0.2 as in the exams.',
      head: ['material', 'ρ_M (kg/m³)', 'c_L plate (m/s)', 'm per mm (kg/m²)', 'f_c·h (Hz·m)', 'f_c at 10 mm', 'f_c at 100 mm'],
      rows: MATERIALS.map(([n, E, rM, nu, star]) => { const fch = c * c / (2 * PI) * Math.sqrt(12 * rM * (1 - nu * nu) / E); return [n + (star ? ' *' : ''), String(rM), String(Math.round(Math.sqrt(E / (rM * (1 - nu * nu))))), r2(rM / 1000), r1(fch), String(Math.round(fch / 0.01)), String(Math.round(fch / 0.1))]; }) });
    // 5. absorption
    T.push({ id: 'alpha', title: 'Typical absorption coefficients α', note: 'Course text Table 3.4.1 (diffuse field, octave bands).',
      head: ['material', '125', '250', '500', '1k', '2k', '4k'], rows: [
        ['Brick, bare concrete', '0.01', '0.02', '0.02', '0.02', '0.03', '0.04'], ['Parquet on studs', '0.16', '0.14', '0.11', '0.08', '0.08', '0.07'],
        ['Needle-punch carpet', '0.03', '0.04', '0.06', '0.10', '0.20', '0.35'], ['Window glass', '0.35', '0.25', '0.18', '0.12', '0.07', '0.04'],
        ['Curtain, half area, 100 mm gap', '0.10', '0.25', '0.55', '0.65', '0.70', '0.70']] });
    T.push({ id: 'persons', title: 'Absorption area of persons (m² each)', note: 'Course text Table 3.4.2. Week 7 uses 0.42 m² per seated student.',
      head: ['person', '125', '250', '500', '1k', '2k', '4k'], rows: [
        ['Standing, normal clothing', '0.12', '0.24', '0.59', '0.98', '1.13', '1.12'], ['Standing, overcoat', '0.17', '0.41', '0.91', '1.30', '1.43', '1.47'],
        ['Seated musician + instrument', '0.60', '0.95', '1.06', '1.08', '1.08', '1.08']] });
    T.push({ id: 'air', title: 'Air attenuation m (1/m) at 20 °C', note: 'Course text Table 3.4.3. Air absorption area = 4mV.',
      head: ['RH (%)', '1k', '2k', '4k', '8k'], rows: [
        ['40', '0.0011', '0.0026', '0.0072', '0.0237'], ['50', '0.0010', '0.0024', '0.0061', '0.0192'], ['60', '0.0009', '0.0023', '0.0056', '0.0162'],
        ['70', '0.0009', '0.0021', '0.0053', '0.0143'], ['80', '0.0008', '0.0020', '0.0051', '0.0133']] });
    T.push({ id: 'absorbers', title: 'Absorber rules of thumb', note: 'Porous layer works from c/4D up; membrane f_r ≈ 60/√(mL).',
      head: ['porous D (mm)', 'f = c/4D (Hz)', 'membrane m·L (kg/m)', 'f_r (Hz)'],
      rows: [[25, 0.05], [50, 0.1], [100, 0.2], [200, 0.5], [300, 1]].map(([D, mL]) => [String(D), String(Math.round(c / (4 * D / 1000))), String(mL), String(Math.round(Math.sqrt(rho * c * c / mL) / (2 * PI)))]) });
    // 6. constants per week
    T.push({ id: 'consts', title: 'Which ρ and c each sheet and exam used', note: 'The exam papers print ρ = 1.2, c = 343: use those. The weekly solutions vary; this explains last-digit differences.',
      head: ['source', 'ρ (kg/m³)', 'c (m/s)', 'ρc (Pa·s/m)', 'remark'], rows: [
        ['Exams 2022, 2023, 2024 (paper)', '1.2', '343', '411.6', '2023 P3 official numbers fit ρ ≈ 1.18; 2023 P1.2 sits on a resonance (c = 344 changes it 19 dB)'],
        ['Week 1–2 (plane waves)', '1.204', '343', '413', 'air at 20 °C, 101.3 kPa, γ = 1.401'],
        ['Week 3 (levels)', '—', '—', '—', 'no constants needed'],
        ['Week 4 (impedance, power)', '1.2', '343', '413 (rounded)', 'ρc = 413 in the plane-wave problems'],
        ['Week 5 (radiation)', '1.2', '344', '412.8', 'official solutions use 344'],
        ['Week 6 (rooms)', '1.2', '343', '411.6', 'Solution 6 prints 34.4 Hz for (1,0,0): a 344 slip'],
        ['Week 7 (absorbers)', '1.2', '344', '412.8', 'slide 36 uses ρc = 414'],
        ['Week 8 (loudspeakers)', '1.2', '343', '411.6', 'P1 uses 344 in L_I only'],
        ['Week 9–10 (hearing)', '—', '343 / 340', '—', 'ear canal uses 340'],
        ['Week 11 (vibration)', '—', '—', '—', 'g = 9.81 (P2) and 9.82 (P4)'],
        ['Week 12 (insulation)', '1.2', '343', '411.6', 'sheet uses 0.16V/T or 55.3V/cT']] });
    T.push({ id: 'refs', title: 'Reference values and handy numbers', note: '',
      head: ['quantity', 'value'], rows: [
        ['p₀ (air), p₀ (water)', '20 µPa, 1 µPa'], ['1 Pa rms', '94.0 dB'], ['I₀, W₀', '10⁻¹² W/m², 10⁻¹² W'], ['u₀ (velocity level)', '1 nm/s (some texts 50 nm/s)'],
        ['ρc air (1.2 × 343)', '411.6 Pa·s/m'], ['ρc² air', '1.41·10⁵ Pa'], ['ρc water', '1.48·10⁶ Pa·s/m'], ['Sabine 55.3/c', '0.161 (c = 343), 0.161 (344)'],
        ['c(T)', '20.05 √(T in K); 331.3 m/s at 0 °C'], ['ERB at 1 kHz', '132.6 Hz'], ['Greenwood base / apex', '20.5 kHz / 24 Hz (34 mm)'], ['g', '9.81 m/s²']] });
    return T;
  }

  const api = { build, WEIGHT, MATERIALS };
  if (typeof module === 'object' && module.exports) module.exports = api;
  else root.TABLES = api;
})(typeof self !== 'undefined' ? self : this);
