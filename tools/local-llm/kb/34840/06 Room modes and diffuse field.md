# Lecture 6 — Room modes and the diffuse sound field (rms pressures throughout)

## Modes between two parallel rigid walls (1-D)
type: formula
keywords: axial mode, two parallel walls, standing wave, half wavelength, f = mc/2l, rigid walls, pressure antinode at wall, flutter, 1-D room
source: Lecture 6 §2

**Use when:** sound bounces between one pair of parallel rigid walls a distance l apart (an axial room mode).

**Formula:** $f_m=\dfrac{mc}{2l}$, $\quad p=p_0\cos\!\left(\dfrac{m\pi x}{l}\right)$, m = 1, 2, 3, …
(plain: f = m*c/(2*l))

**Meaning:** the wall spacing is a whole number of half-wavelengths, l = mλ/2. The pressure is maximum (antinode) at the rigid walls; the particle velocity is zero there.

**Traps:** c/(2l), not c/l (that is m = 2) and not c/(4l) (that is a closed–open tube).

**Example:** l = 3.5 m: 49.0, 98.0, 147.0 Hz.

**MATLAB:** `f = (1:3)*c/(2*l)`

## Natural frequencies of a rectangular room
type: formula
keywords: room modes, eigenfrequency, natural frequency, rectangular room, nx ny nz, axial, tangential, oblique, mode indices, nodal planes, shoebox room, standing waves
source: Lecture 6 §3; Week 6 P1; toolkit T09

**Formula:** $f_{n_x,n_y,n_z}=\dfrac c2\sqrt{\left(\dfrac{n_x}{l_x}\right)^2+\left(\dfrac{n_y}{l_y}\right)^2+\left(\dfrac{n_z}{l_z}\right)^2}$, n = 0, 1, 2, … (not all zero)
(plain: f = c/2*sqrt((nx/lx)^2+(ny/ly)^2+(nz/lz)^2))

**Mode shape:** $p=p_0\cos(\pi n_xx/l_x)\cos(\pi n_yy/l_y)\cos(\pi n_zz/l_z)$. The indices count nodal planes across each dimension.

| Type | Non-zero indices | Example |
|---|---|---|
| Axial | one | (1,0,0), (0,2,0) |
| Tangential | two | (1,1,0), (2,0,1) |
| Oblique | three | (1,1,1) |

**Rules of thumb:** axial modes are the strongest (energy lost at only two walls), oblique the weakest. Pull out the building blocks f_x = c/2l_x, f_y = c/2l_y, f_z = c/2l_z: f = √((n_xf_x)² + (n_yf_y)² + (n_zf_z)²).

**Traps:** walls assumed rigid; measured modes are slightly lower (walls yield, absorb; colder air lowers c). c = 343 m/s at 20 °C.

**Example:** 6 × 4 × 2.5 m: f_x = 28.6, f_y = 42.9, f_z = 68.6 Hz; (1,1,0) = √(28.6² + 42.9²) = 51.5 Hz.

**MATLAB:** `f = c/2*sqrt((nx/lx)^2 + (ny/ly)^2 + (nz/lz)^2)`

## How to solve: list all room modes below a frequency
type: recipe
keywords: list room modes, modes below 80 Hz, sort eigenfrequencies, natural frequencies of a room, count modes, rectangular room, mode table
source: Week 6 P1.1; toolkit T09 step 1

**Recognise it by:** "find all natural frequencies of a l_x × l_y × l_z room below X Hz".

**Steps:**
1. Building blocks f_x = c/(2l_x), f_y = c/(2l_y), f_z = c/(2l_z).
2. Axial: multiples of each block below X.
3. Tangential: √((n_xf_x)² + (n_yf_y)²) etc. for small index pairs.
4. Oblique: √((n_xf_x)² + (n_yf_y)² + (n_zf_z)²).
5. Sort, and keep those below X. Label each axial/tangential/oblique.

**Check:** the count should be close to N(f) ≈ (4πV/3)(f/c)³ + (πS/4)(f/c)² + (L/8)(f/c).

