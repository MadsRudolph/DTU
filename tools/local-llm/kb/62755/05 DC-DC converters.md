# 62755 Topic 5: DC-DC converters (choppers, buck, boost, buck-boost)

## DC chopper: basic principle, duty cycle and PWM
type: concept
keywords: DC-DC converter, chopper, basic principle, duty cycle, k, switching period, chopping frequency, PWM, frequency modulation, freewheeling diode, mode 1, mode 2, explain chopper, step-down
source: Topic 5 §1; Revision Part 4 slides 4–9; 2022 Q3a

- A chopper is a DC source, a fast switch (MOSFET, IGBT, BJT, GTO) in series, and a load. With an inductive load a freewheeling diode Dm sits across the load.
- Mode 1 (0 ≤ t ≤ kT): switch on, load voltage v0 = Vs. Mode 2 (kT ≤ t ≤ T): switch off, v0 = 0; with an inductive load the current keeps flowing through Dm, which clamps v0 to about 0 V.
- Duty cycle $k = t_1/T$ (on-time over period, 0 to 1), $f = 1/T$ the chopping frequency. The output is a pulse train between Vs and 0 with **average** $V_a = kV_s$.
- Ideal parts are lossless: power in = power out, so a lower voltage means a higher current.
- Two ways to set k: **constant frequency PWM** (fix f, vary t1; harmonics at known multiples of f, easy filter; the usual choice) or **frequency modulation** (fix t1 or t2, vary f; needs a wide f range, harmonics at unpredictable frequencies, hard to filter).
- Making k: compare a sawtooth carrier of peak $V_r$ with a DC reference $V_{cr}$; the switch is on while the carrier is below the reference, so $k = V_{cr}/V_r = M$ (modulation index).
- Every chopper calculation: write the circuit equation for mode 1 and mode 2, solve each (straight line for L alone, exponential for R+L), close with steady state (each current ends the period where it started).

## Step-down chopper with a resistive load: Va, Vo, Ri, ripple factor
type: formula
keywords: step-down chopper, resistive load, R load, average output voltage, rms output voltage, Va, Vo, input resistance, Ri, ripple factor, RF, input power, variable resistor
source: Topic 5 §3; Revision Part 4 slides 4–7

**Use when:** chopper feeding a pure resistor R (no L, no freewheeling current). Ideal switch.

**Formula:**
$V_a = kV_s$ (average), $V_o = \sqrt{k}\,V_s$ (rms), $I_a = kV_s/R$ (average), $P_i = P_o = kV_s^2/R$, $R_i = V_s/I_a = R/k$, $RF = \sqrt{(V_o/V_a)^2 - 1} = \sqrt{1/k - 1}$
(plain: Va = k*Vs; Vo = sqrt(k)*Vs; Ri = R/k; RF = sqrt(1/k - 1))

**Symbols:** Vs DC input [V]; k duty cycle; Va average and Vo rms output voltage; Ri effective input resistance seen by the source.

**Rules of thumb:** RF = 100 % at k = 0.5. As k → 0, Ri → ∞: the chopper acts as a variable resistor.

**Traps:** Ri = R/k only holds for the R load, where the source current equals the load current. With an RL(+E) load use Ri = Vs/Is (separate card).

**Example:** Vs = 120 V, R = 6 Ω, k = 0.25 → Va = 30 V, Vo = 60 V, Ia = 5 A, Po = 0.25·120²/6 = 600 W, Ri = 24 Ω, RF = √3 = 1.732.

## How to solve: chopper with R load and a switch voltage drop (efficiency, fundamental)
type: recipe
keywords: chopper efficiency, switch drop, vch, converter efficiency, eta, rms output, fundamental component, harmonic of chopper output, Fourier chopper, R load, Assignment 3.1
source: Topic 5 §2–3; toolkit T06 block A; Assignment 3.1

**Recognise it by:** "a dc chopper has a resistive load R, input Vs, voltage drop across the switch vch, duty cycle k: find Va, Vo, efficiency, Ri, ripple factor, rms of the fundamental".

**Steps:**
1. Load sees Vs − vch while on: $V_a = k(V_s - v_{ch})$ (average), $V_o = \sqrt k(V_s - v_{ch})$ (rms).
2. $P_o = k(V_s - v_{ch})^2/R$, $P_i = kV_s(V_s - v_{ch})/R$.
3. Converter efficiency $\eta = P_o/P_i = (V_s - v_{ch})/V_s$.
4. $R_i = V_s/I_a$ with $I_a = V_a/R$.
5. $RF = \sqrt{1/k - 1}$.
6. Harmonic n of the pulse train has peak $\frac{2(V_s - v_{ch})}{n\pi}|\sin n\pi k|$; rms fundamental $V_1 = \frac{\sqrt2(V_s - v_{ch})}{\pi}\sin\pi k$.

**Check:** η is just below 1 for a small drop. Do not confuse η = Po/Pi with the waveform measure ηc = Pdc/Pac.

