# Lecture 5 — Radiation of sound: monopole, rigid wall, dipole, baffled piston

## Monopole: pressure and particle velocity (near field included)
type: formula
keywords: monopole, point source, volume velocity, Q, spherical wave, pressure amplitude, particle velocity, near field, far field, kr, 1/r, small source
source: Lecture 5 §5; toolkit T06

**Use when:** a small source (ka ≪ 1) with volume velocity Q (m³/s) in free space. On a rigid plane or in a baffle replace 4π by 2π.

**Formula:** $\hat p(r)=\dfrac{j\omega\rho Q}{4\pi r}e^{j(\omega t-kr)}$, $\quad\hat u_r=\dfrac{\hat p}{\rho c}\left(1+\dfrac{1}{jkr}\right)$
(plain: |p| = w*rho*Q/(4*pi*r); |u| = |p|/(rho*c)*sqrt(1+1/(k*r)^2); phase of p ahead of u = atan(1/(k*r)))

**Symbols:** Q peak volume velocity (m³/s); ω = 2πf; k = ω/c; ρ = 1.2, c = 343, ρc = 411.6.

**Rules of thumb:** |p| ∝ 1/r at every distance. u falls faster than 1/r close to the source (the 1/(jkr) term gives 1/r²). kr = 1 → p leads u by 45°; kr ≫ 1 → in phase (plane-wave-like).

**Traps:** pressure is driven by the volume acceleration jωQ, not by Q. Capital/hat = peak; divide by √2 before an SPL.

**Example:** Q = 2×10⁻⁵ m³/s, 250 Hz, r = 0.5 m: k = 4.58 rad/m, kr = 2.29. |p| = 2π·250·1.2·2×10⁻⁵/(4π·0.5) = 6.0 mPa (peak), 4.24 mPa rms = 46.5 dB. |u| = 0.006/411.6·√(1+1/2.29²) = 15.9 µm/s; phase atan(1/2.29) = 23.6°.

**MATLAB:** `P = 1j*w*rho*Q/(4*pi*r)*exp(-1j*k*r); U = P/(rho*c)*(1+1/(1j*k*r))`

## Monopole intensity: p²/ρc at any distance
type: formula
keywords: intensity, monopole, active intensity, near field, intensity level, L_I, p_rms^2/rho c, sound intensity level, far field not needed
source: Lecture 5 §5; Week 5 P1

**Use when:** you need the intensity of a single monopole from its pressure, at any distance (also in the near field).

**Formula:** $I_r=\tfrac12\Re\{\hat p\hat u_r^*\}=\dfrac{|\hat p|^2}{2\rho c}=\dfrac{p_{\rm rms}^2}{\rho c}$
(plain: I = p_rms^2/(rho*c))

**Why it holds near the source:** the near-field velocity term 1/(jkr) is 90° out of phase with p and carries no active power. So the frequency is not needed.

**Level shortcut:** $L_I=L_p-10\log_{10}(\rho c/400)=L_p-0.12$ dB with ρc = 411.6 (0.14 dB with ρc = 413).

**Traps:** does not hold in a standing wave, near a dipole's null, or between two sources (then use ½Re{p u*} of the total field).

**Example:** L_p = 80 dB at 0.5 m → p_rms = 0.2 Pa, I = 0.04/411.6 = 9.72×10⁻⁵ W/m², L_I = 79.88 dB.

**MATLAB:** `I = p_rms^2/(rho*c); LI = 10*log10(I/1e-12)`

## Monopole sound power and how it scales with frequency
type: formula
keywords: sound power, radiated power, monopole, volume velocity, W, P_a, rho c k^2 Q^2/(8 pi), sound power level, L_W, 6 dB per octave, radiation resistance
source: Lecture 5 §5, §8.4; Cheat Sheet §4

**Formula (peak Q, free field):** $P_a=\dfrac{\rho c k^2|Q|^2}{8\pi}$
(plain: W = rho*c*k^2*Q^2/(8*pi))

**Variants:**
- rms Q: $W=\rho ck^2Q_{\rm rms}^2/(4\pi)$.
- On a rigid plane / in a baffle (ka ≪ 1, same Q): $W=\rho ck^2|Q|^2/(4\pi)$, twice the free value.
- General: W = ρck²|Q|²/(2Ω), Ω = 4π (free) or 2π (baffle).
- Same thing from radiation impedance: W = ½|Q|² Re{Z_a,r}, or from intensity W = 4πr²I.

