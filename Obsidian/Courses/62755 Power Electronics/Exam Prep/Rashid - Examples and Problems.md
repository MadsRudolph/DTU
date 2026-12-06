---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
date: 2026-12-06
tags: [PowerElectronics, exam-prep, rashid, book-index]
aliases: [Rashid examples, Rashid problems, Book index 62755]
---

# Rashid 4th ed.: examples and problems, mapped to the exam

The lecturer teaches from Rashid, *Power Electronics: Devices, Circuits and Applications*, 4th ed., and the exam keeps borrowing its examples (usually with 50 Hz instead of 60 Hz and new numbers). This note is the map: which exam question came from which book example, every worked example per chapter with its printed answers and the formula-sheet page that solves it, the calculation problems at the chapter ends, and the review questions that look like our explain questions.

**Page numbers** are the *printed* book pages. In the PDF (`Literature/power-electronics-…_compress.pdf`) add one: PDF page = printed page + 1. Protection (heat sinks, snubbers, fuses) is **chapter 17** in this edition, not 16.

**Sheet page** = a page (topic title) of the offline formula sheet `5. Semester/Power Electronics/Exam/formulas/power-formulas.html`. **T01…T14** = toolkit templates in `5. Semester/Power Electronics/Exam/toolkit/`. ⭐ = same type as a past exam question. Explain codes (A1 … G2) point to [[Explain Answers - 62755]].

> [!tip] Read this first
> - The book uses **60 Hz** and **120 V / 208 V** supplies. The exam uses 50 Hz and 230 V. Everything with ω (Z, θ, ripple, I₀, overlap, critical L) changes; pure voltage ratios do not.
> - **Sheet issues found while checking (6-Dec):** (1) page *Waveforms, losses, heat sink*: `ton`/`toff` are labelled t_d + t_r and t_s + t_f, but the switching-loss rows need only the transition times **t_r and t_f** (Ex 4.2: typing t_d + t_r and t_s + t_f gives 396 W instead of 177 W); (2) page *Thyristor device and protection* has only the dv/dt formula with a series L_s (Eq. 9.15); Ex 9.4 (R load, no L) needs Eq. 9.21, dv/dt = 0.632·R·V_s/(C_s(R_s + R)²), and the snubber loss ½C_sV_s²f_s; (3) page *Power diodes*: the only t₁ row is the LC one, π√(LC); for an RLC circuit use t₁ = π/ω_r (Ex 2.7).
> - Where the sheet and the book disagree, the **Sheet vs book** section at the end says why. In short: the sheet is right in every case checked; the book has a handful of known slips (DF of the square wave, boost/buck-boost critical L, overlap angle, centre-tap TUF, C-filter average). If an exam question is copied from such an example, write the formula you use so the grader can follow.

## Past exam question → book source

| Exam part | Topic | Book source | Page |
|---|---|---|---|
| 2022 1a, 2023 1a, 2025 1a | Ideal vs practical switch | §1.6 ideal vs practical device characteristics, switch specifications | p. 39–43 |
| 2022 1b, 2023 1b, 2025 1b | Protection against high I, V, T | Ch. 17: cooling and heat sinks (p. 932–936), snubbers (p. 943), fuses; Ex 4.4 (case temperature), Ex 4.5 (snubber), Ex 17.6 (fuse) | p. 203–206, 932–961 |
| 2022 1c | Si vs SiC | SiC diodes p. 70–71, SiC transistors p. 160/169, review Q 4.54–4.55 | p. 70, 231 |
| 2025 1c, 1d | Choosing a switch, drive-circuit functions | Ch. 4 gate/base drive and isolation of gate drives (p. 213–223), switch specifications §1.6 | p. 42, 213–223 |
| 2022 1d | Diode V_on, R_on from the Shockley equation | Ex 2.1 (saturation current from the diode equation); Problems 2.4, 2.5 (n and I_S from two points) | p. 65 |
| 2022 1e, 2023 1d, 2025 1e | Reverse recovery I_RR, Q_RR (with softness factor) | **Ex 2.2** (t_rr = 3 µs, di/dt = 30 A/µs, t_b ≈ 0); reverse recovery characteristics §2.4 (SF); **Problem 2.1** (t_rr 5 µs, 80 A/µs, SF 0.5) | p. 65–67 |
| 2023 1c | rms/avg of a pulse current | **Ex 3.10** (diode current waveform), Ex 9.2 (average on-state current, half-sine); **Problems 1.1–1.6** (pulse rms/avg) | p. 135, 499, 57 |
| 2022 2a, 2023 2a, 2025 2a | 1φ rectifier, R load: η FF RF TUF PIV CF PF | **Ex 3.1** (same list of parameters; book does the centre-tap version, exam the bridge); Problem 3.7, 3.17 | p. 108 |
| 2022 2b, 2023 2b, 2025 2b | Diode currents, v_o, i_o plots | Fig. 3.3 / Ex 3.1 waveforms | p. 107 |
| 2022 2c, 2d | Bridge R-L-E: I₀ at ωt = 0, PIV | **Ex 3.3, same R = 2.5 Ω, L = 6.5 mH, E = 10 V** (book 120 V 60 Hz → exam 230 V 50 Hz); Problem 3.13 | p. 113 |
| 2022 2e | Highly inductive load: HF, PF | **Ex 3.4** | p. 117 |
| 2022 2f | Load inductance, back-emf, source inductance | Ex 3.16 (line inductance), §3.4, review Q 3.19–3.21 | p. 150 |
| 2023 2c, 2025 2c | Smoothing capacitor (+ PF) | **Ex 3.12** (C filter for 5 % ripple); Problem 3.15 | p. 137 |
| 2025 2d | Inductor in series with the load | **Ex 3.11** (L for 5 % ripple current), Ex 3.2 (Fourier of v_o), Ex 3.4 | p. 136 |
| 2023 2d, 2025 2e | 3φ bridge: diode currents + v_o | **Ex 3.7**, Ex 3.9 (diode ratings) | p. 125, 134 |
| 2022 3a | Chopper principle | §5.3 principle of step-down operation, review Q 5.1–5.2 | p. 236 |
| 2022 3b–f, 2023 3b, 2025 3b | Chopper R-L-E: I₁ I₂ ripple I_a I_o R_i | **Ex 5.2** (220 V, 5 Ω, 7.5 mH, 1 kHz, k = 0.5); **Problem 5.2** has E = 20 V like the exams | p. 244, 304 |
| 2022 3g | Critical L for continuous current | Ex 5.2 (h) | p. 245 |
| 2022 3h, 2023 3a, 2025 3a | Four-quadrant converter, machine per quadrant | converter classification (quadrants), review Q 5.12–5.14 | p. 252–255 |
| 2022 4a, 2023 4a, 2025 4a | Square-wave bridge, describe i_o | §6.3–6.4, Fig. 6.2/6.3, Ex 6.3 (g) | p. 310–316 |
| 2022 4b, 2023 4b, 2025 4b | Three modulation techniques | multiple-pulse PWM (p. 330), sinusoidal PWM (p. 333), harmonic reduction; review Q 6.8, 6.9, 6.24 | p. 328–364 |
| 2022 4c (R 5 Ω, 48 V), 2025 4c (half bridge, 96 V) | Square-wave numbers | **Ex 6.1 / 6.2** (48 V, R = 2.4 Ω); **Problems 6.1 / 6.2 use R = 5 Ω** | p. 312, 315 |
| 2023 4c | Full bridge RLC Fourier | **Ex 6.3** (R 10 Ω, L 31.5 mH, C 112 µF, 60 Hz, 220 V); Problems 6.3–6.5 | p. 316 |
| 2022 6a, 2023 3c, 2025 3c | Cascaded multilevel | cascaded multilevel inverter, Ex 8.1 | p. 453–455 |
| 2022 6b | Diode-clamped gating sequence | diode-clamped multilevel inverter (switching table) | p. 444–449 |
| 2022 5a, 2023 4d, 2025 4d | Thyristor basics, vs diode, vs transistor | thyristor characteristics (p. 468), two-transistor model (p. 471), turn-on (p. 473) | p. 468–473 |
| 2022 5b, 5c | Turn-on mechanisms; SCR, TRIAC, DIAC, GTO | thyristor turn-on (p. 473), thyristor types (ch. 9) | p. 473– |
| 2022 5d | Thyristor protection circuit | di/dt protection (p. 503), dv/dt protection (p. 504), Ex 9.4 (snubber) | p. 503–505 |
| 2022 5e/5f, 2023 3d, 2025 3d | Controlled rectifier, R load (α 30°/45°, 220 V, 10 Ω) | **none as a worked example** for the 1φ full converter with R; closest **Problem 10.11** (= 10.3 for the full converter), Problems 10.1–10.3 (half-wave R), Ex 10.4 (3φ, R load) | p. 570–572 |
| 2022 6c | Full converter, ripple-free I_a, transformer 2:1 | **Ex 10.1** (120 V 60 Hz, α = π/3); Problem 10.10 | p. 530 |

**Pattern:** every calculation in 2022–2025 sits on one of Ex 2.2, 3.1, 3.3, 3.4, 3.7, 3.11, 3.12, 5.2, 6.1/6.2, 6.3, 10.1, or a Problem built on them. Those are the examples to know cold.

---

## Ch. 1 Introduction

### Examples

Chapter 1 has no numbered worked examples in this edition.

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 1.1 ⭐ | Fig. 1.10a pulse, $I_P = 100$ A, $T_0 = 8.3$ ms, $T = 16.67$ ms → $I_{RMS}$, $I_{AVG}$ | Waveforms, losses, heat sink · `pe_pulse` (2023 Q1c type) |
| 1.2 ⭐, 1.3, 1.4 | Fig. 1.10b–d pulses, 100 A, k = 50/80/40 %, $T = 16.67$ / 1 ms → rms, avg | Waveforms |
| 1.5 | Ramp on a pedestal $I_a = 80$ A → $I_b = 100$ A, k = 40 %, 1 ms → rms, avg | Waveforms (ramp on a pedestal) |
| 1.6 | $I_P = 150$ A, $I_{RMS} = 75$ A, $T_0 = 1.5$ ms → duty cycle, period | Waveforms (inverse) |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 1.2, 1.4, 1.5, 1.8 | Thyristor types, conduction conditions, turn-off, thyristor vs TRIAC | 57 | F1 / F3 |
| 1.6, 1.7, 1.13 | Line vs forced commutation; turn-off time | 57 | F6 |
| 1.9–1.12, 1.21–1.26 | Gating characteristics (GTO, MTO, ETO, IGCT, BJT, MOSFET, IGBT, MCT, SIT) | 57 | A6 |
| 1.22 | Thyristor vs transistor gating | 57 | F1 |
| 1.27 | BJT vs IGBT | 57 | A7 |
| 1.33 | SiC vs Si | 57 | A5 |
| 1.34 | Device choice per application | 57 | A3 |

