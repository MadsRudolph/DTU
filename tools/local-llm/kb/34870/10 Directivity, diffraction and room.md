# 34870 Topic 10: Directivity, box diffraction and room interaction (Lecture 11, Lab E, Problems 11)

## Explain: directivity using the piston in a baffle
type: concept
keywords: explain directivity, beaming, piston in infinite baffle, ka, path difference, 2J1(ka sin theta)/(ka sin theta), omnidirectional below ka 1, retningsvirkning, oral topic 10 E1
source: Lecture 11 §1.2, §8.2; Oral Question Bank Topic 10 E1; Oral Topics 10

- Each part of the piston face sends out a spherical wave (Rayleigh integral: a sum of point sources).
- **On axis** all contributions travel the same distance and arrive in phase.
- **Off axis** the path lengths differ by up to $2a\sin\theta$. When that is comparable to λ, contributions partly cancel → the response falls off axis.
- Result: $D(\theta) = \dfrac{p(\theta)}{p(0)} = \dfrac{2J_1(ka\sin\theta)}{ka\sin\theta}$.
- **ka < 1** (circumference < λ): practically omnidirectional (into the half space). **ka = 1** is the turning point; our woofer (a = 105.5 mm): 517 Hz.
- −3 dB at ka sinθ = 1.62, **−6 dB at 2.215**, first **null at 3.832**, then side lobes.
- Beaming does **not** lower the on-axis level; it lowers the **radiated power**.
- Real cones beam a bit differently once they break up (Lab E: woofer −15.6 dB at 30° above 3 kHz vs −11.7 dB for a rigid piston at 3 kHz).

## How to derive: the far field of a baffled piston (Rayleigh integral)
type: recipe
keywords: derive directivity, Rayleigh integral, far field approximation, Bessel J0, J1, 2J1(v)/v, baffled piston, D26
source: Board Derivations D26

**Recognise it by:** "derive the directivity function of a piston in a baffle".