**Example:** Vs = 100 V, R = 5 Ω, k = 0.3, vch = 1.5 V → Va = 29.55 V, Vo = 53.95 V, Po = 582.1 W, Pi = 591.0 W, η = 98.5 %, Ia = 5.91 A, Ri = 16.92 Ω, RF = 1.528, V1 = √2·98.5/π·sin(54°) = 35.87 V rms.

**MATLAB:** `eta = (Vs-vch)/Vs; V1 = sqrt(2)*(Vs-vch)/pi*sin(pi*k)`

## Chopper with R-L-E load: valley and peak current I1, I2 (continuous)
type: formula
keywords: chopper RL load, RLE load, DC motor, back emf, I1, I2, minimum current, maximum current, valley, peak, z = TR/L, steady state, step-down chopper, Rashid example 5.2
source: Topic 5 §4; Revision Part 4 slides 10–14

**Use when:** step-down chopper with freewheeling diode Dm into R + L + back-emf E (DC motor), continuous current (CCM, I1 ≥ 0), steady state.

**Formula:** with $z = TR/L$ (period over the time constant L/R):
$I_1 = \dfrac{V_s}{R}\,\dfrac{e^{kz} - 1}{e^{z} - 1} - \dfrac ER$, $\quad I_2 = \dfrac{V_s}{R}\,\dfrac{e^{-kz} - 1}{e^{-z} - 1} - \dfrac ER$
(plain: z = R/(f*L); I1 = Vs/R*(exp(k*z)-1)/(exp(z)-1) - E/R; I2 = Vs/R*(exp(-k*z)-1)/(exp(-z)-1) - E/R)

**Symbols:** I1 = minimum (valley) current at the start of mode 1; I2 = maximum (peak) current at the end of mode 1 (t = kT); T = 1/f.

**Mode equations:** mode 1 $V_s = Ri_1 + L\,di_1/dt + E$, $i_1 = I_1e^{-tR/L} + \frac{V_s - E}{R}(1 - e^{-tR/L})$; mode 2 (Dm on, t restarted) $0 = Ri_2 + L\,di_2/dt + E$, $i_2 = I_2e^{-tR/L} - \frac ER(1 - e^{-tR/L})$, and $i_2((1-k)T) = I_1$.

**Traps:** do not forget −E/R in both. If the formula gives I1 < 0 the current is discontinuous and these formulas are invalid.

**Example:** Vs = 200 V, R = 4 Ω, L = 5 mH, f = 2 kHz, k = 0.6, E = 30 V → z = 0.4, I1 = 20.08 A, I2 = 24.86 A.

## Chopper RLE ripple: peak-to-peak ΔI and the maximum ripple at k = 0.5
type: formula
keywords: ripple current, peak-to-peak ripple, maximum ripple, delta I, tanh, worst case duty cycle, k = 0.5, 4fL, chopper ripple, load current ripple
source: Topic 5 §4; Revision Part 4 slides 12–14

**Use when:** step-down chopper into R-L(-E), continuous current.

**Formula:**
$\Delta I = I_2 - I_1 = \dfrac{V_s}{R}\,\dfrac{1 - e^{-kz} + e^{-z} - e^{-(1-k)z}}{1 - e^{-z}}$ (peak-to-peak, at the actual k)
$\Delta I_{max} = \dfrac{V_s}{R}\tanh\dfrac{R}{4fL} \approx \dfrac{V_s}{4fL}$ (worst case over k, at k = 0.5; approximation valid when 4fL ≫ R)
(plain: dImax = Vs/R*tanh(R/(4*f*L)) ≈ Vs/(4*f*L))

**Rules of thumb:** ΔI does not depend on E. It falls with f and with L; doubling f halves the ripple. dΔI/dk = 0 gives k = 0.5.

**Traps:** "maximum peak-to-peak ripple" is read two ways in Rashid: the ripple at the given k, or the worst case at k = 0.5. Give both and say which is which.

**Example:** Vs = 200 V, R = 4 Ω, L = 5 mH, f = 2 kHz, k = 0.6 → ΔI = 4.785 A at k = 0.6; ΔImax = 50·tanh(0.1) = 4.983 A (approx. 200/(4·2000·0.005) = 5.0 A).

## Chopper RLE: average and rms load current, source current, input resistance Ri
type: formula
keywords: average load current, Ia, rms load current, Io, average source current, Is, rms switch current, chopper current IR, effective input resistance, Ri, chopper RLE
source: Topic 5 §4; toolkit T06 block B

**Use when:** step-down chopper with freewheeling diode into R-L-E, continuous current.