**Example:** 6 × 4 × 2.5 m, below 80 Hz (c = 343): (1,0,0) 28.6, (0,1,0) 42.9, (1,1,0) 51.5, (2,0,0) 57.2, (0,0,1) 68.6, (2,1,0) 71.5, (1,0,1) 74.3 Hz. 7 modes; the count formula gives 8.8 (V = 60, S = 98, L = 50).

**MATLAB:** toolkit T09 (`ndgrid` over 0:n_max, sort).

## How to solve: which room mode lies in a given (third-)octave band
type: recipe
keywords: mode in third octave band, band edges, peak in frequency response, which mode is responsible, 2^(1/6), octave band limits, boomy note, room response peak
source: Week 6 P1.3; toolkit T09 step 4; MC type

**Recognise it by:** "the X Hz third-octave band is louder than its neighbours: which mode (n_x, n_y, n_z) causes it?"

**Steps:**
1. Band edges: third octave f_c/2^(1/6) … f_c·2^(1/6); octave f_c/√2 … f_c·√2. Use exact edges, not ±10 %.
2. Compute the frequency of each candidate mode (or list all modes near the band).
3. Keep those inside the band.
4. If source/microphone are in the centre, drop modes with an odd index (node there). In corners every mode is heard.

**Check:** a mode just outside an edge belongs to the neighbouring band.

**Example:** 6 × 4 × 2.5 m room, 40 Hz third octave = 35.6–44.9 Hz → only (0,1,0) at 42.9 Hz. 63 Hz third octave = 56.1–70.7 Hz → (2,0,0) at 57.2 Hz and (0,0,1) at 68.6 Hz.

**MATLAB:** `band = fc*2.^([-1 1]/6)`

## Mode shapes: centre, corners and nodal planes
type: concept
keywords: mode shape, nodal plane, pressure maximum at centre, microphone in centre, corner, odd index, even index, where is pressure zero, loudspeaker in corner excites all modes
source: Lecture 6 §3.1; Week 6 P1.2

- Each factor is cos(nπx/l). At the centre x = l/2 this is cos(nπ/2): zero for odd n, ±1 for even n (0 counts as even).
- A mode has a pressure maximum at the room centre only if all three indices are even. Any odd index puts a nodal plane through the centre: a microphone in the middle cannot hear (1,0,0), (1,1,0) or (1,1,1).
- Every mode has its pressure maximum in the corners (all cosines = ±1). Put a source in a corner to excite all modes, and a microphone in a corner to hear all of them.
- Mode (2,0,0) has p = 0 on the planes x = l_x/4 and x = 3l_x/4; (1,0,0) on the plane x = l_x/2.
- At rigid walls pressure is maximum and normal velocity is zero for every mode.
- Measured natural frequencies are a little lower than calculated: real walls are not perfectly rigid (they yield and absorb), and colder air lowers c.

## How to solve: room dimension from measured mode frequencies
type: recipe
keywords: room dimension from mode, invert eigenfrequency, height of room from modes, length from lowest axial mode, measured transfer function peaks
source: Lecture 6 §3 example; toolkit T09 block C; MC type

**Recognise it by:** "the (0,1,0) mode is at X Hz and the (1,1,0) (or (0,2,1)) mode at Y Hz: how long / high is the room?"

**Steps:**
1. Axial mode (…,1,…) at f₁: that dimension l = c/(2f₁). For (2,0,0): l = c/f.
2. Mixed mode: square it. (n_y/l_y)² + (n_z/l_z)² = (2f/c)².
3. Subtract the known part: (n_z/l_z)² = (2f/c)² − (n_y/l_y)². Note it is (n/l)², not n/l².
4. l_z = n_z/√(…).

**Check:** the result is a plausible room size (2–20 m).

**Example:** lowest axial mode 28.6 Hz → l_x = 343/(2·28.6) = 6.0 m. Mode (1,1,0) at 47 Hz → f_y = √(47² − 28.6²) = 37.3 Hz → l_y = 343/(2·37.3) = 4.6 m.

**MATLAB:** `lz = nz/sqrt((2*f/c)^2 - (ny/ly)^2)`

## Degenerate modes and room proportions
type: concept
keywords: degenerate modes, cube room, coinciding modes, permutation of indices, room proportions, simple ratios, design of small rooms, uneven response, mode clustering
source: Lecture 6 §4; Week 6 P2