**Steps:**
1. Rayleigh integral: $p = \dfrac{j\omega\rho u}{2\pi}\displaystyle\int_S\dfrac{e^{-jkr'}}{r'}dS$ (each element a point source on a baffle).
2. Far field: $r' \approx r - \sigma\sin\theta\cos\varphi$ in the phase, $r' \approx r$ in the amplitude (σ = radius on the piston, φ = angle on the face).
3. φ integral: $\int_0^{2\pi}e^{jk\sigma\sin\theta\cos\varphi}d\varphi = 2\pi J_0(k\sigma\sin\theta)$.
4. σ integral: $\int_0^aJ_0(k\sigma\sin\theta)\,\sigma\,d\sigma = \dfrac{a\,J_1(ka\sin\theta)}{k\sin\theta}$.
5. $p = \dfrac{j\omega\rho ua^2}{2r}e^{-jkr}\,\dfrac{2J_1(v)}{v}$, $v = ka\sin\theta$.

**Check:** θ = 0 → 2J₁(v)/v → 1, $p = j\omega\rho U/(2\pi r)$ (the point source on a baffle). −6 dB at v = 2.215, null at v = 3.832.

## How to solve: beamwidth, nulls and off-axis level of a piston
type: recipe
keywords: -6 dB angle, beamwidth, coverage angle, first null angle, off-axis attenuation, ka sin theta = 2.215, 3.832, piston directivity numbers, Problems 11.1
source: Lecture 11 §1.2, §9 Problem 1

**Recognise it by:** "at which angle is a piston of radius a down 6 dB at f?" / "is there a null?"

**Steps:**
1. $ka = 2\pi fa/c$.
2. −6 dB half-angle: $\theta_{-6} = \arcsin(2.215/ka)$; exists only if ka > 2.215 (otherwise never 6 dB down, even at 90°).
3. First null: $\theta_0 = \arcsin(3.832/ka)$; exists only if ka > 3.832. A null at 90° first appears at $f = 3.832c/(2\pi a)$.
4. Level at θ: $20\log|2J_1(v)/v|$ with $v = ka\sin\theta$.

**Check:** larger piston or higher f → narrower beam.

**Example (a = 5 cm, c = 343):** null at 90° first above 4.18 kHz. At 6 kHz: ka = 5.50 → −6 dB at ±23.8°, first null at 44.2°, at 30° −10.2 dB. At 4 kHz: ka = 3.66 → −6 dB at ±37.2°, no null yet. At 1 kHz: ka = 0.92, −0.9 dB at 90° (omni).

**Traps:** a negative dB value used as a polar-plot radius flips the plot: plot max(dB + 40, 0).

## Radiation impedance of a baffled piston and the power argument
type: formula
keywords: radiation impedance, radiation resistance, radiation mass M_A1 = 8 rho/(3 pi^2 a), rho c/S, low ka high ka, why mass control gives flat power, power falls above ka 1, knee ka = sqrt 2
source: Lecture 11 §1.1; Board Derivations D6; Lecture 11 §9 Problem 2

**Formula:** $Z_{AR} = \dfrac{\rho c}{\pi a^2}\left[1 - \dfrac{J_1(2ka)}{ka} + j\dfrac{H_1(2ka)}{ka}\right]$

| Regime | Real part | Imaginary part |
|---|---|---|
| ka ≪ 1 | $\dfrac{\rho c}{\pi a^2}\dfrac{(ka)^2}{2} = \dfrac{\rho\omega^2}{2\pi c}$ | mass $M_{A1} = \dfrac{8\rho}{3\pi^2a}$ (end correction 0.85a) |
| ka ≫ 1 | → ρc/S (resistor) | → 0 |

**Power argument:** $P = \tfrac12R_{AR}|U|^2$. Below ka ≈ 1, R_AR grows as ω² while a mass-controlled cone's |U| falls as 1/ω → **power flat**. Above, R_AR stops growing → **radiated power falls 6 dB/octave**, while the on-axis pressure can stay up because the sound concentrates forward. The two asymptotes meet at ka = √2 (the "knee").

**Example:** our woofer a = 105.5 mm: M_A1 = 3.07 kg/m⁴ = 3.8 g of air per face.

## How to solve: radiated acoustic power and efficiency of a driver
type: recipe
keywords: radiated power, acoustic power, sound power level re 1 pW, efficiency, constant volume acceleration, P = 0.5 Re(Z_AR)|U|^2, mass controlled U = S_D Bl V/(R_E j omega M_MS), Problems 11.2
source: Lecture 11 §9 Problem 2; Lecture 7 §9

**Recognise it by:** "plot the radiated power for 1 V; compute the efficiency".

**Steps:**
1. Mass control above f_S (L_E ignored, i = V/R_E): $|U| = \dfrac{S_DBl\,V}{R_E\,\omega M_{MS}}$ (constant volume acceleration).
2. Below the knee: $\mathrm{Re}\,Z_{AR} = \rho\omega^2/(2\pi c)$ → $P_A = \tfrac12\dfrac{\rho}{2\pi c}\left(\dfrac{S_DBlV}{R_EM_{MS}}\right)^2$, independent of f.
3. $L_W = 10\log(P_A/10^{-12})$ dB re 1 pW.
4. $P_E = V^2/(2R_E)$ (peak V) → $\eta = P_A/P_E$ (= the reference efficiency formula).
5. Above the knee ka = √2, Re Z → ρc/S and P falls 6 dB/oct; η falls with it.

**Check:** the back-EMF is negligible above $(Bl)^2/(2\pi R_EM_{MS})$.

**Example (ρ = 1.2, c = 343):** S_D = 200 cm², Bl = 6 T·m, R_E = 6 Ω, M_MS = 30 g, V = 1 V → S_DBl/(R_EM_MS) = 0.667 → P_A = 1.24·10⁻⁴ W = **80.9 dB re 1 pW**; P_E = 1/12 W → η = **0.15 %**; knee at a = 7.98 cm → 968 Hz.

## Directivity factor Q and directivity index DI
type: formula
keywords: directivity factor, directivity index, Q, DI = 10 log Q, Q = (ka)^2/(1 - J1(2ka)/ka), baffled piston Q 2 at low frequency, DI 3 dB, cardioid, dipole, D27
source: Lecture 11 §8.2; Board Derivations D27

**Definition:** Q = on-axis intensity / intensity of an omni source with the **same power** (equivalently: omni power / directive power for the same on-axis intensity). $Q = 4\pi/\oint D^2d\Omega$; DI = 10 log Q.

**Baffled piston:** $Q = \dfrac{(ka)^2}{1 - J_1(2ka)/ka}$
(plain: Q = (ka)^2/(1 - J1(2*ka)/ka))

**Derivation:** on axis $|p| = \omega\rho|U|/(2\pi r)$, $I_{ax} = |p|^2/(2\rho c)$; $P = \tfrac12R_{AR}|U|^2$, $R_{AR} = \frac{\rho c}{\pi a^2}R_n$ → $Q = 4\pi r^2I_{ax}/P = (ka)^2/R_n$.

**Rules of thumb:** low ka → Q = 2 (half space, DI 3 dB); high ka → Q ≈ (ka)². DI: monopole on baffle 3 dB, cardioid 4.7 dB, dipole 4.8 dB, hypercardioid 6 dB.

**Example (a = 5 cm, c = 343):** 1 kHz Q = 2.3 (3.6 dB); 2 kHz 3.5 (5.4 dB); 4 kHz 13.8 (11.4 dB); 6 kHz 29.3 (14.7 dB).

**Our woofer:** DI 3.0 / 3.7 / 5.7 / 12.0 dB at 100 / 500 / 1000 / 2000 Hz → another reason to cross at 325 Hz.

## Explain: directivity function vs directivity factor vs coverage
type: concept
keywords: directivity function D(theta), directivity factor Q, coverage angle, beamwidth, relation, reach, critical distance, line array, oral topic 10 E3
source: Lecture 11 §8.4; Oral Question Bank Topic 10 E3

- **Directivity function D(θ, φ):** pressure in a direction relative to on-axis. A **shape**, one curve per frequency.
- **Directivity factor Q:** on-axis intensity relative to the average over all directions, $Q = 4\pi/\oint D^2d\Omega$. **One number** per frequency. DI = 10 log Q.
- **Coverage:** the angle within which D stays above a limit, usually −6 dB (the beamwidth; the −6 dB convention is common practice, not from the deck).
- Relation: narrower coverage ↔ larger Q ↔ more direct sound relative to reverberant ↔ longer **reach** ($r_c = \sqrt{QA/16\pi}$).
- Coverage design also considers how directivity changes with frequency, processing (phase, level), the perceived source direction (precedence effect) and feedback. Line arrays use per-unit DSP delay/EQ to steer the beam.
- Example: 6 cm piston at 3 kHz (c = 344): coverage ±42°, Q = 10.4.

**Traps:** don't mix Q (a number) and D(θ) (a shape).

## Explain: why the power response matters as much as the on-axis response
type: concept
keywords: power response, radiated power, on-axis flat but beaming, reverberant field, sounds dull, diffuse field p^2 = 4 rho c P/A, Beolab 5, acoustic lens, oral topic 10 F1
source: Lecture 11 §8.1–8.2 (conclusions slide); Oral Question Bank Topic 10 F1

- In a room, beyond the critical distance most of what you hear is the **reverberant field**, whose level is set by the total radiated **power**: $p_{dif}^2 = 4\rho c P_a/A$, not by the on-axis response.
- A piston EQ'd flat on axis puts out **less and less power** above ka ≈ 1 (it concentrates sound on the axis; an a = 12 cm piston's power is flat only to ≈ 500 Hz).
- So a speaker that is flat on axis but beams has a falling power response and sounds **dull in a live room**.
- Constant directivity (or matched directivity at the crossover) keeps the power response smooth. Beolab 5's acoustic lens aims at a smooth power response with narrow vertical spread.
- Conclusions slide, word for word: "Power response is just as important as on-axis response."

