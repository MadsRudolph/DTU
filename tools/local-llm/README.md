# Local LLM for the courses (offline)

A local model (llama.cpp, Bonsai 2.5 27B, on the laptop) that answers exam-style questions for 34840, 62755 and 34870. Each
question gets three helps:

1. **The course sheet** (`kb/<course>/SHEET.txt`, ~19k characters, ~8k tokens) in the system prompt: every
   formula, convention and decision point of the course, written for the model. It is the same for every
   question, so llama.cpp keeps it cached and it costs almost nothing after the first question.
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
  calculator steps folded underneath and the same steps as a MATLAB block. `??+` thinking on, `??-` without cards
  and notes. In `Ask/` the course is guessed from the question's words (shown under the answer; right for all
  62755 and 34870 test questions, 108 of 118 for 34840, which shares words with 34870); `??62755` sets it by hand.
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
`~/Documents/MATLAB/ask.m` to this folder. The server starts llama.cpp's `llama-server` with the model by
itself and stops it with the service, so no terminal is needed. Log: `~/.local/state/studychat/llama-server.log`.

The local model is used **on the laptop only** (RTX 4060 8 GB, 23 GB RAM), and only through llama.cpp. LM Studio
was uninstalled there on 30-Nov-2026; the Desktop is not set up for it.

### The model: Bonsai 2.5 27B on llama.cpp

[Ternary Bonsai 2.5 27B](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF) is Qwen3.8-27B with ternary
weights (PrismML, Apache 2.0): 27B parameters in 5.99 GB, so it fits on the 8 GB GPU.

- **Model file:** `~/llm-eval/bonsai/models/Ternary-Bonsai-2.5-27B-PTQ1_0.gguf`. This packing only loads in
  PrismML's llama.cpp fork (stock llama.cpp and LM Studio reject it).
- **llama.cpp:** `~/llm-eval/bonsai/bin/llama-prism-b12232-f702476/`, unpacked from the release archive
  `llama-prism-b12232-f702476-bin-linux-cuda-13.3-x64.tar.gz` of
  [PrismML-Eng/llama.cpp](https://github.com/PrismML-Eng/llama.cpp/releases). It uses the system CUDA in `/opt/cuda`.
- **Downloading:** the laptop gets 0.8 MB/s from Hugging Face on Wi-Fi. Download on the Desktop, copy with
  `rsync --append-verify`, and compare `sha256sum` (one copy ended short without an error).

`~/.config/studychat/config.json` on the laptop (also what `install.sh` writes when the file is missing):

| key | value | why |
|---|---|---|
| `backend` | `llamacpp` | the server starts `llama_server` with `model_path` on the address in `lmstudio` (the key kept its old name) |
| `gpu_layers` | 99 | everything on the GPU |
| `context` | 32768 | the sheet, the cards and a long question came to 16.5k tokens, more than the old 16k |
| `llama_args` | `-ctk q4_0 -ctv q4_0` (+ `-fa on --min-p 0 --top-k 20`) | 4-bit context memory: 32k of context takes 6.9 GB of VRAM, where 16k at full precision took 7.4 GB |
| `temperature`, `extra_request` | 0.7, top_p 0.8, top_k 20, presence_penalty 1.5 | the model card's settings with thinking off |
| `reasoning_effort_think` | `medium` | used when thinking is switched on; the model's default (`xhigh`) thinks very long |

Other values of `backend`: `openai` (a server that is already running) and `lmstudio` (the old route through `lms`).
The Qwen 3.5 9B and Gemma 4 26B files are kept in `~/llm-eval/models/` on the laptop; either runs by pointing
`model_path` at it.

## What was learnt (29-Nov-2026, with Qwen 3.5 9B)

- **Thinking off is the default.** With it off, answers take 15–60 s. With it on, they take 4–5 min, the fan
  runs flat out, and one question in five used up 12k tokens without answering. Switch it on only for a hard
  question.
- **Ask for the working, not brevity.** With thinking off, the prompt makes the model work step by step in
  the visible answer. A "be brief" prompt got questions wrong.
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

**Bonsai 2.5 27B against Qwen 3.5 9B** (laptop, full setup, thinking off, 30-Nov-2026; results per model in
`eval_results/<tag>/`, see `--tag`):

| set | Qwen 3.5 9B | Bonsai, 16k context | Bonsai, final setup (32k, 4-bit context memory) |
|---|---|---|---|
| 34840 official MC /45 | 44, 28 s | **45**, 28 s | not rerun |
| 34840 written problems, values /44 | 33 (11/15 items), 76 s | 41 (13/15 items), 64 s | **43** (14/15 items), 67 s |
| 62755 written problems, values /56 | 52 (10/12 items), 67 s | 47 (11/12 items), 43 s | **55** (11/12 items), 59 s |
| 34840 made-up MC /58 | 58, 24 s | not run | 58, 20 s |
| 62755 made-up MC /40 | 40, 27 s | not run | 40, 21 s |
| 34870 made-up MC /40 | 40, 31 s | not run | 40, 23 s |

- The 16k run's only 62755 miss was 2023 Q4c: its request was 16,498 tokens and got no answer. With 32k it scores 8/9.
- The 4-bit context memory did not cost accuracy: both written sets scored higher on the final setup.
- The two Bonsai runs miss different 34840 items (first 2023 P3.2 and one value of 2024 P2.2, then 2022 P3.4), so
  an answer can change from run to run at temperature 0.7. Check every number with the toolkit or the formula app.
- Laptop during the runs: VRAM 7.4 GB at 16k, 7.0 GB on the final setup; RAM in use 7–11 GB of 23; GPU 61–66 °C,
  fan 2800 RPM, GPU power 54 W; 31 and 28.6 tok/s.
- **34870 oral-style answers** (seven questions, read by hand, 31–66 s each; `~/llm-eval/bonsai/oral_answers.md`
  on the laptop). The structure is good (key idea, physics, practice, summary to say aloud) and the main results
  are right, but each long answer has one or two wrong details, so it is for rehearsing, not for learning from:
  - Right: end correction (0.85a, 0.61a, 1.46a, no double counting with the radiation mass), polarisation voltage
    (linearises, M ∝ E, +6 dB), mobility analogy and gyrator, T-S parameters from the impedance peak (reproduces
    the Lab D numbers), phase compensation.
  - Wrong: the near-field answer treats a as the microphone distance (it is the piston radius), invents a 1/r³
    term and gives the frequency limit the wrong way round. The T-S answer says the coil draws extra current at
    f_S (it draws less). The closed-box derivation leaves R_E out of the cone velocity and has R_MT where R_E
    belongs in the prefactor.
- **Thinking on (`medium`)** for two of the oral questions: 77 and 83 s against 66 and 31 s, no better, and one
  new wrong statement (DC power in the polarisation resistor). Leave it off.

The Qwen runs below went through LM Studio. Laptop (RTX 4060, GPU capped at 1200 MHz), night of 29–30 Nov:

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
  prompt, llama-server start/stop, streaming. `python3 server.py --check` builds every index and prints the counts.
- `studychat/chat.html` + `studychat/vendor/`: the page (KaTeX and markdown-it vendored, works offline).
- `studychat/install.sh`: service, config, launcher, MATLAB link. `--uninstall` removes them.
- `studychat/eval.py` + `eval/<course>.json`: scoring on multiple-choice questions.
- `kb/<course>/SHEET.txt`: the course sheets; `kb/<course>/*.md`: the knowledge cards (`kb/FORMAT.md`).
- `ask.m`: the MATLAB client.
