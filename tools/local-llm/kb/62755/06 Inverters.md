# 62755 Topic 6: Inverters (half/full bridge, three-phase, PWM, SVPWM, multilevel)

## Inverter performance parameters: HF, THD, DF, LOH, output power, supply current
type: table
keywords: inverter performance parameters, harmonic factor, HF, total harmonic distortion, THD, distortion factor, DF, lowest order harmonic, LOH, output power, DC supply current, inverter quality
source: Topic 6 §1; Inverters deck slide 5

All harmonic voltages are **rms** values: Von = rms of harmonic n, Vo1 = rms fundamental, Vo = total rms output.

| Quantity | Formula | Meaning |
|---|---|---|
| Output power | Pac = Io²R (safe form) = IoVo cos θ only for a pure sine | only R burns power |
| DC input power | Ps = Is·Vs, Is = average DC supply current | lossless: Ps = Pac |
| Harmonic factor | HFn = Von/Vo1 (n > 1) | one harmonic relative to the fundamental |
| THD | THD = √(Σ_{n≥2} Von²)/Vo1 = √(Vo² − Vo1²)/Vo1 | all harmonics; second form avoids a series |
| Distortion factor | DF = √(Σ_{n≥2} (Von/n²)²)/Vo1; DFn = Von/(Vo1 n²) | THD after a second-order (LC) filter, which attenuates harmonic n by ≈1/n² |
| LOH | — | the harmonic closest to the fundamental with amplitude ≥ 3 % of the fundamental |

THD says how ugly the raw waveform is; DF how ugly it still is after a simple filter. A square wave: THD = 48.3 %, DF = 3.8 %.

## Single-phase half-bridge inverter: square-wave output and Fourier series
type: formula
keywords: half-bridge inverter, half bridge, capacitive midpoint, square wave, Vs/2, Fourier series, fundamental 0.45 Vs, rms output, transistor blocking voltage
source: Topic 6 §2; Inverters deck slides 6–9

**Use when:** two switches Q1, Q2 and a split DC link (midpoint 0); load between leg point a and 0; each switch on for half the output period (square wave).

**Formula:**
$V_o = V_s/2$ (rms), $v_o = \sum_{n\,odd}\dfrac{2V_s}{n\pi}\sin n\omega t$, $V_{o1} = \dfrac{2V_s}{\sqrt2\,\pi} = 0.45V_s$ (rms fundamental)
(plain: Vo = Vs/2; Vo1 = 2*Vs/(sqrt(2)*pi))

**RL load:** $i_o = \sum_{n\,odd}\dfrac{2V_s}{n\pi\sqrt{R^2 + (n\omega L)^2}}\sin(n\omega t - \theta_n)$, $\theta_n = \tan^{-1}(n\omega L/R)$.

**Rules of thumb:** even harmonics are zero (quarter-wave symmetry). Each transistor blocks the whole Vs when off: V_BR = Vs. Very inductive load → triangular current, peak Vs/(8fL), peak-to-peak Vs/(4fL).

**Traps:** slide 6 labels the half-bridge triangle peak Vs/(4fL); that is the full-bridge value (and the half-bridge peak-to-peak).

**Example:** Vs = 60 V, R = 3 Ω → Vo = 30 V, Vo1 = 27.01 V, Po = 30²/3 = 300 W, transistor peak 10 A.

## Single-phase full-bridge (H-bridge) inverter: states and square-wave output
type: formula
keywords: full bridge inverter, H-bridge, single-phase full bridge, switching states, Q1 Q2 Q3 Q4, diagonal pairs, square wave ±Vs, fundamental 0.9 Vs, Fourier 4Vs/(n pi), shoot-through
source: Topic 6 §3; Inverters deck slides 10–11 (Rashid Table 6.1)

**Use when:** four switches; Q1 top-left, Q4 bottom-left (leg a), Q3 top-right, Q2 bottom-right (leg b); load between a and b. Capacitors C1, C2 drawn in the figure only define the midpoint 0.

| On | v_ab | conducts if io > 0 / io < 0 |
|---|---|---|
| Q1 + Q2 | +Vs | Q1, Q2 / D1, D2 |
| Q3 + Q4 | −Vs | D4, D3 / Q4, Q3 |
| Q1 + Q3 | 0 | Q1, D3 / D1, Q3 |
| Q4 + Q2 | 0 | D4, Q2 / Q4, D2 |
| all off | ∓Vs | D4, D3 / D1, D2 |

**Formula (square wave, diagonal pairs alternate at 50 %):**
$V_o = V_s$ (rms), $v_o = \sum_{n\,odd}\dfrac{4V_s}{n\pi}\sin n\omega t$, $V_{o1} = \dfrac{4V_s}{\sqrt2\,\pi} = 0.90V_s$
(plain: Vo1 = 4*Vs/(sqrt(2)*pi))

**Rules of thumb:** twice the half-bridge voltage from the same supply → 4× the power into the same R. THD, DF, HF, LOH are the same as the half bridge.

**Traps:** never gate Q1 and Q4 (or Q3 and Q2) together: shoot-through short of Vs → dead time in the gate drive. "Complementary gate signals to Q1&Q2 and Q3&Q4" means the diagonal pairs alternate (full bridge, ±Vs).