## Solid angle: a source near walls and corners
type: formula
keywords: solid angle, wall, floor, corner, +6 dB, +12 dB, +18 dB, image source, doubles radiation resistance, half space, quarter space, placement, boundary
source: Lecture 11 §2.1; Oral Question Bank Topic 10 F2

**Use when:** a small (ka < 1) source with fixed volume velocity is placed against one or more boundaries.

**Formula:** $p(r) = \dfrac{j\omega\rho U}{\Omega r}$, $R_A = \dfrac{\rho ck^2}{\Omega}$, $W = |U|^2R_A$

| Placement | Ω | SPL | Power |
|---|---|---|---|
| free field | 4π | 0 | 0 |
| wall / baffle | 2π | +6 dB | +3 dB |
| wall + floor | π | +12 dB | +6 dB |
| corner | π/2 | +18 dB | +9 dB |

**Why +6 dB, not +3 dB:** the image source sits on top of the real one, so the source sees **double the radiation resistance** and at constant U delivers **double the power**; twice the power into half the space = 4× intensity.

**Rules of thumb:** holds while the source is within about λ/4 of the boundary; further away the image is a separate source and you get comb filtering. Near boundaries: more bass (higher Re Z and stronger mode excitation); far from walls: later reflections, less comb filtering.

## Explain: box diffraction and the baffle step
type: concept
keywords: box diffraction, edge diffraction, baffle step, c/(pi W), 6 dB step, edge source inverted delayed, path difference lambda/2 peak lambda dip, finite baffle, rounded edges, offset driver, Terai, diffrac.m, oral topic 10 E2
source: Lecture 11 §2.2, §8.3; Oral Question Bank Topic 10 E2, F4

