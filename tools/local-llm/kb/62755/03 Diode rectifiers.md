# 62755 Power Electronics: diode rectifiers, single- and three-phase, filters, overlap (Topic 3)

## Rectifier performance parameters: definitions
type: table
keywords: performance parameters, efficiency, rectification ratio, form factor, ripple factor, transformer utilization factor, TUF, displacement factor, harmonic factor, power factor, crest factor, PIV, Vdc, Vrms, Pdc, Pac
source: Topic 3 §1 (Rev. slides 3–5)

| Quantity | Formula | Ideal |
|---|---|---|
| Average output | $V_{dc} = \frac1T\int v_0\,dt$, $I_{dc} = V_{dc}/R$ | — |
| rms output | $V_{rms} = \sqrt{\frac1T\int v_0^2dt}$, $I_{rms} = V_{rms}/R$ | — |
| DC / AC power | $P_{dc} = V_{dc}I_{dc}$, $P_{ac} = V_{rms}I_{rms}$ | — |
| Efficiency (rectification ratio) | $\eta = P_{dc}/P_{ac}$ | 100 % |
| AC component | $V_{ac} = \sqrt{V_{rms}^2 - V_{dc}^2}$ | 0 |
| Form factor | $FF = V_{rms}/V_{dc}$ | 1 |
| Ripple factor | $RF = V_{ac}/V_{dc} = \sqrt{FF^2 - 1}$ | 0 |
| Transformer utilization factor | $TUF = P_{dc}/(V_sI_s)$ ($V_s$, $I_s$ rms secondary) | 1 |
| Displacement factor | $DF = \cos\phi$, φ between $v_s$ and fundamental of $i_s$ | 1 |
| Harmonic factor (THD) | $HF = \sqrt{(I_s/I_{s1})^2 - 1}$ | 0 |
| Power factor | $PF = (I_{s1}/I_s)\cos\phi$ (R load: $P_{ac}/(V_sI_s)$) | 1 |
| Crest factor | $CF = I_{s(peak)}/I_s$ | √2 (sine) |
| PIV | peak inverse voltage across one diode | — |

η here is not a loss efficiency: ideal diodes lose nothing; η < 1 only says part of the load power comes from the ripple.

## Single-phase rectifiers with R load: comparison table
type: table
keywords: half-wave rectifier, full-wave centre-tap, centre-tapped transformer, bridge rectifier, single-phase table, efficiency 81 %, 40.5 %, TUF 0.8106, 0.5732, 0.2866, PIV 2Vm, ripple frequency
source: Topic 3 §2.2 (Rev. slides 6–8)

$V_m$ = peak secondary voltage (per half winding for the centre tap), $I_m = V_m/R$.

| | Half wave | Full wave, centre tap | Full wave, bridge |
|---|---|---|---|
| Diodes | 1 | 2 | 4 |
| $V_{dc}$ | $V_m/\pi = 0.318V_m$ | $2V_m/\pi = 0.6366V_m$ | $0.6366V_m$ |
| $V_{rms}$ | $0.5V_m$ | $0.7071V_m$ | $0.7071V_m$ |
| η | 40.5 % | 81.06 % ($8/\pi^2$) | 81.06 % |
| FF | 1.571 | 1.1107 | 1.1107 |
| RF | 121 % | 48.34 % | 48.34 % |
| TUF | 0.2866 | 0.5732 | 0.8106 |
| PIV per diode | $V_m$ | $2V_m$ | $V_m$ |
| Input current | half-sine (contains DC) | sine (primary) | sine |
| CF of input current | 2 | √2 | √2 |
| PF (R load) | 0.707 | 1.0 | 1.0 |
| Ripple frequency | f | 2f | 2f |

Centre-tap TUF is lower because two half-windings each carry a half-wave current ($I_s = I_m/2$): twice the copper.

## How to solve: single-phase bridge with R load (η, FF, RF, TUF, PIV, CF, PF)
type: recipe
keywords: bridge rectifier resistive load, full-wave rectifier calculation, efficiency, form factor, ripple factor, TUF, PIV, crest factor, power factor, seven quantities
source: Topic 3 §2.3; Sample Exam 2023 Q2a; toolkit T03 block A

**Recognise it by:** "single-phase bridge (or centre tap) with transformer, R load, $V_m$ or $V_s$ given: find efficiency, FF, RF, TUF, PIV, CF of input current, input PF".

**Steps:**
1. Decide peak or rms: $V_m = \sqrt2V_s$. State it.
2. $V_{dc} = 2V_m/\pi$, $V_{rms} = V_m/\sqrt2$; $I_{dc} = V_{dc}/R$, $I_{rms} = V_{rms}/R$.
3. η = $V_{dc}I_{dc}/(V_{rms}I_{rms})$ = 81.06 %; FF = $V_{rms}/V_{dc}$ = 1.1107; RF = $\sqrt{FF^2 - 1}$ = 48.34 %.
4. Bridge: secondary carries the load current, $I_s = I_{rms}$, $V_s = V_m/\sqrt2$ → TUF = $P_{dc}/(V_sI_s)$ = 0.8106. (Centre tap: 0.5732.)
5. PIV = $V_m$ (bridge), $2V_m$ (centre tap).
6. CF = $I_{s,peak}/I_s = (V_m/R)/(V_m/(\sqrt2R))$ = 1.414.
7. PF = $P_{ac}/(V_sI_s)$ = 1.0.

