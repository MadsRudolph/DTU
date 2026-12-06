---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
date: 2026-11-29
tags: [PowerElectronics, exam-prep, checklist]
---
# Exam Day Checklist — 62755

> [!info] The exam
> **Monday 7 December 2026, 4 hours, written, individual. All aids allowed, no internet.**
> 4 questions of about 25 % each, every one a mix of short theory answers ("explain", "plot", "describe") and calculations. The reports (assignments, labs) count too.
> Main tools: [[00 Exam Hub - 62755]], the cheat sheet ([[Cheat Sheet - 62755.pdf|PDF]]), the offline formula sheet `5. Semester/Power Electronics/Exam/formulas/power-formulas.html`, the MATLAB toolkit `5. Semester/Power Electronics/Exam/toolkit/`, and the worked sample exams [[Sample Exam 2023 - Worked]] and [[Sample Exam 2022 - Worked]].

> [!success] Exam laptop passed the real Wi-Fi-off test on 2-Dec-2026
> Mads turned Wi-Fi off on `omarchy`, started the full MATLAB desktop and worked in it: it started and ran normally. The `unshare -rn` hangs below were an artifact of the network namespace. Simulink still does not matter (no exam needs it). Repeat the same quick check the evening before each exam.

> [!danger] MATLAB uses online licensing: it does not start offline
> MATLAB R2026a on the Desktop PC is activated with **online licensing** (`licmode = onlinelicensing` in `/usr/local/MATLAB/R2026a/licenses/license_info.xml`), which checks the licence over the internet every time MATLAB starts.
> **Tested 29-Nov-2026** by starting MATLAB in a network namespace with no internet (`unshare -rn matlab -batch ...`, see the box below): **MATLAB did not start.** `matlab -batch "disp(version)"` hung for 4 minutes without printing anything and was killed by the timeout (exit 124). Online licensing = **no MATLAB in the exam** unless you change the licence first. The HTML formula sheet worked offline in the same kind of test.
> **Exam laptop (`omarchy`) tested 29-Nov over SSH:** its MATLAB R2026a Update 5 is **also on online licensing** (`licmode = onlinelicensing`). Inside `unshare -rn` (no network, loopback up) `matlab -batch "disp(version)"` hung for 200 s and a full `run_all_checks` for 500 s, both killed. With the network on, `run_all_checks` passed 185/185 there (before T14 was added). So the re-activation below is needed **on the laptop**, not only on the Desktop PC. Simulink/Simscape do not load offline either.
>
> What to do **this week**, while you are online:
> 1. Re-activate MATLAB on the exam laptop with an **offline licence file** instead of online licensing: run `/usr/local/MATLAB/R2026a/bin/activate_matlab.sh` (or *Help → Licensing → Activate Software*), sign in with the DTU MathWorks account, and choose the activation that gives a licence file for **this computer** (host ID + your Linux user name). The DTU campus licence allows it.
> 2. Then repeat the offline test below. It must print the toolkit's pass line (196 of 196).
> 3. Plan B if activation fails: install GNU Octave now (`sudo pacman -S octave`). The toolkit templates use base MATLAB (`integral`, `fzero`, vectors); they should mostly run in Octave, but this has **not** been tested.
> 4. Plan C: the HTML formula sheet needs no MATLAB at all (it solves every formula for any unknown, sums inverter harmonics and finds multilevel angles), and the cheat sheet has every formula. Bring a calculator too.

> [!warning] No Simulink in the exam: draw every waveform with plain MATLAB
> Simulink and Simscape do **not** load offline on the exam laptop (online licensing), so do not open a `.slx` in the exam and do not plan an answer around a simulation. The sample exams never ask for one: only *explain*, *calculate* and *plot/sketch the waveforms*.
> - Waveforms: `T13_waveform_plots` in the toolkit draws every waveform type from the mocks with `plot` (bridge R and R-L-E, C filter, chopper, square-wave inverter, SPWM, multilevel staircase, full converter at α, reverse recovery) and saves PNGs to `toolkit/plots/`. Edit the GIVEN line of one block, run that block (Ctrl+Enter), insert the PNG.
> - The whole toolkit and the worked-exam scripts need **only base MATLAB** (checked with `matlab.codetools.requiredFilesAndProducts`).
> - The Simscape check models in `Exam/simulink/` were for checking the hand calculations before the exam; they are not exam tools.

> [!example] The offline test, without turning Wi-Fi off
> ```bash
> # a shell with no network at all (no sudo needed); everything started from it is offline
> unshare -rn bash
> curl -m 5 https://mathworks.com        # must fail: proves you are offline
> cd ~/DTU/"5. Semester/Power Electronics/Exam/toolkit" && matlab -batch run_all_checks
> chromium ~/DTU/"5. Semester/Power Electronics/Exam/formulas/power-formulas.html"   # must render formulas (KaTeX is inlined)
> exit
> ```
> Turning Wi-Fi off and doing the same is the final check on the exam laptop itself.

## 1. Before the exam (this week)

