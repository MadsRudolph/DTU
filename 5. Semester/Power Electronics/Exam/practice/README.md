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
When done: save, `tidy_mlx('Exam_2025.mlx')`, Run All. Explain answers to copy: `Exam Prep/Explain Answers - 62755.md` in Obsidian.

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