**Check:** all ratios are independent of $V_m$ and R; only voltages, currents, powers and PIV change.

**Example:** $V_s$ = 120 V rms, R = 8 Ω → $V_m$ = 169.7 V, $V_{dc}$ = 108.04 V, $I_{dc}$ = 13.50 A, $V_{rms}$ = 120 V, $I_{rms}$ = 15 A, $P_{dc}$ = 1459 W, $P_{ac}$ = 1800 W, η = 81.06 %, FF 1.1107, RF 48.34 %, TUF 0.8106, PIV = **169.7 V**, CF 1.414, PF 1.0.

**MATLAB:** `Vdc = 2*Vm/pi; Vrms = Vm/sqrt(2); eta = Vdc^2/Vrms^2; TUF = (Vdc^2/R)/(Vrms*Vrms/R)`

## Single-phase bridge: which diodes conduct, and the waveforms
type: concept
keywords: bridge conduction, D1 D2 conduct, D3 D4 conduct, output voltage waveform, diode current waveform, input current sine, full-wave rectified, sketch rectifier waveforms, most positive point rule
source: Topic 3 §2.1; Sample Exam 2023 Q2b, 2022 Q2a–b

- Rule: the diode on the **most positive** point (top group) and the one on the **most negative** point (bottom group) conduct.
- $0 < \omega t < \pi$ ($v_s > 0$): D1 and D2 conduct, current D1 → R → D2; D3, D4 reverse biased with $-v_s$.
- $\pi < \omega t < 2\pi$ ($v_s < 0$): D3 and D4 conduct; current through R in the same direction; D1, D2 block $|v_s|$.
- $v_0 = |V_m\sin\omega t|$: full-wave rectified sine, ripple at 2f = 100 Hz. With R load $i_0 = v_0/R$ has the same shape.
- Each diode carries a half-sine of peak $V_m/R$ every other half cycle; diode average = $I_{dc}/2$.
- Input current $i_s$ is a full sine in phase with $v_s$ (positive half via D1/D2, negative via D3/D4) → PF = 1 for R load.
- With an RL(E) load: each pair carries a 180° slice of the (continuous) load current, switching at the zero crossings of $v_s$.

## Fourier series of the full-wave rectified output
type: formula
keywords: Fourier series rectifier output, even harmonics, second harmonic, 100 Hz ripple, harmonic amplitude 4Vm/(3pi), RL load harmonic current, superposition
source: Topic 3 §2.4 (Rev. slide 7)

**Formula:** $v_0 = \dfrac{2V_m}{\pi} - \dfrac{4V_m}{\pi}\sum_{n=2,4,6}\dfrac{\cos n\omega t}{(n-1)(n+1)}$, so harmonic n has peak $V_n = \dfrac{4V_m}{\pi(n^2 - 1)}$.
(plain: Vn = 4*Vm/(pi*(n^2-1)), n = 2, 4, 6, ...)

**RL load (superposition):** $I_n = \dfrac{V_n}{\sqrt{R^2 + (n\omega L)^2}}$, phase $\theta_n = \tan^{-1}(n\omega L/R)$; dc current $V_{dc}/R$.

**Rules:** only even harmonics; the 2nd (2f) dominates: $V_2 = 4V_m/(3\pi) = 0.4244V_m$; filter design uses only n = 2.

**Example:** $V_m$ = 169.7 V → $V_2$ = 72.0 V, $V_4$ = 14.4 V, $V_6$ = 6.17 V (peaks).

## Single-phase bridge with R-L-E load: continuous current I_0
type: formula
keywords: RLE load, battery charger, DC motor, back emf, continuous current, I0, current at omega t = 0, load angle theta, load impedance Z, steady state rectifier current
source: Topic 3 §3.1 (Rev. slides 10–14); toolkit T03 block B

**Formula:** $Z = \sqrt{R^2 + (\omega L)^2}$, $\theta = \tan^{-1}(\omega L/R)$
$I_0 = \dfrac{\sqrt2V_s}{Z}\sin\theta\,\dfrac{1 + e^{-(R/L)(\pi/\omega)}}{1 - e^{-(R/L)(\pi/\omega)}} - \dfrac ER$ (continuous if $I_0 \ge 0$)
$i_0(\omega t) = \dfrac{\sqrt2V_s}{Z}\sin(\omega t - \theta) + \left(I_0 + \dfrac ER + \dfrac{\sqrt2V_s}{Z}\sin\theta\right)e^{-\frac{R}{\omega L}\omega t} - \dfrac ER$, $0 \le \omega t \le \pi$
(plain: I0 = sqrt(2)*Vs/Z*sin(th)*(1+exp(-R/L*pi/w))/(1-exp(-R/L*pi/w)) - E/R)

