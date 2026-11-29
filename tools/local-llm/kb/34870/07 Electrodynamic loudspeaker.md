# 34870 Topic 7: The electrodynamic (moving-coil) loudspeaker (Lecture 7, Lab D)

## Explain: the parts of a moving-coil loudspeaker and how it works
type: concept
keywords: sketch loudspeaker, moving coil, electrodynamic loudspeaker, parts, voice coil, magnet, gap, cone, dust cap, surround, spider, basket, former, højttaler, how it works, oral topic 7
source: Lecture 7 §1; Oral Question Bank Topic 7 E1; Oral Topics 07

- **Magnet + pole pieces** make a radial magnetic field B in an annular **gap**.
- The **voice coil** (wire length l in the gap) is wound on a **former** glued to the **cone** (diaphragm).
- **Surround** (outer rim) and **spider** (inner suspension) centre the coil and act as the **spring** (compliance C_MS) with losses (R_MS).
- **Dust cap** closes the centre; the **basket** holds it all; often a vent in the pole piece.
- Current i in the coil gives a force $f = Bl\,i$ (Lorentz). The cone moves with velocity u and radiates from **both** faces (front and back in antiphase).
- The moving coil induces a back-EMF $e = Bl\,u$ (Faraday) that opposes the current.
- Types: woofer (big cone, LF), midrange, tweeter (small dome, HF), full range (compromise). Same physics, scaled.
- Draw: cross-section, then the three-domain circuit, then the impedance curve.

## Explain: the loudspeaker's equivalent circuit
type: concept
keywords: equivalent circuit loudspeaker, three domains, gyrator Bl, area transformer S_D, R_E, L_E, M_MD, C_MS, R_MS, radiation impedance front back, total mass M_MS, total resistance R_MT, electrical damping, Leach
source: Lecture 7 §2, §4; Board Derivations D8

