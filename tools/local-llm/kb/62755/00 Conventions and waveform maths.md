# 62755 Power Electronics: conventions and waveform maths (average, rms, FF, RF, CF, THD, PF)

## Notation in 62755: peak, rms and average
type: concept
keywords: notation, convention, peak, rms, average, Vm, Vs, Vdc, Vrms, Im, Is, mains 230 V, 50 Hz, omega, line voltage, phase voltage
source: Topic 3 §1; Exam Hub; Sample Exam 2022 Q2 assumption box

- $V_m$ (or $I_m$, $I_p$) = **peak** value. $v_s = V_m\sin\omega t$.
- $V_s$ = **rms** supply (transformer secondary) voltage. For a sine $V_m = \sqrt2V_s$. "230 V, 50 Hz" means 230 V rms, so $V_m$ = 325.3 V.
- $V_{dc}$, $I_{dc}$ (also $V_{avg}$, $I_{AVG}$, $V_a$, $I_a$) = **average** value over one period.
- $V_{rms}$, $I_{rms}$, $I_s$ = rms values. $I_{s1}$ = rms of the **fundamental** (50 Hz) component of the input current.
- $\omega = 2\pi f$ in rad/s; f = 50 Hz unless the question says otherwise (Rashid's book examples use 60 Hz, so book answers often differ from the course's).
- Three-phase: $V_m$ in the rectifier formulas is the **peak phase** voltage; the peak line voltage is $\sqrt3V_m$; rms line voltage $V_{LL} = \sqrt3 V_{ph}$.
- The exam rule: when a value could be peak or rms, write which one you assume. Ratios (η, FF, RF, TUF, CF, PF) do not change; voltages scale by √2.

**Traps:** a label "$V_m$ = 230 V" on a figure that shows $v_s = V_m\sin\omega t$ is a peak; "230 V supply" in text is rms.

## Average, rms, form factor, crest factor and ripple factor: definitions
type: formula
keywords: average, mean, dc value, rms, root mean square, effective value, form factor, FF, crest factor, CF, ripple factor, RF, ac component, Vac
source: Topic 1 §6; Topic 3 §1

**Formula:**
$I_{avg} = \dfrac1T\int_0^T i\,dt$, $\quad I_{rms} = \sqrt{\dfrac1T\int_0^T i^2\,dt}$
$FF = I_{rms}/I_{avg}$ (form factor, = 1 for pure DC)
$CF = I_{peak}/I_{rms}$ (crest factor, = √2 for a sine)
$I_{ac} = \sqrt{I_{rms}^2 - I_{avg}^2}$ (rms of the ripple alone), $RF = I_{ac}/I_{avg} = \sqrt{FF^2 - 1}$
(plain: Iavg = (1/T)*int(i dt); Irms = sqrt((1/T)*int(i^2 dt)); FF = Irms/Iavg; CF = Ipk/Irms; RF = sqrt(FF^2-1))

**Symbols:** T = period of the waveform (s). The same formulas hold for voltages.

**Rules:** the rms is always ≥ the average; FF ≥ 1; RF = 0 for pure DC.

**Example:** output with $V_{dc}$ = 12 V and $V_{rms}$ = 12.5 V → $V_{ac} = \sqrt{12.5^2 - 12^2}$ = 3.5 V, RF = 3.5/12 = 29.2 %.

**MATLAB:** `Iav = integral(i_fun,0,T)/T; Irms = sqrt(integral(@(t) i_fun(t).^2,0,T)/T)`

## Table: average and rms of standard current pulses
type: table
keywords: rectangular pulse, half-sine pulse, triangle, ramp, trapezoid, full-wave rectified sine, half-wave rectified sine, sine, duty cycle, average, rms, table
source: Topic 1 §6; toolkit T01

Peak $I_p$, pulse width $T_0$ inside period $T$, duty $D = T_0/T$.