**Rules of thumb:** at constant |Q| the power ∝ f², +6 dB per octave. Flat power needs constant volume acceleration ωQ, so cone displacement must fall as 1/f². That is why bass needs big cones.

**Traps:** "Q" here is volume velocity, not a quality factor and not the directivity factor.

**Example:** |Q| = 0.01 m³/s, 100 Hz: k = 1.832 rad/m, W = 411.6·1.832²·0.01²/(8π) = 5.50 mW, L_W = 97.4 dB. In a baffle: 11.0 mW.

**MATLAB:** `W = rho*c*k^2*abs(Q)^2/(8*pi); LW = 10*log10(W/1e-12)`

## How to solve: SPL ↔ sound power of a small source in free field or half space
type: recipe
keywords: sound power from SPL, SPL from sound power, anechoic, free field, omnidirectional source, L_W, L_p, L_I, hemisphere, sphere, 4 pi r^2, 2 pi r^2, distance law
source: Week 5 P1–P2; Week 8 P1–P2; toolkit T06

**Recognise it by:** "an omnidirectional source gives X dB at r m in an anechoic room / free field, find L_I and L_W", or "a source of W watts, find L_p at r".

**Steps:**
1. Decide the space: free field → area 4πr²; on a reflecting ground / in an infinite baffle → 2πr².
2. If the pressure is given as an amplitude, p_rms = |p|/√2.
3. p_rms = 20 µPa·10^(L_p/20).
4. I = p_rms²/ρc (valid at any distance for a monopole).
5. W = 4πr²·I (or 2πr²·I). L_W = 10 log10(W/10⁻¹²).
6. Reverse: p_rms² = Wρc/(4πr²). Other distance: L(r₂) = L(r₁) − 20 log10(r₂/r₁).

**Check:** at 1 m, free field, L_W ≈ L_p + 11 dB (10 log 4π = 11.0); half space L_W ≈ L_p + 8 dB.

**Example:** 78 dB at 2 m, free field: p_rms = 0.159 Pa, W = 4π·2²·0.159²/411.6 = 3.08 mW, L_W = 94.9 dB. Reverse: 5 mW at 4 m → p_rms² = 0.005·411.6/(4π·16) → p_rms = 0.101 Pa, L_p = 74.1 dB.

**MATLAB:** `W = 4*pi*r^2*(20e-6*10^(Lp/20))^2/(rho*c)`

## How to solve: |p|, |u|, phase and intensity close to a monopole
type: recipe
keywords: near field, particle velocity, monopole, phase between pressure and velocity, kr, specific impedance, velocity decays faster, 45 degrees, 30 degrees
source: Lecture 5 §3, §5; toolkit T06; old-exam problem type (part 1)

**Recognise it by:** "find the pressure and particle velocity amplitudes at r = … from a monopole with volume velocity Q", or "at what distance is the phase between p and u X°".

**Steps:**
1. ω = 2πf, k = ω/c, compute kr for each r.
2. |p| = ωρQ/(4πr) (2πr if on a rigid plane).
3. |u| = (|p|/ρc)·√(1 + 1/(kr)²).
4. Phase: p leads u by φ = atan(1/(kr)). For a given φ: r = 1/(k·tan φ).
5. Intensity: I = |p|²/(2ρc) (peak values) — the same as for a plane wave.
6. Specific impedance Z_s = ρc/(1 + 1/(jkr)).

**Check:** pressure halves when r doubles; velocity drops by more than half when kr < 1. φ → 90° at kr → 0, never 180°.

**Example:** Q = 5×10⁻⁵ m³/s, 200 Hz (k = 3.66): r = 0.1 m → kr = 0.366, |p| = 60 mPa, |u| = 0.06/411.6·√(1+7.45) = 424 µm/s, φ = 69.9°. r = 0.3 m → kr = 1.10, |p| = 20 mPa, |u| = 65.7 µm/s, φ = 42.3°. I(0.1 m) = 0.06²/823.2 = 4.37 µW/m².

**MATLAB:** `phase = atand(1./(k*r))`

## Monopole near field: qualitative facts
type: concept
keywords: near field, far field, monopole, plane wave, velocity decays faster, pressure 1/r, phase 90 degrees, reactive, mass-like, small source poor radiator, pulsating sphere
source: Lecture 5 §2–3; MC type

