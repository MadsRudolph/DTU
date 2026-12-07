---
course: "62755"
course-name: "Power Electronics"
type: exam
date: 2026-12-07
tags: [PowerElectronics, exam]
aliases: [62755 exam 2026, Exam 7 Dec 2026]
---
# 62755 written exam, Mon 7-Dec-2026: paper and review

Back to [[00 Exam Hub - 62755]].

- **Paper:** [[Power Electronics Exam 7_12_26.pdf]] (in `Literature/`): 4 questions, 25 % each (indicative, assessed as a whole), 4 h, all aids, no internet.
- **My hand-in:** [[Exam 2026 - My answers.pdf]] (18 pages, MATLAB live script export; source `5. Semester/Power Electronics/Exam/practice/Exam_2026.mlx`).
- **Grade weighting:** written exam 60 %, reports 40 % (reports graded 10). The exam must be passed on its own.

## How the paper matched the prediction

Mads expected the teacher to reuse questions, and that held. Same wording as the **2025 paper** with new numbers:
1a, 1b, 2a–2e, 4a–4c. New: 1c (reverse recovery explained, no numbers), 1d (galvanic isolation), 1e (diode
exponential I–V, V_on/R_on), 3a (SCR on **and off**), 3b (boost regulator, Rashid style), 3c (**diode-clamped**
5-level gating). See [[Exam Pattern - what repeats 2022-2025]].

## Review, part by part (written 7-Dec after the exam)

| Q | Topic | My answer | Verdict |
|---|---|---|---|
| 1a | ideal vs practical switch | on/off state, switching, control | ✅ |
| 1b | protection: current, voltage, temperature | fuse, sensing, crowbar, di/dt L; RC snubber, freewheel diode, rating margin; heat sink chain | ✅ |
| 1c | reverse recovery vs switching frequency | t_rr = t_a + t_b, I_RR, Q_RR, SF, loss Q_RR·V_R·f_s, limits f_s | ✅ |
| 1d | galvanic isolation | "optocoupler or transformer" only | ⚠️ thin |
| 1e | diode I–V, V_on, R_on | I(0.8) = 1.84 µA, I(1.0) = 0.381 mA; R_on = 527 Ω, V_on = 0.80 V (last segment) | ⚠️ **no plot**, small table values unreadable |
| 2a | bridge, R = 23 Ω, V_m = 230 V | η 0.8106, FF 1.111, RF 0.4834, TUF 0.8106, PIV 230 V, CF 1.414, PF 1 | ✅ all correct |
| 2b | diode currents, waveforms | explanation + `pe_rectifier` plot | ✅ |
| 2c | capacitor filter, PF | plot + PF explanation; C = 150 mF assumed (unrealistically big) | ✅ (small point) |
| 2d | series inductor | plot with ωL = R assumed | ⚠️ no explanation sentence |
| 2e | three-phase bridge | conduction order, 120° each, PIV, plots | ✅ |
| 3a | SCR operation, turn-on **and off** | five turn-on methods only | ❌ basic operation and **turn-off** missing |
| 3b | boost: V_s 5, V_a 15, I_a 0.5, 20 kHz, 150 µH, 200 µF | k 0.667, ΔI 1.111 A, I₂ 2.056 A, ΔV_c 83.3 mV | ✅ all correct |
| 3c | diode-clamped 5-level, gating | `pe_multilevel` = **cascaded H-bridge** staircase | ❌ wrong topology, no gating table |
| 4a | square-wave inverter current | R, RL (feedback diodes), RLC cases | ✅ |
| 4b | three modulation techniques | SPWM, multiple-pulse, harmonic elimination 23.6°/33.3° | ✅ |
| 4c | half bridge, R = 50 Ω, V_s = 220 V | V_o1 99.03 V, P_o 242 W, I_p 2.2 A, I_Q,avg 1.1 A, V_BR 220 V, I_s 1.1 A, THD 48.3 %, DF 3.8 %, HF₃ 1/3, LOH 3 | ✅ all correct |

**Estimate (Claude, 7-Dec):** every calculation right, most explain parts solid; losses in 3a, 3c, the 1e plot and
1d. Roughly 70–85 % of the paper, so a clear pass, probably 7–10 on the exam and about 10 overall with the reports.
An estimate only, not knowing the marking scheme.

## What the missing parts should have said

**1d, galvanic isolation:** line-frequency transformer; high-frequency transformer in isolated DC-DC converters
(flyback, forward, push-pull, bridge); pulse transformer for gate drive; optocoupler; isolated gate-driver ICs
(capacitive or magnetic coupling); fibre optics; isolated sensing (Hall current sensors, isolation amplifiers).

**1e:** the table at 0, 0.2, 0.4, 0.6 V is about 0, 2.1×10⁻¹³, 4.3×10⁻¹¹, 8.9×10⁻⁹ A; plot I against V (linear axis,
plus a log axis to show the small values) with the straight line V_on + R_on·I through the last two points.

**3a, SCR:** PNPN, three junctions. Forward biased with J2 blocking; a gate pulse injects carriers and the two-transistor
model (α₁ + α₂ → 1) latches it on once the anode current exceeds the latching current; then the gate has no control.
**Turn-off:** only by making the anode current fall below the holding current I_H and keeping it reverse-biased for
longer than the turn-off time t_q: natural (line) commutation when the AC supply reverses, or forced commutation by
an external LC/auxiliary-thyristor circuit (or a GTO, which can be turned off from the gate).

**3c, diode-clamped 5-level (4 capacitors, E_s each):** S'ai is the complement of Sai; four switches on at a time.

| v_o | Sa1 | Sa2 | Sa3 | Sa4 | S'a1 | S'a2 | S'a3 | S'a4 |
|---|---|---|---|---|---|---|---|---|
| V₅ = 4E_s | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| V₄ = 3E_s | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 |
| V₃ = 2E_s | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 |
| V₂ = E_s | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| V₁ = 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |

Stepping V₁ → V₅ → V₁ over a period gives the 5-level staircase. The plotkit's `pe_multilevel` draws a cascaded
H-bridge, which is a different topology: check the figure before reaching for it.

## Lessons for later exams

- Read the verb list: "plot … and determine", "turn on **and off**". Each verb is a mark.
- A plot asked for is a plot: run it, even when the numbers are already done.
- Check the topology in the figure before using a tool built for a similar one (diode-clamped ≠ cascaded).
- Pick realistic assumed component values (µF–mF, not 0.15 F).