- Degenerate modes: different index sets with the same frequency. In a cube f = (c/2l)√(n_x² + n_y² + n_z²), so every permutation of the indices coincides.
- Count them by listing the possible sums of three squares: 1 → 3 modes, 2 → 3, 3 → (1,1,1) only (not degenerate), 4 → 3, 5 → 6, 6 → 3 …
- A cube (or simple dimension ratios like 1:2) gives a few very strong peaks with large gaps in between: a bad response for listening or measuring.
- Design rule: avoid simple ratios between room dimensions; calculate modes below ~100 Hz for small rooms before building.
- Example: a 4 m cube has c/2l = 42.9 Hz; degenerate groups at 42.9 Hz (×3), 60.6 Hz (×3), 85.8 Hz (×3), 95.9 Hz (×6); 74.3 Hz = (1,1,1) is a single mode.

## Mode count, modal density and Schroeder frequency
type: formula
keywords: number of modes, mode count, modal density, modes per Hz, f squared, Schroeder frequency, modal overlap, diffuse field limit, statistical room acoustics, modes in a band
source: Lecture 6 §5, §5.1; toolkit T09 step 5

**Mode count below f:** $N(f)\approx\dfrac{4\pi V}{3}\left(\dfrac fc\right)^3+\dfrac{\pi S}{4}\left(\dfrac fc\right)^2+\dfrac L8\dfrac fc$
S = 2(l_xl_y + l_xl_z + l_yl_z) total surface, L = 4(l_x + l_y + l_z) total edge length.

**Modal density:** $\dfrac{dN}{df}\approx4\pi\dfrac{V}{c^3}f^2$ (high f, any room shape). Modes in a band: N(f₂) − N(f₁).

**Schroeder frequency** (extension, not on the slides): $f_S\approx2000\sqrt{T/V}$ (T in s, V in m³). Below: individual modes, position-dependent response. Above: modes overlap, diffuse-field statistics work. Each mode's bandwidth is B = 2.2/T Hz.

**Rules of thumb:** density ∝ V f². At low f the oblique term alone underestimates the count.

**Example:** V = 60 m³ at 1 kHz: dN/df = 4π·60·1000²/343³ = 18.7 modes per Hz. A 60 m³ room with T = 0.5 s: f_S = 2000√(0.5/60) = 183 Hz.

**MATLAB:** `N = 4*pi*V/3*(f/c)^3 + pi*S/4*(f/c)^2 + L/8*f/c`

## Diffuse sound field: definition and incident intensity
type: formula
keywords: diffuse field, diffuse sound field definition, energy density, incident intensity on wall, p^2/(4 rho c), equal probability directions, reverberant field, w = p^2/(rho c^2), quarter of plane wave
source: Lecture 6 §6

**Definition (two conditions):** (1) the energy density (so p²) is the same everywhere; (2) all directions of propagation are equally probable. An idealisation; reverberation rooms come close.

**Incident intensity on a wall (rms p):** $I_{\rm inc}=\dfrac{p^2}{4\rho c}=\dfrac{wc}{4}$, energy density $w=\dfrac{p^2}{\rho c^2}$
(plain: I_inc = p^2/(4*rho*c))

**Why ¼:** half of the waves travel away from the wall, and those arriving do so obliquely with average cos θ = ½. A plane wave at normal incidence would give p²/ρc.

**Signs of a non-diffuse room:** absorption on one surface only (e.g. ceiling), no scattering objects, longest/shortest dimension > 3, volume > ~5000 m³.

**Traps:** rms pressure throughout room acoustics, no ½ factors.

**Example:** diffuse field with p = 1 Pa rms: I_inc = 1/(4·411.6) = 6.07×10⁻⁴ W/m² (87.8 dB re 10⁻¹²).

## Equivalent absorption area A and mean absorption coefficient
type: formula
keywords: absorption area, equivalent absorption area, sabins, A = sum S alpha, mean absorption coefficient, alpha bar, open window, persons, objects, air absorption 4mV, m2
source: Lecture 6 §7; Lecture 7 §9.1

**Formula:** $A=\sum_iS_i\alpha_i+\sum_jA_j+4mV$ [m²], $\quad\bar\alpha=A/S$
(plain: A = sum(S.*alpha) + sum(A_objects) + 4*m*V)