---

## Ch. 2 Power Diodes and Switched RLC Circuits

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 2.1 | Saturation current | 65 | $V_D = 1.2$ V at $I_D = 300$ A, $n = 2$, $V_T = 25.7$ mV | $I_S = 2.177\cdot10^{-8}$ A | Power diodes and diode circuits (Shockley) · T02 |
| 2.2 | Reverse recovery current | 67 | $t_{rr} = 3$ µs, $di/dt = 30$ A/µs (book takes $t_b \approx 0$) | $Q_{RR} = 135$ µC, $I_{RR} = 90$ A | Power diodes (type **SF = 0**; with an SF given, use it) · T02, `pe_recovery` |
| 2.3 | Voltage-sharing resistors | 75 | $V_D = 5$ kV, $I_{S1} = 30$ mA, $I_{S2} = 35$ mA, (a) $R = 100$ kΩ, (b) equal sharing, $R_1 = 100$ kΩ | $V_{D1} = 2750$ V, $V_{D2} = 2250$ V; $R_2 = 125$ kΩ | Power diodes (series diodes) |
| 2.4 | RC circuit: peak current, energy | 79 | $R = 44$ Ω, $C = 0.1$ µF, $V_{c0} = 220$ V, $t = 2$ µs | $I_p = 5$ A, $W = 2.42$ mJ, $v_c(2\,µs) = 139.64$ V | Power diodes (RC, type $V_s = 0$) |
| 2.5 | RL circuit: steady state, energy | 81 | $V_s = 220$ V, $R = 4$ Ω, $L = 5$ mH, $t = 1$ ms | $I = 55$ A, $W = 7.563$ (book says mJ, it is **J**), $di/dt = 44$ A/ms, $i(1\,ms) = 30.287$ A | Power diodes (RL) |
| 2.6 | LC circuit, capacitor reversal | 83 | $V_c(0) = -220$ V, $C = 20$ µF, $L = 80$ µH, no source | $I_p = 110$ A, $t_1 = 125.66$ µs, $v_c = +220$ V | Power diodes (LC, $V_s = 0$, $V_{c0} = -220$) |
| 2.7 | RLC circuit current | 86 | $V_s = 220$ V, $L = 2$ mH, $C = 0.05$ µF, $R = 160$ Ω | $\alpha = 40\,000$, $\omega_0 = 10^5$, $\omega_r = 91\,652$ rad/s, $i = 1.2\sin(91\,652t)e^{-40\,000t}$ A, $t_1 = \pi/\omega_r = 34.27$ µs | Power diodes (RLC rows give α, ω₀, ω_r; $A_2 = V_s/(\omega_r L)$ and $t_1 = \pi/\omega_r$ by hand) |
| 2.8 | Freewheeling diode, stored energy | 91 | $R = 0$, $V_s = 220$ V, $L = 220$ µH, switch on $t_1 = 100$ µs | $I_0 = 100$ A, $W = 1.1$ J | partly: Power diodes ($di/dt = V_s/L$, then $I_0 = V_s t_1/L$ by hand) |
| 2.9 | Energy recovery with feedback diode | 95 | $L_m = 250$ µH, $N_1 = 10$, $N_2 = 100$, $V_s = 220$ V, $t_1 = 50$ µs | $v_D = 2420$ V, $I_0 = 44$ A, $I_0' = 4.4$ A, $t_2 = 500$ µs, $W = 242$ mJ | — (by hand) |

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 2.1 ⭐ | $t_{rr} = 5$ µs, $di/dt = 80$ A/µs, SF = 0.5 → $Q_{RR}$, $I_{RR}$ | Power diodes · `pe_recovery` (this is the 2023/2025 exam question) |
| 2.2 ⭐ | $Q_{RR} = 10\,000$ µC, $I_{RR} = 4000$ A, SF = 0.5 → $t_{rr}$, $di/dt$ (inverse) | Power diodes |
| 2.3 ⭐ | $t_{rr} = 5$ µs, SF = 0.5 → plot $Q_{RR}$, $I_{RR}$ vs $di/dt$ 100 A/µs … 1 kA/µs | Power diodes · T02 |
| 2.4 ⭐ | $V_D = 1.0$ V @ 50 A, 1.5 V @ 600 A, 25 °C → $n$, $I_S$ | Power diodes (two-point: $n = \Delta V/(V_T\ln(I_2/I_1))$ by hand, then Shockley for $I_S$) — 2022 Q1d type |
| 2.5 ⭐ | 1.2 V @ 100 A, 1.6 V @ 1500 A → $n$, $I_S$ | same |
| 2.6, 2.7 | Series diodes, equal sharing at 2000 / 2200 V, $R_1 = 100$ kΩ, leakage read from Fig. P2.6 → $R_2$ | Power diodes (series) |
| 2.8–2.11 | Parallel diodes / current-sharing resistors from Fig. P2.6 | — (graph reading) |
| 2.12 | Series, $R = 10$ kΩ, 5 kV, $I_{S1} = 25$ mA, $I_{S2} = 40$ mA → $V_{D1}$, $V_{D2}$ | Power diodes (series) |
| 2.13 | Series, $R = 50$ kΩ, 10 kV, $V_{D1} = 5225$ V → leakage currents | Power diodes (series, inverse) |
| 2.14–2.21 ⭐ | Capacitor/diode current waveforms (half-sine pulses, $I_p = 500$/300/150 A, 250/500 Hz) → avg, rms, peak; inverse given $I_{rms}$ or $I_{avg}$ | Waveforms, losses, heat sink · T01, `pe_pulse` (2023 Q1c type) |
| 2.22 | RC: $V_s = 220$ V, $R = 4.7$ Ω, $C = 10$ µF → $I_p$, $W$, $v_c(2\,µs)$ | Power diodes (RC) |
| 2.23 | RC discharge, $R = 22$ Ω, $C = 10$ µF, $V_{c0} = 220$ V → $v_c(t)$, energy | Power diodes (RC) |
| 2.24, 2.25 | RL: 110 V/4.7 Ω/4.5 mH; 220 V/4.7 Ω/6.5 mH → $I_{ss}$, $W$, $di/dt$ | Power diodes (RL) |
| 2.26–2.28 | RL with initial current; general $i(t)$ and initial $di/dt$ sketches | — (by hand) |
| 2.29 | LC: $V_s = 110$ V, $C = 10$ µF, $L = 50$ µH → $I_p$, $t_1$, $V_c$ | Power diodes (LC) |
| 2.30–2.33 | RLC (repeat Ex 2.7 with other L, C, R; $V_{c0} = 50$ V case) | Power diodes (RLC) + $t_1 = \pi/\omega_r$ by hand |
| 2.34 | Freewheeling: 110 V, 1 mH, $t_1 = 100$ µs → waveform, energy | by hand |
| 2.35–2.38 | Energy-recovery transformer (repeat Ex 2.9) | — |
| 2.39 | Capacitor commutation circuit, expressions | — |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 2.1 | Types of power diodes | 97 | B2 |
| 2.3–2.5 | Reverse recovery time, reverse recovery current, softness factor | 97 | B1 |
| 2.6, 2.7, 2.9, 2.10 | Recovery types; conditions to start; cause and effect of $t_{rr}$ | 97 | B1 |
| 2.11 | Why fast-recovery diodes for high-speed switching | 97 | B1/B2 |
| 2.13, 2.14 | pn vs Schottky; Schottky limits | 97 | B2 |
| 2.17, 2.18 | Problems + fixes for series / parallel diodes | 97 | A10 |
| 2.25 | Freewheeling diode and its purpose | 97 | B3 |
| 2.26, 2.27 | Trapped energy in an inductor and how a diode recovers it | 97 | B3 |

---

## Ch. 3 Diode rectifiers (p. 96–157)

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 3.1 ⭐ | Full-wave (centre-tap) rectifier, R load | 108 | R load, symbolic V_m | η 81 %, FF 1.11, RF 48.2 %, TUF 81.06 % (sic), PIV 2V_m, CF √2, PF 1.0 (sic) | Single-phase rectifier, R load · T03 |
| 3.2 | Fourier series of v_o, RL load | 109 | full-wave, RL | v_o = 2V_m/π − 4V_m/(3π) cos 2ωt − …; 2nd harmonic dominant | (Fourier) · T03 |
| 3.3 ⭐ | Bridge, RL + E load | 113 | Vs 120 V 60 Hz, R 2.5 Ω, L 6.5 mH, E 10 V | Z 3.5 Ω, θ 44.43°, **I₀ 32.8 A**, I_D(av) 19.61 A, I_D(rms) 28.5 A, I_o(rms) 40.3 A, PF 0.84 | Single-phase bridge, RL + E load (I₀) · T03 (integrals) |
| 3.4 ⭐ | Input PF, highly inductive load | 117 | ripple-free I_a, ratio 1 | I_s1 = 0.90 I_a, **HF 48.43 %**, DF 1, **PF 0.90** | Single-phase bridge, RL + E load (I_s1, HF, PF) |
| 3.5 | Three-phase star (q = 3), R load | 120 | Idc 30 A at Vdc 140 V | η 96.77 %, FF 1.0165, RF 18.24 %, TUF 0.6643, PF 0.6844, PIV √3 V_m, I_m 36.27 A | Three-phase and multiphase rectifiers (q-phase star) |
| 3.6 | Fourier of a q-phase rectifier | 121 | q 6, V_m 170 V, 60 Hz | 6th harmonic 6.56 V rms at 360 Hz | Three-phase and multiphase (V_dc only); V₆ by hand |
| 3.7 ⭐ | Three-phase bridge, R load | 125 | Idc 60 A at Vdc 280.7 V, 60 Hz | η 99.83 %, FF 1.0008, RF 4 %, TUF 0.9542, V_m 169.7 V, PIV 293.9 V, I_m 62.83 A | Three-phase and multiphase rectifiers · T04 |
| 3.8 | Three-phase bridge, RL + E | 128 | V_ab 208 V 60 Hz, R 2.5 Ω, L 1.5 mH, E 10 V | Z 2.56 Ω, θ 12.74°, I₀ 105.77 A, I_D(av) 36.09 A, I_D(rms) 62.53 A, I_o(rms) 108.31 A, PF 0.92 | T04 (not on the sheet) |
| 3.9 ⭐ | Diode ratings, 3φ bridge, ripple-free | 134 | Idc 60 A, V_ph 120 V 60 Hz | I_D(av) 20 A, I_D(rms) 34.64 A, PIV 294 V | Three-phase and multiphase rectifiers |
| 3.10 ⭐ | Diode avg/rms from waveform | 135 | half-sine I_m 450 A for 100 µs + rect I_a 150 A for 150 µs, f 250 Hz | I_rms 58.09 A (50.31 + 29.05 in quadrature), I_avg 12.79 A (7.16 + 5.63) | Waveforms, losses, heat sink · T01 |
| 3.11 ⭐ | Series L to limit ripple current | 136 | 120 V 60 Hz, R 500 Ω, I_ac < 5 % I_dc | **L = 6.22 H** | Single-phase bridge, RL + E load (x_r, type x_r = 0.05·√2, see below) |
| 3.12 ⭐ | C filter for RF < 5 % | 137 | 120 V 60 Hz, R 500 Ω | **C_e = 175 µF**, V_o(av) 153.54 V (sic) | Rectifier output filters (C filter; RF definition differs, see below) · T05 |
| 3.13 | LC output filter for RF 10 % | 140 | R 40 Ω, L 10 mH, 60 Hz | C_e 326 µF, L_e 30.83 mH | Rectifier output filters (LC) · T05 |
| 3.14 | LC input filter, 1 % input harmonics | 143 | 60 Hz, ripple-free I_a | L_iC_i = 9.349e-6, f_r 52.05 Hz, L_i 9.349 mH for C_i 1000 µF | — (by hand) |
| 3.15 | Critical L of the LC-filter rectifier (Table 3.6) | 146 | 220 V 60 Hz, (a) Vdc 100 V at 10 A; (b) 15 A, L_e 6.5 mH | (a) α 36.87°, L_cr 11.59 mH, I_rms 12.58 A; (b) Vdc 104.06 V, α 37.84°, β 217.85°, I_rms 20.68 A | — (Table 3.6 in the book) |
| 3.16 ⭐ | Line (commutating) inductance, 3φ bridge | 150 | 208 V 60 Hz, Idc 60 A, L_c 0.5 mH | Vdc 281.14 V, **V_x 10.8 V (3.85 %)**, 270.38 V | Three-phase and multiphase rectifiers (V_x) |
| 3.17 | Diode recovery time vs output | 150 | t_rr 50 µs, 120 V, (a) 2 kHz (b) 60 Hz | (a) −10.3 V (9.51 % of Vdc), (b) small | — (by hand: V_rr = (V_m/π)(1 − cos ω t_rr)·…) |

