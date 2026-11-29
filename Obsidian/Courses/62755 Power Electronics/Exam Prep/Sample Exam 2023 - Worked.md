---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
exam: "62755 Final Exam, 8 December 2023"
date: 2026-11-29
tags: [PowerElectronics, exam-prep, sample-exam, worked-solution]
---

# Sample exam 8-Dec-2023 — worked

> [!info] How this was made
> **Paper:** [[Courses/62755 Power Electronics/_Learn/Exam samples/62755 Final Exam.pdf|62755 Final Exam.pdf]] (4 questions, 25 % each, all aids, no internet). There are **no official solutions**, so every number here comes from the MATLAB script `5. Semester/Power Electronics/Exam/worked/Exam2023.m` (run headless 29-Nov-2026; the figures in `Images/Sample Exams/` are made by the same run) and is cross-checked against the topic notes and the toolkit (`run_all_checks`: 173/173 pass).
> The exam text says: *"If anything is unclear, write down which assumption(s) you made."* Every place where that matters is a yellow **Assumption** box below. Copy those sentences onto the paper.
> Toolkit: `5. Semester/Power Electronics/Exam/toolkit/` (T01 … T12).

```mermaid
flowchart LR
    Q1["Q1 Devices<br/>switch, protection,<br/>rms/avg, recovery"] --- T1["Topic 1, 2"]
    Q2["Q2 Diode rectifier<br/>1-ph bridge R load,<br/>C filter, 3-ph bridge"] --- T3["Topic 3"]
    Q3["Q3 Mixed<br/>4-quadrant, chopper RLE,<br/>7-level, controlled rect."] --- T5["Topic 5, 6, 7"]
    Q4["Q4 Inverter<br/>square wave, modulation,<br/>RLC load, thyristor"] --- T6["Topic 6, 7"]
```

---

## Question 1 — devices