**Symbols:** S_i surface areas (m²), α_i their (random-incidence) absorption coefficients (0–1; an open window = 1); A_j absorption area of each person/object (m²); m air attenuation (1/m); S total surface area.

**Typical values:** standing person 0.59 m² at 500 Hz (≈1 m² at 1 kHz); seated student 0.42 m² (Week 7). Concrete α ≈ 0.02; curtain with air gap 0.55 at 500 Hz.

**Rules of thumb:** work in absorption areas, not reverberation times: absorption areas add, T values do not. Power absorbed by the room = I_inc·A = p²A/(4ρc).

**Example:** 12 × 8 × 4 m, floor α 0.05, ceiling 0.6, walls 0.08: S = 352 m², A = 96·0.05 + 96·0.6 + 160·0.08 = 75.2 m², ᾱ = 0.214.

## Sabine reverberation time
type: formula
keywords: reverberation time, Sabine, T60, RT60, 0.16 V/A, 55.3 V/(c A), 60 dB decay, decay rate, efterklangstid
source: Lecture 6 §9; toolkit T10

**Use when:** diffuse field, mean absorption ᾱ < 0.3 (normal rooms).

**Formula:** $T=\dfrac{24\ln10\,V}{cA}=\dfrac{55.3\,V}{cA}\approx0.16\,\dfrac VA$ (V in m³, A in m²)
(plain: T = 55.3*V/(c*A))

**Definition:** T is the time for the energy to fall to 10⁻⁶, a 60 dB drop. Decay rate D = 60/T dB/s; the decay is a straight line in dB.

**Reverse:** A = 0.16V/T.

**Rules of thumb:** double A → half T. Volume up → T up (fewer wall hits per second). Absorption only helps where the sound reaches it; scattering makes it effective.

**Traps:** 0.16 = 55.3/343 needs SI units. Sabine gives T = 0.16V/S ≠ 0 for an anechoic room (ᾱ = 1): wrong at high absorption.

**Example:** 12 × 8 × 4 m (V = 384), A = 75.2 m²: T = 55.3·384/(343·75.2) = 0.82 s. Decay rate 73 dB/s.

**MATLAB:** `T = 55.3*V/(c*A)`

## Eyring reverberation time and when to use it
type: formula
keywords: Eyring, high absorption, Sabine vs Eyring, -ln(1-alpha), mean free path, ray theory, anechoic limit, alpha > 0.3, reverberation time, Eyring shorter
source: Lecture 6 §10.2; toolkit T10

**Formula:** $T_{\rm Eyring}=\dfrac{55.3\,V}{-cS\ln(1-\bar\alpha)}\approx\dfrac{0.16\,V}{-S\ln(1-\bar\alpha)}$
(plain: T = 0.16*V/(-S*log(1-alpha_mean)))

**When:** high absorption, ᾱ > 0.3. For ᾱ < 0.3 Sabine and Eyring agree; Sabine is recommended for normal rooms with mixed absorption.

**Facts:** −ln(1 − ᾱ) = ᾱ + ᾱ²/2 + … > ᾱ, so Eyring is always shorter than Sabine. Eyring gives T = 0 at ᾱ = 1 (correct for an anechoic room).

**With air absorption:** T_Eyring ≈ 0.16V/(4mV − S ln(1 − ᾱ)).

**Example:** V = 80 m³, S = 116 m², ᾱ = 0.45: Sabine 0.16·80/(116·0.45) = 0.245 s; Eyring 0.16·80/(116·0.598) = 0.185 s. (The 12 × 8 × 4 m room with ᾱ = 0.214: Sabine 0.82 s, Eyring 0.73 s.)

**MATLAB:** `T = 55.3*V/(-c*S*log(1 - alpha_mean))`

## How to solve: unknown absorption coefficient of the other surfaces from T
type: recipe
keywords: absorption coefficient of walls, unknown alpha, measured reverberation time, target reverberation time, alpha needed, ceiling absorber known, Sabine inverse, remaining surfaces
source: toolkit T10 block B; MC type (old exams)