**Formula:**
- Average load current $I_a = (kV_s - E)/R$ (L has zero average voltage).
- RMS load current, small-ripple approximation $I_o \approx \sqrt{I_a^2 + \Delta I^2/12}$ (= $\sqrt{I_1^2 + I_1\Delta I + \Delta I^2/3}$); exact = numerical integral of i1² over kT and i2² over (1−k)T.
- Average source (switch) current $I_s = \frac1T\int_0^{kT} i_1\,dt \approx kI_a$.
- RMS switch current $I_R = \sqrt{\frac1T\int_0^{kT} i_1^2dt} \approx \sqrt k\,I_o$.
- Effective input resistance $R_i = V_s/I_s \approx V_s/(kI_a)$.
(plain: Ia = (k*Vs - E)/R; Io = sqrt(Ia^2 + dI^2/12); Is = k*Ia; Ri = Vs/Is)

**Traps:** the revision slide defines Ri = Vs/Ia, which is the R-load form (there source current = load current). With a freewheeling diode the source only delivers current during kT, so use Ri = Vs/Is, state it, and mention that Vs/Ia would be the slide's value.

**Example:** Vs = 200 V, R = 4 Ω, L = 5 mH, f = 2 kHz, k = 0.6, E = 30 V → Ia = 22.5 A, Io = 22.54 A, Is = 13.54 A (≈ kIa = 13.5), Ri = 14.77 Ω (Vs/Ia would give 8.89 Ω), IR = 17.51 A.

## Chopper RLE: continuous or discontinuous current, critical inductance
type: formula
keywords: continuous current, discontinuous current, DCM, CCM, critical inductance, Lc, x = E/Vs, continuity condition, chopper, current reaches zero, diode conduction time t2
source: Topic 5 §4; Revision Part 4 slide 13

**Use when:** step-down chopper into R-L-E: deciding CCM vs DCM.

**Formula:** continuous (CCM) as long as $I_1 \ge 0$, i.e.
$x = \dfrac{E}{V_s} \le \dfrac{e^{kz} - 1}{e^{z} - 1}$, $z = TR/L$
Critical inductance: solve $\frac{e^{kz}-1}{e^z-1} = E/V_s$ for z (numerically), then $L_c = TR/z$.

**Discontinuous (DCM):** I1 = 0, $I_2 = \frac{V_s - E}{R}(1 - e^{-kz})$, the diode current decays to zero after $t_2 = \frac LR\ln\left(1 + \frac{RI_2}{E}\right)$, which is shorter than (1−k)T.

**Rules of thumb:** continuous if L/R ≫ T, i.e. Lf ≫ R.

**Traps:** with **E = 0** the right side is positive for every finite L: the current is continuous for any L > 0 and there is **no finite critical inductance** in the exact model. Slide 13 labels the DCM mode-1 interval 0 ≤ t ≤ t2; it is 0 ≤ t ≤ kT.

**Example:** Vs = 100 V, R = 2 Ω, f = 1 kHz, k = 0.3, E = 20 V → x = 0.2, solving gives z = 1.042, Lc = 1.92 mH. At L = 0.5 mH (below Lc): right side = 0.0433 < 0.2 → DCM, I2 = 27.95 A, t2 = 0.333 ms (< (1−k)T = 0.7 ms).

**MATLAB:** `Lc = fzero(@(L) (exp(k*T*R/L)-1)/(exp(T*R/L)-1) - E/Vs, [1e-6 1])`

## How to solve: chopper with R-L-E load (full exam question)
type: recipe
keywords: chopper RLE exam question, DC motor chopper, I1, I2, ripple, Ia, Io, Ri, continuous, step-down chopper calculation, Rashid example 5.2, 2023 Q3b, 2022 Q3
source: Topic 5 §4 "On the exam"; toolkit T06 block B

**Recognise it by:** "a DC chopper feeds an RL load with back emf E: Vs, R, L, f, k, E given. Find (i) I1 (ii) I2 (iii) maximum peak-to-peak ripple (iv) average load current (v) rms load current (vi) effective input resistance Ri (vii) is the current continuous / critical L".

**Steps:**
1. T = 1/f, z = TR/L.
2. $I_1 = \frac{V_s}{R}\frac{e^{kz}-1}{e^z-1} - \frac ER$ (valley).
3. $I_2 = \frac{V_s}{R}\frac{e^{-kz}-1}{e^{-z}-1} - \frac ER$ (peak).
4. ΔI = I2 − I1 at this k; worst case $\frac{V_s}{R}\tanh\frac{R}{4fL}$ at k = 0.5. Give both.
5. $I_a = (kV_s - E)/R$.
6. $I_o \approx \sqrt{I_a^2 + \Delta I^2/12}$ (or exact integral).
7. $I_s \approx kI_a$, $R_i = V_s/I_s$ (state the assumption).
8. Continuity: compare x = E/Vs with $(e^{kz}-1)/(e^z-1)$; CCM if x is smaller.

**Check:** I1 < Ia < I2; I1 ≥ 0 (else DCM, formulas invalid); with a large L/R the ripple is tiny and Io ≈ Ia.

