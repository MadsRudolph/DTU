# 34840 Impedance, intensity, sound power and the standing-wave tube (Lecture 4)

## Three kinds of impedance and how to convert between them
type: formula
keywords: specific impedance, wave impedance, mechanical impedance, acoustic impedance, volume velocity, Q = S U, F = P S, Z_a = z/S, Z_m/S^2, rayl, N s/m^5, impedance conversion, area squared
source: Lecture 4 §1; Cheat Sheet §3

**Use when:** switching between pressure/particle velocity, force/velocity and pressure/volume velocity.

| Impedance | Definition | Unit |
|---|---|---|
| specific (wave) z | P/U (U = particle velocity) | Pa·s/m |
| mechanical Z_m | F/v | N·s/m |
| acoustic Z_a | P/Q (Q = volume velocity) | Pa·s/m³ = N·s/m⁵ |

**Formula:** for uniform pressure and velocity over area S: $Q = SU,\quad F = PS,\quad Z_a = \dfrac{z}{S} = \dfrac{Z_m}{S^2}$
(plain: Za = z/S = Zm/S^2)

**Rules of thumb:** characteristic impedance of air z₀ = ρc = 411.6 Pa·s/m; a single progressive plane wave has P/U = ρc. Standing waves and spherical near fields do not.

**Traps:** mechanical → acoustic divides by S² (both force and velocity change), not S.

**Example:** a plane wave in a tube of area 0.005 m²: Z_a = 411.6/0.005 = 8.23×10⁴ Pa·s/m³. A 50 N·s/m mechanical resistance on a 0.005 m² piston: Z_a = 50/0.005² = 2.0×10⁶ Pa·s/m³.

## Mass, spring and resistance: mechanical impedance and resonance
type: formula
keywords: mass impedance, spring impedance, j omega M, K/(j omega), resonance, omega0 = sqrt(K/M), stiffness controlled, mass controlled, damping, R_m, series resonance, impedance minimum
source: Lecture 4 §2

**Use when:** a mass on a spring with damping, driven by a force; also the template for acoustic mass + compliance.

**Formula:** $Z_m = R_m + j\left(\omega M - \dfrac{K}{\omega}\right),\qquad \omega_0 = \sqrt{K/M},\quad f_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{K}{M}}$
(plain: Zm = Rm + 1j*(w*M - K/w); f0 = sqrt(K/M)/(2*pi))

**Rules of thumb:** below f₀ stiffness controlled (negative imaginary part), above f₀ mass controlled (positive imaginary part). At f₀ only R_m remains: |Z| is minimum and the velocity for a fixed force is maximum (finite because of damping).

**Example:** M = 0.05 kg, K = 2000 N/m → f₀ = √(40000)/(2π) = 31.8 Hz.

## Closed tube and small cavity: the air spring (acoustic compliance)
type: formula
keywords: closed tube input impedance, cot kl, air spring, acoustic compliance, C_a = V/(rho c^2), acoustic stiffness, K_a = rho c^2 / V, small cavity, sealed volume, quarter wave resonance
source: Lecture 4 §3

**Use when:** the input impedance of a tube closed rigidly at the far end; or a closed volume much smaller than λ.

**Formula:** $Z_{a,in} = -j\dfrac{\rho c}{S}\cot(kl)$; for kl ≪ 1: $Z_{a,V} \approx \dfrac{\rho c^2}{j\omega V} = \dfrac{1}{j\omega C_a}$, $C_a = \dfrac{V}{\rho c^2}$, $K_a = \dfrac{\rho c^2}{V}$
(plain: Ca = V/(rho*c^2); Ka = rho*c^2/V; Za = 1/(1j*w*Ca))

**Rules of thumb:** smaller volume → stiffer air spring. Z_a,in = 0 when kl = (2n+1)π/2 → f = (2n+1)c/(4l) (closed–open resonances: maximum volume velocity for a fixed inlet pressure).

**Traps:** the lumped spring needs dimensions ≪ λ and uniform cavity pressure.

**Example:** V = 2 L: C_a = 0.002/1.41×10⁵ = 1.42×10⁻⁸ m⁵/N, K_a = 7.06×10⁷ N/m⁵.

## Helmholtz resonator (bottle) resonance
type: formula
keywords: Helmholtz resonator, bottle resonance, neck, cavity, acoustic mass, rho l / S, effective length, end correction, resonance frequency, f0 = c/(2 pi) sqrt(S/(V l)), bass reflex port
source: Lecture 4 §4; Week 4 P1

**Use when:** a cavity of volume V connected to the outside by a short neck of area S and effective length l_eff, all ≪ λ.