**Symbols:** $V_s$ = **rms** supply; E = battery/back-emf (V); θ = load angle; $I_0$ = current at ωt = 0 and ωt = π (steady state).

**Derived:** $I_{dc} = (2\sqrt2V_s/\pi - E)/R$ (continuous: L has zero average voltage); $I_{D(av)} = I_{dc}/2$; $I_{o(rms)}$ by integration, $I_{D(rms)} = I_{o(rms)}/\sqrt2$; $PF = \dfrac{I_{o(rms)}^2R + EI_{dc}}{V_sI_{o(rms)}}$ ($I_s = I_{o(rms)}$).

## How to solve: single-phase bridge with R-L-E load (I_0, diode currents, PF, PIV)
type: recipe
keywords: RLE rectifier calculation, battery charging rectifier, I0 at wt=0, diode average current, diode rms current, output rms current, input power factor, PIV, continuous conduction check
source: Topic 3 §3.1–3.2; Sample Exam 2022 Q2c–d; Assignment 2.1; toolkit T03 block B

**Recognise it by:** "bridge rectifier, load R in series with L and battery E, $V_s$ at 50 Hz: find the current at ωt = 0, average/rms diode current, rms output current, PF, PIV".

**Steps:**
1. $\omega = 2\pi f$, $Z = \sqrt{R^2 + (\omega L)^2}$, $\theta = \tan^{-1}(\omega L/R)$.
2. $I_0$ from the boxed formula (needs $e^{-(R/L)(\pi/\omega)}$). If $I_0 \ge 0$ → continuous; if negative → use the discontinuous method.
3. $I_{dc} = (2\sqrt2V_s/\pi - E)/R$, $I_{D(av)} = I_{dc}/2$.
4. $I_{o(rms)} = \sqrt{\frac1\pi\int_0^\pi i_0^2\,d(\omega t)}$ (numerically; ≈ $I_{dc}$ when ripple is small), $I_{D(rms)} = I_{o(rms)}/\sqrt2$.
5. $PF = (I_{o(rms)}^2R + EI_{dc})/(V_sI_{o(rms)})$.
6. PIV = $\sqrt2V_s$ (the battery does not change it).

**Check:** $I_{dc}$ must lie between min and max of $i_0$; PF ≈ 0.9–0.95.

**Example:** $V_s$ = 120 V, 50 Hz, R = 4 Ω, L = 10 mH, E = 20 V → Z = 5.086 Ω, θ = 38.15°, $e^{-(R/L)(\pi/\omega)}$ = 0.01832, $I_0$ = **16.38 A** (continuous; $i_0$ swings 11.47–30.96 A), $I_{dc}$ = 22.01 A, $I_{D(av)}$ = **11.00 A**, $I_{o(rms)}$ = **23.06 A**, $I_{D(rms)}$ = **16.31 A**, PF = **0.928**, PIV = **169.7 V**.

**MATLAB:** toolkit `T03_rectifier_1ph` block B (`integral` over 0…π).

## How to solve: continuity boundary and discontinuous current (α, β)
type: recipe
keywords: discontinuous current, continuity boundary, critical battery ratio, x = E/Vm, conduction angle, alpha, beta, extinction angle, transcendental equation, fzero
source: Topic 3 §3.3–3.4; toolkit T03 blocks B and C

**Recognise it by:** "is the load current continuous?", or large E / small L; asks for when conduction starts and stops.

**Steps:**
1. $x = E/V_m = E/(\sqrt2V_s)$.
2. Boundary: continuous if $x < \sin\theta\cos\theta\,\dfrac{1 + e^{-\pi/\tan\theta}}{1 - e^{-\pi/\tan\theta}}$ (equivalent to $I_0 \ge 0$). Values: θ = 0 → 0 (pure R: any battery makes it discontinuous), θ = 30° → 0.437, θ → 90° → 0.637.
3. If discontinuous: conduction starts at $\alpha = \sin^{-1}x$.
4. β from $\sin(\beta - \theta) + \left(\dfrac{x}{\cos\theta} - \sin(\alpha - \theta)\right)e^{(\alpha - \beta)/\tan\theta} - \dfrac{x}{\cos\theta} = 0$ (solve with `fzero`, β in radians in the exponent).
5. $I_{D(av)} = \frac1{2\pi}\int_\alpha^\beta i_0\,d(\omega t)$, $I_{D(rms)} = \sqrt{\frac1{2\pi}\int_\alpha^\beta i_0^2\,d(\omega t)}$ with $i_0 = \frac{\sqrt2V_s}{Z}\sin(\omega t - \theta) + \left[\frac ER - \frac{\sqrt2V_s}{Z}\sin(\alpha - \theta)\right]e^{(\alpha - \omega t)/\tan\theta} - \frac ER$.

