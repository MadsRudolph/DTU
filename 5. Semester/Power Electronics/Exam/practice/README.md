# 62755 exam practice

**Exam day (Mon 7 Dec):** start from one of these, both in this folder:
- `Exam_2026_blank.mlx`: empty live script, sections Question 1a … 6e with *Answer* and *Paste here* blocks, workflow and hand-in steps at the top. Delete the sections you don't need.
- or generate `Exam_2026.mlx` from the exam PDF: type `make_exam_mlx` in the MATLAB Command Window, pick the PDF, press OK. Every question, figure and hint is already in it (it runs `exam2mlx` below for you).

Everything about running the tools in one place: Obsidian `Exam Prep/Exam Tools - how to run everything.md`.

| Folder / file | What |
|---|---|
| `Exam_2026_blank.mlx` (+ `.m` source) | the exam-day template |
| `2022/` | `Exam_2022.mlx` (hand-made practice version), `Exam_2022_auto.mlx` (made by exam2mlx) |
| `2023/` | `Exam_2023.mlx` + `.pdf` (your worked paper), `Exam_2023_auto.mlx`, `demo/` (the whole paper done with the formula sheet + plotkit, as a model of the finished layout) |
| `2025/` | `Exam_2025.mlx` (hand-made), `Exam_2025_auto.mlx` + `.pdf` (the one you worked in) |
| `old/` | backups (`_before_tidy`, earlier saves). Safe to delete after the exam |

`.m` files are in git; `.mlx` and `.pdf` travel by Syncthing.

Workflow per calculation: formula sheet page → Givens → tick → *Copy ticked as MATLAB* → paste → *Copy answer line*.
When done: see *Hand-in* below (save → `final_mlx` → Run All → Export to PDF).

## New paper on exam day: `exam2mlx`

One command turns the exam PDF into a live script with every question already in it:

```
python3 "../tools/exam2mlx.py" "<path to the exam paper>.pdf" -o Exam_2026
```

It writes `Exam_2026.m`, `Exam_2026.mlx` and `Exam_2026_figures/` here (default name `Exam_<year>_auto`). Each part gets a section with the full question text, the figure cropped from the paper, *Givens to type*, the formula sheet page, the matching `pe_` plot call (commented out), the Explain Answers section (A1–G2), and empty *Paste here* / *Answer* blocks. Runs offline (poppler + Pillow + MATLAB). Add `--pdf` to also run it and export a PDF to check the layout; `--no-mlx` writes only the `.m`.

- Read the generated text against the paper: the hints come from keyword matching and can be wrong, and values printed only inside a figure are not picked up ("Not in the text: R" then means: read it off the figure).
- Scanned paper (no text layer): pages are read with tesseract automatically (`--ocr force` to always OCR). OCR loses subscripts and µ/Ω, so check the givens line.
- It never overwrites a file it did not make (your files and the year folders are safe); `--force` only regenerates an earlier `exam2mlx` output.
- `2022/Exam_2022_auto`, `2023/Exam_2023_auto`, `2025/Exam_2025_auto` are the tool run on the three sample papers.

## Explain answers from the bank

Use the folded **Copy-ready** box under each answer in `Explain Answers - 62755.md` (copy button → paste into a code section → `tidy_mlx`). Copying the rendered note text loses the `$` around the maths; `tidy_mlx` now repairs most of that too, but the box is exact.

## Hand-in: from the finished live script to the PDF

Do this at the end (and once at the halfway point, so a PDF already exists if time runs out).

1. **Save** the live script (Ctrl+S). `tidy_mlx` refuses an unsaved file.
2. In the Command Window: **`final_mlx('Exam_2026.mlx')`** (your file name). It first **removes every generated hint** (*Formula sheet page*, *Explain bank*, *Givens to type*, *Paste here*, the workflow paragraph, the topic after each question heading, commented `% pe_…` lines, unused blank-template sections; backup `old/…_before_final.mlx`), then runs `tidy_mlx`, which
   - turns the pasted `%|` lines into text paragraphs and equations, `$…$` into equations, `**…**` into bold and `- ` lines into bullets;
   - writes a backup `old/Exam_2026_before_tidy.mlx` first (if anything looks wrong: open the backup);
   - closes and reopens the file in the Live Editor.
3. If it prints *"code was split, so press Run All"*: press **Run All** (Live Editor tab, or F5) so every result and figure is back under its code. Fix any red error before going on (an error stops the rest of the script running).
4. Scroll through once: every question has its answer, the `% Answer:` lines are filled in, the figures are there.
5. **Export:** Live Editor tab → **Export** → **Export to PDF** (or in the Command Window: `export('Exam_2026.mlx', 'Exam_2026.pdf')`; add `CatchError=true` if it stops at an error).
6. Open the PDF and check it (equations rendered, figures present, nothing cut off). Then upload that PDF in the exam system.

Running `tidy_mlx` twice changes nothing in the script (tested), but the second run overwrites `old/…_before_tidy.mlx` with the already-tidied version, so copy the backup somewhere if you want to keep the raw one.