- Very close to a monopole the pressure still falls as 1/r, but the particle velocity falls faster (≈ 1/r²).
- In the near field (kr ≪ 1) p leads u by almost 90°, not 180°. In the far field (kr ≫ 1) p and u are in phase, like a plane wave.
- The near-field (reactive) velocity carries no active power; the intensity is still p_rms²/ρc.
- A small source (ka ≪ 1) is a poor radiator because the pressure on its surface is in quadrature with its velocity: it mainly pushes an incompressible layer of air back and forth (mass-like load).
- A large source (ka ≫ 1) has surface pressure ρcU in phase with U: it delivers real power, like a plane wave.
- The near-field boundary is set by kr ≈ 1 (r = λ/2π), not by λ or λ/4.
- Reciprocity: swapping a monopole source and a receiver gives the same pressure, even with reflecting or absorbing surfaces.

## Pulsating sphere: radiation impedance and air mass
type: formula
keywords: pulsating sphere, radiation impedance, Z_a,r, acoustic mass, radiation resistance, ka, small sphere, large sphere, rho c/(4 pi a^2), surface velocity, air load
source: Lecture 5 §2, §4

**Use when:** a sphere of radius a pulsates with surface velocity U (peak).

**Formula:** $Q=4\pi a^2U$, $\quad Z_{a,r}=\dfrac{\hat p(a)}{\hat q}=\dfrac{\rho c}{4\pi a^2}\,\dfrac{jka}{1+jka}$, $\quad W=\tfrac12|Q|^2\Re\{Z_{a,r}\}$
(plain: Z = rho*c/(4*pi*a^2)*(1j*k*a)/(1+1j*k*a))

**Limits:**
- ka ≫ 1: Z = ρc/(4πa²), pure resistance (plane-wave behaviour).
- ka ≪ 1: Z ≈ ρck²/(4π) + jω·ρ/(4πa): small resistance ∝ f² plus an acoustic mass ρ/(4πa).
- Mechanical air mass = (4πa²)²·ρ/(4πa) = 4πa³ρ = 3 × the mass of air the sphere displaces.

**Example:** a = 0.1 m, U = 0.02 m/s, 100 Hz: ka = 0.183, Q = 2.51×10⁻³ m³/s, Z = 106 + j581 Pa·s/m³, W = ½·Q²·106 = 0.336 mW (the small-ka monopole formula gives 0.347 mW). Acoustic mass ρ/(4πa) = 0.955 kg/m⁴.

**MATLAB:** `W = 0.5*abs(Q)^2*real(Z)`

## Monopole near a rigid wall: image source and power
type: formula
keywords: rigid wall, image source, mirror source, reflecting plane, monopole near wall, power increase, 1 + sin 2kh/2kh, kh, ground effect, pressure doubling, velocity source, half space
source: Lecture 5 §6; Week 5 P3; toolkit T07

**Use when:** a monopole of fixed volume velocity Q is a distance h in front of a large rigid wall.

**Model:** replace the wall by an identical in-phase image source at distance h behind it (the pair is 2h apart).

**Power:** $P_a=\dfrac{\rho ck^2|Q|^2}{8\pi}\left(1+\dfrac{\sin 2kh}{2kh}\right)=W_{\rm free}\left(1+\dfrac{\sin2kh}{2kh}\right)$
(plain: W = W_free*(1+sin(2*k*h)/(2*k*h)))

**Far field:** $\hat p\approx\dfrac{j\omega\rho Q}{2\pi r}\cos(kh\cos\theta)e^{j(\omega t-kr)}$ (half space only). Nulls need kh ≥ π/2.

**Rules of thumb:** kh ≪ 1: pressure ×2 (+6 dB) everywhere in the half space, power ×2 (+3 dB). kh > π/2 (wall farther than λ/4): the wall hardly changes the power; near kh ≈ 2 the factor dips to about 0.8.

**Traps:** the wall changes the power the source emits (fixed-Q assumption). It is not "same power squeezed into half the space" (that would give only +3 dB SPL). h is the distance to the wall, not the source spacing.

**Example:** W_free = 10 mW, 150 Hz, h = 0.3 m: k = 2.748, kh = 0.824, sin(1.649)/1.649 = 0.605 → factor 1.605, W = 16.0 mW (+2.05 dB), L_W = 102.1 dB.

