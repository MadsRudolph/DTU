# Agent brief — 34870 Electroacoustics oral exam prep

**Exam:** oral, **9–10 Dec 2026**. Only **printed or handwritten** aids. Rules + example questions: `Literature/00 - Basic Material/34870_Oral_Exam_Rules_2026.pdf`. Sign-up schedule opens Mon 30-Nov 12:00 (Learn, Basic Material); sign up by **Fri 4-Dec**.

## Already done
- `Exam Prep/Oral Exam - Topic Map.md`: the 10 topics → notes/labs/project, with the examiners' example questions. **Your spine.**
- `Exam Prep/Oral Cheat Sheet - 34870.pdf` (source `5. Semester/Electroacoustics/Exam/cheatsheet_34870_oral.tex`).
- `Labs/Quiz Feedback - Labs A-E.md`: every lost point and the lessons. Use it for likely follow-up questions.
- Notes L0–L11 in `Lecture Notes/` (+ transcripts), lab runthroughs/reports in `Labs/`, project in `Project/` and the labs repo `5. Semester/Electroacoustics/Labs/` (own git; **read only for you**: that repo is the quiz agent's and the group's).

## Your paths
`Obsidian/Courses/34870 Electroacoustics/Exam Prep/` (+ `Images/Oral/`) and `5. Semester/Electroacoustics/Exam/`.

## Deliverables
- [x] 1. **One page per topic** (10) `Exam Prep/Oral Topics/NN - <topic>.md` + a printable PDF set: the 5-min story arc, the one key figure to draw at the board, the 3–4 equations to derive step by step, a link to Mads's own lab/project result, and the traps.
- [x] 2. **Printable figure pack** `5. Semester/Electroacoustics/Exam/figures/` → one PDF: the figures per topic, from Mads's own data where possible (Lab A–E, System D). Light theme, large labels.
- [x] 3. **Question bank** `Exam Prep/Oral Question Bank.md`: per topic, the examiners' example questions + likely follow-ups, with short model answers (spoken style, not essays). Include the quiz-feedback lessons.
- [x] 4. **Derivation drills** `Exam Prep/Board Derivations.md`: the derivations an examiner may ask for at the board (analogies/impedance, piston radiation, closed/vented box, condenser microphone sensitivity, crossover sums, …), each in numbered steps that fit on a board.
- [x] 5. **Mock-exam tool** `5. Semester/Electroacoustics/Exam/mock/`: a small offline script/HTML that draws a topic, runs a timer for the presentation and then shows follow-up questions. For practice later today.
- [x] 6. Update the cheat-sheet PDF if 1–4 show gaps.

## Bench TODO
(List here what the 34870 Analogy Bench should get, e.g. the `#oral` section; the coordinator does it.)
**DONE 29-Nov (coordinator), deployed to study.madsrudolph.dev:** all five items below. New `courses/34870/oral.js` + `oral_data.js` (from `tools/export_oral.py`: mock DATA + Lab D free-air curve; rerun after `build_mock.py`). Crossover sums already existed as `#bench-xover` (L9), so it is linked, not duplicated. The site's 60° wording (`labs.js`, Lab E) already said measured 3.45/7.96 vs piston 3.40/8.06: no fix needed.
- [x] `#oral`: a **topic drawer + timer** (same logic as `Exam/mock/index.html`; the question data can be lifted from the `DATA` object there, or rebuilt with `build_mock.py`). Keep the self-rating in localStorage.
- [x] `#oral`: the ten **5-minute story arcs** (one collapsible card per topic, from `Exam Prep/Oral Topics/*.md`), each linking to the existing lecture section and bench.
- [x] New small benches the figure pack showed are missing on the site: (a) **T-S read-off on our measured woofer impedance** (drag the √(R_E·Z_max) line, read f₁/f₂, get Q_MS/Q_ES; data `Labs/Lab D/data/labD_woofer_free.mat`), (b) **crossover sums** BW1/BW2±/LR2/LR4 with a polarity switch (closed form, D23), (c) **L-pad calculator** R_s = R(1−A), R_p = AR/(1−A) with our 4.7/3.3 → 8.2 Ω case.
- [x] `#l11`: the **directivity factor vs ka** plot with Q = (ka)²/(1 − J₁(2ka)/ka) and the coverage angle (−6 dB) readout, next to the existing piston bench.
- [x] Fix on the site if it repeats the old cheat-sheet wording: "3 cm piston: −3 dB 3.45 kHz, null 7.96 kHz at 60°" are the **measured** values; the piston gives 3.4 / 8.1 kHz.