**Example:** Vs = 300 V, R = 5 Ω, L = 10 mH, f = 5 kHz, k = 0.5, E = 50 V → z = 0.1, I1 = 19.25 A, I2 = 20.75 A, ΔI = 1.50 A (k = 0.5 is already the worst case; approx. 300/(4·5000·0.01) = 1.5 A), Ia = (0.5·300 − 50)/5 = 20.0 A, Io ≈ 20.005 A, Is ≈ kIa = 10 A, Ri = 30 Ω, x = 0.167 < 0.488 → continuous.

## How to solve: chopper with R-L-E load, worked example (own numbers)
type: recipe
keywords: chopper RLE worked example, I1 I2 example, ripple example, Ri example, continuity example, DC chopper numbers
source: Topic 5 §4; toolkit T06 block B; numbers checked in Python

**Recognise it by:** the same question type as the RLE chopper recipe; this card only carries a fully checked example.

**Given:** Vs = 200 V, R = 4 Ω, L = 5 mH, f = 2 kHz, k = 0.6, E = 30 V. Ideal switch and diode.

**Steps with numbers:**
1. T = 0.5 ms, z = TR/L = 0.4.
2. I1 = 50·(e^0.24 − 1)/(e^0.4 − 1) − 7.5 = **20.08 A** (valley).
3. I2 = 50·(e^−0.24 − 1)/(e^−0.4 − 1) − 7.5 = **24.86 A** (peak).
4. ΔI = **4.785 A** at k = 0.6; worst case (k = 0.5) 50·tanh(0.1) = **4.983 A**.
5. Ia = (0.6·200 − 30)/4 = **22.5 A** (average).
6. Io = √(22.5² + 4.785²/12) = **22.54 A** rms (exact integral 22.54 A).
7. Is = **13.54 A** (≈ kIa = 13.5 A), Ri = Vs/Is = **14.77 Ω** (slide form Vs/Ia = 8.89 Ω).
8. x = E/Vs = 0.15 < (e^0.24 − 1)/(e^0.4 − 1) = 0.552 → **continuous**. The current would only become discontinuous below L = 0.434 mH.

**Check:** I1 < Ia < I2 ✓.

## How to solve: critical inductance question when E = 0 (three readings)
type: recipe
keywords: critical inductance, E = 0, no back emf, inductance where current becomes discontinuous, chopper discontinuous, linear ripple approximation, Lc = (1-k)R/(2f), 2022 Q3g, Assignment 3.2h
source: Topic 5 §4 and "On the exam" 2022 Q3g

**Recognise it by:** "find the load inductance at which the load current becomes discontinuous" for a chopper with E = 0 (or no E given).

**Steps:**
1. Exact model (slide 13): discontinuity starts when I1 = 0, i.e. E/Vs = (e^{kz} − 1)/(e^z − 1). With E = 0 the left side is 0 and the right side is > 0 for every finite L → **continuous for any L > 0; no finite critical inductance.** Write this as the main answer.
2. Linear-ripple (buck-regulator) reading: current touches zero when ΔI = 2Ia: $\frac{V_sk(1-k)}{fL} = \frac{2kV_s}{R}$ → $L_c = \frac{(1-k)R}{2f}$. Give it as the second reading and say it is only rough when L/R is not ≫ T.
3. If the examiner meant E > 0: solve (e^{kz} − 1)/(e^z − 1) = E/Vs for z, then Lc = TR/z. Show the method.

**Check:** state which reading you use; the exam text asks you to write assumptions down.

**Example:** Vs = 150 V, R = 6 Ω, f = 4 kHz, k = 0.5, E = 0 → exact: no finite Lc; linear reading Lc = 0.5·6/(2·4000) = 0.375 mH.

## How to solve: inductance needed for a ripple limit
type: recipe
keywords: inductance for ripple, ripple specification, percent ripple, choose L, series inductance, chopper design, maximum ripple 10 %, Assignment 3.3
source: Lecture 5 note Assignment 3.3; toolkit T06 block D

**Recognise it by:** "a chopper (DC motor load) has Vs, average current Ia, chopping frequency f; find L so the maximum load ripple is limited to x % of Ia".

**Steps:**
1. Allowed ripple ΔI = x·Ia (peak-to-peak).
2. Worst case over k is k = 0.5: $\Delta I_{max} \approx V_s/(4fL)$.
3. $L = \dfrac{V_s}{4f\,\Delta I}$.
4. Optional: at the actual operating k, use the exact ΔI formula (smaller L needed). Say which you use: Rashid's printed answer uses the worst case.

**Check:** L in mH range for line-frequency-scale choppers (hundreds of Hz), µH for tens of kHz.

**Example:** Vs = 400 V, Ia = 100 A, f = 500 Hz, ripple 5 % → ΔI = 5 A, L = 400/(4·500·5) = 40 mH.

**MATLAB:** `L = Vs/(4*f*ripple*Ia)`

