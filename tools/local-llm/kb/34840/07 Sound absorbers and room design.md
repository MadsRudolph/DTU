# Lecture 7 — Sound absorbers, measuring absorption, and room acoustic design

## What happens at a surface: absorbed, scattered, specular; reflected level
type: formula
keywords: absorption coefficient, reflected level, reflected energy 1 - alpha, scattering coefficient, specular reflection, diffuse reflection, absorbed energy, transmitted, L_refl
source: Lecture 7 §2

**Split of incident energy:** absorbed (incl. transmitted) α; reflected and scattered (1 − α)δ; reflected specularly (1 − α)(1 − δ). δ = scattering coefficient.

**Reflected level (α the same at every angle):** $L_{\rm refl}=L_{\rm inc}+10\log_{10}(1-\alpha)$
(plain: Lrefl = Linc + 10*log10(1-alpha))

**Rules of thumb:** α = 0.5 → −3 dB, 0.9 → −10 dB, 0.99 → −20 dB. Near α = 1 every extra "9" buys 10 dB.

**Three basic treatments:** absorption (weaker reflection), reflection (one strong specular spike), diffusion (many small reflections spread in time and angle). Concert halls: reflection + diffusion. Studios, home theatres: absorption + diffusion. Factories, gyms, pools: absorption.

**Example:** incident 85 dB on α = 0.3, 0.8, 0.95: reflected 83.5, 78.0, 72.0 dB.

**MATLAB:** `Lrefl = Linc + 10*log10(1 - alpha)`

## The three absorber types at a glance
type: concept
keywords: porous absorber, membrane absorber, panel absorber, resonator absorber, Helmholtz, perforated panel, which absorber for low frequency, which absorber for high frequency, narrow band
source: Lecture 7 §3, §12

| Type | Mechanism | Works at | Key formula |
|---|---|---|---|
| Porous (wool, foam, curtain, carpet) | viscous + thermal losses in pores | mid–high f; low limit set by thickness/gap | d ≈ λ/4 → f ≈ c/(4d) |
| Membrane / panel (plywood, gypsum, glass, wood floor) | panel mass on cavity air spring | low f, narrow, < 500 Hz | f_r ≈ 60/√(mL) |
| Helmholtz resonator | air plug in a neck on cavity spring | very narrow band | f₀ = (c/2π)√(s/(V(l+δ))) |
| Perforated panel | many Helmholtz resonators sharing a cavity | wider than single resonator, mid f | f₀ = (c/2π)√(P/(L(l+δ))) |

- Summary rule: porous for high frequencies, membranes for low frequencies, resonators for troublesome narrow frequency bands.
- Window glass and parquet on studs are membrane absorbers: they absorb most at 125 Hz. Carpets and curtains absorb most at high frequency.
- A balanced T(f) needs a mix of types that cover each other's gaps.
- Closed-cell foam absorbs poorly: air cannot enter it.

## Porous absorber: the λ/4 rule
type: formula
keywords: porous absorber, quarter wavelength, lambda/4, distance from wall, air gap, thickness, curtain in front of wall, velocity maximum, absorption dip lambda/2, mineral wool, glass wool
source: Lecture 7 §4.1

**Use when:** a porous layer (or thin cloth) of thickness / distance d from a rigid wall.

**Formula:** works well above $f_{\min}\approx\dfrac{c}{4d}$ (d = λ/4)
(plain: f = c/(4*d))

**Why:** in front of a rigid wall the particle velocity is zero at the wall and maximum λ/4 out. A porous material absorbs only where the air moves.

**Normal incidence, thin cloth at d:** peak at λ/4 (c/4d), dip at λ/2 (c/2d, cloth at a velocity node), peak again at 3λ/4 (3c/4d). In a diffuse field the dip is much shallower, and the absorber is already good (α > 0.8) once d > λ/8.

**Air gap:** material right at the wall (high pressure, zero velocity) does little, so an air gap behind the layer gives low-frequency absorption for free (curtains in front of windows, suspended ceilings 0.2–1 m below the deck).

**Traps:** d is measured from the wall, not from the front of the absorber. c/(2d) is the worst frequency for a thin cloth, not the best.

