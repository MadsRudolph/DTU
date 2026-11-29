# 34840 Exam Kit — Fundamentals of Acoustics and Noise Control

Everything one student built to prepare for the 34840 written exam, packed so it works on any computer **without internet**. Built {{DATE}}.

> [!info] The exam
> **Friday 11 December 2026, 4 hours, written, individual. All aids allowed, no internet.**
> Part 1 (about 40 %) is 2–3 problems like the weekly sheets; you solve them in a MATLAB live script and hand in **one PDF**. Part 2 (about 60 %) is about 15 multiple-choice questions, the last 3–4 on hearing.
> The official old exams and their solutions are not in this kit: they are on DTU Learn (course 34840, old exams). Have them open next to the worked notes.

## What is in the kit

| Folder | What it is | How to use it |
|---|---|---|
| `00_README.md` / `README.pdf` | This page | Start here |
| `01_Formula_app/` | `acoustics-formulas.html`: offline formula sheets, 12 topics plus Quick tables. Type in the knowns, it solves for any variable, shows the symbol legend, and gives the MATLAB line for every formula ("Copy as MATLAB") | Double-click to open it in any browser. Everything (maths fonts, scripts) is inside the one file, nothing is loaded from the internet. The "Notes" links under each topic open the matching PDF in `05_`/`06_` when the folders are kept side by side |
| `02_MATLAB/toolkit/` | Fill-in templates T01–T20, one per problem type, each pre-filled with a real exam or sheet problem, plus `run_all_checks.m` | Read `toolkit/README.md` (table: which template for which question). Copy the lines you need, change the GIVEN lines |
| `02_MATLAB/matlab/` | `EXAM.mlx` (blank answer template, `EXAM.m` is its text source), `make_handin_pdf.m` (re-runs a live script and exports the hand-in PDF), `Practice/Exam_2022/2023/2024` (every part-1 question with its numbers typed in, **nothing solved**) | See "Hand-in workflow" below |
| `02_MATLAB/weeks/` | `Week1 … Week12` scripts: every weekly problem sheet solved, formula first, one MATLAB line per step, official answer in a comment | Run a section (Ctrl+Enter) to see the numbers. Figures they save go to `weeks/figures/` |
| `02_MATLAB/old_exams/` | `OldExams_Part1_2022_2024.m`: part 1 of the 2022–2024 exams solved in MATLAB | Try the practice script first, then compare |
| `02_MATLAB/offline_check.sh` | One-command offline rehearsal (Linux only) | See "Offline test" below |
| `03_Cheat_sheets/` | `Cheat Sheet - 34840.html` (every formula, constants, decision table, traps) and `Quick Tables - 34840.html` (dB add/subtract, A/C weighting per third octave, mass law, f_c per material, ρ/c per week). Screen pages, not print sheets: a sidebar with every section, a filter box (press `/`, type e.g. `mass law`, `Esc` clears), wide tables, dark mode follows your system. Offline, one file each | Open both in a browser tab next to MATLAB |
| `04_Exam_prep/` | `MC Bank` (all 45 official MC questions 2022–2024 + 58 made-up ones, answers in boxes), `Old Exams 2022-2024 - Worked` (topic map + every problem worked), `Exam Day Checklist` | Do the MC bank with the answer boxes covered |
| `05_Lecture_notes/` | Lectures 1–12 as PDF | Reading and look-ups |
| `06_Worked_weeks/` | Weeks 1–12 problem sheets, fully worked, as PDF | Same problems as `02_MATLAB/weeks/`, explained in words |

The PDFs were rendered from Obsidian notes. Links between notes are shown as plain text: a reference like "Lecture 6" means the PDF of that name in `05_Lecture_notes/`. Folder paths in the notes were rewritten to the kit's folders (for example `02_MATLAB/toolkit`).

## MATLAB: tested version and first check

- Tested with **MATLAB R2026a** (26.1.0.3346908, Update 5) on Linux. The templates use base MATLAB only, no toolboxes. Live-script PDF export (`make_handin_pdf`) needs R2022a or newer.
- The `.mlx` files were saved by R2026a. If an older MATLAB will not open one, open the `.m` file with the same name instead (same content as plain text).
- **First thing to do:** in MATLAB, `cd` into `02_MATLAB/toolkit` and type `run_all_checks`. It runs all 20 templates and compares {{CHECKS}} pre-filled results with the official answers. It must end with **{{CHECKS}} of {{CHECKS}} checks passed**. Then do it once more with Wi-Fi off.
- Add the toolkit to the path so the templates run from anywhere: `addpath(fullfile(pwd))` while you are in `02_MATLAB/toolkit`, or Home → Set Path.

## Hand-in workflow for part 1