## Step-up chopper: output voltage, ripple, condition for power transfer into a battery
type: formula
keywords: step-up chopper, boost chopper, Vo = Vs/(1-k), regenerative braking, battery E, controllable power transfer, 0 < Vs < E, inductor ripple, step-up
source: Topic 5 §5; Revision Part 4 slides 16–17

**Use when:** switch shorts L across the source during kT; when it opens, L's energy goes through diode D1 into the load in series with Vs. Lossless, CCM.

**Formula:** $\Delta I = \dfrac{V_s}{L}t_1 = \dfrac{V_skT}{L}$ (peak-to-peak), $v_0 = V_s\left(1 + \dfrac{t_1}{t_2}\right) = \dfrac{V_s}{1-k}$ (average output)
(plain: Vo = Vs/(1-k); dI = Vs*k/(f*L))

**Into a battery E:** mode 1 $i_1 = \frac{V_s}{L}t + I_1$ rises; mode 2 $i_2 = \frac{V_s - E}{L}t + I_2$ falls only if Vs < E. **Condition for controllable power transfer: 0 < Vs < E.** Otherwise the current keeps rising (unstable).

**Rules of thumb:** as k → 1, v0 → ∞ in theory; losses cap it. Used for regenerative braking of a DC motor (low E) into a higher-voltage supply.

**Example:** Vs = 48 V, k = 0.75 → v0 = 192 V; with L = 2 mH, f = 10 kHz: ΔI = 48·0.75/(10⁴·0.002) = 1.8 A.

## Step-up chopper with R-E load: I1, I2 and ΔI (and the slide error)
type: formula
keywords: step-up chopper resistive load, boost chopper R load, I1, I2, ripple, slide 19 error, delta I units, Assignment 3.4
source: Topic 5 §5; Revision Part 4 slides 18–19; toolkit T06 block E

**Use when:** step-up chopper whose mode 2 has R (and E) in the loop: $V_s = L\,di_2/dt + Ri_2 + E$. Valid for E ≤ Vs.

**Formula:** with $z = TR/L$:
$I_1 = \dfrac{V_skz}{R}\,\dfrac{e^{-(1-k)z}}{1 - e^{-(1-k)z}} + \dfrac{V_s - E}{R}$, $\quad I_2 = \dfrac{V_skz}{R}\,\dfrac{1}{1 - e^{-(1-k)z}} + \dfrac{V_s - E}{R}$
$\Delta I = I_2 - I_1 = \dfrac{V_s}{R}kz = \dfrac{V_s}{L}kT$

**Traps:** Revision Part 4 slide 19 (lecture deck slide 17) prints ΔI = (Vs/R)kT, which is not even in amperes. Correct: (Vs/R)kz = Vs·kT/L. If E ≥ Vs, L dumps its energy through R into the source and the current becomes discontinuous.

**Example:** Vs = 24 V, R = 8 Ω, L = 4 mH, f = 2 kHz, k = 0.4, E = 0 → z = 1.0, I1 = 4.46 A, I2 = 5.66 A, ΔI = 24·0.4/(2000·0.004) = 1.20 A.

## Quadrants of a DC converter and their physical meaning
type: concept
keywords: quadrant, first quadrant, second quadrant, two-quadrant, four-quadrant, power flow, motoring, regenerative braking, forward braking, reverse motoring, physical meaning of quadrant, 2022 Q3h
source: Topic 5 §6; Revision Part 4 slides 21–27

- The quadrant is the sign pair (load voltage vL, load current iL) the converter can deliver. Power p = vL·iL.
- Positive power (Q1, Q3): energy flows source → load (rectifying / motoring). Negative power (Q2, Q4): energy flows load → source (inverting / regenerative braking).
- DC machine: speed ∝ voltage (E), torque ∝ current.
  - **Q I** (v+, i+): forward motoring.
  - **Q II** (v+, i−): forward regenerative braking.
  - **Q III** (v−, i−): reverse motoring.
  - **Q IV** (v−, i+): reverse regenerative braking.
- A first-quadrant chopper (switch + freewheel diode) can only drive. A two-quadrant converter (S1/D4 + S4/D1) can also brake (current reverses). The four-quadrant H-bridge can drive and brake in both directions of rotation.
- Second-quadrant chopper: S4 on lets E build current in L (rising); S4 off, D1 returns the energy to Vs. Steady state: $I_1 = \frac{-V_s}{R}\frac{1 - e^{-(1-k)z}}{1 - e^{-z}} + \frac ER$, $I_2 = \frac{-V_s}{R}\frac{e^{-kz} - e^{-z}}{1 - e^{-z}} + \frac ER$.

## Four-quadrant H-bridge DC drive: which switch chops, which diode conducts
type: table
keywords: four-quadrant converter, H-bridge DC drive, full bridge chopper, machine drive, S1 S2 S3 S4, D1 D2 D3 D4, shoot-through, dead time, explain four-quadrant, 2023 Q3a
source: Topic 5 §6; Revision Part 4 slide 27