| Waveform | $I_{avg}$ | $I_{rms}$ |
|---|---|---|
| Rectangular pulse | $I_pD$ | $I_p\sqrt D$ |
| Half-sine pulse of width $T_0$ ($i = I_p\sin(\pi t/T_0)$) | $2I_pT_0/(\pi T)$ | $I_p\sqrt{T_0/(2T)}$ |
| Triangle / ramp 0 → $I_p$ over $T_0$ | $I_pT_0/(2T)$ | $I_p\sqrt{T_0/(3T)}$ |
| Trapezoid (ramp on pedestal) $I_1$ → $I_2$ over $T_0$ | $D(I_1+I_2)/2$ | $\sqrt{D(I_1^2 + I_1I_2 + I_2^2)/3}$ |
| Full sine | 0 | $I_p/\sqrt2 = 0.7071I_p$ |
| Full-wave rectified sine | $2I_p/\pi = 0.6366I_p$ | $I_p/\sqrt2 = 0.7071I_p$ |
| Half-wave rectified sine | $I_p/\pi = 0.3183I_p$ | $I_p/2$ |

Full-wave rectified sine: FF = 1.1107, RF = 48.34 %. Half-wave: FF = 1.571, RF = 121 %. A half-sine pulse with $T_0 = T/2$ is the half-wave rectified sine.

**Example:** rectangular 50 A pulse, D = 0.25 → avg 12.5 A, rms 25 A. Triangle 0 → 30 A in 2 ms, T = 5 ms → avg 6.0 A, rms 10.95 A.

## How to solve: average and rms of a half-sine pulse current
type: recipe
keywords: half-sine pulse, pulse current, rms current, average current, I_AVG, I_RMS, T0, period, device current rating, sinusoidal pulse, form factor
source: Topic 1 §6; Sample Exam 2023 Q1c; toolkit T01

**Recognise it by:** "a current pulse with peak $I_p$, width $T_0$, period $T$: find the rms and average current" (device rating question).

**Steps:**
1. Write the pulse: $i = I_p\sin(\pi t/T_0)$ for $0 \le t \le T_0$, zero for the rest of T.
2. $I_{avg} = \dfrac1T\int_0^{T_0}I_p\sin(\pi t/T_0)dt = \dfrac{2I_pT_0}{\pi T}$.
3. $I_{rms} = \sqrt{\dfrac1T\int_0^{T_0}I_p^2\sin^2(\pi t/T_0)dt} = I_p\sqrt{\dfrac{T_0}{2T}}$.
4. If asked: FF = $I_{rms}/I_{avg}$, CF = $I_p/I_{rms}$.
5. Check the figure against the numbers. If the figure draws pulses back to back (no gap, two pulses per T), it is a full-wave rectified sine: $I_{avg} = 2I_p/\pi$, $I_{rms} = I_p/\sqrt2$. Give both readings and state which one you take.

**Check:** $I_{rms} > I_{avg}$ always; at $T_0 = T/2$ the answers are $I_p/\pi$ and $I_p/2$.

**Example:** $I_p$ = 150 A, $T_0$ = 8 ms, $T$ = 20 ms → $I_{avg} = 2\cdot150\cdot8/(\pi\cdot20)$ = **38.20 A**, $I_{rms} = 150\sqrt{8/40}$ = **67.08 A**, FF = 1.756, CF = 2.236. Full-wave reading with the same peak: 95.49 A avg, 106.07 A rms.

**MATLAB:** `Iav = 2*Ip*T0/(pi*T); Irms = Ip*sqrt(T0/(2*T))`

## How to solve: rms of a waveform made of pieces (and the trapezoid)
type: recipe
keywords: piecewise waveform, add squares, rms of sum of intervals, trapezoid, ramp on pedestal, chopper switch current, staircase current, composite waveform
source: Topic 1 §6; toolkit T01 step 6–7

**Recognise it by:** a current that has different shapes in different parts of the period (blocks of different height, a ramp from $I_1$ to $I_2$, etc.).