## Square-wave inverter output current: R, RL and highly inductive load (which device conducts)
type: concept
keywords: inverter output current, square wave current, RL load current, exponential, feedback diodes, freewheeling diodes, conduction sequence, D1 D2 Q1 Q2, tanh peak, triangle current, complementary gating 50 Hz, 2023 Q4a, 2022 Q4a
source: Topic 6 §2–3, "On the exam" table; 2023 Q4a worked

- **R load:** current is a square wave ±Vs/R (full bridge) in phase with the voltage. Only the transistors conduct; the diodes never do.
- **RL load:** the current cannot jump. Each half period it rises/falls exponentially with τ = L/R toward ±Vs/R. Right after each voltage reversal the current still flows the old way, through the **feedback diodes** of the pair just turned on (energy back to the DC source), crosses zero, then the transistors take over.
- Sequence in one period (full bridge, lagging load): **D1 D2 → Q1 Q2 → D3 D4 → Q3 Q4**.
- Steady-state peak (full bridge): $I_p = \dfrac{V_s}{R}\tanh\dfrac{R}{4fL}$ → $V_s/(4fL)$ for large L (the same tanh as the chopper ripple: same RL circuit driven by a square wave).
- **Highly inductive load:** straight-line segments → triangular current, peak Vs/(4fL) (full bridge), Vs/(8fL) (half bridge).
- **RLC near resonance:** the series LC filters the harmonics, the current is almost a sine at the output frequency.
- **Leading (capacitive) load:** the current crosses zero before the voltage edge: transistors conduct from the start of the half-cycle to the zero crossing, then the diodes until the switching instant.

## Single-phase inverter DC supply current (average and 2f ripple)
type: formula
keywords: inverter supply current, DC input current, average supply current Is, DC link ripple, twice output frequency, DC-link capacitor, power balance, Is = P0/Vs
source: Topic 6 §2–3; Inverters deck slides 9, 11

**Use when:** finding the average DC current drawn by a single-phase inverter (lossless).

**Formula:** exact power balance $I_s = P_0/V_s = I_o^2R/V_s$ (average). With fundamentals only:
$i_s(t) = \dfrac{V_{o1}}{V_s}I_{o1}\cos\theta_1 - \dfrac{V_{o1}}{V_s}I_{o1}\cos(2\omega t - \theta_1)$
(plain: Is = Io^2*R/Vs)

**Rules of thumb:** DC part plus a ripple at **twice** the output frequency → single-phase inverters need a big DC-link capacitor. Three-phase: $I_s = 3\frac{V_{o1}}{V_s}I_{o1}\cos\theta_1$ (phase quantities) or Po/Vs; the ripple largely cancels.

**Traps:** slides 9 and 11 write Io "the rms load current" in this formula; it must be the fundamental Io1. With harmonics present use Is = P0/Vs.

**Example:** full bridge Vs = 100 V, load R = 8 Ω carrying Io = 7.71 A rms → Is = 7.71²·8/100 = 4.75 A.

## How to solve: square-wave inverter with a resistive load (Vo1, Po, transistor currents, THD, DF, LOH)
type: recipe
keywords: square-wave inverter resistive load, full bridge R load, half bridge R load, fundamental rms, output power, transistor average current, transistor peak current, VBR, supply current, THD, DF, LOH, HF3, 2022 Q4c, Assignment 6.1
source: Topic 6 §2, "On the exam" 2022 Q4c; toolkit T08 block B

**Recognise it by:** "single-phase inverter, Vs, resistive load R: find (1) rms fundamental (2) output power (3) average and peak transistor current (4) peak reverse blocking voltage (5) average supply current (6) THD (7) DF (8) LOH, HF and DF of the LOH".

**Steps:** (Vsq = height of the square wave: Vs full bridge, Vs/2 half bridge)
1. Vo1 = 4Vsq/(√2π) = 0.9003·Vsq.
2. Po = Vsq²/R (total rms = Vsq). Fundamental only: Vo1²/R.
3. Transistor peak Ip = Vsq/R; average Ip/2 (on half the time); rms Ip/√2.
4. V_BR = Vs (both bridge types).
5. Is = Po/Vs.
6. THD = √(π²/8 − 1) = 48.34 %.
7. DF = 3.80 %.
8. LOH = 3rd, HF3 = 1/3 = 33.33 %, DF3 = 1/27 = 3.70 %.

**Check:** if the figure is a full bridge but the text is copied from the half-bridge assignment, state your assumption and give both.

**Example:** full bridge, Vs = 60 V, R = 3 Ω → Vo1 = 54.02 V, Po = 1200 W (fundamental 972.7 W), Ip = 20 A, IQ,avg = 10 A, IQ,rms = 14.14 A, V_BR = 60 V, Is = 20 A, THD 48.34 %, DF 3.80 %, LOH 3rd. Half bridge alternative: Vo1 = 27.01 V, Po = 300 W, Ip = 10 A, IQ,avg = 5 A, Is = 5 A.

## Square-wave quality numbers (look-up)
type: table
keywords: square wave harmonics, THD 48.34, DF 3.8, HF3 33.3, quasi-square, six-step THD 31.08, harmonic amplitudes 1/n, inverter constants
source: Topic 6 §2–4; toolkit T08, T09

