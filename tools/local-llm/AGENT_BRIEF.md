# Local LLM agent: brief

This agent works only on the local AI setup in `tools/local-llm/`. The goal is for it to work well for Mads's three exam courses:

- 34840 Acoustics: written exam on 11-Dec.
- 62755 Power Electronics: written exam on 7-Dec.
- 34870 Electroacoustics: oral exam on 9–10 Dec.

Exam preparation itself belongs to the course agents (see `CLAUDE.md` → "Exam-prep agents"). Leave their notes, toolkits and Practice live scripts alone.

## Read first

- `tools/local-llm/README.md`: the setup, the front ends, the evaluation, and the score table from the night of 29–30 Nov.
- `tools/local-llm/studychat/server.py`: the server (sheet in the prompt, calc tool, BM25 card search).
- `tools/local-llm/studychat/eval.py` and `tools/local-llm/eval/*.json`: the test sets.
- `tools/local-llm/kb/<course>/SHEET.txt` and `kb/<course>/*.md`: the course sheets and knowledge cards.

## Where it stands (30-Nov-2026, Qwen 3.5 9B, full setup)

| Test | Score |
|---|---|
| 34840 official MC | 44/45 |
| 34840 made-up MC | 58/58 |
| 34840 written problems | 33/44 values, 11/15 items fully right (the weak spot) |
| 62755 made-up MC | 40/40 |
| 62755 written problems | 52/56 values, 10/12 items |
| 34870 made-up MC | 40/40 |
| 34870 oral | read by hand: good, with small slips |

Remaining failures on the 34840 written problems:

- 2023 P1.2: a level on a resonance.
- 2023 P3.2: the key is exact and strict.
- Near-field problems, e.g. 2024 P2.2, which gives a different answer each run.

## Next task: try the new model

Mads has a new model he wants to try. Ask him which one, if it is not clear from the models below.

Models in LM Studio (`lms ls`):

- `gemma-4-26b-a4b-it-qat`: a 26B mixture-of-experts model with 4B active parameters, 14.4 GB, on the laptop (device `omarchy`). It was the best candidate and is still untested.
- `google/gemma-4-e4b`: 6.3 GB, on the Desktop.

How to test it:

- Compare it with Qwen 3.5 9B on the same sets: `eval.py --set exam` for 34840 and 62755, and the official 34840 MC.
- Look at speed, VRAM and RAM use, and the fan.
- The laptop has 23 GB RAM. The 26B model needs ~15 GB of it, which conflicts with MATLAB, so report the RAM headroom.
- Make the model id configurable through `~/.config/studychat/config.json`, not hard-coded.

## Machines and running

- **Laptop (exam machine):** RTX 4060 8 GB, 23 GB RAM.
  - Eval queue: `~/llm-eval/evalrun*.sh` via `systemd-run --user`, serialized with `flock ~/llm-eval/gpu.lock`, logging to `~/llm-eval/overnight.log`.
  - It is only on when Mads has it on. He shuts it down for school.
- **Desktop:** RTX 3060 8 GB, 15 GB RAM, nearly full. A background eval there was killed for low memory, so don't run heavy evals on the Desktop.
- **Getting code to the laptop:** the `dtu-mirror` unit pushes the Desktop's commits and fast-forwards the laptop every 10 min. Commit on the Desktop and wait for the mirror.

## House rules

- **Commits:** never add AI attribution (no Co-Authored-By, no Claude-Session trailer), never `git add -A`, stage explicit paths. Don't push yourself; the mirror does that. No deploying.
- **MATLAB:** headless only.
- **Log:** keep a dated log at the end of this file.

## Log

- 30-Nov-2026: brief written by the 34840 exam agent, which ran the overnight work. Results are in the README.
- 30-Nov-2026 (local-LLM agent, first session):
  - `lms ls`: both Gemma 4 candidates are present (26B on the laptop, E4B on the Desktop), Qwen 3.5 9B is loaded on both machines, and the laptop is online.
  - Asked Mads which new model he means. He answered "another model", so it is neither Gemma. **Waiting for the name**; no evaluation started.
  - The model id was already configurable: `model` and `model_key` in `~/.config/studychat/config.json` (`load_config` in `server.py`). Nothing to change there.
  - `eval.py` got `--tag <name>`: results go to `eval_results/<name>/`, so a second model does not skip questions as "already done" or overwrite Qwen's results. Not committed yet.
  - Plan once the name is known: download it on the laptop, set `model`/`model_key` in the laptop's config, restart `studychat`, then `--set exam --tag <name>` for 34840 and 62755 and the official 34840 MC through the `~/llm-eval` queue, with tok/s, VRAM, RAM headroom and fan noted.