H-bridge: S1/D1 top-left, S4/D4 bottom-left, S3/D3 top-right, S2/D2 bottom-right; machine (R, L, E) between the two midpoints.

| Quadrant | v, i | Mode | Chopping switch | Freewheel / return diode | Fixed state |
|---|---|---|---|---|---|
| I | +, + | forward motoring | S1 | D4 freewheels | S2 on |
| II | +, − | forward braking | S4 (E builds current in L) | D1 returns energy to Vs | D2 conducts |
| III | −, − | reverse motoring | S3 | D2 freewheels | S4 on |
| IV | −, + | reverse braking | S2 | D3 returns energy to Vs | D4 conducts |

**Model answer:** draw the H-bridge and the v–i plane; Q1 machine runs forward as a motor (power to the machine); to brake, reverse the current (Q2): the machine is a generator and its kinetic energy goes back to the source through the diodes (regenerative braking); Q3/Q4 are the same in reverse rotation.

**Traps:** S1 and S4 (or S3 and S2) are in the same leg across Vs: both on = short circuit of the supply (**shoot-through**). The gate drive must include dead time.

## Buck, boost and buck-boost regulators: summary table (CCM)
type: table
keywords: buck converter, boost converter, buck-boost converter, switching regulator, voltage gain, duty cycle, inductor ripple, capacitor ripple, critical inductance, critical capacitance, comparison table, CCM
source: Topic 5 §7; Lecture 5 §5; toolkit T07

Assumptions: lossless, continuous inductor current (CCM), linear current ramps. Va average output, Ia average load current, Is average input current, IL average inductor current, ΔI and ΔVc peak-to-peak, R load, f switching frequency.

| | Buck | Boost | Buck-boost |
|---|---|---|---|
| Va/Vs | k | 1/(1−k) | −k/(1−k) (inverted) |
| Is | kIa | Ia/(1−k) | kIa/(1−k) |
| IL | Ia | Ia/(1−k) | Ia/(1−k) |
| ΔI | Vs k(1−k)/(fL) | Vs k/(fL) | Vs k/(fL) |
| ΔVc | ΔI/(8fC) = Vs k(1−k)/(8LCf²) | Ia k/(fC) | Ia k/(fC) |
| Lc (ΔI = 2IL) | (1−k)R/(2f) | k(1−k)²R/(2f) | (1−k)²R/(2f) |
| Cc (ΔVc = 2Va) | (1−k)/(16Lf²) | k/(2fR) | k/(2fR) |
| Currents | continuous output | continuous input, pulsed output | both pulsed |

Origin: volt-second balance on L. Buck (Vs − Va)t1 = Va t2; boost Vs t1 = (Va − Vs)t2; buck-boost Vs t1 = −Va t2. In the boost and buck-boost the diode is off during t1 and C alone feeds the load → ΔVc = Ia t1/C.

Peak inductor/switch current = IL + ΔI/2, valley = IL − ΔI/2. L > Lc → CCM; L < Lc → DCM.

## How to solve: buck regulator design (k, L, C, critical L and C)
type: recipe
keywords: buck regulator design, buck converter, step-down regulator, choose L, choose C, output ripple, critical inductance buck, critical capacitance, Assignment 3.5
source: Lecture 5 §5.1; toolkit T07 block A

**Recognise it by:** "a buck regulator has Vs, Va, f, R (or Ia), allowed ΔI and ΔVc: find k, L, C, Lc, Cc".

**Steps:**
1. k = Va/Vs.
2. $L = \dfrac{V_sk(1-k)}{f\,\Delta I}$.
3. $C = \dfrac{\Delta I}{8f\,\Delta V_c}$.
4. $L_c = \dfrac{(1-k)R}{2f}$, $C_c = \dfrac{1-k}{16Lf^2}$.
5. Ia = Va/R, Is = kIa, peak current I2 = Ia + ΔI/2, valley I1 = Ia − ΔI/2.

**Check:** CCM needs L > Lc (equivalently I1 > 0). If I1 < 0 the real converter runs in DCM and the gain is no longer k.

**Example:** Vs = 24 V, Va = 9 V, f = 40 kHz, R = 10 Ω, ΔI = 0.5 A, ΔVc = 30 mV → k = 0.375, L = 281.3 µH, C = 52.1 µF, Lc = 78.1 µH (L > Lc → CCM), Cc = 0.087 µF, Ia = 0.9 A, Is = 0.3375 A, I2 = 1.15 A, I1 = 0.65 A.

**MATLAB:** `L = Vs*k*(1-k)/(f*dI); C = dI/(8*f*dVc); Lc = (1-k)*R/(2*f)`

## How to solve: boost regulator (k, ripple, peak current, critical L)
type: recipe
keywords: boost regulator, boost converter design, step-up regulator, inductor ripple, peak inductor current, capacitor ripple, critical inductance boost, Assignment 3.6
source: Lecture 5 §5.2; toolkit T07 block B