**MATLAB:** `W = W_free*(1 + sin(2*k*h)/(2*k*h))`

## How to solve: monopole in front of a rigid wall (power and intensity on the axis)
type: recipe
keywords: monopole near wall, image source, intensity between source and wall, power gain, rigid wall, kh, standing wave, intensity zero at wall, line source to wall
source: Lecture 5 §6; toolkit T07 block B; old-exam problem type (part 1)

**Recognise it by:** "a small source with volume velocity Q at distance h from a large rigid wall: find the radiated power, and the intensity at points on the line from the source to the wall".

**Steps:**
1. k = 2πf/c, kh. Free power W_free = ρck²|Q|²/(8π).
2. W_wall = W_free(1 + sin 2kh/2kh). Gain in dB = 10 log of the bracket.
3. For a point at distance r from the real source towards the wall: the image is at distance 2h − r.
4. |p₁| = ωρQ/(4πr), |p₂| = ωρQ/(4π(2h−r)).
5. Shortcut used in the official solutions (two opposite travelling waves, cross terms dropped): I ≈ (|p₁|² − |p₂|²)/(2ρc), directed towards the wall.
6. Exact: p = p₁ + p₂ (complex, in phase sources), u = u₁ − u₂ with each u_i = (p_i/ρc)(1 + 1/(jkr_i)); I = ½Re{p u*}.

**Check:** I = 0 exactly at the wall (u = 0 there). kh → 0: gain → +3 dB.

**Example:** Q = 10⁻³ m³/s, 100 Hz, h = 0.5 m: kh = 0.916, W_free = 55.0 µW, W_wall = 83.9 µW (+1.84 dB). Midway (r = 0.25 m): |p₁| = 0.24 Pa, |p₂| = 0.08 Pa, shortcut I = (0.0576 − 0.0064)/823.2 = 62.2 µW/m². The exact near-field sum gives 116 µW/m² here because kr is small; say which method you use.

**MATLAB:** see toolkit T07 block B.

## Wall, neighbour, corner, dipole: pressure and power factors
type: table
keywords: two sources in phase, rigid wall, corner, edge, subwoofer in corner, power doubling, power quadrupling, +6 dB, +3 dB, +9 dB, dipole, comparison, kh small
source: Lecture 5 §6 table; Cheat Sheet §4

Valid for kh ≪ 1 (sources much closer than λ/4), each source with the same Q (velocity source).

| Situation | Far-field pressure | Radiated power |
|---|---|---|
| One monopole, free field | 1 | 1 |
| Same monopole against a rigid wall | ×2 (+6 dB), half space | ×2 (+3 dB) |
| Two in-phase monopoles close together | ×2 (+6 dB), full space | ×4 (+6 dB) |
| Monopole at an edge (2 walls) | ×4, quarter space | ×4 (+6 dB) |
| Monopole in a corner (3 walls) | ×8, eighth space | ×8 (+9 dB) |
| Two antiphase monopoles (dipole) | ∝ kh·cos θ (small) | × (8/6)(kh)² (≪ 1) |

- Two in-phase sources = one source with 2Q; power ∝ |Q|², so ×4. Each source also works against the other's pressure and radiates twice its solo power.
- Wall vs neighbour: both double the pressure; the wall doubles the power, the real neighbour quadruples the total power.

## How to solve: two identical in-phase sources a distance d apart (total power)
type: recipe
keywords: two sources in phase, mutual radiation, coupled sources, total power, sin kd/kd, two loudspeakers, two boxes side by side, separation d
source: Week 5 P4; Lecture 5 §6

**Recognise it by:** "two identical sources (each of power W₀ alone) placed d apart, driven with the same signal: total radiated power?"

**Steps:**
1. k = 2πf/c, kd (d = full separation = 2h).
2. Each source sees the other like an image: its power becomes W₀(1 + sin kd/kd).
3. Total: W_tot = 2W₀(1 + sin kd/kd).
4. L_W,tot = 10 log10(W_tot/10⁻¹²).

**Check:** kd → 0 gives 4W₀ (+6 dB over one source). kd large → 2W₀ (+3 dB, incoherent-like).