| Waveform | Harmonics present | Fundamental rms | THD | DF | LOH, HF |
|---|---|---|---|---|---|
| Half-bridge square ±Vs/2 | odd, Vn = V1/n | 0.450 Vs | 48.34 % | 3.80 % | 3rd, 33.3 % (DF3 3.70 %) |
| Full-bridge square ±Vs | odd, Vn = V1/n | 0.900 Vs | 48.34 % | 3.80 % | 3rd, 33.3 % (DF3 3.70 %) |
| 3-ph 180° line voltage | 6k±1 (no triplen) | 0.780 Vs (line) | 31.08 % | 0.86 % | 5th, 20.0 % (DF5 0.80 %) |
| 3-ph 180° phase voltage (Y) | 6k±1 | 0.450 Vs | 31.08 % | — | 5th |
| Single pulse width 120° | odd except 3k | — | — | — | 3rd removed |

Vs = DC input voltage. All harmonic values rms.

## How to solve: square-wave inverter with an R-L-C load (Fourier current, THD, P0, Is, transistor currents)
type: recipe
keywords: inverter RLC load, inverter RL load, Fourier series of load current, harmonic impedance Zn, theta n, Io1, Io, current THD, P0, P01, average supply current, transistor rms current, transistor peak current, diode conduction time, 2023 Q4c, Assignment 6.3
source: Topic 6 §3.1; toolkit T08 block A

**Recognise it by:** "full-bridge inverter, Vs, f0, series R, L, C load: (i) Fourier series of io (ii) rms fundamental current (iii) THD of the load current (iv) load power and fundamental power (v) average supply current (vi) rms and peak transistor current".

**Steps:**
1. ω = 2πf0. Compute ωL and 1/(ωC) separately first (near resonance changes everything).
2. For n = 1, 3, 5, 7, 9: Vn,pk = 4Vs/(nπ); $Z_n = \sqrt{R^2 + (n\omega L - \frac{1}{n\omega C})^2}$; $\theta_n = \tan^{-1}\frac{n\omega L - 1/(n\omega C)}{R}$; In,pk = Vn,pk/Zn.
3. $i_o = \sum I_{n,pk}\sin(n\omega t - \theta_n)$ (θn < 0: capacitive, current leads).
4. Io1 = I1,pk/√2.
5. Io = √(Σ In,pk²/2); THD = √(Io² − Io1²)/Io1.
6. P0 = Io²R, P01 = Io1²R.
7. Is = P0/Vs (average, exact power balance).
8. IQ,rms = Io/√2; peak ≈ Σ In,pk up to n = 9 (Rashid, upper bound) or the true peak of the summed waveform.

**Check:** usually only the fundamental can be capacitive; from the 3rd up the inductor wins. Do not use VoIo cos θ1 with harmonics present.

**Example:** Vs = 100 V, R = 8 Ω, L = 40 mH, C = 150 µF, 50 Hz → ωL = 12.57 Ω, 1/ωC = 21.22 Ω (resonance 65 Hz, so the fundamental is capacitive). n = 1: Z 11.79 Ω, θ −47.25°, 10.80 A; n = 3: 31.65 Ω, +75.36°, 1.341 A; n = 5: 59.13 Ω, +82.22°, 0.431 A; n = 7: 85.31 Ω, 0.213 A; n = 9: 111.0 Ω, 0.127 A. Io1 = 7.64 A, Io = 7.71 A, THD = 13.3 %, P0 = 475.1 W, P01 = 466.9 W, Is = 4.75 A, IQ,rms = 5.45 A, peak 12.92 A (sum to n = 9) / 12.03 A (true). Current leads: transistors 7.07 ms, diodes 2.93 ms per half-cycle.

## Three-phase inverter, 180° conduction: line and phase voltages
type: formula
keywords: three-phase inverter, 180 degree conduction, six-step, quasi-square line voltage, phase voltage, Y load, VL, VL1, Vp, no triplen harmonics, LOH 5th, gating order 123 234
source: Topic 6 §4.1; Inverters deck slides 13–18

**Use when:** three legs (Q1/Q4, Q3/Q6, Q5/Q2), each transistor on for 180°, three on at any time, six 60° modes (123, 234, 345, 456, 561, 612); Y-connected balanced load.

**Formula:**
$v_{ab} = \sum_{n\,odd}\dfrac{4V_s}{n\pi}\sin\dfrac{n\pi}{2}\sin\dfrac{n\pi}{3}\sin n\left(\omega t + \dfrac\pi6\right)$
$V_L = \sqrt{2/3}\,V_s = 0.8165V_s$ (rms line), $V_{L1} = \dfrac{4V_s\sin60^\circ}{\sqrt2\,\pi} = 0.7797V_s$, $V_p = V_L/\sqrt3 = 0.4714V_s$ (rms phase, Y)
(plain: VL = sqrt(2/3)*Vs; VL1 = 4*Vs*sind(60)/(sqrt(2)*pi); Vp = VL/sqrt(3))

**Rules of thumb:** sin(nπ/3) = 0 for n = 3, 9, 15 → no triplen harmonics in the line voltage, LOH = 5th. Phase voltage is a six-step wave with levels ±Vs/3, ±2Vs/3. THD (line) = 31.08 %.

**Phase current (Y, RL):** $i_a = \sum_{n = 1,5,7,11,\dots}\dfrac{2V_s}{n\pi Z_n}\sin(n\omega t - \theta_n)$, $Z_n = \sqrt{R^2 + (n\omega L)^2}$.