**Slide β table (degrees):** θ = 30°: x = 0 → 210, 0.2 → 197, 0.4 → 183, 0.5 → 175, 0.6 → 167, 0.8 → 147, 1.0 → 90. θ = 60°: x = 0 → 244, 0.4 → 205, 0.6 → 183.

**Example:** $V_s$ = 120 V, 50 Hz, R = 2 Ω, θ = 30° (L = 3.68 mH), x = 0.5 (E = 84.85 V): boundary at 30° is 0.437, and 0.5 > 0.437 → **discontinuous**. α = 30°, β = **175.2°**, $I_{D(av)}$ = **8.04 A**, $I_{D(rms)}$ = **14.58 A**. (With x = 0.4 < 0.437 the current would be continuous: use the $I_0$ method instead.)

## How to solve: highly inductive load (ripple-free current), HF and PF
type: recipe
keywords: highly inductive load, ripple-free current, motor load, constant load current Ia, square wave input current, harmonic factor 48.34 %, power factor 0.9003, displacement factor 1
source: Topic 3 §4 (Rev. slide 16); Assignment 2.2; Sample Exam 2022 Q2e; toolkit T03 block D

**Recognise it by:** "the load (motor) is highly inductive / the load current is ripple-free $I_a$: find HF, DF, PF of the input current, sketch".

**Steps:**
1. $\omega L \gg R$ → $i_0 = I_a$ constant; $v_0 = |v_s|$ still, $V_{dc} = 2V_m/\pi$.
2. Each diode pair carries $I_a$ for 180° → input current is a **square wave** ±$I_a$ in phase with $v_s$.
3. $I_s = I_a$; fundamental $I_{s1} = \dfrac{4I_a}{\pi\sqrt2} = 0.9003I_a$; harmonics $I_{sn} = I_{s1}/n$ (odd n).
4. HF = $\sqrt{(I_s/I_{s1})^2 - 1}$ = **48.34 %**.
5. φ = 0 → DF = 1; PF = $(I_{s1}/I_s)\cos\phi$ = **0.9003**.
6. Diode ratings: $I_{D(av)} = I_a/2$, $I_{D(rms)} = I_a/\sqrt2$, peak $I_a$.

**Check:** PF < 1 with zero phase shift: the loss is all distortion.

**Example:** $I_a$ = 25 A → $I_{s1}$ = 22.51 A, $I_{s3}$ = 7.50 A, HF 48.34 %, PF 0.9003; each diode 12.5 A average, 17.68 A rms.

## q-phase star (multiphase half-wave) rectifier
type: formula
keywords: star rectifier, multiphase rectifier, q-phase, three-phase half-wave, six-phase, Vdc = Vm q/pi sin(pi/q), ripple frequency qf, diode rms current star
source: Topic 3 §5 (Rev. slides 18–21); toolkit T04 block B

**Formula:** $V_{dc} = V_m\dfrac q\pi\sin\dfrac\pi q$, $V_{rms} = V_m\sqrt{\dfrac q{2\pi}\left(\dfrac\pi q + \tfrac12\sin\dfrac{2\pi}q\right)}$, $I_s = I_m\sqrt{\dfrac1{2\pi}\left(\dfrac\pi q + \tfrac12\sin\dfrac{2\pi}q\right)}$
(plain: Vdc = Vm*q/pi*sin(pi/q))

**Symbols:** q = number of phases (one diode each, cathodes joined); $V_m$ = peak **phase** voltage; $I_m = V_m/R$ = peak diode current; $I_s$ = rms current of one diode = one secondary winding = $I_{rms,load}/\sqrt q$.

**Rules:** each diode conducts $2\pi/q$; ripple at $qf$; output harmonics only at n = q, 2q, … with peak $2V_{dc}/(n^2 - 1)$. $V_{dc}/V_m$: q = 2 → 0.637, 3 → 0.827, 6 → 0.955, 12 → 0.989. PIV: $\sqrt3V_m$ for q = 3, $2V_m$ for even q. The secondaries carry DC (transformer saturation), so the star is rarely used alone.

**Example:** q = 3, $V_m$ = 200 V, R = 10 Ω → $V_{dc}$ = 165.4 V, $V_{rms}$ = 168.1 V, η = 96.77 %, FF = 1.0166, RF = 18.27 %, $I_m$ = 20 A, $I_s$ = 9.71 A, TUF = 0.664, PIV = 346.4 V.

**Traps:** the revision slide writes $I_s = V_{rms}/R$ at the end: that is the load current; per diode divide by √q.

## Three-phase bridge rectifier, R load: formulas
type: formula
keywords: three-phase bridge, six-pulse rectifier, 3-phase full-wave, Vdc = 1.654 Vm, 1.35 VLL, diode rms 0.5518 Im, line current 0.7804 Im, TUF 0.954, ripple 300 Hz, PIV sqrt3 Vm
source: Topic 3 §6 (Rev. slides 22–25); toolkit T04 block A

