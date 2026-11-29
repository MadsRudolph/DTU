# 62755 Power Electronics: power diodes and diode circuits (Topic 2)

## Shockley diode equation and thermal voltage
type: formula
keywords: Shockley equation, diode equation, diode current, saturation current, leakage current, IS, emission coefficient, ideality factor, n, thermal voltage, VT, kT/q, Boltzmann
source: Topic 2 §1 (slides 3–8); toolkit T02 block A

**Formula:** $I_D = I_S\left(e^{V_D/(nV_T)} - 1\right)$, $V_T = kT/q$
(plain: ID = IS*(exp(VD/(n*VT)) - 1); VT = k*T/q)

**Symbols:** $I_D$ diode current, anode→cathode (A); $V_D$ anode–cathode voltage (V); $I_S$ reverse saturation (leakage) current, $10^{-6}$–$10^{-15}$ A; n emission coefficient, 1 to 2 (1.1–1.8 for real Si); $k = 1.3806\cdot10^{-23}$ J/K; $q = 1.6022\cdot10^{-19}$ C; T junction temperature in **kelvin** (273 + °C).

**Standard value:** $V_T$ = 25.7 mV at 25 °C. Exam questions sometimes give 25 mV: use what is given.

**Rules:** for $V_D \ge 0.1$ V the −1 can be dropped: $I_D \approx I_Se^{V_D/nV_T}$. On a log axis the current rises one decade per $nV_T\ln10$ = 57.6 mV (n = 1, $V_T$ = 25 mV).

**MATLAB:** `ID = IS*(exp(VD/(n*VT)) - 1)`

## Diode regions: forward, reverse, breakdown
type: concept
keywords: forward bias, reverse bias, breakdown region, cut-in voltage, threshold voltage, turn-on voltage, knee, reverse breakdown voltage VBR, diode characteristic
source: Topic 2 §1

- **Forward biased** ($V_D > 0$): tiny current below the cut-in (threshold) voltage ≈ 0.7 V for Si, then the current shoots up (the knee).
- **Reverse biased** ($V_D < 0$, from about −0.1 V): $I_D \approx -I_S$, constant and tiny.
- **Breakdown** ($V_D < -V_{BR}$, often > 1000 V for power diodes): reverse current rises sharply; not destructive if the power stays within the data-sheet limit.
- A diode cannot be commanded: it turns on when the anode is more positive than the cathode and turns off when its current tries to reverse.
- Two non-idealities matter in power circuits: the forward drop (0.7–1.5 V → conduction loss) and reverse recovery (loss, spikes, EMI).

## How to solve: reverse saturation current I_S from one measured point
type: recipe
keywords: find IS, saturation current from measurement, leakage current calculation, diode forward voltage at current, Shockley inverse
source: Topic 2 §1 (Example 2.1); toolkit T02 block A

**Recognise it by:** "forward drop $V_D$ at current $I_D$, emission coefficient n, temperature: find $I_S$".

**Steps:**
1. $V_T = kT/q$ (25.7 mV at 25 °C) unless given.
2. $I_S = \dfrac{I_D}{e^{V_D/(nV_T)} - 1}$.
3. Inverse question (find $V_D$ at a new current): $V_D = nV_T\ln(I_D/I_S + 1)$.

**Check:** $I_S$ should land between $10^{-15}$ and $10^{-6}$ A.

**Example:** $V_D$ = 1.0 V at 100 A, n = 1.8, $V_T$ = 25.7 mV → exponent 1.0/0.04626 = 21.6 → $I_S$ = **4.09 × 10⁻⁸ A**.

**MATLAB:** `IS = ID/(exp(VD/(n*VT)) - 1)`

## How to solve: diode I–V table, plot, V_on and R_on (linear model)
type: recipe
keywords: Von, Ron, linear diode model, piecewise linear, secant, tangent, dynamic resistance, rd, diode table, I-V characteristic, plot diode curve, threshold voltage, on-resistance
source: Topic 2 §1.1; Sample Exam 2022 Q1d; toolkit T02 block A