**Formula:** $M_a = \dfrac{\rho l_{eff}}{S},\quad K_a = \dfrac{\rho c^2}{V},\quad f_0 = \dfrac{1}{2\pi}\sqrt{\dfrac{K_a}{M_a}} = \dfrac{c}{2\pi}\sqrt{\dfrac{S}{V\,l_{eff}}}$
(plain: f0 = c/(2*pi)*sqrt(S/(V*leff)))

**Symbols:** S = π(d/2)² neck area in m²; V in m³; l_eff in m (already includes the end correction when called "effective").

**Rules of thumb:** f₀ ∝ 1/√V (double the volume → f₀/√2); f₀ ∝ √S; longer neck → lower f₀. Impedance |Z_a| = |R_a + jωM_a + K_a/(jω)| falls as 1/f below resonance, has a MINIMUM at f₀, and rises as f above (a V-shaped curve, not a peak).

**Traps:** do not add an extra end correction to a given effective length. Litres → m³, diameter → radius.

**Example:** V = 1 L, d = 30 mm, l_eff = 50 mm: S = 7.07×10⁻⁴ m², f₀ = (343/2π)·√(7.07×10⁻⁴/(10⁻³·0.05)) = 205 Hz.

## How to solve: Helmholtz resonance, or the volume for a wanted resonance
type: recipe
keywords: bottle problem, Helmholtz problem, find resonance frequency, find cavity volume, design resonator, neck diameter, effective neck length, reverse Helmholtz
source: Week 4 P1; Lecture 4 §4

**Recognise it by:** "bottle / resonator with volume V, neck diameter d, effective length l: find f₀" (or "what volume gives f₀?").

**Steps:**
1. Convert: V in m³ (1 ml = 10⁻⁶ m³), d and l in m. S = π(d/2)².
2. f₀ = (c/2π)·√(S/(V·l_eff)).
3. Reverse for the volume: V = (S/l_eff)·(c/(2πf₀))².
4. Optional: M_a = ρl_eff/S, K_a = ρc²/V, check f₀ = √(K_a/M_a)/(2π).

**Check:** λ at f₀ should be much larger than the bottle (lumped model valid). Typical bottles: 100–400 Hz.

**Example:** neck d = 30 mm, l_eff = 50 mm; volume for f₀ = 150 Hz: V = (7.07×10⁻⁴/0.05)·(343/(2π·150))² = 1.87×10⁻³ m³ = 1.87 L.

**MATLAB:** `S = pi*(d/2)^2; f0 = c/(2*pi)*sqrt(S/(V*leff))`

## How to solve: piston (loudspeaker cone) on a sealed cabinet
type: recipe
keywords: loudspeaker cabinet, sealed box, closed box, cone mass, acoustic mass of cone, M/S^2, natural frequency cone and box, air spring stiffness, internal pressure, excursion limit
source: Week 4 P5; Lecture 4 §1, §3

**Recognise it by:** cone diameter, moving mass M, cabinet volume V; "acoustic impedances", "natural frequency", "SPL inside at maximum excursion".

**Steps:**
1. S = π(d/2)². Acoustic mass M_a = M/S²; cone impedance Z_a = jωM_a.
2. Cabinet: K_a = ρc²/V; Z_a,V = K_a/(jω).
3. f₀ = √(K_a/M_a)/(2π). Mechanical check: K_m = S²K_a, f₀ = √(K_m/M)/(2π).
4. Internal pressure at peak excursion x (= peak-to-peak/2): p = ρc²·S·x/V; p_rms = p/√2; L_p = 20 log10(p_rms/20 µPa).

**Check:** this ignores the suspension stiffness and outside radiation load. The internal pressure for a fixed excursion is frequency independent in the lumped model.

**Example:** d = 0.2 m (S = 0.0314 m²), M = 0.03 kg, V = 0.03 m³: M_a = 30.4 kg/m⁴, K_a = 4.71×10⁶ N/m⁵, f₀ = 62.6 Hz (K_m = 4645 N/m). 3 mm peak-to-peak: p = 222 Pa peak → 137.9 dB inside.

## Energy densities in a sound field
type: formula
keywords: energy density, potential energy density, kinetic energy density, J/m^3, stored energy, w_p, w_k, plane wave equal energies, standing wave stores energy
source: Lecture 4 §5

**Formula (time averages, peak phasors):** $\bar w_p = \dfrac{|P|^2}{4\rho c^2},\qquad \bar w_k = \dfrac{\rho|U|^2}{4}$ (J/m³)
(plain: wp = abs(P)^2/(4*rho*c^2); wk = rho*abs(U)^2/4)