**Example:** cloth 5 cm from the wall: first peak 343/0.2 = 1715 Hz, dip 3430 Hz, next peak 5145 Hz; diffuse-field good from c/(8d) = 858 Hz.

**MATLAB:** `f_quarter = c/(4*d); f_dip = c/(2*d)`

## Porous absorbers: what changes the absorption
type: concept
keywords: flow resistivity, density of mineral wool, thickness effect, air gap effect, porosity, open-cell foam, paint on ceiling tiles, surface finish, mounting, optimum flow resistivity
source: Lecture 7 §4, §4.2

- Physical parameters: thickness, density, flow resistivity σ (Pa·s/m², how hard it is to blow air through), porosity. Acoustic description: characteristic impedance Z_c and complex wavenumber k_t.
- Thicker layer → absorption extends to lower frequencies.
- Larger air gap behind the same layer → more low-frequency absorption.
- Denser material (higher σ) → somewhat more absorption, up to a point: flow resistivity has an optimum. Too low: air passes with little friction. Too high: the surface reflects before the wave gets in.
- Repainting mineral-wool ceiling tiles closes the pores and destroys the absorption.
- Mechanism: viscous friction in the boundary layers in the pores turns the air's kinetic energy into heat, plus thermal exchange with the fibres.
- Examples: carpets, curtains, aerated plasters, glass wool, stone wool, open-cell foam.

## Membrane (panel) absorber resonance
type: formula
keywords: membrane absorber, panel absorber, plate resonator, mass-spring resonance, mass per unit area, cavity depth, air spring, low frequency absorber, 60/sqrt(mL), plywood panel, gypsum board
source: Lecture 7 §5; Week 7 P2.1; toolkit T11 block A

**Use when:** a non-porous panel of mass per unit area m at distance L from a hard wall, cavity closed at the sides, panel limp (stiffness neglected).

**Formula:** $f_r=\dfrac1{2\pi}\sqrt{\dfrac{\rho c^2}{mL}}\approx\dfrac{60}{\sqrt{mL}}$ Hz, ρc² = 1.41×10⁵ Pa
(plain: f = 1/(2*pi)*sqrt(rho*c^2/(m*L)))

**Reverse:** $L=\dfrac{\rho c^2}{m(2\pi f_r)^2}$, $\quad m=\dfrac{\rho c^2}{L(2\pi f_r)^2}$.

**Symbols:** m = panel density × thickness (kg/m²); L cavity depth (m). The cavity's stiffness per unit area is ρc²/L.

**Rules of thumb:** heavier panel or deeper cavity → lower f_r. Doubling L → f_r ÷ √2. Works below ~500 Hz, narrow band.

**Traps:** m is mass per area, not the material density. Stiff small panels add a bending term and raise f_r.

**Example:** 8 kg/m² panel, L = 60 mm: f_r = (1/2π)√(1.41×10⁵/(8·0.06)) = 86.3 Hz (rule of thumb 86.6 Hz). 12 mm plywood at 600 kg/m³ (m = 7.2 kg/m²), L = 80 mm: 78.8 Hz.

**MATLAB:** `fr = 1/(2*pi)*sqrt(rho*c^2/(m*L))`

## How to solve: design a membrane absorber for a target frequency
type: recipe
keywords: membrane absorber design, cavity depth for target frequency, panel mass needed, low frequency absorber design, reverse membrane formula, bass trap
source: toolkit T11 block A; MC type (old exams)

**Recognise it by:** "a membrane absorber should resonate at f Hz with a panel of m kg/m²: how deep must the cavity be?" (or "what panel mass for depth L?").

**Steps:**
1. If given density ρ_p and thickness h: m = ρ_p·h (kg/m²).
2. ω = 2πf.
3. Depth: L = ρc²/(m ω²). Mass: m = ρc²/(L ω²).
4. Convert to cm/mm and pick the nearest option.

**Check:** plug back into f_r = (1/2π)√(ρc²/(mL)). Plausible depths are a few cm to ~30 cm.

**Example:** target 100 Hz, m = 10 kg/m²: L = 1.41×10⁵/(10·(628.3)²) = 0.036 m = 3.6 cm. For L = 0.1 m at 80 Hz: m = 1.41×10⁵/(0.1·502.7²) = 5.6 kg/m².

**MATLAB:** `L = rho*c^2/(m*(2*pi*f)^2)`