**Recognise it by:** "given n, $I_S$, $V_T$, tabulate $I_D$ for $V_D$ = …, plot it, and estimate $V_{on}$ and $R_{on}$".

**Steps:**
1. Fill the table: $I_D = I_S(e^{V_D/(nV_T)} - 1)$ for each V.
2. Plot on linear axes: flat near zero, then almost vertical (the knee). On a log axis it is a straight line.
3. Linear model $v_D \approx V_{on} + R_{on}i_D$. State which method you use:
   - **Secant** through the two highest points: $R_{on} = \dfrac{V_2 - V_1}{I_2 - I_1}$, $V_{on} = V_1 - R_{on}I_1$.
   - **Tangent** at an operating current $I_Q$: $r_d = nV_T/I_Q$, $V_{on} = V_Q - nV_T$, with $V_Q = nV_T\ln(I_Q/I_S + 1)$.
4. Remark: a real power diode has a larger $R_{on}$ (bulk and contact resistance not in the Shockley equation); a smaller $I_S$ or larger n moves the knee up.

**Example:** n = 1, $I_S = 10^{-14}$ A, $V_T$ = 25 mV: 0.5 V → 4.85 µA, 0.6 V → 0.265 mA, 0.7 V → 14.5 mA, 0.8 V → 0.790 A. Secant 0.7–0.8 V: $R_{on}$ = 0.1/(0.790 − 0.0145) = **0.129 Ω**, $V_{on}$ ≈ **0.70 V**. Tangent at 5 A: $V_Q$ = 0.846 V, $r_d$ = 5 mΩ, $V_{on}$ = 0.821 V.

**MATLAB:** `I = IS*(exp(V/(n*VT)) - 1); Ron = (V2-V1)/(I2-I1); Von = V1 - Ron*I1`

## Reverse recovery: definitions and formulas
type: formula
keywords: reverse recovery, trr, reverse recovery time, ta, tb, IRR, peak reverse recovery current, QRR, stored charge, recovery charge, softness factor, SF, di/dt, soft recovery, abrupt recovery
source: Topic 2 §2 (slides 9–11); toolkit T02 block B

**Formula:** $t_{rr} = t_a + t_b$, $I_{RR} = t_a\dfrac{di}{dt}$, $SF = \dfrac{t_b}{t_a}$, $Q_{RR} \approx \tfrac12I_{RR}t_a + \tfrac12I_{RR}t_b = \tfrac12I_{RR}t_{rr}$
With SF given: $t_a = \dfrac{t_{rr}}{1 + SF}$, $t_b = t_{rr} - t_a$.
(plain: ta = trr/(1+SF); IRR = ta*didt; QRR = IRR*trr/2)

**Symbols:** $t_{rr}$ = from the forward current's zero crossing until the reverse current has decayed to 25 % of $I_{RR}$; $t_a$ = zero crossing → reverse peak (junction charge); $t_b$ = reverse peak → 0.25 $I_{RR}$ (bulk charge); di/dt = rate of fall of the forward current, set by the circuit (often $V/L_{stray}$), in A/s (80 A/µs = 80·10⁶ A/s); $I_{RR}$ = peak reverse current (A); $Q_{RR}$ = area of the negative triangle (C).

**Soft vs abrupt:** SF = 1 soft recovery; SF ≪ 1 abrupt (snappy) recovery → large $L\,di/dt$ spikes.

**Simplified (t_b negligible, t_rr ≈ t_a):** $Q_{RR} = \tfrac12\dfrac{di}{dt}t_{rr}^2$, $I_{RR} = \sqrt{2Q_{RR}\,di/dt} = 2Q_{RR}/t_{rr}$, $t_{rr} = \sqrt{2Q_{RR}/(di/dt)}$.

## How to solve: reverse recovery with a softness factor (I_RR, Q_RR, plot)
type: recipe
keywords: reverse recovery calculation, softness factor given, peak reverse current, stored charge, plot reverse recovery, trr di/dt SF, diode turn-off
source: Topic 2 §2; Sample Exam 2023 Q1d; toolkit T02 block B

