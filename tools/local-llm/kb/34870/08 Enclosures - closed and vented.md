# 34870 Topic 8: Loudspeaker enclosures, closed and vented (Lecture 8, Lab D, project task 1)

## Explain: why a loudspeaker needs a box (the four mountings)
type: concept
keywords: why a box, enclosure, free air, infinite baffle, closed box, vented box, bass reflex, acoustic short circuit, back wave antiphase, kabinet, basrefleks, oral topic 8
source: Lecture 8 §1; Oral Topics 08

- The back of the cone radiates the same volume velocity as the front, in **antiphase**.
- **Free air:** at low frequency the back wave runs round the rim and cancels the front (a dipole): weak bass.
- **Infinite baffle:** separates front and back perfectly (12 dB/oct below f_S), but needs a wall-sized board. The reference case of Lecture 7.
- **Closed box:** traps the back wave. Simple, but the trapped air is an **extra spring**: f and Q go up.
- **Vented (bass-reflex) box:** lets the back wave out through a tube after a **Helmholtz resonator** has turned its phase round near f_B: lower cut-off, 4th order, harder design.
- The goals conflict: small size vs good low-frequency response vs efficiency ("pick two").
- All of it is still the Lecture 7 loop equation; only the acoustic load behind the cone changes. Only the **woofer's** box is designed this way.

## Explain: the elements a closed box adds to the circuit
type: concept
keywords: closed box elements, C_AB, R_AB, M_AB, box compliance V_AB/(rho c^2), mass loading factor B 0.65, filling, damping material, effective volume 10-20 %, isothermal, Q_MC, lukket kabinet
source: Lecture 8 §2–3; Oral Question Bank Topic 8 E1; Quiz Feedback project Q5

