# 34840 Reflection, transmission and spherical waves (Lecture 2)

## Incident plus reflected plane wave: pressure and velocity
type: formula
keywords: incident wave, reflected wave, standing wave, superposition, pressure and particle velocity, minus sign, reflected velocity, P_i, P_r, normal incidence, tube field
source: Lecture 2 §1, §4

**Use when:** plane wave at normal incidence on a surface at x = 0, incident from x < 0 (a point d in front of the surface is x = −d).

**Formula:** $P(x) = P_i e^{-jkx} + P_r e^{+jkx},\qquad U(x) = \dfrac{P_i e^{-jkx} - P_r e^{+jkx}}{\rho c}$, with $P_r = R\,P_i$
(plain: P = Pi*exp(-1j*k*x) + R*Pi*exp(1j*k*x); U = (Pi*exp(-1j*k*x) - R*Pi*exp(1j*k*x))/(rho*c))

**Symbols:** P_i, P_r complex peak amplitudes at x = 0; R = P_r/P_i the pressure reflection coefficient (complex, |R| ≤ 1 for a passive surface).

**Traps:** the reflected wave's velocity has a **minus sign** because velocity is a vector and the wave travels towards −x. Forgetting it gives the wrong velocity and wrong intensity.

## Reflection coefficient and absorption coefficient from impedance
type: formula
keywords: reflection coefficient, R, surface impedance, specific impedance, absorption coefficient, alpha, 1 - |R|^2, matched impedance, ideal absorber, Z = rho c, normal incidence
source: Lecture 2 §4; Cheat Sheet §1

**Use when:** a surface with known specific impedance Z (Pa·s/m) at normal incidence, wave in air.

**Formula:** $R = \dfrac{Z - \rho c}{Z + \rho c},\qquad \alpha = 1 - |R|^2$; inverse with a real R of known sign: $R = \pm\sqrt{1-\alpha}$
(plain: R = (Z - rho*c)/(Z + rho*c); alpha = 1 - abs(R)^2)

**Rules of thumb:** Z = ρc → R = 0, α = 1 (ideal absorber: impedance matched to the medium). Z → ∞ (rigid) → R = +1. Z → 0 (pressure release) → R = −1.