**Recognise it by:** "$t_{rr}$, di/dt and softness factor SF given: find (i) $I_{RR}$, (ii) $Q_{RR}$, (iii) plot the current, (iv) effect of $t_{rr}$".

**Steps:**
1. State the assumption: $SF = t_b/t_a$ (Rashid), triangular reverse pulse.
2. $t_a = t_{rr}/(1 + SF)$, $t_b = t_{rr} - t_a$.
3. $I_{RR} = t_a\cdot di/dt$ (convert A/µs to A/s or keep µs consistently).
4. $Q_{RR} = \tfrac12I_{RR}t_{rr}$.
5. Plot: forward current falling at di/dt, through zero at t = 0, down to $-I_{RR}$ at $t_a$, back to ≈ 0 at $t_{rr}$; shade the triangle = $Q_{RR}$.
6. Effect: recovery loss ≈ $Q_{RR}V_Rf_s$, extra current peak in the switch turning on, $L\,di/dt$ spikes/EMI, limits $f_s$.

**Check:** ignoring SF (using $t_a = t_{rr}$) gives a too-large answer; the question gives SF so you use it.

**Example:** $t_{rr}$ = 4 µs, di/dt = 50 A/µs, SF = 0.6 → $t_a$ = 2.5 µs, $t_b$ = 1.5 µs, $I_{RR}$ = 2.5·50 = **125 A**, $Q_{RR}$ = ½·125·4 µs = **250 µC**. (Ignoring SF would give 200 A, 400 µC.)

**MATLAB:** `ta = trr/(1+SF); IRR = ta*didt; QRR = IRR*trr/2`

## How to solve: reverse recovery when t_b is negligible (Q_RR and I_RR from t_rr)
type: recipe
keywords: reverse recovery simplified, storage charge, QRR from trr, IRR from QRR, trr from QRR, no softness factor
source: Topic 2 §2 (Example 2.2); toolkit T02 block B2

**Recognise it by:** $t_{rr}$ and di/dt given, no softness factor; or $Q_{RR}$ and di/dt given and $t_{rr}$ asked.

**Steps:**
1. Assume $t_b \approx 0$, so $t_{rr} \approx t_a$ (state it).
2. $Q_{RR} = \tfrac12\dfrac{di}{dt}t_{rr}^2$.
3. $I_{RR} = \sqrt{2Q_{RR}\dfrac{di}{dt}}$ (= $t_{rr}\cdot di/dt$ = $2Q_{RR}/t_{rr}$).
4. Inverse: $t_{rr} = \sqrt{2Q_{RR}/(di/dt)}$.

**Example:** $t_{rr}$ = 2 µs, di/dt = 40 A/µs → $Q_{RR}$ = ½·40·10⁶·(2·10⁻⁶)² = **80 µC**, $I_{RR} = \sqrt{2\cdot80\cdot10^{-6}\cdot40\cdot10^6}$ = **80 A**.

**MATLAB:** `QRR = didt*trr^2/2; IRR = sqrt(2*QRR*didt)`

## Why reverse recovery matters (model answer)
type: concept
keywords: importance of reverse recovery, effect of recovery time, recovery loss, EMI, voltage spike, switching frequency limit, fast recovery diode, why trr matters
source: Topic 2 §2; Sample Exam 2023 Q1d(iv), 2022 Q1e

- In forward conduction minority carriers are stored in the junction and bulk. When the current reverses they must be swept out or recombine, so the diode conducts **backwards** for $t_{rr} = t_a + t_b$, peak $I_{RR}$, charge $Q_{RR} \approx \tfrac12I_{RR}t_{rr}$.
- During $t_{rr}$ the diode conducts backwards **while reverse voltage is already across it** → recovery loss ≈ $Q_{RR}V_Rf_s$, growing with switching frequency.
- $I_{RR}$ flows through the **switch that is turning on** (e.g. the MOSFET in a buck when the freewheeling diode recovers) → extra current peak and turn-on loss there.
- A snappy end of $I_{RR}$ (low SF) gives $L\,di/dt$ voltage spikes and ringing → overvoltage stress, EMI, snubber needed.
- It limits the switching frequency: $t_{rr}$ must be small compared with the period → fast-recovery, Schottky or SiC diodes in choppers and inverters; slow general-purpose diodes are fine at 50 Hz.