**Recognise it by:** "room a × b × h; ceiling has α = X; measured (or target) T = Y s; what α do the walls and floor have (need)?"

**Steps:**
1. V = a·b·h. Areas: floor = ceiling = a·b, walls = 2(a + b)h.
2. A_total = 0.16V/T.
3. Subtract the known surfaces' absorption: A_rest = A_total − S_known·α_known.
4. α_rest = A_rest/S_rest (S_rest = the remaining area only).
5. Round to the nearest option.

**Check:** 0 ≤ α ≤ 1. Two classic wrong answers: forgetting to subtract the known surface, and dividing by the total surface S instead of S_rest.

**Example:** 8 × 5 × 3 m room, ceiling α = 0.6, T = 0.5 s: V = 120 m³, A = 0.16·120/0.5 = 38.4 m², ceiling 40·0.6 = 24 m², rest = 14.4 m² over 40 + 78 = 118 m² → α = 0.12. (Wrong: 38.4/118 = 0.33; 38.4/158 = 0.24.)

**MATLAB:** `alpha_x = (0.16*V/T - S_known*alpha_known)/S_rest`

## Steady-state reverberant level from sound power
type: formula
keywords: reverberant field, steady state, p^2 = 4 W rho c/A, Lp = LW + 10 log(4/A), energy balance, room level, build-up, decay, time constant, double absorption -3 dB
source: Lecture 6 §8

**Energy balance:** $\dfrac{V}{\rho c^2}\dfrac{d(p^2)}{dt}=P_a-\dfrac{p^2A}{4\rho c}$

**Steady state (rms):** $p_s^2=\dfrac{4P_a\rho c}{A}$, $\quad L_p\approx L_W+10\log_{10}\dfrac4A$ (A in m²; the dropped constant is ≈ +0.1 dB)
(plain: p2 = 4*W*rho*c/A; Lp = LW + 10*log10(4/A))

**Build-up / decay:** p²(t) = p_s²(1 − e^{−cAt/4V}) and p_s²e^{−cAt/4V}; time constant 4V/(cA). The build-up reaches −3 dB after t = T·ln2/13.8 ≈ 0.05T.

**Rules of thumb:** the reverberant level does not depend on distance. Doubling A → −3 dB (and T halves).

**Traps:** 10 log, not 20 log, for a change in A (it changes p², a mean square).

**Example:** L_W = 95 dB, V = 500 m³, T = 1.5 s: A = 0.16·500/1.5 = 53.3 m², L_p = 95 + 10 log(4/53.3) = 83.75 dB (83.87 dB with the exact constant). Doubling A to 106.7 m² → 80.7 dB.

**MATLAB:** `Lp = LW + 10*log10(4/A)`

## Direct + reverberant field, room constant and reverberation distance
type: formula
keywords: direct field, reverberant field, room constant R, reverberation distance, critical distance, r_rev, directivity factor Q, Lp = LW + 10 log(Q/4 pi r^2 + 4/R), 0.14 sqrt(A)
source: Lecture 6 §14; Lecture 7 §1

**Formula:** $L_p=L_W+10\log_{10}\left(\dfrac{Q}{4\pi r^2}+\dfrac{4}{R}\right)$, $\quad R=\dfrac{A}{1-\bar\alpha}=\dfrac{S\bar\alpha}{1-\bar\alpha}\approx A$ (reverberant room)
(plain: Lp = LW + 10*log10(Q/(4*pi*r^2) + 4/R))

**Reverberation (critical) distance:** direct = reverberant: $r_{\rm rev}=\sqrt{\dfrac{QA}{16\pi}}\approx0.14\sqrt{QA}$.

**Symbols:** Q directivity factor (1 omnidirectional, 2 on a hard floor/wall, higher for horns); r source–receiver distance.

**Rules of thumb:** r < r_rev: direct field, −6 dB per doubling of distance. r > r_rev: level constant ≈ L_W + 10 log(4/A). In large, fairly absorbing rooms (ᾱ > 0.2, factories) the level keeps falling with distance; the diffuse model fails.

**Traps:** forgetting the 4 in 4/A (−6 dB error); r_rev = √(A/4π) is the forgotten-4 answer.

