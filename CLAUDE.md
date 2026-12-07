# CLAUDE.md — repo handoff

Auto-loaded by Claude Code, travels with `git pull`. Records **where to pick up** so a fresh session on any PC continues seamlessly.

> ⚠️ **Path change:** all 4th-semester course folders live in `Obsidian/Archive/4th Semester/` (34315, 34620, 34655, 62711, 62768, 62743-Reexam, the dropped 62999 — and since **26-Aug-2026 also 34722 LCD1**, whose re-exam is passed). Old paths in the archived sections below need that prefix.

> 🖥️ **Machines (since Sep-2026):** both PCs run **Omarchy** (Arch + Hyprland). The repo is `~/DTU`; there is no Windows box any more, so `C:\...` paths and `.bat` wrappers in the archived sections are historical. Use `python3`, forward slashes, and the `.py` scripts directly.

---

## ACTIVE WORK: 5th semester — autumn 2026, starts Mon 31-Aug

**Enrolled:** 34870 Electroacoustics (10, E2) · 62755 Power Electronics (5, E1A) · 34840 Fundamentals of Acoustics and Noise Control (5, E3A) · 34654 Circuit Technology and EMC (5, E4A) = **25 ECTS autumn**. **No January 2027 course** (decided 30-Nov-2026): 34871 Nonlinear Transducers is not pre-approved for the 2024 intake, so the Study Planner refuses the registration (the head of studies refused on 1-Dec: since the 1-Sep-2023 intake he may no longer approve MSc courses outside the pre-approved list, so any MSc-level elective has to come from that list). The plan was 5 ECTS short of 210; **34723 Intro to PLC** (5, pre-approved, self-study, pass/fail) is placed in **autumn 2027** next to 62999 Innovation Pilot and the diploma project. 62130 Bæredygtighed is only for newer intakes.

### ▶️ FIRST ACTION ON A FRESH PC
1. `git pull` in `~/DTU`. **That is all** — the PDFs and slides arrive on their own over Syncthing (see the Syncthing section below); there is no manifest to fetch and no hook to enable any more. On a genuinely fresh machine, install `syncthing`, then add the device to the cluster from <http://192.168.50.219:8384> and share the `dtu` folder with it.
2. **Once per PC, for the study site:** `cd "5. Semester/Study Bench" && npm install && npx wrangler login` (browser OAuth once; the token stays in `~/.config/.wrangler`). Without it `npm run deploy:cf` cannot publish from that PC.
3. Open the dashboard: `Obsidian/Home.md` — weekly timetable, every deadline, every exam date.
4. Per course: `Obsidian/Courses/<code> <name>/<code> <name>.md` — each index note carries the real DTU course data (staff, rooms, exam form, full lecture plan, assignment briefs).

### 📅 The term at a glance

| | Mon | Tue | Thu |
|---|---|---|---|
| **Morning** | 62755 · 8–12 · **Ballerup** | 34840 · 8–12 · Lyngby b.358 r.063 | 34870 · 8:30–12 · Lyngby |
| **Afternoon** | 34870 · 13–17 · Lyngby b.352 r.019 | 34654 · 13–17 · Lyngby b.341 r.023 | — |

Wed/Fri free — that is where 34654 group work and the 34870 labs/project have to go.

**Exams:** 34870 oral **Thu 10 Dec 14:00** (b.352 r.019) · 34840 written **11 Dec** · 62755 written 4 h (**placement unconfirmed**) · 34654 **no exam** (4 reports, pass/fail, 3 of 4 must pass).

### 🎓 Exam-prep agents (29-Nov-2026): start here when studying
Four Claude agents, each in its own Herdr tab, built the exam tools. Each **brief** holds a checklist, a log and the house rules, and the agent resumes from it. Resume commands are in `tools/exam-agents-resume.md` (`claude --resume <id>`):
- **62755** `Obsidian/Courses/62755 Power Electronics/Exam Prep/Agent brief.md`. Hub `00 Exam Hub - 62755.md`; topic notes `Lecture Notes/Topic 1…9`; offline formula sheet `5. Semester/Power Electronics/Exam/formulas/power-formulas.html` (gates `node test.js`, `check_matlab_lines`); toolkit `Exam/toolkit/` T01–T13 (`run_all_checks` 185/185, plain MATLAB only); worked sample exams 2023/2022 (`Exam Prep/Sample Exam 20xx - Worked.md` + `Exam/worked/`); cheat sheet + checklist. **Plot functions** `Exam/plotkit/` (`pe_help`, `pe_recovery`, `pe_rectifier`, `pe_rectifier3`, `pe_converter`, `pe_inverter`, … one call = figure + key numbers; `test_plotkit` 30/30; put on the path by `~/Documents/MATLAB/startup.m` on both PCs, 3-Dec). Practice live script `Exam/practice/Exam_2023.mlx` (givens only; Mads's own work, don't overwrite). Mads says the teacher reuses questions, so phase 2 = drill both samples, then the same questions with new numbers.
- **34840** `…/34840 …/Exam Prep/Agent brief.md`. Coverage audit, toolkit T16–T20 (`run_all_checks` 174/174), formula sheet with new topics + *Quick tables* (`node test.js` 1083/0), `MC Bank - 34840.md` (45 official + 58 made up), Quick Tables PDF, hand-in route `Exam/matlab/make_handin_pdf.m` + `Exam/offline_check.sh`. Practice live scripts untouched (2024 P2 next). **6-Dec:** sheet at the 62755 level: Givens/Results panels with tick boxes, live-script copy + `tidy_mlx`, `ac_` plotkit (`Exam/plotkit/`), "Not given?" notes, `Practice/Exam_20xx_v2` + `_auto` (`Exam/tools/exam2mlx.py` for a new paper), `Exam Prep/Explain Answers - 34840.md`.
- **34870 oral** `…/34870 Electroacoustics/Exam Prep/Agent brief.md`. `Oral Topics/01–10`, printable PDFs (topics 10 p., question bank, derivations D1–D29, figure pack 17 p.), mock tool `5. Semester/Electroacoustics/Exam/mock/index.html` (offline), study order in `Oral Exam - Topic Map.md`. Sign-up opens Mon 30-Nov 12:00, deadline Fri 4-Dec.
- **34870 project quiz 2:** all 10 answers entered in DTU Learn, **only Submit is left (Mads, by Mon 30-Nov 23:59)**. Draft `Project/Project Quiz 2 - Draft answers.md`, PDF `Project Quiz 2 - My answers.pdf`; woofer −5.8 dB, Q1 break-up ticked. Rename the draft to "Submitted answers" afterwards.
- **Laptop = exam machine.** `tools/dtu-mirror.sh` (user unit `dtu-mirror`, started with `systemd-run`, so it is gone after a reboot) pushes the desktop's commits and fast-forwards `~/DTU` on the laptop every 10 min. Herdr: the laptop has machine `desktop` (mads@desktop over Tailscale) and the desktop has machine `laptop`.
- ✅ **MATLAB offline on the laptop works** (Mads, 2-Dec-2026: full MATLAB started and ran with Wi-Fi off). Simulink hung offline on 29-Nov, but no exam needs it (all toolkits are plain MATLAB). Fallback if that ever changes: offline activation with `activate_matlab.sh`. The HTML formula sheets work offline either way.

