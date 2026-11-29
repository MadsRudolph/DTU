# Agent brief — 62755 Power Electronics exam prep

**Exam:** written, 4 h, **Mon 7-Dec-2026**, all aids allowed, no internet. 4 questions (~25 % each) that mix short theory answers with calculations. Assignments/reports also count. Assume a fresh start: so far only `Lecture Notes/Lecture 3 - Diode Rectifiers (pre-read).md` and `Lecture 5 - DC-DC Converters.md` exist.

## Sources
- Revision decks: `_Learn/Revision/Part 1–6.pdf` (~207 pages). **Start here**: these are the lecturer's own map of what is examinable.
- Sample exams: `_Learn/Exam samples/62755 Final Exam.pdf` (8-Dec-2023), `Exam62755-9-912-2022.pdf`. No official solutions.
- Lecture decks: `_Learn/Lecture */` (newest) and `Slides/` (older copies). Assignments: `Exercises/Assignment 1–4.pdf`.
- Existing work: `5. Semester/Power Electronics/Matlab/Assignment3_DCDC.m`, Assignments repo `5. Semester/Power Electronics/Assignments/` (own git, Overleaf; **read only**), Lab 2 `5. Semester/Power Electronics/Labs/Rectifier Lab/` (read only). Known slide issues: see `Lecture 5 - DC-DC Converters.md` (critical-L formulas on slides 32/36, ripple on slide 17).

## Your paths
`Obsidian/Courses/62755 Power Electronics/` (except `_Learn/`) and `5. Semester/Power Electronics/Exam/` (new).

## Deliverables (in this order)
- [x] 1. Fix the exam date in `62755 Power Electronics.md` (7-Dec; clear the E1A/E2B bug callout).
- [x] 2. **Topic notes** in `Lecture Notes/`, one per topic: intro/switches + protection + losses, power diodes, diode rectifiers, power transistors, DC-DC converters, inverters (incl. SVPWM), thyristors + controlled rectifiers. Built from the revision decks and lecture decks, with every formula stated and every symbol explained. Conversational English, Mermaid for diagrams.
- [x] 3. **Offline formula sheet** `5. Semester/Power Electronics/Exam/formulas/power-formulas.html`. Model it on `5. Semester/Acoustics and Noise Control/Exam/formulas/` (read its README + tests): topic pages, solve for any variable, symbol legend, a MATLAB line per formula, Copy as MATLAB, a node test, all MATLAB lines checked in MATLAB.
- [x] 4. **MATLAB exam toolkit** `5. Semester/Power Electronics/Exam/toolkit/`: fill-in templates per topic (waveform RMS/avg/form factor, rectifier R/RL/RLE/C and LC filters, PF/THD/DF, DC-DC buck/boost/buck-boost CCM/DCM + critical L/C + ripple, inverters with Fourier/THD and PWM, thyristor firing angle and overlap, losses/heat sink), formula-first style (formula as a comment, then one plain MATLAB line), plus `run_all_checks.m`.
- [x] 5. **Worked solutions of both sample exams** `Exam Prep/Sample Exam 2023 - Worked.md` and `2022`, solved with the toolkit (+ `.m` scripts). Flag every assumption.
- [x] 6. **Simulink/Simscape check models** for the typical circuits (optional, only if time allows). Simscape Electrical is installed in R2026a. **Dropped for the exam (coordinator, 29-Nov):** Simulink does not load offline on the exam laptop; the models that exist stay as pre-exam checks, no more work on them. Waveform plots are plain MATLAB (`toolkit/T13_waveform_plots.m`).
- [x] 7. **Cheat sheet** (2-page PDF, LaTeX via `~/.local/bin/tectonic`) and `Exam Prep/Exam Day Checklist - 62755.md`, including a test that MATLAB/Simulink run offline (online licensing!).
- [x] 8. `Exam Prep/00 Exam Hub - 62755.md` linking everything, with a topic → sample-exam-question map.

## Bench TODO
(62755 has no Study Bench site. Leave this section empty unless Mads asks for one.)