- [x] **Licence**: real Wi-Fi-off test passed on the laptop 2-Dec (no licence file needed so far); offline test passes: `run_all_checks` prints all checks passed.
- [ ] **Toolkit** offline: `run_all_checks` prints **196 of 196 checks passed**. (The Optimization Toolbox is *not* installed — `fsolve` fails — so the harmonic-elimination templates use `fminsearch`; nothing to do.)
- [ ] **Waveform plots** offline: run `T13_waveform_plots` with Wi-Fi off; nine PNGs appear in `toolkit/plots/`. (No Simulink: it does not load offline.)
- [ ] **Formula sheet** opens offline: double-click `power-formulas.html` with Wi-Fi off; type `Vm = 230`, `R = 10` on *Single-phase rectifier, R load* and check V_dc = 146.4 V appears.
- [ ] **Files are on the laptop**: `git pull` in `~/DTU`, and Syncthing has delivered the PDFs: `_Learn/Revision/Part 1–6.pdf`, `_Learn/Exam samples/*.pdf`, the lecture decks under `_Learn/Lecture */`, `Exercises/Assignment 1–4.pdf`. Open two of them with Wi-Fi off.
- [ ] **Answer document = the live script → PDF.** At the end (and once halfway as a safety copy):
  1. Ctrl+S.
  2. **`final_mlx('Exam_2026.mlx')`** in the Command Window: removes all generated hint text (formula-sheet/bank pointers, *Paste here*, topic names in headings, unused sections), then formats the pasted `%|` lines, `$…$`, `**…**` and bullets. Backups in `old/`. Read what it lists as "still looks like a hint".
  3. If it says *"code was split"*: **Run All**, and fix any red error.
  4. Scroll through: every answer and figure present.
  5. Live Editor → **Export → Export to PDF** (or `export('Exam_2026.mlx','Exam_2026.pdf')`).
  6. Open the PDF, check it, upload it.
  (All commands in one place: [[Exam Tools - how to run everything]]. Start file: `Exam/practice/Exam_2026_blank.mlx`, or `exam2mlx` from the exam PDF.)
- [ ] **LaTeX only if already tested**: tectonic downloads packages on first use and fails offline for packages it has not cached.
- [ ] **Charger, extension lead, calculator.**
- [ ] The evening before: read cheat sheet §9 *Exam traps* and the assumption boxes in the two worked exams.

## 2. What to print

| Print | Why |
|---|---|
| [[Cheat Sheet - 62755.pdf]] (2 pages, A4 landscape) | every formula, the standard numbers, quadrants, gating table, traps, sample-exam map |
| [[Sample Exam 2023 - Worked]] and [[Sample Exam 2022 - Worked]] | the closest thing to the real exam; the theory answers are written to be copied in your own words |
| [[00 Exam Hub - 62755]] topic → question map | which note/template to open for each question type |
| Topic notes' "On the exam" sections | short model answers for the theory parts (ideal vs practical switch, protection, Si vs SiC, thyristor types, quadrants, modulation techniques, multilevel) |

Everything else stays on the laptop.

## 3. Laptop setup on the morning

1. Charger in, Wi-Fi off (or as the invigilator says).
2. Open `power-formulas.html` (browser) and MATLAB in the toolkit folder; run `run_all_checks` once.
3. Open Obsidian on [[00 Exam Hub - 62755]].
4. Open an empty answer document named `62755_exam`.

## 4. Time plan (4 hours)

```mermaid
gantt
    dateFormat HH:mm
    axisFormat %H:%M
    section Start
    Read all 4 questions, mark topics and templates :a1, 09:00, 10m
    section Questions (about 25 % each)
    Question 1 :a2, after a1, 50m
    Question 2 :a3, after a2, 50m
    Question 3 :a4, after a3, 50m
    Question 4 :a5, after a4, 50m
    section Finish
    Check units, assumptions, sketches :a6, after a5, 15m
    Build PDF, upload :a7, after a6, 10m
    Buffer :a8, after a7, 5m
```

- **First 10 minutes:** read all four questions. Next to each sub-question write the topic and the tool: formula-sheet page or toolkit template (T01–T12). Do the question you know best first.
- **About 50 minutes per question.** Theory parts: 3–6 bullet points each, plus a sketch where the question says *plot*, *describe the waveform* or *explain with a circuit*. Calculation parts: formula → numbers in → result with unit → one sentence.
- **Every ambiguity gets a written assumption** (the exam text asks for it): peak or rms, transformer ratio direction, half or full bridge, which "maximum ripple", which R_i, which peak current. The worked exams list the ones that came up before.
- **Last 30 minutes:** units and assumptions check, then one PDF in question order, then upload. No new work after 15 minutes before the end.

## 5. During the exam: quick reminders

- "220 V supply" is rms; V_m is the peak. √2 is the most common lost factor.
- Angles in MATLAB: `sind/cosd` for degrees, `sin/cos` for radians.
- Rashid's printed answers are often at 60 Hz; the course uses 50 Hz.
- rms of several harmonics: √(Σ I_n²), never add rms values.
- Inverter peak current: give the time-domain peak; Rashid's sum of harmonic peaks is the safe upper bound. Say which.
- Boost/buck-boost critical L: corrected formula k(1−k)²R/2f and (1−k)²R/2f; mention the slide version if in doubt.
- With E = 0 the chopper current never goes discontinuous (exponential model): say so before giving a linear-ripple estimate.
