# 62755 Topic 9: AC voltage controllers and cycloconverters

## AC voltage controller: principle, on-off vs phase-angle control, types
type: concept
keywords: AC voltage controller, AC-AC converter, antiparallel thyristors, TRIAC, phase-angle control, on-off control, integral cycle control, half-wave controller, full-wave controller, dimmer, heater, explain AC controller
source: Topic 9 §1; old Lecture 7 deck slides 67–73

- Two thyristors back to back (antiparallel) or one TRIAC between the AC supply and the load. Firing later in each half-cycle cuts away the start of each half-sine, so the **rms** load voltage drops. The frequency stays the same; nothing is rectified (both half-cycles reach the load with their own sign).
- **On-off (integral-cycle) control:** load connected for n whole cycles, disconnected for m. For loads with a long thermal time constant (heaters).
- **Phase-angle control:** the thyristors conduct for part of every half-cycle, from α to the end of the half-cycle (R load) or to the extinction angle β (RL load).
- Types: single-phase or three-phase; **half-wave (unidirectional:** one thyristor + one diode → DC component in the load, avoid) or **full-wave (bidirectional)**. Also three-phase star, delta-connected, transformer tap changers, cycloconverters, PWM AC controllers, matrix converter.
- Variant: T1 + D1 in the positive half and T2 + D2 in the negative half share a cathode, so one gate isolation circuit is enough, at the cost of two extra diodes.
- Performance parameters are the rectifier ones (PF, THD, CF, HF, FF, TUF, RF) applied to the input current and output voltage.

## On-off (integral-cycle) control
type: formula
keywords: on-off control, integral cycle control, burst firing, duty ratio k = n/(n+m), Vo = Vs sqrt(k), power factor sqrt(k), heater control
source: Topic 9 §1; toolkit T14 block A

**Use when:** the load is switched on for n whole cycles and off for m cycles (zero-voltage switching), R load.

**Formula:** $k = \dfrac{n}{n + m}$, $V_o = V_s\sqrt k$ (rms), $PF = \sqrt k$
(plain: k = n/(n+m); Vo = Vs*sqrt(k); PF = sqrt(k))

**Symbols:** Vs rms supply voltage; n cycles on, m cycles off.

**Rules of thumb:** output power ∝ k; PF poor at small k although each conducting cycle is a full sine.

**Example:** Vs = 230 V, n = 30, m = 20 → k = 0.6, Vo = 178.2 V, PF = 0.775.

## Single-phase full-wave AC controller, R load: Vo, PF, thyristor currents
type: formula
keywords: single-phase AC voltage controller resistive load, rms output voltage, input power factor Vo/Vs, thyristor average current IA, thyristor rms current IR, delay angle alpha, Assignment 7.9
source: Topic 9 §2–3; toolkit T14 block B

**Use when:** T1 fired at α, T2 at π + α, pure R load; each conducts until π (2π).

**Formula:** Vs = rms supply voltage, α in radians:
$V_o = V_s\left[\dfrac1\pi\left(\pi - \alpha + \dfrac{\sin2\alpha}{2}\right)\right]^{1/2}$ (rms), $I_o = V_o/R$, $PF = \dfrac{P_o}{V_sI_o} = \dfrac{V_o}{V_s}$
Per thyristor: $I_A = \dfrac{\sqrt2V_s}{2\pi R}(1 + \cos\alpha)$ (average), $I_R = I_o/\sqrt2$ (rms)
(plain: Vo = Vs*sqrt((pi - a + sin(2*a)/2)/pi); PF = Vo/Vs; IA = sqrt(2)*Vs/(2*pi*R)*(1+cos(a)); IR = Io/sqrt(2))

**Rules of thumb:** Vo from Vs (α = 0) to 0 (α = π). The PF is lagging even with a pure R (the current is shifted towards the end of each half). The frequency does not enter.

**Traps:** this is the same Vrms expression as the full converter with R load, but the AC controller output has zero average (no Vdc).