**Example:** $Q_{RR}$ = 2 µC, $V_R$ = 400 V, $f_s$ = 20 kHz → recovery loss ≈ 2·10⁻⁶·400·20 000 = **16 W**.

## Power diode types
type: table
keywords: diode types, general purpose diode, standard recovery, fast recovery diode, Schottky diode, SiC Schottky, epitaxial, recovery time comparison, diode selection
source: Topic 2 §3 (Lecture 2 slides 13–18)

| Type | $t_{rr}$ | Ratings | Use |
|---|---|---|---|
| General purpose (standard) | ≈ 25 µs | up to 6000 V, 4500 A | line-frequency (50 Hz) rectifiers; stud or press-pack packages |
| Fast recovery | < 5 µs (epitaxial down to 50 ns) | 50 V – 6 kV, up to ~1100 A | DC-DC and DC-AC converters; recovery controlled by Pt/Au diffusion |
| Schottky (metal–semiconductor) | practically none (majority carriers only) | ≤ 100 V, 1–400 A | low-voltage high-current supplies; low forward drop but higher leakage |
| SiC Schottky | no reverse recovery, $Q_{RR}$ ≈ 21 nC (600 V/6 A) | 600 V+ | high-frequency, high-efficiency converters; switching independent of temperature |

Trade-off in Schottky diodes: lower forward drop ↔ more leakage.

## How to solve: voltage sharing of series-connected diodes
type: recipe
keywords: series diodes, voltage sharing, sharing resistors, leakage current, reverse voltage division, HVDC, equal sharing resistor, R1 R2
source: Topic 2 §4 (slides 12–15); toolkit T02 block C

**Recognise it by:** "two diodes in series block $V_D$, leakage currents $I_{S1}$, $I_{S2}$: find each diode's voltage with resistor R across each / find R for equal sharing".

**Steps:**
1. Same current through the series string: $I_{S1} + V_{D1}/R_1 = I_{S2} + V_{D2}/R_2$, and $V_{D1} + V_{D2} = V_D$.
2. Equal resistors R: $V_{D1} = \dfrac{V_D + R(I_{S2} - I_{S1})}{2}$, $V_{D2} = V_D - V_{D1}$.
3. Equal sharing ($V_{D1} = V_{D2} = V_D/2$): pick $R_1$, then $\dfrac{V_D/2}{R_2} = \dfrac{V_D/2}{R_1} + I_{S1} - I_{S2}$.
4. Capacitors across each diode handle the transient sharing (rate of rise).

**Check:** the diode with the **smaller** leakage takes the larger voltage with equal R, and needs the **smaller** resistor for equal sharing. Sharing-resistor loss $(V_D/2)^2/R$ must be reasonable (avoid kΩ at kV).

**Example:** $V_D$ = 3 kV, $I_{S1}$ = 20 mA, $I_{S2}$ = 25 mA, R = 50 kΩ → $V_{D1}$ = (3000 + 50 000·0.005)/2 = **1625 V**, $V_{D2}$ = **1375 V**. Equal sharing with $R_1$ = 50 kΩ: 1500/$R_2$ = 0.030 + 0.020 − 0.025 = 0.025 A → $R_2$ = **60 kΩ**.

## Parallel-connected diodes: current sharing
type: concept
keywords: parallel diodes, current sharing, thermal runaway, series resistor, coupled inductors, dynamic sharing, forward drop mismatch
source: Topic 2 §5 (slides 16–17)

- Diodes are paralleled for more current. Current divides according to the forward drops, which differ slightly.
- The hotter diode drops less voltage, takes more current, gets hotter → thermal runaway risk (negative temperature coefficient of $V_F$).
- **Static sharing:** small series resistors (lossy) or equal lead lengths/inductances.
- **Dynamic sharing:** coupled inductors: if $i_{D1}$ rises, $L_1\,di/dt$ induces an opposing voltage that pushes current into $D_2$. Bulky, expensive, can make voltage spikes.

