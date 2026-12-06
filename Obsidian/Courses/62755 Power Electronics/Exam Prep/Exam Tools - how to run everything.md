---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
date: 2026-12-06
tags: [PowerElectronics, exam-prep, tools]
aliases: [Exam tools, How to run the exam tools, Tools 62755]
---
# Exam tools: how to run everything (62755)

One place for every command. Back to [[00 Exam Hub - 62755]] · day plan in [[Exam Day Checklist - 62755]].

All paths below are inside `~/DTU/5. Semester/Power Electronics/Exam/` (called `Exam/`). Everything works **offline**.

```mermaid
flowchart LR
  P[Exam PDF] -->|make_exam_mlx| L[Exam_2026.mlx]
  B[Exam_2026_blank.mlx] -.or.-> L
  F[Formula sheet: Copy ticked as MATLAB] -->|paste in code block| L
  X[Explain bank: Copy-ready box] -->|paste in code block| L
  L -->|tidy_mlx| T[formatted text + equations]
  T -->|Run All| R[results + figures]
  R -->|Export to PDF| H[hand-in PDF]
```

## 0. Before you start (once, on the exam laptop)

- MATLAB starts with Wi-Fi off (checked 2-Dec). `~/Documents/MATLAB/startup.m` puts `Exam/plotkit/` on the path in every session, so `pe_…` and `tidy_mlx` work from any folder. Check: `which tidy_mlx` in the Command Window.
- Open the formula sheet once and press F5 (newest version).
- In MATLAB, set the current folder to `Exam/practice/` (address bar at the top).

## 1. The live script for the exam

**Option A: the blank template.** Open `Exam/practice/Exam_2026_blank.mlx`. Sections Question 1a … 6e, each with *Answer* and *Paste here*; the workflow and hand-in steps are at the top. Save it under a new name if you like (Save As), and use that name in `tidy_mlx` below.

**Option B: generate it from the exam PDF** (the "live script generator"). Save the exam PDF (e.g. in Downloads), then in the MATLAB **Command Window** type

```matlab
make_exam_mlx
```

1. A file picker opens (in Downloads): pick the exam PDF.
2. A box asks for the name: press OK for `Exam_2026`.
3. A progress bar runs for about half a minute; then `Exam_2026.mlx` opens by itself (in `Exam/practice/`, with `Exam_2026_figures/`).

- Every part gets: the question text, the figure cropped from the paper, *Givens to type*, the formula sheet page, a tip, the commented `pe_` plot call, the explain-bank code, and empty *Paste here* / *Answer* blocks.
- It never overwrites anything: if `Exam_2026` exists it makes `Exam_2026_2`.
- **Check every hint against the paper**: they come from keyword matching. Values printed only inside a figure are not read ("Not in the text: R" = read it off the figure).
- If it shows an error box: use Option A (the blank template) and carry on; don't spend exam time debugging.
- Same thing from a terminal, for reference: `python3 "Exam/tools/exam2mlx.py" <exam>.pdf -o Exam_2026` (options `--pdf`, `--no-mlx`, `--ocr force`, `--force`).

## 2. Calculations: the formula sheet

Open `Exam/formulas/power-formulas.html` (double-click; works offline in any browser).

1. Pick the page (the live script names it), type the **Givens** (units like `6.5mH`, `10k`, `220` are fine).
2. In **Results**, tick what the question asks. Rows marked *needed* come along automatically. Tick the 📈 plot row if a plot is asked.
3. **Copy ticked as MATLAB** → paste into the *Paste here* code block.
4. **Copy answer line** → paste below it (one `% Answer: …` line with the ticked values).

Helpers on the pages:
- *No L given* (RL + E page): type ωL/R = 1 (or a ripple target x_r) instead of L, and write the assumption. *No C given* (filters page): type a ripple V_r(pp) instead of C. *No f given*: assume 50 Hz.
- Square-wave inverter: LOH, V_o3, HF₃, DF₃ appear by themselves; the LOH table shows *why* it is the 3rd.
- Controlled rectifier with a ripple-free current but no I_a: type I_a = 1 (HF, DF, PF do not depend on it).
- **📈 Plot functions** page in the sidebar: every `pe_` function with a preview picture.

## 3. Explain questions: the bank

[[Explain Answers - 62755]]: click a code in the index (A1 … G2) to jump to the answer; *↑ index* jumps back; *More* links lead to the topic-note section for a question worded differently.

To paste into the live script: open the folded **Copy-ready** box under the answer → the block's **copy button** → paste into a **code** block. Don't copy the rendered text (reading view drops the `$` around the maths; `tidy_mlx` repairs most of it, the box is exact).

After editing an answer, rebuild the boxes: `python3 Exam/tools/bank_copyblocks.py`.

## 4. Plots: the plotkit (`pe_…`)

In MATLAB: `pe_help` lists every function. One call = figure + key numbers printed, e.g.