**Example:** W₀ = 5 mW each, 200 Hz, d = 0.3 m: k = 3.664, kd = 1.099, sin(1.099)/1.099 = 0.810, W_tot = 2·5·1.810 = 18.1 mW (+5.6 dB over one source).

**MATLAB:** `Wtot = 2*W0*(1 + sin(k*d)/(k*d))`

## Dipole: far field, directivity and power
type: formula
keywords: dipole, two antiphase monopoles, out of phase, figure of eight, cos theta, null in mid-plane, power proportional f^4, 12 dB per octave, unbaffled loudspeaker, oscillating sphere, net force source
source: Lecture 5 §7; Week 5 P5; toolkit T07 block D

**Use when:** two monopoles of equal |Q| in antiphase, separated by 2h (h = half the spacing).

**Far field:** $\hat p=\dfrac{\rho\omega Q}{2\pi r}\sin(kh\cos\theta)e^{j(\omega t-kr)}\approx\dfrac{\rho c\,hk^2Q}{2\pi r}\cos\theta\,e^{j(\omega t-kr)}$ (kh ≪ 1)

**Power (exact):** $P_a=\dfrac{\rho ck^2|Q|^2}{4\pi}\left(1-\dfrac{\sin2kh}{2kh}\right)$
**Power (kh ≪ 1):** $P_a\approx\dfrac{\rho c\,h^2k^4|Q|^2}{6\pi}=\dfrac{8(kh)^2}{6}\,W_{\rm mono}$
(plain: W = rho*c*h^2*k^4*Q^2/(6*pi))

**Rules of thumb:** directivity cos θ (null in the whole mid-plane). Power ∝ f⁴: +12 dB per octave at constant Q, against +6 dB for a monopole. Very poor radiator at low frequency.

**Traps:** h is half the spacing. The small-kh formula overestimates: ~4 % at kh = 0.46, ~22 % at kh = 1; use the exact form when kh is not small.

**Example:** f = 40 Hz, |Q| = 0.1 m³/s, h = 0.05 m: kh = 0.037; dipole power is 10 log(8·0.037²/6) ≈ −27.5 dB below the monopole of the same Q.

**MATLAB:** `W = rho*c*k^2*Q^2/(4*pi)*(1 - sin(2*k*h)/(2*k*h))`

## How to solve: dipole power from the power of one source
type: recipe
keywords: dipole power, antiphase pair, two sources out of phase, 180 degrees, recover Q from power, small kh approximation, exact dipole formula
source: Week 5 P5; toolkit T07

**Recognise it by:** "the same two sources are now driven 180° out of phase" after a problem where each source alone radiates W₀.

**Steps:**
1. h = half the separation; k = 2πf/c; kh.
2. Optional: recover |Q| (peak) from W₀ = ρck²|Q|²/(8π) → |Q| = √(8πW₀/(ρck²)).
3. Small kh: W_dip = (8/6)(kh)²·W₀ (= ρc h²k⁴|Q|²/(6π)).
4. Exact: W_dip = 2W₀(1 − sin 2kh/2kh).
5. Compare with one source: 10 log10(W_dip/W₀).

**Check:** W_dip < W₀ when kh is small; the exact value is a little below the small-kh value.

**Example:** W₀ = 5 mW each, 200 Hz, 0.3 m apart (h = 0.15): k = 3.664, kh = 0.550. Small kh: (8/6)·0.302·5 = 2.01 mW. Exact: 2·5·(1 − sin 1.099/1.099) = 1.90 mW (−4.2 dB vs one source). |Q| = 4.77×10⁻³ m³/s.

**MATLAB:** `Wd = 2*W0*(1 - sin(2*k*h)/(2*k*h))`

## Dipole: qualitative facts (MC)
type: concept
keywords: dipole efficiency, inefficient source, cancel at low frequencies, bare loudspeaker driver, no box, string, beam, cymbal, oscillating sphere, net force, no net volume flow, directive source
source: Lecture 5 §1, §7, §9; MC type

- A dipole is two equal sources in antiphase: no net volume flow, only a net force.
- It is a very inefficient radiator at low frequencies, where the spacing is small compared with λ and the two contributions almost cancel. Power ∝ f⁴.
- At high frequencies (kh ≳ 1) the path difference is comparable to λ and the cancellation stops; the field breaks into lobes.
- Far-field directivity is cos θ (figure of eight), with a null in the plane midway between the sources.
- Real dipoles: a loudspeaker driver without a box or baffle, vibrating strings, beams, thin plates, cymbals, an oscillating rigid sphere.
- A closed box or a large baffle separates front and back of a driver and turns the dipole into a monopole: that is why loudspeakers have boxes.
- Sources that change their volume (closed-box speaker, exhaust outlet, pulsating bubble) are monopoles at low frequency.