### Problems (calculations), p. 154–157

| No. | Givens → asked | Sheet page |
|---|---|---|
| 3.1 / 3.2 | 1φ bridge R 15 Ω, V_m 180 V, 60 Hz → Vdc; then with L_c 0.5 mH | Single-phase rectifier · Controlled rectifier 1φ (V_x = 4fL_cI) |
| 3.3 / 3.4 | 6-phase star, R 15 Ω, V_m 180 V → Vdc; with L_c | Three-phase and multiphase (q = 6) |
| 3.5 / 3.6 ⭐ | 3φ bridge R 40 Ω, 280 V 60 Hz Y-Y → Vdc; with L_c 0.5 mH | Three-phase and multiphase |
| 3.7 ⭐ | 1φ bridge Vdc 300 V into 15 Ω → diode and transformer ratings | Single-phase rectifier, R load |
| 3.8 | 3φ bridge 750 V at 6000 A ripple-free → ratings | Three-phase and multiphase |
| 3.9 ⭐ | 1φ bridge RL, V_m 170 V, R 10 Ω → L for 4 % harmonic current | Single-phase bridge, RL + E (x_r, rms vs peak!) |
| 3.10 | 3φ star RL, V_m 170 V, R 10 Ω → L for 2 % | by hand (6th harmonic) |
| 3.11 / 3.12 | Battery charger half-wave, E 10/12 V, Idc 10/5 A, 120 V 2:1 → δ, R, P_R, time, η, PIV | — (T03, by hand) |
| 3.13 ⭐ | 1φ bridge L 4.5 mH, R 4 Ω, E 20 V, 120 V 60 Hz → I₀, I_D(av), I_D(rms), I_o(rms) | Single-phase bridge, RL + E · T03 |
| 3.14 | 3φ bridge L 2.5 mH, R 5 Ω, E 20 V, 208 V → I₀ etc. | T04 |
| 3.15 ⭐ | 1φ bridge 220 V 60 Hz, R 300 Ω → C for RF < 3 %, Vdc | Rectifier output filters · T05 |
| 3.16 | Same for the half-wave rectifier | Rectifier output filters (half-wave: V_m/(fRC)) |
| 3.17 ⭐ | Half-wave R load, V_m 100 V → η FF RF TUF PIV CF PF | by hand (half-wave notes on the 1φ page) |
| 3.19 | LC-filter rectifier 120 V 60 Hz, Vdc 48 V at 20 A → L_e, α, I_rms | — (Table 3.6) |
| 3.21 | LC filter on a 6-phase star, R 20 Ω, L 7.5 mH → L_e, C_e for RF 3 % | Rectifier output filters (adapt the harmonic) |
| 3.22 | 3φ RL, V_m 170 V, R 200 Ω → L for 2 % ripple | by hand |
| 3.23 / 3.24 ⭐ / 3.25–3.30 | Ripple-free I_a: draw currents, Fourier of the input current, PF and HF (half-wave + Dm, centre-tap, star, bridge, Y/Δ) | Single-phase bridge RL + E (HF, PF) · Three-phase rectifiers |
| 3.31 / 3.32 | 12-phase star: η FF RF TUF PIV I_m; dominant harmonic | Three-phase and multiphase (q = 12) |

### Review questions (explain style), p. 154

| No. | Question | Code |
|---|---|---|
| 3.4–3.11 | Performance parameters, FF, RF, η, TUF, DF, PF, HF: what they mean | C6 |
| 3.12–3.13 | Vdc and output frequency of the 1φ full-wave rectifier | C1 |
| 3.14, 3.16 | Advantages of three-phase (bridge) rectifiers | C4 |
| 3.17 | Purposes of filters | C2 |
| 3.19 | Effect of source inductance on the output | C5 |
| 3.20 | Effect of load inductance | C3, C5 |
| 3.21–3.22 | Commutation of diodes, commutation angle | C5 |

---

## Ch. 4 Power Transistors

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 4.1 | BJT saturation parameters | 185 | β 8–40, $R_C = 11$ Ω, $V_{CC} = 200$ V, $V_B = 10$ V, $V_{CE(sat)} = 1$ V, $V_{BE(sat)} = 1.5$ V, ODF 5 | $I_{CS} = 18.1$ A, $R_B = 0.7514$ Ω, $\beta_{forced} = 1.6$, $P_T = 35.07$ W | — |
| 4.2 ⭐ | Switching loss of a transistor | 188 | $V_{CC} = 250$ V, $I_{CS} = 100$ A, $V_{CE(sat)} = 2$ V, $t_d = 0.5$, $t_r = 1$, $t_s = 5$, $t_f = 3$ µs, 10 kHz, k = 0.5, $I_{CEO} = 3$ mA | $P_{on} = 42.33$ W, $P_n = 97$ W, $P_{off} = 10 + 125 = 135$ W, $P_0 = 0.315$ W, $P_T = 274.65$ W | Waveforms, losses, heat sink (switching loss R-load with **$t_r$, $t_f$ only**; conduction loss) · T12 |
| 4.3 | Base drive loss | 191 | as 4.2, $V_{BE(sat)} = 3$ V, $I_B = 8$ A | $P_B = 13.92$ W | — (by hand) |
| 4.4 ⭐ | Case temperature / max power | 203 | $T_J = 150$ °C, $T_A = 25$ °C, $R_{JC} = 0.4$, $R_{CS} = 0.1$, $R_{SA} = 0.5$ °C/W | $P_T = 125$ W, $T_C = 100$ °C | Waveforms, losses, heat sink · T12 |
| 4.5 | Snubber for dv/dt and di/dt (BJT chopper) | 206 | $V_s = 220$ V, $I_L = 100$ A, 10 kHz, $t_r = 3$ µs, $t_f = 1.2$ µs | $L_s = 6.6$ µH, $C_s = 0.55$ µF, $R_s = 6.93$ Ω (crit.), 60.6 Ω ($T/3$), 22 Ω (10 %), $P_s = 133.1$ W | Thyristor device and protection ($L_s = V_s/(di/dt)$ with $di/dt = I_L/t_r$); rest by hand |
| 4.6 | Current sharing, parallel MOSFETs | 207 | $I_T = 20$ A, $V_{DS1} = 2.5$ V, $V_{DS2} = 3$ V, (a) 0.3/0.2 Ω, (b) 0.5/0.5 Ω | (a) 9 A / 11 A (10 %), (b) 10.5 / 9.5 A (5 %, from Eq. 4.60) | — |
| 4.7 | Clamping (Baker) circuit | 220 | $V_{CC} = 100$ V, $R_C = 1.5$ Ω, $V_{d1} = 2.1$, $V_{d2} = 0.9$, $V_{BE} = 0.7$, $V_B = 15$ V, $R_B = 2.5$ Ω, β = 13.6 | $I_C = 66.37$ A unclamped, $V_{CE} = 1.9$ V, $I_C = 65.46$ A clamped | — |

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 4.1–4.6 | MOSFET $I_D$, $R_{DS}$, $g_m$ from $K_n$, $V_T$ | — |
| 4.7, 4.8 | BJT saturation, ODF, forced β, $P_T$ | — |
| 4.9 ⭐, 4.12 | Switching/conduction loss breakdown (repeat Ex 4.2 at 220 V / other times) | Waveforms, losses, heat sink · T12 |
| 4.10 ⭐, 4.14 ⭐ | Heat sink $R_{SA}$ from $T_j$, $T_A$, $R_{JC}$, $R_{CS}$ and the loss above | Waveforms, losses, heat sink · T12 (A9) |
| 4.11 | Base drive loss | — |
| 4.13 ⭐ | MOSFET switch: 40 V, 25 A, $R_{DS} = 28$ mΩ, times in ns, 20 kHz, k = 0.6 → loss breakdown | Waveforms, losses, heat sink |
| 4.15 | Parallel BJTs with emitter resistors | — |
| 4.16, 4.17 | Snubber design $L_s$, $C_s$, $R_s$, $P_s$ (400 V 125 A 20 kHz; 40 V 50 A 50 kHz) | Thyristor protection ($L_s$) + by hand (A8) |
| 4.18, 4.19 | Base-drive circuit, clamping | — |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 4.17, 4.18, 4.36, 4.37 | Turn-on and turn-off times (BJT, MOSFET) | 230–231 | A1 |
| 4.19–4.22 | FBSOA, RBSOA, reverse bias at turn-off, second breakdown | 230 | A2 / A4 |
| 4.23, 4.33, 4.44, 4.45 | Pros/cons of BJTs, MOSFETs, IGBTs; MOSFET vs BJT | 230–231 | A7 |
| 4.34 | Why MOSFETs need no negative gate voltage at turn-off | 231 | A4 |
| 4.46–4.51 | Problems of parallel/series BJTs, MOSFETs, IGBTs | 231 | A10 |
| 4.52, 4.53 | Purpose of shunt and series snubbers | 231 | A8 |
| 4.54, 4.55 | Advantages and limits of SiC transistors | 231 | A5 |