| Call | Draws |
|---|---|
| `pe_rectifier(Vm, R)` / `pe_rectifier(Vm, R, Type="half")` | single-phase rectifier, R load |
| `pe_rectifier_rle(Vm, R, L, E)` | bridge into R-L-E (first argument = PEAK) |
| `pe_capfilter(Vm, R, C, PF=true)` | C filter + the input current pulses and the PF |
| `pe_rectifier3(Vm, R)` | three-phase bridge, diode currents |
| `pe_chopper(Vs, R, L, E, f, k)` | chopper, I1/I2/ripple |
| `pe_inverter(Vs, R, L, C, Bridge="half")` | square-wave inverter |
| `pe_spwm(Vs, mf, M)`, `pe_multilevel(Vcell, levels)` | PWM, multilevel staircase |
| `pe_converter(Vm, R, alpha)` | controlled rectifier |
| `pe_recovery(trr, didt, SF)` | diode reverse recovery |

The formula sheet's plot rows write these calls for you.

## 5. Make it pretty: `tidy_mlx` (the "pretty" step)

```matlab
tidy_mlx('Exam_2026.mlx')     % your file name
```

- **Save first** (Ctrl+S); it refuses an unsaved file.
- Turns `%|` lines into text paragraphs, `$…$` and bare TeX (`\frac`, `V_{dc}`) into equations, `**…**` into bold, `- ` lines into bullets.
- Writes a backup `old/<name>_before_tidy.mlx` first, then reopens the file.
- If it prints *"code was split, so press Run All"*: press **Run All**.
- Running it again is harmless for the script, but replaces the backup.

## 6. Hand-in

> [!warning] Use `final_mlx`, not just `tidy_mlx`, before the PDF
> `make_exam_mlx` and the blank template write helper text that must not reach the examiner: *Formula sheet page: …*, *Explain bank: …*, *Givens to type*, *Paste here*, the workflow paragraph at the top, the topic after each question heading ("Question 2a - single-phase rectifier, R load"), commented `% pe_…` plot lines, and blank-template sections you never used. `final_mlx('Exam_2026.mlx')` removes all of it, runs `tidy_mlx`, then lists anything left that still looks like a hint. Backup in `old/<name>_before_final.mlx`. It is safe to run twice. Your own answers, code and `%|` text are kept.


1. Ctrl+S → 2. **`final_mlx('…')`** (removes every generated hint, then runs `tidy_mlx`) → 3. **Run All**, fix red errors → 4. scroll through → 5. Live Editor → **Export → Export to PDF** (or `export('Exam_2026.mlx','Exam_2026.pdf')`, add `CatchError=true` if it stops at an error) → 6. open the PDF, check, upload. Export once halfway as a safety copy.

## 7. Longer calculations: the toolkit

`Exam/toolkit/T01 … T14` are fill-in scripts (edit the `GIVEN` lines, F5). `run_all_checks` tests them all (196 checks). Use them when the formula sheet has no page for it (exact rms by `integral`, Fourier tables, harmonic elimination, AC voltage controllers T14). Worked sample exams: `Exam/worked/Exam2022.m`, `Exam2023.m`.

## Book search (Rashid, 4th ed.)

| What | How |
|---|---|
| Open | `Exam/book/book-search.html` (double-click), or the sidebar link **📖 Book search (Rashid)** in the formula sheet. Offline. |
| Search | words = AND, `"exact phrase"`, `Example 3.2`, `Figure 5.3`, `p 108` jumps to printed page 108. `/` focuses the box, Enter opens the first hit, ↑/↓ move, Ctrl+Enter opens the PDF. |
| Filters / lists | chapter, Example pages, Problems pages, Figure/Table pages; tabs Contents, Examples (144), Figures & tables, Problem sets. |
| PDF | **Open PDF at this page** opens the book at the right page in the browser's PDF viewer. Printed page = PDF page − 1. |
| Rebuild | `python3 Exam/book/extract_book.py` (≈ 6 s) |

## 8. When something goes wrong

| Symptom | Fix |
|---|---|
| `tidy_mlx: Save … first` | Ctrl+S, run again |
| Outputs/figures gone after `tidy_mlx` | Run All |
| Export stops | fix the red error, or `export(…, CatchError=true)` |
| Maths shows as raw `\frac…` in the PDF | run `tidy_mlx` again (or re-paste from the Copy-ready box) |
| A √ shows without its number (`V_m/√`) | run `tidy_mlx` again: it now writes `\sqrt{2}` and repairs equations split by an earlier double run |
| A hint line is still in the PDF | `final_mlx` lists what it left; delete those lines by hand |
| `Undefined function pe_…` / `tidy_mlx` | `addpath(fullfile(getenv("HOME"),"DTU","5. Semester","Power Electronics","Exam","plotkit"))` |
| Formula sheet shows old values | they are the last givens you typed: clear the Givens box; F5 for the newest version |
| A pasted block errors because a variable is missing | paste the givens block of that page too (Copy ticked includes it) |
| `exam2mlx` finds nothing in a scanned paper | `--ocr force`, then check the givens (OCR loses µ/Ω) |