**Rules of thumb:** in one travelling plane wave the two are equal (U = P/ρc). A standing wave can store a lot of energy while transporting none on average.

**Example:** plane wave P = 1 Pa: w̄_p = w̄_k = 1/(4·1.2·343²) = 1.77×10⁻⁶ J/m³.

## Sound intensity: I = ½ Re{P U*}
type: formula
keywords: sound intensity, active intensity, time-averaged intensity, 1/2 Re(p u*), p_rms u_rms cos phi, phase between p and u, reactive intensity, W/m^2, energy flow
source: Lecture 4 §5

**Use when:** any field where complex P and U (peak phasors) are known.

**Formula:** $\mathbf I = \tfrac12\Re\{P\,\mathbf U^*\} = \tfrac12|P||U|\cos\phi = p_{rms}u_{rms}\cos\phi$
(plain: I = 0.5*real(P*conj(U)))

**Symbols:** φ = phase difference between p and u; I in W/m²; instantaneous intensity i(t) = p(t)u(t).

**Rules of thumb:** in phase → maximum flow; 45° → 0.707 of it; 90° (quadrature) → zero net flow (energy sloshes back and forth). ½Im{PU*} is the reactive (stored, returned) part.

**Traps:** the ½ belongs to peak phasors only. |P||U|/2 without cos φ overestimates near sources and in standing waves.

**Example:** |P| = 0.5 Pa, |U| = 1 mm/s, p leads u by 40° → I = ½·0.5·10⁻³·cos 40° = 1.92×10⁻⁴ W/m² (vs 2.5×10⁻⁴ if in phase).

## Plane-wave and spherical-wave intensity from pressure
type: formula
keywords: plane wave intensity, p^2/rho c, intensity from SPL, L_I = L_p, spherical wave intensity, monopole intensity, near field intensity, |P|^2/(2 rho c), intensity level
source: Lecture 4 §5–6

**Use when:** a single progressive plane wave, or the outgoing spherical wave of a monopole (any distance).

**Formula:** $I = \dfrac{|P|^2}{2\rho c} = \dfrac{p_{rms}^2}{\rho c}$; spherical: $I_r = \dfrac{|P|^2}{2\rho c} = \dfrac{|A|^2}{2\rho c r^2}$
(plain: I = p_rms^2/(rho*c))

**Rules of thumb:** L_I ≈ L_p − 0.1 dB in air (−0.12 dB with ρc = 411.6; −0.14 dB with 413). 94 dB → I = 2.43 mW/m². The near-field velocity of a monopole is in quadrature, so the monopole intensity is still |P|²/(2ρc).

**Traps:** NOT valid in a standing wave or with two sources (use ½Re{PU*} or the net-intensity formula). No ½ when p is rms.

**Example:** L_p = 76 dB → p_rms = 0.126 Pa → I = 0.126²/411.6 = 3.87×10⁻⁵ W/m² (L_I = 75.9 dB).

## Sound power from intensity
type: formula
keywords: sound power, W, integrate intensity, surface integral, 4 pi r^2, 2 pi r^2, hemisphere, tube power W = I S, sound power level, L_W, acoustic port power, 1/2 |Q|^2 Re Z_a
source: Lecture 4 §6

**Use when:** total power through a surface.

**Formula:** $W = \int_S \mathbf I\cdot\mathbf n\,dS$: plane wave through a perpendicular area S: W = I·S; omnidirectional source in free field: W = 4πr²I_r; source on a rigid plane (hemisphere): W = 2πr²I; acoustic port: $W = \tfrac12\Re\{PQ^*\} = \tfrac12|Q|^2\Re\{Z_a\}$
(plain: W = I*S; W = 4*pi*r^2*I; W = 0.5*abs(Q)^2*real(Za))

**Rules of thumb:** in a lossless medium W does not depend on r. Only the resistive part of Z_a absorbs/radiates power; masses and springs store it. L_W describes the source; L_p depends on position and room.

**Traps:** do not use 4πr² for a tube or a hemisphere. Use the area normal to the propagation.

## How to solve: sound power through an area, or of a source, from an SPL
type: recipe
keywords: power from SPL, plane wave power through area, sound power level from pressure level, free field source power, hemisphere power, L_W from L_p, watt
source: Week 4 P2; toolkit T05 block B

**Recognise it by:** "plane wave with L_p through an area S: find the power", or "a source gives L_p at r in a free field / on the ground: find W or L_W".