## How to solve: two monopoles on a line — pressure, velocity and intensity between them
type: recipe
keywords: two sources, interference, line between sources, complex sum, particle velocity sign, intensity between sources, in phase, antiphase, midpoint, pressure node, coherent sum
source: Lecture 5 §6–7; toolkit T07 block A; old-exam problem type (part 1)

**Recognise it by:** "an identical source is placed D away (in phase / in antiphase); find p_rms, u_rms and the intensity at points on the line between them".

**Steps:**
1. Source 1 at x = 0, source 2 at x = D; field point x, r₁ = x, r₂ = D − x. Positive direction from 1 to 2.
2. p_i = jωρQ_i e^{−jkr_i}/(4πr_i) (antiphase: Q₂ = −Q₁). p = p₁ + p₂ (complex).
3. Velocity along +x: u = (p₁/ρc)(1 + 1/(jkr₁)) − (p₂/ρc)(1 + 1/(jkr₂)). The minus sign is because source 2 pushes in −x.
4. p_rms = |p|/√2, u_rms = |u|/√2, I_x = ½Re{p u*}.

**Check:** in phase: at the midpoint p doubles and u = 0, I = 0. Antiphase: at the midpoint p = 0 but u ≠ 0 (like a pressure node). The intensity flips sign symmetric about the midpoint.

**Example (in phase):** f = 400 Hz, D = 0.5 m, Q₁ = Q₂ = 2×10⁻⁵ m³/s. At x = 0.25: p = 0.0371 − j0.0099 Pa, p_rms = 27.2 mPa, u = 0, I = 0. At x = 0.1: p_rms = 29.8 mPa, u_rms = 142 µm/s, I = +3.59 µW/m² (towards source 2).

**MATLAB:** toolkit T07 block A (set Q2 = +Q1 or −Q1).

## How to solve: where and when two in-phase sources cancel
type: recipe
keywords: cancellation, destructive interference, path difference half wavelength, odd multiples, cancellation frequencies, equal pressure, volume velocity ratio, two sources D apart, silent point
source: toolkit T07 block C; old-exam problem type (part 1)

**Recognise it by:** "two in-phase sources D apart; the lowest frequency at which there is complete cancellation at a point is f₀ — at which other frequencies, at which point, and how must the sources' strengths compare?"

**Steps:**
1. Complete cancellation needs equal |p| and a 180° phase difference.
2. Phase: path difference Δx = r₂ − r₁ (or r₁ − r₂) = (2n+1)λ/2. Lowest: Δx = λ₀/2 = c/(2f₀).
3. Other cancellation frequencies at the same point: f_n = (2n+1)f₀ (odd multiples: f₀, 3f₀, 5f₀ …).
4. Position on the line, measured from source 1: x_c = D/2 + Δx/2, so r₁ = x_c and r₂ = D − x_c (source 1 is the farther one).
5. Equal amplitude: |Q₁|/r₁ = |Q₂|/r₂ → Q₁/Q₂ = x_c/(D − x_c).

**Check:** the farther source must be the stronger one. Even multiples of f₀ give reinforcement, not cancellation.

**Example:** D = 3 m, f₀ = 400 Hz: Δx = 343/800 = 0.429 m, x_c = 1.5 + 0.214 = 1.714 m from source 1, Q₁/Q₂ = 1.714/1.286 = 1.333. Cancellation also at 1200 and 2000 Hz.

**MATLAB:** `dx = c/(2*f0); xc = D/2 + dx/2; ratio = xc/(D - xc)`

## Baffled circular piston: far-field directivity
type: formula
keywords: baffled piston, circular piston, infinite baffle, directivity, 2 J1(x)/x, Bessel, beaming, -3 dB angle, first null, ka sin theta, 1.62, 2.22, 3.83, Rayleigh integral, loudspeaker directivity
source: Lecture 5 §8.1; Lecture 8 §4; toolkit T08 step 9

**Use when:** a rigid disc of radius a, velocity U, in an infinite baffle, far field (r ≫ a).

