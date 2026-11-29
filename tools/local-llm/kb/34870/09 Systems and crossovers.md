# 34870 Topic 9: Loudspeaker systems and crossover networks (Lecture 9, Lab E, project)

## Explain: why multi-unit systems need crossovers
type: concept
keywords: why crossover, multi-way loudspeaker, woofer tweeter, excursion 1/f^2, beaming ka > 1, cone break-up, intermodulation, power handling, delefilter, oral topic 9 E1
source: Lecture 9 §1; Oral Question Bank Topic 9 E1; Oral Topics 09

- No single driver covers 20 Hz–20 kHz well.
- **Bass needs volume displacement:** for constant SPL the volume displacement goes as 1/f² → a big cone with large excursion.
- A big cone **beams** once ka > 1 (our woofer: 517 Hz) and **breaks up** (no longer a rigid piston) at a few kHz.
- A small tweeter has the right directivity in the treble but cannot move enough air for bass; bass sent to it would destroy it or distort.
- Large woofer excursion **intermodulates** higher tones (Bl(x), L_E(x)): keep the mid/tweeter signal away from it.
- Four reasons to filter where ranges overlap (slide 6): flatter combined response, better directivity, efficiency (no power into a driver that can't radiate it), rejection of break-up.
- The crossover's job: the **acoustic** outputs, **with their phase**, add up to a flat response.

## Explain: passive vs active (DSP) crossovers and the design procedure
type: concept
keywords: passive crossover, active crossover, DSP, MiniDSP, digital filter, biquad, amplifier per driver, driver impedance loads filter, design procedure, iterative workflow, oral topic 9 E2
source: Lecture 9 §1, §7.2; Oral Question Bank Topic 9 E2

| | Passive | Active / DSP |
|---|---|---|
| Where | after the amplifier, L-C network in the box | before the amplifiers, digital filter |
| Amplifiers | one for all drivers | one channel per driver |
| Load | the driver's **real impedance** loads the filter (resonance peak, rising L_E) | none: a voltage amplifier (very low output impedance) isolates driver from filter |
| Design | standard component values, tolerances, losses; Zobel/L-pad | software: exact slopes, free delay, EQ, gain |

**Procedure (both):** measure each unit **in its box at the listening point, with phase** (and its impedance for passive) → choose crossover frequencies from directivity and resonances → choose order and polarity from the units' relative phase → simulate the **complex** sum (LTspice with imported measured data) → build → measure → repeat → listen. The "fast" route (data-sheet values, textbook filter, tune by ear) is wrong. Keep the order as low as possible.

## First-order crossover component values
type: formula
keywords: first order crossover, 6 dB per octave, series inductor low-pass, series capacitor high-pass, L = R_E/omega_0, C = 1/(R_E omega_0), sum equals 1, 90 degrees
source: Lecture 9 §2–3

**Use when:** a 1st-order filter into a resistive load R_E.

**Formula:** low-pass (series L): $H = \dfrac{1}{1 + j\omega/\omega_0}$, $L = \dfrac{R_E}{\omega_0}$; high-pass (series C): $H = \dfrac{j\omega/\omega_0}{1 + j\omega/\omega_0}$, $C = \dfrac{1}{R_E\omega_0}$
(plain: L = RE/(2*pi*f0); C = 1/(2*pi*f0*RE))

**Rules of thumb:** 20 dB/decade. At f₀ each is −3 dB, at −45° and +45° (90° apart); $H_{LP} + H_{HP} = 1$ exactly (perfect sum) but very little protection and wide overlap.

**Example:** f₀ = 2 kHz, R_E = 6 Ω → L = 0.477 mH, C = 13.3 µF.

**Traps:** slide 10 prints 10.06 µF for 5 Ω at 3 kHz; the right value is 10.61 µF. On a woofer with large L_E a series-L low-pass barely attenuates (the driver's own impedance rises with ω too).

## Second-order crossover component values (Butterworth and LR2)
type: formula
keywords: second order crossover, 12 dB per octave, L = R_E/(omega_0 Q), C = Q/(omega_0 R_E), Butterworth Q 0.707, Linkwitz-Riley LR2 Q 0.5, low-pass high-pass ladder
source: Lecture 9 §2

**Use when:** a 2nd-order filter into a resistive load R_E. Low-pass: series L, shunt C across R_E. High-pass: series C, shunt L.

**Formula:** $\omega_0 = 1/\sqrt{LC}$, $Q = R_E\sqrt{C/L}$ → $L = \dfrac{R_E}{\omega_0Q}$, $C = \dfrac{Q}{\omega_0R_E}$ (same values for LP and HP)
(plain: L = RE/(2*pi*f0*Q); C = Q/(2*pi*f0*RE))

$H_{LP} = \dfrac{1}{1 + s/Q + s^2}$, $H_{HP} = \dfrac{s^2}{1 + s/Q + s^2}$, $s = j\omega/\omega_0$.

**Rules of thumb:** Butterworth Q = 1/√2: −3 dB at f₀. LR2 Q = 1/2: −6 dB at f₀ ($L = R_E/(\pi f_0)$, $C = 1/(4\pi f_0R_E)$). 40 dB/decade.

**Example:** f₀ = 2 kHz, R_E = 6 Ω: BW2 L = 0.675 mH, C = 9.38 µF; LR2 L = 0.955 mH, C = 6.63 µF.

**Traps:** values assume a resistor. A real driver's impedance (resonance peak, L_E rise) moves the corner: always check the voltage at the driver.

## Third-order Butterworth and fourth-order Linkwitz-Riley ladders
type: table
keywords: third order Butterworth crossover, LR4 ladder, Linkwitz-Riley fourth order component values, 1.886 1.591 0.943 0.354, 18 dB per octave, 24 dB per octave
source: Lecture 9 §2 (slides 13, 15)

**BW3** ($1/(1 + 2s + 2s^2 + s^3)$, 60 dB/dec), elements from the source towards R_E:

| | series | shunt | series (next to R_E) |
|---|---|---|---|
| low-pass | $L_1 = 3R_E/(2\omega_0)$ | $C = 4/(3R_E\omega_0)$ | $L_2 = R_E/(2\omega_0)$ |
| high-pass | $C_1 = 2/(3R_E\omega_0)$ | $L = 3R_E/(4\omega_0)$ | $C_2 = 2/(R_E\omega_0)$ |

**LR4** = (BW2)², 80 dB/dec:

| | 1st series | 1st shunt | 2nd series | 2nd shunt (across R_E) |
|---|---|---|---|---|
| low-pass | $1.886R_E/\omega_0$ | $1.591/(\omega_0R_E)$ | $0.943R_E/\omega_0$ | $0.354/(\omega_0R_E)$ |
| high-pass | $1/(1.886\,\omega_0R_E)$ | $R_E/(1.591\,\omega_0)$ | $1/(0.943\,\omega_0R_E)$ | $R_E/(0.354\,\omega_0)$ |

**Example:** LR4 low-pass at 400 Hz on 6 Ω: L₁ = 4.50 mH, C₁ = 106 µF, L₂ = 2.25 mH, C₂ = 23.5 µF (into 6 Ω this gives exactly −6.0 dB at 400 Hz).

**Rules of thumb:** higher order separates and protects the drivers better but costs parts, money and phase shift, and is **more** sensitive to the driver load (Problem 9.3: a passive LR4 on a real woofer gave a +9 dB bass hump).

## How to derive: why BW2 notches, LR2 needs inversion and LR4 sums flat
type: recipe
keywords: derive crossover sum, Butterworth null at crossover, +3 dB inverted, Linkwitz-Riley all-pass, 1 + s^4 factorisation, LR2 inverted flat, polarity, D23
source: Board Derivations D23; Lecture 9 §3

**Recognise it by:** "why does LR4 sum flat?" / "what happens if you invert the tweeter with BW2?"

**Steps:**
1. $s = jf/f_c$. BW2: $LP = \dfrac{1}{s^2 + \sqrt2s + 1}$, $HP = \dfrac{s^2}{s^2 + \sqrt2s + 1}$.
2. Same polarity: $LP + HP = \dfrac{1 + s^2}{s^2 + \sqrt2s + 1}$ → zero at s = j: a **null at f_c** (the halves are −90° and +90°, 180° apart).
3. One inverted: $\dfrac{1 - s^2}{\dots}$; at s = j: $2/(j\sqrt2)$, |·| = √2: **+3 dB**.
4. LR2 = (BW1)²: $\dfrac{1}{(1+s)^2} - \dfrac{s^2}{(1+s)^2} = \dfrac{1 - s}{1 + s}$: |·| = 1 at all f (**inverted** → all-pass).
5. LR4 = (BW2)²: $LP + HP = \dfrac{1 + s^4}{(s^2 + \sqrt2s + 1)^2}$, and $1 + s^4 = (s^2 + \sqrt2s + 1)(s^2 - \sqrt2s + 1)$ → sum $= \dfrac{s^2 - \sqrt2s + 1}{s^2 + \sqrt2s + 1}$: an **all-pass** with the **same polarity**, phase 0 → −360°.
6. BW1: $\frac{1}{s+1} + \frac{s}{s+1} = 1$, flat, but outputs 90° apart and wide overlap.

**Check:** Butterworth halves are −3 dB at f_c and add in power; LR halves are −6 dB and add in voltage (pressure). Drivers add as pressures → LR sums flat.

## Ideal crossover sums at f/f_c = 0.5, 1, 2
type: table
keywords: crossover sum table, BW2 same polarity, BW2 inverted, LR2, LR4, magnitude of sum, null, +3 dB bump, Problems 9.2
source: Lecture 9 §3 Problem 9.2

| Filter pair | f/f_c = 0.5 | 1 | 2 | Phase of the sum |
|---|---|---|---|---|
| BW2, same polarity | −2.8 dB | **−∞ (null)** | −2.8 dB | — |
| BW2, one inverted | +1.7 dB | **+3.0 dB** | +1.7 dB | −90° at f_c |
| LR2, same polarity | −4.4 dB | **−∞ (null)** | −4.4 dB | — |
| LR2, one inverted | 0 dB | 0 dB | 0 dB | all-pass 0 → −180° |
| LR4, same polarity | 0 dB | 0 dB | 0 dB | all-pass 0 → −360° |
| BW1 (either way) | 0 dB | 0 dB | 0 dB | 1st-order halves 90° apart |

- Polarity rule: **LR2 → invert one driver; LR4 → same polarity.**
- Flat magnitude is not linear phase: LR2/LR4 sums still turn the phase (non-linear phase); LR4 differs from 0° mainly near f_c (wrapped phase).
- These are ideal filters on resistors; real drivers add their own phase (see the driver-phase card).

## L-pad: attenuating a driver with constant load
type: formula
keywords: L-pad, level matching, attenuation, tweeter too loud, sensitivity mismatch, series resistor, parallel resistor, R1 = (1-k)R, R2 = k/(1-k) R, constant load, D24
source: Lecture 9 §5.1; Board Derivations D24

**Use when:** turning down the most sensitive driver (usually the tweeter) in a **passive** branch while the filter still sees R.

**Formula:** want $V_2/V_1 = \kappa$ and $R_1 + R_2\|R = R$ → $R_1 = (1 - \kappa)R$, $R_2 = \dfrac{\kappa}{1 - \kappa}R$
(plain: k = 10^(dB/20); R1 = (1-k)*R; R2 = k/(1-k)*R)

**Symbols:** R the driver's (resistive) load, R₁ series, R₂ parallel across the driver, κ linear attenuation.

**Example:** 6 Ω driver, −6 dB (κ = 0.501): R₁ = 2.99 Ω, R₂ = 6.03 Ω. (−3 dB: 1.75 / 14.5 Ω.)

**Our design:** 6 Ω nominal tweeter, 4.7 Ω series / 3.3 Ω parallel → −10.1 dB. The tweeter measured 2.7 dB low on the lab day → R₂ 3.3 → 8.2 Ω gives −7.4 dB (+2.7 dB). Parts only from the fixed course list (no combining).

**Traps:** **not on a woofer**: series resistance adds to R_E, raises Q_ES and retunes the box (especially vented). In a DSP crossover just set the channel gain.

## Explain: what real drivers do to a textbook crossover
type: concept
keywords: real driver impedance, voice coil inductance, resonance peak, filter overshoot, check voltage at driver, crossover above resonance, box diffraction, sensitivity, directivity, Problems 9.3, tweeter resonance
source: Lecture 9 §5, §6; Oral Question Bank Topic 9 E3

- **Driver response:** not flat, and the drivers' phases differ in the crossover region; the driver adds to the filter, so design the filter for the driver.
- **Impedance:** a resonance peak plus an inductive rise, not R_E. A 1st-order series-L low-pass stops attenuating when L_E rises at the same rate. A high-pass near the driver's resonance sees the impedance peak and **overshoots** (Problem 9.3: +4.6 dB at 179 Hz on a midrange whose box resonance was 122 Hz). → **Cross well above the resonance** (high-pass corner ≥ 2 × the driver's f_C in its box). **Always check the voltage at the driver.**
- **Sensitivity:** each driver has its own dB/2.83 V → L-pad or DSP gain.
- **Acoustic centres** at different depths → relative delay.
- **Directivity:** at the crossover the larger unit already beams → off-axis dips, and the power response matters, not only on-axis.
- **Box diffraction and baffle step** colour each unit differently.
- Remedies other than Zobel: shift one or both crossover frequencies (LP and HP corners need not be equal), change the filter order.

## Zobel (impedance compensation) networks
type: formula
keywords: Zobel network, impedance compensation, R-C across driver, R_1 = R_E, C_1 = L_E/R_E^2, resonance compensation R-L-C, do not use in the project
source: Lecture 9 §5.4

**Use when:** making the driver look like R_E to a passive filter (in theory).

**Formulas (networks in parallel with the driver):**
- Inductance: series R₁–C₁ with $R_1 = R_E$, $C_1 = L_E/R_E^2$.
- Mechanical resonance: series R₂–L₂–C₂ with $R_2 = R_E(1 + Q_{ES}/Q_{MS})$, $L_2 = \dfrac{R_EQ_{ES}}{2\pi f_S}$, $C_2 = \dfrac{1}{2\pi f_SR_EQ_{ES}}$.

(plain: C1 = LE/RE^2; R2 = RE*(1+QES/QMS); L2 = RE*QES/(2*pi*fS); C2 = 1/(2*pi*fS*RE*QES))

**Example:** R_E 6 Ω, L_E 0.5 mH → C₁ = 13.9 µF. Midrange R_E 4.6 Ω, f_S 90 Hz, Q_ES 0.5, Q_MS 3 → R₂ 5.37 Ω, L₂ 4.07 mH, C₂ 769 µF (huge, non-standard).

**Traps:** slide 29 in capitals: **"DO NOT USE IN THE PROJECT"**: many parts, side effects, very sensitive to values ("more harm than good"), non-standard values. A lossy L_E makes the R-C values a lengthy expression.

## How to solve: choosing filter order and polarity from the drivers' phase
type: recipe
keywords: driver phase difference, choose crossover order, polarity flip, swap cables 180 degrees, 1st order adds 90, 2nd order adds 180, phase at crossover, slide 30
source: Lecture 9 §5.5, §5.2

**Recognise it by:** "the measured drivers differ by X° at the crossover; which order/polarity?"

**Steps:**
1. Measure both drivers **in the box, at the listening point, in one run** (phase-coherent), and read their phase difference Δφ at f_c.
2. Add the filter pair's own difference: 1st order +90°, 2nd order +180°, LR4 +360°.
3. Reduce modulo 360° to the range −180…180°; the smaller |result|, the better they add.
4. Optional: swap the cables on one driver (+180°) or move the crossover frequency.
5. Simulate the complex sum, then verify by measurement.

**Example:** drivers 150° apart at 3 kHz. 1st order: 150 + 90 = 240° ≡ −120° (poor). 2nd order: 150 + 180 = 330° ≡ −30° (good). 2nd order with one driver inverted: 330 + 180 ≡ 150° (poor).

**Check:** with real drivers the ideal-filter polarity rule can flip: in the lecture's BW2 example the drivers brought their own ~180°, so the same polarity gave a bump and inversion a dip.

**Our System D (Lab E, one run):** tweeter − mid +163° at 300 Hz, +76° at 3 kHz; woofer − mid −12° at 300 Hz.

## How to solve: phase unwrapping and distance compensation of measured responses
type: recipe
keywords: phase correction, unwrap phase, distance compensation, e^{+jkd}, delay, sound card latency, flight time, common delay, phaseunwrap.m, c = 345, d = -1.15 m, relative phase, D25
source: Lecture 9 §7.3; Board Derivations D25; Oral Question Bank Topic 9 E4; Lab E Runthrough

**Recognise it by:** "why must the measured phase of each unit be corrected, and how?"

**Steps:**
1. A measured TF contains flight time and sound-card/UMIK latency: $H_m = H e^{-j\omega\tau}$. Wrapped to ±π, the phase wraps many times (≈ 7000° of slope).
2. A pure delay is a straight line $-\omega\tau$ on a linear frequency axis.
3. Multiply by $e^{+jkd}$ (add $2\pi fd/c$; `phaseunwrap.m` uses c = 345 m/s), then unwrap.
4. Use **one common d for all units** measured from the **same microphone position in one run**. Each unit is at a different distance, so none is compensated perfectly: that keeps their **relative** phase, which decides whether they add or cancel.
5. Within one run, angle(H_a/H_b) gives the relative phase without any d.
6. Never distance-compensate an input impedance (d = 0 for Z_i).

**Example:** d = 2 m → τ = 2/345 = 5.8 ms, i.e. 2087° of phase at 1 kHz to remove.

**Our result:** d = −1.15 m for System D (negative because the card delay was shorter than the flight time).

**Traps:** separate runs (each its own random card delay) are **not** phase-coherent: no complex sums across runs.

## Explain: measured data and filters in LTspice (project workflow)
type: concept
keywords: LTspice measured data, impedance as current source, transfer function as voltage source, Matlab2LTspice, .inc file, FREQ table, Yi sense source, DigitalCrossover, biquad, Laplace, sum Pout, polarity -1
source: Lecture 9 §7.4

- **Impedance** → a voltage-controlled **current** source I = V/Z (gain 1/Z, `BiZin … I=V(Vspkr,0) DB FREQ=…`). A 0 V source Y_i in series senses the current: $1/I(Y_i)$ is the input impedance.
- **Transfer function** → a voltage-controlled **voltage** source $V_{out} = TF\cdot V_{in}$ (`BvTF Pout 0 V=V(Vspkr,0) …`). The resistor on Pout is irrelevant (not a radiation impedance).
- Tables (Hz, dB, degrees) are too long for the schematic, so `Matlab2LTspice(fr, resp, name, Rtype, d)` writes text files pulled in with `.inc`. Rename Vspkr/Pout per driver (duplicate names break the netlist).
- Sum the units' Pout with series controlled sources; gain −1 = polarity flip.
- **Digital branch:** `DigitalCrossover(f0,'LPF'|'HPF',n)` gives MiniDSP biquad text and an exact LTspice `Laplace=` (z⁻¹ = e^(−sT)). No Z_i needed: the amplifier isolates the driver.
- Gotchas: `DigitalCrossover.m` makes **Butterworth** (n = 2 → Q 0.707; n = 4 → Q 0.541 and 1.307); an LR4 = the n = 2 biquad applied twice. The example "LPF" schematic is drawn as a **high-pass** (series C, shunt L).

## Explain: the band-pass midrange in a 3-way system
type: concept
keywords: band-pass, midrange filter, high-pass then low-pass, cascade, omega_l much greater than omega_h, loading, three-way
source: Lecture 9 §4

- A midrange gets a high-pass (series C₁, shunt L₁) followed by a low-pass (series L₂, shunt C₂): a **band-pass**.
- Each half is designed with the 2nd-order formulas on R_E at its own corner.
- This only works if the low-pass corner is well above the high-pass corner ($\omega_l \gg \omega_h$). Otherwise L₂–C₂ loads C₁–L₁ and both corners move.
- In System D the woofer/mid split is digital (MiniDSP), so the midrange only needs a passive LP2 and the tweeter a passive HP2.

## Our System D crossover design and lab-day check
type: table
keywords: System D, our crossover design, LR4 325 Hz, MiniDSP, mid LP2 0.82 mH 6.8 uF, tweeter HP2 5.6 uF 0.22 mH, L-pad 4.7 3.3, polarity flip test, 315 Hz notch, 4161 Hz notch, tweeter 2.6 kHz, own result
source: Oral Topics 09; Oral Question Bank Topic 9 F1, F2, F4; Lab E Runthrough

| Branch | Design |
|---|---|
| Woofer (Scan-Speak 26W, 88 L vented) | LR4 low-pass at **325 Hz** in the MiniDSP, gain −4.5 dB designed (−5.8 dB set on the lab day) |
| Midrange (DALI Spektor 2 5¼″) | DSP high-pass + passive **LP2 0.82 mH / 6.8 µF** |
| Tweeter (25 mm dome) | passive **HP2 5.6 µF / 0.22 mH** + L-pad 4.7/3.3 Ω |
| Polarities | all + |
| Model on axis | ±2 dB (3.9 dB spread) 150 Hz–15 kHz; acoustic crossovers 324 Hz and 3.8 kHz |

- **Why the tweeter is crossed near 2.6–3.8 kHz, not at the 950 Hz acoustic crossing:** its resonance is at 1.45 kHz (Lab D impedance); crossing low drives it at resonance (excursion, distortion). An octave above is safe and still below where the mid beams (−3 dB at 30° near 3.4 kHz). DALI's own crossover: 2,600 Hz.
- **In-phase check (lab day 10-Nov):** invert one unit → sum notches 315 Hz **−32 dB** and 4161 Hz **−28.6 dB**, deeper than the model: the units were well in phase.
- Tweeter ≈ 2.7 dB low, mid ≈ 1.5 dB high → proposed L-pad R_p 3.3 → 8.2 Ω.

## Traps: crossovers
type: trap
keywords: crossover traps, Butterworth vs Linkwitz-Riley, DigitalCrossover Butterworth, polarity, separate runs not coherent, L-pad on woofer, Zobel project, 10.06 uF, digital passive interaction, voltage at driver
source: Lecture 9 §3, §5, §7; Quiz Feedback project Q8; Oral Topics 09

- **"BW2 halves sum flat"** — no: a null at f_c with the same polarity, +3 dB inverted. LR2 needs inversion, LR4 same polarity.
- **"`DigitalCrossover(…, 4)` gives LR4"** — no: BW4 (Q 0.541/1.307). LR4 = two identical Q = 0.707 sections.
- **"Flat magnitude = no phase shift"** — the LR sums are all-passes.
- **"The textbook filter values are right for the driver"** — only into a resistor; the driver's impedance peak and L_E move the corners. Check V at the driver.
- **"Put an L-pad on the woofer"** — it raises Q_ES and retunes the box; use the DSP gain.
- **"Use a Zobel"** — forbidden in the project.
- **"The DSP filter and the passive board interact"** — no: the amplifier sits between them (lost points in project Q8).
- **"Cross the tweeter where the curves meet (950 Hz)"** — that is at its resonance; cross an octave above.
- **Complex sums of units from different runs** — not phase-coherent.
- Slide 10's 10.06 µF should be 10.61 µF; the course example "LPF" schematic is a high-pass.
- Higher passive order is **more** load-sensitive, not less.