## Log
- 29-Nov (oral agent, phase 1): **1** topic pages `Exam Prep/Oral Topics/01…10 - *.md` written (arc, board figure, derivations, own result, traps, bridges); printable `34870_oral_topics.pdf` = 10 pages, one per topic, built by `Exam/print/build_print.py` (also question bank 5 p. and derivations 3 p. as PDF, copied into `Exam Prep/`).
- 29-Nov: **2** figure pack `Exam/figures/make_figures.py` → `34870_oral_figure_pack.pdf` (17 A4 pages, light theme, large labels; Lab A part 1, Lab B, Lab C, Lab D ×4, Lab E ×2, System D from `xover.py`, plus closed-form resonator / radiation impedance / dynamic mic / condenser / crossover sums / piston). PNGs in `Images/Oral/`. Every number on a figure recomputed in `figure_numbers.txt` and matches the runthroughs (f_S 22.72 Hz, Q 9.95/0.511/0.486, V_AS 213 L, Lab B +8.64 dB @ 1155 Hz, Lab C 20.2 kHz/0.835 and 22.9 kHz/0.340, f_B dip 23.38 Hz, design spread 3.9 dB).
- 29-Nov: **3** `Oral Question Bank.md`: 36 examiner + 39 follow-up questions with spoken model answers, feedback lessons marked, 5 cross-topic questions.
- 29-Nov: **4** `Board Derivations.md`: D1–D29. Closed-form numbers checked by `Exam/checks/check_numbers.py` (27/27 PASS). Correction found: an L-pad R_p 3.3 → 8.2 Ω gives +2.7 dB (not 2.6).
- 29-Nov: **5** mock tool `Exam/mock/index.html` (offline, built from the notes by `build_mock.py`; `--test` = parse checks + a full 10-topic run in headless Chromium: PASS). Rebuild after editing the question bank or topic pages.
- 29-Nov: **6** cheat sheet updated, still 2 pages: lumped radiation network "within ~1 dB" (was 0.4 dB, which the exact curve does not support over all ka), the 60° IEC numbers are the *measured* ones (piston 3.4/8.1 kHz), our efficiency 0.42 % (was "≈1 %"), T-S read-off numbers, Keele factor a/2r, LR4 all-pass factorisation, L-pad formulas, reciprocity pair equation. Vault copy refreshed.
- 29-Nov (coordinator): **Bench TODO** done: `#oral` mock drawer + timer + ten story arcs; benches `#bench-tsread` (Lab D, reproduces f_S 22.72 Hz, Q 9.95/0.511/0.486, V_AS 213 L), `#bench-lpad` (in L9; 4.7/3.3 = −10.1 dB, R_p 8.2 → +2.7 dB), `#bench-dirfactor` (in L11; woofer 325 Hz Q 2.14, 3 kHz DI 15.1 dB / 45°). Node unit check + headless render with no JS errors; deployed.
- 29-Nov (final pass): **PDFs checked** page by page (rendered + looked at): topics 10 p., question bank 5 p., derivations 3 p., figure pack 17 p. landscape, cheat sheet 2 p.; all A4, all fonts embedded, every figure present. Fixed in `build_print.py`: `\raggedcolumns` (multicols was stretching topic 3/4 pages into big gaps), `needspace` keeps headings with their text, and the build now reports overfull boxes. Three formulas that ran 3-6 mm into the column gap rewritten so they wrap (topic 4 e/p, topic 5 e_OC, D29 room modes); one 0.8 mm overrun left (harmless). Mock + site data rebuilt from the edited notes (`build_mock.py --test` ALL PASS), site redeployed.
- 29-Nov: **mock offline on the exam laptop** (omarchy, reached on its LAN address 192.168.50.107; the `omarchy` name timed out): headless Chromium with all network blocked, `index.html#selftest` → PASS 10 mocks; the file has no http(s) references. The laptop had the earlier build; this commit's rebuild arrives with the mirror.
- 29-Nov: **"Study order for the oral"** section added to `Oral Exam - Topic Map.md`: 6 → 10 → 4 → 1 → 2 → 5 → 3 → 7/8/9, with the reason and what to say aloud for each, and a day plan 30 Nov – 9 Dec.
- Open: nothing blocking. Not done in phase 1 (by the brief): tutoring. Possible later: a Lab A part 4 Z_E figure (needs ngspice; the topic 3 page uses the Lab D woofer instead), and checking the Lecture 6 open questions with Vicente.

## House rules (all four exam-prep agents run at the same time)
- **Phase 1 today is building, not tutoring.** Build the material and tools below without waiting for Mads. Ask him only when a real decision is his. Tutoring (hints-first, per CLAUDE.md) starts later today, when he comes back to this tab.
- **Stay in your lane.** Edit only the paths named in this brief. Three other agents are working in the same repo: one each for 62755, 34840, 34870 oral and 34870 project quiz 2.
- **Git:** commit only your own paths (`git add <your paths>`, never `git add -A`), with short developer-style messages and no AI trailers. **Do not push.** The coordinator pushes.
- **Study Bench** (`5. Semester/Study Bench/`): do **not** edit it. Write a list of what the bench should get into the "Bench TODO" section of this brief, and the coordinator will do it.
- **Before quoting a number, check it.** Run every calculation in MATLAB headless (see memory `feedback-matlab-headless`) or Python, and compare it with the official solution wherever one exists.
- **Keep this brief up to date.** When you finish a deliverable, tick it here and add a line under "Log", so a fresh session can pick up from this file.
- **Exam constraints:** written exams allow all aids but **no internet**, so every tool must work fully offline. The oral exam allows only **printed or handwritten** aids.