**Recognise it by:** "a boost regulator has Vs, Va, Ia, f, L, C: find k, ΔI, peak current, ΔVc, Lc, Cc".

**Steps:**
1. $k = 1 - V_s/V_a$.
2. $\Delta I = V_sk/(fL)$.
3. $I_s = I_L = I_a/(1-k)$; peak $I_2 = I_L + \Delta I/2$.
4. $\Delta V_c = I_ak/(fC)$.
5. R = Va/Ia; $L_c = \dfrac{k(1-k)^2R}{2f}$ (corrected), $C_c = \dfrac{k}{2fR}$.

**Check:** IL − ΔI/2 > 0 ⇔ L > Lc (CCM).

**Traps:** lecture slide 32 prints Lc = k(1−k)R/(2f), one factor (1−k) short. Give the corrected value and mention the slide value (Rashid's printed answers follow the slide).

**Example:** Vs = 12 V, Va = 36 V, Ia = 0.4 A, f = 50 kHz, L = 100 µH, C = 100 µF → k = 0.667, ΔI = 1.6 A, IL = 1.2 A, I2 = 2.0 A, valley 0.4 A, ΔVc = 53.3 mV, R = 90 Ω, Lc = 66.7 µH (slide formula: 200 µH), Cc = 0.074 µF. With the corrected Lc, L = 100 µH is CCM (valley 0.4 A > 0 confirms it).

## How to solve: buck-boost regulator (inverted output, ripple, critical L)
type: recipe
keywords: buck-boost regulator, inverting converter, negative output, buck-boost design, ripple, peak current, critical inductance buck-boost, Assignment 3.7
source: Lecture 5 §5.3; toolkit T07 block C

**Recognise it by:** "a buck-boost regulator has Vs, k, f, L, C, Ia: find Va, ΔVc, ΔI, peak current, Lc, Cc".

**Steps:**
1. $V_a = -V_sk/(1-k)$ (inverted polarity, magnitude can be below or above Vs).
2. $\Delta I = V_sk/(fL)$, $\Delta V_c = I_ak/(fC)$.
3. $I_L = I_a/(1-k)$ (= Is + Ia), $I_s = kI_a/(1-k)$; peak $I_p = I_L + \Delta I/2$.
4. R = |Va|/Ia; $L_c = \dfrac{(1-k)^2R}{2f}$ (corrected), $C_c = \dfrac{k}{2fR}$.

**Traps:** lecture slide 36 writes Lc = (1−k)R/(2f), one (1−k) short (from IL = Ia/(1−k) and Ia = kVs/((1−k)R)). Give the corrected value and the slide value.

**Example:** Vs = 15 V, k = 0.4, f = 40 kHz, L = 200 µH, C = 150 µF, Ia = 1 A → Va = −10 V, ΔI = 0.75 A, ΔVc = 66.7 mV, IL = 1.667 A, Is = 0.667 A, Ip = 2.04 A, R = 10 Ω, Lc = 45 µH (slide: 75 µH), Cc = 0.5 µF.

## Trap: errors in the DC-DC slides (critical L, step-up ripple, Ri, state space)
type: trap
keywords: slide error, critical inductance error, boost Lc wrong, buck-boost Lc wrong, step-up ripple units, Ri definition, Vs/Ia vs Vs/Is, state-space sign typo, Rashid printed answer
source: Topic 5 §4–8; Exam Hub discrepancy table

- **Boost critical L:** slide 32 prints k(1−k)R/(2f). Correct (also Erickson): **k(1−k)²R/(2f)**. Assignment 3.6: 44.4 µH correct vs 133 µH slide.
- **Buck-boost critical L:** slide 36 prints (1−k)R/(2f). Correct: **(1−k)²R/(2f)**. Assignment 3.7: 36 µH vs 48 µH.
- On the exam: give the corrected value and mention the slide value (Rashid's printed answers follow the slide).
- **Step-up ripple:** slide 19 (Part 4) / 17 (lecture) prints ΔI = (Vs/R)kT, wrong units. Correct ΔI = (Vs/R)kz = Vs·kT/L.
- **Ri:** Vs/Ia is the R-load form. With an RL(E) load and freewheeling diode use Ri = Vs/Is, Is ≈ kIa.
- **Buck critical L (1−k)R/(2f) is correct** (no correction needed).
- **State space:** slides 42/44/45 have sign typos in x2'; correct $x_2' = x_1/C - x_2/(RC)$ (slide 43's A1 is right).
- Forgetting −E/R in I1, I2 and Ia is the most common slip.
- Boost into a battery works only for 0 < Vs < E.

## Discontinuous conduction (DCM) gains of buck, boost and buck-boost
type: formula
keywords: DCM, discontinuous conduction mode, DCM gain, K = 2Lf/R, buck DCM, boost DCM, buck-boost DCM, load-dependent gain, below critical inductance
source: toolkit T07 block D and formula sheet (standard results, not derived in the lecture deck)

**Use when:** L < Lc, so the inductor current reaches zero each period. The lecture deck does **not** derive these; the toolkit gives the standard forms. Know that in DCM the output depends on the load as well as on k.

**Formula:** $K = 2Lf/R$.
- Buck: DCM if K < 1 − k; $M = V_a/V_s = \dfrac{2}{1 + \sqrt{1 + 4K/k^2}}$
- Boost: DCM if K < k(1−k)²; $M = \dfrac{1 + \sqrt{1 + 4k^2/K}}{2}$
- Buck-boost: DCM if K < (1−k)²; $|M| = k/\sqrt K$
(plain: K = 2*L*f/R; Mbuck = 2/(1+sqrt(1+4*K/k^2)))

**Traps:** check the boundary first; if K is above the limit the converter is in CCM and the CCM gain applies. DCM gain is always higher than the CCM gain at the same k.

**Example:** buck, k = 0.5, L = 10 µH, f = 100 kHz, R = 8 Ω → K = 0.25 < 0.5 → DCM, M = 2/(1 + √5) = 0.618 (CCM would give 0.5).

## Regulators in practice: PFC boost, frequency limits, losses
type: concept
keywords: power factor correction, PFC, boost PFC, practical boost gain, ESR, inductor resistance, k max, switching frequency limit, oscillator period, frequency-limiting parameters
source: Topic 5 §5, §7; Lecture 5 §5, §6

- With inductor resistance and capacitor ESR the boost and buck-boost gains do not go to infinity as k → 1; they peak and fall. Real boosts stop around k ≈ 0.8–0.9.
- k can only vary between kmin and kmax because the switch needs a minimum time to turn on and off; this limits the output range.
- Ripple ∝ 1/f, so f should be as high as the devices allow (smaller ripple, smaller L and C). Rule of thumb: oscillator period ≈ 100× the transistor switching time (0.5 µs switching → 50 µs → 20 kHz max).
- Design checks: inductor ripple, fmax, CCM vs DCM, minimum L for CCM, THD.
- **PFC boost:** diode rectifier → boost → capacitor. The inductor current is controlled to follow a rectified sine in phase with the line voltage → sinusoidal input current, PF ≈ 1. Outer voltage loop (Vo vs Vref) times the rectified input voltage = current reference; inner current loop drives the switch.
- The three-phase boost PFC runs in DCM on purpose: then the average inductor current per cycle follows the input voltage by itself.

## Chopper input current harmonics and the LC input filter
type: formula
keywords: input filter, LC filter, chopper input current, harmonics, Le, Ce, filter resonance f0, attenuation, 40 dB per decade, source current harmonic, Fourier pulse train
source: Topic 5 §8; Lecture 5 §8; Assignment 3.8

**Use when:** the source current of a chopper is a pulse train of height Ia and width kT, and an Le–Ce filter keeps the harmonics out of the supply.

**Formula:** n-th harmonic of the chopper current, **peak** $I_{nh} = \dfrac{2I_a}{n\pi}|\sin n\pi k|$ (largest fundamental at k = 0.5: 2Ia/π). Through the filter:
$I_{ns} = \dfrac{I_{nh}}{1 + (2n\pi f)^2L_eC_e} = \dfrac{I_{nh}}{1 + (nf/f_0)^2}$, $f_0 = \dfrac{1}{2\pi\sqrt{L_eC_e}}$
(plain: f0 = 1/(2*pi*sqrt(Le*Ce)); Ins = Inh/(1+(n*f/f0)^2))

**Rules of thumb:** 40 dB/decade above f0; put f0 well below the switching frequency. DC part of the source current = kIa.

**Example:** Ia = 10 A, k = 0.5, f = 20 kHz, Le = 1 mH, Ce = 50 µF → f0 = 711.8 Hz; I1h = 6.37 A peak (4.50 A rms); reaching the supply: 6.37/(1 + (20000/711.8)²) = 8.05 mA peak (factor 0.00126).

## State-space averaging of the buck converter
type: concept
keywords: state-space averaging, averaged model, small-signal model, buck state equations, A1 A2 B1 B2, averaged switch, feedback design
source: Topic 5 §8; Lecture 5 §7 (light exam weight)

- Needed for feedback design: how vo moves when k moves a little.
- Buck, states x1 = iL, x2 = vC, input u1 = Vs. Mode 1: $A_1 = \begin{pmatrix}0 & -1/L\\ 1/C & -1/(RC)\end{pmatrix}$, $B_1 = (1/L, 0)^T$. Mode 2: A2 = A1, B2 = 0.
- Average weighted by time share: A = kA1 + (1−k)A2, B = kB1 + (1−k)B2.
- Result: $x_1' = -x_2/L + k u_1/L$, $x_2' = x_1/C - x_2/(RC)$: a source kVs driving an LC low-pass into R.
- Setting x' = 0 gives back Va = kVs.
- The slides (42, 44, 45) have sign typos in x2'; slide 43's A1 is the correct one.
