# Agent brief — 34870 loudspeaker project quiz part 2

**Deadline: Mon 30-Nov-2026 (evening; check the exact time on the quiz).** The quiz is **individual**, so Mads submits it himself. **Never press Submit, Finish or Save-and-submit.** Draft the answers; Mads reviews them and enters/submits them.

## Getting the questions
Use Claude in Chrome (load the `claude-in-chrome` skill first). Call `tabs_context_mcp`, create a tab, tell Mads it is ready, and **wait for Mads to open the quiz in it** (he logs in himself). DTU Learn quiz pages are web components: `get_page_text` misses content, so walk the DOM including shadow roots via JS and return ≤900-char chunks (the extension blocks anything that looks like a query string). Copy every question verbatim to `Project/Project Quiz 2 - Questions.md`. You are the only agent driving the browser today.

## Sources (System D, Group 10)
- Labs repo `5. Semester/Electroacoustics/Labs/` (own git, shared with the group; **source of truth: `Project/Final design/`** on `main`): design (`design/xover.py`, `design.json`), LTspice circuits, `lab-day/` (10-Nov results + `results_2026-11-10/LabDay_Results.pdf`, 12-Nov results), `listening-test/`, `report/`.
- Vault `Obsidian/Courses/34870 Electroacoustics/Project/`: `Project Quiz 1 - Submitted answers.md` (stay consistent with it), `Lab Day 10-Nov/12-Nov - Results.pdf`, `Tuning plan - System D.md`, Project Guide, listening-test sheets.
- CLAUDE.md, "34870 Loudspeaker project" and "Project lab day" entries: settled facts (Out 1 −5.8 dB, Rp 3.3 → 8.2 Ω proposal, vent 160 mm, …). The quiz-feedback lessons in `Labs/Quiz Feedback - Labs A-E.md` apply: magnitude **and** phase, plot what is asked, powers of ten instead of LTspice prefixes, etc.

## Your paths
Vault `Obsidian/Courses/34870 Electroacoustics/Project/` (quiz-2 files only) and the labs repo `Project/Final design/quiz/` (quiz work is gitignored there because it is individual; keep it that way and **do not commit quiz answers to the shared labs repo**).

## Deliverables
- [x] 1. Questions copied verbatim.
- [x] 2. `Project/Project Quiz 2 - Submitted answers.md`: per question, the answer, the reasoning, the source file/number, and a figure where asked (figures generated from the measured data or LTspice, in `Final design/quiz/part2/` + vault copies). Flag anything uncertain or unmeasured.
- [x] 3. Walk Mads through the drafts when he comes back. After he submits, rename the file to `Project Quiz 2 - Submitted answers.md`.

## House rules (all four exam-prep agents run at the same time)
- **Phase 1 today is building, not tutoring.** Build the material and tools below without waiting for Mads. Ask him only when a real decision is his. Tutoring (hints-first, per CLAUDE.md) starts later today, when he comes back to this tab.
- **Stay in your lane.** Edit only the paths named in this brief. Three other agents are working in the same repo: one each for 62755, 34840, 34870 oral and 34870 project quiz 2.
- **Git:** commit only your own paths (`git add <your paths>`, never `git add -A`), with short developer-style messages and no AI trailers. **Do not push.** The coordinator pushes.
- **Before quoting a number, check it.** Run every calculation in MATLAB headless (see memory `feedback-matlab-headless`) or Python, and compare it with the official solution wherever one exists.
- **Keep this brief up to date.** When you finish a deliverable, tick it here and add a line under "Log", so a fresh session can pick up from this file.
- **Exam constraints:** written exams allow all aids but **no internet**, so every tool must work fully offline. The oral exam allows only **printed or handwritten** aids.

## Log
- 29-Nov: read the part 1 feedback (87.5 %; Q5 10/15 for missing M_AB + filling procedure, Q8 1.25/2.5). It is in the draft file and in `Labs/Quiz Feedback - Labs A-E.md` §4b (Mads approved editing that note).
- 29-Nov: quiz 2 questions copied (10 questions, due 30-Nov 23:59). Drafts for all 10 are in `Project Quiz 2 - Submitted answers.md`. Figures: labs repo `Final design/quiz/part2/` (`export_measured.m` → `measured.csv`, `q5_figure.py`, `q10_figure.py`) with vault copies in `Project Quiz 2 - figures/`. Flags since settled: the woofer level is −5.8 dB, and test 2 Part C followed the operator sheet. Next: walk Mads through the drafts.
- 29-Nov: all 10 answers were entered in DTU Learn (Q5/Q10 typed, figures uploaded by Mads; not submitted). Shareable PDF `Project Quiz 2 - My answers.pdf` (Syncthing; build script `quiz/part2/answers_pdf/build.py`). Woofer level −5.8 dB confirmed. Q1 break-up option ticked on Mads's word (29-Nov); PDF rebuilt. Only Submit is left, and Mads does that himself.
- 30-Nov: Q5 figure now uses run S_7 (measured after the MiniDSP fix; found on the USB stick, copied to `lab-day/data/2026-11-12/`), spread 5.5 dB as before. Q5 and Q10 shortened in the quiz. **Quiz submitted by Mads 30-Nov**; draft renamed to Submitted answers.