## How to solve: diode with an RC circuit (capacitor charging or discharging)
type: recipe
keywords: diode RC circuit, capacitor charging through diode, capacitor discharge, time constant RC, peak current, energy dissipated in resistor, vc(t)
source: Topic 2 §6.1; Assignment 2.2; toolkit T02 block D

**Recognise it by:** a diode, R and C with a DC source switched in, or a pre-charged capacitor discharging through R and a diode.

**Steps:**
1. Ideal diode ($V_D$ = 0, $t_{rr}$ = 0) unless told otherwise.
2. Charging from $V_s$: $i = \dfrac{V_s}{R}e^{-t/RC}$, $v_c = V_s(1 - e^{-t/RC})$, $dv_c/dt|_0 = V_s/(RC)$.
3. Discharging from $V_{c0}$: peak current $V_{c0}/R$, $v_c = V_{c0}e^{-t/RC}$.
4. Energy into R: $\tfrac12CV^2$ (full charge or full discharge); $\tau = RC$, done after ≈ 5τ.
5. The current never reaches zero, so the diode never turns off by itself.

**Example:** C = 0.5 µF pre-charged to 100 V, R = 20 Ω → $I_{peak}$ = **5 A**, τ = 10 µs, $W_R$ = ½·0.5 µF·100² = **2.5 mJ**, $v_c$(5 µs) = 100·e^{−0.5} = **60.65 V**.

## How to solve: diode with an RL circuit and the freewheeling diode
type: recipe
keywords: diode RL circuit, inductor current rise, time constant L/R, stored energy inductor, initial di/dt, freewheeling diode, switch opening inductive load, current decay
source: Topic 2 §6.2, §7; Assignment 2.3; toolkit T02 block E

**Recognise it by:** a DC source switched onto R in series with L through a diode; or "the switch opens, what does the freewheeling diode do".

**Steps:**
1. Switch closed: $i(t) = \dfrac{V_s}{R}(1 - e^{-tR/L})$, $\tau = L/R$, $di/dt|_0 = V_s/L$, $v_L = V_se^{-tR/L}$.
2. Final current $I = V_s/R$; stored energy $W = \tfrac12LI^2$.
3. Switch opens at $t_1$ with current $I_1$; the freewheeling diode $D_m$ across the load conducts: $i_2(t) = I_1e^{-tR/L}$ (time restarted), energy $\tfrac12LI_1^2$ burnt in R.
4. Without $D_m$: $L\,di/dt$ becomes enormous → arc across the switch. That is why every inductive load (motor, relay) gets a diode.

**Example:** $V_s$ = 100 V, R = 5 Ω, L = 10 mH, ideal diode → I = **20 A**, W = ½·0.01·400 = **2 J**, di/dt(0) = 100/0.01 = **10 000 A/s**, τ = 2 ms, i(2 ms) = 12.64 A. Switch opened when i = 20 A: 2 ms later the freewheeling current is 20·e^{−1} = 7.36 A.

## How to solve: diode with an LC circuit (resonant charging)
type: recipe
keywords: diode LC circuit, resonant charging, capacitor charges to twice supply, half sine current, conduction time pi sqrt(LC), peak current sqrt(C/L), charge reversal
source: Topic 2 §6.3; Assignment 2.4; toolkit T02 block F

**Recognise it by:** DC source (or pre-charged C) + L + C + diode, no resistor: find peak current, conduction time, final capacitor voltage.

**Steps:**
1. $\omega_0 = 1/\sqrt{LC}$.
2. With $v_c(0) = 0$: $i = V_s\sqrt{C/L}\sin\omega_0t$, $v_c = V_s(1 - \cos\omega_0t)$.
3. Peak current $I_p = V_s\sqrt{C/L}$ at $t_1/2$.
4. The diode stops the current at its first zero: $t_1 = \pi\sqrt{LC}$; capacitor left at $2V_s$.
5. With initial voltage $V_{c0}$: replace $V_s$ by $(V_s - V_{c0})$ in the current; final $v_c = 2V_s - V_{c0}$. No source ($V_s$ = 0): charge reversal, $v_c$ ends at $-V_{c0}$.