1. `cd 02_MATLAB/matlab`, open `EXAM.mlx`, **Save As** `Exam_34840.mlx` (keep the template clean). Fill in your name and student number at the top.
2. One `%%` section per sub-question: the givens, the formula as an equation (Insert → Equation, or `$$ ... $$` in a text line), one MATLAB line per step **without a semicolon** so the value prints, and `% Answer 1.1: … (unit)` with one sentence of why. The template that matches the question type (`toolkit/README.md`) has the lines ready to copy; the formula app's "Copy as MATLAB" gives single lines.
3. In the Command Window: `make_handin_pdf('Exam_34840.mlx')`. It re-runs every section first (no stale numbers) and keeps going past an error (shown in red in the PDF). Same as Live Editor → Export → PDF.
4. Open the PDF: page count, every Answer line, figures present.
5. Handwritten sketches (only if needed): photograph with an allowed device (no 5G/broadband), make them one PDF and append it (for example `magick sketch*.jpg sketches.pdf` then `pdfunite Exam_34840.pdf sketches.pdf 34840_part1.pdf` on Linux, or any PDF tool you have tested offline).
6. Upload one PDF. Leave 15 minutes for this.

Rehearse it once before the exam with a practice script: Save As a copy of `Practice/Exam_2024.mlx`, solve, run `make_handin_pdf`, compare with the official solution from Learn.

## Offline test (do it before the exam, not on the day)

MATLAB installs at DTU often use **online licensing**: MATLAB checks the licence over the internet when it starts. With Wi-Fi off it may refuse to start, or it may start on a cached licence. Find out now:

1. Turn Wi-Fi off, start MATLAB, run `run_all_checks` in `02_MATLAB/toolkit` and `make_handin_pdf` on a small test live script. If both work, you are fine.
2. If MATLAB will not start offline: while still online, re-activate it with an **offline licence file** for your computer (`activate_matlab.sh` on Linux, or Help → Licensing → Activate Software; sign in with your DTU MathWorks account and choose the licence-file activation for this computer). Repeat step 1.
3. Plan B: GNU Octave, installed while online. The templates use only base functions, so they should run (`cd 02_MATLAB/toolkit; octave --eval run_all_checks`), but this is **not tested**. Plan C: the cheat sheet and a calculator.

On Linux, `bash 02_MATLAB/offline_check.sh` does step 1 without touching Wi-Fi: it runs MATLAB in a network namespace with no internet (needs `unshare` with user namespaces), writes a test hand-in PDF to `02_MATLAB/offline_test/Offline_test.pdf` and runs `run_all_checks`. It must print `PDF OK` and `{{CHECKS}} of {{CHECKS}} checks passed`. Still do one real Wi-Fi-off start afterwards.

## Exam-day checklist (short version)

The full checklist with the time plan is `04_Exam_prep/Exam Day Checklist - 34840.pdf`.

- [ ] Offline test above passed on the computer you take to the exam.
- [ ] This kit unzipped on that computer (not only in a cloud folder). Open the formula app and two PDFs with Wi-Fi off.
- [ ] Official old exams and solutions downloaded from Learn, so they open offline.
- [ ] Hand-in route rehearsed once: live script → `make_handin_pdf` → (photos) → one PDF.
- [ ] Browser tabs open: formula app, cheat sheet, quick tables (all from the kit folder, no internet needed).
- [ ] Charger, extension lead, calculator.
- [ ] On the morning: Wi-Fi off (as the invigilator says), MATLAB open in `02_MATLAB/toolkit`, `run_all_checks` once.

## ρ and c: which values to use

**Use ρ = 1.2 kg/m³ and c = 343 m/s (ρc = 411.6 Pa·s/m)**, as printed on the 2022, 2023 and 2024 exam papers. All templates and the MC bank use these. The weekly sheets and solutions were not consistent, which explains last-digit differences when you compare with them:

| Source | ρ (kg/m³) | c (m/s) | Remark |
|---|---:|---:|---|
| Exams 2022–2024 | 1.2 | 343 | 2023 P3 official numbers fit ρ ≈ 1.18; 2023 P1.2 sits on a resonance (c = 344 changes it by 19 dB) |
| Week 1–2 | 1.204 | 343 | air at 20 °C, 101.3 kPa |
| Week 4 | 1.2 | 343 | ρc rounded to 413 in the plane-wave problems |
| Week 5 | 1.2 | 344 | official solutions use 344 |
| Week 6 | 1.2 | 343 | Solution 6 prints 34.4 Hz for mode (1,0,0): a 344 slip |
| Week 7 | 1.2 | 344 | slide 36 uses ρc = 414 |
| Week 8 | 1.2 | 343 | P1 uses 344 in L_I only |
| Week 9–10 | – | 343 / 340 | ear canal uses 340 |
| Week 11 | – | – | g = 9.81 (P2) and 9.82 (P4) |
| Week 12 | 1.2 | 343 | sheet uses 0.16 V/T or 55.3 V/(cT) |

The full table, with the other reference values, is in `03_Cheat_sheets/Quick Tables - 34840.html` and in the formula app's Quick tables page.

## Good to know

- These are one student's notes. Every number was checked against the official solutions where they existed, and known slips in the official material are pointed out where they occur, but treat it as study material, not as the answer key.
- The notes mention course files by their Learn names (slides, `34840_Problems N_2026.pdf`, the course text *Fundamentals of acoustics 2022*). Those files are on DTU Learn.
- The formula app remembers the constants you type in, in the browser's local storage. Clearing the site data for the file resets them.