**Steps:**
1. p_rms = 20 µPa·10^{L_p/20}.
2. I = p²_rms/(ρc) (no ½: p is rms).
3. Area: plane wave S (perpendicular); free field 4πr²; on a rigid plane 2πr².
4. W = I·area; L_W = 10 log10(W/10⁻¹²).
5. Shortcut free field: L_W ≈ L_p + 10 log10(4πr²) (± 0.1 dB from ρc ≈ 400).

**Check:** a source on a hard floor has half the power of a free-field source giving the same L_p at the same r (−3 dB).

**Example:** plane wave 76 dB through 5 m²: W = 3.87×10⁻⁵·5 = 0.193 mW (82.9 dB). Point source 70 dB at 4 m, free field: p_rms = 0.0632 Pa, I = 9.72×10⁻⁶ W/m², W = 4π·16·I = 1.95 mW (L_W = 92.9 dB); on a rigid plane 0.98 mW (89.9 dB).

**MATLAB:** `p = 20e-6*10^(Lp/20); W = p^2/(rho*c)*4*pi*r^2; LW = 10*log10(W/1e-12)`

## Standing-wave tube: absorption coefficient from L_max and L_min
type: formula
keywords: standing wave tube, impedance tube, Kundt tube, absorption coefficient from SWR, standing wave ratio, L_max, L_min, alpha = 4s/(s+1)^2, normal incidence absorption, measured extrema
source: Lecture 4 §7; Week 4 P4.1

**Use when:** maximum and minimum pressure (or levels) measured along a plane-wave tube with a sample at the end.

**Formula:** $s = \dfrac{p_{max}}{p_{min}} = 10^{(L_{max}-L_{min})/20},\quad |R| = \dfrac{s-1}{s+1},\quad \alpha = 1 - |R|^2 = \dfrac{4s}{(s+1)^2}$
(plain: s = 10^((Lmax-Lmin)/20); alpha = 4*s/(s+1)^2)

**Rules of thumb:** s = 1 → α = 1; s = 2 (6 dB) → 0.89; s = 3 (9.5 dB) → 0.75; s → ∞ → α = 0.

**Traps:** use /20 (pressure ratio), not /10. α = 1 − |R|² (not 1 − |R|). The result is the normal-incidence α, not the random-incidence (room) value. Tube length and frequency are not needed once both extrema are known.

**Example:** L_max − L_min = 9 dB → s = 2.818, |R| = 0.476, α = 0.773.

## Table: standing-wave ratio versus absorption coefficient
type: table
keywords: SWR table, standing wave ratio table, alpha from level difference, Lmax minus Lmin table, reflection magnitude table
source: Lecture 4 §7 (computed)

| s = p_max/p_min | L_max − L_min (dB) | ‖R‖ | α = 1 − ‖R‖² |
|---|---|---|---|
| 1 | 0 | 0 | 1.00 |
| 1.5 | 3.5 | 0.20 | 0.96 |
| 2 | 6.0 | 0.333 | 0.889 |
| 3 | 9.5 | 0.50 | 0.75 |
| 4 | 12.0 | 0.60 | 0.64 |
| 5 | 14.0 | 0.667 | 0.556 |
| 10 | 20.0 | 0.818 | 0.331 |
| 20 | 26.0 | 0.905 | 0.181 |

## How to solve: absorption and absorbed power in a standing-wave tube
type: recipe
keywords: absorbed power tube, incident power, reflected power, p_i = (pmax+pmin)/2, W_abs = S pmax pmin / rho c, absorbed sound power level, impedance tube problem
source: Week 4 P4; toolkit T05 blocks C, D

**Recognise it by:** "tube of area S, L_max and L_min measured: find α and the absorbed power (level)".

**Steps:**
1. s = 10^{(L_max − L_min)/20}; |R| = (s−1)/(s+1); α = 1 − |R|².
2. p_max = 20 µPa·10^{L_max/20}, p_min = 20 µPa·10^{L_min/20} (rms).
3. p_i = (p_max + p_min)/2, p_r = (p_max − p_min)/2.
4. W_i = S·p_i²/(ρc), W_r = S·p_r²/(ρc).
5. **W_abs = W_i − W_r = S·p_max·p_min/(ρc) = α·W_i**; L_W = 10 log10(W_abs/10⁻¹²).

**Check:** W_abs = αW_i must agree with step 5. Using rms throughout needs no ½.

**Example:** S = 0.005 m², L_max = 90 dB, L_min = 81 dB: α = 0.773; p_max = 0.632 Pa, p_min = 0.224 Pa; p_i = 0.428 Pa, W_i = 2.23 µW, W_r = 0.51 µW; W_abs = 0.005·0.632·0.224/411.6 = 1.72 µW → L_W = 62.4 dB.