- The box is a **finite baffle**. Each edge re-radiates a **delayed and inverted** copy of the direct wave.
- Path difference **λ/2 → peak** (up to +6 dB over the baffled level); **λ → dip** (cancellation).
- **Baffle step:** at low frequency the box is small against λ, sound wraps round and the driver radiates into 4π; at high frequency the front holds it in 2π. The response drops **6 dB** below about $f_{step} \approx c/(\pi W)$ (W = front width).
- **Worst case:** driver centred on a round baffle: all edge points equally far → one coherent edge wave → deep dips, tall peaks.
- **Fixes:** offset (asymmetric) driver placement, rounded edges (gradual over a distance comparable to λ), baffle-step equalisation.
- Model: Terai's model (direct sound + line integral along the edge), implemented in `diffrac.m` (thin baffle, source at (0,0)).
- Example: front W = 0.30 m → f_step ≈ 343/(π·0.30) = 364 Hz. Our System D box W = 0.45 m → 243 Hz; Lab E measured the box 5.7 dB below the large screens at 250–600 Hz.

## How to solve: edge-diffraction peaks and dips for a centred driver
type: recipe
keywords: diffraction dip frequency, centred driver circular baffle, path difference Delta = a + sqrt(r^2+a^2) - r, f_n = n c/Delta, peak at Delta = lambda/2, Lab E circle, Problems 11.3, D28
source: Board Derivations D28; Lecture 11 §9 Problem 3; Lab E Runthrough

**Recognise it by:** "a driver in the centre of a circular baffle of radius a, mic on axis at r: where are the dips?"

**Steps:**
1. Edge path: $a + \sqrt{r^2 + a^2}$; direct path r.
2. $\Delta = a + \sqrt{r^2 + a^2} - r$ (≈ a for r ≫ a).
3. The edge wave is inverted → **dips** at $\Delta = n\lambda$: $f_n = nc/\Delta$; **peaks** at $\Delta = (n - \tfrac12)\lambda$.
4. Below the first peak: the baffle step down to the 4π level.

**Check:** off axis (30°, 60°) the edge distances to the mic differ → ripple smears out. An offset driver spreads the edge distances → ripple roughly halves.

**Example (c = 343):** a = 0.25 m, r = 2.0 m → Δ = 0.266 m → first peak 646 Hz, dips 1292 Hz and 2583 Hz.

**Our result (Lab E):** a = 0.30 m, r = 2.44 m → Δ = 0.318 m → dips 1078 / 2156 Hz predicted, **1059 / 2115 Hz measured**, 17 dB ripple (IEC off-centre screen 10 dB, small box 6 dB). Circle − IEC matched `diffrac.m` to 1.4 dB RMS (300 Hz–5 kHz).

## Explain: what Lab E showed about mountings and directivity
type: concept
keywords: Lab E results, small box, circular screen, IEC screen, baffle shape, point source vs piston diffrac, IEC directivity 60 degrees, cone break-up, our result, anechoic chamber
source: Lab E Runthrough; Lab DE Quiz model answers Q10

