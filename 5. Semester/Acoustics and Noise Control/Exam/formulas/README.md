# Acoustics formulas (34840)

One offline page per topic. Each formula is a live row: fill in what you know and every
quantity that follows is worked out (in blue), with the substituted working underneath.
Any quantity can be the unknown; values are shared between the formulas on a page, so
results chain. Fields take arithmetic (`2*(5*8+5*3)`, `4*pi`, `10^(3/10)`, `2k`); `log()` is log10 and `ln()` the natural log
(before 6-Dec both gave NaN).

- **Open:** double-click `acoustics-formulas.html`. No internet, no install. Inputs are kept in the browser between visits.
- **Givens panel:** the top of every page has one box per input quantity (the ones no formula on that page produces).
  Type the question's numbers there once: every row, the tools and the MATLAB pick them up.
- **Not given?** Each page's Givens panel says what to assume when the paper leaves something out, from the 2022–24
  papers: the sign of R from α, "acoustic properties of water" (ρ₂, c₂ → Z), "10 % louder" (a = 1.1), baffle → Q = 2 / Ω = 2π,
  a fully reflecting wall = image source, no damping → ζ = 0, field incidence, R_t with or without (Bl)²/R_e.
  New rows on the plane-wave page: Z = ρ₂c₂ and the plane wave from a vibrating wall p = ρcu (2023 P1.1).
- **Results panel** (under Givens): every value worked out, with a tick box each. All start unticked; tick what the
  question asks for, and the rows those are worked out from are marked "needed" and copied too ("2 ticked + 3 needed").
  *Copy ticked as MATLAB* copies the givens, the constants used and only those formulas, in order (nothing ticked = a
  hint, not an empty copy); *Copy answer line* gives `% Answer: T = 0.6122 s, Lp = 81.66 dB`.
- **Live-script format:** copied MATLAB puts each formula's name and equation on `%|` comment lines above its line
  (`%| **Sabine**`, `%| $$T = \frac{55.3 V}{c A}$$`). In a plain script they are comments; in a live script, save and run
  `tidy_mlx('Exam_2024.mlx')` (in the 62755 plotkit, on the MATLAB path from `startup.m`; backup in `old/`) and they become
  bold text and equations between the code, then Run All. Tiny and huge givens are written as `2e-05`, `2e6`.
- **Plots:** the sidebar's *Plot functions* page shows the six plotkit functions (`ac_…`, folder `Exam/plotkit`, on the
  MATLAB path from `~/Documents/MATLAB/startup.m` on both PCs) with a preview, the signature and an example. The plane-wave,
  two-source, vibration, insulation and loudspeaker pages have *Plot it in MATLAB*: the call written with the page's
  variable names (and the same line with your numbers), and a 📈 row in Results, so a ticked plot is pasted at the end of
  *Copy ticked as MATLAB*. Calls live in `src/plots.js`; previews: `matlab -batch "run('tools/make_previews.m')"`, then
  `python3 tools/make_previews.py` (writes `src/previews.js`), then `node build.js`. Gate: `matlab -batch test_plotkit`
  in `Exam/plotkit` (21 checks, incl. 2024 P1.1's 0.89 and 0.86 Pa).
- **Keys:** `/` search (pages and formulas), Enter opens the first hit, Esc clears a field.
- **MATLAB:** every formula shows its MATLAB line (element-wise, so vectors work); click it to copy.
  The line is always solved for the unknown: when the page works something out from a row, the line switches
  to that variable (`R = sqrt(1 - alpha)`), and "MATLAB for" lets you pick any variable by hand.
  The rearranged forms come from MATLAB's symbolic solve (453 closed forms, 9 via `fzero`; 462 lines in all since 29-Nov).
  **Copy as MATLAB** (top of each page) copies the constants, your given values and every formula used, in order,
  ready to paste into a live script. The sidebar copies the constants line alone.
- **Copy working:** copies the given values and each worked step as plain text for the hand-in.
- **Topics:** levels, plane waves and tubes, point sources, two sources, room modes, reverberation,
  absorbers, bands and weighting, hearing, vibration isolation, sound insulation, loudspeakers,
  structure-borne sound (added 29-Nov), and a **Quick tables** page (look-up tables, Print button).
  Extra tools: combine/subtract levels and L_eq, band levels to L_A, list of room modes, composite wall.
- **Constants:** c and ρ are editable at the bottom of the sidebar (exam default 343 m/s, 1.2 kg/m³).

Edit the formulas in `src/formulas.js` (residual form, one line each), then:

    node build.js    # writes acoustics-formulas.html (KaTeX inlined from ../app/vendor/katex)
    node test.js     # every formula solved for every variable, plus toolkit spot values
    # after adding or changing a formula, regenerate the rearranged MATLAB lines:
    node gen_inverses.js > gen_inverses_run.m && matlab -batch gen_inverses_run   # writes src/inverses.json
    node gen_post.js                                                              # writes src/inverses.js
    node matlab_check.js > check_matlab_lines.m && matlab -batch check_matlab_lines   # all 462 lines = the page

Quick tables: the data lives in `src/tables.js` (shown on the app's Quick tables page). After editing it:

    node gen_tables.js     # writes ../quicktables_34840.tex and the Obsidian note Exam Prep/Quick Tables - 34840.md
    cd .. && tectonic -X compile quicktables_34840.tex   # 2-page A4 PDF; copy it to Exam Prep/Quick Tables - 34840.pdf

Last gate run (6-Dec-2026): `node test.js` 1092 passed, 0 failed (two Monopole-above-a-floor back-solves can fail on an
unlucky random sample: several roots, the test picks another branch; rerun); MATLAB 467 of 467 lines match; `test_plotkit` 21 of 21;
page checked in headless Chromium offline (no console or KaTeX errors, every page renders).
