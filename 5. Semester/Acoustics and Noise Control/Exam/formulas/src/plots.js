// The plotkit functions (Exam/plotkit, on the MATLAB path via startup.m): one call = one figure + the key numbers.
// FUNCS feeds the "Plot functions" page; ON_PAGE puts the matching calls on each formula page, built from the
// page's own variable names so the line works right after the givens block of "Copy as MATLAB".
// call(v) gets the known values (given or worked out) and returns the MATLAB line.
(function () {
  const has = (v, ...ks) => ks.every(k => Number.isFinite(v[k]));
  const opt = (v, k, name = k) => has(v, k) ? `, ${name}=${k}` : '';

  const FUNCS = [
    { fn: 'ac_standing', title: 'Standing wave in front of a surface', topic: 'plane',
      sig: 'ac_standing(pi_, R, f)  |  …, d=0.6  |  …, c=344',
      example: 'ac_standing(0.4+0.4j, 0.9, 630, d=0.6)',
      what: '|p| and L_p against the distance from the reflecting surface (R may be complex). Prints p_max, p_min, L_max, L_min, s, α, the first minimum, and |p| at d.' },
    { fn: 'ac_twosource', title: 'Two coherent sources: level vs frequency', topic: 'interference',
      sig: 'ac_twosource(L1, L2, dr)  |  …, f=500  |  …, Phase=180',
      example: 'ac_twosource(80, 77, 0.5, f=500)',
      what: 'Total level at one point for a path difference Δr, with the incoherent sum dashed. Prints the in-phase maximum, the antiphase minimum and the first cancellation frequency.' },
    { fn: 'ac_floor', title: 'Monopole over a hard floor, and the dipole', topic: 'interference',
      sig: 'ac_floor(h)  |  …, f=200  |  …, d=0.2  |  ac_floor(NaN, d=0.2) = dipole only',
      example: 'ac_floor(0.5, f=200, d=0.2)',
      what: 'Radiated power relative to one free monopole: +3 dB low down over the floor, −20 dB/decade for an antiphase pair. Prints both at f.' },
    { fn: 'ac_transmissibility', title: 'Vibration isolation: transmissibility', topic: 'vibration',
      sig: 'ac_transmissibility(f0)  |  …, zeta=0.05  |  …, f=50',
      example: 'ac_transmissibility(10, zeta=0.05, f=50)',
      what: 'T in dB against frequency, isolation from √2·f₀. Prints T and the isolation at f, and T at resonance.' },
    { fn: 'ac_masslaw', title: 'Single panel: mass law and coincidence', topic: 'insulation',
      sig: 'ac_masslaw(m)  |  …, fc=1200, eta=0.01  |  …, f=500',
      example: 'ac_masslaw(20, fc=1200, eta=0.01, f=500)',
      what: 'R₀ (normal), field R₀ − 5 and the region above f_c. Prints R₀, R_field (and R above f_c) at f.' },
    { fn: 'ac_directivity', title: 'Baffled piston directivity', topic: 'speaker',
      sig: 'ac_directivity(ka)',
      example: 'ac_directivity(5)',
      what: 'Polar pattern |2J₁(ka sinθ)/(ka sinθ)| in dB. Prints the −3 dB angle and the first null (sin θ = 1.62/ka, 3.83/ka).' },
  ];

  const ON_PAGE = {
    plane: [
      { fn: 'ac_standing', name: 'Standing wave', need: ['pi_', 'R', 'f'], call: v => `ac_standing(pi_, R, f${opt(v, 'd')}, c=c)` }],
    interference: [
      { fn: 'ac_twosource', name: 'Two sources vs frequency', need: ['L1', 'L2', 'dr'], call: v => `ac_twosource(L1, L2, dr${opt(v, 'f')}, c=c)` },
      { fn: 'ac_floor', name: 'Source over a hard floor', need: ['h'], call: v => `ac_floor(h${opt(v, 'f')}, c=c)` },
      { fn: 'ac_floor', name: 'Dipole (antiphase pair)', preview: 'ac_floor', need: ['d'], call: v => `ac_floor(NaN${opt(v, 'f')}, d=d, c=c)` }],
    vibration: [
      { fn: 'ac_transmissibility', name: 'Transmissibility', need: ['f0'], call: v => `ac_transmissibility(f0${opt(v, 'zeta')}${opt(v, 'fv', 'f')})` }],
    insulation: [
      { fn: 'ac_masslaw', name: 'Mass law and coincidence', need: ['m'], call: v => `ac_masslaw(m${opt(v, 'fc')}${opt(v, 'eta')}${opt(v, 'f')}, rho=rho, c=c)` }],
    speaker: [
      { fn: 'ac_directivity', name: 'Piston directivity', need: ['ka'], call: v => 'ac_directivity(ka)' }],
  };
  window.PLOTS = { FUNCS, ON_PAGE };
})();