**Steps:**
1. Split the period into intervals where the shape is simple.
2. For each piece k, compute its own contribution over the whole period: $I_{k,avg}$ and $I_{k,rms}^2$ (use the pulse table with $D_k$ = width/T).
3. $I_{avg} = \sum I_{k,avg}$ (add the averages).
4. $I_{rms} = \sqrt{\sum I_{k,rms}^2}$ (add the **squares**, then root). Never add rms values directly.
5. Ramp from $I_1$ to $I_2$ during $DT$: $I_{avg} = D(I_1 + I_2)/2$, $I_{rms} = \sqrt{D(I_1^2 + I_1I_2 + I_2^2)/3}$.

**Check:** $I_{rms} \ge I_{avg}$; if all pieces are the same height the result must equal the rectangular-pulse result.

**Example 1:** 20 A for 30 % of T, then 5 A for 70 % → $I_{avg}$ = 6 + 3.5 = **9.5 A**, $I_{rms} = \sqrt{400\cdot0.3 + 25\cdot0.7} = \sqrt{137.5}$ = **11.73 A**.
**Example 2:** switch current ramps 4 → 12 A, D = 0.6 → $I_{avg}$ = **4.8 A**, $I_{rms} = \sqrt{0.6(16 + 48 + 144)/3}$ = **6.45 A**.

**MATLAB:** `Irms = sqrt(D*(I1^2 + I1*I2 + I2^2)/3)`

## Fourier series of the periodic waveforms in this course
type: formula
keywords: Fourier series, harmonics, fundamental, square wave, full-wave rectified sine Fourier, even harmonics, odd harmonics, a0 an bn, harmonic amplitude
source: Topic 3 §2.4, §4; toolkit T03

**Formula:** $v(t) = a_0 + \sum_n \left(a_n\cos n\omega t + b_n\sin n\omega t\right)$ with $a_0 = \frac1T\int v\,dt$ (the average), $a_n = \frac2T\int v\cos n\omega t\,dt$, $b_n = \frac2T\int v\sin n\omega t\,dt$. Peak of harmonic n: $\sqrt{a_n^2 + b_n^2}$; rms = peak/√2.

**Square wave ±$I_a$** (half-wave symmetric): $i = \sum_{n=1,3,5,\dots}\dfrac{4I_a}{n\pi}\sin n\omega t$. Only odd n. rms of harmonic n: $\dfrac{4I_a}{n\pi\sqrt2} = 0.9003I_a/n$.

**Full-wave rectified sine** of peak $V_m$: $v_0 = \dfrac{2V_m}{\pi} - \sum_{n=2,4,6}\dfrac{4V_m}{\pi(n-1)(n+1)}\cos n\omega t$. Only even n; $V_2 = 4V_m/(3\pi)$ peak dominates.

**Rules:** half-wave symmetry ($f(t + T/2) = -f(t)$) → only odd harmonics. A waveform that repeats every T/2 → only even harmonics of the supply frequency.

**Example:** square wave of height 20 A → fundamental rms $I_1 = 4\cdot20/(\pi\sqrt2)$ = 18.01 A, 3rd 6.00 A, 5th 3.60 A.

## Total harmonic distortion (THD) and harmonic factor (HF)
type: formula
keywords: THD, total harmonic distortion, harmonic factor, HF, distortion, harmonic content, fundamental rms, Is1, input current harmonics
source: Topic 3 §1; toolkit T03 block D

**Formula:** $THD = HF = \dfrac{\sqrt{I_s^2 - I_{s1}^2}}{I_{s1}} = \sqrt{\left(\dfrac{I_s}{I_{s1}}\right)^2 - 1} = \dfrac{\sqrt{\sum_{n\ge2}I_{sn}^2}}{I_{s1}}$
(plain: THD = sqrt(Is^2 - Is1^2)/Is1)