### 1a) Ideal vs practical switch
→ [[Topic 1 - Introduction, Switches, Protection and Losses#2. The ideal switch (revision slides 13–16)]] and §3.

| | Ideal switch | Practical switch |
|---|---|---|
| On state | $V_{ON} = 0$, $R_{ON} = 0$, any current | drop ≈ 1–3 V (or $R_{ON}$) → **conduction loss** $P_{ON}$; limited current rating |
| Off state | blocks any voltage, zero leakage | finite breakdown voltage $V_{BR}$, small leakage current |
| Switching | instantaneous | finite $t_{on} = t_d + t_r$, $t_{off} = t_s + t_f$; v and i overlap → **switching loss** $\propto f_s$ → limits $f_s$ |
| Control | zero drive power, turn-on and turn-off by a short pulse | needs gate/base drive power; some devices cannot be turned off by the gate (SCR) |
| Stress | infinite dv/dt, di/dt, I²t | limited dv/dt, di/dt (→ snubbers), I²t (→ fuse), safe operating area |
| Heat | zero thermal resistance | finite $R_{JC}$ etc. → needs a heat sink; $T_J \le$ 150–200 °C |

Sketch: during turn-on the current ramps up while the voltage falls; $p = vi$ makes a triangle at each edge; a small rectangle of conduction loss in between (Topic 1 §3).

### 1b) Protection against high current, high voltage, high temperature
→ [[Topic 1 - Introduction, Switches, Protection and Losses#4. Protection: high current, high voltage, high temperature]]

- **High current:** fast semiconductor **fuse** in series, chosen so $I^2t_{fuse} < I^2t_{device}$; **current sensing** (shunt, Hall, desaturation detection) that turns the gate off within µs (transistors, GTO); **crowbar** thyristor that shorts the supply so the fuse/breaker clears; a small **series inductor** limits di/dt.
- **High voltage:** **RC snubber** across the device limits dv/dt and the turn-off overshoot; **clamps** (MOV / TVS across the supply, RCD clamp across the device); **freewheeling diode** across inductive loads; choose $V_{rating}$ ≈ 1.5–2× the working voltage; sharing resistors/capacitors for series devices.
- **High temperature:** **heat sink** sized with $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$, thermal paste to cut $R_{CS}$, fan/liquid cooling; **temperature sensor** (NTC) with derating or shutdown; reduce losses (lower $f_s$, soft switching, snubbers).

### 1c) rms and average of the pulse current
→ [[Topic 1 - Introduction, Switches, Protection and Losses#6. Average, RMS and form factor of current waveforms]] · toolkit `T01_waveforms_rms_avg`

> [!warning] Assumption: the figure and the numbers disagree
> The text gives $T_0$ = 10 ms and $T$ = 20 ms, i.e. **one half-sine pulse of width $T_0$ per period $T$** (Rashid's ch. 1 waveform). The figure, however, draws the pulses back to back (two pulses inside one $T$), which is a full-wave rectified sine. I answer with the text (reading A) and give the figure's reading (B) as well.

Reading A, $i = I_p\sin(\pi t/T_0)$ for $0 \le t \le T_0$, zero for the rest of $T$:

$$I_{AVG} = \frac{1}{T}\int_0^{T_0} I_p\sin\frac{\pi t}{T_0}dt = \frac{2I_pT_0}{\pi T} = \frac{2\cdot100\cdot10}{\pi\cdot20} = \mathbf{31.83\ A}$$

$$I_{RMS} = \sqrt{\frac1T\int_0^{T_0} I_p^2\sin^2\frac{\pi t}{T_0}dt} = I_p\sqrt{\frac{T_0}{2T}} = 100\sqrt{\frac{10}{40}} = \mathbf{50.0\ A}$$

Reading B (figure as drawn): $I_{AVG} = 2I_p/\pi$ = **63.66 A**, $I_{RMS} = I_p/\sqrt2$ = **70.71 A**.

![[E23_Q1c.png]]

### 1d) Reverse recovery with a softness factor
→ [[Topic 2 - Power Diodes and Diode Circuits#2. Reverse recovery (slides 9–11)]] · toolkit `T02_diode_and_recovery` block B

> [!warning] Assumption
> Softness factor $SF = t_b/t_a$ (Rashid), with $t_{rr} = t_a + t_b$ and a triangular reverse-current pulse, so $Q_{RR} = \tfrac12 I_{RR}t_{rr}$.

$$t_a = \frac{t_{rr}}{1 + SF} = \frac{6}{1.5} = 4\ \mu s, \qquad t_b = 2\ \mu s$$

- (i) $I_{RR} = t_a\,\dfrac{di}{dt} = 4\cdot10^{-6}\cdot80\cdot10^{6} = $ **320 A**
- (ii) $Q_{RR} = \tfrac12 I_{RR}t_{rr} = \tfrac12\cdot320\cdot6\cdot10^{-6} = $ **960 µC**
  (If SF were ignored, $t_a \approx t_{rr}$: 480 A and 1440 µC. The question gives SF so that you don't.)
- (iii) The plot: forward current falls at 80 A/µs, crosses zero at t = 0, keeps falling to −320 A at $t_a$ = 4 µs, then recovers to ≈ 0 at $t_{rr}$ = 6 µs. The shaded triangle is $Q_{RR}$.

![[E23_Q1d.png]]

- (iv) Effect of the reverse recovery time:
  - the diode conducts **backwards with reverse voltage across it** → recovery loss ≈ $Q_{RR}V_Rf_s$, growing with switching frequency;
  - $I_{RR}$ flows through the switch that is turning on → extra current peak and turn-on loss in that switch;
  - a snappy end of $I_{RR}$ (small SF) gives $L\,di/dt$ voltage spikes, ringing and EMI → snubber needed;
  - it limits the switching frequency: $t_{rr}$ must be small compared with the period → fast-recovery, Schottky or SiC diodes in choppers/inverters; slow diodes are fine at 50 Hz.

---

## Question 2 — diode rectifier

### 2a) Bridge with R = 10 Ω, $V_m$ = 230 V
→ [[Topic 3 - Diode Rectifiers#2. Single-phase rectifiers with a resistive load (Rev. slides 6–8)]] (§2.3 is this exact question) · toolkit `T03_rectifier_1ph` block A

> [!warning] Assumption
> $V_m$ = 230 V is the **peak** secondary voltage (the figure labels $v_s = V_m\sin\omega t$). All seven answers are ratios except the PIV, so they do not change if 230 V were rms; only the PIV would become 325.3 V. Ideal diodes.

$$V_{dc} = \frac{2V_m}{\pi} = 146.42\ \text{V},\quad V_{rms} = \frac{V_m}{\sqrt2} = 162.63\ \text{V},\quad I_{dc} = 14.64\ \text{A},\quad I_{rms} = 16.26\ \text{A}$$

$$P_{dc} = V_{dc}I_{dc} = 2144\ \text{W}, \qquad P_{ac} = V_{rms}I_{rms} = 2645\ \text{W}$$

| # | Quantity | Formula | Result |
|---|---|---|---|
| 1 | efficiency | $\eta = P_{dc}/P_{ac}$ | **81.06 %** |
| 2 | form factor | $FF = V_{rms}/V_{dc}$ | **1.1107** |
| 3 | ripple factor | $RF = \sqrt{FF^2 - 1}$ | **48.34 %** |
| 4 | TUF | $P_{dc}/(V_sI_s)$, $V_s = V_m/\sqrt2$, $I_s = I_{rms}$ (bridge) | **0.8106** |
| 5 | PIV of D1 | $V_m$ (the two conducting diodes clamp the other pair to $v_s$) | **230 V** |
| 6 | CF of the input current | $I_{s,pk}/I_s = (V_m/R)/(V_m/(\sqrt2R))$ | **1.414** |
| 7 | input PF | $P_{ac}/(V_sI_s)$ | **1.0** |

(Rashid prints RF = 48.2 % because he rounds FF to 1.11.)

### 2b) Diode currents, output voltage and current
→ [[Topic 3 - Diode Rectifiers#2.1 The three circuits]]

- Positive half cycle: D1 and D2 conduct, D3 and D4 block; negative half cycle: D3 and D4 conduct.
- $v_o = |v_s|$, $i_o = |v_s|/R$: a full-wave rectified sine with ripple at 2f = 100 Hz.
- Each diode current is a half-sine of peak $V_m/R$ = 23 A every other half cycle ($I_{D,av}$ = 7.32 A).
- The input current $i_s = v_s/R$ is a pure sine in phase with $v_s$ (hence PF = 1).

![[E23_Q2b.png]]

### 2c) With a smoothing capacitor
→ [[Topic 3 - Diode Rectifiers#7.2 C filter (Problem 2.7, old slides 35–36)]] · toolkit `T05_rectifier_filters` block B

- The capacitor charges to $V_m$ at each peak (diodes conduct only for a short window before the peak), then discharges through R with time constant RC until the next half-sine climbs above it.
- Output: a DC level just below $V_m$ with a sawtooth-like ripple $V_{r(pp)} \approx \dfrac{V_m}{2fRC}$, $V_{dc} \approx V_m - \dfrac{V_m}{4fRC}$.
- Price: tall, narrow diode current pulses → high crest factor, poor PF.
- Example only (C not given; with C = 10 mF): $V_{r(pp)}$ = 23 V, $V_{dc}$ = 218.5 V.

![[E23_Q2c.png]]

### 2d) Three-phase bridge
→ [[Topic 3 - Diode Rectifiers#6. Three-phase bridge rectifier (Rev. slides 22–28)]] · toolkit `T04_rectifier_3ph`

- Top diodes D1, D3, D5: the one on the **most positive** phase conducts. Bottom diodes D4, D6, D2: the one on the **most negative** phase conducts.
- So $v_o$ = (highest phase) − (lowest phase) = the largest line-to-line voltage: six 60° caps of the line voltage per cycle (**6-pulse**, ripple at 6f = 300 Hz), $V_{dc} = \dfrac{3\sqrt3}{\pi}V_m = 1.654V_m$ (V_m = peak phase voltage), ripple factor only 4 %.
- Each diode conducts **120°**; conduction pairs in sequence D1-D2, D3-D2, D3-D4, D5-D4, D5-D6, D1-D6, changing every 60°.
- With R load the line current is two 120° blocks per cycle (positive through D1, negative through D4) shaped like the line voltage; PIV = $\sqrt3V_m$.

![[E23_Q2d.png]]

---

## Question 3

### 3a) Four-quadrant converter driving a machine
→ [[Topic 5 - DC-DC Converters#6. Quadrants and the four-quadrant DC drive (slides 21–27)]]

H-bridge (S1/D1 top-left, S4/D4 bottom-left, S3/D3 top-right, S2/D2 bottom-right) with the machine (R, L, back-emf E) between the two midpoints. Speed ∝ E ∝ $v_L$ sign, torque ∝ $i_L$.

```mermaid
quadrantChart
    title Load voltage vs load current
    x-axis "i_L < 0" --> "i_L > 0"
    y-axis "v_L < 0" --> "v_L > 0"
    quadrant-1 I forward motoring - S1 chops and D4 freewheels
    quadrant-2 II forward braking - S4 chops and D1 returns energy
    quadrant-3 III reverse motoring - S3 chops and D2 freewheels
    quadrant-4 IV reverse braking - S2 chops and D3 returns energy
```

- **I** (v +, i +): power source → machine, forward motoring.
- **II** (v +, i −): current reversed, the machine is a generator; its kinetic energy goes back to $V_s$ through D1 (regenerative braking, forward speed).
- **III** (v −, i −): reverse motoring. **IV** (v −, i +): reverse braking.
- Physical meaning: the quadrant = direction of power flow $p = v_Li_L$; Q1/Q3 motoring, Q2/Q4 braking. Never turn on both switches of one leg (shoot-through): dead time.

### 3b) Chopper into R-L-E
→ [[Topic 5 - DC-DC Converters#4. Step-down chopper with an RL + E load (slides 10–14)]] · toolkit `T06_chopper` block B (column 1)

$V_s$ = 220 V, R = 10 Ω, L = 15 mH, f = 50 kHz, k = 0.8, E = 20 V → $T$ = 20 µs, $z = TR/L$ = 0.01333.

| Part | Formula | Result |
|---|---|---|
| (i) $I_1$ | $\dfrac{V_s}{R}\dfrac{e^{kz} - 1}{e^z - 1} - \dfrac ER$ | **15.577 A** |
| (ii) $I_2$ | $\dfrac{V_s}{R}\dfrac{e^{-kz} - 1}{e^{-z} - 1} - \dfrac ER$ | **15.623 A** |
| (iii) ripple at k = 0.8 | $I_2 - I_1$ | **46.9 mA** |
| (iii) maximum ripple (k = 0.5) | $\dfrac{V_s}{R}\tanh\dfrac{R}{4fL} \approx \dfrac{V_s}{4fL}$ | **73.3 mA** |
| (iv) $I_a$ | $\dfrac{kV_s - E}{R}$ | **15.60 A** |
| (v) $I_o$ | exact $\sqrt{\frac1T\int i^2dt}$ (≈ $I_a$, ripple tiny) | **15.60 A** |
| (vi) $R_i$ | $V_s/I_s$, $I_s = \frac1T\int_0^{kT}i_1dt$ = 12.48 A ≈ $kI_a$ | **17.63 Ω** |
| (vii) continuity | $x = E/V_s$ = 0.0909 vs $\dfrac{e^{kz}-1}{e^z-1}$ = 0.799 | $x < 0.799$ → **continuous** |

For (vii) also: the current would only become discontinuous ($I_1 = 0$) below L = **16.7 µH**; 15 mH is ~900× more.

> [!warning] Assumptions
> - "Maximum peak-to-peak ripple" read two ways: the ripple at this duty cycle (46.9 mA) and Rashid's worst case over k (k = 0.5, 73.3 mA). Both given.
> - $R_i = V_s/I_s$ with $I_s$ the average **source** current (the switch current; the diode carries the rest). The revision slide's $R_i = V_s/I_a$ is the R-load form (there $I_s = I_a$); used here it would give 14.10 Ω.
> - Ideal switch and diode.

### 3c) 7-level cascaded inverter
→ [[Topic 6 - Inverters#8.3 Cascaded H-bridge (slides 51–55)]] · toolkit `T10_multilevel` block C

- **Three H-bridges** per phase, each with its own separate dc source $V_{dc}$ (battery, PV, fuel cell), ac outputs **in series**: $v_{an} = v_1 + v_2 + v_3$. Levels: $m = 2s + 1 = 7$ → $0, \pm V_{dc}, \pm2V_{dc}, \pm3V_{dc}$.
- Each bridge gives $+V_{dc}$ (S1, S2 on), $0$ (S1, S3 or S2, S4 on), or $-V_{dc}$ (S3, S4 on).
- Bridge k switches in at angle $\alpha_k$ and out at $180° - \alpha_k$ (quarter-wave symmetry), giving a staircase that approximates the sine; the angles are chosen to set the fundamental and/or cancel harmonics:
$$v_{an} = \sum_{n\ \text{odd}}\frac{4V_{dc}}{n\pi}\left(\cos n\alpha_1 + \cos n\alpha_2 + \cos n\alpha_3\right)\sin n\omega t$$
- Example (my angles, equal-area rule $\alpha_k = \sin^{-1}\frac{k - 0.5}{3}$ = 9.59°, 30°, 56.44°, $V_{dc}$ = 100 V): fundamental 306.2 V peak, THD 12.2 %.

![[E23_Q3c.png]]

### 3d) Controlled rectifier
→ [[Topic 7 - Thyristors and Controlled Rectifiers#9. Single-phase full converter (Rev. slides 26–31, lecture slides 31–36)]] · toolkit `T11_thyristor_controlled`

**(i) Different DC levels:** T1+T2 are fired at ωt = α in the positive half cycle and T3+T4 at π + α in the negative one. Delaying the firing removes the front of each half-sine, so the average output falls as α grows:
- R load (current stops at each zero crossing): $V_{dc} = \dfrac{V_m}{\pi}(1 + \cos\alpha)$, from $2V_m/\pi$ (α = 0) down to 0 (α = 180°).
- Highly inductive load (continuous current, the thyristors keep conducting into the negative half cycle until the next pair fires): $V_{dc} = \dfrac{2V_m}{\pi}\cos\alpha$: positive for α < 90° (rectifier), **negative for α > 90°** (inverter mode, power back to the ac side if E drives the current) → two-quadrant operation.

**(ii) α = 45°, $V_s$ = 220 V, R = 10 Ω, L = 0, E = 0:**

> [!warning] Assumption
> 220 V is the rms secondary voltage (1:1 transformer), $V_m = \sqrt2\cdot220$ = 311.1 V. With L = 0 the current is discontinuous: the R-load formulas apply.

$$V_{dc} = \frac{V_m}{\pi}(1 + \cos45^\circ) = \mathbf{169.06\ V},\qquad V_{rms} = \frac{V_m}{\sqrt2}\sqrt{\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)} = \mathbf{209.77\ V},\qquad I_{dc} = 16.91\ \text{A}$$

The waveform: zero from 0 to 45°, jumps to $V_m\sin45°$ = 220 V at the firing instant, follows the sine down to zero at 180°, and repeats every half cycle.

![[E23_Q3d.png]]

---

## Question 4

### 4a) Output current with complementary 50 Hz, 50 % gating
→ [[Topic 6 - Inverters#3. Single-phase full bridge (H-bridge) (slides 10–11)]]

> [!warning] Assumption: which transistors switch together
> The figure is the full bridge with a split dc link. "Complementary signals to Q1&Q2 and Q3&Q4" is read as Rashid's full bridge: **Q1 and Q2 (diagonal) on together** for the first half period → $v_{ab} = +V_s$; **Q3 and Q4 on** for the second → $v_{ab} = -V_s$. (If only one leg switched against the midpoint 0 it would be a half bridge with $\pm V_s/2$.)

- Output voltage: a 50 Hz **square wave** ±$V_s$.
- **R load:** the current is a square wave in phase with the voltage, ±$V_s/R$; only the transistors conduct.
- **RL load:** the current cannot jump; each half period it rises/falls **exponentially** with τ = L/R toward ±$V_s/R$, giving a triangular-ish wave lagging the voltage. Right after each voltage reversal the current still flows in the old direction **through the feedback diodes** (D3, D4 or D1, D2), returning energy to the dc source, until it crosses zero and the transistors take over.
- **RLC load (part c):** near resonance the current is almost a sine at 50 Hz (the series LC filters the harmonics).

![[E23_Q4a.png]]

### 4b) Modulation techniques to improve the power quality
→ [[Topic 6 - Inverters#5. Voltage control of single-phase inverters (slides 21–25)]], §6–7

Pick three (one paragraph each):
1. **Sinusoidal PWM (SPWM):** compare a sinusoidal reference (amplitude $A_r$, $f_0$) with a triangular carrier ($A_c$, $f_c$); the pulse widths follow the sine. $M = A_r/A_c$ sets the fundamental ($V_{o1} = MV_s/\sqrt2$ for M ≤ 1), $m_f = f_c/f_0$ pushes the harmonics up to around $m_f$, $2m_f$, … where a small filter removes them. Low-order harmonics vanish.
2. **Multiple-pulse (uniform) PWM:** p equal pulses per half cycle, width δ set by M; output $V_o = V_s\sqrt{p\delta/\pi}$; the harmonics move to higher order than single-pulse control.
3. **Harmonic elimination (selected notches):** place notches at angles $\alpha_1, \alpha_2, …$ in each quarter wave so chosen harmonics are zero, e.g. two notches remove the 3rd and 5th ($\alpha_1$ = 23.6°, $\alpha_2$ = 33.3°).
4. (also acceptable) **Space-vector PWM** for three-phase (15.5 % more output than SPWM), **modified SPWM** (carrier only in the first and last 60° of each half cycle), **multilevel** output.

### 4c) Full bridge into R = 10 Ω, L = 50 mH, C = 200 µF, 50 Hz, $V_s$ = 230 V
→ [[Topic 6 - Inverters#3.1 RLC load (Assignment 6.3 = 4.3; both exams' Q4c)]] · toolkit `T08_inverter_1ph` block A

> [!warning] Assumptions
> Full-bridge square wave ±230 V (as in 4a). Series RLC load. Harmonics summed to n = 1999 for the rms/THD. "Peak transistor current" given two ways: Rashid's conservative sum of the harmonic peaks up to n = 9, and the true peak of the summed waveform.

$\omega L$ = 15.71 Ω and $1/\omega C$ = 15.92 Ω at 50 Hz: almost **series resonance**, so the fundamental sees nearly only R.

**(i) Fourier series:**
$$i_o(t) = \sum_{n = 1,3,5,\dots}\frac{4V_s}{n\pi Z_n}\sin(n\omega t - \theta_n),\qquad Z_n = \sqrt{R^2 + \left(n\omega L - \frac{1}{n\omega C}\right)^2},\quad \theta_n = \tan^{-1}\frac{n\omega L - 1/(n\omega C)}{R}$$

| n | $V_n$ peak (V) | $Z_n$ (Ω) | $\theta_n$ | $I_n$ peak (A) |
|---|---|---|---|---|
| 1 | 292.85 | 10.00 | −1.19° | 29.28 |
| 3 | 97.62 | 43.00 | 76.55° | 2.270 |
| 5 | 58.57 | 76.02 | 82.44° | 0.770 |
| 7 | 41.84 | 108.15 | 84.69° | 0.387 |
| 9 | 32.54 | 139.96 | 85.90° | 0.232 |

$$i_o(t) \approx 29.28\sin(\omega t + 1.19^\circ) + 2.27\sin(3\omega t - 76.55^\circ) + 0.77\sin(5\omega t - 82.44^\circ) + 0.39\sin(7\omega t - 84.69^\circ) + \dots\ \text{A}$$

- (ii) $I_{o1} = 29.28/\sqrt2$ = **20.70 A**
- (iii) $I_o = \sqrt{\sum I_n^2/2}$ = 20.78 A → $THD = \sqrt{I_o^2 - I_{o1}^2}/I_{o1}$ = **8.37 %**
- (iv) $P_0 = I_o^2R$ = **4316 W**, $P_{01} = I_{o1}^2R$ = **4286 W**
- (v) $I_s = P_0/V_s$ = **18.77 A**
- (vi) each transistor conducts half the time: $I_{Q,rms} = I_o/\sqrt2$ = **14.69 A**; peak: Rashid's sum of peaks to n = 9 = **32.94 A**, true peak of $i_o(t)$ = **29.27 A**. (The current lags slightly at the 3rd harmonic, so the diodes conduct for about 0.27 ms after each voltage reversal.)

![[E23_Q4c.png]]

### 4d) Thyristor basics, difference from a diode
→ [[Topic 7 - Thyristors and Controlled Rectifiers#1. Structure and static characteristic (Rev. slides 2–6)]], §2–4

- Four layers p-n-p-n, three junctions J1–J3, terminals A, K and **gate G**.
- Reverse biased: blocks (like a diode). **Forward biased: also blocks** (J2 reverse biased) until a gate pulse is applied (or $V_{BO}$ is exceeded, dv/dt, temperature, light).
- Gate pulse → regenerative action of the two-transistor model ($\alpha_1 + \alpha_2 \to 1$) → latches on once the anode current exceeds the latching current $I_L$; the gate can then be removed. Drop ≈ 1 V.
- Turns off only when the current falls below the holding current $I_H$ (line or forced commutation) and is held there for $t_q$; the gate cannot turn it off (except GTO).
- **Difference from a diode:** a diode conducts as soon as it is forward biased (uncontrolled); a thyristor conducts only after it is fired, so the **instant** of conduction (firing angle α) is controlled → controllable average output. Both are turned off by the circuit, not by a control signal.

---

## Numbers at a glance

| Q | Answer |
|---|---|
| 1c | 31.83 A avg, 50.0 A rms (reading B: 63.66 / 70.71 A) |
| 1d | $I_{RR}$ 320 A, $Q_{RR}$ 960 µC |
| 2a | η 81.06 %, FF 1.1107, RF 48.34 %, TUF 0.8106, PIV 230 V, CF 1.414, PF 1 |
| 3b | $I_1$ 15.577 A, $I_2$ 15.623 A, ΔI 46.9 mA (max 73.3 mA), $I_a$ = $I_o$ 15.60 A, $R_i$ 17.63 Ω, continuous |
| 3d | $V_{dc}$ 169.06 V, $V_{rms}$ 209.77 V |
| 4c | $I_{o1}$ 20.70 A, THD 8.37 %, $P_0$ 4316 W, $P_{01}$ 4286 W, $I_s$ 18.77 A, $I_Q$ 14.69 A rms, peak 32.94 / 29.27 A |
