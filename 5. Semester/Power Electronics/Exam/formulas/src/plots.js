// The plotkit functions (Exam/plotkit, on the MATLAB path via startup.m): one call = one figure + the key numbers.
// FUNCS feeds the "Plot functions" page; ON_PAGE puts the matching calls on each formula page, built from the
// page's own variable names so the line works right after the givens block of "Copy as MATLAB".
// call(v) gets the known values (given or worked out) and returns the MATLAB line, or null if something is missing.
(function () {
  const has = (v, ...ks) => ks.every(k => Number.isFinite(v[k]));
  const fOpt = (v, k = 'f') => has(v, k) && v[k] !== 50 ? `, f=${k}` : '';

  const FUNCS = [
    { fn: 'pe_pulse', title: 'Pulse current: rms and average', topic: 'wave',
      sig: 'pe_pulse(Ip, T0, T)  |  pe_pulse(Ip, T0, T, Shape="rect")',
      example: 'pe_pulse(100, 10e-3, 20e-3)',
      what: 'One pulse of peak Ip and width T0 every period T (half-sine by default, or rectangular). Prints I_rms and I_avg of the drawn waveform.' },
    { fn: 'pe_recovery', title: 'Diode reverse recovery', topic: 'diode',
      sig: 'pe_recovery(trr, didt, SF)  |  …, IF=100',
      example: 'pe_recovery(6e-6, 80e6, 0.5)',
      what: 'Forward current falling at di/dt, through zero to −I_RR at t_a, back to zero at t_rr. Shaded Q_RR, prints t_a, t_b, I_RR, Q_RR. SF = t_b/t_a.' },
    { fn: 'pe_rectifier', title: 'Single-phase diode rectifier, R load', topic: 'rect1',
      sig: 'pe_rectifier(Vm, R)  |  …, Type="half"',
      example: 'pe_rectifier(230, 10)',
      what: 'v_s, v_o, the diode currents and the source current. Vm is the PEAK. Prints Vdc, Vrms, η, FF, RF, TUF, PIV, CF, PF.' },
    { fn: 'pe_rectifier_rle', title: 'Single-phase bridge, R-L-E load', topic: 'rectRL',
      sig: 'pe_rectifier_rle(Vm, R, L, E)',
      example: 'pe_rectifier_rle(sqrt(2)*230, 2.5, 6.5e-3, 10)',
      what: 'Continuous load current with an inductor and a back-emf (Rashid 3.4). Prints I0, Idc, Irms and warns if the current is discontinuous.' },
    { fn: 'pe_capfilter', title: 'Rectifier with a smoothing capacitor', topic: 'filter',
      sig: 'pe_capfilter(Vm, R, C)  |  …, PF=true  |  …, f=60',
      example: 'pe_capfilter(sqrt(2)*220, 500, 150e-6)',
      what: '|v_s| and v_o: the capacitor charges at each peak and discharges through R. Prints the plotted Vdc and ripple and the linear estimates V_m/(2fRC).' },
    { fn: 'pe_rectifier3', title: 'Three-phase diode bridge (6-pulse)', topic: 'rect3',
      sig: 'pe_rectifier3(Vm, R)',
      example: 'pe_rectifier3(230, 10)',
      what: 'Phase voltages, v_o with the six line-voltage caps and the conducting pair, top and bottom diode currents (120° each). Vm = PEAK PHASE voltage.' },
    { fn: 'pe_chopper', title: 'Step-down chopper, R-L-E load', topic: 'chopper',
      sig: 'pe_chopper(Vs, R, L, E, f, k)',
      example: 'pe_chopper(220, 10, 15e-3, 20, 1e3, 0.6)',
      what: 'v_o, i_o and i_s over a few periods. Prints I1, I2, the ripple, Ia, Io rms, Is, Ri and whether the current is continuous.' },
    { fn: 'pe_converter', title: 'Single-phase full converter (thyristors)', topic: 'ctrl1',
      sig: 'pe_converter(Vm, R, alpha)  |  …, Ia=10',
      example: 'pe_converter(sqrt(2)*220, 10, 45)',
      what: 'v_o for an R load (and the highly inductive case if Ia is given) at firing angle α in degrees. Prints Vdc, Vrms, Idc, Irms.' },
    { fn: 'pe_inverter', title: 'Square-wave inverter, R-L-C load', topic: 'inv1',
      sig: 'pe_inverter(Vs, R, L, C)  |  …, Bridge="half"  |  C = Inf for no capacitor',
      example: 'pe_inverter(230, 10, 50e-3, 200e-6)',
      what: 'v_o and i_o rebuilt from the Fourier sum, with the fundamental dashed. Prints the harmonics table, Io1, Io, THD, P0, P01, Is and the transistor currents.' },
    { fn: 'pe_spwm', title: 'Sinusoidal PWM (bipolar, full bridge)', topic: 'pwm',
      sig: 'pe_spwm(Vs, mf, ma)',
      example: 'pe_spwm(100, 15, 0.8)',
      what: 'Carrier and reference, the gate signal and v_o with its fundamental. mf = f_c/f_0, ma = A_r/A_c. Prints the fundamental peak.' },
    { fn: 'pe_multilevel', title: 'Cascaded H-bridge multilevel staircase', topic: 'multi',
      sig: 'pe_multilevel(Vcell, levels)  |  …, Angles=[10 30 50]',
      example: 'pe_multilevel(100, 7)',
      what: 'The staircase output of (levels−1)/2 H-bridges, equal-area switching angles unless you give your own, with the fundamental. Prints the angles, V1, Vrms, THD.' },
  ];

  const ON_PAGE = {
    wave: [
      { fn: 'pe_pulse', name: 'Half-sine pulse', need: ['Ip', 'T0', 'T'], call: v => 'pe_pulse(Ip, T0, T)' },
      { fn: 'pe_pulse', name: 'Rectangular pulse', preview: 'pe_pulse_rect', need: ['Ip', 'T0', 'T'], call: v => 'pe_pulse(Ip, T0, T, Shape="rect")' }],
    diode: [
      { fn: 'pe_recovery', name: 'Reverse recovery characteristic', need: ['trr', 'didt', 'SF'], call: v => 'pe_recovery(trr, didt, SF)' }],
    rect1: [
      { fn: 'pe_rectifier', name: 'Full-wave (bridge or centre-tap)', need: ['Vm', 'R'], call: v => 'pe_rectifier(Vm, R)' },
      { fn: 'pe_rectifier', name: 'Half-wave', preview: 'pe_rectifier_half', need: ['Vm', 'R'], call: v => 'pe_rectifier(Vm, R, Type="half")' }],
    rectRL: [
      { fn: 'pe_rectifier_rle', name: 'Bridge into R-L-E', need: ['Vs', 'R', 'L'], call: v => `pe_rectifier_rle(sqrt(2)*Vs, R, L, ${has(v, 'E') ? 'E' : '0'}${fOpt(v)})` }],
    filter: [
      { fn: 'pe_capfilter', name: 'Smoothing capacitor', need: ['Vm', 'R', 'C'], call: v => `pe_capfilter(Vm, R, C${fOpt(v)})` },
      { fn: 'pe_capfilter', name: 'Smoothing capacitor + input current and PF', need: ['Vm', 'R', 'C'], call: v => `pe_capfilter(Vm, R, C, PF=true${fOpt(v)})` }],
    rect3: [
      { fn: 'pe_rectifier3', name: 'Three-phase bridge', need: ['Vm', 'R'], call: v => `pe_rectifier3(Vm, R${fOpt(v)})` }],
    chopper: [
      { fn: 'pe_chopper', name: 'Step-down chopper', need: ['Vs', 'R', 'L', 'f', 'k'], call: v => `pe_chopper(Vs, R, L, ${has(v, 'E') ? 'E' : '0'}, f, k)` }],
    inv1: [
      { fn: 'pe_inverter', name: 'Square-wave inverter', need: ['Vs', 'R'],
        call: v => `pe_inverter(Vs, R, ${has(v, 'L') ? 'L' : '0'}, ${has(v, 'C') && v.C < 1e8 ? 'C' : 'Inf'}${v.nb === 1 ? ', Bridge="half"' : ''}${fOpt(v)})` }],
    pwm: [
      { fn: 'pe_spwm', name: 'Sinusoidal PWM', need: ['Vs', 'M'],
        call: v => has(v, 'mf') ? `pe_spwm(Vs, mf, M${fOpt(v, 'fo')})` : has(v, 'fc', 'fo') ? `pe_spwm(Vs, fc/fo, M${fOpt(v, 'fo')})` : null }],
    multi: [
      { fn: 'pe_multilevel', name: 'Cascaded staircase', need: ['Em', 'm'], call: v => 'pe_multilevel(Em, m)' }],
    ctrl1: [
      { fn: 'pe_converter', name: 'Full converter', need: ['Vm', 'R', 'alpha'], call: v => `pe_converter(Vm, R, alpha${has(v, 'Ia') ? ', Ia=Ia' : ''})` }],
  };

  window.PLOTS = { FUNCS, ON_PAGE };
})();