## Membrane absorbers: effect of porous fill and panel stiffness
type: concept
keywords: porous material in cavity, damping, maximum absorption, peak shift, panel stiffness, bending stiffness, window as absorber, wooden floor, Kolding theatre, dark sound
source: Lecture 7 §5

- Porous material (glass wool) in the cavity raises the maximum absorption α_max (more damping) and shifts the peak, usually downwards.
- A deeper cavity gives a lower peak frequency (slide graph: 9, 50, 80 mm).
- The limp-panel formula ignores bending stiffness. A stiff panel a × b with bending stiffness Eh³/(12(1−ν²)) adds a term under the square root that raises f_r. With an infinitely deep cavity only the stiffness term remains (a single-pane window).
- Where they occur: wooden floors on joists, gypsum or wood panel walls, windows. They keep concrete-and-masonry rooms from sounding "dark and blurred" at low frequencies.

## Helmholtz resonator absorber
type: formula
keywords: Helmholtz resonator, neck, cavity volume, end correction, effective length, bottle, resonance frequency, narrow band absorber, l + 0.8 d, bass control
source: Lecture 7 §6.1; Lecture 4; toolkit T11 block B

**Formula:** $f_0=\dfrac c{2\pi}\sqrt{\dfrac{s}{V(l+\delta)}}$, $\quad s=\dfrac{\pi d^2}{4}$, $\quad\delta\approx0.8\,d$
(plain: f0 = c/(2*pi)*sqrt(s/(V*(l+0.8*d))))

**Reverse (volume):** $V=\dfrac{s}{l+\delta}\left(\dfrac{c}{2\pi f_0}\right)^2$

**Symbols:** s neck area (m²), d neck diameter, l physical neck length, δ end correction (air just outside the neck ends also moves), V cavity volume (m³).

**Physics:** air plug in the neck = mass ρs(l+δ); cavity = spring with stiffness ρc²s²/V.

**Traps:** δ uses the diameter, not the radius, and is added once. If the problem gives the effective length, or says "no end correction", do not add δ. Absorbs in a very narrow band; usually only f₀ is predicted.

**Example:** neck d = 4 cm, l = 5 cm, V = 5 L: s = 1.257×10⁻³ m², l + δ = 0.082 m, f₀ = 54.6·√(1.257×10⁻³/(0.005·0.082)) = 95.6 Hz (122 Hz without end correction). Reverse: d = 6 cm, l = 3 cm, target 120 Hz → V = 7.5 L.

**MATLAB:** `f0 = c/(2*pi)*sqrt(s/(V*(l + 0.8*d)))`

## Perforated panel absorber
type: formula
keywords: perforated panel, perforation ratio, open area, hole spacing, slotted panel, perforated gypsum, cavity depth, panel thickness, Helmholtz array, P = pi d^2/(4 a^2)
source: Lecture 7 §6.2; Week 7 P2.2; toolkit T11 block C

**Formula:** $f_0=\dfrac c{2\pi}\sqrt{\dfrac{P}{L(l+\delta)}}$, $\quad P=\dfrac{\text{open area}}{\text{total area}}=\dfrac{\pi d^2}{4a^2}$ (round holes d on a square grid a), δ ≈ 0.8d
(plain: f0 = c/(2*pi)*sqrt(P/(L*(l+0.8*d))))

**Symbols:** L cavity depth behind the panel; l panel thickness (the neck); P a fraction (0.07), not a percentage.

**Why:** each hole plus its share a²L of the cavity is one Helmholtz resonator: s/V = πd²/4/(a²L) = P/L.

**Properties:** wider bandwidth than single resonators; damping tuned with a thin mineral-wool layer or fleece in the cavity. Equivalent mass per area ρ(l+δ)/P, much lighter than the solid panel, so f₀ is much higher than the same panel's membrane resonance.

**Traps:** swapping L and l; using P in %; forgetting δ.

**Example:** 6 mm holes on a 20 mm grid in a 12 mm panel, cavity 60 mm: P = π·0.006²/(4·0.02²) = 0.0707, l + δ = 0.0168 m, f₀ = 54.6·√(0.0707/(0.06·0.0168)) = 457 Hz (541 Hz without δ).