## How to solve: single-phase AC voltage controller with R load (own numbers)
type: recipe
keywords: AC controller calculation, R load AC voltage controller example, Vo PF IA IR, TRIAC dimmer calculation, Assignment 7.9 type
source: Topic 9 §3; toolkit T14 block B

**Recognise it by:** "single-phase full-wave AC voltage controller, R, Vs (rms), f, α1 = α2 = α: find (a) rms output voltage (b) input PF (c) average thyristor current (d) rms thyristor current".

**Steps:**
1. α in radians.
2. Vo = Vs√((π − α + sin2α/2)/π).
3. Io = Vo/R, PF = Vo/Vs.
4. IA = √2Vs(1 + cos α)/(2πR).
5. IR = Io/√2; Po = Io²R.

**Check:** IR = Io/√2 because each thyristor carries one of the two half-cycles; IA < IR.

**Example:** Vs = 230 V, R = 25 Ω, α = 120° → Vo = 101.7 V, Io = 4.07 A, PF = 0.442, IA = 1.04 A, IR = 2.88 A, Po = 413.7 W. (Known check: 120 V, 10 Ω, α = 90° gives 84.85 V, 0.7071, 2.70 A, 6.00 A.)

## Single-phase full-wave AC controller, RL load: current, extinction angle β, Vo
type: formula
keywords: AC controller RL load, extinction angle beta, conduction angle delta, inductive load AC controller, transcendental equation, load angle theta, Vo with beta
source: Topic 9 §4; toolkit T14 block C

**Use when:** antiparallel thyristors into R + L; θ ≤ α ≤ π. While T1 conducts the load sees the full supply voltage.

**Formula:** $Z = \sqrt{R^2 + (\omega L)^2}$, $\theta = \tan^{-1}(\omega L/R)$
$i_1 = \dfrac{\sqrt2V_s}{Z}\left[\sin(\omega t - \theta) - \sin(\alpha - \theta)\,e^{\frac{R}{\omega L}(\alpha - \omega t)}\right]$, α ≤ ωt ≤ β
β from $i_1(\beta) = 0$: $\sin(\beta - \theta) = \sin(\alpha - \theta)e^{\frac{R}{\omega L}(\alpha - \beta)}$ (numerical, no closed form); conduction angle δ = β − α ≤ π.
$V_o = V_s\left[\dfrac1\pi\left(\beta - \alpha + \dfrac{\sin2\alpha}{2} - \dfrac{\sin2\beta}{2}\right)\right]^{1/2}$
$I_A = \frac{1}{2\pi}\int_\alpha^\beta i_1\,d\omega t$, $I_R = \sqrt{\frac{1}{2\pi}\int_\alpha^\beta i_1^2\,d\omega t}$, $I_o = \sqrt2I_R$, $P_o = I_o^2R$, $PF = P_o/(V_sI_o)$
(plain: beta = fzero(@(x) sin(x-th) - sin(a-th)*exp(R/(w*L)*(a-x)), [pi, a+pi]))

**Waveform:** vo = a sine piece from α to β, then zero until π + α; the thyristor voltage is zero while it conducts and follows the supply while both are off.

## Control range of the RL-load AC controller (α < θ, pulse trains)
type: concept
keywords: control range, alpha less than theta, loss of control, continuous gate signal, pulse train, half-wave current, DC component, AC controller inductive load
source: Topic 9 §4

- Control range is **θ ≤ α ≤ π** (θ = load impedance angle).
- At α = θ the current is a continuous sinusoid (δ = π): the load sees the full supply voltage.
- If α < θ the previous half's current is still flowing when the next thyristor is fired, so the controller **loses control**: the output is the full supply voltage (β = π + α).
- With **short gate pulses** and α < θ, T2 is not yet forward biased when its pulse arrives (T1 still conducts), so only T1 ever fires: a half-wave current with a **DC component** (bad for transformers/motors).
- Fix: **continuous gate signals** from α to π, or a **train of pulses**.
- For α > θ each thyristor conducts less than 180° and the current has gaps.