## Log
- 29-Nov: (1) exam date 7-Dec written into the course index, E1A/E2B bug callout replaced by a success note. Topic notes (2) started in parallel (4 sub-agents: topics 1+2+4, 3+7, 6, 5).
- 29-Nov: (2) seven topic notes written in `Lecture Notes/Topic 1 … Topic 7` (2353 lines; every number recomputed in Python). Slide issues found are listed in each note's `[!bug]` callouts and collected in the exam hub. Key assumption calls: 2023 Q1c figure vs text (one half-sine per period → 31.83/50.0 A; figure as drawn → 63.66/70.71 A); 2023 Q1d SF = t_b/t_a → I_RR 320 A, Q_RR 960 µC; 2022 Q4c full bridge (half bridge as alternative); 2022 Q6c 2:1 = N_p:N_s → V_s = 110 V.
- 29-Nov: (3) formula sheet `5. Semester/Power Electronics/Exam/formulas/power-formulas.html` built on the 34840 engine: 17 topic pages, 245 formulas, inverter harmonic table + multilevel staircase/angle solver widgets, Obsidian links, Copy as MATLAB. `node test.js` 2396/0; all 805 MATLAB lines (785 symbolic, 20 fzero) match in R2026a; smoke-tested in headless Chromium. Toolkit + worked exams (4, 5) and Simscape models (6) running in sub-agents.
- 29-Nov: (7) cheat sheet `5. Semester/Power Electronics/Exam/cheatsheet_62755.tex` → 2-page PDF (tectonic), copy in the vault `Exam Prep/Cheat Sheet - 62755.pdf`; `Exam Day Checklist - 62755.md` written. **Offline test done**: MATLAB started inside `unshare -rn` (no network) hung 4 min and was killed — online licensing means no MATLAB offline until Mads re-activates with a licence file; the HTML formula sheet renders and computes offline (185 KaTeX blocks, 0 errors). (8) `00 Exam Hub - 62755.md` with the topic → question map and the collected slide discrepancies.
- 29-Nov: (6) Simscape check models in `5. Semester/Power Electronics/Exam/simulink/` (rectifier RLE 2022 Q2, chopper RLE 2023 Q3b + 2022 Q3, full-bridge inverter RLC 2023 Q4c, thyristor full converter α = 45° R and R+L): `build_all` + `check_all`, 27/27 PASS, all within 0.11 % of the analytic numbers; waveform PNGs in `figures/`. No buck model.
- 29-Nov: (4) toolkit `5. Semester/Power Electronics/Exam/toolkit/` T01–T12 + `run_all_checks`: 173/173 PASS headless (Optimization Toolbox not installed → `fminsearch` for harmonic elimination). (5) `Sample Exam 2023 - Worked.md`, `Sample Exam 2022 - Worked.md` + `Exam/worked/Exam2023.m`, `Exam2022.m` (15 figures in `Images/Sample Exams/`), numbers = script output, every ambiguity in an assumption box. Fixed: square-wave HF is 48.34 % (48.43 had slipped into the formula sheet and cheat sheet); A6.5 B₁ = 0.839·4V_s/π. (8) hub finished. Phase 1 complete; next: tutoring (hints-first) on 2023, then 2022. Open for Mads: re-activate MATLAB with an offline licence file before 7-Dec.
- 29-Nov: Mads says the teacher reuses questions and the exam is very close to the sample exams → phase 2 centres on the two mocks (2023, then 2022): every sub-question, then the same question with new numbers. Noted in the hub's sample-exam tip.
- 29-Nov: coordinator: Simulink does not load offline on the exam laptop (plain MATLAB does), and the mocks never ask for a simulation. Toolkit + worked scripts confirmed base-MATLAB only (`requiredFilesAndProducts` → MATLAB). New `toolkit/T13_waveform_plots.m` (9 blocks: bridge R / R-L-E, C filter, chopper, square-wave inverter, SPWM, staircase, full converter at α, reverse recovery; PNGs to `plots/`, gitignored), each block checks its plotted avg/rms against T02–T11: `run_all_checks` 185/185. Checklist: Simulink warning box, Simscape item replaced by a T13 offline test; deliverable 6 marked dropped.

## House rules (all four exam-prep agents run at the same time)
- **Phase 1 today is building, not tutoring.** Build the material and tools below without waiting for Mads. Ask him only when a real decision is his. Tutoring (hints-first, per CLAUDE.md) starts later today, when he comes back to this tab.
- **Stay in your lane.** Edit only the paths named in this brief. Three other agents are working in the same repo: one each for 62755, 34840, 34870 oral and 34870 project quiz 2.
- **Git:** commit only your own paths (`git add <your paths>`, never `git add -A`), with short developer-style messages and no AI trailers. **Do not push.** The coordinator pushes.
- **Study Bench** (`5. Semester/Study Bench/`): do **not** edit it. Write a list of what the bench should get into the "Bench TODO" section of this brief, and the coordinator will do it.
- **Before quoting a number, check it.** Run every calculation in MATLAB headless (see memory `feedback-matlab-headless`) or Python, and compare it with the official solution wherever one exists.
- **Keep this brief up to date.** When you finish a deliverable, tick it here and add a line under "Log", so a fresh session can pick up from this file.
- **Exam constraints:** written exams allow all aids but **no internet**, so every tool must work fully offline. The oral exam allows only **printed or handwritten** aids.