**Traps:** slide 17 labels the third phase voltage vbN; it is vcN. Slide 18's IL = √3·Io is the delta relation; for the Y load line current = phase current.

## How to solve: three-phase 180° inverter with a Y-connected RL load
type: recipe
keywords: three-phase inverter calculation, Y-connected RL load, line voltage, phase current, THD, DF, LOH, output power, transistor average current, transistor rms current, Assignment 6.4
source: Topic 6 §4.1; toolkit T09 block A

**Recognise it by:** "three-phase inverter, 180° conduction, Y-connected load R, L, Vs, f: find vab and ia series, VL, Vp, VL1, Vp1, THD, DF, LOH, Po, average and rms transistor current".

**Steps:**
1. VL = 0.8165Vs, Vp = VL/√3, VL1 = 0.7797Vs, Vp1 = VL1/√3; THD = 31.08 %.
2. Line harmonics rms: VLn = 4Vs|cos(nπ/6)|/(√2 nπ); triplens zero; LOH = 5th, HF5 = 20 %.
3. Zn = √(R² + (nωL)²); phase current rms per harmonic Ian = (VLn/√3)/Zn.
4. IL = √(Σ Ian²) (Y: line = phase current).
5. Po = 3IL²R; Is = Po/Vs.
6. Transistor: IQ,av = Is/3, IQ,rms = IL/√2.

**Check:** Vp1 and the fundamental phase current dominate; IL is only a little above the fundamental.

**Example:** Vs = 400 V, Y load R = 10 Ω, L = 20 mH, 50 Hz → VL = 326.6 V, Vp = 188.6 V, VL1 = 311.9 V, Vp1 = 180.1 V, THD 31.08 %, DF 0.86 %; vab peaks 441.1 V (n = 1), 88.2 V (5), 63.0 V (7); fundamental phase current 21.56 A peak at −32.14°; IL = 15.30 A, Po = 7023 W, Is = 17.56 A, IQ,av = 5.85 A, IQ,rms = 10.82 A.

## Three-phase inverter, 120° conduction
type: formula
keywords: 120 degree conduction, three-phase inverter 120, two transistors on, floating phase, no shoot-through, phase voltage Vs/sqrt6, 180 versus 120
source: Topic 6 §4.2; Inverters deck slides 19–20

**Use when:** each transistor conducts 120°, only two on at a time (order 61, 12, 23, 34, 45, 56); one phase floats in each mode.

**Formula:** phase voltage ±Vs/2 for 120°, 0 for 60°:
$V_p = V_s/\sqrt6 = 0.408V_s$ (rms phase), $V_L = V_s/\sqrt2 = 0.707V_s$ (rms line), line fundamental 0.675Vs.
$v_{an} = \sum_{n\,odd}\dfrac{2V_s}{n\pi}\sin\dfrac{n\pi}{2}\sin\dfrac{n\pi}{3}\sin n\left(\omega t + \dfrac\pi6\right)$

**Rules of thumb:** less output than 180° for the same Vs. Upside: a 60° gap between one transistor turning off and its leg partner turning on, so no shoot-through risk. The deck prefers 180° (better utilisation of the switches).

**Example:** Vs = 400 V → Vp = 163.3 V, VL = 282.8 V (vs 188.6 V / 326.6 V with 180°).

## Single-pulse modulation (and phase-displacement control)
type: formula
keywords: single-pulse modulation, single pulse width modulation, pulse width delta, phase displacement control, voltage control of inverter, delta = 120 eliminates third harmonic
source: Topic 6 §5.1; Inverters deck slide 21

**Use when:** one pulse of width δ (radians) centred in each half-cycle of a full-bridge output (or two legs shifted by δ: phase-displacement control).

**Formula:** $V_o = V_s\sqrt{\delta/\pi}$ (rms), $v_o = \sum_{n\,odd}\dfrac{4V_s}{n\pi}\sin\dfrac{n\delta}{2}\sin n\omega t$
(plain: Vo = Vs*sqrt(delta/pi); Vn_pk = 4*Vs/(n*pi)*sin(n*delta/2))

**Rules of thumb:** δ = π gives the square wave. δ = 120° kills the 3rd harmonic (sin(3·60°) = 0). Downside: at small δ the harmonics are huge relative to the fundamental.

**Example:** Vs = 200 V, δ = 90° → Vo = 141.4 V; peaks V1 = 180.1 V, V3 = 60.0 V, V5 = 36.0 V (magnitude).

## Multiple-pulse (uniform) PWM
type: formula
keywords: multiple-pulse modulation, uniform PWM, pulses per half cycle, p, frequency modulation ratio, mf, modulation index M, pulse width delta, Bn, Assignment 6.6
source: Topic 6 §5.2; Inverters deck slides 22–23; toolkit T09 block C

**Use when:** rectangular reference (amplitude Ar) compared with a triangular carrier (amplitude Ac, frequency fc) → p equal pulses per half-cycle, full bridge.

