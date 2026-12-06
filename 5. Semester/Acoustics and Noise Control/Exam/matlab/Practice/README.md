# 34840 exam practice

| File | What |
|---|---|
| `Exam_2022.mlx`, `Exam_2023.mlx`, `Exam_2024.mlx` | your own practice files (givens only at the start). Not touched by the tools. |
| `Exam_20xx_v2.m` / `.mlx` | the same papers in the formula-sheet format (6-Dec): the question text, the formula sheet page and the givens to type for each calculation, "Paste here" and "Answer" blocks, explain questions pointing to the bank codes E1–E8 |

Workflow per calculation: formula sheet page → Givens → tick in Results → *Copy ticked as MATLAB* → paste → *Copy answer
line*. When done: save, `tidy_mlx('Exam_2024_v2.mlx')` (turns the `%|` lines into text and equations, backup in `old/`),
Run All. Explain answers: `Exam Prep/Explain Answers - 34840.md` in Obsidian. Plots: `ac_help` (folder `Exam/plotkit`).

The `.mlx` files are made from the `.m` with
`matlab -batch "matlab.internal.liveeditor.openAndSave(fullfile(pwd,'Exam_2024_v2.m'), fullfile(pwd,'Exam_2024_v2.mlx'))"`.

## New paper on exam day: `exam2mlx`

```
python3 "../../tools/exam2mlx.py" "<exam paper part 1>.pdf" -o Exam_2025
```

Writes `Exam_2025.m` + `.mlx` here: each question in its own section with the full text, the formula sheet page,
the matching tip and `ac_` plot call, the explain-bank code for describe questions, the numbers found in the text,
and empty *Paste here* / *Answer* blocks; set-up text between questions gets its own section, tables stay as printed,
figures are flagged ("Figure on page N"). `--no-mlx` writes only the `.m`. It never overwrites a file it did not make
(`Exam_2024` etc. are safe). The hints come from keyword matching, so read them against the paper. `Exam_20xx_auto`
are the tool run on the three old papers.