**Formula:** $V_{dc} = \dfrac{3\sqrt3}{\pi}V_m = 1.654V_m = \dfrac{3\sqrt2}{\pi}V_{LL} = 1.35V_{LL}$, $V_{rms} = \sqrt{\tfrac32 + \tfrac{9\sqrt3}{4\pi}}\,V_m = 1.6554V_m$
$I_m = \sqrt3V_m/R$, $I_{D(av)} = I_{dc}/3$, $I_{D(rms)} = 0.5518I_m$, $I_s$ (line) $= \sqrt2I_{D(rms)} = 0.7804I_m$
(plain: Vdc = 3*sqrt(3)/pi*Vm; Vrms = Vm*sqrt(1.5 + 9*sqrt(3)/(4*pi)))

**Symbols:** $V_m$ = peak **phase** voltage; $V_{LL}$ = rms line voltage; $I_m$ = peak load = peak diode current.

**Standard results:** η = 99.83 %, FF = 1.0009, RF = 4.2 %, TUF = 0.954, PF ≈ 0.956, PIV = $\sqrt3V_m$ (line peak), ripple at 6f = 300 Hz, output ≥ $1.5V_m$.

**Fourier:** $v_0 = 0.9549V_{m,LL}\left(1 + \tfrac2{35}\cos6\omega t - \tfrac2{143}\cos12\omega t + \dots\right)$, $V_{m,LL} = \sqrt3V_m$ (the slide writes $V_m$ here; it must be the line peak). 6th harmonic peak = $2V_{dc}/35$.

## How to solve: three-phase bridge with R load
type: recipe
keywords: three-phase bridge calculation, six-pulse R load, efficiency 99.8 %, ripple factor 4 %, TUF, PIV, peak diode current, average diode current, line current rms
source: Topic 3 §6; Problem 3.4; toolkit T04 block A

**Recognise it by:** "three-phase bridge, R load, line voltage (or $V_{dc}$ and $I_{dc}$) given: find η, FF, RF, TUF, PIV, diode currents".

**Steps:**
1. Get the peak phase voltage: $V_m = \sqrt2V_{LL}/\sqrt3$ (or $V_m = V_{dc}/1.654$).
2. $V_{dc} = 1.654V_m$, $V_{rms} = 1.6554V_m$, $I_{dc} = V_{dc}/R$, $I_{rms} = V_{rms}/R$.
3. η = $P_{dc}/P_{ac}$, FF, RF as usual.
4. $I_m = \sqrt3V_m/R$; $I_{D(av)} = I_{dc}/3$; $I_{D(rms)} = 0.5518I_m$; line rms $I_s = 0.7804I_m$.
5. TUF = $P_{dc}/(3V_{ph}I_s)$ with $V_{ph} = V_m/\sqrt2$.
6. PIV = $\sqrt3V_m$ = peak line voltage.

**Check:** η ≈ 99.8 %, RF ≈ 4.2 %, TUF ≈ 0.954 for every R load.

**Example:** $V_{LL}$ = 400 V rms, R = 20 Ω → $V_m$ = 326.6 V, $V_{dc}$ = **540.2 V**, $I_{dc}$ = 27.01 A, $V_{rms}$ = 540.7 V, η = 99.82 %, FF = 1.0009, RF = 4.20 %, $I_m$ = 28.28 A, $I_{D(av)}$ = 9.00 A, $I_{D(rms)}$ = 15.61 A, $I_s$ = 22.07 A, TUF = 0.954, PIV = **565.7 V**. 6th harmonic: 30.9 V peak at 300 Hz.

## Three-phase bridge: conduction sequence and waveforms
type: concept
keywords: three-phase bridge operation, conduction sequence, D1 D2 D3 D4 D5 D6, 120 degrees per diode, 60 degree intervals, envelope of line voltages, sketch three-phase rectifier, line current waveform
source: Topic 3 §6; Sample Exam 2023 Q2d

- Top diodes D1 (a), D3 (b), D5 (c): the one on the **most positive** phase conducts. Bottom diodes D4 (a), D6 (b), D2 (c): the one on the **most negative** phase conducts.
- So the output = highest phase − lowest phase = the **largest line-to-line voltage**: six 60° caps per period (6-pulse), ripple at 6f = 300 Hz, never below $1.5V_m$.
- Each diode conducts **120°**; each pair 60°. Sequence: **D1-D2, D3-D2, D3-D4, D5-D4, D5-D6, D1-D6**, then repeat. Numbering = order of conduction.
- $v_{ab} = \sqrt3V_m\sin(\omega t + 30°)$; D1-D6 ($v_{ab}$) is largest from ωt = 30° to 90°.
- R load: each diode current is a 120° block made of two 60° caps; line current $i_a = i_{D1} - i_{D4}$: positive 120° hump, 60° zero, negative 120° hump, 60° zero.
- Highly inductive load: line current = 120° rectangular blocks ±$I_a$.
- Compared with single-phase bridge (η 81 %, RF 48 %): nearly pure DC (η 99.8 %, RF 4 %) without a filter.

