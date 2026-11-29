# Local LLM for the courses (offline)

A local model (LM Studio, Qwen 3.5 9B) that answers exam-style questions **from the course notes in the
vault**. Two front ends share one server:

- **Study Chat** in the browser: app launcher → *Study Chat*, or <http://127.0.0.1:8791>.
  The answer is written live as it comes in. Maths is rendered, MATLAB lines get a copy button, and the source
  chips open the note sections it used. **Search notes** (Ctrl+Enter) is instant and uses no model.
  The conversation is kept per course.
- **MATLAB** command window: `ask("...")`, `ask` (chat loop), `ask course 62755`, `ask think on`,
  `ask sources`, `ask find mass law`, `ask reset`. This blocks MATLAB while the model answers, so the browser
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
| Desktop (RTX 3060 8 GB, voxtype + browser use ~3 GB VRAM) | `qwen-local` | `0.6` | 8192 | full offload does not fit next to voxtype |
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

`python3 studychat/eval.py` runs the 45 official 34840 MC questions (MC Bank Part A) through the server. The
note search hides the MC bank, the worked old exams and every section headed as an exam question.

## Files

- `studychat/server.py`: server (standard library only): note search (BM25 over heading-sized sections),
  prompt, LM Studio start/load, streaming. `python3 server.py --check` builds every index and prints the counts.
- `studychat/chat.html` + `studychat/vendor/`: the page (KaTeX and markdown-it vendored, works offline).
- `studychat/install.sh`: service, config, launcher, MATLAB link. `--uninstall` removes them.
- `studychat/eval.py`: scoring on the official MC questions.
- `ask.m`: the MATLAB client.