**Symbols:** $I_s$ = total rms of the current; $I_{s1}$ = rms of its fundamental; $I_{sn}$ = rms of harmonic n. Use rms (or all peaks) consistently: the ratio is the same.

**Ideal:** 0 for a pure sine.

**Standard values:** square wave 48.34 %; full-wave rectifier output voltage (ac part over dc) is a ripple factor, not a THD.

**Traps:** THD divides by the **fundamental**, not by the total rms. The per-harmonic factor $HF_n = I_{sn}/I_{s1}$ is a different number (e.g. 33.3 % for the 3rd harmonic of a square wave).

**Example:** $I_{s1}$ = 10 A, $I_{s3}$ = 3 A, $I_{s5}$ = 2 A (rms) → $I_s = \sqrt{100 + 9 + 4}$ = 10.63 A, THD = $\sqrt{13}/10$ = **36.1 %**.

**MATLAB:** `THD = sqrt(Is^2 - Is1^2)/Is1`

## Power factor, displacement factor and distortion
type: formula
keywords: power factor, PF, displacement factor, DF, displacement angle, phi, distortion factor, cos phi, apparent power, real power, non-sinusoidal current
source: Topic 3 §1 (Rev. slides 5 and 16)

**Formula:** $PF = \dfrac{P}{V_sI_s} = \dfrac{I_{s1}}{I_s}\cos\phi = \dfrac{\cos\phi}{\sqrt{1 + THD^2}}$
(plain: PF = (Is1/Is)*cos(phi))

**Symbols:** P = real (average) input power in W; $V_s$, $I_s$ = rms input voltage and current (voltage assumed sinusoidal); $\phi$ = angle between $v_s$ and the **fundamental** of $i_s$; $DF = \cos\phi$ = displacement factor; $I_{s1}/I_s$ = distortion factor.

**Rules:** with a sinusoidal voltage only the fundamental current carries real power. PF < 1 can come from phase shift (DF < 1), distortion ($I_{s1} < I_s$), or both. Diode rectifiers have $\phi \approx 0$, so their PF loss is distortion.

**Two forms in the decks:** $PF = P_{ac}/(V_sI_s)$ (R load, all power into R) and $PF = (I_{s1}/I_s)\cos\phi$. Same quantity.

**Example:** $I_{s1}$ = 10 A, $I_s$ = 10.63 A, $\phi$ = 20° → PF = 0.9407·0.9397 = **0.884**.

## How to solve: THD, displacement factor and PF of a non-sinusoidal input current
type: recipe
keywords: power factor calculation, THD calculation, harmonic spectrum, input current harmonics, displacement angle, distortion factor, real power apparent power, PF from harmonics
source: Topic 3 §1, §4; toolkit T03 block D

**Recognise it by:** "the input current contains a fundamental and harmonics (rms values or a waveform), the voltage is sinusoidal: find THD, DF, PF, real and apparent power".

**Steps:**
1. Get the rms of each component ($I_{s1}$, $I_{s3}$, …). From peaks divide by √2; for a square wave of height $I_a$: $I_{sn} = 0.9003I_a/n$.
2. Total rms: $I_s = \sqrt{I_{s1}^2 + I_{s3}^2 + \dots}$ (or directly from the waveform).
3. $THD = \sqrt{I_s^2 - I_{s1}^2}/I_{s1}$.
4. $DF = \cos\phi$, φ = angle of the **fundamental** current relative to the voltage.
5. $PF = (I_{s1}/I_s)\cos\phi$.
6. Real power $P = V_sI_{s1}\cos\phi$ (harmonics carry no power with a sine voltage); apparent $S = V_sI_s$; check $PF = P/S$.

**Check:** PF ≤ DF always; equality only for a sinusoidal current.

**Example:** $V_s$ = 230 V, $I_{s1}$ = 12 A lagging 15°, $I_{s3}$ = 4 A, $I_{s5}$ = 2.4 A → $I_s$ = 12.87 A, THD = **38.9 %**, DF = 0.966, PF = (12/12.87)·0.966 = **0.900**, P = 2666 W, S = 2961 VA.

