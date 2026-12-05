// Harmonic sums behind the inverter and multilevel tables (used by the page and by test.js).
(function (root) {
  'use strict';
  const CALC = {
    // single-phase square wave (nb = 1 half, 2 full bridge) or three-phase six-step (three = true) into a series R-L-C load
    invload({ Vs, nb, R, L, C, f, nmax, three }) {
      const w = 2 * Math.PI * f, Lx = Number.isFinite(L) ? L : 0, Cx = Number.isFinite(C) ? C : Infinity;
      const rows = [];
      for (let n = 1; n <= nmax; n += 2) {
        let Vpk;
        if (three) { if (n % 3 === 0) continue; Vpk = 4 * Vs * Math.cos(n * Math.PI / 6) / (n * Math.PI) / Math.sqrt(3); }   // phase voltage peak, signed
        else Vpk = 4 * (nb * Vs / 2) / (n * Math.PI);
        const X = n * w * Lx - (Number.isFinite(Cx) ? 1 / (n * w * Cx) : 0);
        const Z = Math.hypot(R, X), th = Math.atan2(X, R);
        rows.push({ n, V: Math.abs(Vpk) / Math.SQRT2, Vpk, Z, Ipk: Math.abs(Vpk) / Z, I: Math.abs(Vpk) / Z / Math.SQRT2, th: th * 180 / Math.PI, sgn: Math.sign(Vpk) });
      }
      const I1 = rows[0].I, Io = Math.sqrt(rows.reduce((a, r) => a + r.I * r.I, 0));
      const V1 = rows[0].V, Vrest = rows.slice(1);
      const Vrms = three ? Math.sqrt(2) / 3 * Vs : nb * Vs / 2;   // exact rms of the phase (six-step) or square wave
      const THDv = Math.sqrt(Math.max(0, Vrms * Vrms - V1 * V1)) / V1;
      const DFv = Math.sqrt(Vrest.reduce((a, r) => a + (r.V / (r.n * r.n)) ** 2, 0)) / V1;
      const THDi = Math.sqrt(Math.max(0, Io * Io - I1 * I1)) / I1;
      const phases = three ? 3 : 1;
      const P0 = phases * Io * Io * R, P01 = phases * I1 * I1 * R, Is = P0 / Vs;
      let peak = 0;
      for (let j = 0; j < 4000; j++) {
        const x = 2 * Math.PI * j / 4000;
        const i = rows.reduce((a, r) => a + r.sgn * r.Ipk * Math.sin(r.n * x - r.th * Math.PI / 180), 0);
        peak = Math.max(peak, Math.abs(i));
      }
      const sum9 = rows.filter(r => r.n <= 9).reduce((a, r) => a + r.Ipk, 0);
      const IQav = three ? Is / 3 : Is / 2;
      return { rows, I1, Io, THDv, DFv, THDi, P0, P01, Is, peak, sum9, IQrms: Io / Math.SQRT2, IQav, LOH: rows[1] ? rows[1].n : null };
    },
    // The same harmonic sum as MATLAB lines, with the given values filled in (shown under the table, and in Copy as MATLAB)
    invloadMatlab({ Vs, nb, R, L, C, f, nmax, three }) {
      const g = x => String(+x.toPrecision(10));
      const hasL = Number.isFinite(L) && L > 0, hasC = Number.isFinite(C) && C > 0;
      const giv = [three ? null : `nb = ${g(nb)};`, `Vs = ${g(Vs)};`, `R = ${g(R)};`, hasL ? `L = ${g(L)};` : null, hasC ? `C = ${g(C)};` : null, `f = ${g(f)};`].filter(Boolean).join(' ');
      const X = [hasL ? 'n*w*L' : '', hasC ? '1./(n*w*C)' : ''];
      const Xline = hasL && hasC ? 'Xn = n*w*L - 1./(n*w*C);' : hasL ? 'Xn = n*w*L;' : hasC ? 'Xn = -1./(n*w*C);' : 'Xn = 0*n;';
      const L_ = [];
      if (three) {
        L_.push('%% Three-phase six-step inverter into a Y-connected R-L load: sum over the harmonics', `${giv}   % givens`,
          'w = 2*pi*f;', `n = 1:2:${nmax};  n = n(mod(n, 3) ~= 0);   % odd harmonics, triplens cancel`,
          'Vn = 4*Vs*cos(n*pi/6)./(sqrt(3)*n*pi);       % peak phase-voltage harmonics (signed)');
      } else {
        L_.push(`%% Square-wave ${nb === 1 ? 'half' : 'full'}-bridge inverter into a series R-L-C load: sum over the harmonics`, `${giv}   % givens`,
          'w = 2*pi*f;', `n = 1:2:${nmax};`.padEnd(40) + `% odd harmonics only`,
          'Vsq = nb*Vs/2;                          % height of the square wave (full bridge: Vs)',
          'Vn = 4*Vsq./(n*pi);                     % peak of each voltage harmonic');
      }
      L_.push(Xline.padEnd(40) + '% net reactance at n*w',
        'Zn = sqrt(R^2 + Xn.^2);                 % impedance at n*w',
        'thn = atand(Xn/R);                      % load angle at n*w, deg',
        'In = abs(Vn)./Zn;                       % peak of each current harmonic',
        'table_n_Vn_Zn_thn_In = [n(1:5); Vn(1:5); Zn(1:5); thn(1:5); In(1:5)].\'',
        '% Fourier series: io(t) = sum In*sin(n*w*t - thn)',
        'Io1 = In(1)/sqrt(2)                     % rms fundamental current',
        'Io = sqrt(sum(In.^2)/2)                 % rms load current (add squares)',
        'THDi = sqrt(Io^2 - Io1^2)/Io1           % THD of the current',
        three ? 'P0 = 3*Io^2*R                           % output power, three phases' : 'P0 = Io^2*R                             % output power',
        three ? 'P01 = 3*Io1^2*R                         % fundamental power' : 'P01 = Io1^2*R                           % fundamental power',
        'Is = P0/Vs                              % average supply current (lossless)',
        three ? 'IQav = Is/3                             % average transistor current' : 'IQav = Is/2                             % average transistor current',
        'IQrms = Io/sqrt(2)                      % rms transistor current (conducts half the time)',
        't = linspace(0, 1/f, 20001);',
        'io = sum(sign(Vn).\'.*In.\'.*sind(n.\'*w*t*180/pi - thn.\'), 1);   % io(t) rebuilt from the series',
        'Ipeak = max(abs(io))                    % true peak current',
        'Ipeak_rashid = sum(In(n <= 9))          % Rashid: sum of harmonic peaks to n = 9');
      return L_.join('\n');
    },
    // staircase with one step E per positive angle: B_n = 4E/(nπ) Σ cos(nα_k)
    stair(E, angles, nmax) {
      const a = angles.map(x => x * Math.PI / 180);
      const B = n => 4 * E / (n * Math.PI) * a.reduce((s, x) => s + Math.cos(n * x), 0);
      const rows = [];
      for (let n = 1; n <= nmax; n += 2) rows.push({ n, B: B(n), V: Math.abs(B(n)) / Math.SQRT2 });
      // exact rms over a quarter wave: level k between α_k and α_{k+1}
      const s = a.slice().sort((x, y) => x - y);
      let q = 0;
      s.forEach((x, k) => { const nxt = k + 1 < s.length ? s[k + 1] : Math.PI / 2; q += ((k + 1) * E) ** 2 * (nxt - x); });
      const Vrms = Math.sqrt(q / (Math.PI / 2));
      const V1 = rows[0].V;
      const THD = Math.sqrt(Math.max(0, Vrms * Vrms - V1 * V1)) / V1;
      const DF = Math.sqrt(rows.slice(1).reduce((t, r) => t + (r.V / (r.n * r.n)) ** 2, 0)) / V1;
      return { rows, B1: rows[0].B, Vrms, THD, DF };
    },
    // s angles: fundamental = M·(4sE/π), and the first s−1 non-triplen odd harmonics (5, 7, 11, 13, …) = 0
    eliminate(s, M) {
      const targets = []; for (let n = 5; targets.length < s - 1; n += 2) if (n % 3) targets.push(n);
      const F = a => [a.reduce((t, x) => t + Math.cos(x), 0) - M * s, ...targets.map(n => a.reduce((t, x) => t + Math.cos(n * x), 0))];
      let best = null;
      for (let start = 0; start < 40 && !best; start++) {
        let a = Array.from({ length: s }, (_, k) => Math.asin(Math.min(0.999, (k + 0.5) / s * (start ? 0.6 + 0.4 * Math.random() : 1))));
        for (let it = 0; it < 200; it++) {
          const f0 = F(a);
          const err = Math.hypot(...f0);
          if (err < 1e-12) break;
          const J = a.map((_, j) => { const d = a.slice(); d[j] += 1e-7; return F(d).map((v, i) => (v - f0[i]) / 1e-7); });   // J[j][i] = dF_i/da_j
          // solve Jt * dx = -f0 (Gaussian elimination)
          const A = f0.map((_, i) => a.map((__, j) => J[j][i]).concat(-f0[i]));
          for (let c = 0; c < s; c++) {
            let p = c; for (let r = c + 1; r < s; r++) if (Math.abs(A[r][c]) > Math.abs(A[p][c])) p = r;
            [A[c], A[p]] = [A[p], A[c]];
            if (Math.abs(A[c][c]) < 1e-14) break;
            for (let r = 0; r < s; r++) if (r !== c) { const m = A[r][c] / A[c][c]; for (let k = c; k <= s; k++) A[r][k] -= m * A[c][k]; }
          }
          const dx = A.map((row, i) => row[s] / row[i]);
          if (dx.some(x => !Number.isFinite(x))) break;
          let lam = 1, ok = false;
          while (lam > 1e-4) { const tr = a.map((x, i) => x + lam * dx[i]); if (Math.hypot(...F(tr)) < err) { a = tr; ok = true; break; } lam /= 2; }
          if (!ok) break;
        }
        const good = Math.hypot(...F(a)) < 1e-9 && a.every(x => x > 0 && x < Math.PI / 2);
        if (good) best = a.map(x => x * 180 / Math.PI).sort((x, y) => x - y);
      }
      return best ? { angles: best, targets } : { angles: null, targets };
    },
  };
  if (typeof module === 'object' && module.exports) module.exports = CALC;
  else root.PE_CALC = CALC;
})(typeof self !== 'undefined' ? self : this);