**Formula:** $\hat p(r,\theta)=\dfrac{j\omega\rho Q}{2\pi r}\left[\dfrac{2J_1(ka\sin\theta)}{ka\sin\theta}\right]e^{j(\omega t-kr)}$, Q = πa²U
(plain: D = 2*besselj(1,x)/x with x = k*a*sin(theta))

| ka sin θ | D | level |
|---|---|---|
| 1.62 | 0.707 | −3 dB |
| 2.22 | 0.5 | −6 dB |
| 3.83 | 0 | first null (exists only if ka > 3.83) |

**Rules of thumb:** ka ≪ 1: omnidirectional into the half space (monopole on a plane). On axis D = 1 at every frequency. Frequency where the level at angle θ is −3 dB: f = 1.62c/(2πa sin θ).

**Traps:** a is the radius, not the diameter. Far-field result only.

**Example:** a = 0.1 m, θ = 45°: −3 dB at 1.62·343/(2π·0.1·0.707) = 1.25 kHz, −6 dB at 1.71 kHz, first null at 2.96 kHz. The first null reaches 90° at ka = 3.83 → 2.09 kHz.

**MATLAB:** `x = k*a*sind(th); D_dB = 20*log10(abs(2*besselj(1,x)/x))`

## Baffled piston: radiation impedance, air mass and directivity factor
type: formula
keywords: piston radiation impedance, radiation resistance, radiation reactance, air load, radiation mass, 8 rho a^3/3, Struve, directivity factor, directivity index, DI, Q(f), half space
source: Lecture 5 §8.3–8.4

**Formula:** $Z_{a,r}=\dfrac{\rho c}{\pi a^2}\left[1-\dfrac{J_1(2ka)}{ka}+j\dfrac{H_1(2ka)}{ka}\right]$ (H₁ = Struve function)

**Limits:**
- ka ≪ 1: Z_a ≈ ρck²/(2π) + jω·8ρ/(3π²a). Resistance is twice the pulsating sphere's ρck²/(4π) (the baffle's image). Mechanical air mass M = 8ρa³/3 per side.
- ka ≫ 1: Z_a = ρc/(πa²) (Z_m = ρcπa²), pure resistance.

**Power:** W = ½|Q|²Re{Z_a,r} → ρck²|Q|²/(4π) at low ka.

**Directivity factor:** $Q(f)=\dfrac{(ka)^2}{1-J_1(2ka)/(ka)}$, DI = 10 log10 Q(f). Tends to 2 (3 dB) at low frequency, not 1, because all power goes into a half space.

| ka | 0.1 | 0.5 | 1 | 2 | 3 | 5 |
|---|---|---|---|---|---|---|
| R₁ | 0.005 | 0.120 | 0.423 | 1.033 | 1.092 | 0.991 |
| DI (dB) | 3.0 | 3.2 | 3.7 | 5.9 | 9.2 | 14.0 |

**Example:** a = 0.08 m: air mass 8·1.2·0.08³/3 = 1.64 g per side; ka = 1 at 682 Hz, Q(f) = 1/0.423 = 2.36, DI = 3.7 dB.

## Baffled piston: on-axis near field and pressure minima
type: formula
keywords: on-axis pressure, near field of piston, axial minima, Fresnel, piston near field, zero pressure on axis, Rayleigh distance, a^2/lambda
source: Lecture 5 §8.2

**Formula:** $\hat p=2j\rho cU\,e^{j\omega t}e^{-jk\bar r}\sin(k\delta)$, $\delta=\tfrac12(\sqrt{r^2+a^2}-r)$, $\bar r=\tfrac12(\sqrt{r^2+a^2}+r)$

**Minima:** on-axis pressure is zero where $\sqrt{r^2+a^2}-r=n\lambda$, i.e. $r_n=\dfrac{a^2-(n\lambda)^2}{2n\lambda}$. Minimum n exists only if ka ≥ 2πn.

**Far away** (r ≫ a²/λ): on-axis |p| → ρckQ/(2πr), the monopole-on-a-plane value.

**Traps:** for a real 50 mm radius cone the first minimum needs ka ≥ 2π (above ~6.9 kHz), where the piston model no longer holds; you do not see these nulls in front of real loudspeakers.