## How to solve: AC controller with RL load (β numerically, own numbers)
type: recipe
keywords: AC controller RL example, extinction angle calculation, beta fzero, AC voltage controller inductive load calculation, Vo IA IR Io PF
source: Topic 9 §4; toolkit T14 block C (numbers checked in Python)

**Recognise it by:** "single-phase AC voltage controller, Vs, f, R, L, α: find the extinction angle, rms output voltage, thyristor currents, output power and PF".

**Steps:**
1. ω = 2πf, Z, θ. Check θ ≤ α (else: loss of control, see the control-range card).
2. Solve sin(β − θ) = sin(α − θ)·e^{(R/ωL)(α − β)} for β in (π, π + α) (MATLAB `fzero`).
3. Vo from the β formula.
4. IA, IR by integrating i1 from α to β; Io = √2·IR.
5. Po = Io²R, PF = Po/(Vs·Io).

**Check:** π < β < π + α; δ = β − α < 180° when α > θ.

**Example:** Vs = 120 V, 50 Hz, R = 6 Ω, L = 25 mH, α = 75° → Z = 9.88 Ω, θ = 52.62° (< α ✓), β = 229.85°, δ = 154.85°, Vo = 106.2 V, IA = 4.07 A, IR = 6.86 A, Io = 9.70 A, Po = 564.0 W, PF = 0.485.

## Three-phase full-wave AC controller, star load without neutral
type: formula
keywords: three-phase AC voltage controller, star connected load, Y load no neutral, six thyristors, piecewise Vo formula, alpha 0 to 150 degrees, phase voltage controller
source: Topic 9 §5; toolkit T14 block D

**Use when:** six thyristors (antiparallel pair in each line), resistive star load, **no neutral wire**, firing every 60° (order 1-2-3-4-5-6). Vs = **phase** rms voltage.

**Formula:** (α in radians)
- 0 ≤ α < 60°: $V_o = \sqrt6V_s\left[\frac1\pi\left(\frac\pi6 - \frac\alpha4 + \frac{\sin2\alpha}{8}\right)\right]^{1/2}$
- 60° ≤ α < 90°: $V_o = \sqrt6V_s\left[\frac1\pi\left(\frac{\pi}{12} + \frac{3\sin2\alpha}{16} + \frac{\sqrt3\cos2\alpha}{16}\right)\right]^{1/2}$
- 90° ≤ α ≤ 150°: $V_o = \sqrt6V_s\left[\frac1\pi\left(\frac{5\pi}{24} - \frac\alpha4 + \frac{\sin2\alpha}{16} + \frac{\sqrt3\cos2\alpha}{16}\right)\right]^{1/2}$

**Rules of thumb:** current flows only while at least two lines conduct; the load phase voltage is a piece of vAN, ½vAB, ½vAC or zero. Vo/Vs = 1.000 (0°), 0.978 (30°), 0.841 (60°), 0.707 (75°), 0.542 (90°), 0.208 (120°), 0 (150°). The range ends at **150°**, not 180°.

**Example:** Vs = 230 V phase, α = 45° → Vo = 0.9294·230 = 213.8 V.

## Three-phase delta-connected AC controller
type: formula
keywords: delta connected AC controller, thyristors inside delta, line current, triplen harmonics circulate, delta phase current, three-phase controller delta
source: Topic 9 §5; toolkit T14 block E

**Use when:** each phase load sits in series with its own antiparallel pair inside the delta; each phase works like a single-phase controller on the line voltage. Vs = **line** rms.