## How to solve: three-phase bridge with R-L-E load
type: recipe
keywords: three-phase RLE load, three-phase battery charger, I0 three-phase, 60 degree pulse, pi/3 to 2pi/3, three-phase diode current rms, power factor three-phase rectifier
source: Topic 3 §6.1 (Rev. slides 26–28); Assignment 2.3; toolkit T04 block C

**Recognise it by:** "three-phase bridge, R, L, E load, rms line voltage $V_{ab}$: find $I_0$, diode currents, PF".

**Steps:**
1. Analyse one 60° pulse, $\pi/3 \le \omega t \le 2\pi/3$, where $v_0 = \sqrt2V_{ab}\sin\omega t$.
2. $Z = \sqrt{R^2 + (\omega L)^2}$, $\theta = \tan^{-1}(\omega L/R)$, $e = e^{-(R/L)(\pi/(3\omega))}$.
3. $I_0 = \dfrac{\sqrt2V_{ab}}{Z}\dfrac{\sin(2\pi/3 - \theta) - \sin(\pi/3 - \theta)e}{1 - e} - \dfrac ER$ (continuous if ≥ 0).
4. $I_{dc} = (1.35V_{ab} - E)/R$; $I_{D(av)} = I_{dc}/3$.
5. $I_{o(rms)}$ by integrating $i_0^2$ over the pulse; $I_{D(rms)} = I_{o(rms)}/\sqrt3$; line rms $I_s = \sqrt2I_{D(rms)}$.
6. $PF = \dfrac{I_{o(rms)}^2R + EI_{dc}}{\sqrt3V_{ab}I_s}$.
7. Boundary: continuous if $x = E/(\sqrt2V_{ab}) < $ about 0.866 (θ = 0) to 0.955 (θ → 90°): only a battery near the line peak can interrupt it.

**Example:** $V_{ab}$ = 400 V, 50 Hz, R = 5 Ω, L = 5 mH, E = 100 V → Z = 5.241 Ω, θ = 17.44°, $I_0$ = **86.55 A**, $I_{dc}$ = 88.04 A, $I_{D(av)}$ = **29.35 A**, $I_{o(rms)}$ = 88.06 A, $I_{D(rms)}$ = **50.84 A**, $I_s$ = 71.90 A, PF = **0.955**.

## How to solve: diode ratings for a rectifier (average, rms, peak current, PIV)
type: recipe
keywords: diode rating, choose diode, average diode current, rms diode current, peak diode current, PIV, ripple-free load, three-phase bridge diode ratings
source: Topic 3 §7 (Problem 2.5); toolkit T04

**Recognise it by:** "determine the ratings of the diodes" for a given rectifier and load current.

**Steps (ripple-free load current $I_{dc}$):**
1. Three-phase bridge: each diode conducts 120° → $I_{D(av)} = I_{dc}/3$, $I_{D(rms)} = I_{dc}/\sqrt3$, $I_{peak} = I_{dc}$, PIV = $\sqrt3V_m = \sqrt3\sqrt2V_{ph}$.
2. Single-phase bridge: 180° → $I_{D(av)} = I_{dc}/2$, $I_{D(rms)} = I_{dc}/\sqrt2$, peak $I_{dc}$, PIV = $V_m$ (centre tap $2V_m$).
3. R load: use the half-sine/cap shapes (single-phase: average $I_m/\pi$, rms $I_m/2$ per diode; three-phase: $0.5518I_m$ rms).
4. Add margin (voltage rating 1.5–2× PIV).

**Example:** three-phase bridge, ripple-free 100 A, 230 V rms phase → $I_{D(av)}$ = **33.3 A**, $I_{D(rms)}$ = **57.7 A**, peak 100 A, PIV = √3·√2·230 = **563.4 V**.

## How to solve: series inductor (L) filter for a ripple-current spec
type: recipe
keywords: L filter, series inductor filter, choke, ripple current, Iac/Idc, second harmonic, inductive filter design
source: Topic 3 §7.1 (Problem 2.6); toolkit T05 block A

**Recognise it by:** "single-phase full-wave rectifier, R load, find the series inductance so that the ac (ripple) current is below x % of $I_{dc}$".

**Steps:**
1. Keep only the 2nd harmonic: $V_2/\sqrt2$ rms over $V_{dc}$ = $\sqrt2/3$.
2. $\dfrac{I_{ac}}{I_{dc}} = \dfrac{\sqrt2}{3}\dfrac{R}{\sqrt{R^2 + (2\omega L)^2}}$.
3. Solve: $\sqrt{R^2 + (2\omega L)^2} = \dfrac{\sqrt2R}{3\cdot\text{ratio}}$ → $L = \dfrac{\sqrt{(\sqrt2R/(3\cdot\text{ratio}))^2 - R^2}}{2\omega}$.

**Check:** L filters only make sense with low-resistance loads (large R → henries).

**Example:** 50 Hz, R = 200 Ω, $I_{ac} < 10$ % of $I_{dc}$ → $\sqrt2\cdot200/0.3$ = 942.8 Ω → L = $\sqrt{942.8^2 - 200^2}/(2\cdot314.16)$ = **1.47 H**.