**Example:** L_W = 90 dB, V = 300 m³, T = 0.8 s → A = 60 m²; Q = 2, r = 3 m: L_p = 90 + 10 log(2/(4π·9) + 4/60) = 79.3 dB (reverberant part alone 78.2 dB). r_rev = √(2·60/16π) = 1.55 m (1.09 m for Q = 1).

**MATLAB:** `Lp = LW + 10*log10(Q/(4*pi*r^2) + 4/R); rrev = sqrt(Q*A/(16*pi))`

## How to solve: SPL at a receiver in a room from the source's L_W
type: recipe
keywords: SPL at receiver, sound power level in room, source position, receiver position, coordinates, reverberation time given, direct and reverberant, room volume
source: toolkit T10 block C; MC type (old exams)

**Recognise it by:** "a source with L_W = X dB at position (x₁,y₁,z₁), receiver at (x₂,y₂,z₂), room V m³ with T s, Q = …: SPL at the receiver?"

**Steps:**
1. A = 0.16V/T (Sabine).
2. r = √((x₂−x₁)² + (y₂−y₁)² + (z₂−z₁)²).
3. Direct term Q/(4πr²); reverberant term 4/A (or 4/R if ᾱ is known and not small).
4. L_p = L_W + 10 log10(direct + reverberant).
5. Compare r with r_rev = √(QA/16π): far beyond it the position barely matters.

**Check:** L_p is below L_W by roughly 10 log(A/4) in the reverberant field.

**Example:** L_W = 85 dB, V = 150 m³, T = 0.6 s, Q = 1, source (1, 2, 1.5), receiver (4, 6, 1.5): A = 40 m², r = 5.0 m, terms 0.0032 + 0.100 → L_p = 85 + 10 log(0.1032) = 75.1 dB. r_rev = 0.89 m, so practically all reverberant.

**MATLAB:** `Lp = LW + 10*log10(Q/(4*pi*r^2) + 4/(0.16*V/T))`

## How to solve: sound power from a reverberation-room measurement
type: recipe
keywords: sound power in reverberation room, LW from Lp and T, reverberation chamber, ISO 3741, minus 14 dB, mean square pressure, measure power without anechoic room
source: Lecture 6 §14.1; toolkit T10 block G

**Recognise it by:** "space-averaged L_p = X dB in a reverberation room of V m³ with T s: what is the source's L_W?"

**Steps:**
1. A = 0.16V/T.
2. W = p²A/(4ρc) with p² = (20 µPa)²·10^(L_p/10).
3. Or in dB: L_W = L̄_p + 10 log10(V/1 m³) − 10 log10(T/1 s) − 14 dB.

**Check:** both routes agree within ~0.1 dB.

**Example:** L̄_p = 82 dB, V = 250 m³, T = 5 s: L_W = 82 + 24.0 − 7.0 − 14 = 85.0 dB. Check: A = 8 m², W = (0.252 Pa)²·8/(4·411.6) = 0.308 mW → 84.9 dB.

**MATLAB:** `LW = Lp + 10*log10(V) - 10*log10(T) - 14`

## How to solve: L_eq of an intermittent source in a reverberant room (+ a second source)
type: recipe
keywords: intermittent source, on off source, Leq in room, time average, reverberant room, uncorrelated sources add, second source from free field level, mean square pressure, duty cycle
source: Week 6 P3; toolkit T10 block D

**Recognise it by:** "a source of P W runs X min on, Y min off in a room of V m³ with T s; find the equivalent level where the reverberant field dominates; then a second continuous source (given as L_p at r in free field) is added".

**Steps:**
1. A = 55.3V/(cT).
2. p_on² = 4Pρc/A.
3. L_eq = 10 log10(p_on²·(t_on/t_cycle)/p₀²) — average p², not dB (on ⅓ of the time → −4.8 dB; ¼ → −6.0 dB).
4. Second source power from its free-field level: W₂ = (p_ff²/ρc)·4πr².
5. Its reverberant p₂² = 4W₂ρc/A (shortcut: p₂² = p_ff²·16πr²/A).
6. Uncorrelated: L_eq,tot = 10 log10((p_on²·duty + p₂²)/p₀²).

**Check:** build-up/decay (fractions of a second) are negligible against minutes.