---

## Ch. 5 DC–DC converters (p. 234–305)

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 5.1 ⭐ | Step-down converter, R load | 238 | Vs 220 V, R 10 Ω, v_ch 2 V, f 1 kHz, k 0.5 | V_a 109 V, V_o 154.15 V, η 99.09 %, R_i 20.18 Ω, RF_o 100 %, V₁ 98.13 V | DC chopper (type V_s − v_ch = 218 V for V_a, V_o, V₁) · T06 |
| 5.2 ⭐⭐ | Chopper, RL load | 244 | Vs 220 V, R 5 Ω, L 7.5 mH, f 1 kHz, k 0.5, E 0 | **I₁ 18.37 A, I₂ 25.63 A, ΔI 7.26 A** (approx 7.33), I_a 22 A, I_o 22.1 A, I_s 11 A, R_i 20 Ω, I_R 15.63 A, (h) L_crit 0.096 mH | DC chopper · T06 · `pe_chopper` |
| 5.3 | L to limit ripple to 10 % | 245 | R 0.25 Ω, Vs 550 V, E 0, I_a 200 A, f 250 Hz | L = 27.5 mH (exact 27.19 mH) | DC chopper (ΔI_max) |
| 5.4 | Step-up converter, R-E load | 250 | Vs 10 V, f 1 kHz, R 5 Ω, L 6.5 mH, E 0, k 0.5 | I₁ 3.64 A, I₂ 4.4 A | DC chopper (step-up I₁ᵤ, I₂ᵤ) |
| 5.5 | Buck regulator LC | 260 | Vs 12 V, Va 5 V, R 500 Ω, ΔV_c 20 mV, f 25 kHz, ΔI 0.8 A | k 0.4167, L 145.83 µH, C 200 µF, L_c 5.83 mH, C_c 0.4 µF | Buck regulator · T07 |
| 5.6 | Boost regulator | 264 | Vs 5 V, Va 15 V, I_a 0.5 A, f 25 kHz, L 150 µH, C 220 µF | k 0.6667, ΔI 0.89 A, I₂ 1.945 A, ΔV_c 60.61 mV, L_c 133 µH (sic), C_c 0.44 µF | Boost regulator · T07 |
| 5.7 | Buck–boost regulator | 268 | Vs 12 V, k 0.25, f 25 kHz, L 150 µH, C 220 µF, I_a 1.25 A | V_a −4 V, ΔV_c 56.8 mV, ΔI 0.8 A, I_p 2.067 A, L_c 450 µH (sic), C_c 1.56 µF | Buck-boost regulator · T07 |
| 5.8 | Ćuk regulator | 275 | Vs 12 V, k 0.25, 25 kHz, L₁ 180 µH, C₁ 200 µF, L₂ 150 µH, C₂ 220 µF, I_a 1.25 A | V_a −4 V, I_s 0.42 A, ΔI₁ 0.67 A, ΔI₂ 0.8 A, I_p 2.405 A | — (by hand) |
| 5.9 | Input-filter harmonic current | 293 | I_a 100 A, L_e 0.3 mH, C_e 4500 µF, 350 Hz, k 0.5 | I₁h 45.02 A, filtered 5.98 A | — |
| 5.10 | Buck design (PSpice) | 294 | Vs 110 V, Va 60 V, I_a 20 A, 20 kHz, ripples 2.5/5/10 % | k 0.5455, I_s 10.91 A, C_e 8.33 µF, … | Buck regulator (partly) |

### Problems (calculations), p. 303–305