**Formula:** $V_o = V_s\left[\dfrac1\pi\left(\pi - \alpha + \dfrac{\sin2\alpha}{2}\right)\right]^{1/2}$, $i_a = i_{ab} - i_{ca}$
$I_{ab} = \sqrt{I_1^2 + I_3^2 + I_5^2 + \dots}$, $I_a = \sqrt3\sqrt{I_1^2 + I_5^2 + I_7^2 + I_{11}^2 + \dots} < \sqrt3I_{ab}$

**Rules of thumb:** triplen harmonics (3rd, 9th …) circulate inside the delta and do not reach the lines, so the line current is less than √3 times the delta-phase current.

**Traps:** slide 84 writes ∫2Vs² sin ωt; it must be sin²ωt (the final Vo is right).

**Example:** Vs = 400 V line, R = 30 Ω per phase, α = 60° → Vo = 358.8 V, Iab = 11.96 A, line current below √3·11.96 = 20.71 A.

## Cycloconverter: direct AC-AC frequency changer
type: concept
keywords: cycloconverter, frequency changer, dual converter, P converter N converter, alpha n = pi - alpha p, lower output frequency, gating sequence cycloconverter, ship propulsion, mills, three-phase cycloconverter
source: Topic 9 §6; old Lecture 7 deck slides 85–88

- Direct AC → AC at a **lower** frequency, no DC link. Built from two controlled rectifiers back to back (a dual converter): P for the positive half of the output, N for the negative half.
- Delay angles: **αn = π − αp**, so the average output of N is equal and opposite to that of P.
- Gating (single-phase): during the first half of the output period To/2 run P as a full converter (T1, T2 at α; T3, T4 at π + α). During the second half run N with αn = π − α (T1′, T2′ at π − α; T3′, T4′ at 2π − α).
- The output frequency is set by how long each converter runs; the amplitude by α. Varying α within each half (cosine modulation) makes the output closer to a sine.
- Three-phase cycloconverter: three such dual converters, one per output phase.
- Used for large, slow AC drives (up to 15 MW, 0–20 Hz: mills, ship propulsion).

## PWM AC voltage controller and matrix converter
type: concept
keywords: PWM AC voltage controller, self-commutated AC controller, IGBT AC chopper, matrix converter, bidirectional switches, 3x3 switch array, 0.866 voltage ratio, direct AC-AC
source: Topic 9 §7; old Lecture 7 deck slides 89–90

- **PWM AC voltage controller:** the thyristors are replaced by self-commutated switches (IGBT/MOSFET pairs) and each half-cycle is chopped many times. Input PF improves (the current is no longer delayed by α) and the harmonics move up to the switching frequency, where they are easy to filter. A freewheeling path for the inductive load current is needed while the series switches are off.
- **Matrix converter:** a 3 × 3 array of **bidirectional switches** connecting every input phase to every output phase. Direct AC-AC to any frequency (up or down, unlike the cycloconverter), near-sinusoidal input currents, no DC-link capacitor. Costs: 18 switches, output voltage limited to about 0.866 of the input.

## Trap: AC voltage controller mistakes
type: trap
keywords: AC controller traps, PF equals Vo/Vs, rms not average, alpha below theta, three-phase range 150 degrees, phase versus line voltage, half-wave DC component
source: Topic 9 warnings and "On the exam"

- The AC controller changes the **rms** voltage; the average output is zero. Do not use the rectifier Vdc formula.
- PF = Vo/Vs only for the R load; with RL use PF = Po/(Vs·Io).
- The R-load PF is lagging (current pushed to the end of the half-cycle), even with no inductance.
- RL load: control only for θ ≤ α ≤ π; below θ the output is the full supply, and short gate pulses give half-wave operation with a DC component.
- β (extinction angle) has no closed form: solve it numerically.
- Per-thyristor rms current is Io/√2, not Io/2.
- Three-phase star (no neutral): Vs is the phase voltage, range 0–150°. Delta-connected: Vs is the line voltage.
- Half-wave controllers (one thyristor + one diode) put a DC component in the load: avoid.
- A cycloconverter can only lower the frequency; a matrix converter can go up or down.