- Same 3″ driver at 2.44 m on three mountings: **small box** 5.7 dB below the screens at 250–600 Hz (baffle step), smoothest (6 dB p-p); **circular screen** (centred, a = 0.30 m) worst ripple 17 dB, dips 1059/2115 Hz; **IEC screen** (0.51 × 0.71 m, driver off-centre, edges 0.20–0.44 m away) 10 dB, no deep dips.
- At 30° the circle's ripple smears out.
- `diffrac.m` with a **point source** keeps rippling to 20 kHz; with a **30 mm piston** the HF ripple is damped (a piston sends less sound along the baffle once ka > 1) — the measurement follows the piston. Circle − IEC removes the driver: 1.4 dB RMS agreement.
- IEC off-axis/on-axis ratios follow 2J₁(x)/x of a 30 mm piston: at **60°** −3 dB 3.45 kHz and null 7.96 kHz (piston 3.40 / 8.06 kHz). At 15–30° nulls come early above 10 kHz: cone **break-up**, not a rigid piston.
- System D at 30°, 3–8 kHz: woofer −15.6 dB, midrange −7.5 dB, tweeter −0.7 dB.

## Explain: microphone scattering and box diffraction are the same physics (reciprocity)
type: concept
keywords: reciprocity, Lab B Lab E link, free-field correction, microphone scattering, box diffraction, source receiver swap, same physics, connection between topics, oral topic 10 F3
source: Lecture 11 §8.3; Oral Question Bank Topic 10 F3; Oral Exam Topic Map

- A body alters the sound field once its size is comparable to λ.
- Seen from the **receiver**: the microphone body raises the pressure on its diaphragm at high frequency (free-field correction, Lab B: mock-up +8.6 dB at 1155 Hz at 0°).
- Seen from the **source**: the box edges diffract the driver's sound (Lab E: circle dips at 1059/2115 Hz).
- By **reciprocity** (swap source and receiver, same directivity) these are the same phenomenon. The examiners name this link explicitly.
- Both show the same comb of maxima and minima from edge waves, and both depend on size/λ (kR, ka).
- Other ka links: lumped validity, radiation impedance, piston directivity, near-field method validity, crossover choice.

## Sound in a room: direct and reverberant field, critical distance
type: formula
keywords: room, critical distance r_c = sqrt(QA/16 pi), reverberant field, direct field, Sabine absorption area A = 0.161 V/T, L_p = L_W + 10 log(Q/(4 pi r^2) + 4/A), reach, diffuse field, D29
source: Lecture 11 §2.3; Board Derivations D29

**Use when:** level at distance r in a room, or where the direct field equals the reverberant field.

**Formula:** $L_p = L_W + 10\log\left(\dfrac{Q}{4\pi r^2} + \dfrac{4}{A}\right)$, $\;r_c = \sqrt{\dfrac{QA}{16\pi}}$
(plain: Lp = LW + 10*log10(Q/(4*pi*r^2) + 4/A); rc = sqrt(Q*A/(16*pi)))

**Derivation of r_c:** direct $I_d = QP/(4\pi r^2)$; reverberant $p^2 = 4\rho cP/A$ i.e. $I_{rev} = 4P/A$; equal at $Q/(4\pi r_c^2) = 4/A$.

**Symbols:** A = 0.161V/T₆₀ m² (Sabine), Q directivity factor, L_W sound power level re 1 pW.

**Example:** V = 200 m³, T₆₀ = 0.6 s → A = 53.7 m²; r_c = 1.03 m (Q = 1), 1.46 m (Q = 2), 2.31 m (Q = 5). L_W = 90 dB, Q = 2, r = 3 m → L_p = 79.6 dB (mostly reverberant).

**Rules of thumb:** higher Q → longer reach. Valid above the Schroeder frequency (diffuse field); below it the room is modes.

## Explain: room modes, source and listener position, room correction
type: concept
keywords: room modes, eigenmodes, low frequency room, f = c/2 sqrt((nx/lx)^2+...), corner excites all modes, source position, listener position, modal sum, Beolab 5, room correction, Schroeder frequency
source: Lecture 11 §8.1, §8.4

- Low frequencies: the room is **modes**: $f = \dfrac c2\sqrt{(n_x/l_x)^2 + (n_y/l_y)^2 + (n_z/l_z)^2}$ (rigid box), mode shapes cos·cos·cos.
- Modal sum: source position r₀ and listener position r enter **symmetrically** through the mode shapes. A **corner** source excites every mode (every mode has a pressure maximum there): the corner curve sits ≈ 15 dB above the centre curve with more peaks.
- High frequencies (above Schroeder): modes overlap, small spatial variation, ray tracing works; directivity and power response matter.
- **Beolab 5:** measures its own radiation impedance, identifies up to 24 modes and applies the inverse → constant radiated power. Removes the effect of the **source** position, not of the **listener** position.
- **Room correction:** correct the spectral balance of the reverberant field; a smooth correction averaged over several seats beats exact EQ for one seat.
- Example (c = 343): 5 × 4 × 2.5 m room → 34.3 (1,0,0), 42.9 (0,1,0), 54.9 (1,1,0), 68.6 Hz (0,0,1) and (2,0,0).

