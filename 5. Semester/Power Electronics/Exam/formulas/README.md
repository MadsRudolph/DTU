# Power electronics formulas (62755)

One offline page per topic. Each formula is a live row: fill in what you know and every
quantity that follows is worked out (in blue), with the substituted working underneath.
Any quantity can be the unknown; values are shared between the formulas on a page, so
results chain. Fields take arithmetic and engineering units (`220*sqrt(2)`, `50mH`, `200uF` or `200µF`, `2.2kΩ`, `6us`, `50kHz`, `80%`, `15e-3`); Copy as MATLAB turns unit inputs into plain numbers.
**Angles are in degrees everywhere** (α, θ, μ, notch angles, SVPWM sector angle).

- **Open:** double-click `power-formulas.html`. No internet, no install. Inputs are kept in the browser between visits.
- **Givens panel:** the top of every page has one box per input quantity (the ones no formula on that page produces; the inverter pages list n_b, V_s, R, L, C, f₀). Type the question's numbers there once: every row, the tables and the MATLAB lines pick them up.
- **Results panel** (under Givens): every value worked out, with a tick box each (all unticked at first; rows a ticked result needs are marked "needed" and copied too). *Copy ticked as MATLAB* copies the
  givens and only the ticked results plus whatever they depend on, in order; *Copy answer line* gives
  `% Answer: TUF = 0.8106, PF = 1`. The inverter tables appear there too (tick = include the whole harmonic sum).
- **Plots:** the sidebar's *Plot functions* page shows every plotkit function (`pe_…`) with a preview, its signature and an
  example. Each formula page with a matching function has *Plot it in MATLAB*: the call written with the page's
  variable names (and the same line with your numbers), and a 📈 row in Results, so the ticked plot is pasted at the end
  of *Copy ticked as MATLAB*. Calls live in `src/plots.js`; previews: `matlab -batch "run('tools/make_previews.m')"`,
  then `python3 tools/make_previews.py` (writes `src/previews.js`), then `node build.js`.
- **Live-script format:** copied MATLAB puts each formula's name and equation on `%|` comment lines above its line
  (`%| **Input power factor**`, `%| $$PF = \frac{P_{ac}}{V_s I_s}$$`). In a plain script they are comments; in a live
  script, save and run `tidy_mlx('Exam_2023.mlx')` (plotkit) and they become bold text and equations between the code,
  then Run All.
- **Keys:** `/` search (pages and formulas), Enter opens the first hit, Esc clears a field.
- **MATLAB:** every formula shows its MATLAB line (element-wise, so vectors work; `sind/cosd/atand` for angles); click it to copy.
  The line is always solved for the unknown: when the page works something out from a row, the line switches
  to that variable, and "MATLAB for" lets you pick any variable by hand.
  The rearranged forms come from MATLAB's symbolic solve (830 closed forms, 28 via `fzero`; the piecewise 3φ AC-controller formula is skipped by the symbolic step).
  **Copy as MATLAB** (top of each page) copies the constants, your given values and every formula used, in order,
  ready to paste into a live script.
- **Copy working:** copies the given values and each worked step as plain text.
- **Topics (18 pages, 263 formulas):** waveforms/losses/heat sink, power diodes and diode circuits, single-phase
  rectifier (R), single-phase bridge RL+E, rectifier filters, three-phase and q-phase rectifiers, DC chopper,
  buck, boost, buck-boost (CCM, DCM, critical L/C), single-phase square-wave inverter, three-phase inverter,
  PWM/SVPWM/notches, multilevel inverters, thyristor device and protection, single- and three-phase controlled rectifiers,
  AC voltage controller (on-off, R load, RL extinction angle, 3φ star and delta).
- **Tables (widgets):** the inverter pages sum the load current over all harmonics (I_o1, I_o, THD, DF, P_o, P_01,
  I_s, transistor rms and peak, both the true time-domain peak and Rashid's sum of harmonic peaks).
  The multilevel page gives the staircase spectrum for any switching angles, and solves the angles that set the
  fundamental and eliminate the 5th, 7th, 11th, … (A.6.7: 6.57°, 18.94°, 27.18°, 45.14°, 62.24°).
- **Corrected formulas:** boost and buck-boost critical inductance (slides 32/36 are one (1 − k) short), step-up
  ripple (slide 17 units), R_i = V_s/I_s for the R-L-E chopper (the slide's V_s/I_a is the R-load case).
- **Constants:** q and k (Boltzmann) for V_T.

Edit the formulas in `src/formulas.js` (residual form, one line each), then:

    node build.js    # writes power-formulas.html (KaTeX inlined from vendor/katex)
    node test.js     # every formula solved for every variable at a shared sample point, plus exam/Rashid spot values
    # after adding or changing a formula, regenerate the rearranged MATLAB lines:
    node gen_inverses.js > gen_inverses_run.m && matlab -batch gen_inverses_run   # writes src/inverses.json (~5 min)
    node gen_post.js                                                              # writes src/inverses.js
    node build.js
    node matlab_check.js > check_matlab_lines.m && matlab -batch check_matlab_lines   # all 858 lines = the page

`sample.js` picks one consistent sample point per formula (seeded), shared by the test, the symbolic solve and the
MATLAB check. `src/calc.js` holds the harmonic sums behind the tables (also tested by `test.js`).

Last checked 5-Dec-2026 (symbol boxes, page search, MATLAB block under the inverter tables: generated code run in R2026a gives the table values exactly): `node test.js` 2575 passed / 0 failed; `check_matlab_lines` 858 of 858 match (R2026a);
page smoke-tested in headless Chromium (no console errors, 2023 Q4c values reproduced in the table).
Engine and UI are the 34840 formula sheets' (`5. Semester/Acoustics and Noise Control/Exam/formulas/`), adapted.