### ✅ Done so far (5th semester)
- **34870 Lab A — DONE, quiz submitted Sun 20-Sep-2026.** LaTeX report `5. Semester/Electroacoustics/Labs/Lab A/report/LabA_report.tex` (part-2 numbers corrected, circuit figures untangled; PDF copy in the vault `Labs/`), Obsidian runthrough `Obsidian/Courses/34870 Electroacoustics/Labs/Lab A - Runthrough.md`, KiCad/ngspice projects under `Labs/Lab A/KiCad/PartN_*` (regenerated by `sim/partN.py`), and **LTspice** schematics for all four parts in `Labs/Lab A/LTspice/` (`gen_ltspice.py --verify` runs LTspice 26 in batch under wine and checks 33 numbers; `preview_asc.py` renders every `.asc` to PNG and lints the layout, because LTspice cannot export a picture headless; never hand-edit the `.asc`, change the generator). Parts 1 and 3 sweep 20 Hz–20 kHz (the quiz's range), part 2 needs `.ac dec 2000` (the silencer peaks are **+38.6/+40.9/+41.1 dB at 47/176/191 Hz**; a 100 MΩ leak resistor or a coarse sweep clips them to +26 dB). The quiz figures (Python plots of the LTspice data + two circuitikz diagrams) are in the vault `Labs/Lab A - Quiz figures/`; the working copies in `Labs/Lab A/quiz/` are gitignored from the shared labs repo because quizzes are individual. Quiz facts worth remembering for the oral: fine-grid resonances 51.2 Hz and 1.79 kHz (soft link), four radiation impedances in part 3 (two faces x two cones), and in part 4 the mechanical anti-resonance at 158.5 Hz disappears from Z_E because (Bl)^2/Z_M = 0.33 mΩ is masked by R_c.
- **34870 Lab B — MEASURED Tue 22-Sep-2026, PROCESSED the same day** (Group 10 = Louis Andrianne, Sophie Kimura, Mads; Lab B+C quiz individual, deadline **Mon 5-Oct**). Other Group 10 slots: **Lab C Tue 29-Sep 10:30 r.026, Lab D Tue 6-Oct 08:00 r.026, Lab E Tue 20-Oct 08:30 r.028/025**, loudspeaker **System D** shared with Group 4 (all overlap the 34840 Tuesday lecture). **What happened:** the course script `labB.m` was used on the lab PC instead of `measure_labB`, so the raw files (`Lab B/data/Lab B master group 10/`, untouched) hold only `h`; `matlab/import_group_files.m` rebuilds the 184-point frequency axis from `createMultitone_w` and writes the `labB_<tag>.mat` files, then `matlab -batch process_labB < /dev/null` (5 figures + `labB_tip_position.png`, ~8 min headless on the laptop). Seven angles 0–90° in 15° steps, UMIK 708-0332 at **2.8 m** (the reference file is named `no_mockup_1.8m`: a typo, the 1/r check gives −9.6 dB = 2.8 m), reference taken once *after* the series (no drift plot), Part 0 last at 1.4 and 0.93 m (−3.66/−9.61 dB vs 1/r −3.55/−9.57). **Result:** 0 dB below 200 Hz, 0° peaks **+8.6 dB at 1155 Hz** (BEM centre +9.9 at 1345), 90° within +2 dB, all angles within ~1 dB of the BEM to 2 kHz; above that the UMIK tip's 2–3 cm gap dominates (−18 dB notch at 3.9 kHz at 0°), and the BEM **3 cm field-point** curve reproduces the whole measured 0° curve within 1.5 dB. Mock-up diameter/length and temperature were **not recorded**; `D_mockup` stays at the nominal 0.250 m (commented). Written up: vault `Labs/Lab B - Runthrough.md` (+ `Images/LabB/`), report `Lab B/report/LabB_report.tex` → `LabB_report.pdf` (11 pages, built 24-Sep; vault copy `Labs/Lab B - Report.pdf`; remaining `\todo`s: setup sketch, handbook figure, numeric uncertainty budget), log `Lab B/data/labB_log.md`, site `#labB` with the measured curves overlaid on the BEM bench. BEM details: `bem/run_bem.m` + `bem_results.mat/.csv` (course `CylinderPlaneWave`, 0–180°, round and flat end; MATLAB R2026a headless, ~13 s per angle; the 106 MB package is unpacked to `bem/package/`, gitignored, from `BEM_FreeField.zip` in the vault `Labs/`). **Next:** quiz answers for Lab B (checklist at the end of the runthrough) together with Lab C by 5-Oct; in Lab C/D/E use `measure_labX` so the raw spectra and metadata are saved, take a reference before *and* after, and tape every dimension.
- **34870 Lab C — PREPARED 20-Sep-2026, measurements still to be taken** (room 026 b.354; B&K 4133 S/N 591628 and 4134 S/N 1534527). Labs repo `Labs/Lab C/`: `matlab/measure_labC.m` + `calibrate_labC.m` (lab-day wrappers around the course routines, save `data/labC_*.mat` and a calibration log CSV), `matlab/process_labC.m` (sensitivity statistics, `H_pv = H_21/H_21_ref`, noise floor, f_s and Q by the slide procedure **and** by a least-squares fit of `G/(1-x²+jx/Q)`; the slide procedure lands ~2 % high on a low-Q capsule if the phase is referenced near 1 kHz; tested on synthetic data, exact recovery), `ltspice/gen_labC_ltspice.py` → `LabC_CondenserMics.asc` (three-domain condenser model, reuses Lab A's schematic builder; only `fs`/`Q` are typed in, LTspice derives M_AS and R_AS; `--verify` matches the closed form to 7 digits). Constants from the brief: S_D = 62.9 mm², C_MT = 18.4 µm/N, C_E0 = 26.8 pF, model sensitivity 11.1 mV/Pa, bare resonance 28.4 kHz. Open point for the TA: the brief's `f2 = 60000` exceeds the 48 kHz Nyquist of the 96 kHz NI card. Vault note `Labs/Lab C - Preparation.md`, site section `#labC`. **Next:** after the slot, data into `Lab C/data/`, run `process_labC`, paste the printed `.param` line into the `.asc`.
- **34870 Lab D — MEASURED Tue 6-Oct-2026, data imported the same day** (room 026, System D = DALI 2-way bookshelf for mid/tweeter = **Dali Spektor 2 (S/N 7446912 – L)** per the Project Guide appendix 2; woofer Scan-Speak 26W/8534G00, data sheet PDF in `Lab D/datasheets/`, in the 88 L box 0.435×0.45×0.45 m, vent Ø 6.5 cm). **What went wrong:** `'R'` was given R_E (3.4/4.6/5.7) instead of the 32.9 Ω series resistor, tags were reused (`vent_L1` for every length; the length is in each file's `note`), and AI0 read **half** the amplifier voltage on a ~9.4 V DC offset (bridged amp output, presumably): with V_amp = 2·AI0 |Z| lands on R_E and the free-air peak on the data sheet's 117 Ω. The 865 MB lab-PC folder sits untouched in `Lab D/raw data/` (gitignored, only on the Desktop PC + the stick); `matlab/import_labD.m` writes clean small files to `data/` (`labD_<tag>.mat` = run used, `_rN` = every repeat), `labD_dims.m` filled. Results seen: f_S 22.7, f_C 42.0 Hz, f_B 23.4/22.8/21.5 Hz for 160/200/240 mm. **Teammate asked that the shared repo hold only data prep, not analysis/plots** — `plot_labD.m` + `figures/` stay local and uncommitted. Quiz D/E: Q1–9 ticked, Q5 text + two figures (`Lab D/quiz/`, gitignored) inserted; Q10–11 after Lab E; **not submitted**.
- **34870 Lab E — MEASURED Tue 20-Oct-2026, ANALYSED the same day** (`Lab E/data/labE_<tag>.mat` in the labs repo: box_0/30, circle_0/30, iec_0/15/30/60, system_0/30 + rejected system_30_bad; **system_60 not measured**; mid/tweeter = **DALI Spektor 2** (data sheet: 5¼″ low/mid, 25 mm soft dome, crossover 2,600 Hz, 84.5 dB, 6 Ω) → `diam_midrange` 0.105, `diam_tweeter` 0.025 m; vent plugged; UMIK 708-0332; `labE_dims.m` filled: T 20 °C, r_mic 2.44 m, h_mic 1.15 m, circle a 0.30 m, IEC 0.51×0.71 m with driver at 0.205/0.44 m, dust cover off). Lab-PC copy in `~/Group 10/`. **Local only (not in the shared repo):** `Lab E/matlab/plot_labE.m` → `Lab E/figures/` (`matlab -batch plot_labE`, runs `diffrac.m` for circle + IEC, cached in `results/`), quiz figures in `Lab E/quiz/`. **Results:** circle dips 1059/2115 Hz (formula 1078/2156, Δ = 0.318 m), ripple box/circle/IEC 6/17/10 dB, box 5.7 dB under the screens at 250–600 Hz (baffle step), circle−IEC matches diffrac to 1.4 dB RMS, IEC 60° off/on on the 3 cm piston (−3 dB 3.45 kHz, null 7.96 kHz); System D: tweeter ~9 dB above the mid, crosses at ~950 Hz but its resonance is 1.45 kHz (Lab D) → crossover ~2.5–3 kHz, woofer −15.6 dB at 30° above 3 kHz, phase compensation d = −1.15 m, tweeter−mid +163° at 300 Hz → +76° at 3 kHz. Gotchas: the UMIK channel jumps ~20 dB above 18.4 kHz (plots stop at 18 kHz); `phaseunwrap` draws into the current figure; `diffrac` returns a different frequency axis per geometry. Vault: `Labs/Lab E - Runthrough.md` (+ `Images/LabE/`), **`Labs/Lab DE - Quiz model answers.md`** (Q10 + Q11 drafts, figures in `Labs/Lab DE - Quiz figures/`). Site `#labE`: measured overlays on all benches + new `bench-labEmeas`, `bench-labEsys` (data `labE_measured.js` from `Study Bench/tools/export_labE.py`). **Reference report** (pushed 20-Oct, labs repo `Lab E/report/LabE_reference.tex` + `.pdf`, figures in `Lab E/report/reference_figures/` so `Lab E/figures/` stays free for the teammate's own plots; vault copy `Labs/Lab E - Reference report.pdf`) — marked "reference version, not the hand-in" like Lab B/C; Overleaf still has to pull it from GitHub by hand. **Next:** write Q10/Q11 in own words and submit quiz D/E by **Mon 26-Oct**.
- **34870 Loudspeaker project (System D) — DESIGNED 26-Oct-2026** in the labs repo `Project/`. `main` = ready-to-use only: work plan `report/Project_todo.tex` (the group wants to work through it themselves, step by step: don't solve tasks on `main`), `matlab/export_systemD.m` → `data/` (Zi/TF LTspice files, names unique per unit, d = −1.15 m; `data/csv/` same as f,re,im), `ltspice/units/Unit_{woof,mid,tw}.asc` + `System_template.asc` (`gen_templates.py --verify`). Branch **`project-solution`** = full solution: Task 1 box fit `ltspice/task1/box_model.py` (+ `.step` LTspice `Task1_WooferBox.asc`), crossover engine `design/xover.py` + `design.json`, LTspice `System_D_design.asc` (`gen_system.py --verify`, matches xover.py), report `report/Project_report.tex` filled (numbers from generated `results_*.tex`), and the app **Crossover Studio** (`app/`, `build_app.py --test`; artifact https://claude.ai/artifact/SrN833vsTXCRUjdVf2UDi9). Design: one vent L = 160 mm (f_B 24.6, f_3 33 Hz), LR4 325 Hz digital, woofer −4.5 dB, mid LP2 0.82 mH/6.8 µF, tweeter HP2 5.6 µF/0.22 mH + L-pad 4.7/3.3 Ω, all polarities +, ±2 dB on axis 150 Hz–15 kHz. Findings: the vent's f_B moves half as much with L as the tube formula says (per-length M_AP fitted; measure both vents' diameters + telescope range), losses appear only with the vent open (port losses), driver V_AS 204 L vs data sheet 165. Overleaf's GitHub sync only sees `main`. Quiz part 1 Sun 8-Nov, part 2 Mon 30-Nov, demo Thu 3-Dec. **8-Nov-2026 (pushed 17a4217):** the source of truth is `Project/Final design/` on `main`. The group agreed on the fitted driver set (Bl 8.283, Le 1.498 mH; not Louis's `extract_ltspice.m` set). New course-style circuits: `ltspice/task1/Woofer_Vented_L160.asc` (Louis's drawing with the fitted values, `gen_vented_course.py --verify`) and `ltspice/System_D_course.asc` (course template row per unit, no box stage, `gen_system_course.py --verify` = xover.py to 0.00 dB). `plot_vented_ltspice.py` and `plot_system_ltspice.py` draw the quiz/report figures from LTspice output into `figures/`. The report has both, plus a section on how the `.inc` files work. Study guide artifact: https://claude.ai/artifact/VUzWqsYsKXDffSh1KDfLps (source `Final design/quiz/guide/`, gitignored). **Quiz part 1 SUBMITTED 8-Nov** (all answers, Q5/Q10 texts and figures: vault `Project/Project Quiz 1 - Submitted answers.md`; site `#feedback` block "What we answered"). Facts settled for it: Lab D free air + closed box were measured **without** filling (brief 2b), the vented runs and near field **with** filling, so the fitted vent mass/losses describe the filled box; **both vents open was never measured** (model only, M_AP ≈ 52 estimated). **Desktop app Crossover Studio** (Tauri 2 + Rust + React, public repo `MadsRudolph/crossover-studio`, cloned at `~/crossover-studio`, 26-Oct-2026): any group imports its Lab D/E `.mat`/`.txt`/`.csv` through the wizard; bundled System D profile. Gates: `npx tsc --noEmit`, `npx vitest run` (179 tests), `cargo test` in `src-tauri/` (Rust via `eval "$(mise env -s bash)"`), `npm run tauri build -- --bundles appimage,deb`; `scripts/verify_ltspice.py` runs the LTspice export headless (matches the engine within 0.0001 dB). A `v*` tag triggers the Windows build in GitHub Actions (not tagged yet).
- **34870 Project lab day — MEASURED Tue 10-Nov-2026** (anechoic 13–15, Zi/Nfield 15–17; labs repo `Project/Final design/lab-day/`, commits ca289e6 + a4f89ad). Results PDF `results_2026-11-10/LabDay_Results.pdf` (vault copy `Project/Lab Day 10-Nov - Results.pdf`), log `LOG_2026-11-10.md`, clean data `data/` (`matlab/import_labday.m`; untouched lab-PC files in `raw data/` (committed 27d3589, ~100 MB)). **Settings that matter:** MiniDSP filters from `data/dsp/*.txt`, **Out 1 = −5.8 dB** (it sat at 0 dB in R1 tries 1–2 because the design's −4.5 was never typed in, then was set to −5.8; the lab chain's woofer path is ~1.3 dB hotter than the model; recheck in the IEC room. An earlier write-up said −10.3: wrong, corrected 11-Nov), Out 2 0 dB, amplifier ~45 %, placement as Lab E, units selected with the **switchboard** (woofer / mid / tweeter ON/OFF, as in Lab E). **Results:** woofer vs mid/tw −0.1 dB, flip notches 315 Hz −32 dB / 4161 Hz −28.6 dB (deeper than the model: well in phase), repeat 0.16 dB, sum check 0.10 dB; on-axis spread 7.1 dB vs model 4.0 because the **tweeter is ~2.7 dB low and the mid ~1.5 dB high** → proposed **Rp 3.3 → 8.2 Ω** (spread 5.3 dB, predicted from run R2's own phase-coherent units, `matlab/pad_predict.m`). Near field was taken with the vent at **200 mm** (group's memory; design is 160 mm) and matches Lab D 200 mm, so the box is unchanged. Not measured: R4 30°, impedances Z1–Z4; the bare-system Lab E re-check was run but not saved. **Next session:** the graph-first kit `lab-day/kit/` (`lab P`, `lab S`, …; instructions box before each step, dashboard with verdicts after, `test_lab` PASS; README there), USB folder `34870_Group10_ProjectLab_2026-11-12/`. The group said the old section scripts were too hard to use on the day. **11-Nov:** MATLAB GUI `kit/labgui.m` (`labgui('demo')` to rehearse; light/dark; switchboard indicators), folders split into run/edit files vs `core/` + `tests/` (Tuesday scripts now in `manual/`, after-lab scripts in `analysis/`), pushed eef206f. A comparison GUI by Fable 5.2 lives in the worktree `/home/mads/Labs-gui-alt` (branch `gui-alt`, pushed). **The lab PCs run MATLAB R2019b**: both GUIs were made R2019b-safe on 12-Nov (no GridLayout colours, WordWrap or 'fit' unless supported, one-value `yline`, `print` fallback for `exportgraphics`). **To go to the lab, copy the labs repo's `LabPC/` folder** (both GUIs, self-contained, handoff in `LabPC/README.md`; rebuild with `bash LabPC/make_labpc.sh` after changing either GUI).
- **34870 listening test: MiniDSP gain automation — WRITTEN 26-Nov-2026, NOT yet run on hardware** (labs repo commit 53cc40f). The control panel `Project/Final design/listening-test/control-panel/` can set the school's **MiniDSP 2x4 HD** Out 1 (L/D/H = −11.6/−5.8/0 dB) and Out 2 = 0 dB over USB before each guided step plays, via the open-source **minidsp-rs** CLI (no official licence needed; filters untouched). It runs on the **laptop** in the listening room: `bash minidsp/setup_minidsp.sh` (v0.1.12 → `~/.local/bin`), then `--udev` (sudo) and replug, then the README's *First hardware check* with the amp off, then tick "MiniDSP automation" in the Output view. Tests: `python3 -m unittest discover -s tests` (27, mocked). Open on hardware: `-o json` status, real error texts, whether the udev rule is needed, whether gains survive a power cycle; don't run `minidspd` at the same time.
- **34654 Assignment 3 EMC — MODELLED 22-Sep-2026, measurements still to be taken** (TPS40200EVM-001, 12 V → 3.3 V / 2 A, 300 kHz, EN 55022 class B conducted). Folder `5. Semester/Circuit Technology and EMC/Assignment 3 - EMC/`: `calc/lisn_estimate.py` (current-divider hand model: pulse-train Fourier series → C1‖C2 vs the CISPR 16 50 Ω/50 µH LISN), `ltspice/gen_emc_ltspice.py` (writes `Buck_LISN_noFilter.asc`, `Buck_LISN_withFilter.asc`, `Filter_S21.asc`; `--run` batch-runs LTspice under wine, ~100 s per transient, and plots into `results/`; `preview_asc.py` is a copy of the Lab A renderer), `measurements/` (CSV templates with the limits pre-filled + lab-day checklist). Vault: `Projects/Assignment 3 - EMC - Runthrough.md` + `Images/Assignment3/`. **Result:** fundamental ≈ **100 dBµV** if C1's ESR is the BOM's 0.3 Ω, ≈ 80 if it is the OS-CON datasheet's 0.03 Ω (hand and LTspice agree within 3 dB to 2.4 MHz); limit 60 QP / 50 AV. Proposed filter: **22 µH + 10 µF X7R 1210 (≈5 µF at 12 V) ‖ 100 nF ‖ 2.2 Ω + 47 µF damping**, corner 15 kHz, 52 dB at 300 kHz. Gotchas: a late-starting `.tran` stores time relative to the raw file's `Offset:` line; the residual with the DM filter in the sim is entirely the common-mode path through the switch-node-to-plane capacitance (10 pF guess → 66 dBµV, 1 pF → 46), so the second measurement decides whether a CM choke / Y-caps are needed. **Next:** bare-EVM measurement in b.325 r.261 (fill `measurements/emi_nofilter.csv`, read the real f_s), order the inductor + 1210 cap, S21 in 329A-020, re-measure, 11 slides.
- **62755 Assignment 2 (rectifiers) — Mads's parts 2.1 (b) + 2.4 PUSHED 4-Oct-2026.** The group report is an Overleaf project cloned as its own git repo at `5. Semester/Power Electronics/Assignments/` (gitignored + Syncthing-excluded; remote `git.overleaf.com/6abe85f58a2c9731747ed7bf`, token in `~/.git-credentials`; on the other PC clone it by hand in a terminal, the token prompt cannot go through Claude). Group of 5 (Andreas, Mads, Jonas, Sigurd, Inti). **Only touch Mads's parts** — teammates' sections and the template stay as they are. Scripts `Matlab/assignment_2_1.m`, `assignment_2_4.m` (+ `newfig.m`), figures in `Billeder/`. A 2.4: Ce = 393 µF, Le = 36.8 mH (< L_crit 42.4 mH → discontinuous), Vs = 120 V assumed, simulated RF 8.3 %. A 2.4 was cut to just (a) design + (b) Fourier table on 25-Oct (Mads found it overkill); the waveform/Fourier figures are no longer used. A `%%` note for Jonas sits above his 2.1 (a) (his 2)–5) are off; correct: 19.61 / 28.74 / 40.65 A, PF 0.927). Local build: the template's `\input` case does not match the file names and biber mismatches tectonic, so compile a scratch copy with lowercase symlinks + `backend=bibtex` + `\tcbuselibrary{skins}`.
- **62755 Lab 2 (single-phase rectifier, R/L/C/LC) — Mads's Task 3 (MATLAB) PUSHED 25-Oct-2026.** Overleaf project cloned at `5. Semester/Power Electronics/Labs/Rectifier Lab/` (remote `git.overleaf.com/6ad5dd00dfe20bb3c3f0eed1`). Simscape model `Matlab/lab2_rectifier_model.slx` (built by `build_lab2_model.m`, hand-routed wires; "no L" = 1 µH, "no C" = 1 nF); `matlab -batch lab2_rectifier` (~3 min) runs it and writes `Sim_tables.tex` + `Billeder/Lab2_*`; Rs 0.173 Ω / Ls 0.199 mH fitted to the measured load sweep (`doFit = true` refits, ~15 min), coil 0.36 Ω from the L28→L56 drop. Average over the solver output only after resampling to a uniform grid (plain mean of variable steps was 13 % off). Tasks 2 and 4 are scaffolds with red TODOs **left for teammates on purpose** (discussion points as `%` comments in `Task_4.tex`); LC rows were not in the measured data. Same local-build trick as Assignment 2.
- **34870 quiz feedback — READ 8-Nov-2026** (DTU Learn → Quizzes → View Feedback; the attempt pages are web components, so `get_page_text` misses the answers: walk the DOM incl. shadow roots via JS and return ≤900-char chunks, the extension blocks anything that looks like a query string). Lab A **89 %**, Lab B/C **98 %**, Lab D/E **98 %**; project quiz part 1 submitted 8-Nov, no feedback yet. Note `Labs/Quiz Feedback - Labs A-E.md` (every lost point with the grader's words + the right physics, recurring lessons, oral-exam drill), linked from the course index; site section `#feedback` (units bench `bench-fbunits`, quiz `"FB"`). Lessons: magnitude **and** phase, plot the requested variable (no transfer functions), resonance = impedance min (not a velocity peak), powers of ten instead of LTspice prefixes, no el. units on mech./ac. elements, |Z|max = R_E + (Bl)²/R_MS, separate runs are not phase-coherent, don't align a model so far that its bias disappears.
- **26-Nov-2026 vault audit + 34870 oral prep.** The vault was audited for 34870/34840 material since ~1-Nov: learn-sync works (last commit 18-Nov), and the **34840 notes for lectures 9–12 were written the same day** (decks only, no recordings): `Lecture Notes/Lecture {9..12} - ….md`, worked `Exercises/Work/Week {9..12} - ….md`, MATLAB `Week{9,10,11,12}_*.m`. Everything is checked against the official solutions. Sheet mix-up: **`34840_Problems 11_2026.pdf` is the sound-insulation set (worked as Week 12)**; the vibration problems are the old 31200 Problems 8 set under Learn module 11. The Week 8 note is now checked against Solutions 8 (the official 85.85 and 8.55 are a typo and a rounding slip). Site: new `l9to12.js` (10 benches), sections `#l9`–`#l12`, problems and quizzes. **34840 exam prep (26-Nov):** vault `Exam Prep/` = `Old Exams 2022-2024 - Worked.md` (topic map + every part-1 problem + all MC; official 2023 slips listed), `Cheat Sheet - 34840.md` + 2-page PDF (source `5. Semester/Acoustics and Noise Control/Exam/cheatsheet_34840.tex`), `Exam Day Checklist - 34840.md`; MATLAB exam toolkit `5. Semester/Acoustics and Noise Control/Exam/toolkit/` (T01–T15 fill-in templates, `run_all_checks` 116/116 pass). ⚠️ **MATLAB on the Desktop PC uses online licensing: test it with Wi-Fi off before 11-Dec** (exam = all aids, no internet). 34870 oral: 2-page `Exam Prep/Oral Cheat Sheet - 34870.pdf` (source `5. Semester/Electroacoustics/Exam/cheatsheet_34870_oral.tex`). Site deployed to Cloudflare 26-Nov (Wrangler login was fine; the earlier failure was a Cloudflare outage). New: **`Exam Prep/Oral Exam - Topic Map.md`** in the 34870 vault (the 10 oral topics from `34870_Oral_Exam_Rules_2026.pdf` → notes/labs/project, with the examiners' example questions; sign-up deadline **Fri 4-Dec**, aids printed/handwritten only). The **L11 note was checked against the deck** (pptx → `Slides/Lecture 11 - Radiation and acoustic environment (from pptx).pdf`), renamed without "(pre-read)", and got §8 *From the lecture* + §9 *Problems 11* (from the existing live script, now also `.m` + `.html`, light-theme figures `Images/Lecture11/L11_P*.png`; official solutions cover P1–2 only and plot 6 kHz where the sheet says 5). Site `#l11` got benches `bench-power11` (P2 power/η/Q/DI) and `bench-edge11` (simple edge-wave diffraction model), 3 sheet problems, 4 quiz questions, and a new `#oral` section. **Cloudflare deploy pending: `wrangler` auth expired on the Desktop PC (`npx wrangler login`, then `npm run deploy:cf`)**; artifact republished.
- **34840 exam tools (26-Nov-2026):** the agy-built `Exam/app/` was rejected (ugly, too tied to old exams) and replaced by **`5. Semester/Acoustics and Noise Control/Exam/formulas/acoustics-formulas.html`**: offline topic formula sheets (12 topics, solve any variable, symbol legend, Obsidian links per topic, MATLAB line for every formula solved for any variable via MATLAB symbolic solve, "Copy as MATLAB"). Gates: `node test.js` (654), `matlab_check.js` (298/298 lines); regenerate inverses after formula edits (README). Exam workflow = **live scripts**: `Exam/matlab/EXAM.mlx` (template, source `EXAM.m`; export PDF via Live Editor) and `Exam/matlab/Practice/Exam_{2022,2023,2024}.mlx` (questions + givens only). Mads works through them hints-first; **2024 problem 1 done (0.89/0.86 Pa, 89.7 dB(A)); next: 2024 problem 2 (monopole + antiphase pair)**, then 2023, 2022.
- **34870 Lecture 11 (Finn: radiation, environment, µ-speakers, nonlinear models) — PRE-READ 28-Oct-2026 for Mon 2-Nov 13:00** (no slides on Learn yet; Thu 29-Oct is project work): note `Lecture Notes/Lecture 11 - Radiation, Environment, Micro-speakers & Nonlinear Models (pre-read).md` from Beranek §13.7, ch. 8, §6.18 + the System D woofer; `5. Semester/Electroacoustics/LTspice/Lecture 11 - Radiation & Nonlinear/p11.py` (piston directivity, solid angle/baffle step/room, micro-speaker, RK4 nonlinear woofer with assumed Bl(x)/K(x)/Le(x), X_max = (18−6)/2 = 6 mm from the data sheet; `--verify` runs `P11_Nonlinear_Woofer.cir` (B-source state variables) in LTspice and matches to 0.000 dB; `--plots` → `Images/Lecture11/`). Site section `#l11` (benches piston, space11, microspk, nonlin in `courses/34870/l11.js`). **Next:** check against the deck/lecture, add *From the lecture*.
- **26-Oct-2026 lecture prep (Mon):** 34870 **Lecture 10 Advanced Topics** (mixed models + metamaterials, Frieder Lucklum; no problem sheet, the deck's five-layer wall example + slides 2/18 solved): note `Lecture Notes/Lecture 10 - Advanced Topics - Mixed Models & Metamaterials.md`, `Matlab/Lecture10_AdvancedTopics_MixedModels.m`, `LTspice/Lecture 10 - Mixed Models/p10.py` (3 models agree to 1e-10 dB; peaks 189 / 2731 vs 2395 Hz, −31 dB at 20 Hz). Checked against slide plots only. learn-sync files this deck under `_Learn/Lecture 10 - Advanced Topics/`, not `Slides/`. The old 22-Oct lecture (radiation/nonlinear) is now L11 on 2-Nov. 62755 **Lecture 5 DC-DC converters**: note `Lecture Notes/Lecture 5 - DC-DC Converters.md` + `Matlab/Assignment3_DCDC.m` (A3.1–3.8 solved; no official solutions; 3.3 worst case 27.5 mH; slides 32/36 critical-L formulas look one (1−k) short, slide 17 ripple missing an L — ask Ashraf). A3 deadline not announced.
- **62755 lecture 3 (diode rectifiers, 21-Sep)**: pre-read `Lecture Notes/Lecture 3 - Diode Rectifiers (pre-read).md` written from the new deck (equations typed out, Assignment 2 mapped to sections; A 2.1 is Rashid ex. 3.4 at 50 Hz instead of 60 Hz, so book answers do not match). To be checked against the lecture. Simscape + Simscape Electrical are installed in MATLAB R2026a on this PC. The course's numbering runs a week behind the slide file names.
- **34870 MATLAB Live Scripts for every problem set (24-Sep-2026)** — `5. Semester/Electroacoustics/Matlab/` (index `README.md`): Lectures 1, 2 (+ bonus), 3, 4A, Problems 4, 5, 6, 7, each `.m` source + `.mlx` (gitignored, Syncthing) + `.html` export. Style Mads asked for: formula stated first as an equation, then one plain MATLAB line, result shown, official answer next to it; no helper functions/loops/printf. Matching LTspice generators with `--verify`/`--preview` in `5. Semester/Electroacoustics/LTspice/<Lecture N | Problems N>/` (all reuse the Lab A builder). Headless `export` needs `CatchError=true` on this install. Known official-solution discrepancies are listed in the Matlab README (e.g. Problems 6 M250 9.6 comes from a mistyped 1.1m gain).
- **34870 Lecture 7 (moving-coil loudspeakers, 24-Sep)** — note `Lecture Notes/Lecture 7 - Moving Coil Loudspeakers.md` written from the deck + Problems 7 (no solutions or recording yet; every bracket answer reproduced). Problem 4 in LTspice: `5. Semester/Electroacoustics/LTspice/Problems 7 - Loudspeaker/p7.py` (prints P1–3, writes `P7_315SWR_Baffle{,_LossyLe}.asc`, `--verify --plots` runs LTspice headless against the closed form and writes `Images/Lecture7/`; reuses the Lab A builder from the labs repo). Gotcha: the data sheet's M_MS includes the air, so the circuit's mechanical mass is M_MD = 88.2 − 2·S_D²·M_A1 = 74.6 g. Site section `#l7` with a driver bench and a Lab D T-S-measurement bench.
- **34870 Lecture 8 (loudspeaker enclosures, 1-Oct)** — note `Lecture Notes/Lecture 8 - Loudspeaker Enclosures.md` written from the deck + Problems 8 on the day (no recording/solutions yet; every bracket answer reproduced). `5. Semester/Electroacoustics/LTspice/Problems 8 - Enclosures/p8.py` prints P1–2 against the brackets, ports the course's `ventbox.m` tables to Python (parsed straight from `_Learn/.../VentedBox_Matlab.zip`, no MATLAB needed; headless MATLAB hung on a second `ventbox` run) and `--plots` writes `Images/Lecture8/`. Gotchas: the sheet's P2 brackets are chart readings (`ventbox` differs up to 10 % in f_B for the SWR 308); slide 14's α = 4.3 needs the unrounded Q_TS = 0.305. No LTspice generator for P3/P4 yet. Site section `#l8` with a closed-box and a vented-box bench.
- **34870 lecture recordings → transcripts (8-Oct-2026):** lectures 7, 8 and 9 transcribed (`Lecture Notes/Transcripts/`), each note has a *From the recording* section; L7 §8/§12 corrected (Lab D uses the **added box** for V_AS; near field avoids room reflections, not room resonances). Lecture 6 (6A–6C) transcribed too: §9 peak frequencies corrected (1″ ≈ 10+ kHz, ½″ 20s, ¼″ ≈ 50 kHz); its open questions (tube-end vs baffled T(s), type A/B for Lab C) are NOT answered in the recordings. Recordings 4B and 5 are playable but not transcribed. Script pattern: faster-whisper large-v3 in `~/.local/share/whisper-venv`, English forced + a vocabulary prompt, `condition_on_previous_text=False`, audio decoded with ffmpeg (the venv's PyAV is incompatible); ~6 min per 30 min of audio on the RTX 3060.
- **34870 Lecture 9 (loudspeaker systems / crossovers + project intro, 8-Oct)** — note `Lecture Notes/Lecture 9 - Loudspeaker Systems & Crossovers.md` from the deck, Problems 9 (in `Project/`, not `Exercises/`) and the official solutions; the recording arrived truncated and was replaced by a full download on 8-Oct, transcribed with faster-whisper large-v3 on the GPU (venv `~/.local/share/whisper-venv`; PyAV in that venv is broken, so decode with ffmpeg and pass the samples) into `Lecture Notes/Transcripts/Lecture 9 - transcript.md`, findings in §7.6 of the note. `5. Semester/Electroacoustics/LTspice/Problems 9 - Crossovers/p9.py` checks P1–2 and writes `P9_3_BW2_250Hz.asc` / `P9_3_LR4_250Hz.asc` (woofer + midrange in closed boxes, filters as `.param` expressions of `fc`, `Q`, `pol`; `--verify --plots` matches the closed form to 3e-5, figures in `Images/Lecture9/`). Findings worth remembering for the project: the course `DigitalCrossover.m` makes **Butterworth** biquads (n=2 → Q 0.707, n=4 → 0.541/1.307), not Linkwitz-Riley; the example `.asc` in the passive zip is drawn as a **high-pass** although the guide calls it a low-pass; slide 10's 10.06 µF should be 10.61 µF; an LR4 ladder on a real woofer gave a +9 dB bass hump in P3. Site section `#l9` (crossover-sum bench + two-driver bench).
- **34870 Lecture 0–6 notes** in `Lecture Notes/` (lecture 6 of 17-Sep was **not attended**: the note is built from decks 6A/6B/6C, Problems 6 and its official solutions, with open questions listed at the end to check against the recordings `Slides/34870_Lecture_6*_E26.mp4`); lectures 0–4 each with KiCad/ngspice companion sims for the in-class problems (`5. Semester/Electroacoustics/KiCad/<Lecture N | Problems 4>/Problem_*`).
- **34840 lectures 3, 5, 6, 7 + weeks 3, 5, 6, 7 (20-Oct-2026)** — vault `Lecture Notes/Lecture {3,5,6,7} - ….md` and `Exercises/Work/Week {3,5,6,7} - ….md` (all weeks 1–7 now have a worked note; L1/L2/L4 predate the v2 decks of 9-Oct, which only add symbol explanations), MATLAB formula-first scripts `5. Semester/Acoustics and Noise Control/Matlab/Week{3,5,6,7}_*.m` (run headless). Weeks 3/5/6 match the official solutions (Solution 6 prints 34.4 Hz for (1,0,0): a rounding slip, 34.3 is right); **week 7 has no official solutions yet** — answers match the sheet's printed ones, recheck when `Solution 7` arrives, and check the L7 note against the lecture. The SLM solution's `.wav` names differ in case from the zip (rename on Linux). Lab exercise: guide + sign-up are under the Learn *assignment* (learn-sync does not fetch assignments), labs run lectures 8–11. **Lab exercise PREPARED 20-Oct-2026; slot Wed 28-Oct 13:00** with Joan Escandell Martin + Louis Andrianne (report due Wed 11-Nov): guide fetched from the Learn assignment (course OU is **325533**, not the 190085 in state.json; the dropbox API works with that OU) into vault `Labs/34840_Laboratory exercise 2026.pdf`; prep note `Labs/Lab Exercise - Preparation.md` (modes 39.2/52.2/54.9/65.3/67.4 Hz at 20 °C, T20/T30 rules, −14 dB derivation, data sheet), `5. Semester/Acoustics and Noise Control/Lab/` (`lab_prep.m`, `lab_soundpower.m` with placeholder data, `data/*.csv` templates), Claude Docs primer "34840 Lab Exercise — Understanding Guide" (https://claude.ai/code/artifact/d20e9009-902f-49d2-a238-c0af3ae92c56), site `#lab`, and the interactive **Room Lab Explorer** artifact (https://claude.ai/artifact/4AmSYVRxKxJN2KccXtqXEq, source `5. Semester/Acoustics and Noise Control/Lab/explorer/room-lab.html`: modal room simulator, decay/T20-T30 analyser, absorber λ/4 and 2-D ray models with staggered diffusers, sound-power calculator). Group report due 2 weeks after the slot, ≤10 pages, file `34840_ex_s…_s…_s….pdf`.
- **34840 Lecture 8 Loudspeakers — PREPARED 26-Oct-2026 for Tue 27-Oct** (Finn): note `Lecture Notes/Lecture 8 - Loudspeakers.md` (from the 33-page deck + Finn's supplement *Introduction to Loudspeakers*; questions for the lecture in §15), worked `Exercises/Work/Week 8 - Loudspeakers.md`, MATLAB `5. Semester/Acoustics and Noise Control/Matlab/Week8_Loudspeakers.m` (headless run reproduces every printed answer). No official solutions yet. Constants that reproduce the sheet: **ρ = 1.2, c = 343** (week 5 used 344); P4 gives 8.53 dB against the printed 8.55 (c rounding). Site `#l8`: benches `bench-driver8` (P3, with directivity), `bench-space8` (P1/P2, 4π vs 2π), `bench-headphone8` (P4). **Next:** check the note against the lecture and the official solutions when they arrive.
- **34840 Lab exercise — MEASURED Wed 28-Oct-2026** (with Joan + Louis; report due **Wed 11-Nov**). Own git repo `5. Semester/Acoustics and Noise Control/Lab Exercise/` (`MadsRudolph/34840-lab-exercise`, private, gitignored from the umbrella + excluded from Syncthing; Overleaf imports it, main doc `report/main.tex`). `raw/` = untouched USB copy (581 MB, Desktop PC only, gitignored) + WhatsApp setup photos; `matlab/export_lab_data.m` builds `data/` (T20/T30 table + averaged decay CSVs from `rev-*.fig`, raw decays resampled to 16 kHz single in `data/decay/`, 48 kHz copies local-only in `data/decay_48k/`, fan p² CSV). Condition order: wo = empty, wa = absorbers, was = abs+diffusers, ws = diffusers (decay-checks 1–4 in that order). The fan `.mat` variable is named `bgpsq` but holds the fan's p²; the 250 Hz band spreads 22 dB over the 3 positions (pos 3 on a mode), quick L_WA ≈ 82 dB(A) with diffusers-only T30. **Missing for the report:** part A mode frequencies + minima, temperature, panel sizes, source/mic positions, listening notes; whether photo order a/b/c = positions 1–3.
- **The Study Bench (14-Sep-2026)** — `5. Semester/Study Bench/` (`core/`, `courses/<code>/`, `hub/`, `python3 build.py`, `./deploy.sh`): hub at study.madsrudolph.dev with **34870 *The Analogy Bench*** (lectures 0–10 plus a **lumped-element crash course** `#lumped` added 26-Oct: sketch→circuit stepper in both analogies, impedance-curve reader with a guess-the-network game, S/Bl domain-crossing bench; L10 benches ear drum / five-layer wall LEM-mixed-TMM / band gaps, all in `courses/34870/l10.js`; every problem set with official solutions, Lab A with four live benches, Lab B with a BEM-data bench, Lab C with an f_s/Q → backplate bench, Lab D impedance + near-field benches, Lab E baffle/directivity/phase benches) and **34840 *The Sound Bench*** (lectures 1–8, 32 benches, 47 problems, weeks 1–8; L7 written from the slides on lecture day, L8 the evening before; the 34840 artifact was republished 26-Oct, it had been stuck on a lectures 1–3 build). **Public at https://study.madsrudolph.dev** (Cloudflare static-assets Worker, `npm run deploy:cf`; Wrangler is logged in on **both** PCs via `~/.config/.wrangler` since 24-Sep-2026), mirrored on the home server **CT 116 `study`, http://192.168.50.220** (nginx, `./deploy.sh`), and as a Claude artifact (URL in the README). Extend it lecture by lecture per the `study-bench` skill.
- **KiCad ↔ ngspice recipe** (controlled sources): instance fields `Sim.Device=SPICE`, `Sim.Params=type=\"G\" model=\"<gain>\"` with escaped quotes; G-source current flows N+ → N−; every node needs a DC path (100 MΩ leak). Written up in `Labs/Lab A/README.md`. LaTeX on **both** machines: `~/.local/bin/tectonic` 0.17.0 (no TeX Live installed; the laptop got the GitHub release binary on 24-Sep-2026).

### 🚩 Open questions / gotchas
- **62755 exam: Mon 7-Dec-2026** (confirmed by Mads 29-Nov; the old E1A/E2B worry is settled, no clash with the 34870 oral).
- **Monday is two campuses:** 62755 Ballerup 8–12 → 34870 Lyngby 13–17.
- **34840 is a formal prerequisite for 34870** but they run in parallel; the 34870 staff hand out an acoustics background note to bridge it.
- **34654 group deadline:** sign up in DTU Learn (groups of 5) before **Tue 8-Sep 14:00** or you get auto-assigned. Also: opening quiz + Discord before the first lecture.
- **34870 simulator:** LTspice already installed and known; current default for own work is **KiCad/ngspice** (QSPICE is the personal preference). Lab A and the in-lecture examples are LTspice-specific, so keep both. Groups of 3 for labs + project.
- **62755 slides for weeks 9 and 12** (multilevel inverters, AC voltage controllers) not handed out yet.
- **34654 learning reflections go into a DTU form** — write equations in plain text, not LaTeX.

### 📂 Where the 5th-semester material lives
- **Obsidian** `Obsidian/Courses/<code> …/` — each has `Lecture Notes/ Slides/ Exercises/ Formulas/ Literature/ Images/` plus per-course extras (`Labs/`, `Project/`, `Projects/`).
  - **34870:** `Literature/00 - Basic Material/` (course plan, acoustics note, LTspice quick guide) + `Literature/Metrology - BIPM/` (SI Brochure 9th ed + concise + FAQs + appendix 3, pulled from bipm.org — required for the 17-Sep metrology lecture). Books (Leach, Beranek, Lenk, Peters) are **behind the DTU library login — not in the vault**; links are in the index note.
  - **34840:** `Literature/` (main text, loudspeaker intro, lecture plan) + `Literature/00 - Prerequisites/` (complex numbers + signals refreshers; video lectures stay on DTU Learn).
  - **62755:** `Slides/` — Lectures 1–7 as handed out.
  - **34654:** `Projects/` — the 4 assignment briefs (Passives, PCB, EMC, Environmental) + `Literature/Reference Designs/` (the two PCB schematic options and the TI TPS40200EVM-001 user guide).
- **Repo working folders:** `5. Semester/{Electroacoustics, Power Electronics, Acoustics and Noise Control, Circuit Technology and EMC, Nonlinear Transducers}` — tool-oriented subfolders (LTspice, Matlab, Simulink, PSCAD, C2000, KiCad, Labs, per-assignment folders).
- Planning truth: `Obsidian/Notes/DTU Study Path.md` (§5.1–5.5) + dashboard `Obsidian/Home.md`.

---

## AUTOMATION: learn-sync — DTU Learn → vault, unattended (since 31-Aug-2026)

Course material now arrives on its own. A Proxmox container polls DTU Learn every
3 hours, files new material into the vault, commits the notes to git, lets
Syncthing carry the binaries, and posts to Discord. **Don't download course PDFs by hand — check that it ran.**

- **Where:** Proxmox `192.168.50.200` → LXC **114 `learn-sync`** at `192.168.50.182`
  (Debian 13, unprivileged, `nesting`+`keyctl`, `onboot=1`). Docker + Compose inside.
- **Code:** `tools/learn-sync/` in this repo. 140 tests, `python -m pytest` (no network).
- **Live paths on the container:** `/srv/learn-sync/{app,repo,session,ssh}`.
  (`rclone/` is gone — this container no longer talks to Google Drive.)
  `app/` = deployed copy + `.env`; `repo/` = its own clone of this repo (the delivery target).
- **Commands:** `docker compose run --rm learn-sync sync [--dry-run] | auth | discover`
  from `/srv/learn-sync/app`. Logs: `journalctl -u learn-sync`.
- **Getting code changes onto the container** — a `git push` alone does nothing; the
  service runs what is baked into its image. SSH in (`ssh root@192.168.50.182`) and:
  ```
  cd /srv/learn-sync/repo && git pull --rebase
  cp -r tools/learn-sync/src /srv/learn-sync/app/
  cd /srv/learn-sync/app && docker compose build
  ```
  Editing `rules.yaml` needs only the `git pull` — rules are read from
  `/repo/tools/learn-sync/rules.yaml` at run time, not from the image.
- **Changing the Discord webhook:** `nano /srv/learn-sync/app/.env`, no restart needed.
- **Schedule:** `learn-sync.timer`, every 3 h ±10 min jitter.
- **Which courses:** `tools/learn-sync/rules.yaml` → `semesters: [e26]`. **Update this
  each semester** — every DTU enrolment reports `IsActive: true` forever (even 2024
  courses), so the semester token in the Brightspace code (`DTU_e26_34870`) is the
  only thing scoping the sync.
- **Where files land:** per-course ordered rules in `rules.yaml`, first match wins;
  anything unmatched goes to `_Learn/{module}/`. Each course gets a generated
  `_Learn/INDEX.md` (the Learn module tree, linking to where each file actually went)
  and `_Learn/Announcements.md`. Deadlines go into `Home.md` between
  `<!-- learn-sync:deadlines -->` markers — nothing outside those markers is touched.

### 🚩 learn-sync gotchas
- **Auth is a saved browser session**, not a password. `storageState.json` lives in
  `/srv/learn-sync/session/`. When it expires, Discord says "re-auth needed": run
  `learn-sync auth` (headed browser, sign in by hand) and copy the file over.
  `LEARN_USER`/`LEARN_PASS` **are set** in `.env`: an expired session is refreshed
  against ADFS with them, so **a DTU password change breaks the sync** (`bad_credentials`
  in the journal, every 3 h). Update `LEARN_PASS` (`ssh -t root@<proxmox>
  'pct exec 114 -- nano /srv/learn-sync/app/.env'`; single-quote it if it holds `$ # space`).
  Seen 9–20 Oct 2026: 81 failed runs; the first edit still had the wrong value, a second
  edit fixed it (password login re-tested OK on 20-Oct). Test without touching the live session:
  `ensure_authenticated()` on a fresh context with a throwaway storage path. **Re-auth from a PC:** venv
  with `playwright==1.62.0` + `playwright install chromium`, open a persistent context on
  `https://learn.inside.dtu.dk/d2l/home`, `page.wait_for_url(...d2l/(?!login))`, then
  `context.storage_state(path=...)` (a `time.sleep` poll never sees the URL change: the
  sync API only updates on calls). Then `scp` to Proxmox → `pct push 114 … /srv/learn-sync/session/storageState.json --perms 600`
  and `systemctl start learn-sync.service`. **Off the home LAN** the laptop does not accept
  Tailscale subnet routes: reach Proxmox at its Tailscale IP `100.97.159.115`.
- **DTU Learn is Brightspace and its Valence APIs work with just the session cookie** —
  no institution app key. Endpoints in `tools/learn-sync/src/learn_sync/collectors/`.
  If a collector returns nothing, run `learn-sync discover` to dump live payloads.
- **`Link` topics carry a `Url` exactly like `File` topics** — filter on
  `TypeIdentifier`, or you download Panopto links as if they were PDFs.
- **The Playwright pin in `requirements.txt` must equal the Dockerfile base image tag.**
  The image ships browsers for exactly one version; a floating `>=` breaks at launch.
- **34654's Learn content area is empty** (0 modules). That is correct, not a failure.
- **Brightspace served the 34870 lecture videos as ZIPs** (one `Lecture N/<name>.mp4` inside) under the `.mp4` name, so every recording 4B–8 was unplayable ("moov atom not found"; the first four bytes are `PK\x03\x04`). Fixed 8-Oct-2026: the vault copies were unzipped in place, and `sync.py` now has `unwrap_zip`, which unpacks a single same-extension member whenever a non-`.zip` file arrives zipped. If a downloaded file will not open, check its first bytes before blaming the network.
- **CT 114 SSH:** when `ssh root@192.168.50.182` times out, go through the host: `ssh root@192.168.50.200 'pct exec 114 -- bash -lc "..."'`. A `git pull` there can refuse because Syncthing already delivered the new files as untracked; compare them with `git show origin/main:<path>` and remove them if identical.
- **If learn-sync dies with "Exiting because of an unresolved conflict"** (seen 20-Sep-2026): its clone is also a Syncthing node, so Syncthing can modify *tracked* binaries there (KiCad `.wbk`, fonts). When a push from a PC then deletes or moves those files, the service's `pull --rebase --autostash` cannot re-apply its stash and every later run fails. Fix on CT 114 in `/srv/learn-sync/repo`: `git status` → `git rm --cached` the "deleted by us" paths, `git stash list` / `git stash show --name-status` to confirm the stashes hold no course material, `git stash drop`, `git pull --rebase`, `systemctl start learn-sync`. Check `journalctl -u learn-sync` after moving or untracking folders.
- Deploy key `learn-sync (Proxmox LXC 114)` on this repo has **write** access.

### Syncthing — large binaries are NOT in git (since 14-Sep-2026)
PDFs, slides, videos, Simulink/Maple/MATLAB binaries are gitignored and replicated
**peer-to-peer by Syncthing**, not by Google Drive. There is no manifest, no
`download.py`, nothing to run after a pull — the files are simply there.

**The rule: git owns the text, Syncthing owns the binaries.**

Four nodes share the folder `dtu`:

| Node | Path | Device ID (first block) |
|---|---|---|
| Desktop (this PC) | `~/DTU` | `YJN3WPF` |
| omarchy (other PC) | `~/DTU` | `SF5B72F` |
| **CT 115 `syncthing`** — always-on, 192.168.50.219 | `/srv/dtu` | `GT6U36Z` |
| CT 114 `learn-sync` | `/srv/learn-sync/repo` | `TMFEEUW` |

The always-on node is what makes this work: the two PCs are almost never awake
together, so they sync *through* the server rather than to each other.

- **What syncs** is decided by `.stignore` at the repo root (committed, so every
  machine gets the same list). It is a **deny-list**: it names the text and source
  that git already carries, and *everything else syncs*. That is the opposite of
  the old manifest, which was an allow-list of "large" extensions and silently
  dropped anything nobody had added to it — that is how the `.slx` Simulink models
  and learn-sync's `.jpg` photos ended up stranded on one machine. A new binary
  format now syncs the day it appears.
- **Web UI** — <http://192.168.50.219:8384> (LAN/Tailscale only, per house rules).
  Credentials on the container in `/root/syncthing-gui-password.txt`.
- **Safety net:** CT 115 keeps **90 days of file versions** (staggered versioning)
  in `/srv/dtu/.stversions`, so a delete that has already replicated is still
  recoverable. The PCs keep no versions.
- **Google Drive is now backup only**, and only CT 115 writes to it:
  `dtu-drive-backup.timer` mirrors `/srv/dtu` → `gdrive:DTU/Backup-Syncthing`
  nightly at 04:15, moving anything deleted into a dated
  `Backup-Syncthing-trash/` folder instead of dropping it. **No PC has an rclone
  token any more** — which is the whole point: the token expiring
  (`invalid_grant`) is what broke the old pull on 14-Sep-2026.
- The old `gdrive:DTU/DTU_Vault_Assets` folder from the manifest era is left
  untouched as a historical copy. Delete it once you trust the new backup.

#### 🚩 Syncthing gotchas
- ⚠️ **omarchy still has to accept the share.** It was offline during the
  migration, so when it next boots, open its Syncthing UI and accept the `dtu`
  folder plus the two new devices (CT 114, CT 115). Until then that PC is not
  receiving anything.
- ⚠️ **Never put `.git` in a synced folder.** `.stignore` excludes it, and it must
  stay excluded: each machine keeps its own git state, and syncing `.git` between
  machines on different commits corrupts the repo.
- ⚠️ **`.stignore` itself is in the ignore list** and travels by git instead. Edit
  it in the repo, commit, and pull it on the other machines — editing it in the
  Syncthing UI on one node only changes that node. CT 115 is *not* a git clone, so
  it needs the file copied to `/srv/dtu/.stignore` by hand after a change.
- ⚠️ A few extension-less vendored text files (`LICENSE`, `Makefile`, cJSON test
  inputs) are named explicitly in `.stignore`. Anything similar that appears later
  will sync harmlessly unless added — it is a deny-list, so the failure mode is
  "syncs something it needn't", never "silently loses a file".
- ⚠️ Roughly 160 old PDFs were force-added to git years ago and are therefore
  carried by **both** systems. Harmless — same bytes from both sides — but it is
  why `git status` stays clean even though Syncthing also manages them.

### Writing conventions
- **Mermaid > ASCII art** in Obsidian notes.
- **Conversational English** in study notes; **Danish** in LaTeX dispositions and team `.asm`/report comments when the group's output is Danish.
- **Plain-text equations** (no LaTeX `$...$`) when the text goes into a Microsoft Form / DTU learning-reflection form.
- **Hints-first** when Mads is studying: "let's go through X" → small hint, then stop and wait. Full walkthrough only on an explicit "walk me through it".

### Commits
- **NEVER** add `Co-Authored-By: Claude` or any mention of Claude/AI. Commit messages read like a developer wrote them.

### 34870 labs repo (since 20-Sep-2026) — separate git repo, shared with the lab group, synced with Overleaf
`5. Semester/Electroacoustics/Labs/` is **its own git repo** (`MadsRudolph/34870-electroacoustics-labs`, private), gitignored from the umbrella and excluded from Syncthing (`.stignore`), same pattern as the 62711/62768 team repos. It holds every lab's working files and LaTeX report (`Lab A/` complete; `Lab B/`, `Lab C/` report skeletons). `cd` into it to work; on the other PC clone it into that exact path.
- **Overleaf (since 18-Nov-2026):** Overleaf links to the small repo **`MadsRudolph/34870-labs-overleaf`** (private, cloned at `~/overleaf/34870-labs-overleaf`, report sources + figures only, ~154 files / 32 MB), not to the labs repo, which is too big for Overleaf (a push from the old project deleted 112 files; fixed in 23a3cf7; **never push from that old project**). Round trip with `tools/overleaf_sync.py` in the labs repo: pull the small repo → `import` → commit in the labs repo; `export` → commit + push the small repo → Overleaf *Menu → GitHub → Pull*. Full workflow (import before export) in the labs repo's `tools/OVERLEAF.md`. Each lab has its own main document (`Lab A/report/LabA_report.tex`); `\graphicspath` lists both `../figures/` and `Lab A/figures/` so it compiles from either working directory.
- Build locally with `~/.local/bin/tectonic`. Figures are generated by `Lab A/sim/partN.py`; the vault copies live in `Obsidian/Courses/34870 Electroacoustics/Images/LabA/` and the PDF copy in the vault `Labs/` folder.
- `gh` hangs in non-interactive Claude sessions on this PC (its token is in the locked gnome-keyring); git over SSH works. Repo creation and collaborator invites have to be run by Mads in a terminal.

### Nested repos
`git add -A` works repo-wide as of 26-Aug-2026 (the old broken submodule under the LCD1 `regbot/Report` path is gone). Nested repos are gitignored: `5. Semester/Electroacoustics/Labs/` (above), plus `34655 …/Report/`, `62711 …/PWA Project/Report/`, `62711 …/Report-PWB/`. The 62711 and 62768 **team repos** are separate git repos with their own remotes — `cd` into them to work.

### NotebookLM
`python ~/.claude/skills/notebooklm/scripts/nlm.py ask "..." --notebook-id <id>` (`nlm.bat` is the old Windows wrapper) — shortnames `lcd1`, `dsp`; 62711 = `eb1f49b9-61a5-4494-8a3e-9821f8514324`, DSP = `5bd40a62-b09c-406d-b854-2ed2be6d894c`. Re-`login` if `auth-status` says NOT AUTHENTICATED; intermittent read-timeouts, retry.

---

## ARCHIVED: 34722 Linear Control Design 1 — RE-EXAM PASSED (oral, 25 August 2026) ✅

Course folder moved to `Obsidian/Archive/4th Semester/34722 Linear Control Design 1/` on 26-Aug-2026.

- **The story:** 3/20 on the June F26 written exam — not a theory gap, every miss was the trap distractor (reciprocals, dropped `+1`, marginal-gain-vs-inequality, non-physical signs). The re-exam was a **15-minute oral** at the board; prep was blank-sheet derivations, sketch drills and explain-aloud rather than solver drilling. Passed.
- **Assets** (all under the archived folder): `Exam Prep/` — `00 LCD1 — Exam Hub.md`, `RE-EXAM — August 2026 Study Plan.md`, `P1`–`P7` topic notes, `W-F26 — Worked Exam (MCQ).md` (all 20 worked), `Walkthroughs/`. Plus `Formulas/Exam Formula Cheat-Sheet.md` and `LCD1_Bible.md`.
- **🚩 Gotcha:** the previous-student helper scripts `4. Semester/Linear Control Design/EXAM/Helpers/bandwidth_second_order.m` and `crossover_frequency2bandwidth.m` use `4*zeta`/`4*zeta^2` where it must be `4*zeta^4`. The corrected formula is in the cheat-sheet §4.
- **Still live for 62755:** DTU lists 34722 as a prerequisite route into Power Electronics — the Bode / phase-margin / PI-lead material comes straight back for converter control loops.
- **The tool: lcd1-exam-suite (JS/Electron)** — was `C:\Users\Mads2\lcd1-exam-suite` on the retired Windows PC, own git; **not checked out on the Omarchy machines** (re-clone from its remote if needed). Launch `Launch-Desktop-App.bat` (warm) / `Double-Click-To-Run.bat` (cold). Tests `npm test` (453 green as of 8-Aug). ⚠️ `Launch-Desktop-App.bat` does **not** rebuild — after ANY source edit run `npm run build` or it silently runs old code. `lcd1-solver` (Python, same old PC) and `DTU/block-diagram-reducer` are **superseded predecessors** — don't develop there.
- MATLAB material: `4. Semester/Linear Control Design/EXAM/` → `Scripts/`, `Maple solutions/`, `Helpers/`, `Regbot/`. Past exams + quiz solutions: `Exercises/Solutions/Past Exams/` and `Exercises/Work/Quiz/Solutions/` under the archived folder.
- NotebookLM: `nlm.py ask "..." --notebook-id lcd1`.

---

## ARCHIVED: 62768 Electrical Energy Systems — project DONE (June 2026)

### ▶️ FIRST ACTION ON A FRESH PC
1. `git pull` in `~/DTU`.
2. PDFs in the **Obsidian course folder** are gitignored and arrive over Syncthing — nothing to fetch by hand. (The **team repo** below carries its own binaries directly in git — see note.)
3. Open the course index: `Obsidian/Courses/62768 Electrical Energy Systems/62768 Electrical Energy Systems.md` (system block diagram + 18-requirement table + asset links).
4. **Clone the team repo if not present** (see below).

### 📌 Course format
**Project-based (CDIO), no written exam** — assessment = group report + working functional model. Groups of up to 6. Intro: Mon 8-June-2026 09:00, room **X2.70**. Lab work in **V1.01-04**. Lecturers: Ashraf (ashka@dtu.dk), Sam (samro@dtu.dk), Audrey (auddel@dtu.dk).

**The product:** complete electrical energy system per the *Kravspecifikation* — AC-generator → 3× transformer → rectifier → self-built buck; solar + MPPT → 1F energy store → self-built boost → pulsing load; Arduino PID + monitoring. Converters & current sensing must use **discrete components** (op-amps OK).

### 🔧 THE TEAM REPO (shared with 6 teammates — separate git repo)
- **GitHub:** `github.com/MadsRudolph/62768-energy-system` — **private**, owner MadsRudolph.
- **On disk:** `4. Semester/Electrical Energy Systems/team/` — its own git repo (HTTPS remote). Mirrors the 62711 team-repo pattern.
- **Gitignored from the umbrella** (`.gitignore` ~line 106: `4. Semester/Electrical Energy Systems/team/`) so the nested repo can't trigger the `git add` nested-repo failure. To work on it: `cd` into `team/` and use its own git.
- **Layout:** `firmware/` (Arduino), `simulation/` (Simulink .slx + param .m — seeded with course buck/boost + 3-phase models), `hardware/{schematics,bom}/`, `docs/` (spec, lab guides, `docs/datasheets/`), `measurements/`.
- ⚠️ Unlike the umbrella, **the team repo tracks PDFs/.docx/.xlsx/.slx directly in git** (no Syncthing, no drive-sync) — it's a self-contained shared product repo.
- **TODO — invite teammates:** `gh api -X PUT repos/MadsRudolph/62768-energy-system/collaborators/USERNAME -f permission=push` (per teammate), then fill the team table in the repo README.

### Where the 62768 course materials live (personal, in umbrella repo)
- **Obsidian** `Obsidian/Courses/62768 Electrical Energy Systems/` — `Slides/` (6 lectures + intro), `Labs/`, `Literature/` (spec + `Datasheets/`), empty `Lecture Notes/Formulas/Images/` for own notes.
- **Code** `4. Semester/Electrical Energy Systems/` — `Three Phase Transformer/` + `DC-DC Converters/` Simulink models (the personal copies; team repo has copies too).

---

## ARCHIVED: 62711 Digital Systems Design — DONE (oral exam 28-May-2026, grade 4)

### ▶️ FIRST ACTION ON A FRESH PC (do this, in order)

1. `git pull` in `~/DTU` (you just did — that's how you got this).
2. **Open the master exam hub:** `Obsidian/Courses/62711 Digital Systems Design/Exercises/Work/Project/Exam Prep/00 PWF System — Exam Hub.md`. ~9 mermaid diagrams + full per-instruction walkthroughs + discrepancies section. Single entry point.
3. **Open the LaTeX disposition for the oral presentation:** same folder, `disposition_idc_regfile.tex`. Currently focused on **BRZ** (Branch on Zero) — traces RAM → IR → IDC FSM → PC for one BRZ instruction. Compile: `pdflatex disposition_idc_regfile.tex` (twice for cross-refs).
4. **The simple intuition note:** same folder, `STUDY — 01 PWA.md`. The "explain it like I'm new to this" version of the Datapath — three things in a loop, MUX B = immediate gate, MUX D = memory gate.

If Mads is still prepping: hints-first (see workflow conventions below). If it's exam-time: the hub + disposition are everything needed.

### ✅ EXAM-PREP ASSET VERIFICATION (confirm these exist after pull)

All in `Obsidian/Courses/62711 Digital Systems Design/Exercises/Work/Project/Exam Prep/`:

| Asset | File | Role |
|---|---|---|
| Master hub | `00 PWF System — Exam Hub.md` | Single entry — overview, block-by-block, instruction set, 6 worked microcode walkthroughs (all mermaid), §6 discrepancies, §8 exam-readiness checklist |
| LaTeX disposition (BRZ) | `disposition_idc_regfile.tex` | 1-page for 5-min oral presentation. FSM mini-diagram + signal-flow block diagram + 2-cycle walkthrough + 6 talking points |
| Simple study companion | `STUDY — 01 PWA.md` | Conversational Datapath intuition, with the two-cycle "where does an immediate come from?" deep-dive |
| Phase-0 inventory | `EXAM_PREP_INVENTORY.md` | What existed at start of exam prep + trust assessment per note |
| Fact-check report | `FACT_CHECK_REPORT.md` | 5 confirmed errors + 5 ambiguities cross-checked against VHDL + spec + lecture-10 + NotebookLM |
| Top-level wiring extraction | `EX — Microprocessor (top).md` | Full top-level VHDL + diagram trace. Every walkthrough references this. |
| Per-instruction walkthroughs | `EX — Instruction {ADD,LD,JMP,BRZ,LDI,SRM}.md` | Cycle-by-cycle each. SRM has the `b899da1` fix dissected in §9. |

If any missing after pull: the commit didn't reach this PC. Re-pull.

### 📌 Exam format

Oral exam, 5 min presentation + Q&A. Mads's plan:
- **Present:** the IDC state machine + signal flow for **BRZ**, using the LaTeX disposition. Trace RAM → IR → IDC (sees opcode + Z flag) → PS-signal → PC. Show the Mealy decision logic explicitly.
- **Q&A:** questions about the rest of the project (Datapath, FU, memory subsystem, microcode programs, design decisions).

Hub §6 ("Discrepancies & gotchas") + the disposition's §5 talking points are the script for Q&A.

### 🚩 THREE EXAM GOTCHAS (always worth memorising — these come up)

1. **AND/OR opcode swap.** Team's hardware: `OR = 0001000, AND = 0001001`. Textbook (Mano/Kime pp.490, 493) + Java assembler + lecture-10 slide 9: opposite. **The PWF spec footnote on page 1 acknowledges the textbook discrepancy.** Use `dsdasm` (team's Python assembler), NOT the Java tool — Java emits wrong opcodes for AND/OR.

2. **3-bit LDI immediate limit.** `LDI` can only load 0..7 (3-bit field zero-extended). For higher values (e.g. 0xFA = MR2/LEDs), use:
   ```asm
   NOT R2 R4         ; R2 = NOT 0 = 0xFF (R4 is 0 after reset)
   LDI R4 5          ; R4 = 5
   SUB R3 R2 R4      ; R3 = 0xFF - 5 = 0xFA → addresses LEDs
   ```

3. **BRZ/BRN test R[SA], NOT the previous instruction's flag.** Z/N are *combinational* outputs of the FU. In BRZ's EX0, the IDC defaults route `R[SA]` through the ALU (pass-A, FS=0000), and the resulting Z is what the IDC samples. So `BRZ A1, off` literally means "if R1 == 0, branch" — NOT "if the previous result was 0". To branch on an earlier op's result, put the destination in BRZ's SA slot: `add D2 A1 B3 ; brz A2, target`.

### 🚩 The hardware bug discovered 27-May-2026

`team/PWF/sources/hdl/PortReg8x8.vhd:71` writes MR1 from `Data_In(15 downto 8)`, but `Zero_Filler_2` always pads those bits to 0. **So any `ST` to address 0xF9 always writes 0 — the left two 7-seg digits cannot show non-zero data on the as-submitted hardware.** The team's `addsub_calc.asm` comment notes this cryptically (*"MR1 er reelt altid 0 pga. Zero_Filler_2"*) but never fixed it. One-line fix: change `Data_In(15 downto 8)` to `Data_In(7 downto 0)` matching MR0/MR2. Documented in detail in chat history (was found while testing a `show_a_b.asm` program). Good exam talking-point: "tell me about a design decision that turned out to be wrong".

### 🚩 The b899da1 IDC fix (Jonas, 13-May-2026, in team repo)

A real correctness fix late in the project. Two bugs:
- **EX2 had `BX` defaulted to the imm-field** instead of pointing at R8 — the Shifter was shifting the wrong register, SRM produced garbage. Fix: explicit `BX <= "1000"` in EX2.
- **EX1 had no Z-check** — `srm Rd Rs 0` (shift by 0) would decrement R9 from 0 to 0xFF and loop 256 extra cycles before terminating. Fix: add Z-check, exit to INF when imm=0.

Same commit enforced a "be explicit per state" discipline: changed default `next_state <= INF` to `next_state <= current_state`, so forgotten transitions get stuck visibly instead of silently falling through to fetch. Hub §6.11 + `EX — Instruction SRM.md §9` have the full story.

### Memory pointers

- [`project_62711_exam_prep_hub`](.claude/projects/.../memory/) — index of where the exam-prep folder lives, decisions locked in
- [`reference_notebooklm_ids`](.claude/projects/.../memory/) — 62711 notebook UUID = `eb1f49b9-61a5-4494-8a3e-9821f8514324`
- [`feedback_use_mermaid`](.claude/projects/.../memory/) — prefer mermaid diagrams over ASCII art in Obsidian notes

### Workflow conventions (follow these)

- **Hints-first.** "let's go through X" → small hint, STOP, wait. Full walkthrough only on explicit "walk me through it / do it for me".
- **Mermaid > ASCII** in Obsidian notes (per `feedback_use_mermaid` memory).
- **Conversational English** in Obsidian study notes. **Danish** in the LaTeX disposition and team .asm comments (matches the team's report and oral exam target).
- **NotebookLM:** `python ~/.claude/skills/notebooklm/scripts/nlm.py ask "..." --notebook-id eb1f49b9-61a5-4494-8a3e-9821f8514324` for fact-checking against ingested 62711 course material. Re-`login` if `auth-status` says NOT AUTHENTICATED; intermittent read-timeouts — retry.
- **VHDL truth source:** `~/DTU/4. Semester/Digital Systems Design/team/` — separate git repo (see "Team repo" below). For VHDL questions, this is the canonical source; the spec and lecture slides come second.
- **Commits:** NEVER add `Co-Authored-By: Claude` or any AI mention. Commit messages read like a developer wrote them.

### Team repo (separate git repo, not part of DTU umbrella)

`~/DTU/4. Semester/Digital Systems Design/team/` is the team's VHDL repo (`gigurd/Design-of-digital-systems-62711` on GitHub). Separate from this DTU umbrella repo.

Branch state (as of 27-May-2026): on `feature/tb-asm-examples`, fully merged into `origin/main` (PR #36). Local `main` fast-forwarded to match.

**Uncommitted in team repo (might or might not need pushing depending on what you want):**
- `PWF/tools/asm/examples/show_a_b.asm` — demo program writing A to MR0 and B to MR1. Exposes the PortReg8x8 MR1 bug (the left 2 digits stay at 00 even with this program because of the Zero_Filler_2 / PortReg(15:8) mismatch).
- `PWF/tools/asm/examples/btnl_test.asm` — diagnostic that echoes BTNL latch (MR4) to the LEDs. Verifies BTNL hardware path independently.
- `PWF/sources/hdl/Ram256x16.vhd` — patched `INIT_00` (with whichever .asm was last loaded via `dsdasm.py asm --vhdl`).

If you want these on the other PC: `cd` into the team repo and `git add` them explicitly, then commit + push.

### Known repo issue

~~Broken nested git repo under the LCD1 `regbot/Report` path made repo-wide `git add -A` abort.~~ **Resolved 26-Aug-2026** — that folder no longer exists and `git add -A` works repo-wide. See REPO CONVENTIONS above.

---

## ARCHIVED: 62743 DSP Re-exam — DONE (exam Wed 20-May-2026, code E2-B)

Still relevant as workflow reference. Assets live in:
- Hub: `Obsidian/Courses/62743 Digital Signal Processing (Reexam)/62743 Digital Signal Processing (Reexam).md`
- Exam skeleton: `3.semester/DSP/EXAMS/F26.m`
- Reference solutions: `3.semester/DSP/EXAMS/{E25_new,F24,F25_new,F23,F20,E19,E20,E22,F21}.m`
- Q1 cookbook: `Obsidian/.../Notes/Reference/Q1 via MATLAB cookbook.md`
- Helpers: `3.semester/DSP/Helpers/` (FIR_fourier, FIR_window, MK_values, …)
- Publisher: `3.semester/DSP/publish_pretty.py` (`pretty.bat` was the Windows wrapper)

DSP-specific conventions still in force if returning to DSP material:
- MATLAB comments in Danish with real `øæå`. Answers as bare `%%` then `% *Svar N-M:* …`.
- DTU notation: `Ω`=analog rad/s, `ω`=digital rad/sample, `f`=normalized `F/Fs`. `freqs`→rad/s; `bilinear`/`freqz`→Hz.
- NotebookLM for DSP: same `nlm.py` script, `--notebook-id 5bd40a62-b09c-406d-b854-2ed2be6d894c` (or shortname `dsp`).
- Official `*student solutions*.pdf` = absolute truth (supersedes NotebookLM).
