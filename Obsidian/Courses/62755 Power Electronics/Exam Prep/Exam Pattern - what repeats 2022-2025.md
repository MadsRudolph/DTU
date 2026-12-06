---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
date: 2026-12-06
tags: [PowerElectronics, exam-prep, exam-pattern]
aliases: [What repeats, Exam pattern, Question bank 62755, Recurring questions, 2025 exam answers]
---

# Exam pattern: what repeats, 2022 → 2023 → 2025

Three papers: [[Sample Exam 2022 - Worked|2022]] · [[Sample Exam 2023 - Worked|2023]] · 2025 (`_Learn/Exam samples/62755 Exam 2025.pdf`, practice file `Exam/practice/Exam_2025.mlx`). The lecturer reuses questions word for word and changes the numbers. **2025 has 18 parts and 16 of them appeared before in some form; only 1c and 1d are new.** Expect 7-Dec-2026 to be built the same way.

## The question bank

✅ = appeared in that paper. The "Sheet / plot" column says where to go on the formula sheet.

| Block | Question | 2022 | 2023 | 2025 | Sheet page · plot |
|---|---|---|---|---|---|
| Switches | Ideal vs practical switch | 1a | 1a | 1a | explain ([[Sample Exam 2023 - Worked#1a) Ideal vs practical switch\|2023 answer]]) |
| | Protection: high I, V, T | 1b | 1b | 1b | explain ([[Sample Exam 2023 - Worked#1b) Protection against high current, high voltage, high temperature\|2023 answer]]) |
| | Si vs SiC | 1c | | | explain |
| | **Choosing a switch for a DC/DC converter** | | | **1c new** | explain (Topic 1) |
| | **Functions of the drive circuit** | | | **1d new** | explain (Topic 1) |
| | Pulse current rms / avg | | 1c | | Waveforms · `pe_pulse` |
| Diodes | Reverse recovery with SF: I_RR, Q_RR, plot, impact | 1e (text) | 1d (6 µs, 80 A/µs) | 1e (8 µs, 70 A/µs) | Power diodes · `pe_recovery` |
| | Diode V_on, R_on | 1d | | | Power diodes |
| Rectifiers | 1φ bridge, R load: η FF RF TUF PIV CF PF | 2a | 2a (230 V, 10 Ω) | 2a (100 V, 20 Ω) | Single-phase rectifier · `pe_rectifier` |
| | Plot diode currents, v_o, i_o | 2b | 2b | 2b | `pe_rectifier` |
| | Smoothing capacitor | | 2c | 2c **+ effect on PF** | Output filters · `pe_capfilter` |
| | **Inductor in series with the load** | 2e/2f | | **2d** | RL + E load (E = 0) · `pe_rectifier_rle` |
| | R-L-E: I_0, PIV | 2c/2d | | | RL + E load |
| | 3φ bridge: diode currents + v_o | | 2d | 2e | Three-phase rectifiers · `pe_rectifier3` |
| Choppers | Four-quadrant converter, machine per quadrant | 3h | 3a | 3a | explain |
| | Chopper R-L-E: I1 I2 ripple Ia Io Ri continuity | 3 | 3b (k 0.8, 50 kHz) | 3b (k 0.4, 5 kHz, 15 Ω) | DC chopper · `pe_chopper` |
| Inverters | Cascaded multilevel, explain + plot | 6a (5-level) | 3c (7-level) | 3c (5-level) | Multilevel · `pe_multilevel` |
| | Square-wave bridge: describe i_o (R, RL) | 4a | 4a | 4a (half bridge drawn) | explain · `pe_inverter` |
| | Three modulation techniques | 4b | 4b | 4b | explain ([[Sample Exam 2023 - Worked#4b) Modulation techniques to improve the power quality\|2023 answer]]) |
| | Square-wave numbers | 4c (R 5 Ω, 48 V) | 4c (RLC Fourier) | 4c (half bridge, R 5 Ω, **96 V**) | Square-wave inverter · `pe_inverter` |
| Thyristors | Basic operation, vs diode | 5a | 4d | 4d (**+ vs transistor**) | explain |
| | Controlled rectifier: DC levels + plot | 5e/5f (α 30°, 220 V, 10 Ω) | 3d (α 45°) | 3d (**α 30°, 220 V, 10 Ω = 2022**) | Controlled rectifier 1φ · `pe_converter` |

## What that means for the exam

1. **Write the explain answers once, now.** Ideal vs practical switch, protection, four-quadrant drive, square-wave i_o, three modulation techniques and thyristor vs diode have appeared in every paper. Have a ready bullet list per question (the 2023 worked note has them) and copy it in on the day.
2. **Every calculation is one formula-sheet page.** Learn the six pages by heart: Power diodes, Single-phase rectifier, DC chopper, Square-wave inverter, Controlled rectifier 1φ, Multilevel. Givens → tick → Copy ticked as MATLAB → Copy answer line.
3. **Every "plot" is one `pe_` line.** Tick the 📈 row on the same page.
4. **Read the figure, not the text.** 2025 Q4a/4c draws a **half bridge** (split dc link C1/C2): the square wave is ±V_s/2, so n_b = 1. In 2022 the text said half bridge but the figure was a full bridge. Write the assumption.
5. **Peak or rms:** Q2a always gives V_m (peak, see the figure label), while Q3d gives V_s = 220 V (rms, so V_m = 311 V).
6. **The usual add-on each year:** one new explain line is bolted onto a known question ("+ effect on PF", "+ vs transistor"). Keep the extras below ready.

## New 2025 explain questions and add-ons (short answers to adapt)

- **1c Choosing a switch for a DC/DC converter:**
  - voltage rating (V_DS/V_CE ≥ 1.5–2 × V_s, plus overshoot);
  - current rating (rms and peak of the switch current, I²t);
  - switching speed (t_on, t_off small compared with 1/f_s);
  - conduction loss (R_DS(on) or V_CE(sat));
  - switching loss (∝ f_s, Q_g, capacitances);
  - thermal resistance and junction temperature (heat sink);
  - safe operating area, dv/dt and di/dt ratings;
  - drive (voltage-driven MOSFET/IGBT, gate charge);
  - body diode / reverse recovery;
  - cost and size.
- **1d Functions of the drive circuit:**
  - amplify the control signal to the gate voltage/current the switch needs (fast charge and discharge of the gate for short switching times);
  - **isolate** the control side from the power side (optocoupler, pulse transformer, bootstrap/isolated supply for the high-side switch);
  - provide the correct turn-off bias (negative V_GE/V_GS against dv/dt turn-on);
  - insert dead time so the two switches of a leg never conduct together;
  - protect (desaturation / overcurrent detection, soft turn-off, undervoltage lockout).
- **2c Capacitor and the PF:**
  - the diodes conduct only in a short window near each peak, so the input current becomes tall narrow pulses;
  - high crest factor, rich in harmonics → low distortion factor → **the PF falls** (from 1 for the R load to roughly 0.5–0.7), even though the displacement stays ≈ 1.
  - Bigger C gives narrower pulses and a lower PF.
- **2d Inductor in series:**
  - v_o stays the full-wave rectified sine (with continuous current all diodes still commutate at the zeros);
  - i_o is smoothed toward its average I_dc = V_dc/R, with the ripple at 2f;
  - the larger L, the flatter i_o;
  - the input current tends to a square wave ±I_a.
- **4d + transistor:**
  - a transistor (BJT, MOSFET, IGBT) conducts only while it is driven and **can be turned off from its gate/base**;
  - a thyristor latches on after one gate pulse and turns off only when its current falls below I_H (line or forced commutation; the GTO is the exception);
  - a diode has no gate at all.

> [!success]- 2025 numbers, check only after your own try (MATLAB, 6-Dec-2026)
> - **1e:** t_a = 5.333 µs, t_b = 2.667 µs, **I_RR = 373.3 A**, **Q_RR = 1.493 mC** (`pe_recovery(8e-6, 70e6, 0.5)`).
> - **2a** (V_m = 100 V peak, R = 20 Ω):
>   - V_dc = 63.66 V, I_dc = 3.183 A;
>   - **η = 0.8106, FF = 1.111, RF = 0.4834, TUF = 0.8106, PIV = 100 V, CF = 1.414, PF = 1**.
>   - The ratios are the same as 2023; only PIV and the currents change.
> - **3b** (z = TR/L = 0.2):
>   - **I1 = 4.184 A, I2 = 4.887 A, ΔI = 0.703 A, ΔI_max (k = 0.5) = 0.733 A, I_a = 4.533 A, I_o = 4.538 A**;
>   - **R_i = V_s/(kI_a) = 121.3 Ω**. `pe_chopper` gives 121.1 Ω because it averages the exact exponential source current; either is fine.
>   - **Continuous:** x = E/V_s = 0.091 < x_c = 0.376 (I1 > 0).
> - **3d(ii)** (V_m = √2·220 = 311.1 V, α = 30°, R load):
>   - **V_dc = 184.8 V, V_rms = 216.8 V, I_dc = 18.48 A, I_rms = 21.68 A** (`pe_converter(sqrt(2)*220, 10, 30)`).
> - **4c** (half bridge, ±48 V):
>   - **V_o1 = 43.22 V, P_o = 460.8 W, I_p = 9.6 A, I_Q,avg = 4.8 A, V_BR = 96 V, I_s = 4.8 A**;
>   - **THD = 48.34 %, DF = 3.80 %, HF_3 = 33.3 %, LOH = 3rd** (DF_3 = 3.70 %).
>   - This is Rashid ex. 6.1 with V_s doubled: every voltage ×2, current ×2, power ×4, ratios unchanged.

Related: [[00 Exam Hub - 62755]] · [[Symbols - peak, rms, average and what Vs means]] · formula sheet `5. Semester/Power Electronics/Exam/formulas/power-formulas.html`