**Formula:**
$p = \dfrac{f_c}{2f_o} = \dfrac{m_f}{2}$, $M = \dfrac{A_r}{A_c}$, $\delta = M\dfrac{\pi}{p}$, $V_o = V_s\sqrt{\dfrac{p\delta}{\pi}}$ (rms)
$B_n = \sum_{m=1}^{p}\dfrac{4V_s}{n\pi}\sin\dfrac{n\delta}{2}\sin n\left(\alpha_m + \dfrac{\delta}{2}\right)$ (peak of harmonic n, sum over the p pulses of the positive half-cycle; αm = start angle of pulse m; pulses centred at (2m−1)π/(2p))
(plain: delta = M*pi/p; Vo = Vs*sqrt(p*delta/pi))

**Rules of thumb:** the dominant harmonics move up to around 2p (= mf), where a filter or the load inductance handles them more easily.

**Example:** Vs = 200 V, M = 0.5, p = 4 → δ = 22.5°, pulses start at 11.25°, 56.25°, 101.25°, 146.25°, Vo = 141.4 V; B1 = 129.8 V peak (91.8 V rms), B3 = 51.0 V, B5 = 45.8 V, B7 = 93.2 V, B9 = −72.5 V (largest around 2p = 8).

## Sinusoidal PWM, modified SPWM and third-harmonic PWM
type: concept
keywords: sinusoidal PWM, SPWM, modulation index, M = Ar/Ac, frequency modulation ratio mf, linear range, overmodulation, modified SPWM, third harmonic injection, carrier, sidebands, V/f control
source: Topic 6 §5.3–5.5; Inverters deck slides 24–28; toolkit T09 block D

- SPWM: sine reference (amplitude Ar, frequency fo) compared with a triangular carrier (Ac, fc). Each pulse is as wide as the sine is high at its centre.
- $M = A_r/A_c$, $m_f = f_c/f_o$.
- **Linear range 0 ≤ M ≤ 1:** peak fundamental $\hat V_{o1} = MV_s$ (single-phase full bridge), MVs/2 per leg. So rms $V_{o1} = MV_s/\sqrt2$ (full bridge); three-phase line rms $V_{L1} = \frac{\sqrt3}{2}\frac{MV_s}{\sqrt2} = 0.612MV_s$.
- Harmonics move to around mf (sidebands mf ± 2, 2mf ± 1 …). Choose mf odd (and a multiple of 3 for three-phase).
- **Overmodulation M > 1:** pulses merge, the fundamental grows non-linearly towards the square-wave value 4Vs/π, low harmonics come back.
- **Modified SPWM:** carrier only in the first and last 60° of each half-cycle; switch stays on in the middle 60°. Higher fundamental, fewer switchings (lower losses), better harmonics.
- **Third-harmonic PWM (3-ph):** add a 3rd harmonic to each reference; it cancels in the line voltages and flattens the references, so M can reach 1.15 before overmodulation (same 15.5 % gain as SVPWM).
- Why control the voltage: DC input varies, output must be regulated, motor drives want constant V/f.
- Example: Vs = 400 V, M = 0.8 → single-phase full bridge Vo1 = 226.3 V rms; three-phase VL1 = 196.0 V rms.

## Explain: techniques to improve the power quality of an inverter output
type: concept
keywords: modulation techniques, improve power quality, reduce harmonics, inverter harmonics reduction, PWM techniques explain, 2023 Q4b, 2022 Q4b, filters, multilevel
source: Topic 6 §5–8, "On the exam"; 2023 Q4b worked

Pick three and say what each does to the spectrum:
1. **Sinusoidal PWM:** sine reference vs triangular carrier; M sets the fundamental linearly (M ≤ 1), mf pushes the harmonics up to around mf, 2mf, where a small filter removes them. Low-order harmonics vanish.
2. **Multiple-pulse (uniform) PWM:** p equal pulses per half-cycle, width δ = Mπ/p, Vo = Vs√(pδ/π); harmonics move to around 2p.
3. **Single-pulse modulation:** one pulse of width δ; δ = 120° removes the 3rd; poor at small δ.
4. **Modified SPWM:** carrier only in the first and last 60°; more fundamental, fewer switchings.
5. **Harmonic elimination (notches):** notches at chosen angles make chosen harmonics zero; two notches per quarter remove the 3rd and 5th (α1 = 23.64°, α2 = 33.33°).
6. **Space-vector PWM** (three-phase): 15.5 % more output than SPWM, one leg switches per step.
7. **Output filters:** LC or C tuned below the LOH.
8. **Multilevel inverters:** staircase output close to a sine, lower dv/dt, devices switch at fundamental frequency.

## How to solve: harmonic elimination with two notches per quarter-wave (and the output C filter)
type: recipe
keywords: harmonic elimination, notches, selected harmonic elimination, eliminate 3rd and 5th, alpha1 alpha2, 23.64, 33.33, output capacitor filter, Assignment 6.5
source: Topic 6 §6; toolkit T09 block F

**Recognise it by:** "use two bipolar notches per quarter cycle in a full-bridge square wave to eliminate the 3rd and 5th harmonics; find the angles and the load current; size a C filter for the remaining harmonics".