**MATLAB:** `Is = sqrt(sum(In.^2)); THD = sqrt(Is^2 - In(1)^2)/In(1); PF = In(1)/Is*cosd(phi)`

## Table: sine and three-phase reference values
type: table
keywords: sine rms, peak to rms, square root 2, line voltage, phase voltage, sqrt 3, 230 V peak, 400 V line, three-phase relations, 120 V peak
source: Topic 3 §1, §6; Sample Exam 2022 Q2

| Quantity | Relation | Numbers |
|---|---|---|
| Peak of a sine from rms | $V_m = \sqrt2V_s$ | 230 V → 325.3 V; 120 V → 169.7 V |
| rms of a sine | $V_m/\sqrt2 = 0.7071V_m$ | — |
| Average of a half cycle | $2V_m/\pi = 0.6366V_m$ = 0.9003 $V_s$ | 230 V rms → 207.1 V |
| Line from phase (rms) | $V_{LL} = \sqrt3V_{ph}$ | 230 V phase → 398 V line; 400 V line → 230.9 V phase |
| Peak phase from rms line | $V_m = \sqrt2V_{LL}/\sqrt3$ | 400 V → 326.6 V |
| Peak line voltage | $\sqrt3V_m = \sqrt2V_{LL}$ | 400 V → 565.7 V |
| Angular frequency | $\omega = 2\pi f$ | 50 Hz → 314.16 rad/s |
| Period | T = 1/f | 50 Hz → 20 ms (half cycle 10 ms) |

**Traps:** three-phase rectifier formulas use the **peak phase** voltage $V_m$; their PIV is the peak **line** voltage.

## Power: dc power, ac power and real power
type: concept
keywords: dc power, ac power, Pdc, Pac, real power, average power, P = V I, rectification efficiency, power into resistor
source: Topic 3 §1, §3.1

- $P_{dc} = V_{dc}I_{dc}$: power carried by the DC (average) components.
- $P_{ac} = V_{rms}I_{rms}$: total power into a **resistive** load (equal to $I_{rms}^2R$).
- Real power in general = average of $v\cdot i$ over a period. For R + E (battery) load: $P = I_{rms}^2R + EI_{dc}$ (the battery takes power only from the average current).
- Rectification efficiency $\eta = P_{dc}/P_{ac}$ says how much of the load power is DC. It is **not** a loss efficiency: ideal diodes lose nothing.
- Apparent power at the input: $S = V_sI_s$ (rms × rms), in VA.

**Traps:** $V_{rms}I_{rms}$ is not the real power when the current and voltage have different shapes (e.g. battery load); use $I_{rms}^2R + EI_{dc}$.

## Traps in waveform maths (MC distractors)
type: trap
keywords: common mistakes, peak versus rms, adding rms values, average of a sine, ripple factor rounding, THD definition, form factor inverse
source: Topic 1 §6; Topic 3 §2.2 note

- **Adding rms values:** rms of a composite waveform is $\sqrt{\sum I_k^2}$, never $\sum I_k$.
- **Peak vs rms:** 230 V mains is rms (325.3 V peak). Using the rms as $V_m$ makes every voltage √2 too small.
- **Average of a full sine is 0**, not $2V_m/\pi$; $2V_m/\pi$ is the average of a *rectified* sine (or of one half cycle).
- **FF upside down:** FF = rms/average (≥ 1), not average/rms.
- **RF:** $\sqrt{FF^2 - 1}$, not FF − 1. Full-wave: 48.34 % (Rashid prints 48.2 % because he rounds FF to 1.11; both are acceptable, say which).
- **THD vs HF_n:** THD uses all harmonics over the fundamental; a single-harmonic factor uses one.
- **PF vs DF:** a diode rectifier with a square-wave current has DF = 1 but PF = 0.90.
- **Crest factor of a sine** is √2 = 1.414, not 1.