**Example:** P = 20 mW, V = 400 m³, T = 2.0 s, on 10 of 40 min: A = 32.2 m², p_on² = 1.02 Pa² (94.1 dB), L_eq = 94.1 − 6.0 = 88.0 dB. Second source 65 dB at 2 m free field: W₂ = 0.154 mW, reverberant 72.9 dB; total L_eq = 88.2 dB.

**MATLAB:** `Leq = 10*log10((4*P*rho*c/A*duty + p2_2)/(20e-6)^2)`

## Mean free path, general decay formula and non-diffuse rooms
type: formula
keywords: mean free path, 4V/S, ray tracing, non-diffuse room, absorption on ceiling only, scattering, diffusers, 2-D decay, horizontal decay, long reverberation, ceiling absorber T = 0.16 h/alpha
source: Lecture 6 §10.1, §10.3; Lecture 7 §9.3

**Mean free path:** $l_m=\dfrac{4V}{S}$ (3-D), $\pi S_x/U$ (2-D), $l$ (1-D between two walls).

**General formula:** $T=\dfrac{13.8\,l_m}{-c\ln(1-\bar\alpha)}$ (gives Eyring with l_m = 4V/S).

**All absorption in the ceiling:** $T=\dfrac{0.16V}{A}=\dfrac{0.16\,h}{\alpha}$: depends only on the room height h. α = 0.8: 3 m → 0.6 s, 4 m → 0.8 s, 5 m → 1.0 s.

**Non-diffuse rooms:** with absorption on one surface only and hard, parallel walls, sound travelling horizontally rarely meets the absorber. The measured decay is bent and much longer than Sabine or Eyring predict (book example: Sabine 0.8 s, horizontal decays 4–8 s). Scattering objects (furniture, diffusers) push sound into the absorber and bring T back towards Sabine.

**1-D trap:** for two walls the correct average is (1 − ᾱ) = (1 − α₁)(1 − α₂), not the arithmetic mean.

**Example:** ceiling-only absorber α = 0.9 in a 3.5 m high room: T = 0.16·3.5/0.9 = 0.62 s (real value longer if not diffuse).

## Air absorption in reverberation calculations
type: table
keywords: air absorption, attenuation coefficient m, 4mV, humidity, high frequency, large halls, concert hall, relative humidity, Sabine with air absorption
source: Lecture 6 §11; course text Table 3.4.3

**Formula:** $T_{\rm Sabine}\approx\dfrac{0.16\,V}{S\bar\alpha+4mV}$; the air adds an absorption area 4mV (m²).

| RH (%) at 20 °C | 1 kHz | 2 kHz | 4 kHz | 8 kHz |
|---|---|---|---|---|
| 40 | 0.0011 | 0.0026 | 0.0072 | 0.0237 |
| 50 | 0.0010 | 0.0024 | 0.0061 | 0.0192 |
| 60 | 0.0009 | 0.0023 | 0.0056 | 0.0162 |
| 70 | 0.0009 | 0.0021 | 0.0053 | 0.0143 |
| 80 | 0.0008 | 0.0020 | 0.0051 | 0.0133 |

(m in 1/m.) Humid air absorbs less than dry air (above ~20 % RH). The term grows with V, so it matters in big halls at 2 kHz and above; it is why large halls are less reverberant at high frequency.

**Example:** 15 000 m³ hall at 2 kHz, 50 % RH: 4mV = 4·0.0024·15 000 = 144 m².

## Measuring reverberation time: T20, T30, EDT
type: table
keywords: T20, T30, EDT, early decay time, interrupted noise, impulse method, balloon, decay curve, extrapolate 60 dB, dynamic range, measuring reverberation time, ISO 3382
source: Lecture 6 §12

| Parameter | Fit range | T = |
|---|---|---|
| T60 | −5 to −65 dB | t₋₆₅ − t₋₅ |
| T30 | −5 to −35 dB | 2(t₋₃₅ − t₋₅) |
| T20 | −5 to −25 dB | 3(t₋₂₅ − t₋₅) |
| EDT | 0 to −10 dB | 6(t₋₁₀ − t₀) |

