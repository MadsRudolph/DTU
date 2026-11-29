# 34870 oral exam material (9–10 Dec 2026)

The notes live in the vault (`Obsidian/Courses/34870 Electroacoustics/Exam Prep/`); this folder holds the sources that turn them into printable PDFs, the figure pack and the mock-exam tool. The oral allows **printed or handwritten aids only**, so print the PDFs.

| What | Source | Build | Output |
|---|---|---|---|
| 2-page cheat sheet | `cheatsheet_34870_oral.tex` | `~/.local/bin/tectonic cheatsheet_34870_oral.tex` | `cheatsheet_34870_oral.pdf` (copy to the vault as `Oral Cheat Sheet - 34870.pdf`) |
| Figure pack (17 figures, own data) | `figures/make_figures.py` | `~/.local/share/video-venv/bin/python figures/make_figures.py` | `figures/34870_oral_figure_pack.pdf`, `figures/png/` (+ copies in vault `Images/Oral/`), `figures/figure_numbers.txt` |
| Topic pages, question bank, derivations as PDF | the vault notes | `python3 print/build_print.py` | `print/34870_oral_topics.pdf` (10 pages, one per topic), `34870_board_derivations.pdf`, `34870_question_bank.pdf` (all copied to the vault) |
| Mock exam | vault `Oral Question Bank.md` + `Oral Topics/*.md`, `mock/template.html` | `python3 mock/build_mock.py --test` | `mock/index.html`: open it in a browser, fully offline |
| Number checks | `checks/check_numbers.py` | `~/.local/share/video-venv/bin/python checks/check_numbers.py` | PASS/FAIL per closed-form number quoted in the notes |

**After editing a note:** rebuild the print PDFs and the mock (both read the notes directly). After changing a figure, rerun `make_figures.py` and then `build_print.py` (the topic PDF embeds the PNGs).

Data for the figures are read from the labs repo (`../Labs/`, read-only; `PYTHONDONTWRITEBYTECODE=1` keeps it clean): Lab A sim data, Lab B, Lab C results, Lab D, Lab E, and the project's `box_model.py` / `xover.py`. The video-venv is used because it has numpy, scipy and matplotlib.

The mock tool: draw a topic (weighted towards the ones practised least) or pick one, present against a countdown (beeps at 1 min left and at 0), then answer 7 follow-ups out loud: about 60 % from the drawn topic, the rest from neighbouring topics and one cross-topic connection, like the examiners do. Reveal the model answer, rate yourself 1/2/3; ratings and history stay in the browser's localStorage. `index.html#selftest` runs a full mock of every topic in the page itself (the `--test` build does that in headless Chromium).