**Check:** state your reading of the circuit if the source value is missing (the course's Assignment 2.4 figure has a source but no value).

**Example:** $V_s$ = 100 V, C = 10 µF, L = 40 µH, $v_c(0)$ = 0 → $\sqrt{C/L}$ = 0.5 S, $I_p$ = **50 A**, $t_1 = \pi\cdot20$ µs = **62.83 µs**, $v_c$ = **200 V**.

## How to solve: diode with an RLC circuit (underdamped)
type: recipe
keywords: diode RLC circuit, damping factor alpha, resonant frequency omega0, ringing frequency omega r, underdamped, overdamped, critically damped, conduction time, capacitor final voltage
source: Topic 2 §6.4; Assignment 2.5; toolkit T02 block G

**Recognise it by:** DC source, series R, L, C and a diode; $i(0) = 0$, $v_c(0) = 0$: find i(t), conduction time.

**Steps:**
1. $\alpha = R/(2L)$, $\omega_0 = 1/\sqrt{LC}$.
2. Case: $\alpha < \omega_0$ underdamped; $\alpha = \omega_0$ critical ($R = 2\sqrt{L/C}$); $\alpha > \omega_0$ overdamped (current never crosses zero → diode stays on).
3. Underdamped: $\omega_r = \sqrt{\omega_0^2 - \alpha^2}$, $i(t) = \dfrac{V_s}{\omega_rL}e^{-\alpha t}\sin\omega_rt$.
4. Diode turns off at $t_c = \pi/\omega_r$; capacitor left at $v_c = V_s(1 + e^{-\alpha\pi/\omega_r})$.
5. Peak current at $t_p = \tan^{-1}(\omega_r/\alpha)/\omega_r$.

**Example:** $V_s$ = 100 V, L = 1 mH, C = 0.1 µF, R = 50 Ω → α = 25 000 s⁻¹, $\omega_0$ = 100 000 rad/s (underdamped), $\omega_r$ = 96 825 rad/s, $i = 1.033e^{-25000t}\sin(96825t)$ A, $t_c$ = **32.45 µs**, peak 0.712 A at 13.6 µs, $v_c(t_c)$ = **144.4 V**. Critical R = 2√(L/C) = 200 Ω.

**MATLAB:** `a = R/(2*L); w0 = 1/sqrt(L*C); wr = sqrt(w0^2 - a^2); tc = pi/wr`

## Traps: diodes and diode circuits
type: trap
keywords: diode mistakes, softness factor ignored, ideal diode assumption, 0.7 V drop, series diode resistor wrong, kelvin temperature, A per microsecond units, LC circuit reading
source: Topic 2 bug boxes (§4, §6.2, §6.3)

- **Ignoring SF:** with a given softness factor, $t_a = t_{rr}/(1 + SF)$, not $t_{rr}$. Using $t_{rr}$ overestimates $I_{RR}$ and $Q_{RR}$.
- **Units:** 80 A/µs = 80·10⁶ A/s; µs × A/µs gives A directly.
- **Ideal diode:** the course (and Rashid) take the diode in RC/RL/LC/RLC problems as ideal. Using a 0.7 V drop gives slightly different numbers (e.g. 54.83 A instead of 55 A): only do it if asked.
- **Series sharing:** the group report's $R_2$ = 998 kΩ for $R_1$ = 1 kΩ is wrong; the correct value is ≈ 1.002 kΩ. Smaller leakage ↔ smaller resistor.
- **Temperature in kelvin** in $V_T = kT/q$.
- **LC circuit with $V_s$ and $V_{c0}$ both 220 V:** no current would flow; the intended problem is charge reversal (no source), final $v_c = -V_{c0}$. State your reading.
- **Recovery is not an issue at 50 Hz** for line rectifiers; it matters in high-frequency converters.
