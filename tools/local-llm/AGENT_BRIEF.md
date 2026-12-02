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

## Where it stands (30-Nov-2026 evening)

**The setup is llama.cpp + Bonsai 2.5 27B on the laptop only.** Mads's decisions on 30-Nov: only llama.cpp, no LM Studio (uninstalled on the laptop); no local AI on the Desktop. The README has the setup, the config table and where the files are.

| Test (full setup, thinking off) | Qwen 3.5 9B | Bonsai 2.5 27B |
|---|---|---|
| 34840 official MC /45 | 44 | 45 |
| 34840 made-up MC /58 | 58 | 58 |
| 34840 written problems /44 values | 33, 11/15 items | 41, 13/15 items at 16k; **43, 14/15** on the final setup |
| 62755 made-up MC /40 | 40 | 40 |
| 62755 written problems /56 values | 52, 10/12 items | 47, 11/12 items at 16k (2023 Q4c overflowed); **55, 11/12** on the final setup |
| 34870 made-up MC /40 | 40 | 40 |
| 34870 oral | read by hand: good, small slips | read by hand: main results right, one or two wrong details per long answer (near-field answer weakest) |

Bonsai's misses on the 34840 written problems change between runs (temperature 0.7): 2023 P3.2 and one value of 2024 P2.2 in the first run, 2022 P3.4 in the second. On 62755 the one miss is a value of 2023 Q4c.

## Open

- Thinking on (`medium`) was tried on two oral questions only: no gain. Not tried on the written problems.
- The exam rules on an offline AI model are unchecked (Mads's to confirm for 7-Dec and 11-Dec).
- The `-mtp` model variant (draft head, PrismML says 1.5–1.8× faster) is on the Desktop in `~/llm-eval/bonsai/models/`, untested; it is 0.24 GB larger.
- The laptop's old `~/llm-eval/evalrun*.sh` scripts call the LM Studio route and no longer work.
- The Desktop still has LM Studio installed (its app window is open), but nothing is loaded: on 30-Nov Mads found the Desktop slow, so Qwen was unloaded (it held 4.9 GB VRAM and ~7 GB RAM), the LM Studio server stopped and the Desktop's `studychat` service stopped and disabled. Run nothing AI-related on the Desktop.

## Machines and running

- **Laptop (exam machine, the only one that runs the model):** RTX 4060 8 GB, 23 GB RAM. Reach it with `ssh mads@omarchy`.
  - Service `studychat` (port 8791) starts llama-server (port 8080) itself.
  - Evals: `systemd-run --user`, serialized with `flock ~/llm-eval/gpu.lock`; `eval.py --tag <model>` keeps each model's results apart.
  - It is only on when Mads has it on. He shuts it down for school.
- **Desktop:** where the code is committed. 15 GB RAM, nearly full: a background waiter was killed for low memory on 30-Nov, so no heavy work and no long background commands there.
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
  - **The model is PrismML Bonsai 2.5 27B** (Mads linked Bonsai 2 27B, then chose its replacement 2.5). Qwen3.8-27B with ternary weights, 5.99 GB (`PTQ1_0`), Apache 2.0. It does not need Ollama: it is a GGUF, but `PTQ1_0`/`PQ2_0` only load in PrismML's llama.cpp fork (LM Studio's bundled llama.cpp cannot; the 7.67 GB `Q2_0` file runs on stock llama.cpp b11556+).
  - Laptop layout: `~/llm-eval/bonsai/` = `bin/llama-prism-b12232-f702476/` (release `…-bin-linux-cuda-13.3-x64.tar.gz`, works with the system CUDA 13.4), `models/Ternary-Bonsai-2.5-27B-PTQ1_0.gguf`, `start.sh` (llama-server on 127.0.0.1:8080, `-ngl 99 -c 16384 -np 1 --min-p 0`, alias `bonsai`), `studychat-bonsai.json` (second Study Chat server on port 8792), `evalrun.sh` → `eval.log`. Units started with `systemd-run --user`: `bonsai-server`, `studychat-bonsai`, `bonsai-eval` (gone after a reboot).
  - Server: new config keys `backend` (`"openai"` = any running OpenAI-compatible server at the `lmstudio` address, nothing loaded with `lms`), `reasoning_effort_think`, `extra_request`. Commit 189d787.
  - Bonsai settings used (model card, non-thinking): temperature 0.7, top_p 0.8, top_k 20, presence_penalty 1.5, `reasoning_effort: "none"`. Thinking would need `medium` and a large output limit, and 16k of context is then too little.
  - Measured on the laptop: **7.3–7.4 GB of the 8.2 GB VRAM** at 16k context, **31 tok/s**, RAM 5 GB used (18 GB available), GPU 62 °C under load. The prompt reached 14.4k of the 16k context on one question, so the context is tight.
  - The laptop downloads from Hugging Face at 0.8 MB/s on Wi-Fi; the Desktop does 85 MB/s. Download on the Desktop (`~/llm-eval/bonsai/models/`, also holds the `-mtp` variant, untested) and `rsync --append-verify` to the laptop, then compare `sha256sum` (one copy ended short without an error).
  - For the test, `qwen-laptop` was unloaded and the laptop's `studychat` service stopped (no VRAM for both). **Restore after the test:** `systemctl --user stop bonsai-eval studychat-bonsai bonsai-server; systemctl --user start studychat`.
  - Original plan: download it on the laptop, set `model`/`model_key` in the laptop's config, restart `studychat`, then `--set exam --tag <name>` for 34840 and 62755 and the official 34840 MC through the `~/llm-eval` queue, with tok/s, VRAM, RAM headroom and fan noted.
  - 17:30–18:14: Bonsai 2.5 on all three sets (table above). 18:31: the laptop's `studychat` service switched to `backend: llamacpp` (commit dd825a3), 32k context with `-ctk q4_0 -ctv q4_0` = 6.9 GB VRAM, 28.6 tok/s; it started llama-server by itself. Old config kept as `~/.config/studychat/config.lmstudio-qwen.json.bak`.
  - LM Studio uninstalled on the laptop at Mads's request (app, `~/.lmstudio`, configs, launcher, PATH line; `.bashrc` backup `~/.bashrc.bak-lmstudio`). The Qwen and Gemma 26B files and their mmproj files were moved to `~/llm-eval/models/` instead of deleted.
  - README, installer, `ask.m` and the chat page updated for llama.cpp (commit 96ad019).
  - 18:34–19:00: both written sets rerun on the final setup (tag `bonsai25-kv4`, log `~/llm-eval/bonsai/eval_kv4.log`): 34840 43/44, 62755 55/56, no truncated prompts. README table updated.
  - 22:07–23:05 (unit `bonsai-eval3`, log `~/llm-eval/bonsai/eval3.log`): made-up MC 40/40 (34870), 40/40 (62755), 58/58 (34840), 20–23 s per question. Fan 2800 RPM, GPU 61–66 °C, 54 W under load. Seven oral-style 34870 answers in `~/llm-eval/bonsai/oral_answers.md`, judged by hand (details in the README); thinking on for two of them (`oral_answers_think.md`): 77/83 s against 66/31 s, no better.
- 2-Dec-2026: Mads tried `??` in `Obsidian/Ask/` on the laptop. Two fixes in `server.py`: a MATLAB block under each Obsidian answer (the calculator steps, one statement per line; `%` comments no longer count as calculator steps), and the course in `Ask/` is guessed from the question (`guess_course`: each word votes with its share of knowledge cards per course) instead of always 34840; a thyristor question had been answered as acoustics. The `dtu-mirror` unit had been gone since a reboot, so commit f0c82be never reached the laptop; restarted it.