**Steps:**
1. Output peak harmonics: $B_n = \dfrac{4V_s}{n\pi}(1 - 2\cos n\alpha_1 + 2\cos n\alpha_2)$.
2. Set B3 = 0 and B5 = 0; solve the two equations numerically: **α1 = 23.64°, α2 = 33.33°** (Rashid prints 23.62°, 33.3°: rounding). The angles do not depend on Vs.
3. B1 = 0.839·(4Vs/π): the fundamental drops by 16 %; B7, B9, B11 grow (B7 = 0.249, B9 = 0.409, B11 = 0.303 times 4Vs/π).
4. Load current: divide each Bn by Zn (as in the RLC-load recipe).
5. C filter across the load (assumption, Rashid style): make $X_{Ce}$ at the 7th one tenth of |Z7|: $\frac{1}{7\omega C_e} = |Z_7|/10$ → $C_e = \frac{10}{7\omega|Z_7|}$.

**Check:** B3, B5 ≈ 0 with your angles.

**Example:** Vs = 300 V → 4Vs/π = 382.0 V, B1 = 320.5 V peak, B3 = B5 = 0, B7 = 95.0 V. If |Z7| = 50 Ω at 50 Hz: Ce = 10/(7·314.16·50) = 90.9 µF.

**MATLAB:** `fminsearch(@(a)(1-2*cosd(3*a(1))+2*cosd(3*a(2)))^2+(1-2*cosd(5*a(1))+2*cosd(5*a(2)))^2,[20 30])`

## Space-vector PWM: the eight switching states and the hexagon
type: table
keywords: space vector PWM, SVPWM, SVM, switching states, eight vectors, active vectors, zero vectors, V0 V7, hexagon, sector, Clarke transformation, alpha beta, rotating vector
source: Topic 6 §7.1–7.2; SVPWM deck slides 13–17

Each leg up (1) or down (0) → 2³ = 8 states [a b c]. Phase voltages in units of Vs (DC link):

| Vector | abc | van | vbn | vcn | position |
|---|---|---|---|---|---|
| V0 | 000 | 0 | 0 | 0 | origin (zero) |
| V1 | 100 | 2/3 | −1/3 | −1/3 | 0° |
| V2 | 110 | 1/3 | 1/3 | −2/3 | 60° |
| V3 | 010 | −1/3 | 2/3 | −1/3 | 120° |
| V4 | 011 | −2/3 | 1/3 | 1/3 | 180° |
| V5 | 001 | −1/3 | −1/3 | 2/3 | 240° |
| V6 | 101 | 1/3 | −2/3 | 1/3 | 300° |
| V7 | 111 | 0 | 0 | 0 | origin (zero) |

- Active vectors: $\mathbf V_n = \frac23V_se^{j(n-1)\pi/3}$; corners of a hexagon of radius 2Vs/3, six 60° sectors.
- Clarke: $\mathbf u = \frac23[u_a + u_be^{j2\pi/3} + u_ce^{-j2\pi/3}] = u_\alpha + ju_\beta$; balanced sines of peak Vm give a vector of length Vm (peak phase voltage) rotating at ω.
- Rashid's Table 6.2 lists line-voltage vectors (V1 = 1 + j0.577, at 30°): rotated by 30° and scaled by √3. Use the phase-voltage version for dwell times.

## How to solve: SVPWM dwell times T1, T2, T0 and the switching sequence
type: recipe
keywords: SVPWM dwell time, T1 T2 T0, modulation index sqrt3 Vref/Vdc, sector, angle in sector, switching sequence, space vector calculation, volt-second balance, linear limit 15.5 %
source: Topic 6 §7.3; SVPWM deck slides 18–19; toolkit T09 block E

**Recognise it by:** "DC link Vs, reference vector of length VR (peak phase voltage) at angle γ, switching period Ts: find the sector and the dwell times".

**Steps:**
1. Sector = floor(γ/60°) + 1; θ = γ mod 60° (angle from the first vector of the sector).
2. $M = \sqrt3\,V_R/V_s$ (must be ≤ 1 for linear operation).
3. $T_1 = MT_s\sin(60^\circ - \theta)$: time on the first vector of the sector.
4. $T_2 = MT_s\sin\theta$: time on the second vector.
5. $T_0 = T_s - T_1 - T_2$, split T0/2 on 000 and T0/2 on 111.
6. Sequence (sector 1): 000 → 100 → 110 → 111 → 110 → 100 → 000, one leg switches per step. Odd sectors 0-1-2-7, even sectors 0-2-1-7.

**Check:** T0 ≥ 0. Linear limit VR,max = Vs/√3 = 0.577Vs (peak phase) vs SPWM Vs/2 → 2/√3 = 1.155 (+15.5 %).

**Traps:** SVPWM slide 19 swaps the vectors of T1 and T2 and the names T01/T07; from slide 18's formulas T1 (with sin(60° − θ)) belongs to the first vector (100 in sector 1).

**Example:** Vs = 600 V, VR = 250 V, γ = 100°, Ts = 50 µs → sector 2 (between V2 = 110 and V3 = 010), θ = 40°, M = 0.722, T1 = 0.722·50·sin 20° = 12.34 µs on 110, T2 = 0.722·50·sin 40° = 23.19 µs on 010, T0 = 14.46 µs (7.23 µs each on 000 and 111). VR,max = 346.4 V.

## Multilevel inverters: why, and the general counts
type: formula
keywords: multilevel inverter, m-level, levels, capacitors m-1, switches 2(m-1), clamping diodes (m-1)(m-2), line voltage levels 2m-1, voltage step, Em = Vdc/(m-1), why multilevel
source: Topic 6 §8; Inverters deck slides 31–41; toolkit T10 block A