**MATLAB:** `L = sqrt((sqrt(2)/(3*ratio)*R)^2 - R^2)/(2*w)`

## How to solve: smoothing capacitor (C filter), ripple and waveform
type: recipe
keywords: C filter, smoothing capacitor, reservoir capacitor, capacitor filter, peak-to-peak ripple, Vr(pp) = Vm/(2fRC), ripple factor capacitor, charging current pulses, sketch capacitor filter waveform
source: Topic 3 §7.2 (Problem 2.7); Sample Exam 2023 Q2c; toolkit T05 block B

**Recognise it by:** "a capacitor is connected across the load of the bridge: sketch the output / find C for ripple factor x / find $V_{dc}$".

**Steps:**
1. Capacitor charges to $V_m$ at each peak, then discharges through R for ≈ T/2 = 1/(2f) (f = supply frequency).
2. $V_{r(pp)} \approx \dfrac{V_m}{2fRC}$; $V_{dc} \approx V_m - \dfrac{V_{r(pp)}}2 = V_m\left(1 - \dfrac1{4fRC}\right)$.
3. $RF = \dfrac{1}{\sqrt2(4fRC - 1)}$ → $C = \dfrac{1 + 1/(\sqrt2RF)}{4fR}$.
4. Diodes conduct only from $\sin^{-1}(V_{o,min}/V_m)$ to ≈ 90°: short, tall current pulses → high CF, poor PF.
5. Sketch: $v_0$ follows the half-sine up to $V_m$, then decays exponentially (τ = RC) until the next half-sine catches it: sawtooth ripple just below $V_m$.

**Check:** a second ripple factor $RF_v = V_{r(pp)}/V_m$ (peak-peak over peak) also exists: say which you use.

**Example:** $V_s$ = 230 V, 50 Hz, R = 100 Ω, RF = 3 % → C = **1229 µF**, $V_{r(pp)}$ = 26.5 V, $V_{dc}$ = **312.0 V**; diodes conduct from 66.7° to 90° each half cycle.

**MATLAB:** `C = (1 + 1/(sqrt(2)*RF))/(4*f*R); Vdc = Vm - Vm/(4*f*R*C)`

## How to solve: LC filter design and critical inductance
type: recipe
keywords: LC filter, Ce, Le, capacitor shunts harmonic, X_Ce = Z/10, ripple factor LC filter, critical inductance, continuous inductor current, Lcr
source: Topic 3 §7.3 (A.3.4 / Assignment 2.4); toolkit T05 block C

**Recognise it by:** "design an LC filter (Le, Ce) for a single-phase bridge with RL load so that the ripple factor is x %; check continuity".

**Steps:**
1. Rule: $X_{Ce} = |Z_{load}(2\omega)|/10$ → $C_e = \dfrac{10}{2\omega\sqrt{R^2 + (2\omega L)^2}}$.
2. Ripple: $RF = \dfrac{\sqrt2/3}{(2\omega)^2L_eC_e - 1}$ → $L_e = \dfrac{1 + \sqrt2/(3RF)}{(2\omega)^2C_e}$.
3. Critical inductance (slide form, $x = 2/\pi$): $L_{cr} = \dfrac{\pi R}{2\omega}\left[\sqrt{1 - x^2} + x\left(\dfrac2\pi - \dfrac\pi2\right)\right] = 0.1765\dfrac{\pi R}{2\omega}$. $L_e > L_{cr}$ → continuous.
4. General x = $V_{dc}/V_m$: $L_e = V_mk(x)/(\omega I_{dc})$ with $k(x) = \sqrt{1 - x^2} + x(2/\pi - \pi/2)$.

**Check:** the textbook rule of thumb $L_{crit} = R/(3\omega)$ is larger than the slide's exact value; quote the slide's and mention the other.

**Example:** R = 20 Ω, L = 5 mH, 50 Hz, RF = 5 % → $C_e$ = **786 µF**, $L_e$ = **33.6 mH**, $L_{cr}$ = 17.6 mH (rule of thumb 21.2 mH) → continuous.

## How to solve: source inductance, commutation overlap and output voltage drop
type: recipe
keywords: source inductance, commutating inductance, leakage inductance, overlap angle, mu, commutation, voltage drop Vx, 6 f Lc Idc, 4 f Lc Idc, regulation, notching
source: Topic 3 §8 (Rev. slides 32–33); Problem 2.9; toolkit T05 block D

**Recognise it by:** "the supply has inductance $L_c$ per phase: find the drop in output voltage / the overlap angle".

**Steps:**
1. Each commutation the current moves 0 → $I_{dc}$ through $L_c$: lost volt-seconds $L_cI_{dc}$.
2. Three-phase bridge (6 commutations): $V_x = 6fL_cI_{dc}$. Single-phase bridge (current reverses ±$I_{dc}$ twice per period): $V_x = 4fL_cI_{dc}$.
3. Output: $V_{dc} = V_{dc0} - V_x$.
4. Overlap angle: three-phase $\cos\mu = 1 - \dfrac{2\omega L_cI_{dc}}{\sqrt3V_m}$; single-phase $\cos\mu = 1 - \dfrac{2\omega L_cI_{dc}}{V_m}$ ($V_m$ = peak phase voltage).