**MATLAB:** `P = pi*d^2/(4*a^2); f0 = c/(2*pi)*sqrt(P/(L*(l + 0.8*d)))`

## Other resonant absorbers: micro-perforated, variable, case examples
type: concept
keywords: micro-perforated panel, MPP, transparent absorber, foil absorber, variable absorber, perforated bricks, resonance absorber under tables, Christiansborg, Black Diamond, DR Studio 1 resonators
source: Lecture 7 §6.2–6.5

- Micro-perforated panels: sub-millimetre holes whose own viscous losses give all the damping needed, no porous fill. Can be transparent (glass, foil) and washable; α ≈ 0.8–0.9 above 400 Hz for a double/single foil system.
- Perforated panels with high open area and deep cavity act like a porous absorber shielded by the panel (less high-frequency absorption).
- Perforated bricks with mineral wool behind: a resonance peak (α ≈ 1.1 at ~315 Hz) plus high-frequency peaks; used to stop echoes from a rear wall.
- Helmholtz resonators in a concert-studio ceiling give low-frequency (bass) control (~60–100 Hz).
- Variable absorbers: hinged panels with a reflective and an absorptive side give one room several reverberation times (speech vs music).
- When walls and ceiling are protected (historic rooms), put a resonance absorber where nobody looks, e.g. under tables.

## Absorption coefficient from surface impedance: normal and oblique incidence
type: formula
keywords: surface impedance, reflection factor, absorption coefficient from impedance, normal incidence, oblique incidence, locally reacting, normalised impedance zeta, rho c, Z_n, R = (Z - rho c)/(Z + rho c)
source: Lecture 7 §7; toolkit T11 blocks E–F

**Formula (normal):** $R(0)=\dfrac{Z_n-\rho c}{Z_n+\rho c}$, $\quad\alpha_n=1-|R|^2=\dfrac{4r}{(r+1)^2+x^2}$ with $\zeta=Z_n/\rho c=r+jx$
**Oblique, angle θ (locally reacting):** $R(\theta)=\dfrac{Z_n\cos\theta-\rho c}{Z_n\cos\theta+\rho c}$, α(θ) = 1 − |R(θ)|²
(plain: R = (Z - rho*c)/(Z + rho*c); alpha = 1 - abs(R)^2)

**Special cases:** Z_n = ρc → R = 0, α = 1 (perfect match). |Z_n| → ∞ (rigid) or → 0 (very soft) → α → 0. Grazing incidence θ → 90°: R → −1, α → 0.

**Traps:** α = 1 − |R|², not 1 − |R|. A real Z equal to 2ρc and to 0.5ρc give the same α_n (0.89).

**Example:** Z_n = 800 + j400 Pa·s/m (ρc = 411.6): ζ = 1.944 + j0.972, R = 0.387 + j0.202, α_n = 0.809. At θ = 60°: α = 0.943.

**MATLAB:** `R = (Z*cosd(th) - rho*c)/(Z*cosd(th) + rho*c); a = 1 - abs(R)^2`

## Random-incidence (diffuse) absorption coefficient: Paris formula
type: formula
keywords: random incidence absorption, diffuse field absorption coefficient, Paris formula, statistical absorption coefficient, alpha_r, normalise by rho c, sin 2 theta, locally reacting, maximum 0.95
source: Lecture 7 §7; toolkit T11 block E

**Integral:** $\alpha_r=\displaystyle\int_0^{\pi/2}\alpha(\theta)\sin2\theta\,d\theta$ (weights: cos θ projected area × sin θ solid angle)

**Closed form** with ζ = Z_n/ρc = r + jx:
$\alpha_r=\dfrac{8r}{r^2+x^2}\left[1-\dfrac{r}{r^2+x^2}\ln\big((r+1)^2+x^2\big)+\dfrac{r^2-x^2}{x(r^2+x^2)}\tan^{-1}\dfrac{x}{r+1}\right]$
(plain: ar = 8*r/(r^2+x^2)*(1 - r/(r^2+x^2)*log((r+1)^2+x^2) + (r^2-x^2)/(x*(r^2+x^2))*atan(x/(r+1))))

**Facts:** for a locally reacting surface α_r never reaches 1; its maximum is ≈ 0.95 (near ζ ≈ 1.6, real). α_n and α_r differ, in either direction.