- Every parameter is reported as the time for a 60 dB decay, extrapolated from a straight-line fit (dynamic range is rarely > 50 dB).
- The first 5 dB are skipped because the direct sound makes the start steeper.
- EDT matters most subjectively (perceived reverberance); EDT = T for a perfectly straight decay; they differ in coupled rooms (bent decay).
- Methods: interrupted noise (loudspeaker, average several decays) or impulse (balloon, pistol, clap; poor repeatability). Filter in octave or third-octave bands.

**Example:** −5 dB at 0.10 s, −25 dB at 0.50 s → T20 = 3·0.40 = 1.2 s. −35 dB at 0.85 s → T30 = 2·0.75 = 1.5 s.

## Optimum reverberation times and room design targets
type: table
keywords: optimum reverberation time, design target, lecture room, classroom, concert hall, opera, cinema, theatre, choir, organ, volume per seat, bass ratio
source: Lecture 6 §13; Lecture 7 §9.2

| Use of room | Optimum T (500–1000 Hz, occupied), s |
|---|---|
| Cinema | 0.4–1.0 |
| Rock concert | 0.8–1.1 |
| Lecture | 0.8–1.2 |
| Theatre | 1.0–1.2 |
| Opera | 1.3–1.7 |
| Symphony concert | 1.5–2.2 |
| Choir concert | 1.7–2.5 |
| Organ music | 2.0–3.0 |

- Classrooms 0.6–0.9 s, flat from 100 to 4000 Hz. Speech: keep T flat; music: up to 50 % longer at 125 Hz is fine.
- Optimum T grows with room volume.
- Volume per seat: 3–5 m³ speech/theatre, 8–12 m³ symphony, 10–14 m³ choir/organ. Too much volume per seat → too long T (the audience is most of the absorption).
- Typical: listening room 0.5 s, auditorium 1.1 s, concert hall 2.5 s, church 8 s.

## Image sources, reflection density and echoes
type: concept
keywords: image source, reflection density, echo, 50 ms, 17 m path difference, echo ellipse, flutter echo, concave ceiling, focusing, lateral reflections, early reflections
source: Lecture 6 §15

- A reflection from a large flat wall seems to come from an image source behind the wall. In a rectangular room the images form a grid of image rooms.
- Number of reflections arriving within time t: N(t) = 4π(ct)³/(3V); density dN/dt = 4πc³t²/V. Reflections get dense as t², just as modes get dense as f². That is why late reverberation sounds smooth.
- Echo: a single reflection heard separately if it arrives more than about 50 ms after the direct sound, i.e. a path more than 343·0.05 ≈ 17 m longer.
- Flutter echo: a repeated echo between two parallel hard walls.
- Concave surfaces focus sound (bad); plane or convex reflectors spread it.
- Lateral (side-wall) reflections matter for concert halls; ceiling reflections for speech.

## Room acoustics: classic traps
type: trap
keywords: room acoustics traps, rms vs peak, c/4, Sabine high absorption, odd index centre, degenerate, band edges, Leq average p^2, halve absorption, 10 log vs 20 log, forget the 4 in 4/A
source: Lecture 6 §16; Cheat Sheet §12

- **Room acoustics uses rms pressure.** No ½ factors (unlike Lecture 5's peak formulas).
- **Diffuse incidence = p²/(4ρc)**, a quarter of the plane-wave value p²/ρc.
- **0.16 = 55.3/c** only with V in m³, A in m². Do not mix c = 343 and 344 in one calculation.
- **Odd index → node in the centre.** Only all-even modes are heard in the middle; all modes are maximal in corners.
- **(1,1,1) in a cube is not degenerate** (no distinct permutation).
- **Band edges:** third octave f_c·2^(±1/6), octave f_c·√2^(±1). Not ±10 %.
- **Sabine at high absorption overestimates T**; use Eyring for ᾱ > 0.3.
- **One absorbing surface + no scattering → longer T than predicted.**
- **L_eq of an on/off source:** average p² over time (1/3 on → −4.8 dB), not dB.
- **Halving A:** reverberant level +3 dB (10 log, not 20 log), T doubles.
- **Forgetting the 4 in 4/A** gives a level 6 dB too low; forgetting to subtract the known surface's absorption gives the wrong α.
- **The reverberant level does not depend on distance**; the direct level does.
