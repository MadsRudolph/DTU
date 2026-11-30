# Local LLM for the courses (offline)

A local model (LM Studio, Qwen 3.5 9B) that answers exam-style questions for 34840, 62755 and 34870. Each
question gets three helps:

1. **The course sheet** (`kb/<course>/SHEET.txt`, ~19k characters, ~8k tokens) in the system prompt: every
   formula, convention and decision point of the course, written for the model. It is the same for every
   question, so LM Studio keeps it cached and it costs almost nothing after the first question.
2. **A calculator tool** (`calc`): the model writes MATLAB-style expressions and the server evaluates them
   (whitelisted maths functions only; complex numbers with `1j`, `abs`, `angle`; named values stay defined for
   the whole question). No more arithmetic slips; the steps are shown under every answer. Calculations end with
   a `Final answer:` line, multiple choice with `Answer: X`.
3. **Search** of the knowledge cards (`kb/<course>/*.md`, 620 cards) and a little of the vault notes: the
   matching cards are pasted in front of the question.

Three front ends share one server:

- **Study Chat** in the browser: app launcher → *Study Chat*, or <http://127.0.0.1:8791>.
  The answer is written live as it comes in. Maths is rendered, MATLAB lines get a copy button, and the source
  chips open the note sections it used. **Search notes** (Ctrl+Enter) is instant and uses no model.
  The conversation is kept per course.
- **Obsidian**: write `?? question` on a new line in a note in `Obsidian/Ask/` (on the Desktop also in any
  course note, not `_Learn`), then press Enter twice. The answer replaces it as a callout, with the
  calculator steps folded underneath. `??+` thinking on, `??-` without cards and notes, `??62755` another course.
- **MATLAB** command window: `ask("...")`, `ask` (chat loop), `ask course 62755`, `ask think on`,
  `ask sources`, `ask calc` (the calculator steps), `ask find mass law`, `ask reset`. This blocks MATLAB while the model answers, so the browser
  page is the better place for long questions.

Courses: 34840, 62755, 34870 (`COURSES` in `studychat/server.py`). Every Markdown note of the course in
`Obsidian/Courses/<course>/` is indexed, except `_Learn`, the transcripts, the agent briefs and the checklists.
The index is rebuilt automatically when a note changes.

## Install (each machine, no sudo)

```bash
bash ~/DTU/tools/local-llm/studychat/install.sh
```

This installs the systemd user service `studychat`, which starts at login. It writes
`~/.config/studychat/config.json` if that file is missing, adds the launcher entry, and links
`~/Documents/MATLAB/ask.m` to this folder. The server starts the LM Studio server and loads the model by
itself, so no terminal is needed. The machine settings live in the config file:

| Machine | model id | GPU | context | why |
|---|---|---|---|---|
| Desktop (RTX 3060 8 GB, voxtype + browser use ~3 GB VRAM) | `qwen-local` | `0.6` | 16384 | full offload does not fit next to voxtype; 16k is needed for the sheet (30-Nov); ~1–2 min per answer |
| Laptop (RTX 4060 8 GB) | `qwen-laptop` | `max` | 16384 | measured 29-Nov: all on the GPU is the quietest (39 tok/s, GPU ≤ 64 °C, fan ≤ 2,800 rpm for under a minute); splitting it with the CPU was 3× slower and just as hot. The vision add-on (mmproj) was moved to `~/.lmstudio/disabled-mmproj/`, because it ran the GPU out of memory |

## What was learnt (29-Nov-2026)

- **Thinking off is the default.** With it off, answers take 15–60 s. With it on, they take 4–5 min, the fan
  runs flat out, and one question in five used up 12k tokens without answering. Switch it on only for a hard
  question.
- **Ask for the working, not brevity.** With thinking off, the prompt makes the model work step by step in
  the visible answer. A "be brief" prompt got questions wrong.