**Example:** a = 0.1 m, 10 kHz: λ = 0.0343 m, ka = 18.3 (so n = 1, 2 exist). r₁ = (0.01 − 0.0343²)/(2·0.0343) = 0.129 m.

## How to solve: baffled source fed into a tube (radiation load changes)
type: recipe
keywords: tube in front of loudspeaker, plane wave tube, radiation impedance rho c/S, velocity source, same volume velocity, baffled loudspeaker, pressure in tube, matched load
source: Week 5 MC2 problem type

**Recognise it by:** "a small baffled loudspeaker gives p at r; now a rigid tube of the same cross-section is fitted in front of it: pressure in the tube?"

**Steps:**
1. Check ka ≪ 1 → baffled monopole: p_rms = ρωQ_rms/(2πr) → Q_rms = 2πr p_rms/(ρω).
2. Assume the same Q (volume-velocity source).
3. In an infinite (anechoic) tube the load is ρc/S, S = πa²: p_tube = (ρc/(πa²))·Q_rms. It does not decay along a lossless tube.
4. Ratio in closed form: p_tube/p_baffle = 2r/(ka²).

**Check:** the gain is large (tens of dB) because the radiation resistance rises from ρck²/(2π) to the full ρc/S.

**Example:** a = 0.04 m, 80 Hz, 0.05 Pa rms at 1 m in the baffle: ka = 0.0586, Q_rms = 2π·0.05/(1.2·502.7) = 5.21×10⁻⁴ m³/s, p_tube = 411.6/(π·0.0016)·5.21×10⁻⁴ = 42.6 Pa rms (+58.6 dB).

**MATLAB:** `Q = 2*pi*r*p/(rho*w); pt = rho*c/(pi*a^2)*Q`

## How to solve: several incoherent sources at different distances
type: recipe
keywords: incoherent sources, different frequencies, sirens, add mean square pressures, 1/r law, far field, contribution of each source, equal power sources
source: Week 5 Exam Problem A type

**Recognise it by:** sources of equal power at different distances, emitting different frequencies (so incoherent); total level given, find one source's pressure.

**Steps:**
1. Far-field monopoles: p ∝ 1/r, so p_i = p₁·(r₁/r_i).
2. Incoherent: p_tot² = Σ p_i² = p₁²·Σ(r₁/r_i)².
3. p_tot = 20 µPa·10^(L_tot/20) → p₁ = p_tot/√Σ(r₁/r_i)².
4. At another distance r: p = p₁·r₁/r. Amplitude = √2 × rms if asked.

**Example:** two equal sirens at 1 km and 2.5 km, together 70 dB: Σ = 1 + 0.4² = 1.16, p_tot = 0.0632 Pa, p₁ = 0.0587 Pa rms (69.4 dB); the far one gives 61.4 dB. At 50 m from the near siren: 0.0587·20 = 1.17 Pa rms (95.4 dB), amplitude 1.66 Pa.

## Radiation: classic traps
type: trap
keywords: traps radiation, peak vs rms, 4 pi vs 2 pi, wall power, coherent vs incoherent, volume velocity Q, directivity factor, dipole small kh error, baffle resistance
source: Lecture 5 §11; Cheat Sheet §12

- **Q has three meanings** in this chapter: volume velocity (m³/s), quality factor, directivity factor Q(f). Read which one.
- **Peak vs rms:** W = ρck²|Q|²/(8π) uses peak Q; with rms Q use /(4π). SPL always needs rms pressure.
- **4π or 2π:** free space → 4πr (pressure) and 4πr² (power). On a rigid plane, ground or in a baffle → 2πr and 2πr². Using 4π for a baffled source makes W 3 dB too high.
- **Wall vs real neighbour:** both +6 dB SPL; power +3 dB (wall) but +6 dB (two real sources).
- **"Same power squeezed into half space"** is wrong for a velocity source: it predicts +3 dB SPL instead of the correct +6 dB.
- **Coherent vs incoherent:** same frequency → add complex pressures (can cancel); different frequencies → add p_rms².
- **Dipole small-kh formula** overestimates power (4 % at kh = 0.46, 22 % at kh = 1).
- **Monopole power** goes +6 dB per octave at constant Q; dipole +12 dB per octave. A distractor swaps them.
- **Baffled piston low-ka resistance** is ρck²/(2π), not /(4π).
- **Phase in the near field** approaches 90°, never 180°.