- **Electrical:** generator e_g (amplifier, R_g ≈ 0), voice-coil resistance R_E, inductance L_E (lossy, with R_E' for eddy currents).
- **Electromechanical coupling (gyrator):** $f = Bl\,i$ and $e = Bl\,u$. An electrical impedance Z_E appears on the mechanical side as $(Bl)^2/Z_E$.
- **Mechanical:** $M_{MD}$ (coil + diaphragm, **without** air), compliance $C_{MS}$ and resistance $R_{MS}$ of spider + surround.
- **Mechanoacoustic coupling (transformer):** $U_D = S_D u$, $f = S_D p$. Acoustic loads front $Z_{AF}$ and back $Z_{AB}$ appear as $S_D^2 Z_A$, in series.
- Infinite baffle, ka < 1: each face sees $M_{A1} = 8\rho/(3\pi^2 a)$.
- **Totals:** $M_{MS} = M_{MD} + 2S_D^2M_{A1}$; $R_{MT} = R_{MS} + (Bl)^2/R_E$. The term $(Bl)^2/R_E$ is **electrical damping**: the back-EMF drives a current through the low R_E (and amplifier), which brakes the cone. It is normally much larger than R_MS.
- The model is small-signal and linear.

**Our woofer:** M_A1 = 3.07 kg/m⁴ (a = 105.5 mm) = 3.8 g of air per face, so fitted M_MD 36.7 g → M_MS ≈ 44 g.

## Explain: why a loudspeaker is mass-controlled (and a dynamic mic damping-controlled)
type: concept
keywords: mass control, mass-controlled, acceleration, far-field pressure proportional to acceleration, flat above resonance, dynamic microphone damping control, velocity, excursion grows at low frequency, why flat
source: Lecture 7 §3; Oral Topics 07; Cross-topic questions

- A small piston in a baffle radiates $p(r) = j\rho\omega U\dfrac{e^{-jkr}}{2\pi r} = \rho S_D\,a_{cone}\dfrac{e^{-jkr}}{2\pi r}$: far-field **pressure ∝ cone acceleration**.
- A flat response needs constant acceleration for a constant voltage. Above f_S the moving mass dominates: $a = Bl\,i/M_{MS}$, $i \approx e_g/R_E$ → constant. That is **mass control**: a 2nd-order **high-pass**, flat above f_S.
- "Mass-controlled" refers to the **velocity** falling as 1/ω; the pressure is flat because p ∝ ωu.
- Dynamic microphone: output $e = Bl\,u$ ∝ velocity → wants **damping control** (band-pass around resonance). Condenser mic: output ∝ displacement → **stiffness control** (low-pass).
- Cost: $p \propto \omega^2 x$, so the same pressure at half the frequency needs **four times** the displacement. Bass is paid for in excursion.

## How to derive: the flat pass-band level of a loudspeaker
type: recipe
keywords: derive sensitivity, pressure response, flat level, p_1m, rho/(2 pi) Bl S_D/(R_E M_MS), mass controlled, voltage drive, D17, dB re 1 Pa/V, 2.83 V
source: Lecture 7 §3–5; Board Derivations D17

**Recognise it by:** "show that the response is flat above f_S" / "compute the sensitivity at 1 V, 1 m".

**Steps:**
1. Far field, half space: $p = \dfrac{\rho}{2\pi r}\,j\omega S_D u$.
2. Voltage drive, L_E ignored: $u = \dfrac{Bl\,e_g/R_E}{j\omega M_{MS} + R_{MT} + 1/(j\omega C_{MS})}$.
3. Above f_S the mass term wins: $u \approx \dfrac{Bl\,e_g}{j\omega M_{MS}R_E}$.
4. $p = \dfrac{\rho}{2\pi r}\dfrac{Bl\,S_D}{R_E M_{MS}}e_g$: no ω left → flat.
5. Sensitivity (1 V, 1 m): $p_{1m} = \dfrac{\rho}{2\pi}\dfrac{Bl\,S_D}{R_EM_{MS}}$ (rms Pa per V rms). SPL = 20 log(p/20 µPa); at 2.83 V add 9.0 dB.

**Check:** typical 80–90 dB SPL at 1 V; result is on-axis and assumes ka < 1 (no beaming) and an infinite baffle.

**Example:** Bl = 7 T·m, S_D = 201 cm² (a = 8 cm), R_E = 6 Ω, M_MS = 25 g, ρ = 1.2 → p_1m = 0.1910 × 7 × 0.0201/(6 × 0.025) = 0.179 Pa → **79.0 dB SPL at 1 V**, 88.1 dB at 2.83 V (−14.9 dB re 1 Pa/V).

**Our woofer** (Bl 8.28, S_D 0.0350 m², R_E 5.7 Ω, M_MS 44.2 g): 0.219 Pa → 80.8 dB at 1 V.

## Loudspeaker pressure transfer function (2nd-order high-pass)
type: formula
keywords: transfer function loudspeaker, second-order high-pass, Q_TS, omega_S, 12 dB per octave, 40 dB per decade, Butterworth 0.707, sensitivity, infinite baffle
source: Lecture 7 §5

**Use when:** describing or sketching the low-frequency response of a driver on an infinite baffle.

**Formula:** $p(r) = \dfrac{\rho}{2\pi}\dfrac{Bl\,S_D}{R_EM_{MS}}\;\dfrac{(j\omega/\omega_S)^2}{(j\omega/\omega_S)^2 + (1/Q_{TS})(j\omega/\omega_S) + 1}\;\dfrac{e^{-jkr}}{r}e_g$
(plain: p = rho/(2*pi)*Bl*SD/(RE*MMS) * s^2/(s^2+s/QTS+1) * eg/r, with s = j*f/fS)

**Symbols:** $\omega_S = 1/\sqrt{M_{MS}C_{MS}}$, $Q_{TS} = \dfrac{1}{R_{MT}}\sqrt{\dfrac{M_{MS}}{C_{MS}}}$, $R_{MT} = R_{MS} + (Bl)^2/R_E$.

**Rules of thumb:** below f_S: −12 dB/octave (40 dB/decade), phase → +180°. Above: flat. Q_TS = 1/√2 ≈ 0.707 maximally flat (Butterworth), higher → bump, lower → slow roll-off. At f_S the level is Q_TS times the pass-band level.

**Traps:** valid for ka < 1, L_E ignored, infinite baffle (a box changes C and adds diffraction). Sensitivity is also quoted at 2.83 V = 1 W into 8 Ω **nominal** (not into R_E).

## Electrical input impedance of a loudspeaker
type: formula
keywords: input impedance, Z_E, motional impedance, (Bl)^2/Z_M, impedance peak, Z_max = R_E + (Bl)^2/R_MS, minimum impedance, voice coil inductance rise, parallel resonance, impedanskurve
source: Lecture 7 §6; Board Derivations D8; Quiz Feedback Lab D Q5

**Use when:** explaining or reading the impedance curve of a driver.

**Formula:** $Z_E = R_E + Z_{L_E} + \dfrac{(Bl)^2}{j\omega M_{MS} + R_{MS} + 1/(j\omega C_{MS})}$, peak $Z_{max} = R_E + \dfrac{(Bl)^2}{R_{MS}}$ at f_S
(plain: Zmax = RE + Bl^2/RMS)

**Meaning:** the motional term is the **inverse** of the mechanical impedance (gyrator): a mechanical series resonance (|Z_M| minimum, large velocity, large back-EMF, little current) shows as an electrical **peak** (a parallel RLC). It exists only while the cone can move (block the cone and it vanishes).

**Shape:** |Z| = R_E at DC → peak at f_S → minimum ≈ R_E just above (the data sheet's "minimum impedance") → rises with the lossy L_E.

**Rules of thumb:** a tall peak = large Bl and/or small R_MS. Our System D: woofer 117 Ω, midrange 19 Ω, tweeter only 6.7 Ω (small (Bl)²/R_MS, ferrofluid-damped).

**Traps:** it is R_MS in Z_max, **not** R_MT: the electrical damping is R_E itself, already in series.

## How to derive: Z_E and electrical damping from the coupled loop equations
type: recipe
keywords: derive input impedance, gyrator, back-EMF, Lorentz force, Faraday, eliminate velocity, electrical damping (Bl)^2/R_E, D8, loop equations
source: Board Derivations D8; Lecture 7 §4

**Recognise it by:** "derive the electrical input impedance" or "where does the electrical damping come from?"

**Steps:**
1. Lorentz $f = Bl\,i$; Faraday $e_b = Bl\,u$ (a gyrator in the impedance analogy).
2. Electrical loop: $e_g = (R_E + j\omega L_E)i + Bl\,u$. Mechanical loop: $Bl\,i = Z_M u$ (Z_M includes the air loads $S_D^2Z_A$).
3. Eliminate u: $u = Bl\,i/Z_M$ → $Z_E = e_g/i = R_E + j\omega L_E + \dfrac{(Bl)^2}{Z_M}$.
4. Eliminate i instead (voltage drive, L_E ≈ 0): $u = \dfrac{Bl\,e_g/R_E}{Z_M + (Bl)^2/R_E}$: the amplifier adds the mechanical resistance $(Bl)^2/R_E$.
5. So $R_{MT} = R_{MS} + (Bl)^2/R_E$ and $1/Q_{TS} = 1/Q_{MS} + 1/Q_{ES}$.

**Check:** a low-impedance amplifier gives strong damping; an open-circuited coil gives none ($Q_T = Q_{MS}$).

**Example:** Bl = 7 T·m, R_E = 6 Ω → electrical damping 49/6 = 8.2 N·s/m against R_MS = 1.2 N·s/m (6.8× larger).

## Thiele-Small parameters: definitions
type: table
keywords: Thiele-Small parameters, T-S, f_S, Q_MS, Q_ES, Q_TS, V_AS, equivalent volume, resonance frequency, mechanical Q, electrical Q, total Q, definitions, typical values
source: Lecture 7 §7; Oral Question Bank Topic 7 E3

| Parameter | Formula | Typical |
|---|---|---|
| resonance | $f_S = \dfrac{1}{2\pi\sqrt{M_{MS}C_{MS}}}$ | 20–100 Hz woofers |
| mechanical Q | $Q_{MS} = \dfrac{\omega_SM_{MS}}{R_{MS}}$ | 2–10 |
| electrical Q | $Q_{ES} = \dfrac{R_E\,\omega_SM_{MS}}{(Bl)^2}$ | 0.2–1.5 |
| total Q | $Q_{TS} = \dfrac{Q_{MS}Q_{ES}}{Q_{MS} + Q_{ES}} = \dfrac{1}{R_{MT}}\sqrt{\dfrac{M_{MS}}{C_{MS}}}$ | 0.2–0.6 |
| equivalent volume | $V_{AS} = \rho c^2S_D^2C_{MS}$ | litres |

Plus R_E, L_E, S_D (and Bl, M_MS, C_MS, R_MS behind them).

- $V_{AS}$ = the air volume whose compliance $V/(\rho c^2)$, seen through $S_D^2$, equals the suspension compliance; a closed box of volume V_AS doubles the stiffness.
- Each Q ∝ 1/R, so $1/Q_{TS} = 1/Q_{MS} + 1/Q_{ES}$; since $Q_{ES} \ll Q_{MS}$, $Q_{TS} \approx Q_{ES}$.

**Example (c = 343, ρ = 1.2):** M_MS 25 g, C_MS 1.0 mm/N, R_MS 1.2 N·s/m, Bl 7 T·m, R_E 6 Ω, a = 8 cm → f_S 31.8 Hz, Q_MS 4.17, Q_ES 0.612, Q_TS 0.534, V_AS 57.1 L.

## How to solve: T-S parameters from a measured impedance curve
type: recipe
keywords: measure Thiele-Small, impedance curve, f1 f2, sqrt(R_E Z_max), geometric mean, r_0, r_c, Q_MS = f_S sqrt(r0)/(f2-f1), Q_ES = Q_MS/(r0-1), Lab D, D18, series resistor 33 ohm
source: Lecture 7 §8; Board Derivations D18; Lab D Preparation

**Recognise it by:** "how are the T-S parameters measured?" / a given |Z| curve with R_E.

**Steps:**
1. R_E with an ohmmeter (DC, no excitation, minus lead resistance).
2. Measure |Z(f)|: amplifier → series R (≈ 33 Ω) → driver; $Z_L = R\dfrac{V_{loud}/V_{amp}}{1 - V_{loud}/V_{amp}}$ (both voltages to ground). ≈ 0.1 V on the driver: small-signal.
3. f_S at the peak; $r_0 = Z_{max}/R_E$.
4. Find $f_1 < f_S < f_2$ where $|Z| = \sqrt{R_EZ_{max}}$ (geometric mean). Check $f_1f_2 = f_S^2$.
5. $Q_{MS} = \dfrac{f_S\sqrt{r_0}}{f_2 - f_1}$, $Q_{ES} = \dfrac{Q_{MS}}{r_0 - 1}$, $Q_{TS} = \dfrac{Q_{MS}}{r_0}$.
6. M_MS, C_MS, V_AS need a second measurement (added mass or added closed box).

**Example:** R_E = 6.0 Ω, peak 46.8 Ω at 31.8 Hz → r₀ = 7.81, Z_r = 16.8 Ω, f₁ = 22.9 Hz, f₂ = 44.2 Hz → Q_MS = 31.8 × 2.794/21.3 = 4.17, Q_ES = 0.612, Q_TS = 0.534.

**Our woofer (Lab D, free air):** f_S 22.7 Hz, Z_max 117 Ω, R_E 5.7 Ω, f₁ 18.0, f₂ 28.3 Hz → r₀ 20.5, Q_MS 9.9, Q_ES 0.51, Q_TS 0.49.

**Traps:** f₁, f₂ are **not** the −3 dB points. The method works for free air, baffle or closed box, **never for a vented box** (two peaks).

## How to solve: M_MS, C_MS, Bl, R_MS by the added-mass method
type: recipe
keywords: added mass method, putty, f_S1, M_MS = dM/((fS/fS1)^2-1), C_MS, Bl from Q_ES, R_MS from Q_MS, T-S second measurement
source: Lecture 7 §8 step 2

**Recognise it by:** "f_S and the Q's are known; how do you get the moving mass and Bl?"

**Steps:**
1. Stick a known mass ΔM on the cone, measure the new resonance f_S1 (lower).
2. $M_{MS} = \dfrac{\Delta M}{(f_S/f_{S1})^2 - 1}$.
3. $C_{MS} = \dfrac{1}{(2\pi f_S)^2M_{MS}}$.
4. $Bl = \sqrt{\dfrac{2\pi f_S R_E M_{MS}}{Q_{ES}}}$, $R_{MS} = \dfrac{2\pi f_S M_{MS}}{Q_{MS}}$.
5. $V_{AS} = \rho c^2 S_D^2 C_{MS}$ with S_D from the cone diameter (cone + half the surround each side).

**Example:** f_S = 31.83 Hz, +10 g → f_S1 = 26.90 Hz → M_MS = 0.010/((31.83/26.90)² − 1) = 25.0 g; C_MS = 1.00 mm/N; with Q_ES 0.612, Q_MS 4.17, R_E 6 Ω → Bl = 7.0 T·m, R_MS = 1.2 N·s/m.

**Alternative (the Lab D method):** change the compliance instead with a closed box of known volume: $V_{AS} = V_B[(f_C/f_S)^2 - 1]$ (see the added-box card).

## How to derive: V_AS from the added (closed) box measurement
type: recipe
keywords: added box method, closed box, V_AS = V_B((f_C/f_S)^2 - 1), added compliance, Lab D, alpha, M_AB = M_A1 assumption, D19, equivalent volume measurement
source: Board Derivations D19; Lecture 8 §6; Lecture 9 recording

**Recognise it by:** "how did you measure V_AS?" (Lab D: free air vs closed box, no filling).

**Steps:**
1. $V_{AS} = \rho c^2S_D^2C_{MS}$: the air volume with the suspension's compliance.
2. The box air is a spring in series with the suspension: $1/C_{MT} = 1/C_{MS} + S_D^2\rho c^2/V_B$.
3. Same moving mass (assume the box's back air mass $M_{AB} \approx$ the $M_{A1}$ it replaces): $(f_C/f_S)^2 = C_{MS}/C_{MT} = 1 + V_{AS}/V_B$.
4. $V_{AS} = V_B\left[(f_C/f_S)^2 - 1\right]$. Then $C_{MS} = V_{AS}/(\rho c^2S_D^2)$, $M_{MS} = 1/(\omega_S^2C_{MS})$.

**Check:** f_C/f_S should equal Q_TC/Q_TS (both √(1+α)).

**Example:** f_S = 30 Hz free, f_C = 50 Hz in a 40 L unfilled box → V_AS = 40 × (2.778 − 1) = 71.1 L.

**Our woofer:** 88 L box, 22.7 → 42.0 Hz → V_AS = 88 × 2.423 = **213 L** (fit 204 L, data sheet 165 L). Measure **without filling**, so V_AB = V_B.

**Traps:** few % error because free air and the box's back mass are not exactly equal; preferred over Beranek's Q_E route, which inherits the large errors of measured Q's.

## Loudspeaker efficiency
type: formula
keywords: efficiency, reference efficiency, eta_0, radiated power, electrical power, 1 %, heat in voice coil, radiation resistance rho omega^2/(2 pi c), flat above f_S, horn
source: Lecture 7 §9; Board Derivations D17; Oral Question Bank Topic 7 F3

**Use when:** f ≫ f_S, ka < 1, Z_E ≈ R_E, infinite baffle.

**Formula:** $\eta = \dfrac{\rho}{2\pi c}\,\dfrac{1}{R_E}\left(\dfrac{Bl\,S_D}{M_{MS}}\right)^2$
(plain: eta = rho/(2*pi*c*RE)*(Bl*SD/MMS)^2)

**Derivation:** $P_{ac} = \tfrac12R_{AR}|U_D|^2$ with $R_{AR} = \rho\omega^2/(2\pi c)$ (baffled piston, low ka) and $|U_D| = Bl\,S_D e_g/(R_EM_{MS}\omega)$; $P_e = \tfrac12e_g^2/R_E$. The two ω² cancel → η flat above f_S.

**Rules of thumb:** typically ≈ 0.3–2 %, ~5 % is very hard; the rest is heat in the coil (thermal design matters). Levers: larger Bl, larger S_D, lighter M_MS, lower R_E. Raising Bl also lowers Q_ES (changes the LF alignment). Above ~5 % you need a horn.

**Example:** Bl 7 T·m, S_D 0.0201 m², M_MS 25 g, R_E 6 Ω, c = 343 → η = 1.2/(2π·343·6) × (7 × 0.0201/0.025)² = **0.29 %**.

**Our woofer:** 0.42 %. Why so low: air is light compared with the cone, so the radiation resistance is tiny.

## Cone displacement and the excursion limit
type: formula
keywords: displacement, excursion, x_D, low-pass, static displacement Bl C_MS e_g/R_E, X_max, linear excursion, overhung, underhung, voice coil height, gap height, bass needs excursion
source: Lecture 7 §10; Lecture 11 §4.3

**Formula:** $x_D = \dfrac{Bl\,C_{MS}}{R_E}\;\dfrac{1}{(j\omega/\omega_S)^2 + (1/Q_{TS})(j\omega/\omega_S) + 1}\;e_g$
(plain: x = Bl*CMS/RE*eg/abs(1 - W^2 + j*W/QTS), W = f/fS)

**Meaning:** a **low-pass** with the same poles as the pressure. Below f_S: static value $Bl\,C_{MS}e_g/R_E$ (force Bl·e_g/R_E into the spring). Above: −40 dB/decade. Large at low frequency and high level.

**Linear excursion:** **overhung** coil (coil longer than gap): $X_{max} = (l_{vc} - h_{mg})/2$, better cooling, larger excursion, copper outside the gap does no work. **Underhung** (coil shorter): $X_{max} = (h_{mg} - l_{vc})/2$, high sensitivity, poor cooling, costly large gap.

**Example:** Bl 7, C_MS 1.0 mm/N, R_E 6 Ω → 1.17 mm per volt static; with Q_TS 0.534: 0.62 mm/V at f_S = 31.8 Hz, 0.24 mm/V at 63.7 Hz.

**Our woofer:** coil 18 mm in a 6 mm gap → overhung, X_max = 6 mm; 1.70 mm/V static → X_max at only 3.5 V peak below f_S.

## How to solve: maximum linear SPL from X_max
type: recipe
keywords: max linear SPL, maximum sound pressure, X_max, excursion limited, thermal limited, p = omega^2 rho S_D x/(2 pi r), voltage needed, overhung coil
source: Lecture 7 §13 Problem 3.4

**Recognise it by:** "what is the maximum linear SPL at 1 m at f?" with coil and gap heights given.

**Steps:**
1. $X_{max} = |l_{vc} - h_{mg}|/2$ (overhung or underhung).
2. Far field, half space, piston: $|p| = \dfrac{\omega^2\rho S_D X_{max}}{2\pi r}$ (peak, since X_max is a peak excursion).
3. rms = peak/√2; SPL = 20 log(p_rms/20 µPa).
4. Check the voltage needed: $e_g = X_{max}/|x_D/e_g|$ from the displacement formula. If it is huge, the limit is **thermal**, not excursion.

**Check:** +12 dB per octave of frequency for the same excursion.

**Example:** coil 14 mm, gap 6 mm → X_max = 4 mm; S_D = 0.0201 m², r = 1 m: at 60 Hz |p| = (2π·60)² × 1.2 × 0.0201 × 0.004/(2π) = 2.18 Pa peak → 97.8 dB; at 120 Hz 109.8 dB. The driver of the T-S card needs 14.9 V at 60 Hz for 4 mm.

**Traps:** the high-frequency number is excursion-limited only on paper: at ~1 % efficiency the coil burns first. LF = excursion limit, HF = thermal limit.

## Explain: free air vs infinite baffle, and M_MD vs M_MS
type: concept
keywords: free air, infinite baffle, radiation mass, air load, M_A1, data sheet M_MS includes air, M_MD dry mass, f_S free air higher, acoustic short circuit
source: Lecture 7 §7, §13 Problem 2 and 4

- **Infinite baffle:** each face carries $M_{A1} = 8\rho/(3\pi^2a)$ → air in the moving mass $2S_D^2M_{A1}$ (valid ka < 1).
- **Free air:** front and back loads short-circuit round the rim; the total is about $S_D^2M_{A1}$, **half** the baffled air (valid ka < 0.5). Less mass → **f_S is higher in free air** (315 SWR: 23.96 Hz free vs 22.9 Hz baffled).
- At low frequency in free air the front and back volume velocities cancel round the rim (acoustic short circuit, dipole): weak bass. The box fixes that.
- Data sheets list free-air and baffled columns for this reason. Only the air mass changes; R_E, Bl, C_MS belong to the driver, so Q_ES changes as √M.
- **Trap in circuits:** the data-sheet $M_{MS}$ already contains the air. If your circuit adds its own radiation impedance, use the **dry** mass $M_{MD} = M_{MS} - 2S_D^2M_{A1}$, or the air is counted twice and f_S comes out low.

**Example:** a = 8 cm: M_A1 = 4.05 kg/m⁴, air on both faces 2 × 0.0201² × 4.05 = 3.3 g.

## Explain: the lossy voice-coil inductance
type: concept
keywords: lossy inductance, eddy currents, voice coil inductance, L_E, fractional order, (j omega)^n, semi-inductor, pole piece, shorting ring, impedance rise, LTspice Laplace G source
source: Lecture 7 §11; Problems 7.4

- The pole piece is a conductor inside the coil: it acts like a short-circuited **secondary winding**. The coil's AC field induces **eddy currents** in the iron.
- Effects: **lower inductance** (the eddy field opposes the coil's field) and **extra losses** (a real part).
- Result: |Z| rises more slowly than ω and the phase stays below 90°.
- Empirical model: $Z_{L_E} = L_E'(j\omega)^n$, n < 1, phase n × 90° at all frequencies (n = 0.76 → 68°).
- LTspice: a G source across its own terminals with `Laplace=1/(Lstar*s**n)` (current = voltage/Z).
- An ideal L_E overshoots badly above 1 kHz; the (jω)ⁿ model follows measurements to 10 kHz.
- Shorting rings / copper caps in the magnet (our woofer's "Alu ring") reduce eddy losses and make L_E less dependent on x and i.
- Side effect: the extra impedance costs pressure as frequency rises; a 1st-order passive low-pass on a large-L_E woofer barely attenuates.

## Near field vs far field of a piston (measurement without an anechoic room)
type: formula
keywords: near field, far field, near-field measurement, p_near/p_ff = 16r/(3 pi a), Keele, microphone at dust cap, ka < 1, no anechoic room, scale factor
source: Lecture 7 §12; Lecture 8 §7; Board Derivations D22

**Use when:** converting a near-field (mic almost touching the dust cap) measurement to the far-field response.

**Formula (L7 slides):** $p_{near} \approx j\omega M_{A1}U = j\omega\dfrac{8\rho}{3\pi^2a}U$, $p_{ff} = j\omega\dfrac{\rho}{2\pi r}U$ → $\dfrac{p_{near}}{p_{ff}} = \dfrac{16\,r}{3\pi a}$
(plain: ratio = 16*r/(3*pi*a))

**Meaning:** both ∝ jωU → same frequency shape, only a level offset that depends on the piston radius. No anechoic room needed: the near-field pressure is so large that room reflections do not matter (room resonances can still show).

**Validity:** ka < 1 only; above that Z_ar is no longer a pure mass and the near field falls away.

**Example:** a = 8 cm, r = 1 m → 20 log(16/(3π × 0.08)) = 26.5 dB to subtract.

**Traps:** the board derivation D22 (Keele, pressure at the centre of the face, $p_N \approx j\omega\rho a u$) gives $p_F/p_N = a/(2r)$, i.e. 2r/a instead of 16r/(3πa): 1.4 dB different in absolute level. Both scale with a, so the relative weighting of cone and vent is the same.

## Explain: loudspeaker nonlinearities (what and why)
type: concept
keywords: nonlinearities, nonlinear distortion, Bl(x), K(x), C_MS(x), Le(x), Le(i), thermal, power compression, Doppler, harmonic distortion, intermodulation, odd even harmonics, DC offset, X_max, Klippel, oral topic 7 E4
source: Lecture 7 §10; Lecture 11 §4, §8.6; Oral Question Bank Topic 7 E4

- **Bl(x)** drops at large excursion: the coil leaves the gap. Matters at **low frequency** (large x).
- **K_MS(x) = 1/C_MS(x)** rises: the suspension hardens at the ends of travel. Matters **below and around f_S**.
- **L_E(x)**: the coil moves in/out of the iron (L_E drops for outward x); plus a reluctance force ½i²dL_E/dx. **L_E(i)**: iron permeability depends on current. Effect: **HF modulated by LF**.
- **R_E(T)**: copper +0.39 %/K → **power compression** (+100 K ≈ −2.9 dB).
- **Doppler**: the moving source modulates HF by the LF excursion. Cone break-up material nonlinearity.
- One tone → **harmonics**; two tones → **intermodulation** (sum/difference products).
- **Symmetric** nonlinearity → mainly **odd** harmonics (H3); **asymmetric** → **even** harmonics (H2) and a **DC offset** of the coil.
- Overhung coil keeps Bl constant over ±(l_vc − h_g)/2. Klippel's X_max: Bl down to 82 % or C_MS to 75 % (or 10 % THD).
- Only one slide in the course ("covered in 34871"), but it is an examiners' question for topic 7.

## Our System D woofer: measured parameters (Lab D)
type: table
keywords: our woofer, Scan-Speak 26W/8534G00, System D, Lab D results, measured T-S, f_S 22.7, Q_TS 0.49, V_AS 213, Bl 8.28, own result
source: Oral Topics 07; Board Derivations D18–D19; Lecture 11 §1, §4

| Quantity | Value |
|---|---|
| R_E (multimeter) | 5.7 Ω |
| f_S (free air) / Z_max | 22.7 Hz / 117 Ω |
| f₁, f₂ at √(R_E Z_max) = 25.8 Ω | 18.0 / 28.3 Hz |
| Q_MS / Q_ES / Q_TS | 9.9 / 0.51 / 0.49 |
| f_C in 88 L closed box (no filling) | 42.0 Hz |
| V_AS: formula / fit / data sheet | 213 / 204 / 165 L |
| fitted Bl, M_MD, C_MS, L_E | 8.28 T·m, 36.7 g, 1.17 mm/N, 1.50 mH |
| cone radius (effective) | 105.5 mm, S_D ≈ 350 cm² |
| X_max (overhung 18 mm coil, 6 mm gap) | 6 mm |
| ka = 1 | 517 Hz |
| efficiency | ≈ 0.42 % |

Why V_AS differs from the data sheet: compliance depends on the sample, temperature, break-in and drive level; two independent methods (fit and the f_C/f_S formula) agree, so it is the driver, not the method.

## Traps: the electrodynamic loudspeaker
type: trap
keywords: loudspeaker traps, Z_max R_MS not R_MT, f1 f2 not -3 dB, Q method vented box, data sheet M_MS includes air, 2.83 V nominal, mass controlled velocity, Q_ES smaller than Q_MS, peak height
source: Lecture 7 §6, §8, recording slips; Quiz Feedback Lab D Q5; Oral Topics 07

- **"Z_max = R_E + (Bl)²/R_MT"** — wrong: it is **R_MS**. Explain peak heights with this formula (lost points in Lab D: woofer 117 Ω, mid 19 Ω, tweeter 6.7 Ω).
- **"f₁ and f₂ are the half-power (−3 dB) points"** — wrong: they are where |Z| = √(R_E Z_max), the dB midpoint between R_E and Z_max.
- **"Read Q's off the vented-box curve"** — no: two peaks; use free air, baffle or closed box.
- **"Type the data-sheet M_MS into the circuit's mass"** — counts the air twice; use M_MD.
- **"2.83 V is 1 W into R_E"** — it is 1 W into the 8 Ω **nominal** impedance; an 8 Ω driver has R_E ≈ 6 Ω.
- **"Mass-controlled means the pressure falls"** — no: the velocity falls as 1/ω, the pressure is flat.
- **"Q_ES is small because the suspension is lossy"** — no: electrical damping (Bl)²/R_E through the low amplifier impedance dominates; Q_TS ≈ Q_ES.
- **"An impedance maximum is the resonance"** — on the mechanical side resonance is a |Z_M| **minimum**; it appears as an electrical maximum only through the gyrator.
- A high-frequency SPL computed from X_max ignores the thermal limit.
