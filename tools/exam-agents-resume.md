# Exam-prep agents, 29-Nov-2026: resume after a Herdr restart

Open one Herdr tab per agent in ~/DTU and run the line shown. The brief file holds each agent's checklist and log.

| Tab | Resume command | Brief |
|---|---|---|
| 62755 PE | `claude --resume 70f32c31-5244-420e-804b-85c01c278b56 --permission-mode auto` | Obsidian/Courses/62755 Power Electronics/Exam Prep/Agent brief.md |
| 34840 Acoustics | `claude --resume 1ea2169e-eabc-475d-a0ae-d8138aeabd32 --permission-mode auto` | Obsidian/Courses/34840 Fundamentals of Acoustics and Noise Control/Exam Prep/Agent brief.md |
| 34870 Oral | `claude --resume 1401cf49-0a17-4faa-91e0-013b07a009a5 --permission-mode auto` | Obsidian/Courses/34870 Electroacoustics/Exam Prep/Agent brief.md |
| 34870 Quiz | `claude --resume 24fe22f1-3510-4b9d-ba7b-4f25ce9bb5b8 --permission-mode auto` | Obsidian/Courses/34870 Electroacoustics/Project/Agent brief - Project Quiz 2.md |

Mirror to the laptop: `systemctl --user status dtu-mirror` (log ~/.local/state/dtu-mirror.log).
