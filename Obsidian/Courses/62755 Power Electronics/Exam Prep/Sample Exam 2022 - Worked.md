---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
exam: "62755 exam, 9 December 2022"
date: 2026-11-29
tags: [PowerElectronics, exam-prep, sample-exam, worked-solution]
---

# Sample exam 9-Dec-2022 — worked

> [!info] How this was made
> **Paper:** [[Courses/62755 Power Electronics/_Learn/Exam samples/Exam62755-9-912-2022.pdf|Exam62755-9-912-2022.pdf]] (6 questions, 20 % each, all aids, no internet). **No official solutions exist.** Every number comes from `5. Semester/Power Electronics/Exam/worked/Exam2022.m` (run headless 29-Nov-2026; figures in `Images/Sample Exams/`), cross-checked with the topic notes and the toolkit (`run_all_checks`: 173/173 pass).
> Where the question is ambiguous there is a yellow **Assumption** box: write that sentence on the paper, as the exam instructions ask.
> Toolkit: `5. Semester/Power Electronics/Exam/toolkit/` (T01 … T12). The 2023 paper is worked in [[Sample Exam 2023 - Worked]]; several questions are the same (Q1a/b, Q4a/b, Q5a/e).

```mermaid
flowchart LR
    Q1["Q1 General theory"] --- A["Topic 1, 2"]
    Q2["Q2 Diode bridge RLE"] --- B["Topic 3"]
    Q3["Q3 DC chopper RL"] --- C["Topic 5"]
    Q4["Q4 Square-wave inverter"] --- D["Topic 6"]
    Q5["Q5 Thyristors, controlled rectifier"] --- E["Topic 7"]
    Q6["Q6 Multilevel + controlled rectifier"] --- F["Topic 6, 7"]
```

---

## Question 1 — general theory