**Check:** $V_x$ acts like a lossless internal resistance ($6fL_c$ or $4fL_c$): output falls linearly with load current.

**Example:** three-phase bridge, 400 V line, 50 Hz, $I_{dc}$ = 50 A, $L_c$ = 1 mH → $V_{dc0}$ = 540.2 V, $V_x$ = 6·50·0.001·50 = **15 V** (2.8 %), μ = **19.2°**, $V_{dc}$ = 525.2 V. Single-phase, 230 V, $I_{dc}$ = 20 A, $L_c$ = 2 mH → $V_x$ = **8 V**, μ = 22.7°.

## Effect of load inductance, battery E and source inductance (model answer)
type: concept
keywords: effect of load inductance, effect of battery, effect of source inductance, back emf effect, smoothing, discontinuous, overlap, rectifier explain question
source: Topic 3 On the exam; Sample Exam 2022 Q2f

- **Load inductance L:** smooths the load current (less ripple, continuous for ωL ≫ R); does **not** change $V_{dc}$ while the current is continuous; makes the input current square-wave-like (HF → 48 %, PF → 0.90). Too little L with a battery → discontinuous current.
- **Battery / back-emf E:** reduces the average current $I_{dc} = (V_{dc} - E)/R$; diodes conduct only while $|v_s| > E$ (with low L), starting at $\alpha = \sin^{-1}(E/V_m)$; large E (x above the boundary) → discontinuous current; raises the L needed for continuity. Does not change the PIV.
- **Source inductance $L_c$:** commutation is no longer instantaneous → overlap angle μ, during which outgoing and incoming diodes conduct together (single-phase bridge: all four, $v_0$ = 0); output drops by $V_x = 4fL_cI_{dc}$ (1φ) or $6fL_cI_{dc}$ (3φ); input current edges slope (slightly fewer harmonics, slightly lagging DF); notches in the supply voltage.
- **Bridge vs centre tap:** bridge has half the PIV, TUF 0.81 vs 0.57, no centre-tapped transformer; cost is two diode drops in the current path.

## How to solve: output voltage lost to diode reverse recovery
type: recipe
keywords: reverse recovery effect on rectifier, voltage loss trr, high frequency rectifier, Vrr, recovery time output reduction
source: Topic 3 §8 (Problem 2.10); toolkit T05 block E

**Recognise it by:** "diodes with $t_{rr}$ in a single-phase full-wave rectifier at supply frequency f: how much average output is lost?"

**Steps:**
1. During $t_{rr}$ after each zero crossing the "off" diode still conducts backwards, cancelling part of each half-sine.
2. $V_{rr} = \dfrac{V_m}{\pi}\left(1 - \cos2\pi ft_{rr}\right)$.
3. Relative loss: $V_{rr}/V_{dc}$ with $V_{dc} = 2V_m/\pi$.

**Check:** at 50 Hz the loss is negligible; only matters at kHz.

**Example:** $V_s$ = 230 V, $t_{rr}$ = 20 µs, f = 3 kHz → $V_{rr}$ = 103.5·(1 − cos 0.377) = **7.27 V** = **3.51 %** of 207.1 V.

## Traps: rectifiers
type: trap
keywords: rectifier mistakes, peak vs rms rectifier, TUF centre tap, PIV centre tap, ripple factor 48.2, q-phase diode current, three-phase Fourier Vm, critical inductance rule, Rashid 60 Hz
source: Topic 3 bug boxes and notes; Exam Hub discrepancy table

- **Peak or rms:** "$V_m$ = 230 V" on a figure with $v_s = V_m\sin\omega t$ is a peak; "230 V supply" is rms. Ratios do not change; PIV and $V_{dc}$ do.
- **PIV:** bridge $V_m$; centre tap $2V_m$; three-phase bridge and 3-phase star $\sqrt3V_m$ (line peak).
- **TUF:** bridge 0.8106, centre tap 0.5732 (two windings), half-wave 0.2866.
- **RF 48.2 % vs 48.34 %:** Rashid rounds FF to 1.11. Either is fine; write which.
- **Three-phase $V_m$** is the **phase** peak in $V_{dc} = 1.654V_m$; the Fourier term 0.9549 uses the **line** peak.
- **q-phase star:** per-diode rms current = load rms/√q, not $V_{rms}/R$ (slide bug).
- **Highly inductive load:** PF = 0.90 although DF = 1 (distortion, not phase shift).
- **Rashid's examples are at 60 Hz;** the course uses 50 Hz, so book answers differ.
- **Critical L:** slide's exact formula (0.1765·πR/2ω) vs rule of thumb R/(3ω); they give different verdicts near the limit.
- **Pure R with any battery** gives discontinuous current (boundary x = 0 at θ = 0).