| No. | Givens → asked | Sheet page |
|---|---|---|
| 5.1 ⭐ | R 15 Ω, Vs 240 V, v_ch 1.75 V, 15 kHz, k 0.9 → V_a, V_o, η, R_i, V₁ | DC chopper |
| 5.2 ⭐⭐ | **Vs 220 V, R 5 Ω, L 15.5 mH, f 5 kHz, k 0.5 (book misprints "R = 0.5"), E 20 V** → I₁, I₂, ΔI_max, I_a, I_o, R_i, I_R | DC chopper · `pe_chopper` (this is the exam's 3b) |
| 5.3 ⭐ | R 0.75 Ω, Vs 240 V, E 12 V, I_a 180 A, 220 Hz → L for 5 % ripple | DC chopper |
| 5.4 | Step-up into a battery: Vs 150 V → E 250 V, 30 kW → k, R_eq, I_s | DC chopper (step-up) |
| 5.6 / 5.7 | R 0.5 Ω, L 10 mH, Vs 550 V, E 140 V, 250 Hz → I₁, I₂, ΔI, I_a for k = 0.1…0.9; worst ripple | DC chopper · T06 (loop over k) |
| 5.8 | Step-up R 7.5 Ω, L 6.5 mH, E 5 V, k 0.5 → I₁, I₂, ΔI | DC chopper (step-up) |
| 5.9 | Buck Vs 15 V, Va 6.5 V, I_a 0.5 A, ΔV_c 10 mV, 20 kHz, ΔI 0.25 A → k, L, C, L_c, C_c | Buck regulator |
| 5.10 | Boost Vs 9 V, Va 15 V, I_a 0.8 A, 20 kHz, L 300 µH, C 440 µF → k, ΔI, I₂, ΔV_c, L_c, C_c | Boost regulator |
| 5.11 | Buck–boost Vs 12 V, k 0.6, 25 kHz, L 250 µH, C 220 µF, I_a 1.2 A → V_a, ΔV_c, ΔI, I_p, L_c, C_c | Buck-boost regulator |
| 5.12 / 5.13 | Ćuk Vs 15 V, k 0.45 … | — |
| 5.14 | Buck Vs 110 V, Va 80 V, I_a 15 A, 10 kHz → L_e, L, C_e | Buck regulator |
| 5.16 | Gain with r_L, r_C (buck/boost/buck–boost), k 0.6, R 180 Ω | — |
| 5.22 | Second-quadrant converter Vs 10 V, 2 kHz, R 2.5 Ω, L 4.5 mH, E 5 V, k 0.5 → I₁, I₂, ΔI | DC chopper (step-up I₁ᵤ, I₂ᵤ) |

### Review questions (explain style), p. 303

| No. | Question | Code |
|---|---|---|
| 5.1–5.2 | Dc chopper and step-down principle | D1 |
| 5.3 | Step-up principle | D4 |
| 5.4–5.6 | PWM vs frequency-modulation control | D6 |
| 5.7–5.8 | Effect of load L and chopping frequency on the ripple | D1, D3 |
| 5.12–5.14 | First/second, third/fourth quadrant, four-quadrant converter | **D2** |
| 5.16–5.21 | Switching regulators: buck, boost, buck–boost, Ćuk pros/cons | D5 |
| 5.22 | Duty cycle for maximum ripple (k = 0.5) | D3 |
| 5.24 | Discontinuous mode | D3 |

---

## Ch. 6 DC–AC converters (inverters) (p. 306–384)

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 6.1 ⭐⭐ | Half-bridge, R load | 312 | Vs 48 V, R 2.4 Ω | V₀₁ 21.6 V, P_o 240 W, I_p 10 A, I_Q 5 A, V_BR 48 V, I_s 5 A, THD 48.34 %, DF 5.382 % (sic), HF₃ 33.33 %, DF₃ 3.704 %, LOH 3rd | Single-phase square-wave inverter (n_b = 1) · T08 · `pe_inverter` |
| 6.2 ⭐⭐ | Full bridge, R load | 315 | Vs 48 V, R 2.4 Ω | V₀₁ 43.2 V, P_o 960 W, I_p 20 A, I_Q 10 A, V_BR 48 V, I_s 20 A, THD 48.43 %, DF 5.333 % (sic), DF₃ 3.704 % | Single-phase square-wave inverter (n_b = 2) |
| 6.3 ⭐⭐ | Full bridge, RLC load | 316 | Vs 220 V, 60 Hz, R 10 Ω, L 31.5 mH, C 112 µF | I_m1 18.1 A, **I₀₁ 12.8 A**, THD_i 18.59 %, I_o 13.02 A, P_o 1695 W, P₀₁ 1638.4 W, I_s 7.7 A, I_Q(rms) 9.2 A, I_p 18.41 (21.14 by plot), θ 53.73° | Single-phase square-wave inverter (harmonic table) · T08 |
| 6.4 | Three-phase 180° inverter, Y RL load | 326 | Vs 220 V, 60 Hz, R 5 Ω, L 23 mH | V_L 179.63 V, V_p 103.7 V, V_L1 171.53 V, V_p1 99.03 V, THD 31.08 %, DF 1.211 % (sic), DF₅ 0.8 %, I_L 9.91 A, P_o 1473 W, I_Q(av) 2.23 A, I_Q(rms) 5.72 A (sic) | Three-phase inverter · T09 |
| 6.5 | Uniform PWM, 5 pulses | 344 | Vs 220 V, p 5, δ 30° | V_o 200.8 V; at +10 % Vs δ = 24.75°; with δ_max 35° V_s,min 203.64 V | PWM, SVPWM, harmonic elimination (multiple-pulse) |
| 6.6 | Bipolar notches for 5, 7, 11, 13 | 363 | — | 4 notches, α = 10.55°, 16.09°, 30.91°, 32.87° | — (fsolve) |
| 6.7 | Two notches (3rd, 5th) + C filter | 373 | as Ex 6.3 | α₁ 23.62°, α₂ 33.3°; C_e 47.3 µF | PWM page (notch B_n check) |
| 6.8 | PSpice PWM | 375 | — | — | — |

### Problems (calculations), p. 380–384

| No. | Givens → asked | Sheet page |
|---|---|---|
| 6.1 ⭐⭐ | **Half bridge, R = 5 Ω, Vs 220 V** → V₁, P_o, I_Q avg/rms/peak, V_BR, THD, DF, HF/DF of LOH | Single-phase square-wave inverter (n_b = 1) |
| 6.2 ⭐⭐ | Same, full bridge | Single-phase square-wave inverter (n_b = 2) |
| 6.3 ⭐ | Full bridge RLC: R 6.5 Ω, L 10 mH, C 26 µF, 400 Hz, 220 V → Fourier i_o, I₁, THD_i, I_s, transistor currents | Square-wave inverter (harmonic table) · T08 |
| 6.4 / 6.5 ⭐ | Same at 60 Hz: R 5 Ω, L 25 mH, C 10 µF; R 6.5 Ω, L 20 mH, C 10 µF | as above |
| 6.6–6.9 | 3φ inverter, Y/Δ R 6.5 Ω, 400 Hz, 220 V → Fourier of phase/line voltages and currents | Three-phase inverter |
| 6.10 | 3φ inverter RLC per phase R 4 Ω, L 10 mH, C 25 µF, 60 Hz → transistor currents | Three-phase inverter (harmonic table) |
| 6.11 | Single-pulse PWM: pulse width for V₁ = 0.7 V_s | PWM page (single-pulse) |
| 6.20 | Uniform PWM, 6 pulses: width for V_o = 0.7 V_s | PWM page (multiple-pulse) |
| 6.21 | Displacement-angle control: delay for V₁ = 0.9 V_s | PWM page (single-pulse, δ = 180° − 2·delay) |
| 6.26–6.29 | Notch angles to kill chosen harmonics | — (fsolve; T09) |
| 6.31 | SVM: modulating vector, M 0.6 | PWM page (SVPWM) |
| 6.37 | Boost inverter, k 0.8 → G_dc, G_ac | — |
| 6.38 / 6.39 | Notched full bridge + tuned LC / C filter | — |
| 6.12–6.19, 6.22–6.25, 6.30, 6.32–6.36 | Plot DF, fundamental, THD against M (various PWM), SVM patterns | T09 (MATLAB plots) |

### Review questions (explain style), p. 380

| No. | Question | Code |
|---|---|---|
| 6.2, 6.6 | Inverter principle, purpose of the feedback diodes | E1 |
| 6.4 | Half bridge vs full bridge | E5 |
| 6.7 | Three-phase arrangements | E6 |
| 6.8, 6.9, 6.24 | Voltage control in the inverter, sinusoidal PWM, harmonic reduction techniques | **E2** |
| 6.14–6.22 | Space vector modulation | E7 |
| 6.28 | Voltage-source vs current-source inverters | — |

---

## Ch. 8 Multilevel Inverters

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 8.1 | Switching angles to eliminate harmonics (cascaded) | 455 | $m = 6$ (5 H-bridges), kill 5th, 7th, 11th, 13th, fundamental at 80 % of max ($M = 0.8$) | α = 6.57°, 18.94°, 27.18°, 45.15°, 62.24°; $B_1 = 5.093\,V_{dc}$, THD 5.975 %, DF 0.08 % | PWM, SVPWM, harmonic elimination / Multilevel (harmonic-elimination calculator) · T10 |

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 8.1, 8.4 | Diode-clamped / flying-capacitor, $m = 5$ → Fourier series + THD of the phase voltage | Multilevel · T10 |
| 8.2, 8.3 | Diode-clamped $m = 7$ / $m = 5$, $V_{dc} = 5$ kV, $i_o = 50\sin(\theta - \pi/3)$ → device ratings, node and capacitor currents | Multilevel ($E_m$, diode blocking voltages) |
| 8.5 ⭐ | Flying-capacitor $m = 11$, 10 kV → number of capacitors, voltage ratings | Multilevel |
| 8.6 ⭐ | Compare diodes and capacitors for diode-clamped, flying-capacitor, cascaded at $m = 9$ | Multilevel (counts) — E4 |
| 8.7, 8.8 | Cascaded $m = 5$, 2 kV, given $i_o$ → H-bridge ratings, average current of each SDCS | Multilevel |
| 8.9, 8.10 ⭐ | Cascaded $m = 5$: Fourier series, THD, angles to kill 5th/7th/(11th/13th) at $M = 0.6$ | Multilevel / harmonic elimination · T10 (E3) |
| 8.11–8.14 | Switch-state tables for $m = 7$, 9 | — (by hand) |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 8.1–8.4 | What a multilevel converter is, basic concept, features, types | 465 | E3 / E4 |
| 8.5–8.8 | Diode-clamped: what, pros, cons | 465 | E4 |
| 8.9–8.11 | Flying-capacitor: what, pros, cons | 465 | E4 |
| 8.12–8.14 | Cascaded: what, pros, cons | 465 | E3 |
| 8.16 | Capacitor voltage unbalancing | 465 | E4 |

---

## Ch. 9 Thyristors

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 9.1 | Critical dv/dt | 475 | $C_{J2} = 20$ pF, $i_{J2} = 16$ mA | $dv/dt = i/C = 800$ V/µs | — (one line by hand) |
| 9.2 | Average on-state current | 499 | Trapezoid pulse 1000 A, 5 µs ramps, $T = 20$ ms (50 Hz) | $I_T = 999.5$ A | Waveforms (≈ rectangular; exact area by hand) |
| 9.3 | Series thyristors, voltage sharing | 502 | $n_s = 10$, 15 kV, $\Delta I_D = 10$ mA, $\Delta Q = 150$ µC, $R = 56$ kΩ, $C_1 = 0.5$ µF | $V_{DS(max)} = 2004$ V, DRF 25.15 %, $V_{DT(max)} = 1770$ V, DRF 15.25 % | — |
| 9.4 | Snubber for a thyristor (R load) | 505 | $V_s = 200$ V, $R = 5$ Ω, $L = 0$, $f_s = 2$ kHz, $dv/dt = 100$ V/µs, $I_{TD} = 100$ A | $R_s = 2$ Ω, $C_s = 0.129$ µF, $P_s = 5.2$ W | Thyristor device and protection (only $R_s$; see Sheet vs book) |
| 9.5 | UJT trigger circuit | 518 | $V_s = 30$ V, η = 0.51, $I_p = 10$ µA, $V_v = 3.5$ V, $I_v = 10$ mA, 60 Hz, $t_g = 50$ µs | $V_p = 15.8$ V, $R = 46.7$ kΩ (limits 2.65 k–1.42 MΩ), $R_{B1} = 100$ Ω, $R_{B2} = 654$ Ω | — |
| 9.6 | PUT trigger circuit | 520 | $V_s = 30$ V, $I_G = 1$ mA, 60 Hz, $t_g = 50$ µs, $V_{Rk} = 10$ V | $R_k = 100$ Ω, $R = 82.2$ kΩ, $R_G = 20$ kΩ, $R_1 = 60$ kΩ, $R_2 = 30$ kΩ | — |

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 9.1, 9.2, 9.3, 9.9 | Junction capacitance / critical dv/dt ($i = C\,dv/dt$), with a parallel $C_s$ | — (by hand) |
| 9.4, 9.5 | Snubber: 200 V, $R = 10$ Ω, $L = 50$ µH, ζ = 0.7, discharge 5 A → $R_s$, $C_s$, max dv/dt (dc and ac) | Thyristor device and protection (partly) |
| 9.6 ⭐, 9.10 | Average on-state current of a pulse train (60 Hz / 1 kHz) | Waveforms · T01 |
| 9.7, 9.11 | Series string sharing resistors/capacitors, derating | — |
| 9.8 | Parallel thyristors, series resistors for 7.5 % sharing | — |
| 9.12 | Repeat Ex 9.4: 250 V/µs, $I_{TD} = 200$ A, $R = 10$ Ω, 240 V, 1 kHz | Thyristor protection ($R_s$) + Eq. 9.21 by hand |
| 9.13–9.15 | UJT / PUT / RC trigger circuits | — (F8 explain) |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 9.1–9.6 | v-i characteristic, off/on state, latching and holding current, two-transistor model | 524 | F1 |
| 9.7, 9.8 | Ways of turning a thyristor on; turn-on time | 524 | F2 |
| 9.9–9.12 | Purpose and method of di/dt and dv/dt protection | 524 | F4 (A8) |
| 9.13, 9.17 | Turn-off time, turn-off characteristic | 524 | F6 |
| 9.14–9.16, 9.18 | Thyristor types, SCR, SCR vs TRIAC, GTO pros/cons | 524 | F3 |
| 9.26, 9.27 | Snubber network and its design | 524 | A8 / F4 |
| 9.28–9.31 | Series/parallel thyristors, sharing, derating | 524 | A10 |
| 9.32–9.37 | UJT, PUT | 524–525 | F8 |

---

## Ch. 10 Controlled rectifiers (p. 526–575)

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 10.1 ⭐⭐ | 1φ full converter, ripple-free I_a | 530 | 120 V 60 Hz, ratio 1, α = π/3 | HF 48.34 %, DF = cos α; at 60°: **Vdc 54.02 V, V_n 0.5, V_rms 120 V, HF 48.34 %, DF 0.5, PF 0.45** | Controlled rectifier, single-phase · T11 · `pe_converter` |
| 10.2 ⭐ | 1φ full converter, RL + E | 534 | Vs 120 V 60 Hz, R 0.5 Ω, L 6.5 mH, E 10 V, α 60° | θ 78.47°, **I_Lo 49.34 A**, I_A 44.05 A, I_R 63.71 A, I_rms 90.1 A, I_dc 88.1 A, **α_c 73.23°** | Controlled rectifier 1φ (I_Lo, α_c) · T11 (I_A, I_R) |
| 10.3 | 1φ dual converter | 537 | 120 V 60 Hz, R 10 Ω, L_r 40 mH, α₁ 60°, α₂ 120° | I_r(max) 11.25 A, I_p 16.97 A, converter-1 peak 28.22 A | — (by hand) |
| 10.4 ⭐ | 3φ full converter, R load | 540 | 208 V 60 Hz Y, R 10 Ω, Vdc = 50 % of max | α 60°, Vdm 280.9 V, Vdc 140.45 V, I_dc 14.05 A, V_rms 159.29 V, I_rms 15.93 A, I_A 4.68 A, I_R 9.2 A, η 77.8 %, TUF 0.421, PF 0.542 | Controlled rectifier, three-phase (V_dc, V_rms); η, TUF, PF by hand |
| 10.5 | 3φ full converter, ripple-free | 541 | α = π/3 | HF 31.08 %, DF 0.5, PF 0.477 | Controlled rectifier, three-phase |
| 10.6 | 3φ full converter, RL + E | 543 | 208 V 60 Hz, R 2.5 Ω, L 1.5 mH, E 10 V, α π/3 | I_L1 20.49 A, I_A 17.42 A, I_R 31.32 A, I_rms 54.25 A, I_dc 52.26 A | T11 (not on the sheet) |
| 10.7 | Series 1φ full converters | 557 | Np/Ns = 2, α₁ 0, α₂ π/2, V_m 162 V | Vdc 103.13 V, V_rms 162 V, HF 48.35 %, DF 0.7071 | — |
| 10.8 | Thyristor ratings, 3φ full converter | 560 | 230 V 60 Hz, I_a 150 A, α π/3 | Vdc 155.3 V, I_A 50 A, I_R 86.6 A, I_PT 150 A, PIV 325.27 V | Controlled rectifier, three-phase |
| 10.9 | Output C filter, 1φ full converter | 560 | 120 V 60 Hz, α π/3, E 10 V, L 20 mH, R 10 Ω | Vdc 54.02 V, I_dc 4.40 A, I₂ 5.07 A, C 793 µF | — |
| 10.10 ⭐ | Overlap angle, 3φ full converter | 567 | 230 V 60 Hz, I_dc 150 A, L_c 0.1 mH, α 10/30/60° | μ = 4.66°, 1.94°, 1.14° (book method, see below) | Controlled rectifier, three-phase (overlap) |
| 10.11 | Minimum gate pulse width | 567 | I_H 0.5 A, t_d 1.5 µs, 120 V 60 Hz, L 10 mH, R 10 Ω, α 30° | di/dt 8485 A/s, t₁ 58.93 µs, **t_G 60.43 µs** | — (by hand) |

### Problems (calculations), p. 570–575

| No. | Givens → asked | Sheet page |
|---|---|---|
| 10.1 / 10.2 ⭐ | **1φ half-wave converter, R load** (120 V 60 Hz, R 10 Ω α π/2; R 5 Ω α π/3) → η, FF, RF, TUF, PIV | Controlled rectifier 1φ (R load; half-wave = half of the full-converter integrals) |
| 10.3 ⭐ | Half-wave, R 10 Ω, Vdc = 50 % of max → α, I_rms, I_dc, I_A, I_R, PF | as above |
| 10.4 | Half-wave + Dm, R 5 Ω, L 5 mH, E 20 V → Fourier, lowest harmonic current | — |
| 10.5 / 10.7 | 1φ semiconverter, ripple-free I_a → HF, DF, PF (α π/2, 2π/3) | Controlled rectifier 1φ (DF_s, PF_s) |
| 10.6 | Semiconverter RL + E (L 6.5 mH, R 2.5 Ω, E 10 V, α 60°) → I_Lo, I_L1, I_A, I_R, α_c | T11 |
| 10.8 | 10.3 for the semiconverter | Controlled rectifier 1φ |
| 10.10 ⭐⭐ | **1φ full converter, ripple-free I_a, α = π/6** → HF, DF, PF (= 2022 6c) | Controlled rectifier 1φ |
| 10.11 ⭐⭐ | **1φ full converter, R load 10 Ω, 120 V, Vdc = 50 % of max** → α, I_rms, I_dc, I_A, I_R, PF (= 2022 5f / 2023 3d / 2025 3d type) | Controlled rectifier 1φ (R load) · `pe_converter` |
| 10.12 | Full converter R 5 Ω, L 10 mH, E 20 V → lowest harmonic current | — |
| 10.13 | Dual converter 120 V, I_dc 20 A, L_r 10 mH, α 45°/135° | — |
| 10.14–10.17 | Series semi/full converters | — |
| 10.18–10.21 | 3φ half-wave converter (R load, Dm, RL + E) | by hand |
| 10.22–10.26 | 3φ semiconverter | — |
| 10.27 / 10.28 ⭐ | 3φ full converter: ripple-free (α 2π/3) → HF, DF, PF; R load 5 Ω at 25 % of max | Controlled rectifier, three-phase |
| 10.30 | 3φ dual converter | — |
| 10.31–10.33 | 1φ semi, 1φ full (L 4.5 mH, R 2.5 Ω, E 10 V, α 30°), 3φ full with RL | Controlled rectifier 1φ (I_Lo) · T11 |
| 10.34–10.40 | Symmetric/extinction-angle and PWM control | — |
| 10.41 ⭐ | Overlap, 3φ semiconverter, 220 V, I_dc 150 A, L_c 0.5 mH, α π/6, π/3 | Controlled rectifier, three-phase (overlap) |
| 10.42 / 10.43 | Minimum gate pulse width, 3φ full converter | — |

### Review questions (explain style), p. 570

| No. | Question | Code |
|---|---|---|
| 10.1 | Natural or line commutation | F6 |
| 10.2–10.4, 10.7, 10.22 | Controlled rectifier, delay-angle (phase) control, how the output is varied | **F5** |
| 10.5, 10.6 | Full converter, dual converter | F7 |
| 10.12, 10.13 | Inversion and rectification mode | F5, F7 |
| 10.16, 10.17 | How GTOs and phase-control thyristors are turned on and off | F3, F1 |
| 10.18 | Forced commutation | F6 |
| 10.24–10.25 | Commutation angle and voltage drop vs delay angle | C5 |
| 10.26 | Does the input PF depend on the load PF? | F5 |

---

## Ch. 11 AC Voltage Controllers

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 11.1 ⭐ | 1φ full-wave, R load | 582 | $V_s = 120$ V, 60 Hz, $R = 10$ Ω, α = 90° | $V_o = 84.85$ V, PF 0.707, $I_A = 2.7$ A, $I_R = 6$ A | AC voltage controller · T14 |
| 11.2 | 1φ full-wave, RL load | 587 | 120 V, 60 Hz, $R = 2.5$ Ω, $L = 6.5$ mH, α = 90° | θ = 44.43°, β = 220.35°, δ = 130.35°, $V_o = 68.09$ V (**book error, 90.39 V**), $I_R = 15.07$ A, $I_o = 21.3$ A, $I_A = 8.23$ A, PF 0.444 | AC voltage controller (θ, β, δ, $V_o$) · T14 for the currents |
| 11.3 | 3φ full-wave, Y R load | 591 | $V_L = 208$ V ($V_s = 120$ V phase), $R = 10$ Ω, α = 60° | $V_o = 100.9$ V, $I_a = 10.09$ A, PF 0.84 | AC voltage controller (3φ star) |
| 11.4 | 3φ delta-connected controller | 595 | $V_L = 208$ V, $R = 10$ Ω, α = 120° | $V_o = 92$ V, $I_{ab} = 9.2$ A, $I_a = 13.01$ A, PF 0.442, $I_R = 6.5$ A | AC voltage controller (delta; sheet gives only the bound $\sqrt3 I_{ab}$ for $I_a$) |
| 11.5 | 1φ connection (tap) changer | 600 | 240 V primary, $V_1 = V_2 = 120$ V, $R = 10$ Ω, $V_o = 180$ V | α = 98°, $I_{R1} = 10.9$ A, $I_{R3} = 6.5$ A, PF 0.8098 | — |
| 11.6 | 1φ cycloconverter | 603 | 120 V, 60 Hz → 20 Hz, $R = 5$ Ω, $L = 40$ mH, $\alpha_p = 120°$ | $V_o = 53$ V, $I_o = 7.48$ A, $I_R = 3.74$ A, PF 0.311 | AC voltage controller (R-load $V_o$ formula), rest by hand |
| 11.7 | Cycloconverter, cosine reference | 607 | as 11.6 | $V_o = 2V_s/\pi = 76.39$ V, $I_o = 10.77$ A, $I_R = 5.39$ A, PF 0.449, $\alpha_c = 98.59°$ | — |
| 11.8 ⭐ | Device ratings, 1φ full-wave | 612 | 230 V, 60 Hz, $P_{o,max} = 10$ kW | $R = 5.29$ Ω, $I_{RM} = 30.75$ A, $I_{AM} = 19.57$ A, $I_p = 61.5$ A, $V_p = 325.3$ V | AC voltage controller (α = 0) |
| 11.9 | Harmonics, RL load, output C | 613 | 120 V, 60 Hz; uses $R = 2.5$ Ω, $L = 6.5$ mH, α = 90° (the statement says 5 Ω/10 mH: book inconsistency) | 3rd harmonic max at α = 90°, $I_3 = 5.63$ A, $C = 1245.94$ µF for 10 % | — (Fourier by hand / T14) |
| 11.10 | PSpice of 11.2 | 616 | — | plots, THD | — |

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 11.1 ⭐, 11.2 ⭐ | On-off control: 110 V/15 Ω/40 on 60 off; 120 V/5 Ω/150 on 50 off → $V_o$, PF, thyristor avg/rms | AC voltage controller (on-off) |
| 11.3 | On-off, 220 V, 3 Ω, $P_o = 5$ kW → duty cycle, PF | AC voltage controller (on-off, inverse) |
| 11.4–11.6 | Half-wave (thyristor + diode) controller, R load | — (half-wave formula not on sheet) |
| 11.7 ⭐ | Full-wave, 150 V, 5 Ω, α = 60° → $V_o$, PF, $I_A$, $I_R$ | AC voltage controller |
| 11.8 ⭐ | Full-wave, 120 V, 1.2 Ω, $P_o = 7.5$ kW → α, $V_o$, PF, $I_A$, $I_R$ | AC voltage controller (solve α) |
| 11.10 ⭐ | Full-wave RL, 120 V, 60 Hz, $L = 5$ mH, $R = 5$ Ω, α = 60° → δ, $V_o$, $I_R$, $I_o$, $I_A$, PF | AC voltage controller + T14 |
| 11.12–11.17, 11.20 | 3φ uni/bidirectional and delta controllers, 208 V | AC voltage controller (3φ star / delta) |
| 11.21 | Connection changer | — |
| 11.22–11.26 | Cycloconverter 120 V, 2.5 Ω, 40 mH, 20 Hz | AC voltage controller ($V_o$) + by hand |
| 11.28 ⭐, 11.29 | Device ratings at max power (220 V 7.5 kW; 2400 V 150 kW 3φ) | AC voltage controller (α = 0) |
| 11.30 | 3rd harmonic current and filter C, 208 V, 5 Ω, 6.5 mH | — |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 11.1 | Pros/cons of phase-angle control | 622 | G1 |
| 11.2, 11.3, 11.22 | Effect of load inductance, extinction angle, gate requirements with RL | 622 | G1 |
| 11.4, 11.9, 11.17 | Full-wave controllers, delay-angle range, pros/cons | 622 | G1 |
| 11.6, 11.10 | Matrix converter | 622 | G2 |
| 11.15, 11.16, 11.18 | Cycloconverter: what, pros/cons, principle | 622 | G2 |

---

## Ch. 17 Protections of Devices and Circuits

### Examples

| Ex | Title | p. | Givens | Book answers | Sheet page / toolkit |
|---|---|---|---|---|---|
| 17.1 | Instantaneous junction temperature | 936 | $P_1 = 800$, $P_3 = 1200$, $P_5 = 600$ W pulses; $Z(1\,ms) = 0.035$, $Z(0.5\,ms) = 0.025$ °C/W | ΔT_J: 28, 8, 50, 20, 41, 26 °C | — (superposition by hand) |
| 17.2 | Thermal equivalent circuit (TO-220) | 942 | foil 0.3 mm, 1 cm², λ = 1.1 W/mK; heat sink 25 K/W, 2 g Al | $C_{th,KK} = 1.9$ J/K, $R_{th,foil} = 2.7$ K/W | — |
| 17.3 | Optimum RC snubber for recovery | 947 | $I_R = 20$ A, $L = 50$ µH, $V_s = 220$ V, $V_p = 1.5V_s$ | $d_o = 0.75$, $\delta_o = 0.4$, $C = 0.735$ µF, $R = 6.6$ Ω, dv/dt 31.9 V/µs, $v(0) = 132$ V | — (curves Fig. 17.19) |
| 17.4 | Peak voltage and dv/dt of an RC snubber | 948 | $C = 0.75$ µF, $R = 6.6$ Ω, $L = 50$ µH, $V_s = 220$ V | δ = 0.404, $V_p = 299.3$ V, initial dv/dt 29 V/µs, max 31.2 V/µs | Power diodes (RLC rows: α, ω₀, ω_r) + by hand |
| 17.5 | Supply-side switching transient | 953 | $V_s = 120$ V, 60 Hz, $L_m = 2$ mH, θ = 180°, $V_p = 300$ V | $V_c = 0$, $I_0 = 225$ A, $C = 1125.3$ µF | — |
| 17.6 | Fuse for a thyristor | 961 | 240 V, 60 Hz, $L = 0.07$ mH, thyristor $I^2t = 300$ kA²s, $i^2\sqrt t = 4650$ kA²√s, $I_{TSM} = 10$ kA; fuse 8500 A, 280 kA²s, $t_c = 8$ ms | $I_{sc} = 9094$ A; thyristor $i^2t$ at 8 ms = 416 kA²s > fuse 280 → protected | — (A2) |
| 17.7 | PSpice fault current | 961 | 208 V, $R = 1.5$ Ω, $L = 5$ mH | $I_0 = -22.28$ A, $I_p = 132.1$ A | — |

### Problems (calculations)

| No. | Givens → asked | Sheet page |
|---|---|---|
| 17.1–17.3 | Junction temperature rise from power pulses | — |
| 17.4–17.8 | RC snubber design ($I_R$, L, $V_s$, peak, dv/dt, δ) | partly Power diodes (RLC) |
| 17.9, 17.10 | Supply- and load-side transients | — |
| 17.11 | Selenium cells per line | — |
| 17.12–17.15 | Fault current, fuse $i^2t$, melting/clearing time | — |

### Review questions (explain-style)

| No. | Question | p. | Explain code |
|---|---|---|---|
| 17.1–17.3 | Heat sink, electrical analogue, mounting | 967 | A9 / A2 |
| 17.6, 17.7 | Water and oil cooling pros/cons | 967 | A9 |
| 17.13–17.17 | Polarized/non-polarized snubbers, recovery transients, RC snubber design | 968 | A8 |
| 17.24–17.28 | Fuse melting/arcing/clearing time, prospective fault current, fuse selection | 968 | A2 |
| 17.29 | Crowbar | 968 | A2 |

---

## Sheet vs book

Every example below was run through the formula sheet's own engine (`E.propagate` from `src/engine.js` on the topic, node, headless) with the book's givens, and compared with the printed answers. Tolerance ~1 % or the book's rounding. **Cause** says why when they differ: *book* (slip in Rashid), *assumption* (60 Hz, rms vs peak, a different definition, ideal vs non-ideal), or *SHEET BUG*.

### Chapters 3, 5, 6, 10

| Ex | Sheet page | Givens fed | Sheet result | Book | ✅/❌ | Cause |
|---|---|---|---|---|---|---|
| 3.1 | Single-phase rectifier | Vm 1, R 1 | η 0.8106, FF 1.1107, RF 0.4834, CF 1.414, PIVct 2Vm, **TUFct 0.5732** | η 81 %, FF 1.11, RF 48.2 %, **TUF 81.06 %**, PF 1.0 | ✅ η FF RF CF PIV; ❌ TUF | **Book.** The book's VA = √2·0.707·0.5 V_m²/R uses √2 where it needs 2 (two half windings). Correct centre-tap TUF is 0.5732 (older editions print that); with the correct VA its PF would be 0.707, not 1. For the **bridge** the sheet's TUF 0.8106 and PF 1 are right, and that is what the exams ask |
| 3.3 | Single-phase bridge, RL + E | Vs 120, f 60, R 2.5, L 6.5 m, E 10 | Z 3.501, θ 44.43°, **I₀ 32.80 A** | 3.5 Ω, 44.43°, 32.8 A | ✅ | I_D(av), I_D(rms), PF need the integral: T03 |
| 3.4 | Single-phase bridge, RL + E | Ia 1 | HF 0.4834, PF 0.9003 | 48.43 %, 0.90 | ✅ | |
| 3.5 | Three-phase and multiphase | Vm 1, q 3 | Vdc 0.827, Vrms 0.8407 → η 96.77 %, FF 1.0166, RF 18.27 % | 96.77 %, 1.0165, 18.24 % | ✅ | rounding |
| 3.6 | Three-phase and multiphase | Vm 170, q 6 | Vdcq 162.34 V (= 0.9549 V_m) | 0.9549 V_m | ✅ | V₆ = 0.9549·V_m·2/35/√2 = 6.56 V by hand |
| 3.7 | Three-phase and multiphase | Vdc 280.7, Idc 60 | V_m 169.71, PIV 293.95, I_D,av 20, I_m 62.83, η 99.82 %, FF 1.0009, RF 4.20 %, TUF 0.9541 | 169.7, 293.9, 20, 62.83, 99.83 %, 1.0008, 4 %, 0.9542 | ✅ | rounding |
| 3.9 | Three-phase and multiphase | Vph 120, Idc 60 | PIV 293.9, I_D,av 20 | 294 V, 20 A | ✅ | I_D,rms = I_dc/√3 = 34.64 A by hand |
| 3.10 | Waveforms, losses, heat sink | half-sine Ip 450, T0 100 µ, f 250; rect Ip 150, T0 150 µ | 50.31 / 7.162 A; 29.05 / 5.625 A | 50.31, 7.16; 29.05, 5.63 | ✅ | combine: √(50.31² + 29.05²) = 58.09, 7.16 + 5.63 = 12.79 |
| 3.11 | Single-phase bridge, RL + E | R 500, f 60, **x_r = 0.05** | L = 8.82 H | 6.22 H | ❌ | **Assumption (definition).** The sheet's x_r is the *peak* ripple / I_dc; the book's 5 % is the *rms* ripple. Type **x_r = 0.05·√2** → L = 6.217 H ✅ |
| 3.12 | Rectifier output filters | Vm 169.7, f 60, R 500, RFc 0.05 | C = 126 µF | 175 µF | ❌ | **Assumption (definition).** Sheet RF = rms ripple / V_dc = 1/(√2(4fRC − 1)); book Eq. 3.67 uses (V_r(pp)/2)/V_dc = 1/(4fRC − 1). Book-style: C = (1 + 1/RF)/(4fR) = 175 µF ✅ by hand |
| 3.12 (b) | Rectifier output filters | C 175 µ | V_dc = 161.6 V | 153.54 V | ❌ | **Book.** Eq. 3.66 with C = 175 µF gives 160.9–161.6 V; the printed 153.54 V = V_m(1 − 1/(2fRC)) is V_o(min), not the average |
| 3.13 | Rectifier output filters | f 60, Ce 326 µ, RFlc 0.1 | L_e 30.83 mH | 30.83 mH | ✅ | |
| 3.16 | Three-phase and multiphase | VLL 208, f 60, Lc 0.5 m, Idc 60 | V_x 10.8 V, V_dc 280.9 V | 10.8 V, 281.14 V | ✅ | book used 1.6554 (the rms factor) for V_dc; 0.1 % |
| 5.1 | DC chopper | Vs 220, k 0.5, R 10, vch 2 | V_a 110, V_o 155.6, **η 99.09 %**, R_iR 20, RF_o 1.0, V₁ 99.04 | 109, 154.15, 99.09 %, 20.18 Ω, 100 %, 98.13 | ✅ η RF; ❌ V_a V_o V₁ (1 %) | **Assumption (ideal switch).** Sheet's V_a/V_o/V₁ ignore v_ch; type **V_s = 218** (= V_s − v_ch) for those → 109 / 154.15 / 98.13 ✅ |
| 5.2 | DC chopper | Vs 220, R 5, L 7.5 m, f 1k, k 0.5, E 0 | I₁ 18.37, I₂ 25.63, ΔI 7.27, I_a 22, I_o 22.10, I_s 11, R_i 20, I_R 15.63 | same | ✅ | |
| 5.2 (h) | DC chopper | as above, I₁ = 0 | z 716 → L 7 µH | z 52.5 → 0.096 mH | ❌ | **Neither.** With E = 0 there is no finite critical L (I₁ > 0 for every L); both numbers are just where a solver called e^{−z} "zero". Say so (see 2022 3g in [[Sample Exam 2022 - Worked]]) |
| 5.3 | DC chopper | Vs 550, R 0.25, f 250, k 0.5, ΔI_max 20 | L 27.50 mH | 27.5 mH | ✅ | |
| 5.4 | DC chopper | Vs 10, f 1k, R 5, L 6.5 m, k 0.5 | I₁ᵤ 3.640, I₂ᵤ 4.409 | 3.64, 4.4 | ✅ | |
| 5.5 | Buck regulator | Vs 12, Va 5, R 500, ΔV_c 20 m, f 25k, ΔI 0.8 | k 0.4167, L 145.8 µH, C 200 µF, L_c 5.833 mH, C_c 0.4 µF | same | ✅ | |
| 5.6 | Boost regulator | Vs 5, Va 15, Ia 0.5, f 25k, L 150 µ, C 220 µ | k 0.6667, ΔI 0.889, I₂ 1.944, ΔV_c 60.6 mV, C_c 0.444 µF, **L_c 44.4 µH** | …, **L_c 133 µH** | ✅ except L_c | **Book.** True CCM boundary of the boost is L_c = k(1 − k)²R/(2f) = 44.4 µH; Rashid's Eq. 5.80 drops a (1 − k). Course note A3.6 already flags it |
| 5.7 | Buck-boost regulator | Vs 12, k 0.25, f 25k, L 150 µ, C 220 µ, Ia 1.25 | V_a 4, ΔV_c 56.8 mV, ΔI 0.8, I_s 0.4167, I_p 2.067, C_c 1.5625 µF, **L_c 36 µH** | …, **L_c 450 µH** | ✅ except L_c | **Book.** True boundary L_c = (1 − k)²R/(2f) = 36 µH (A3.7 note). If the exam copies the book, show the derivation (ΔI = 2I_L) |
| 6.1 | Square-wave inverter | nb 1, Vs 48, R 2.4 | V₀₁ 21.61, P_o 240, I_p 10, I_Q 5, V_BR 48, I_s 5, THD 48.34 %, HF₃ 33.3 %, DF₃ 3.704 %, **DF 3.80 %** | same, **DF 5.382 %** | ✅ except DF | **Book.** DF = √Σ(V_on/n²)²/V₀₁ = √Σ1/n⁶ = 3.80 % for any square wave; the book's 0.024 V_s is a slip (and 0.024/0.45 is 5.33 %, not 5.382 %) |
| 6.2 | Square-wave inverter | nb 2, Vs 48, R 2.4 | V₀₁ 43.2, P_o 960, I_p 20, I_Q 10, I_s 20, THD 48.34 %, DF 3.80 % | THD 48.43 % (0.4359/0.90 rounding), DF 5.333 % | ✅ except DF | **Book** (same DF slip) |
| 6.3 | Square-wave inverter (harmonic table, `C.invload`) | nb 2, Vs 220, f 60, R 10, L 31.5 m, C 112 µ | I₀₁ 12.80, I_o 13.02, THD_i 18.7 %, P_o 1696, P₀₁ 1638.5, I_s 7.71, I_Q,rms 9.21, peak 21.09 | 12.8, 13.02, 18.59 %, 1695, 1638.4, 7.7, 9.2, 21.14 (plot) | ✅ | book's THD keeps n ≤ 9 |
| 6.4 | Three-phase inverter (+ `C.invload` three) | Vs 220, f 60, R 5, L 23 m | V_L 179.63, V_p 103.71, V_L1 171.53, V_p1 99.04, THD 31.08 %, I_L 9.909, P_o 1473, I_Q,av 2.231, **DF 0.86 %, I_Q,rms 7.01** | same, **DF 1.211 %, I_Q,rms 5.72** | ✅ except DF, I_Q,rms | **Book.** DF: same slip as 6.1 (exact √Σ1/n⁶ over n = 5, 7, 11 … = 0.856 %). I_Q,rms: the book takes I_L/√3; with 180° conduction each switch-diode pair carries the line current for half a cycle, so I_L/√2 = 7.0 A (the book's value fits 120° conduction) |
| 6.5 | PWM, SVPWM, harmonic elimination | Vs 220, p 5, δ 30°; then V_o 200.8, δ 35° | V_o 200.83; V_s,min 203.65 | 200.8, 203.64 | ✅ | |
| 6.7 | PWM page (notch B_n) | α₁ 23.62°, α₂ 33.30° | B₃ = 0 | 3rd and 5th gone | ✅ | already a gate in `test.js` |
| 10.1 | Controlled rectifier, single-phase | Vp 120, ntr 1, α 60, Ia 1 | Vdc 54.02, V_n 0.5, V_rms 120, HF 48.34 %, DF 0.5, PF 0.450 | same | ✅ | |
| 10.2 | Controlled rectifier, single-phase | Vp 120, f 60, R 0.5, L 6.5 m, E 10, α 60; then I_Lo 0 | θ 78.47°, I_Lo 49.34 A; α_c 73.23° | same | ✅ | I_A, I_R need T11 |
| 10.4 | Controlled rectifier, three-phase | VLL 208, α 60 (R load) | V_m 169.83, V_dc 140.45, V_rms 159.29 | same | ✅ V; PF n/a | sheet's PF (0.477) is for a ripple-free current; R-load η 77.8 %, TUF 0.421, PF 0.542 by hand from V_dc, V_rms |
| 10.5 | Controlled rectifier, three-phase | α 60, Ia 1 | HF 31.08 %, PF 0.4775 | 31.08 %, 0.477 | ✅ | |
| 10.8 | Controlled rectifier, three-phase | VLL 230, α 60 | V_m 187.79, V_dc 155.30 | 187.79, 155.3 | ✅ | |
| 10.10 | Controlled rectifier, three-phase (overlap) | VLL 230, f 60, Lc 0.1 m, Ia 150, α 10/30/60 | **μ 8.19° / 3.77° / 2.27°** | **4.66° / 1.94° / 1.14°** | ❌ | **Book.** Eq. 10.50 sets 6fL_cI_dc = V_dm[cos α − cos(α + μ)], i.e. drops the ½ from V_dc = (V_dm/2)[cos α + cos(α + μ)]. The sheet's cos(α + μ) = cos α − 2ωL_cI_a/(√3V_m) is the standard result (both agree on V_x = 6fL_cI = 5.4 V). If the exam copies this example, show which relation you use |

Not on the sheet (by hand or toolkit): 3.2, 3.8 (T04), 3.14, 3.15 (Table 3.6), 3.17, 5.8 (Ćuk), 5.9, 5.10, 6.6, 6.8, 10.3, 10.6 (T11), 10.7, 10.9, 10.11.

### Chapters 2, 4, 8, 9, 11

All sheet results from `E.propagate` on the topic, run headless with node.

| Ex | Sheet page | Givens fed | Sheet result | Book | ✅/❌ | Cause |
|---|---|---|---|---|---|---|
| 2.1 | Power diodes | VD 1.2, ID 300, n 2, VT 0.0257 | Is = 2.17746e-8 | 2.17746e-8 | ✅ | |
| 2.2 | Power diodes | trr 3 µs, didt 30e6, **SF 0** | IRR 90, QRR 135 µC | 90 A, 135 µC | ✅ | Book takes $t_b \approx 0$ (Eq. 2.10): type SF = 0 |
| 2.3 | Power diodes | VDt 5000, Rsh 100k, IS1 30m, IS2 35m; then R1 100k | VD1 2750, VD2 2250; R2 125 k | same | ✅ | |
| 2.4 | Power diodes | Vs 0, Vc0 220, R 44, C 0.1 µ, t 2 µ | IpRC −5 (sign = discharge), WR 2.42 mJ, vct 139.64 | 5 A, 2.42 mJ, 139.64 V | ✅ | |
| 2.5 | Power diodes | Vs 220, R 4, L 5 m, t 1 m | Iss 55, WL 7.5625, di0 44 000 A/s, iLt 30.287 | 55 A, "7.563 mJ", 44 A/ms, 30.287 A | ✅ | Book unit slip: W = 7.563 **J**, not mJ |
| 2.6 | Power diodes | Vs 0, Vc0 −220, C 20 µ, L 80 µ | IpLC 110, t1 125.66 µs, Vcf +220 | same | ✅ | Sign convention: enter the book's $-V_{c0}$ as Vc0 = −220 |
| 2.7 | Power diodes | Vs 220, R 160, L 2 m, C 0.05 µ | α 40 000, ω₀ 1e5, ω_r 91 652 ✅; **t1 = 31.4 µs** | $t_1 = \pi/\omega_r = 34.27$ µs | ❌ (t1 only) | Assumption: sheet's t1 is the **LC** (undamped) row $\pi\sqrt{LC}$; for RLC use $\pi/\omega_r$ by hand. Sheet gap, not a bug; a note on the t1 row would help |
| 4.2 | Waveforms, losses | Vsw 250, Isw 100, ton 1 µ (=t_r), toff 3 µ (=t_f), fs 10k | PswR 166.7 W (+ storage 10 W by hand = 176.7) | 42.33 + 135 = 177.3 W | ✅ (0.3 %) | Must type $t_r$ and $t_f$ only |
| 4.2 | Waveforms, losses | as above but ton = t_d + t_r = 1.5 µ, toff = t_s + t_f = 8 µ (as the sheet's labels say) | PswR 395.8 W | 177.3 W | ❌ | **SHEET LABEL BUG**: `ton` is labelled "turn-on time t_d + t_r" and `toff` "t_s + t_f", but the switching-loss formula needs only the transition times $t_r$, $t_f$ (in $t_d$ the current is ~0, in $t_s$ the voltage is $V_{CE(sat)}$) |
| 4.2 | Waveforms, losses | V0 2, Ron 0, Id_av 48.5 | Pc 97 W | $P_n = 97$ W | ✅ | |
| 4.4 | Waveforms, losses | Tj 150, Ta 25, Rjc 0.4, Rcs 0.1, Rsa 0.5 | PT 125, Tc 100 | 125 W, 100 °C | ✅ | |
| 4.5 | Thyristor protection | Vs 220, didt = 100/3 µs | Ls 6.6 µH | 6.6 µH | ✅ | $C_s$, $R_s$, $P_s$ not on the sheet |
| 9.4 | Thyristor protection | Vs 200, ITD 100, dvdt 100e6 | Rs 2 Ω ✅; τ 1.264 µs → **Cs 0.632 µF** | $C_s = 0.129$ µF | ❌ | Assumption/model: sheet has Eq. 9.15 (dv/dt = 0.632 V_s/τ, Fig. 9.35b with a series $L_s$). Ex 9.4 is Fig. 9.35e with **load R and L = 0**, Eq. 9.21: $dv/dt = 0.632\,R V_s / (C_s (R_s+R)^2)$. Sheet gap (formula missing), not a wrong formula. $P_s = \tfrac12 C_s V_s^2 f_s$ also missing |
| 11.1 | AC voltage controller | Vs 120, R 10, α 90 | Vo 84.85, PF 0.7071, IA 2.701, IR 6.00 | same | ✅ | |
| 11.2 | AC voltage controller | Vs 120, f 60, R 2.5, L 6.5 m, α 90 | θ 44.43, β 220.41, δ 130.41, **VoL 90.39** | θ 44.43, β 220.35, $V_o$ = **68.09** | ✅ θ β; ❌ $V_o$ | **Book error.** Numerical integration (python) gives β 220.41°, $V_o$ = 90.39 V, and reproduces the book's $I_R$ 15.07, $I_o$ 21.31, $I_A$ 8.23, PF 0.444 exactly. $V_o$ must exceed the R-load 84.85 V since conduction runs past π |
| 11.3 | AC voltage controller | Vs 120 (phase), α 60 | Vo3 100.88 | 100.9 V | ✅ | |
| 11.4 | AC voltage controller | VLL 208, α 120, R 10 | VoD 91.97, Iab 9.197, IaMax 15.93 | 92 V, 9.2 A, $I_a$ 13.01 A | ✅ (V, I_ab) | $I_a$ needs numerical integration; sheet gives only the upper bound √3·I_ab |
| 11.6 | AC voltage controller | Vs 120, α 120 | Vo 53.06 | 53 V | ✅ | |
| 11.8 | AC voltage controller | Vs 230, R 5.29, α 0 | Io 43.48, IR 30.74, IA 19.57 | 43.48, 30.75, 19.57 A | ✅ | |
| 8.1 | Harmonic elimination (`C.eliminate(5, 0.8)`, `C.stair`) | 5 levels, M 0.8 | α 6.57, 18.94, 27.18, 45.14, 62.24; B1 5.093; DF 0.077 %; **THD 7.93 %** | 6.57 … 45.15, 62.24; B1 5.093; DF 0.08 %; THD **5.975 %** | ✅ angles, B1, DF; ❌ THD | Assumption: book's Mathcad THD stops at about the 29th harmonic (truncating the sheet's sum at n ≤ 29–31 gives 5.9–6.2 %); the sheet sums to n = 999 (exact square-wave THD). Not a bug; say "harmonics up to n = …" if asked |
| multi (8.6) | Multilevel | m 5 | Nsw 8, Nd 12, Ncap 4, Nfc 6, mL 9 | matches Rashid Table 8.x counts | ✅ | |

Not checkable on the sheet (no matching formula): 2.8 final step, 2.9, 4.1, 4.3, 4.6, 4.7, 9.1–9.3, 9.5, 9.6, 11.5, 11.7, 11.9, all of ch 17.