## Near field on the axis of a piston and the Rayleigh distance
type: formula
keywords: axial near field, on-axis pressure piston, Rayleigh distance S/lambda, last maximum, near field zeros, far field 1/r law, near field measurement validity
source: Lecture 11 §1.3

**Formula:** $|p(r)| = 2\rho cu\left|\sin\!\left(\dfrac k2\left(\sqrt{r^2 + a^2} - r\right)\right)\right|$ (exact, on axis, baffled piston)

- Axial **zeros** where $\sqrt{r^2 + a^2} - r = n\lambda$ (needs nλ ≤ a). **Last maximum** at $r = (a^2 - \lambda^2/4)/\lambda$.
- Beyond the **Rayleigh distance** $r_R = S/\lambda = \pi a^2/\lambda$ the 1/r law holds (some texts use a²/λ; the course note uses πa²/λ, not confirmed in the deck).
- If λ > 2a there is no axial maximum: the field is "simple".

**Example (c = 343):** a = 10 cm at 2 kHz: λ = 0.172 m → r_R = 0.18 m (a²/λ = 0.058 m).

**Use:** explains why the near-field (dust-cap) measurement trick is valid only for ka < 1.

## Explain: headphones and small closed volumes
type: concept
keywords: headphones, closed volume, pressure chamber, stiffness controlled flat below f_s, leak kills bass, cylinder cross modes 1.84 c/(pi D), ear canal, balanced armature
source: Lecture 11 §8.5

- A small closed volume is a compliance $C_A = V/(\rho c^2)$. A **stiffness-controlled** diaphragm driving a compliance gives a **flat pressure response below f_s, provided there is no leak** (pressure-chamber operation).
- A leak shunts the compliance → loss of bass (why headphone seal matters; phone receivers use a controlled leak bigger than any accidental one).
- Acoustic resonances in a cylinder of length l, diameter D: axial $f_N = Nc/(2l)$; cross modes $f_{10} = 1.84c/(\pi D)$, $f_{20} = 3.05c/(\pi D)$, $f_{01} = 3.83c/(\pi D)$; plus the ear-canal resonance.
- Micro-speakers: few mm thick, diaphragm and suspension one plastic piece, no spider (e.g. B&O A8: R_e 18.7 Ω, f_s 231 Hz, M_ms 13 mg, Bl 0.36 N/A).
- Balanced-armature receivers (hearing aids, in-ears) are modelled with a 5-mass model.

## Traps: directivity, diffraction, room
type: trap
keywords: directivity traps, beaming lowers on-axis, Q vs D, centred driver best, baffle step direction, wall +3 dB, chamfer, point source diffrac, power response, Rayleigh distance definition
source: Oral Topics 10; Lecture 11 §8, §9

- **"Beaming lowers the on-axis level"** — no: it lowers the radiated **power**; on axis can stay flat.
- **"Q and D(θ) are the same"** — Q is one number per frequency, D a shape.
- **"A centred driver on a round baffle is ideal (symmetric)"** — it is the **worst** case: coherent edge waves.
- **"The baffle step raises the bass"** — the response is 6 dB **lower** below ≈ c/(πW) (4π instead of 2π).
- **"A wall gives +3 dB"** — +6 dB SPL (+3 dB power): the image source doubles the radiation resistance.
- **"The edge wave adds at Δ = λ"** — it is inverted: dip at Δ = λ, peak at λ/2.
- **"A chamfer fixes diffraction"** — not in a thin-baffle model (still a sharp edge); real roundovers work because they are gradual over ~λ; offset placement helps.
- **"Point-source diffrac matches the measured HF ripple"** — a real piston damps it above ka ≈ 1.
- **"The listener hears the on-axis response everywhere"** — beyond r_c it is mostly the power response.
- Rayleigh distance: πa²/λ in the note vs a²/λ in some texts — state which you use.