**Why:** a two-level inverter only gives 0 or ±Vdc, so good waveforms need fast PWM (switching loss, device voltage rating). More levels = a staircase close to a sine; each device blocks only part of Vdc; devices can switch at the fundamental frequency; smaller filters, lower dv/dt.

**Formula (m-level leg):**
- DC-link capacitors: m − 1, each at $E_m = V_{dc}/(m-1)$; $v_{ao} = \sum E_nSF_n$, peak = Vdc.
- Main switches per leg: 2(m − 1) (each blocks Em).
- Diode-clamped: (m − 1)(m − 2) clamping diodes (each rated Em); clamping-diode blocking voltage $V_D = \frac{m-1-k}{m-1}V_{dc}$, k = 1 … m − 2.
- Flying-capacitor: (m − 1)(m − 2)/2 clamping capacitors (each rated Em).
- An m-level phase leg gives a (2m − 1)-level line voltage.
- Cascaded H-bridge: s bridges → m = 2s + 1 levels.

**Example:** m = 7, Vdc = 600 V → 6 capacitors of 100 V, 12 switches, 30 clamping diodes (blocking 500, 400, 300, 200, 100 V), 15 flying capacitors, 13-level line voltage; cascaded: 3 bridges.

## How to solve: gating sequence of a 5-level diode-clamped leg
type: recipe
keywords: diode-clamped inverter, neutral point clamped, NPC, five-level, switching table, gating sequence, Sa1 Sa2 Sa3 Sa4, complementary switches, 2022 Q6b
source: Topic 6 §8.1; toolkit T10 block B

**Recognise it by:** "give the gating sequence (switching states) of the switches in one leg of a 5-level diode-clamped inverter".