- **LM Studio silently uses another loaded model when the requested one is not loaded**, even one on another
  machine over LM Link. The server only counts models loaded on this machine (`lms ps --json`, no
  `deviceIdentifier`) and loads its own model if it is missing.
- **Use the notes for formulas and conventions, not for answers.** The prompt tells the model never to copy
  numbers from worked examples in the notes. See `studychat/eval_results.json` and the score table below for
  whether the notes help.
- **A 9B model slips on arithmetic and on hidden details** (2023 Q7's T = 1 s gave B, A or no answer on
  repeat runs). Check every number with the toolkit or the formula app.
- **Check the exam rules.** "All aids, no internet" does not automatically allow an AI model, even an
  offline one.

## Evaluation

`python3 studychat/eval.py --course 34840 --set madeup --configs plain full` sends questions through the server
(`/api/ask`, the same path as MATLAB and Obsidian) and prints a score table. Question files in `eval/`:

- `<course>.json`, multiple choice (`--set official|madeup|all`): 34840 = the 45 official 2022–24 questions + 58 made
  up; 62755 and 34870 = 40 made up each (every number checked in Python, option lengths balanced).
- `<course>_exam.json`, written problems (`--set exam`): 34840 = 15 part-1 items 2022–24 (44 values), 62755 = 12 items
  from the 2022/2023 sample exams (56 values). Each item is self-contained (figures described in words, assumptions
  stated); scoring counts the key values found after the answer's last "Final answer:" (2 % relative, ±0.3 dB).

The search hides the MC banks, the worked old exams and exam sections, so the official questions are not looked up.
Configs: `plain` (the model alone), `tools`, `kb`, `sheet_tools`, `full` (= server default: search + sheet +
calculator), `kb_sheet_tools`. `--rerun` forgets earlier results, `--ids` picks questions, `--rescore` re-scores
stored answers. Results: `studychat/eval_results/` (gitignored).

Laptop (RTX 4060, GPU capped at 1200 MHz), night of 29–30 Nov:

| course | set | model alone | full setup | s per question (full) |
|---|---|---|---|---|
| 34840 | official MC /45 | 38 (29-Nov) | **44** | 28 |
| 34840 | made-up MC /58 | 52 | **58** | 24 |
| 34840 | written problems, values /44 | 15 | 32 (7/15 items) → **33 (11/15 items)** after the sheet fixes | 76 |
| 62755 | made-up MC /40 | 34 | **40** | 27 |
| 62755 | written problems, values /56 | 48 | **52** (10/12 items fully right) | 67 |
| 34870 | made-up MC /40 | 28 | **40** | 31 |

The made-up sets were written from the same notes as the sheets, so they are easier than the real exam. The
written-problem sets are the honest test. 34870 is an oral exam: its answers were read by hand (end correction,
polarisation voltage, near-field method, T-S parameters, phase correction): correct and in the course's terms,
with an occasional slip (e.g. U = a²u instead of πa²u), about 2 min each on the Desktop.

Earlier laptop runs (29-Nov, direct to LM Studio, `~/llm-eval/`), 34840 official: model alone 38, + calculator 41,
+ sheet 43, + sheet + calculator 42, thinking on 38 (6 with no answer).

## Files

- `studychat/server.py`: server (standard library only): note search (BM25 over heading-sized sections),
  prompt, LM Studio start/load, streaming. `python3 server.py --check` builds every index and prints the counts.
- `studychat/chat.html` + `studychat/vendor/`: the page (KaTeX and markdown-it vendored, works offline).
- `studychat/install.sh`: service, config, launcher, MATLAB link. `--uninstall` removes them.
- `studychat/eval.py` + `eval/<course>.json`: scoring on multiple-choice questions.
- `kb/<course>/SHEET.txt`: the course sheets; `kb/<course>/*.md`: the knowledge cards (`kb/FORMAT.md`).
- `ask.m`: the MATLAB client.