**Traps:** α fixes only |R|; the sign (or phase) of R must be given or argued. The ideal absorber matches the ρc of the medium the wave travels in (e.g. another planet's atmosphere: Z = ρ·c of that gas), not static pressure.

**Example:** Z = 3ρc → R = (3−1)/(3+1) = 0.5, α = 0.75.

## Rigid and pressure-release terminations
type: concept
keywords: rigid wall, hard wall, pressure release, soft boundary, open tube end, R = +1, R = -1, in phase reflection, antiphase reflection, pressure maximum at wall, bubbles in water, sign of reflection
source: Lecture 2 §2, §4; MC types 2022 Q1

- Rigid termination (U = 0 at the wall): R = +1, reflection in phase, pressure maximum (antinode) and velocity node at the wall: P = 2P_i cos(kx).
- Pressure-release termination (P = 0 at the end): R = −1, reflection in antiphase, pressure node and velocity maximum at the end: P = −2jP_i sin(kx). An ideal open tube end behaves like this.
- Going from a LOW to a HIGH impedance (air onto water, air onto a wall) → R > 0, close to +1.
- Going from a HIGH to a LOW impedance (water onto air, water onto a region full of air bubbles) → R < 0, close to −1: an antiphase, pressure-release reflection.
- Swapping the incident side flips the sign: R₂₁ = −R₁₂.
- In a perfect standing wave, pressure and velocity nodes are λ/4 apart and p and u are 90° apart in time.

## Standing-wave envelope and standing-wave ratio
type: formula
keywords: standing wave ratio, SWR, s, maximum pressure, minimum pressure, envelope, |R| from SWR, partial reflection, p max p min, standing wave pattern
source: Lecture 2 §4; Cheat Sheet §1

**Use when:** partial reflection, |R| < 1; maxima and minima of |P| along the tube.

**Formula:** $|P|_{max} = |P_i|(1 + |R|),\quad |P|_{min} = |P_i|(1 - |R|),\quad s = \dfrac{1+|R|}{1-|R|},\quad |R| = \dfrac{s-1}{s+1}$
(plain: s = (1+|R|)/(1-|R|); |R| = (s-1)/(s+1))

**Rules of thumb:** R = 0 → s = 1 (no modulation). |R| = 1 → s → ∞ (true nodes). From levels: s = 10^{(L_max − L_min)/20}. Maximum-to-minimum spacing is λ/4.

**Traps:** s alone does not give the phase of R; the position of the extrema does. R > 0 puts a pressure maximum at the surface; R < 0 a minimum.

**Example:** |R| = 0.5 → s = 3 (9.5 dB between max and min).

## How to solve: pressure, velocity and intensity in front of an absorber
type: recipe
keywords: absorber, porous absorber, pressure in front of surface, distance in front, known alpha, positive reflection coefficient, standing wave pressure amplitude, plane wave normal incidence, net intensity
source: Cheat Sheet §1; toolkit T01

**Recognise it by:** "plane wave with amplitude P_i at frequency f hits an absorber with α (R real and positive); find the pressure amplitude d m in front".

**Steps:**
1. R = +√(1 − α) (sign as given); or R = (Z − ρc)/(Z + ρc) if Z is given.
2. k = 2πf/c; field point x = −d.
3. P = P_i e^{−jkx} + R P_i e^{jkx}; |P| is the amplitude.
4. U = (P_i e^{−jkx} − R P_i e^{jkx})/(ρc) if velocity is asked.
5. Net intensity I = ½Re{P U*} = |P_i|²(1 − |R|²)/(2ρc): the same at every x.
6. For an SPL: L_p = 20 log10(|P|/√2 / 20 µPa).

**Check:** |P| lies between |P_i|(1−|R|) and |P_i|(1+|R|). With α ≈ 1 the answer is ≈ |P_i| (pure travelling wave). P_i may be complex; keep it complex.

**Example:** f = 500 Hz, P_i = 1 Pa, α = 0.75 (R = +0.5), d = 0.3 m: k = 9.159, |P| = |e^{j2.748} + 0.5e^{−j2.748}| = 1.40 Pa (93.9 dB), |U| = 1.79 mm/s, I = 1·(1 − 0.25)/(2·411.6) = 0.911 mW/m².

**MATLAB:** `x=-d; P = Pi*exp(-1j*k*x) + R*Pi*exp(1j*k*x)`

## Reflection and transmission between two media (normal incidence)
type: formula
keywords: two media, interface, transmission coefficient, pressure transmission, T_p, R12, impedance mismatch, boundary conditions, pressure continuity, velocity continuity, air water, attenuation factor
source: Lecture 2 §4; Week 2 P3

**Use when:** plane wave at normal incidence from medium 1 (Z₁ = ρ₁c₁) into medium 2 (Z₂ = ρ₂c₂).

**Boundary conditions:** pressure continuous P_i + P_r = P_t; normal velocity continuous (P_i − P_r)/Z₁ = P_t/Z₂.

**Formula:** $R_{12} = \dfrac{Z_2 - Z_1}{Z_2 + Z_1},\qquad T_p = \dfrac{P_t}{P_i} = 1 + R_{12} = \dfrac{2Z_2}{Z_1 + Z_2}$
(plain: R12 = (Z2-Z1)/(Z2+Z1); Tp = 2*Z2/(Z1+Z2))

**Symbols:** the "pressure attenuation factor" on the Week 2 sheet is the inverse, P_i/P_t = 1/T_p.

**Rules of thumb:** Z₂ ≫ Z₁ → T_p ≈ 2 (pressure doubles at the surface). Z₂ ≪ Z₁ → T_p ≈ 0.

**Traps:** a transmitted pressure near 2P_i does NOT mean more power gets through (see the intensity transmission card).

**Example:** Z₂ = 10·Z₁ → R₁₂ = 9/11 = 0.818, T_p = 20/11 = 1.818. Reverse direction: R₂₁ = −0.818, T_p = 0.182.

## Intensity (power) transmission coefficient between two media
type: formula
keywords: intensity transmission, power transmission, tau, transmission coefficient, 4 Z1 Z2, transmission loss air water, 29.5 dB, symmetric, energy conservation, |R|^2 + tau = 1
source: Lecture 2 §4; Week 4 P3

**Use when:** how much power crosses a plane interface between two lossless fluids at normal incidence.

**Formula:** $\tau = \dfrac{I_t}{I_i} = \dfrac{Z_1}{Z_2}|T_p|^2 = \dfrac{4Z_1Z_2}{(Z_1+Z_2)^2} = 1 - |R|^2$; attenuation in dB = −10 log10 τ
(plain: tau = 4*Z1*Z2/(Z1+Z2)^2; dB = -10*log10(tau))

**Rules of thumb:** τ is the same in both directions (symmetric in Z₁, Z₂). Matched impedances → τ = 1.

**Traps:** squaring T_p alone is wrong: the two sides have different ρc, so I = p²/(ρc) differs. Use 10 log for τ (power ratio), not 20 log.

**Example:** Z₂ = 10·Z₁ → τ = 40/121 = 0.331 → 4.8 dB less intensity transmitted, in either direction.

## Air and water interface: the numbers
type: table
keywords: air water, water to air, air to water, underwater sound, 1.48e6, reflection 0.9994, transmission 29.5 dB, pressure doubles, 1793, impedance mismatch
source: Week 2 P3; Week 4 P3; Lecture 2 §4

| Quantity (normal incidence, ρc_air = 411.6, ρc_water = 1.48×10⁶ Pa·s/m) | Air → water | Water → air |
|---|---|---|
| R | +0.99944 | −0.99944 |
| T_p = P_t/P_i | 1.9994 (≈2) | 5.56×10⁻⁴ |
| P_i/P_t (sheet's "pressure attenuation factor") | 0.50 | ≈1800 (1793 with ρ = 1.204) |
| 20 log10(P_i/P_t) | −6.0 dB | 65.1 dB |
| τ = I_t/I_i | 1.11×10⁻³ | 1.11×10⁻³ |
| −10 log10 τ | 29.5 dB | 29.5 dB |

**Meaning:** only ≈0.11 % of the power crosses in either direction; the rest is reflected (not absorbed). The pressure in the water nearly doubles, but water's huge impedance makes the particle velocity tiny, so little power is carried. The middle ear's area ratio and lever (≈25 dB) compensate this mismatch for the ear.

## Outgoing spherical wave: 1/r law
type: formula
keywords: spherical wave, monopole, point source, free field, 1/r, inverse distance law, 6 dB per doubling of distance, e^{-jkr}/r, spherical spreading, distance law
source: Lecture 2 §5

**Use when:** small omnidirectional source in a free field (no reflections), outside the source.

**Formula:** $P(r) = \dfrac{A e^{-jkr}}{r} = P(r_0)\dfrac{r_0}{r}e^{-jk(r-r_0)}$, so $|P(r)| = |P(r_0)|\dfrac{r_0}{r}$ and $L_p(r) = L_p(r_0) - 20\log_{10}(r/r_0)$
(plain: |P(r)| = |P(r0)|*r0/r; Lp(r) = Lp(r0) - 20*log10(r/r0))

**Rules of thumb:** −6.02 dB per doubling of distance, −20 dB per ×10. Distance gives both spreading (1/r) and phase delay (e^{−jkr}).

**Traps:** the 1/r law holds for pressure at every distance, also in the near field. It is the particle velocity that deviates near the source.

**Example:** 80 dB at 2 m → at 8 m: 80 − 20 log10(4) = 68.0 dB.

## How to solve: distance or level from the free-field 1/r law
type: recipe
keywords: distance from level, free field level at distance, inverse square law, how far, SPL at another distance, spherical spreading problem, find r
source: Week 4 MC2; toolkit T20 block D

**Recognise it by:** "L₁ at r₁ in a free field; at what distance is the level L?" or "what is the level at r₂?"

**Steps:**
1. Level at r₂: L₂ = L₁ − 20 log10(r₂/r₁).
2. Distance for a level L: r = r₁·10^{(L₁ − L)/20}.
3. Higher level than at r₁ → closer than r₁.

**Check:** assumes no reflections, no air absorption and a point source (far enough from it).

**Example:** 72 dB at 1 m. Where is it 66 dB? r = 10^{6/20} = 2.0 m. Where 78 dB? r = 10^{−6/20} = 0.50 m. Where 52 dB? r = 10 m.

## Spherical wave: particle velocity and the near field
type: formula
keywords: near field, particle velocity spherical, 1 + 1/(jkr), kr, spherical wave impedance, specific acoustic impedance, Z_s, monopole velocity, velocity amplitude near source, far field
source: Lecture 2 §6; Week 2 P4

**Use when:** particle velocity of an outgoing spherical wave, especially for kr ≲ 3.

**Formula:** $U_r = \dfrac{P}{\rho c}\left(1 + \dfrac{1}{jkr}\right),\quad |U_r| = \dfrac{|P|}{\rho c}\sqrt{1 + \dfrac{1}{(kr)^2}},\quad Z_s = \dfrac{P}{U_r} = \dfrac{\rho c}{1 + 1/(jkr)}$
(plain: U = P/(rho*c)*(1 + 1/(1j*k*r)); absU = absP/(rho*c)*sqrt(1 + 1/(k*r)^2))

**Rules of thumb:** kr ≫ 1 (far field): U ≈ P/ρc, like a plane wave. kr ≪ 1 (near field): U ≈ P/(jωρr) ∝ 1/r², much larger than P/ρc.

**Traps:** using the plane-wave relation U = P/ρc near the source underestimates the velocity. P/U_r is a specific impedance (Pa·s/m), not an acoustic impedance (Pa·s/m³).

**Example:** see the near-source recipe card: kr = 0.366 → |U| = 2.9 × the plane-wave value.

## Phase between pressure and particle velocity near a source
type: formula
keywords: phase angle, p leads u, arctan(1/kr), phase of impedance, near field phase, 45 degrees at kr = 1, 30 degrees, 90 degrees near field, far field in phase, monopole phase
source: Lecture 2 §6; MC types 2023 Q2, 2024 Q1

**Use when:** "phase difference between pressure and particle velocity at distance r from a monopole".

**Formula:** $\arg Z_s = \arg(P/U_r) = \arctan\!\left(\dfrac{1}{kr}\right)$; pressure **leads** velocity by this angle (e^{jωt} convention)
(plain: phi = atan(1/(k*r)), k = 2*pi*f/c)

**Rules of thumb:** kr = 1 → 45°; kr = √3 = 1.73 → 30°; kr = 1/√3 = 0.577 → 60°; kr → 0 → 90°; kr → ∞ → 0°.

**Traps:** arctan(kr) is the complement (the 60° distractor when the answer is 30°). Near field → 90°, never 180°.

**Example:** f = 150 Hz, r = 0.364 m → kr = 2π·150·0.364/343 = 1.00 → 45°.

## Table: near-field factors versus kr
type: table
keywords: kr table, near field factor, velocity excess, phase angle table, sqrt(1+1/(kr)^2), near field dB, far field limit
source: Lecture 2 §6 (computed)

| kr | phase p leads u (°) | ‖U‖/(‖P‖/ρc) | velocity excess (dB) |
|---|---|---|---|
| 0.1 | 84.3 | 10.05 | 20.0 |
| 0.3 | 73.3 | 3.48 | 10.8 |
| 0.5 | 63.4 | 2.24 | 7.0 |
| 1 | 45.0 | 1.41 | 3.0 |
| 1.73 | 30.0 | 1.155 | 1.25 |
| 3 | 18.4 | 1.054 | 0.46 |
| 10 | 5.7 | 1.005 | 0.04 |

kr = 2πf·r/c = 2πr/λ. At r = λ/(2π) (kr = 1) the near-field and far-field velocity terms are equal in size.

## How to solve: pressure, velocity and phase near a small source
type: recipe
keywords: small source near field problem, pressure at 10 cm, particle velocity near source, phase of p/u, spherical wave problem, omnidirectional source, scale from 1 m
source: Week 2 P4; toolkit T06/T20

**Recognise it by:** "small omnidirectional source, pressure amplitude X at 1 m, free field; find pressure, particle velocity and the phase of p/u at a closer distance".

**Steps:**
1. Pressure scales as 1/r: |P(r)| = |P(r₀)|·r₀/r.
2. k = 2πf/c; compute kr at the new distance.
3. |U| = (|P|/ρc)·√(1 + 1/(kr)²).
4. Phase of P/U = arctan(1/kr) (pressure leads), in rad and degrees.
5. Compare with the plane-wave value |P|/ρc to explain the difference.

**Check:** kr < 1 → velocity clearly above |P|/ρc and phase above 45°.

**Example:** 100 Hz, 0.2 Pa at 1 m, r = 0.2 m: |P| = 1.0 Pa, kr = 0.366, |U| = (1/411.6)·√(1 + 7.45) = 7.06 mm/s (plane-wave value 2.43 mm/s), phase = arctan(2.73) = 1.22 rad = 69.9°.

**MATLAB:** `kr = 2*pi*f*r/c; U = P/(rho*c)*abs(1 + 1/(1j*kr)); phi = atand(1/kr)`

## Near field versus far field of a monopole (MC facts)
type: concept
keywords: near field, far field, monopole, close to source, particle velocity decays faster, 1/r^2, pressure 1/r, plane wave like, intensity near field, reactive, phase
source: Lecture 2 §6; Lecture 4 §5; MC types 2023 Q2

- Pressure of a monopole falls as 1/r at every distance.
- Particle velocity falls FASTER than 1/r near the source: the 1/(jkr) term gives u ∝ 1/r² for kr ≪ 1.
- Halving the distance in the near field: pressure +6 dB, particle velocity +12 dB.
- Close to the source p and u approach 90° (quadrature), not 180°. Far away (kr ≫ 1) they are in phase and the field looks like a plane wave.
- The extra near-field velocity is in quadrature with p, so it carries no net power: active intensity is still |P|²/(2ρc) at any r.
- Whether a point is "near" depends on kr, i.e. on frequency: the same 0.5 m is near field at 50 Hz and far field at 2 kHz.

## Traps in reflection and spherical waves
type: trap
keywords: reflection traps, transmission traps, spherical wave traps, bubbles in phase, pressure doubling power, 20 log tau, arctan kr, near field 180 degrees, distractor
source: MC Bank L2 and 2022–2024 types; Lecture 2

- **Bubbles in water** (high → low impedance) give R < 0 (antiphase). "Reflection in phase" is the reflex distractor.
- **Pressure doubles into water but power does not:** τ ≈ 0.0011 (−29.5 dB) both ways. "+6 dB, amplified" is a distractor.
- **20 log on τ** gives −59 dB: wrong, τ is a power ratio.
- **Ideal absorber:** Z = ρc of the medium; static pressure is irrelevant data.
- **Phase p vs u near a monopole** is arctan(1/kr); arctan(kr) is the complementary distractor.
- **Near-field velocity** decays faster than 1/r (not slower); pressure still 1/r.
- **Near field ≠ plane wave:** "similar to a plane wave" describes the far field.
- **First pressure node** in front of a rigid wall is at λ/4; at a pressure-release end it is at the surface.
- **SWR uses 20 log:** s = 10^{ΔL/20}.