**Steps:**
1. Rules: 4 capacitors at Vdc/4; always 4 switches on (m − 1 adjacent ones); (Sak, S'ak) are complementary pairs.
2. Switching table (levels from the bottom rail):

| Level | Sa1 Sa2 Sa3 Sa4 | S'a1 S'a2 S'a3 S'a4 |
|---|---|---|
| V5 = Vdc | 1 1 1 1 | 0 0 0 0 |
| V4 = 3Vdc/4 | 0 1 1 1 | 1 0 0 0 |
| V3 = Vdc/2 | 0 0 1 1 | 1 1 0 0 |
| V2 = Vdc/4 | 0 0 0 1 | 1 1 1 0 |
| V1 = 0 | 0 0 0 0 | 1 1 1 1 |

3. Over one cycle (middle node V3 = AC zero, angles α1 < α2 per quarter): V3 from 0 to α1, V4 from α1 to α2, V5 from α2 to π − α2, V4 to π − α1, V3 to π + α1, V2 to π + α2, V1 to 2π − α2, V2 to 2π − α1, V3 to 2π.
4. As gate signals: Sa1 on from α2 to π − α2; Sa2 on from α1 to π − α1; Sa3 on except π + α1 … 2π − α1; Sa4 on except π + α2 … 2π − α2; each S'ak is the inverse. Each switch turns on and off once per cycle.
5. Example angles (equal-area rule αk = asin((k − 0.5)/2)): α1 = 14.48°, α2 = 48.59°.

**Check:** exactly four switches on at every instant; never Sak and S'ak together.

## Diode-clamped and flying-capacitor multilevel: features
type: concept
keywords: diode-clamped features, flying capacitor inverter, capacitor clamped, redundancy, capacitor voltage balancing, advantages disadvantages multilevel, unequal duty
source: Topic 6 §8.1–8.2; Inverters deck slides 40–50

- **Diode-clamped:** clamping diodes see different reverse voltages; inner switches conduct longer (unequal duty); DC-link **capacitor voltage unbalance** when real power flows. Pros: few filters at high m, high efficiency (fundamental-frequency switching), simple control. Cons: number of clamping diodes grows as (m − 1)(m − 2); real-power flow of individual converters is hard to control.
- **Flying-capacitor:** clamping diodes replaced by capacitors that "fly" between switch pairs. A level can be made by several switch combinations (**redundancy**): for 5 levels, Vdc and 0 have one combination each, 3Vdc/4 and Vdc/4 four each, Vdc/2 six. Redundancy lets the controller balance the capacitors. Pros: ride-through from stored energy, real and reactive power control, low harmonics. Cons: very many large capacitors, complicated control, higher switching frequency and losses for real power.

## How to solve: cascaded H-bridge multilevel inverter (levels, staircase, Fourier, THD)
type: recipe
keywords: cascaded H-bridge, cascaded multilevel inverter, separate DC sources, SDCS, 5-level, 7-level, 9-level, staircase, switching angles, Fourier cascaded, plot output voltage, 2023 Q3c, 2022 Q6a
source: Topic 6 §8.3; toolkit T10 block C

**Recognise it by:** "explain how a 5-level (or 7-level) inverter is made from cascaded inverters; plot the output voltage".

**Steps:**
1. s H-bridges per phase, each with its own DC source Vdc, AC outputs in series: van = va1 + … + vas. Levels m = 2s + 1 (5-level = 2 bridges, 7-level = 3, 9-level = 4).
2. Each bridge: +Vdc (Q1+Q2), 0 (Q1+Q3 or Q4+Q2), −Vdc (Q3+Q4).
3. Bridge k gives +Vdc from αk to π − αk and −Vdc from π + αk to 2π − αk; stacking with α1 < α2 < … builds the staircase 0, ±Vdc, …, ±sVdc. Sketch the s pulses under the staircase.
4. Fourier (peak): $v_{an} = \sum_{n\,odd}\dfrac{4V_{dc}}{n\pi}(\cos n\alpha_1 + \dots + \cos n\alpha_s)\sin n\omega t$; maximum fundamental s·4Vdc/π.
5. Angles: e.g. equal-area rule αk = asin((k − 0.5)/s), or choose them to cancel s − 1 harmonics.
6. rms of the staircase: $V_{rms} = V_{dc}\sqrt{\frac2\pi\sum_j(2j - 1)(\pi/2 - \alpha_j)}$; THD = √(Vrms² − V1²)/V1 with V1 = B1/√2.

**Example:** 5-level, s = 2, Vdc = 50 V per cell, α = 14.48°, 48.59° → B1 = 103.7 V peak (max 127.3 V), B3 = −2.14 V, B5 = −1.94 V, B7 = 6.76 V, Vrms = 74.49 V, THD = 17.6 %. (7-level with 9.59°, 30°, 56.44°: B1 = 3.062 Vdc, THD 12.2 %.)

## Cascaded multilevel: harmonic elimination with s angles and features
type: concept
keywords: cascaded harmonic elimination, eleven level, switching angles, eliminate 5th 7th 11th 13th, modulation ratio, separate dc sources, STATCOM, modular, Assignment 6.7
source: Topic 6 §8.3–8.4; toolkit T10 block D

- The s angles are free: one sets the fundamental ($\sum_k\cos\alpha_k = Ms$, M = B1/B1,max), the other s − 1 remove s − 1 harmonics ($\sum_k\cos n\alpha_k = 0$). Solve numerically.
- Known result (A6.7): 11-level (5 bridges), fundamental 80 % of max, no 5th/7th/11th/13th → angles 6.57°, 18.94°, 27.18°, 45.14°, 62.24°, B1 = 5.093 Vdc, THD 7.93 %. The 3rd is not removed on purpose: in a three-phase Y system triplens cancel in the line voltages.
- Each device conducts 180° regardless of pulse width (the zero state alternates between top and bottom pair) → equal current stress.
- Features: fewest components for a given number of levels, modular (identical cells), soft switching possible; **needs separate DC sources** for real power (PV, batteries, fuel cells) or is used as a STATCOM (reactive power only, DC sides are capacitors).

| | Diode-clamped | Flying-capacitor | Cascaded |
|---|---|---|---|
| Extra parts | (m−1)(m−2) diodes | many capacitors | s separate DC sources |
| Balancing | capacitor drift with real power | redundant states balance it | sources independent |
| Real power | difficult | yes | needs SDCS |
| Modularity | low | low | high |

## Current-source inverter and variable DC-link inverter
type: concept
keywords: current source inverter, CSI, variable DC link inverter, DC link inductor, quasi-square current, short-circuit protection, reverse blocking switches
source: Topic 6 §5.6; Inverters deck slides 29–30

- **CSI:** the DC side is a large inductor (constant current IL); the switches steer that current into the load. Load current is quasi-square, $i_o = \sum\frac{4I_L}{n\pi}\sin\frac{n\delta}{2}\sin n\omega t$; the load voltage is set by the load. Inherent short-circuit protection; switches need reverse-blocking capability.
- **Variable DC-link inverter:** a plain six-step output whose amplitude is set by a DC-DC stage in front. No PWM losses in the inverter, but slow response.
- A voltage-source inverter (VSI) is the normal bridge with a DC capacitor: it sets the voltage, the load sets the current.

## Trap: inverter mistakes and slide errors
type: trap
keywords: inverter traps, half bridge versus full bridge, Is formula error, rms load current fundamental, Y load line current, SVPWM slide error, peak transistor current, THD truncation
source: Topic 6 bug boxes and exam habits; Exam Hub discrepancy table

- **Half vs full bridge:** a figure with C1, C2 at the DC side but four switches driven as diagonal pairs is a **full bridge** (±Vs). Say which you assume; give the other as an alternative.
- **Supply current:** slides 9 and 11 write $I_s = \frac{V_{o1}}{V_s}I_o\cos\theta_1$ with Io "rms load current". It must be the **fundamental** current Io1. With harmonics use Is = P0/Vs = Io²R/Vs.
- **Power:** P0 = Io²R with the total rms current; not VoIo cos θ1.
- **Y load:** line current = phase current (slide 18's √3 is the delta relation). Slide 17's third phase is vcN, not vbN.
- **Half-bridge triangle:** peak Vs/(8fL), not Vs/(4fL) (that is the full-bridge peak).
- **SVPWM:** T1 = MTs sin(60° − θ) on the first vector of the sector (100 in sector 1), T2 on the second (110); slide 19 swaps them.
- **Peak transistor current:** Rashid's sum of harmonic peaks to n = 9 is an upper bound; the true waveform peak is lower. Give both.
- Even harmonics are zero for symmetric waves; triplens vanish in three-phase line voltages.
- Compute ωL and 1/(ωC) separately before Zn: near resonance the fundamental sees only R.
- THD of a voltage square wave: use the closed form √(Vo² − Vo1²)/Vo1; a truncated series underestimates it.
