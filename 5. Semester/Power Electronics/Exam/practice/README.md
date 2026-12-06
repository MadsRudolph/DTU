# 62755 exam practice

| File | What |
|---|---|
| `Exam_2023.mlx` (+ `.pdf`) | your 2023 paper, worked in the live script |
| `Exam_2025.mlx` | the 2025 paper: questions + "Paste here" blocks, nothing filled in |
| `Exam_2022.mlx` | the 2022 paper (6 questions), same format; explain questions point to the bank answer [A1] etc. |
| `Exam_2022.m`, `Exam_2023.m`, `Exam_2025.m` | plain-text sources of the starting versions (in git; the `.mlx` files travel by Syncthing) |
| `demo/` | `Exam_2023_demo.pdf`: the whole 2023 paper done with the formula sheet + plotkit, as a model of the finished layout |
| `old/` | backups (`_before_tidy`, earlier saves). Safe to delete after the exam |

Workflow per calculation: formula sheet page → Givens → tick → *Copy ticked as MATLAB* → paste → *Copy answer line*.
When done: see *Hand-in* below (save → `tidy_mlx` → Run All → Export to PDF). Explain answers to copy: `Exam Prep/Explain Answers - 62755.md` in Obsidian.

## New paper on exam day: `exam2mlx`

One command turns the exam PDF into a live script with every question already in it:

```
python3 "../tools/exam2mlx.py" "<path to the exam paper>.pdf" -o Exam_2026
```

It writes `Exam_2026.m`, `Exam_2026.mlx` and `Exam_2026_figures/` here (default name `Exam_<year>_auto`). Each part gets a section with the full question text, the figure cropped from the paper, *Givens to type*, the formula sheet page, the matching `pe_` plot call (commented out), the Explain Answers section (A1–G2), and empty *Paste here* / *Answer* blocks. Runs offline (poppler + Pillow + MATLAB). Add `--pdf` to also run it and export a PDF to check the layout; `--no-mlx` writes only the `.m`.

- Read the generated text against the paper: the hints come from keyword matching and can be wrong, and values printed only inside a figure are not picked up ("Not in the text: R" then means: read it off the figure).
- Scanned paper (no text layer): pages are read with tesseract automatically (`--ocr force` to always OCR). OCR loses subscripts and µ/Ω, so check the givens line.
- It never overwrites a file it did not make (`Exam_2023`, `Exam_2025`, `Exam_2022` are safe); `--force` only regenerates an earlier `exam2mlx` output.
- `Exam_2022_auto`, `Exam_2023_auto`, `Exam_2025_auto` are the tool run on the three sample papers.

## Explain answers from the bank

Use the folded **Copy-ready** box under each answer in `Explain Answers - 62755.md` (copy button → paste into a code section → `tidy_mlx`). Copying the rendered note text loses the `$` around the maths; `tidy_mlx` now repairs most of that too, but the box is exact.

## Hand-in: from the finished live script to the PDF

Do this at the end (and once at the halfway point, so a PDF already exists if time runs out).

1. **Save** the live script (Ctrl+S). `tidy_mlx` refuses an unsaved file.
2. In the Command Window: `tidy_mlx('Exam_2026.mlx')` (your file name). It
   - turns the pasted `%|` lines into text paragraphs and equations, `$…$` into equations, `**…**` into bold and `- ` lines into bullets;
   - writes a backup `old/Exam_2026_before_tidy.mlx` first (if anything looks wrong: open the backup);
   - closes and reopens the file in the Live Editor.
3. If it prints *"code was split, so press Run All"*: press **Run All** (Live Editor tab, or F5) so every result and figure is back under its code. Fix any red error before going on (an error stops the rest of the script running).
4. Scroll through once: every question has its answer, the `% Answer:` lines are filled in, the figures are there.
5. **Export:** Live Editor tab → **Export** → **Export to PDF** (or in the Command Window: `export('Exam_2026.mlx', 'Exam_2026.pdf')`; add `CatchError=true` if it stops at an error).
6. Open the PDF and check it (equations rendered, figures present, nothing cut off). Then upload that PDF in the exam system.

Running `tidy_mlx` twice changes nothing in the script (tested), but the second run overwrites `old/…_before_tidy.mlx` with the already-tidied version, so copy the backup somewhere if you want to keep the raw one.