### 1a) Ideal vs practical switch · 1b) Protection
Identical to 2023 Q1a and Q1b: see [[Sample Exam 2023 - Worked#1a) Ideal vs practical switch]] and [[Sample Exam 2023 - Worked#1b) Protection against high current, high voltage, high temperature]] (source: [[Topic 1 - Introduction, Switches, Protection and Losses#2. The ideal switch (revision slides 13–16)]], §4).

### 1c) Silicon vs silicon carbide
→ [[Topic 1 - Introduction, Switches, Protection and Losses#7. Si vs SiC vs GaN (2022 Q1c)]]

| | Si | SiC |
|---|---|---|
| Band gap | 1.1 eV | ≈ 3.3 eV (wide band gap) |
| Breakdown field | ≈ 0.3 MV/cm | ≈ 10× higher → drift layer ~1/10 as thick for the same voltage → **much lower $R_{on}$** |
| Max junction temperature | 150–175 °C | 200 °C+ |
| Thermal conductivity | 1.5 W/(cm·K) | ≈ 3× better → smaller heat sink |
| Switching | bipolar Si devices have reverse recovery / tail current | SiC Schottky diodes and MOSFETs: practically **no reverse recovery** → low switching loss → higher $f_s$, smaller L and C |
| Cost / maturity | cheap, mature | more expensive |

Model sentence: *SiC's ten-times-higher critical field allows thinner, lower-resistance high-voltage devices that switch faster with almost no recovery charge and run hotter with better heat conduction; silicon's advantage is cost and maturity.*

### 1d) Diode characteristic, $V_{on}$ and $R_{on}$
→ [[Topic 2 - Power Diodes and Diode Circuits#1.1 From the exponential to a linear model: $V_{on}$ and $R_{on}$ (2022 Q1d)]] · toolkit `T02_diode_and_recovery` block A

$I_D = I_S\left(e^{V_D/(nV_T)} - 1\right)$ with n = 1, $I_S$ = 10⁻¹⁵ A, $V_T$ = 25 mV:

| V / V | 0 | 0.2 | 0.4 | 0.6 | 0.8 | 1.0 |
|---|---|---|---|---|---|---|
| I / A | 0 | 2.98 × 10⁻¹² | 8.89 × 10⁻⁹ | 2.65 × 10⁻⁵ | 0.0790 | 235.4 |

On linear axes the current is invisible up to about 0.75 V and then shoots up (the knee); on a log axis it is a straight line, one decade per 57.6 mV ($V_T\ln10$).

> [!warning] Assumption: where to linearise
> The exponential has no straight part, so $V_{on}$ and $R_{on}$ depend on the current range. I use the **secant through the two highest table points** (0.8 V and 1.0 V):

$$R_{on} = \frac{1.0 - 0.8}{235.4 - 0.079} = \mathbf{0.85\ m\Omega}, \qquad V_{on} = 0.8 - R_{on}\cdot0.079 \approx \mathbf{0.80\ V}$$

Alternative (tangent at an operating point, e.g. 10 A): $r_d = nV_T/I_Q$ = 2.5 mΩ, $V_{on} = V_Q - nV_T$ = 0.921 − 0.025 = 0.896 V. Remark: a real power diode has a much larger $R_{on}$ (bulk and contact resistance, not in the Shockley equation).

![[E22_Q1d.png]]

### 1e) Diode recovery time and why it matters
Same as 2023 Q1d(iv): see [[Sample Exam 2023 - Worked#1d) Reverse recovery with a softness factor]]. Definition: after the forward current is reversed, stored minority carriers keep the diode conducting backwards for $t_{rr} = t_a + t_b$, with peak $I_{RR} = t_a\,di/dt$ and charge $Q_{RR} \approx \tfrac12 I_{RR}t_{rr}$. Important because of recovery loss ($\approx Q_{RR}V_Rf_s$), the extra current peak in the switch that turns on, $L\,di/dt$ overvoltage/EMI at snappy recovery, and the limit it puts on the switching frequency.

---

## Question 2 — diode bridge with R-L-E
→ [[Topic 3 - Diode Rectifiers#3. Single-phase bridge with an RL + E load (Rev. slides 10–14)]] · toolkit `T03_rectifier_1ph`

> [!warning] Assumption
> $V_s$ = 230 V is the **rms** supply (as "230 V at 50 Hz" always means), $V_m = \sqrt2\cdot230$ = 325.3 V. Ideal diodes. The figure's R = 2.5 Ω, L = 6.5 mH, $V_x$ = E = 10 V are used in (c) and (d).

### 2a) L = 0, $V_x$ = 0 (pure R)
- $v_o = |v_s|$, full-wave rectified sine, $V_{dc} = 2V_m/\pi$ = **207.07 V**, ripple at 100 Hz.
- $i_o = v_o/R$, same shape: peak 130.1 A, $I_{dc}$ = **82.83 A**, $I_{rms}$ = 92 A.

### 2b) Diode currents
D1, D2 carry $i_o$ in the positive half cycle (half-sines, peak 130.1 A), D3, D4 in the negative one; each diode averages $I_{dc}/2$ = 41.4 A. The supply current is a sine in phase with $v_s$.

![[E22_Q2ab.png]]

### 2c) Steady-state $I_0$ at ωt = 0 (R-L-E)
$Z = \sqrt{R^2 + (\omega L)^2}$ = 3.228 Ω, $\theta = \tan^{-1}(\omega L/R)$ = 39.24°.

$$I_0 = \frac{\sqrt2V_s}{Z}\,\frac{1 + e^{-(R/L)(\pi/\omega)}}{1 - e^{-(R/L)(\pi/\omega)}}\sin\theta - \frac ER = \mathbf{62.53\ A}$$

Positive, so the current is **continuous** (check: $x = E/V_m$ = 0.031, far below the boundary 0.51 for θ = 39°). Extra: $i_o$ swings 47.5 … 105.6 A, $I_{dc}$ = 78.83 A, $I_{o,rms}$ = 81.46 A, $I_{D,av}$ = 39.41 A, $I_{D,rms}$ = 57.60 A, PF = 0.9275.

![[E22_Q2c.png]]

### 2d) PIV
Each pair of blocking diodes sees the full supply voltage: $PIV = V_m = \sqrt2\cdot230$ = **325.3 V**.

### 2e) Highly inductive load (motor)
→ [[Topic 3 - Diode Rectifiers#4. Highly inductive load (Rev. slide 16, A.3.2 / A 2.2)]]
- The load current is practically constant, $i_o = I_a$ (ripple-free). The output voltage is still $|v_s|$, $V_{dc} = 2V_m/\pi$ (no negative parts: diodes).
- Each diode carries a 180° rectangular block $I_a$; the **input current is a square wave** ±$I_a$ in phase with $v_s$.
- $I_{s1} = \dfrac{4I_a}{\pi\sqrt2} = 0.9003I_a$ → HF = **48.34 %**, DF = 1, PF = **0.9003** (distortion, not displacement, costs the PF).

### 2f) Impact of load inductance, $V_x$, source inductance
- **Load inductance:** smooths the load current (continuous, lower ripple, less harmonic current in the load), but turns the input current into a square-ish wave → more input harmonics; for small L/large E the current can become discontinuous.
- **$V_x$ (battery / back-emf E):** reduces the average current $I_{dc} = (V_{dc} - E)/R$; diodes only start conducting when $|v_s| > E$, so with a large E (x = E/V_m above the boundary) the current becomes **discontinuous** (conduction from α = sin⁻¹x to β).
- **Source (commutating) inductance $L_c$:** current cannot transfer instantly between diode pairs → **overlap angle μ** during which all four diodes conduct and $v_o = 0$ → average output reduced by $V_x = 4fL_cI_{dc}$ (single-phase bridge; 6 f L_c I_dc for three-phase), $\cos\mu = 1 - 2\omega L_cI_{dc}/V_m$; also softens the input current edges (less harmonic content) and causes notching of the supply voltage.

---

## Question 3 — DC chopper
→ [[Topic 5 - DC-DC Converters#4. Step-down chopper with an RL + E load (slides 10–14)]] · toolkit `T06_chopper` block B (column 3)

### 3a) Basic principle
→ [[Topic 5 - DC-DC Converters#1. The basic principle (2022 Q3a)]]
- A switch (MOSFET/IGBT) connects the dc source to the load for $t_1 = kT$, disconnects it for $(1-k)T$; a freewheeling diode $D_m$ carries the inductive load current while the switch is off.
- The output is a pulse train between $V_s$ and 0 with average $V_a = kV_s$ (step-down), rms $\sqrt kV_s$; L smooths the current.
- Control by PWM (constant f, vary k) or frequency modulation (vary f).

![[E22_Q3.png]]

$V_s$ = 230 V, R = 10 Ω, L = 10 mH, f = 10 kHz, k = 0.5, E = 0 → $T$ = 100 µs, $z = TR/L$ = 0.1.

| Part | Formula | Result |
|---|---|---|
| (b) $I_1$ | $\dfrac{V_s}{R}\dfrac{e^{kz}-1}{e^z-1} - \dfrac ER$ | **11.213 A** |
| (c) $I_2$ | $\dfrac{V_s}{R}\dfrac{e^{-kz}-1}{e^{-z}-1} - \dfrac ER$ | **11.787 A** |
| (d) max ripple | $I_2 - I_1$; k = 0.5 already the worst case, $=\dfrac{V_s}{R}\tanh\dfrac{R}{4fL}$ | **0.575 A** (≈ $V_s/4fL$ = 0.575 A) |
| (e) $I_a$ | $(kV_s - E)/R$ | **11.50 A** |
| (f) $R_i$ | $V_s/I_s$, $I_s$ = 5.751 A ≈ $kI_a$ | **39.99 Ω** (≈ 40 Ω) |

> [!warning] Assumption for (f)
> $R_i = V_s/I_s$ with $I_s$ the average **source** current. The revision slide writes $R_i = V_s/I_a = R/k$, which is only true for a pure R load (there $I_s = I_a$); with that reading you would get 20 Ω. Say which one you use.

### 3g) Inductance where the current becomes discontinuous

> [!warning] Three readings: give the first, mention the others
> 1. **Exact model (the slide's condition):** discontinuity starts when $I_1 = 0$, i.e. $\dfrac{E}{V_s} = \dfrac{e^{kz}-1}{e^z-1}$. With **E = 0** the left side is 0 and the right side is positive for every finite L, so **the current is continuous for every L > 0; there is no finite critical inductance** ($I_1$ = 0.154 A even at L = 100 µH).
> 2. **Linear-ripple (regulator) approximation**, current touches zero when $\Delta I = 2I_a$: $L_c = \dfrac{(1-k)R}{2f}$ = **250 µH**. (The exact model still gives $I_1$ = 2.74 A at 250 µH: the straight-line approximation is rough when $L/R$ is not ≫ T.)
> 3. **If E > 0 was intended** (Rashid's example 5.2 has E = 5 V): solve $\dfrac{e^{kz}-1}{e^z-1} = E/V_s$ for z, then $L = TR/z$ (toolkit T06, `fzero` line).

### 3h) Quadrant operation, physical meaning
→ [[Topic 5 - DC-DC Converters#6. Quadrants and the four-quadrant DC drive (slides 21–27)]]
The quadrant is the sign pair (load voltage, load current) the converter can deliver. Power $p = v_Li_L$: in **Q1 and Q3** power flows from the source into the load (motoring, forward/reverse), in **Q2 and Q4** it flows back from the load into the source (regenerative braking). A first-quadrant chopper can only drive; a two-quadrant converter can also brake (current reverses, D1/S4 return the energy); the four-quadrant H-bridge can drive and brake in both directions of rotation. See the quadrant chart in [[Sample Exam 2023 - Worked#3a) Four-quadrant converter driving a machine]].

---

## Question 4 — single-phase inverter
→ [[Topic 6 - Inverters]] · toolkit `T08_inverter_1ph` block B (column 3)

### 4a) Output current with complementary 50 Hz gating · 4b) Power-quality techniques
Identical to 2023 Q4a/Q4b: see [[Sample Exam 2023 - Worked#4a) Output current with complementary 50 Hz, 50 % gating]] and [[Sample Exam 2023 - Worked#4b) Modulation techniques to improve the power quality]]. With the R load of part (c) the current is simply a square wave ±$V_s/R$ in phase with the voltage. For "the available techniques" also list output filters (LC / C tuned below the LOH) and multilevel inverters.

### 4c) R = 5 Ω, $V_s$ = 48 V

> [!warning] Assumption: full bridge or half bridge
> The figure is the full bridge with Q1&Q2 and Q3&Q4 driven as pairs → output ±$V_s$. **Main answer: full bridge.** The question text is copied from Assignment 6.1 (half bridge, ±$V_s/2$), so the half-bridge numbers are given as the alternative.

| Part | Full bridge (answer) | Half bridge (alternative) |
|---|---|---|
| (1) $V_{o1} = \dfrac{4V_{sq}}{\pi\sqrt2}$ | **43.22 V** | 21.61 V |
| (2) $P_o = V_{sq}^2/R$ | **460.8 W** | 115.2 W |
| (3) transistor average / peak ($I_p = V_{sq}/R$, conducts half the period) | **4.8 A / 9.6 A** | 2.4 A / 4.8 A |
| (4) peak reverse blocking voltage | **48 V** | 48 V |
| (5) $I_s = P_o/V_s$ | **9.6 A** | 2.4 A |
| (6) THD $= \sqrt{V_o^2 - V_{o1}^2}/V_{o1}$ | **48.34 %** | same |
| (7) DF $= \sqrt{\sum (V_n/n^2)^2}/V_{o1}$ | **3.80 %** | same |
| (8) LOH, HF | **3rd harmonic, HF₃ = 33.33 %** (DF₃ = 3.70 %) | same |

($V_{sq}$ = height of the square wave: 48 V full bridge, 24 V half bridge.)

---

## Question 5 — thyristors and controlled rectifiers
→ [[Topic 7 - Thyristors and Controlled Rectifiers]]

### 5a) Basic operation, difference from a diode
Same as 2023 Q4d: see [[Sample Exam 2023 - Worked#4d) Thyristor basics, difference from a diode]].

### 5b) Turn-on mechanisms
→ [[Topic 7 - Thyristors and Controlled Rectifiers#3. Turn-on mechanisms (Rev. slides 8–9) — 2022 Q5b]]
1. **Gate current** (the normal way): forward biased + positive gate–cathode pulse.
2. **High forward voltage** $V_{AK} > V_{BO}$ (avalanche of J2; may be destructive).
3. **dv/dt**: a fast-rising $V_{AK}$ drives a charging current through the J2 capacitance, $i = C_J\,dv/dt$, which acts as gate current.
4. **Temperature**: leakage rises with temperature until $\alpha_1 + \alpha_2 \to 1$ (thermal runaway, avoided).
5. **Light**: photons create electron–hole pairs (used on purpose in LASCRs).

### 5c) SCR, TRIAC, DIAC, GTO
→ [[Topic 7 - Thyristors and Controlled Rectifiers#5. The thyristor family (Rev. slides 12–20) — 2022 Q5c]]

| Device | Gate | Turn-on | Turn-off | Conducts | Use |
|---|---|---|---|---|---|
| **SCR** | yes | positive gate pulse | only when $i < I_H$ (natural/forced commutation) | one direction | rectifiers, HVDC |
| **TRIAC** | yes | positive **or** negative gate pulse, either polarity of $V_{MT2-MT1}$ | at the current zero | **both directions** (antiparallel SCRs) | ac phase control (dimmers, heaters) |
| **DIAC** | **no** | when the breakover voltage is exceeded, either polarity | when the current falls | both directions | trigger for TRIAC gates |
| **GTO** | yes | positive gate pulse | **negative gate pulse** (gate turn-off) | one direction | forced-commutation converters without commutation circuits |

### 5d) Function of the circuit in Figure Q5.d
→ [[Topic 7 - Thyristors and Controlled Rectifiers#6.3 The 2022 Q5d circuit]]

It is **thyristor protection** (Rashid's di/dt-protection figure):
- **$L_s$** in series limits the rate of rise of the anode current at turn-on, $di/dt = V_s/L_s$, so the conduction has time to spread over the junction (no hot spot).
- **$D_m$** (freewheeling diode) carries the inductive load current when $T_1$ turns off, so the stored energy does not force a voltage spike across $T_1$.
- **$R_2$–$C_2$** is an RC snubber: limits dv/dt and damps the ringing of $L_s$ with the circuit capacitance at turn-off; $R_2$ limits the capacitor discharge current into $T_1$ at the next turn-on.

> [!warning] Assumption
> The figure is not explained on the slides; the $R_2$–$C_2$ role above is the standard reading. The core of the answer is "$L_s$ = di/dt protection, $D_m$ = freewheeling".

### 5e) How different DC levels are produced
Same as 2023 Q3d(i): see [[Sample Exam 2023 - Worked#3d) Controlled rectifier]]. In short: firing at α cuts the front of each half-sine; $V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha)$ with R only, $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$ with continuous current (negative for α > 90°: inversion).

### 5f) α = 30°, $V_s$ = 220 V, R = 10 Ω, L = 0, E = 0
→ toolkit `T11_thyristor_controlled` block D

> [!warning] Assumption
> 220 V rms secondary (1:1), $V_m$ = 311.1 V. L = 0, so the current stops at each zero crossing.

T1, T2 fire at 30°, T3, T4 at 210°. $v_o$ is zero from 0 to 30°, jumps to $V_m\sin30°$ = 155.6 V, follows the sine to zero at 180°, repeats.

$$V_{dc} = \frac{V_m}{\pi}(1 + \cos30^\circ) = \mathbf{184.80\ V},\qquad V_{rms} = \mathbf{216.81\ V},\qquad I_{dc} = 18.48\ \text{A}$$

![[E22_Q5f.png]]

---

## Question 6 — multilevel inverter and controlled rectifier

### 6a) 5-level inverter from cascaded inverters
→ [[Topic 6 - Inverters#8.3 Cascaded H-bridge (slides 51–55)]]
Two H-bridges per phase, each with its own separate dc source $V_{dc}$, outputs in series: $m = 2s + 1 = 5$ levels, $0, \pm V_{dc}, \pm2V_{dc}$. Each bridge outputs $+V_{dc}$, 0 or $-V_{dc}$; bridge 1 is on from $\alpha_1$ to $\pi - \alpha_1$ (and negative from $\pi + \alpha_1$ to $2\pi - \alpha_1$), bridge 2 likewise with $\alpha_2 > \alpha_1$. The sum is a staircase; $v = \sum \frac{4V_{dc}}{n\pi}(\cos n\alpha_1 + \cos n\alpha_2)\sin n\omega t$. Same picture as the 7-level one in [[Sample Exam 2023 - Worked#3c) 7-level cascaded inverter]] with one step less.

### 6b) Gating sequence of the 5-level diode-clamped leg
→ [[Topic 6 - Inverters#8.1 Diode-clamped (neutral-point-clamped) (slides 36–41)]] · toolkit `T10_multilevel` block B

Rules: four switches are always on; $(S_{ak}, S'_{ak})$ are complementary; each switch turns on and off once per cycle.

| Output $v_{aN}$ (from the bottom rail) | referred to the middle node | $S_{a1}$ | $S_{a2}$ | $S_{a3}$ | $S_{a4}$ | $S'_{a1}$ | $S'_{a2}$ | $S'_{a3}$ | $S'_{a4}$ |
|---|---|---|---|---|---|---|---|---|---|
| $V_{dc}$ | $+V_{dc}/2$ | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| $3V_{dc}/4$ | $+V_{dc}/4$ | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 |
| $V_{dc}/2$ | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 |
| $V_{dc}/4$ | $-V_{dc}/4$ | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | $-V_{dc}/2$ | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |

> [!warning] Assumption
> AC zero = the middle capacitor node ($V_3$ in the figure); switching angles $\alpha_1 < \alpha_2$ per quarter wave (the plot uses 15° and 40° as an example).

Gate signals over one cycle: **$S_{a1}$ on from $\alpha_2$ to $\pi - \alpha_2$; $S_{a2}$ on from $\alpha_1$ to $\pi - \alpha_1$; $S_{a3}$ on except from $\pi + \alpha_1$ to $2\pi - \alpha_1$; $S_{a4}$ on except from $\pi + \alpha_2$ to $2\pi - \alpha_2$**; each $S'_{ak}$ is the inverse.

![[E22_Q6b.png]]

### 6c) Full converter, 220 V 50 Hz, transformer 2:1, α = π/4, ripple-free $I_a$
→ [[Topic 7 - Thyristors and Controlled Rectifiers#9.2 Highly inductive load, continuous current (Rev. slides 26–29)]] · toolkit `T11_thyristor_controlled` block C2

> [!warning] Assumption
> "Turns ratio 2:1" = $N_p:N_s$ (step-down), so the secondary is $V_s$ = 110 V rms, $V_m$ = 155.6 V. (If 220 V were the secondary: $V_{dc}$ = 140.1 V; if 2:1 meant step-up to 440 V: 280.1 V. The ratios HF, DF, PF do not depend on this.)

| Part | Formula | Result |
|---|---|---|
| (1) $V_{dc}$ | $\dfrac{2V_m}{\pi}\cos\alpha$ | **70.03 V** |
| (2) $V_{rms}$ | $V_m/\sqrt2 = V_s$ (continuous current) | **110 V** |
| (3) HF of the input current | $\sqrt{(I_s/I_{s1})^2 - 1}$, $I_{s1} = \dfrac{4I_a}{\pi\sqrt2}$ | **48.34 %** |
| (4) DF | $\cos\phi_1 = \cos\alpha$ | **0.7071** |
| (5) PF | $\dfrac{I_{s1}}{I_s}\cos\alpha = \dfrac{2\sqrt2}{\pi}\cos\alpha$ | **0.6366** (lagging) |

---

## Numbers at a glance

| Q | Answer |
|---|---|
| 1d | I(0.8 V) 0.0790 A, I(1 V) 235.4 A; $V_{on}$ ≈ 0.80 V, $R_{on}$ ≈ 0.85 mΩ (secant 0.8–1.0 V) |
| 2a | $V_{dc}$ 207.07 V, $I_{dc}$ 82.83 A |
| 2c | $I_0$ = 62.53 A (continuous) |
| 2d | PIV 325.3 V |
| 3 | $I_1$ 11.213 A, $I_2$ 11.787 A, ΔI 0.575 A, $I_a$ 11.50 A, $R_i$ 39.99 Ω, (g) no finite L with E = 0 (linear approx. 250 µH) |
| 4c | full bridge: $V_{o1}$ 43.22 V, $P_o$ 460.8 W, $I_Q$ 4.8/9.6 A, $V_{BR}$ 48 V, $I_s$ 9.6 A, THD 48.34 %, DF 3.80 %, LOH 3rd (HF 33.3 %) |
| 5f | $V_{dc}$ 184.80 V, $V_{rms}$ 216.81 V |
| 6c | $V_{dc}$ 70.03 V, $V_{rms}$ 110 V, HF 48.34 %, DF 0.7071, PF 0.6366 |
