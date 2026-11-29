# Agent brief — 34840 Fundamentals of Acoustics and Noise Control exam prep

**Exam:** written, **Fri 11-Dec-2026**, all aids allowed, no internet. Part 1 is regular problems (like the hand-in), handed in as a **PDF**. Part 2 is multiple choice. Handwritten pages need a photo from an allowed device (no 5G).

## Already done (do not rebuild; extend)
- Notes: `Lecture Notes/` L1–12, `Exercises/Work/Week 1–12`, all checked against the official solutions.
- `Exam Prep/`: `Old Exams 2022-2024 - Worked.md`, `Cheat Sheet - 34840.md/.pdf` (source `5. Semester/Acoustics and Noise Control/Exam/cheatsheet_34840.tex`), `Exam Day Checklist - 34840.md`.
- Formula sheets `5. Semester/Acoustics and Noise Control/Exam/formulas/acoustics-formulas.html`: 12 topics, gates `node test.js` and `matlab_check.js`; see its README for regenerating the inverses.
- MATLAB toolkit `Exam/toolkit/` T01–T15 + `run_all_checks` (116/116). Live-script template `Exam/matlab/EXAM.mlx` (source `EXAM.m`).
- `Exam/app/` was **rejected** by Mads (ugly, too tied to old exams). Do not revive it.
- **Hands off** `Exam/matlab/Practice/Exam_{2022,2023,2024}.mlx`: they stay questions-only, because Mads works them himself (he has done 2024 P1; 2024 P2 is next).
- Official solutions: `Exercises/34840_Exam_20{22,23,24}_part{1,2}_solution.pdf`, plus every weekly solution.

## Your paths
`Obsidian/Courses/34840 Fundamentals of Acoustics and Noise Control/` (except `_Learn/`) and `5. Semester/Acoustics and Noise Control/Exam/` (except `matlab/Practice/`).

## Deliverables
- [x] 1. **Coverage audit** → `Exam Prep/Coverage Audit.md`: every lecture topic (1–12) and every old-exam question type against the formula sheets, toolkit and cheat sheet. List the gaps (lectures 9–12 especially: hearing/masking, physiological acoustics, structure-borne sound/vibration isolation, sound insulation).
- [x] 2. **Close the gaps**: new formula-sheet topics/formulas (keep the gates green) and new toolkit templates T16+ with checks in `run_all_checks`.
- [x] 3. **Multiple-choice bank** `Exam Prep/MC Bank - 34840.md`: every MC question from the 3 old exams with the reasoning, plus new concept questions per lecture in the same style (mark which are official and which are made up).
- [x] 4. **Quick tables** (printable + in the formula app): dB addition/subtraction, A/C weighting per band, octave and 1/3-octave centre and limit frequencies, mass law / coincidence, typical absorption coefficients, ρ/c values used per week (ρ 1.2, c 343 vs 344; note which exam uses which).
- [x] 5. **Hand-in workflow** for part 1: live script → PDF export, tested end to end offline. Add it to the checklist, together with the offline MATLAB licensing test (MATLAB on the Desktop PC uses online licensing!).
- [x] 6. Refresh the cheat sheet PDF if items 2–4 added anything important.

## Bench TODO
(List here what the 34840 Sound Bench should get. 29-Nov: the coordinator handed it back to this agent; all done in `courses/34840/`, not deployed.)
- [x] **L11 bench "isolator designer"** (from `toolkit/T16` block D + `T17` block D): sliders m, f, wanted dB → f₀, s, static deflection; toggle rigid floor / 140 mm slab (Y∞ = 2.8e-6) showing E_iso 52.1 vs 51.9 dB at 100 Hz. Problems: Week 11 P1 (spring arrangements, ratio 2) and P2 (53.05 Hz → 15.24 Hz with the payload).
- [x] **L11 bench "bending waves"**: E, ρ_M, ν, h → c_L, c_B(f) curve against c = 343, f_c where they cross (100 mm concrete 189 Hz, 4 mm glass 3.15 kHz). Data: course Table 6.3.1 (in `formulas/src/tables.js` → MATERIALS).
- [x] **L12 bench "noisy factory"** (sheet 11 P2, `T18` block B): L₁, R, S, r, background, ceiling α → window path 41.0, background 38.7, needed R 21 dB. Plus an **R_w shifter** (`T18` block C: drag the ISO 717 curve, sum of shortfalls, 48 dB example).
- [x] **L12 bench "double wall regimes"** (`T18` block F): m₁, m₂, d → f₀, f_d and R(f) in the three ranges vs one leaf of m₁+m₂.
- [x] **L9 bench "roex filter"** (`T19` blocks A–B): f_c, offset → W(g) in dB, off-frequency masked threshold; ERB-number axis (21.4 log(4.37F+1), 0.89 mm per ERB).
- [x] **Quiz items**: the 58 made-up MC questions in `Exam Prep/MC Bank - 34840.md` Part B (answers + traps in collapsed callouts) can be lifted into the bench quizzes per lecture; the 45 official ones are already in the worked-exams note.
- [x] **Quick tables**: a `#tables` section mirroring `formulas/src/tables.js` (dB add/subtract, A/C per third octave with edges, mass law, materials f_c·h, α, persons, air m, ρ/c per week).
- **For the coordinator (outside `courses/34840/`, not touched):** the hub card counts on `hub/index.html` and the hero timeline SVG in the 34840 `index.html` still show lectures 1–8 only (already so before today). No `core/` change was needed. Deploy with `npm run deploy:cf`; the 34840 artifact can be republished from `dist/34840/artifact.html` (+ the new `exam_benches.js`, `quiz_mcbank.js`, `tables.js`).