**Traps:** normalise by ρc first. Putting r = 800, x = 400 (not normalised) into the formula gives 0.008 instead of 0.874. The closed form divides by x: for purely real ζ use the integral.

**Example:** Z_n = 800 + j400 → ζ = 1.944 + j0.972 → α_r = 0.874 (integral gives the same), while α_n = 0.809. Real ζ = 2: α_n = 0.889, α_r = 0.939.

**MATLAB:** `ar = integral(@(t) (1-abs((zeta*cos(t)-1)./(zeta*cos(t)+1)).^2).*sin(2*t), 0, pi/2)`

## How to solve: which surface impedance absorbs most / least
type: recipe
keywords: which impedance absorbs least, which impedance absorbs most, compare impedances, matched impedance, rho c match, absorption coefficient comparison, multiple choice impedance
source: toolkit T11 block F; MC type (old exams)

**Recognise it by:** a list of surface impedances (Pa·s/m), "which gives the lowest (highest) normal-incidence absorption?"

**Steps:**
1. ρc = 411.6 Pa·s/m (or the value given, e.g. another planet's air).
2. For each: ζ = Z/ρc.
3. α = 1 − ((ζ − 1)/(ζ + 1))² for real ζ (or 4r/((r+1)² + x²) for complex ζ).
4. Best absorber: the one closest to ζ = 1. Worst: the one farthest away on a log scale (very small or very large ζ).

**Check:** α depends on the ratio, so ζ = 10 and ζ = 0.1 give the same α.

**Example:** Z = 50, 400, 2000, 20 000 Pa·s/m: α = 0.39, 1.00, 0.57, 0.079. Least: 20 000; most: 400.

**MATLAB:** `a = 1 - abs((Z - rho*c)./(Z + rho*c)).^2`

## Standing-wave tube (ISO 10534-1): α from the standing-wave ratio
type: formula
keywords: standing wave tube, impedance tube, Kundt tube, standing wave ratio, SWR, pmax pmin, normal incidence absorption, ISO 10534-1, alpha_0, probe microphone, level difference in dB
source: Lecture 7 §8.1; Lecture 4; toolkit T11 block G

**Formula:** $n=\dfrac{p_{\max}}{p_{\min}}$, $|R|=\dfrac{n-1}{n+1}$, $\alpha_0=1-\left(\dfrac{n-1}{n+1}\right)^2=\dfrac{4n}{(n+1)^2}$
(plain: alpha0 = 4*n/(n+1)^2)

**If the SWR is given in dB:** n = 10^(ΔL/20) (ΔL = L_max − L_min).

| n | 1 | 1.5 | 2 | 3 | 4 | 10 | ∞ |
|---|---|---|---|---|---|---|---|
| α₀ | 1 | 0.96 | 0.89 | 0.75 | 0.64 | 0.33 | 0 |

**Facts:** only |R| comes from n; the phase of R (and so Z) needs the position of the first minimum. One frequency at a time, plane waves only (tube diameter below ~0.58λ). Normal incidence only.

**Traps:** n is a pressure ratio, not a level. Incident and reflected amplitudes: p_i = (p_max + p_min)/2, p_r = (p_max − p_min)/2.

**Example:** L_max − L_min = 12 dB → n = 3.98 → α₀ = 0.64.

**MATLAB:** `n = 10^(dL/20); a0 = 4*n/(n+1)^2`

## Two-microphone impedance tube (ISO 10534-2)
type: concept
keywords: two microphone method, transfer function method, impedance tube, ISO 10534-2, broadband, complex reflection factor, surface impedance measurement, H12
source: Lecture 7 §8.2

- Two fixed microphones with spacing s, the nearer one a distance l from the sample; broadband noise; measure the transfer function H₁₂ = p₂/p₁.
- With H_inc = e^{−jks} and H_refl = e^{jks}: R₀ = (H₁₂ − H_inc)/(H_refl − H₁₂)·e^{j2kl}; Z/ρc = (1 + R₀)/(1 − R₀); α = 1 − |R₀|².
- Advantages over the standing-wave method: all frequencies at once, and it gives the complex impedance (input for α(θ) and α_r calculations).
- Both tube methods: normal incidence, small sample cut to the tube; good for porous materials and model input; not good for resonant panels or anything that needs size.

## Reverberation-room method (ISO 354)
type: formula
keywords: reverberation room method, ISO 354, sabine absorption coefficient, alpha_s, sample 10 m2, T1 empty, T2 with sample, random incidence absorption measurement, alpha greater than 1, edge effect, edge diffraction
source: Lecture 7 §8.3; Week 7 P1.1; toolkit T10 block E

**Formula:** $\alpha=\dfrac{0.16V}{S}\left(\dfrac1{T_2}-\dfrac1{T_1}\right)+\alpha_{\rm wall}$
(plain: alpha = 0.16*V/S*(1/T2 - 1/T1))

**Symbols:** V chamber volume; S sample area (normally ~10 m²); T₁ empty room; T₂ with sample. α_wall (≈0.01–0.02) corrects for the floor the sample covers; usually dropped.

**Idea:** the sample adds absorption area ΔA = Sα = 0.16V/T₂ − 0.16V/T₁. Work with absorption areas.

**α > 1 is possible:** diffraction at the sample edges makes it absorb more than its geometric area, most at low frequencies. It is a real measured value, not an error. Consequence: absorber spread in patches absorbs more than one big block.

**Tube vs room:** tube = normal incidence α₀ + Z, small sample; room = random incidence α_s for T60 design, 10 m² sample, no phase information.

**Traps:** S is the sample area, not the room surface. The absorber thickness is usually distractor data.

**Example:** V = 180 m³, S = 10 m², T₁ = 6.0 s, T₂ = 2.5 s: α = 2.88·(0.400 − 0.167) = 0.67.

**MATLAB:** `alpha = 0.16*V/S*(1/T2 - 1/T1)`

## How to solve: how much absorber to reach a target reverberation time
type: recipe
keywords: absorber area needed, target reverberation time, reduce reverberation, lecture hall treatment, classroom acoustics, students absorption, persons, design recipe, square metres of absorber
source: Week 7 P1.2; Lecture 7 §9.1; toolkit T10 block F

**Recognise it by:** "room of V m³ has T_now; target T_target with N people (each A_p m²); material has α (maybe from a reverberation-room test): how many m² of material?"

**Steps:**
1. A_now = 0.16V/T_now (what the room already has).
2. A_target = 0.16V/T_target.
3. A_people = N·A_p (people not yet in A_now).
4. A_material = A_target − A_now − A_people.
5. Area = A_material/α. Round up.
6. If α comes from ISO 354 first: α = (0.16V_ch/S)(1/T₂ − 1/T₁).

**Check:** recompute T = 0.16V/(A_now + A_people + Area·α) ≤ T_target. Strictly, the covered surfaces' old absorption (≈0.02 per m²) should be subtracted; usually neglected.

**Example:** classroom V = 250 m³, T_now = 1.8 s, target 0.7 s with 30 pupils at 0.45 m², α = 0.85: A_now = 22.2, A_target = 57.1, A_people = 13.5, A_material = 21.4 m² → 25.2 → 26 m². Check: T = 40/(22.2 + 13.5 + 22.1) = 0.69 s.

**MATLAB:** `S = (0.16*V/Tt - 0.16*V/Tn - Ap)/alpha`

## Absorption coefficients of common materials and persons
type: table
keywords: absorption coefficient table, typical alpha values, concrete, brick, parquet, carpet, window glass, curtain, persons absorption area, audience, standing person, octave bands
source: Lecture 7 §9.1; course text Tables 3.4.1–3.4.2

**α (diffuse field), octave bands (Hz):**

| Material | 125 | 250 | 500 | 1k | 2k | 4k |
|---|---|---|---|---|---|---|
| Brick, bare concrete | 0.01 | 0.02 | 0.02 | 0.02 | 0.03 | 0.04 |
| Parquet on studs (membrane) | 0.16 | 0.14 | 0.11 | 0.08 | 0.08 | 0.07 |
| Needle-punch carpet (thin porous) | 0.03 | 0.04 | 0.06 | 0.10 | 0.20 | 0.35 |
| Window glass (membrane) | 0.35 | 0.25 | 0.18 | 0.12 | 0.07 | 0.04 |
| Curtain, half area, 100 mm gap | 0.10 | 0.25 | 0.55 | 0.65 | 0.70 | 0.70 |

**Absorption area per person (m²):**

| Person | 125 | 250 | 500 | 1k | 2k | 4k |
|---|---|---|---|---|---|---|
| Standing, normal clothing | 0.12 | 0.24 | 0.59 | 0.98 | 1.13 | 1.12 |
| Standing, overcoat | 0.17 | 0.41 | 0.91 | 1.30 | 1.43 | 1.47 |
| Seated musician + instrument | 0.60 | 0.95 | 1.06 | 1.08 | 1.08 | 1.08 |

Week 7 uses 0.42 m² per seated student at 500 Hz.

## Where to put absorption, and Danish requirements
type: concept
keywords: where to place absorbers, ceiling absorber, room height, baffles, open plan office, classroom requirement, Danish building regulations, BR, minimum absorption area, speech intelligibility, early reflections
source: Lecture 7 §9.2–9.3

- The ceiling is the obvious place (large, free, safe). With all absorption in the ceiling T = 0.16h/α depends only on the room height: tall rooms need wall absorbers too.
- Absorption on one surface makes the field non-diffuse: horizontal sound between hard walls decays slowly, so T is longer than Sabine says. Scattering objects make the absorption more efficient.
- Speech: a long decay masks weak consonants after strong vowels. Useful reflections should arrive within ~40 ms; leave the centre of a classroom ceiling reflective and put the absorber around it.
- Danish rules (course text, BR95-era values): normal classroom T < 0.9 s; special classroom / day care T < 0.6 s; school open-plan area A > 0.9 × floor area; one-person office T < 0.6 s; open-plan office A > 0.8 (75–300 m²) or 0.9 (> 300 m²) × floor area; industry V < 200 m³ T < 0.6 s, V > 1000 m³ A > 0.6 × floor area.
- Large halls and open-plan areas are specified by a minimum absorption area, because T is hard to calculate or measure meaningfully there.

## Diffusers and reflectors
type: concept
keywords: diffuser, scattering surface, Schroeder diffuser, quadratic residue, reflector, orchestra shell, echo control, 17 m, 50 ms, lateral reflections, uniform sound distribution, Sabine assumption
source: Lecture 7 §10–11

- A diffuser spreads reflected energy over many directions and over time instead of one specular spike. The energy is not lost: the peak reflection drops (~10 dB) but the total stays.
- Why diffusers: more uniform sound distribution, strong echoes dispersed, and they make the field diffuse, which is what Sabine assumes. Forms: convex curved surfaces, irregular relief, Schroeder wells, statues and ornament.
- Reflectors: support a weak source (above/behind a speaker), help musicians hear each other (orchestra shell, reflectors 7–10 m above the stage), block echo paths, raise level and clarity at remote seats, add lateral reflections in concert halls.
- Echo criterion: a reflection with path a₁ + a₂ − a₀ > 17 m (more than 50 ms delay at 343 m/s) can be heard as an echo.

## Absorbers: classic traps
type: trap
keywords: absorber traps, normalise impedance, normal vs random incidence, lambda/4 from wall, membrane mass per area, perforated panel L and l, end correction diameter, alpha greater than 1, SWR in dB, percentage
source: Lecture 7 §13; Cheat Sheet §12

- **Normalise Z by ρc** before the random-incidence (Paris) formula: forgetting it gives absurdly small α (e.g. 0.008 instead of 0.87).
- **α_n ≠ α_r.** A tube gives normal incidence; room design needs random incidence.
- **α = 1 − |R|²**, not 1 − |R|.
- **λ/4 is measured from the wall.** The cloth at λ/2 sits at a velocity node and absorbs least.
- **Membrane formula needs m in kg/m²** (density × thickness), not kg/m³. Deeper cavity → lower f (∝ 1/√L), not higher.
- **Perforated panel:** L = cavity depth, l = panel thickness; P as a fraction (0.05), not 5.
- **End correction δ = 0.8d** uses the diameter; skip it if the question says "no end correction" or gives the effective length.
- **ISO 354:** S = sample area; α_s > 1 is real (edge diffraction), not an error.
- **SWR in dB:** first n = 10^(ΔL/20).
- **Sabine needs a diffuse field:** ceiling-only absorption gives a longer real T.