In the acoustic loop, **in series** behind the diaphragm (where the baffle's back M_A1 was): $Z_{AB} = \dfrac{1}{j\omega C_{AB}} + R_{AB} + j\omega M_{AB}$.

- **C_AB = V_AB/(ρc²)**: compliance of the box air (to ground = ambient). Filling makes the compression closer to isothermal → effective V_AB **10–20 % larger** than the physical V_B (at most ×γ = 1.4).
- **R_AB**: losses in the filling; cannot be calculated, guess via $Q_{MC} = \omega_CM_{MC}/(R_{MS} + S_D^2R_{AB})$: 5–10 unfilled, 2–5 filled.
- **M_AB = Bρ/(πa)**: air mass on the back of the cone inside the box; B ≈ 0.65 standard, or Leach's formula with the box depth and areas; for a large box $M_{AB} \approx M_{A1}$ (B → 8/3π = 0.85).
- Mechanical totals: $M_{MC} = M_{MD} + S_D^2(M_{A1} + M_{AB})$, $R_{MC} = R_{MS} + (Bl)^2/R_E + S_D^2R_{AB}$, $C_{MT}$ = C_MS in series with $C_{AB}/S_D^2$.

**Traps:** project quiz feedback: "you have forgotten M_AB" — draw every air load even if a fit would absorb it. Leach's R_MC leaves out (Bl)²/R_E; the slides include it (a total Q).

## How to derive: f_C and Q_TC of a closed box
type: recipe
keywords: derive closed box resonance, f_C = f_S sqrt(1+alpha), Q_TC = Q_TS sqrt(1+alpha), alpha = V_AS/V_AB, compliance ratio, springs in series, D20, Q/f fixed
source: Lecture 8 §3; Board Derivations D20

**Recognise it by:** "what does the box do to the resonance and Q?"

**Steps:**
1. Box compliance $C_{AB} = V_{AB}/(\rho c^2)$ is a spring **in series** with the suspension: $\dfrac{1}{C_{MT}} = \dfrac{1}{C_{MS}} + \dfrac{S_D^2}{C_{AB}}$.
2. Define $\alpha = V_{AS}/V_{AB} = C_{AS}/C_{AB}$ (how much stiffer the box air is than the suspension) → $C_{MT} = C_{MS}/(1 + \alpha)$.
3. Same mass ($M_{AB} \approx M_{A1}$) → $f_C = f_S\sqrt{1 + \alpha}$.
4. Same resistance ($R_{AB} \approx 0$), $Q = \frac1R\sqrt{M/C}$ → $Q_{TC} = Q_{TS}\sqrt{1 + \alpha}$.
5. Hence $Q_{TC}/f_C = Q_{TS}/f_S$ is fixed by the driver: choose one, the other follows.

**Check:** a box of volume V_AS gives α = 1 and doubles the stiffness (f × 1.414).

**Example:** f_S 28 Hz, Q_TS 0.40, V_AS 60 L in a 40 L box → α = 1.5, f_C = 44.3 Hz, Q_TC = 0.632.

## −3 dB cut-off of a closed box (2nd-order high-pass)
type: formula
keywords: f_3, -3 dB cut-off, closed box cut-off frequency, Q_TC, Butterworth 0.707 lowest f3, second-order high-pass formula
source: Lecture 8 §4

**Use when:** f_C and Q_TC are known and you need the −3 dB frequency.

**Formula:** $f_3 = f_C\sqrt{x + \sqrt{x^2 + 1}}$, $\;x = \dfrac{1}{2Q_{TC}^2} - 1$
(plain: x = 1/(2*Q^2) - 1; f3 = fC*sqrt(x + sqrt(x^2+1)))

**Rules of thumb:** f₃ is lowest for **Q_TC = 1/√2** (Butterworth), and then f₃ = f_C. Q_TC > 0.707 → peak, f₃ < f_C. Q_TC < 0.707 → early droop, f₃ > f_C. Exam cue: "lowest possible cut-off" means design for Q_TC = 0.707.

**Example:** f_C = 44.3 Hz, Q_TC = 0.632 → x = 0.252, f₃ = 44.3 × √(0.252 + 1.031) = **50.1 Hz**. Same driver in 15 L: α = 4, f_C = 62.6 Hz, Q_TC = 0.894 → f₃ = 52.1 Hz.

## How to solve: closed-box design for the lowest f_3
type: recipe
keywords: closed box design, box volume for Q_TC 0.707, alpha = (Q_TC/Q_TS)^2 - 1, V_AB = V_AS/alpha, f3 = fC = fS Q_TC/Q_TS, Problems 8.1, Q_TS above 0.707 impossible
source: Lecture 8 §4, §14 Problem 1a

**Recognise it by:** "choose the closed box giving the lowest −3 dB cut-off" for a driver with f_S, Q_TS, V_AS.

**Steps:**
1. Target Q_TC = 1/√2.
2. $\alpha = (Q_{TC}/Q_{TS})^2 - 1$.
3. $V_{AB} = V_{AS}/\alpha$ (effective volume; a filled box can be 10–20 % smaller physically).
4. $f_3 = f_C = f_S\sqrt{1+\alpha} = f_S\,Q_{TC}/Q_{TS}$.
5. Optional: check efficiency with $\eta = 4\pi^2f_C^3V_{AT}/(c^3Q_{EC})$.

**Check:** if Q_TS > 0.707, α would be negative: no closed box can reach Butterworth (a free-air or vented-box driver). A very low Q_TS gives a tiny box and a high f₃ (Q_TS 0.2 → f₃ = 3.5 f_S).

**Example:** f_S 28 Hz, Q_TS 0.40, V_AS 60 L → α = (0.7071/0.40)² − 1 = 2.125, V_AB = **28.2 L**, f₃ = f_C = **49.5 Hz**.

**Traps:** use the unrounded Q_TS if you compute it from raw parameters (slide 14: Q_TS 0.305 not 0.3 gives α 4.37, not 4.56).

## Closed-box efficiency and the "iron law"
type: formula
keywords: closed box efficiency, eta = 4 pi^2 f_C^3 V_AT/(c^3 Q_EC), Hofmann iron law, bass extension box size efficiency pick two, V_AT, Q_EC
source: Lecture 8 §5

**Formula:** $\eta = \dfrac{\rho}{2\pi cR_E}\left(\dfrac{BlS_D}{M_{MC}}\right)^2 = \dfrac{4\pi^2}{c^3}\,\dfrac{f_C^3\,V_{AT}}{Q_{EC}}$, $V_{AT} = \dfrac{V_{AB}V_{AS}}{V_{AB} + V_{AS}}$
(plain: eta = 4*pi^2*fC^3*VAT/(c^3*QEC))

**Derivation:** substitute $(Bl)^2/R_E = \omega_CM_{MC}/Q_{EC}$, $1/M_{MC} = \omega_C^2C_{MT}$ and $S_D^2C_{MT} = V_{AT}/(\rho c^2)$.

**Meaning (Hofmann's iron law):** for a **fixed response** (given f_C and Q_EC) η ∝ V_AT (smaller box → less efficient) and η ∝ f_C³ (one octave lower costs 9 dB). Bass extension, box size, efficiency: pick two.

**Example:** f_S 28 Hz, Q_ES 0.45, V_AS 60 L in 30 L: α = 2, f_C = 48.5 Hz, Q_EC = 0.779, V_AT = 20 L → η = 0.29 %, the same as the driver's own 4π²f_S³V_AS/(c³Q_ES) = 0.29 % (c = 343).

**Traps:** putting a given driver in a different box does **not** change its η; the law is about designs with a fixed target response.

## Explain: the vented box (bass reflex) and its circuit
type: concept
keywords: vented box, bass reflex, Helmholtz resonator, port, vent mass M_AP, C_AB parallel, R_AL leakage, Q_L, f_B, U_0 = -U_B, fourth-order high-pass, 24 dB per octave, basrefleks, oral topic 8 E1
source: Lecture 8 §8–9; Oral Question Bank Topic 8 E1

- Box air + vent air = a **Helmholtz resonator** tuned to f_B. Near f_B it turns the back wave round so that, leaving the port, it adds to the front.
- Acoustic circuit: the closed box's $C_{AB}$ becomes three elements **in parallel** (same box pressure): vent mass $M_{AP}$, box compliance $C_{AB}$, leakage $R_{AL}$. $M_{AB}$ stays in series. $Y_{A2} = \dfrac{1}{j\omega M_{AP}} + \dfrac{1}{R_{AL}} + j\omega C_{AB}$.
- $R_{AL}$ covers seam/driver leaks, port losses and panel radiation; described by $Q_L = R_{AL}\sqrt{C_{AB}/M_{AP}}$, typical 7 (Problems 8 use 5).
- Volume velocities in the box: cone U_D, leak U_L, port U_P, box compression U_B. Radiated $U_0 = U_D + U_L + U_P = -U_B$: whatever the box air does not absorb.
- Result: a **4th-order high-pass**, 24 dB/oct below cut-off, same pass-band level as baffle and closed box.
- Two coupled resonators: driver (f_S, Q_TS) and vent/box (f_B, Q_L), coupled through α = V_AS/V_AB.

## How to derive: why the cone stands still at f_B
type: recipe
keywords: derive vented box, cone stops at f_B, parallel resonance infinite impedance, M_AP C_AB parallel, minimum excursion, vent radiates, antiphase below f_B, D21
source: Board Derivations D21; Lecture 8 §9

**Recognise it by:** "explain what happens at the tuning frequency" / "why is the excursion lowest at f_B?"

**Steps:**
1. Cone volume velocity splits: $U_D = U_B + U_P$ (box compression + vent flow).
2. Box and vent see the same box pressure → **parallel**: $Z = \left(j\omega C_{AB} + \dfrac{1}{j\omega M_{AP}}\right)^{-1}$.
3. Z is infinite at $\omega_B = 1/\sqrt{M_{AP}C_{AB}}$ (only R_AL limits it).
4. At f_B the cone faces an (almost) infinite load: $U_D \approx 0$, while air sloshes between box and vent; **the vent radiates**. Cone excursion is at its minimum.
5. Above f_B the vent output falls at 12 dB/oct (a mass driven by the box pressure); the cone takes over.
6. Below f_B vent and cone are in **antiphase** and cancel: driver 12 dB/oct + cancellation → 24 dB/oct.

**Check:** the impedance shows a dip at f_B (no motion → no back-EMF → |Z| → R_E) between two peaks.

**Traps:** below f_B the cone is unloaded and its excursion grows fast → subsonic high-pass filter.

## Vented-box transfer function (4th-order high-pass)
type: formula
keywords: vented box transfer function, fourth order, a1 a2 a3 coefficients, h = f_B/f_S, alpha, Q_L, Q_TS, omega_0 = sqrt(omega_B omega_S), Leach 8.3
source: Lecture 8 §9

**Formula:** $p(r) = \dfrac{\rho}{2\pi}\dfrac{BlS_D}{R_EM_{MS}}\;\dfrac{s^4}{s^4 + a_3s^3 + a_2s^2 + a_1s + 1}\;\dfrac{e^{-jkr}}{r}e_g$, $s = j\omega/\omega_0$, $\omega_0 = \sqrt{\omega_B\omega_S}$

$a_1 = \dfrac{1}{Q_L\sqrt h} + \dfrac{\sqrt h}{Q_{TS}}$, $\;a_2 = \dfrac{\alpha + 1}{h} + h + \dfrac{1}{Q_LQ_{TS}}$, $\;a_3 = \dfrac{1}{Q_{TS}\sqrt h} + \dfrac{\sqrt h}{Q_L}$

(plain: h = fB/fS; a1 = 1/(QL*sqrt(h)) + sqrt(h)/QTS; a2 = (alpha+1)/h + h + 1/(QL*QTS); a3 = 1/(QTS*sqrt(h)) + sqrt(h)/QL)

**Symbols:** $h = \omega_B/\omega_S$ tuning ratio, $\alpha = C_{AS}/C_{AB} = V_{AS}/V_{AB}$, $Q_L = R_{AL}\sqrt{C_{AB}/M_{AP}}$, $\omega_B = 1/\sqrt{M_{AP}C_{AB}}$. Assumes $M_{AB} \approx M_{A1}$, $R_{AB} \approx 0$, L_E ignored (fine at these frequencies).

**Rules of thumb:** swapping driver and vent ($Q_{TS} \leftrightarrow Q_L$, $h \leftrightarrow 1/h$) swaps a₁ and a₃: two coupled resonators, α is the coupling.

## Vented-box alignments and the graphical design method
type: table
keywords: alignment, QB3, B4, C4, quasi-Butterworth, Butterworth, Chebyshev, tuning, ventbox.m, Leach chart, alpha h q, Q_L 7, vented box design
source: Lecture 8 §10, §14 Problem 2

| Q_TS | Alignment | Slope near cut-off | Cut-off f_L (= f₃) |
|---|---|---|---|
| low | **QB3** quasi-Butterworth 3rd order | 18 dB/oct | f_L > f_S |
| ≈ 0.4 (0.414 at Q_L 5, 0.40 at 7, 0.397 at 10) | **B4** Butterworth | 24 dB/oct | f_B = f_S = f_L |
| high | **C4** Chebyshev | 24 dB/oct, ripple | f_L < f_S |

**Graphical method (chart per Q_L):**
1. Guess Q_L (≈ 7).
2. Enter the chart at the driver's Q_TS → read α.
3. At that α read h = f_B/f_S and q = f_L/f_S.
4. $V_{AB} = V_{AS}/\alpha$, $f_B = hf_S$, $f_3 = qf_S$; then size the vent.

`ventbox.m` does the same from tables: `[alpha,q,h,fb,Vab,fl] = ventbox(fs,Qts,Vas,QL)`, chooses C4 above the B4 Q_TS for that Q_L, otherwise QB3.

**Rules of thumb:** lowest cut-off costs ripple and a poorer time response; no tuning is "best". Vented boxes are usually bigger and reach much lower than the optimal closed box. In the lab/project the box and driver are given, so only the vent (h) and filling (Q_L, V_AB) can be changed; a trial-tuned box is almost never a textbook alignment.

## How to solve: vent length for a given f_B
type: recipe
keywords: vent design, port length, L_P, M_AP = rho/S_P (L_P + 1.46 a_P), end correction 1.46, flanged 0.85 unflanged 0.61, Helmholtz, f_B formula, chuffing, port tube
source: Lecture 8 §12, §14 Problem 2b; Lab D Preparation

**Recognise it by:** "find the vent length for f_B in a box V_AB with a tube of radius a_P".

**Steps:**
1. $C_{AB} = V_{AB}/(\rho c^2)$.
2. $M_{AP} = \dfrac{1}{(2\pi f_B)^2C_{AB}}$.
3. $L_P = \dfrac{M_{AP}S_P}{\rho} - 1.46\,a_P$ with $S_P = \pi a_P^2$.
4. Direct form: $f_B = \dfrac{c}{2\pi}\sqrt{\dfrac{N S_P}{V_B(L_P + 1.46a_P)}}$ (N equal vents in parallel act as one with N × the area).

**Check:** end correction 1.46 = 8/(3π) (flanged end in the baffle, 0.85) + 0.6133 (unflanged end inside the box). A negative L_P means the tube is too wide for that tuning. A 2 % error in f_B gives ~6 % in L_P: cut long and trim while watching the impedance dip.

**Example (ρ = 1.2, c = 343):** V_AB = 50 L, f_B = 30 Hz, a_P = 3.5 cm → C_AB = 3.54·10⁻⁷ m⁵/N, M_AP = 79.5 kg/m⁴, L_P = 79.5 × 3.85·10⁻³/1.2 − 0.051 = **20.4 cm**.

**Traps:** narrow tubes are short but **chuff** (turbulence, high air velocity); wide tubes may not fit (then bend it, use a slot or a passive radiator). If the circuit also has the port's radiation impedance, remove that part of the end correction (no double counting).

## Explain: the vented-box input impedance (two peaks)
type: concept
keywords: vented box impedance, two peaks, f_B at the dip, minimum between peaks, coupled resonators, equal peaks, phase zero crossing, measure f_B, tuning check
source: Lecture 8 §11; Oral Question Bank Topic 8 F4; Lab D Preparation; Quiz Feedback MC facts

- $Z_E \approx R_E + Z_{L_E} + \dfrac{(Bl)^2}{j\omega M_{MS} + R_{MS} + 1/(j\omega C_{MS}) + S_D^2Z_{A2}}$.
- **Two peaks**, neither at f_S nor at f_B: the two coupled resonators (cone on suspension, Helmholtz) split into one mode below and one above.
- **f_B is the minimum between the peaks**: the M_AP–C_AB parallel circuit is (almost) infinite, the cone hardly moves, no back-EMF, |Z| falls towards R_E.
- f_B = f_S → roughly equal peaks; f_B < f_S → taller upper peak; f_B > f_S → taller lower peak.
- **Equal peaks do not mean B4** (that also needs Q_TS ≈ 0.4 and the right α).
- Measuring f_B: the |Z| minimum lands 2–3 % high; the **phase zero crossing** between the peaks is closer (within 1 % on synthetic data).
- A longer vent → more air mass → lower f_B.

## How to solve: low-frequency far field of a vented box from near-field measurements
type: recipe
keywords: near field measurement vented box, Keele, cone and vent, p_far = a_D p_cone + a_P p_vent, scale by radius, complex sum, phase coherent, ka < 1, D22, Lab D near field
source: Board Derivations D22; Oral Question Bank Topic 8 E3, F1; Oral Exam Topic Map §8

**Recognise it by:** "how do you get the LF far-field response without an anechoic room?"

**Steps:**
1. Mic a few mm from the dust-cap centre, and in the plane of the vent mouth at its centre.
2. Small piston near field: $p_N \approx j\omega\rho a u = j\omega\rho U/(\pi a)$ → near-field pressure ∝ U/a.
3. Far field, half space: $p_F = j\omega\rho U/(2\pi r)$ → $p_F/p_N = a/(2r)$.
4. So each near-field pressure times its own radius ∝ its far-field contribution: $p_{far} \propto a_Dp_{cone} + a_Pp_{vent}$, a **complex** sum with the right sign.
5. Valid while ka < 1 for each radiator.

**Check:** the cone shows a deep **minimum at f_B**, the vent a **maximum** near f_B (read f_B from the cone notch; the vent peak can be up to 15 % off).

**Example:** a_D = 0.105 m, a_P = 0.0325 m → for the same U the vent's near-field pressure is 0.105/0.0325 = 3.2× (**10.2 dB**) higher, so scale before adding.

**Traps:** the complex sum needs **phase-coherent** data: cone and vent measured simultaneously (two channels). Separate runs each carry their own random sound-card delay → only a magnitude argument is valid (lost points in Lab D). L7's version uses 16r/(3πa) instead of 2r/a (1.4 dB level difference, same relative weighting).

## Explain: measured box responses vs the textbook functions, and how to tune in practice
type: concept
keywords: measured vs model, response functions assumptions, baffle step, diffraction, leakage, port losses, filling, room, tuning a box, measure without filling, validate circuit, project task 1, oral topic 8 E2
source: Oral Question Bank Topic 8 E2; Quiz Feedback project Q5; Lecture 8 §10 and recording; Lecture 9 §7.1

- The textbook functions assume an **infinite baffle** (half space), lumped elements only, no losses except R_AL/R_AB, small signal.
- A real box: radiates into **full space at LF** (baffle step, −6 dB), **edge diffraction**, leaks, **port losses** (they appear only with the vent open), filling (bigger effective V, more damping), panel vibration, and the room (modes; an anechoic chamber fails at LF).
- **Tuning a closed box:** by the volume (α, aim Q_TC ≈ 0.7). **Vented box:** vent length/area for f_B using an alignment from Q_TS; check f_B as the impedance dip.
- Order of work (teachers' feedback): measure the T-S parameters **without filling** (C_AB certain, V_AB = V_B) → build and **validate the circuit** against the impedance and near-field measurements → then add filling to the model and the box. Don't tune by ear.
- Use measured T-S values, not the data sheet (general model values).

## Our System D woofer box: measured and designed (Lab D, project)
type: table
keywords: our box, System D, 88 L box, vent 6.5 cm, f_C 42 Hz, f_B 23.4 22.8 21.5, vent length 160 200 240 mm, design f_B 24.6, f_3 33 Hz, fitted vent mass, own result
source: Oral Topics 08; Oral Question Bank Topic 8 F2; Lab D Preparation

| | Value |
|---|---|
| Box | 88 L (0.435 × 0.45 × 0.45 m), vent Ø 6.5 cm (a_P 3.25 cm) |
| Closed (vents plugged, no filling) | f_C = 42.0 Hz (f_S 22.7 Hz) → V_AS ≈ 213 L, α ≈ 2.4 |
| Vented, L = 160 / 200 / 240 mm (filled) | f_B (measured dip) 23.4 / 22.8 / 21.5 Hz |
| Tube formula, same lengths | 23.3 / 21.3 / 19.8 Hz |
| Project design (task 1) | one vent, L = 160 mm, f_B 24.6 Hz, f₃ 33 Hz |

- f_B moved only about **half** as much with L as the tube formula says: losses, filling, and end corrections / box air near the vent add mass that does not scale with L. The vent mass per length was **fitted** from the three measurements.
- Losses showed only with the vent open → port losses.
- Free air and closed box were measured **without** filling; the vented runs and the near field **with** filling. Both vents open was never measured.

## Traps: enclosures
type: trap
keywords: enclosure traps, Q method vented box, equal peaks B4, forgot M_AB, phase coherence near field, filling effective volume, closed box efficiency, Q_TS above 0.707, second order vented
source: Lecture 8 recording slips; Quiz Feedback Lab D Q5 and project Q5; Oral Topics 08

- **"Read Q_MS, Q_ES from the vented-box impedance"** — no: two peaks; the single-peak method needs free air, baffle or closed box.
- **"Equal impedance peaks mean a B4 alignment"** — no: only f_B ≈ f_S.
- **"The vented box is a second-order system"** (slip in the recording) — it is 4th order, 24 dB/oct.
- **"A smaller box is always less efficient"** — only for a fixed target response.
- **"B4 needs Q_TS = 0.4 exactly"** — depends on Q_L (0.414 at 5, 0.397 at 10).
- **Forgetting M_AB** (the air mass on the back of the cone in the box) in the circuit.
- **Summing separately measured cone and vent near-field curves as complex numbers** — not phase-coherent.
- **Measuring V_AS with the box filled** — V_AB ≠ V_B, so V_AS is biased.
- **Closed box for a driver with Q_TS > 0.707** — cannot reach Q_TC 0.707.
- **Counting the vent's end correction twice** when the circuit also includes the port radiation impedance.
- f_B from the vent near-field peak is less accurate than from the cone notch or the impedance phase.