## Log
- 29-Nov: (1) `Exam Prep/Coverage Audit.md` written. Old-exam types all covered already (run_all_checks 116/116 at start, node test.js 654/0). Gaps: L11 springs/design/solids/mobilities, L12 chains (sheet P1/P2, R_w, thick-wall, enclosure), L9–L10 extras (roex, ERB number, middle ear), unchecked L1–L5 sheet problems, reference tables. MC bank (3) delegated to a sub-agent in parallel.
- 29-Nov: (2) gaps closed. Toolkit T16 springs/design, T17 solids/mobility, T18 insulation chains/R_w, T19 roex/ERB number, T20 Weeks 1–5 basics; `run_all_checks` **174/174** (was 116; 58 new checks, `own:` ones recomputed in Python). Formula sheets: new topics *Structure-borne sound* (11 rows) and *Quick tables*, +37 rows in existing topics (vibration, insulation, hearing, speaker, plane, levels, reverb, absorbers, sources); `node test.js` **1083/0**, MATLAB inverses regenerated, `matlab_check` **462/462**. Audit §4 filled in.
- 29-Nov: (3) `Exam Prep/MC Bank - 34840.md` (sub-agent): 45 official MCs with options, reasoning, traps + 58 made-up (L1–L12, 4–6 each), all numbers recomputed; no disagreement with an official letter (slips noted: 2022 Q4 formula, 2024 Q1 arctan, 2024 Q10 g = 9.82, 2023 solution swaps Q3/Q4 order). Not yet proof-read line by line by me (spot-checked L11).
- 29-Nov: (4) Quick tables: one data file `Exam/formulas/src/tables.js` → app page *Quick tables* (Print button), `node gen_tables.js` → `Exam/quicktables_34840.tex` → 2-page PDF `Exam Prep/Quick Tables - 34840.pdf` + note `Quick Tables - 34840.md` (14 tables incl. ρ/c per week and exam).
- 29-Nov: (5) Hand-in route tested offline on the Desktop PC: MATLAB in a network namespace with no internet started fine (online licensing did not block it, cached), exported a live script with equation + figure to PDF in 19 s, `run_all_checks` 174/174. New `Exam/matlab/make_handin_pdf.m`, `Exam/offline_check.sh` (one-command rehearsal, Wi-Fi can stay on). Checklist §1.5 + offline box updated. Still to do by Mads: the same on the exam laptop, and once with Wi-Fi really off.
- 29-Nov: (6) Cheat sheet tex/PDF and note updated (T01–T20, roex/ERB number, isolator design, solids + mobilities, R_w rule); still 2 pages.
- 29-Nov: Bench TODO done on the Sound Bench (`5. Semester/Study Bench/courses/34840/`, not deployed). New `exam_benches.js`: L9 `bench-roex9` (roex W(g), off-frequency masked threshold 47.0 dB, ERB-number plot, 41.7 ERBs to 20 kHz), L11 `bench-springs11` (P1 ratio 2, P2 53.05 → 15.24 Hz, 0.981 mm), `bench-isodesign11` (P4 7.54 Hz / 3365 N/m / 4.37 mm; E_iso 52.1 rigid vs 51.9 dB on the 140 mm slab, light floor 27 dB), `bench-bend11` rebuilt from E/ρ_M/ν with Table 6.3.1 chips (glass 4 mm 3148 Hz, concrete 100 mm 189 Hz), L12 `bench-factory12` (41.0 / 38.7 / 34.2 dB → R = 21.0 dB), `bench-rw12` (ISO 717 shifter, R_w = 48 dB at 31.1 dB of shortfalls; concrete and gypsum model presets). `bench-double12` got the T18 F preset, regions for the three ranges and R at 50/250/1000 Hz (12.7 / 40.5 / 71.3 dB). 58 made-up MCs appended to the lecture quizzes (`quiz_mcbank.js`, generated), new `#tables` section with all 14 quick tables (`tables.js` = byte copy). Both generated files come from `courses/34840/tools/sync_exam_material.py`; rerun it after editing the MC bank or `formulas/src/tables.js`. Problem cards 11-1, 11-2, 11-4, 12-2 now link the new benches. Checks: physics functions run under node against the toolkit numbers (all match), `python3 build.py` OK, headless Chromium: no JS errors, 0 KaTeX errors, all readouts at the sheet values.

## House rules (all four exam-prep agents run at the same time)
- **Phase 1 today is building, not tutoring.** Build the material and tools below without waiting for Mads. Ask him only when a real decision is his. Tutoring (hints-first, per CLAUDE.md) starts later today, when he comes back to this tab.
- **Stay in your lane.** Edit only the paths named in this brief. Three other agents are working in the same repo: one each for 62755, 34840, 34870 oral and 34870 project quiz 2.
- **Git:** commit only your own paths (`git add <your paths>`, never `git add -A`), with short developer-style messages and no AI trailers. **Do not push.** The coordinator pushes.
- **Study Bench** (`5. Semester/Study Bench/`): do **not** edit it. Write a list of what the bench should get into the "Bench TODO" section of this brief, and the coordinator will do it.
- **Before quoting a number, check it.** Run every calculation in MATLAB headless (see memory `feedback-matlab-headless`) or Python, and compare it with the official solution wherever one exists.
- **Keep this brief up to date.** When you finish a deliverable, tick it here and add a line under "Log", so a fresh session can pick up from this file.
- **Exam constraints:** written exams allow all aids but **no internet**, so every tool must work fully offline. The oral exam allows only **printed or handwritten** aids.