## How to solve: lossy tube with known α and absorbed power (net intensity, maximum SPL)
type: recipe
keywords: net intensity in tube, absorbed power given, alpha given, maximum SPL in tube, incident intensity, reflected intensity, |R| = sqrt(1-alpha), standing wave maximum level
source: Week 4 exam problem A; toolkit T20 block D

**Recognise it by:** "tube of diameter d, the end absorbs W_abs with absorption coefficient α: find the intensity in the tube and the maximum SPL".

**Steps:**
1. S = π(d/2)².
2. Net intensity I_net = W_abs/S (the same at every x in a lossless tube).
3. Incident intensity I_i = I_net/α; reflected I_r = I_i − I_net (travelling back).
4. p_i,rms = √(ρc·I_i); |R| = √(1 − α).
5. p_max = p_i(1 + |R|), p_min = p_i(1 − |R|); L_max = 20 log10(p_max/20 µPa).

**Check:** a strong standing-wave maximum can coexist with a small net intensity when α is small.

**Example:** d = 80 mm (S = 5.03×10⁻³ m²), W_abs = 5 µW, α = 0.4: I_net = 9.95×10⁻⁴ W/m², I_i = 2.49×10⁻³ W/m², p_i = 1.01 Pa, |R| = 0.775, p_max = 1.80 Pa → 99.1 dB (p_min = 0.228 Pa → 81.1 dB).

## How to solve: α from incident and reflected levels
type: recipe
keywords: incident level, reflected level, reflection from levels, alpha from levels, |R| = 10^((Lr-Li)/20), reflected SPL, absorption from dB difference
source: Week 4 MC3; toolkit T05

**Recognise it by:** "incident plane wave L_i dB, reflected wave L_r dB (same medium): find α".

**Steps:**
1. |R| = 10^{(L_r − L_i)/20} (pressure ratio).
2. α = 1 − |R|² (equivalently 1 − 10^{(L_r − L_i)/10}).

**Check:** reflected level = incident + 10 log10(1 − α): α = 0.5 → −3 dB, α = 0.9 → −10 dB, α = 0.99 → −20 dB.

**Example:** L_i = 85 dB, L_r = 79 dB → |R| = 0.501, α = 0.749 (the distractor 1 − |R| = 0.50 forgets the square).

## Net intensity and standing waves (MC facts)
type: concept
keywords: standing wave carries no power, net intensity zero, closed tube, rigid both ends, incident minus reflected, quadrature, reactive field, loud but no power, I_net = I_i(1-|R|^2)
source: Lecture 4 §5, §7; MC types L4

- Net intensity in a plane-wave tube: I_net = (|P_i|² − |P_r|²)/(2ρc) = I_i(1 − |R|²), the same at every position (lossless).
- A tube closed rigidly at both ends (no losses) holds a perfect standing wave: p and u are 90° apart everywhere and the net intensity is zero everywhere, however loud it is.
- The local p²_rms/ρc in a standing wave is not the net intensity; recover incident and reflected amplitudes first.
- Net intensity at the sample = absorbed intensity, not the incident intensity (unless α = 1).
- If the termination transmits sound, 1 − |R|² includes the transmitted part and is not all dissipated as heat.
- The extrema give |R|, α and net power; the phase of R needs the positions of the extrema.

## Traps in impedance, intensity and power
type: trap
keywords: impedance traps, intensity traps, power traps, half factor rms, SWR 10 vs 20, Helmholtz square root, bigger bottle, S squared, 4 pi tube, standing wave intensity
source: MC Bank L4 types; Lecture 4 §8

- Helmholtz f₀ ∝ 1/√V: doubling V lowers f₀ by √2 (to 0.707), not to half. Bigger volume → lower frequency.
- Helmholtz impedance curve has a minimum at f₀ (V shape); the peak-shaped curve is an admittance/velocity response.
- Z_m → Z_a divides by S², not S.
- I = p²_rms/(ρc): putting ½ on an rms pressure halves it (distractor 1.21 mW/m² for 94 dB instead of 2.43).
- SWR from levels uses 10^{ΔL/20}; 10^{ΔL/10} gives a wrong α (6 dB → 0.64 instead of 0.89).
- α = 1 − |R|², not 1 − |R|.
- A loud standing wave can have zero net intensity; p²/ρc at an antinode is not the transported power.
- Tube: W = I·S, never 4πr²I.
- Peak-to-peak excursion → halve before computing a cavity pressure (else +6 dB).
- Litres → m³ and diameter → radius before any area or volume.
