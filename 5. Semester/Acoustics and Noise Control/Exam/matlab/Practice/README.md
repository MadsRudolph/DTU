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
