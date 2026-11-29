# 34840 Plane waves, the wave equation and tubes (Lectures 1–2)

## Wave quantities: wavelength, wavenumber, angular frequency
type: formula
keywords: wavelength, lambda, wavenumber, k, angular frequency, omega, period, frequency, c/f, 2 pi f / c, spatial period, rad/m
source: Lecture 1 §3; Week 1 P1

**Use when:** any harmonic wave; first step of almost every problem.

**Formula:** $\omega = 2\pi f,\quad \lambda = \dfrac{c}{f},\quad k = \dfrac{2\pi}{\lambda} = \dfrac{\omega}{c},\quad T = 1/f$
(plain: lambda = c/f, k = 2*pi*f/c, omega = 2*pi*f)

**Symbols:** f in Hz; ω in rad/s; λ in m; k in rad/m; c = 343 m/s in air.

**Rules of thumb:** doubling f halves λ. At 1 kHz in air λ = 0.343 m. A harmonic wave towards +x is p(x,t) = p̂ cos(ωt − kx + φ); at a fixed place it repeats every 1/f, at a fixed time every λ.

**Traps:** k = ω/c, not f/c. 1/k = λ/(2π) is not the wavelength.

**Example:** f = 500 Hz → λ = 343/500 = 0.686 m, k = 2π·500/343 = 9.16 rad/m, ω = 3141.6 rad/s.

**MATLAB:** `lambda = c/f; k = 2*pi*f/c;`

## Travelling waves and the direction of propagation
type: concept
keywords: travelling wave, propagation direction, f(t - x/c), forward wave, backward wave, d'Alembert, e^{-jkx}, e^{+jkx}, particle velocity is not sound speed, longitudinal wave, linear acoustics
source: Lecture 1 §2–3

- Any 1-D field can be written p(x,t) = f₊(t − x/c) + f₋(t + x/c): the first part travels towards +x, the second towards −x.
- In phasor form a +x wave is A e^{−jkx} and a −x wave is A e^{+jkx}. Changing −kx to +kx reverses the direction.
- Sound in air is a longitudinal wave: fluid particles oscillate back and forth along the propagation direction around a fixed position.
- The disturbance travels at c; the particles do not travel with it. Particle velocity u (mm/s) is tiny compared with c (343 m/s).
- Linear acoustics assumes small perturbations: |p| ≪ p₀ (static pressure) and |u| ≪ c.
- Total pressure = static pressure p₀ (≈101.3 kPa) + small acoustic pressure p.
- Doppler: a source moving towards a stationary listener is heard at a higher frequency, moving away at a lower one (wavefront spacing changes).

## The wave equation and the Helmholtz equation
type: formula
keywords: wave equation, Helmholtz equation, Euler equation, continuity equation, conservation of mass, adiabatic, Newton second law, derivation, linearised, del squared
source: Lecture 1 §4, §8

**Use when:** a question asks which equations give the wave equation, or what the Helmholtz equation is.

**Formula:** three linear relations
- Euler (Newton's 2nd law): $\rho_0\,\partial u/\partial t = -\partial p/\partial x$
- Continuity (mass): $\partial\rho'/\partial t = -\rho_0\,\partial u/\partial x$
- Adiabatic gas law: $p = c^2\rho'$, with $c^2 = \gamma p_0/\rho_0$

Combined: $\dfrac{\partial^2 p}{\partial x^2} = \dfrac{1}{c^2}\dfrac{\partial^2 p}{\partial t^2}$; in 3-D $\nabla^2 p = \frac{1}{c^2}\partial^2 p/\partial t^2$.
For one frequency (∂²/∂t² → −ω²): Helmholtz $\nabla^2 P + k^2 P = 0$.
(plain: d2p/dx2 = (1/c^2) d2p/dt2; Helmholtz: d2P/dx2 + k^2 P = 0)

**Euler in phasor form:** jωρU = −dP/dx.

**Traps:** the compression is adiabatic (no heat exchange, γ ≈ 1.4), not isothermal. Products of small perturbations are neglected (linear acoustics).

## How to solve: show that a plane wave satisfies the wave equation
type: recipe
keywords: verify wave equation, prove solution, differentiate plane wave, Ae^{j(wt-kx)}, dispersion relation, k = omega/c, show that, derivation
source: Week 2 P5

**Recognise it by:** "show that p = A e^{j(ωt − kx)} is a solution of the wave equation".

**Steps:**
1. ∂p/∂x = −jk·p, so ∂²p/∂x² = (−jk)²p = −k²p.
2. ∂p/∂t = jω·p, so ∂²p/∂t² = (jω)²p = −ω²p.
3. Insert into ∂²p/∂x² = (1/c²)∂²p/∂t²: −k²p = −(ω²/c²)p.
4. Cancel the common factor p (never zero): the equation holds for all x, t if k² = ω²/c², i.e. **k = ω/c**.

**Check:** the same works for e^{j(ωt + kx)} (backward wave) and for any f(t − x/c).

**Example:** with f = 100 Hz and c = 343 m/s the wave solves the equation only if k = 2π·100/343 = 1.83 rad/m.

## Plane wave: particle velocity from pressure
type: formula
keywords: particle velocity, plane wave, characteristic impedance, rho c, P/rho c, U = P/(rho c), in phase, forward wave, backward wave, sign of velocity, specific impedance
source: Lecture 1 §6; Lecture 2 §1

**Use when:** a single progressive plane wave (no reflection), velocity measured along propagation.

**Formula:** $U = \dfrac{P}{\rho c}$ for a wave towards +x; $U = -\dfrac{P}{\rho c}$ for a wave towards −x.
(plain: U = P/(rho*c))

**Symbols:** P, U peak (or both rms) amplitudes; ρc = 411.6 Pa·s/m (characteristic impedance of air).

**Rules of thumb:** pressure and velocity are in phase in a forward plane wave. 1 Pa ↔ 2.43 mm/s.

**Traps:** not valid in a standing wave (incident + reflected) or close to a small source (spherical near field). Do not divide by √2 if the question asks for the velocity amplitude.

**Example:** P = 2 Pa amplitude → U = 2/411.6 = 4.86 mm/s amplitude (3.44 mm/s rms).

## Plane wave: particle displacement
type: formula
keywords: particle displacement, xi, displacement amplitude, U/(j omega), integrate velocity, micrometre, displacement lags velocity 90 degrees
source: Lecture 1 §6; Week 1 P1.2

**Use when:** displacement of the air particles in a harmonic wave.

**Formula:** $\Xi = \dfrac{U}{j\omega}$, so $|\Xi| = \dfrac{|U|}{\omega} = \dfrac{|P|}{\omega\rho c}$ (plane wave)
(plain: xi = U/(2*pi*f) = P/(2*pi*f*rho*c))

**Rules of thumb:** at fixed pressure the displacement grows as frequency falls (∝ 1/f). Displacement lags velocity by 90°.

**Traps:** amplitudes in the exercises are peak; do not insert √2 unless rms is asked.

**Example:** P = 2 Pa at 250 Hz → U = 4.86 mm/s, |Ξ| = 4.86×10⁻³/(2π·250) = 3.09 µm.

## How to solve: plane-wave numbers (λ, k, u, ξ) from a pressure amplitude
type: recipe
keywords: plane wave problem, wavelength wavenumber velocity displacement, pressure amplitude 1 Pa, particle velocity amplitude, particle displacement amplitude, week 1 problem 1
source: Week 1 P1; toolkit T20 block A

**Recognise it by:** "a plane wave has pressure amplitude X Pa at f Hz; find wavelength, wavenumber, particle velocity and displacement".

**Steps:**
1. λ = c/f; k = 2πf/c.
2. Particle velocity amplitude U = P/(ρc).
3. Displacement amplitude Ξ = U/(2πf).
4. If rms is asked: divide each amplitude by √2.

**Check:** a 1 Pa wave gives u ≈ 2.4 mm/s; displacements are sub-micrometre at 1 kHz.

**Example:** P = 2 Pa, f = 250 Hz, ρc = 411.6: λ = 1.372 m, k = 4.58 rad/m, U = 4.86 mm/s, Ξ = 3.09 µm.

**MATLAB:** `U = P/(rho*c); xi = U/(2*pi*f);`

## Speed of sound and temperature
type: formula
keywords: speed of sound, temperature, kelvin, sqrt T, c = sqrt(gamma R T), 20.05 sqrt T, gas constant, ideal gas, temperature dependence, cold, warm
source: Lecture 1 §7; Week 1 P4

**Use when:** temperature changes, or c in a different gas.

**Formula:** $c = \sqrt{\gamma R_s T} = \sqrt{\gamma p_0/\rho_0}$, with T in kelvin; $\dfrac{c_2}{c_1} = \sqrt{\dfrac{T_2}{T_1}}$
(plain: c = 20.05*sqrt(T_K); c2/c1 = sqrt(T2/T1))

**Symbols:** γ = 1.4, R_s = 287 J/(kg·K) for air; T[K] = T[°C] + 273.15.

**Rules of thumb:** c ≈ 331 m/s at 0 °C, 343 m/s at 20 °C. c depends on temperature, not on static pressure (for an ideal gas).

**Traps:** ratios must use kelvin; c scales with √T, not T.

**Example:** at 10 °C: c = 20.05·√283.15 = 337.4 m/s.

## How to solve: retuning a pipe or instrument (temperature or gas)
type: recipe
keywords: organ pipe, tuning, temperature change, helium, gas, resonance frequency ratio, trumpet, f proportional to c, winter summer, instrument pitch
source: Week 1 P4; Week 2 P2; Lecture 2 §3

**Recognise it by:** "tuned to X Hz at one temperature; what at another?" or "filled with helium/another gas".

**Steps:**
1. The geometry (length) is fixed, so the resonance wavelengths are fixed: f = c/λ.
2. Therefore f₂/f₁ = c₂/c₁.
3. Temperature: c₂/c₁ = √(T₂/T₁) with T in kelvin. Gas: use the given sound speeds.
4. f₂ = f₁·c₂/c₁.

**Check:** colder → lower c → lower pitch (flat). Lighter gas (helium) → much higher pitch.

**Example:** pipe tuned to 220 Hz at 10 °C; at 25 °C: f = 220·√(298.15/283.15) = 225.8 Hz. A gas with c = 500 m/s instead of air (343 m/s) raises every resonance by 500/343 = 1.46.

**MATLAB:** `f2 = f1*sqrt((T2+273.15)/(T1+273.15))`

## Adiabatic compression of a small cavity
type: formula
keywords: adiabatic compression, cavity pressure, volume change, delta V over V, gamma p0, rho c squared, hearing aid, ear canal cavity, closed volume, air spring, compression raises pressure
source: Lecture 1 §7; Week 1 P3; Week 4 P5.2

**Use when:** a small closed volume (much smaller than λ) is compressed by a known volume change; the pressure is uniform inside.

**Formula:** $p = -\gamma p_0\dfrac{\Delta V}{V_0} = -\rho c^2\dfrac{\Delta V}{V_0}$, amplitude $|p| = \gamma p_0\left|\dfrac{\Delta V}{V_0}\right|$
(plain: p = gamma*p0*dV/V  or  p = rho*c^2*dV/V)

**Symbols:** γ = 1.4; p₀ = 101.3 kPa; ρc² = 1.41×10⁵ Pa; ΔV/V dimensionless.

**Rules of thumb:** compression (ΔV < 0) raises the pressure. For a piston of area S moving x: ΔV = S·x.

**Traps:** a percentage must be divided by 100. γp₀ and ρc² differ by about 0.5 %; use the one the question's data fits.

**Example:** ΔV/V = 0.005 % amplitude → |p| = 1.4·101.3×10³·5×10⁻⁵ = 7.09 Pa peak = 5.01 Pa rms = 108.0 dB.

## How to solve: SPL inside a small closed cavity driven by a piston
type: recipe
keywords: cavity SPL, closed box pressure, loudspeaker cabinet internal pressure, hearing aid cavity, peak to peak excursion, piston displacement, volume change, internal sound pressure level
source: Week 1 P3; Week 4 P5.2; Lecture 4 §3

**Recognise it by:** a hearing aid, coupler or loudspeaker cabinet; a volume variation in % or a piston excursion (often "peak-to-peak").

**Steps:**
1. Peak displacement x = (peak-to-peak)/2; piston area S = π(d/2)².
2. Volume amplitude ΔV = S·x (or ΔV/V from the given %).
3. Pressure amplitude p = ρc²·ΔV/V (or γp₀·ΔV/V).
4. p_rms = p/√2; L_p = 20 log10(p_rms/20 µPa).

**Check:** this is the pressure INSIDE the cavity, not the free-field SPL outside. In the lumped (small-cavity) model it does not depend on frequency for a fixed displacement.

**Example:** cone d = 0.2 m (S = 0.0314 m²), 3 mm peak-to-peak (x = 1.5 mm), V = 30 L: p = 1.41×10⁵·0.0314·0.0015/0.03 = 222 Pa peak = 157 Pa rms → 137.9 dB.

**MATLAB:** `p = rho*c^2*S*x/V; Lp = 20*log10(p/sqrt(2)/20e-6)`

## Tube resonance frequencies (ideal tubes)
type: table
keywords: tube resonance, pipe resonance, open-open, closed-closed, closed-open, quarter wave, half wave, organ pipe, odd harmonics, ear canal resonance, nc/2L, (2n-1)c/4L
source: Lecture 2 §3; Lecture 1 §7; Cheat Sheet §1

| Tube ends | Boundary conditions | Resonances |
|---|---|---|
| open–open | pressure node at both ends | f_n = n·c/(2L), n = 1, 2, 3 … |
| closed–closed | velocity node (pressure max) at both ends | f_n = n·c/(2L), n = 1, 2, 3 … |
| closed–open | velocity node / pressure node | f_n = (2n−1)·c/(4L), n = 1, 2, 3 … (odd only) |

**Example:** L = 0.4 m: closed–open 214, 643, 1072 Hz; open–open 429, 858, 1286 Hz.

**Rules:** closed–open has only odd multiples of its fundamental (L = λ/4). Ear canal ≈ 25 mm, closed at the eardrum: c/(4L) ≈ 3.4 kHz (the dip in the hearing threshold). All resonances scale with c (temperature, gas). Real instruments need end corrections; these are ideal models.

**Trap:** using c/(2L) for a closed–open tube gives a resonance it does not have.

## Standing wave in front of a rigid termination
type: formula
keywords: rigid termination, standing wave, hard wall, pressure antinode, velocity node, 2 P cos kx, pressure nodes, lambda/4, node spacing lambda/2, quadrature
source: Lecture 2 §2

**Use when:** plane wave hitting a rigid end (R = +1) at x = 0, incident from x < 0.

**Formula:** $P(x) = 2P_i\cos(kx),\qquad U(x) = -j\dfrac{2P_i}{\rho c}\sin(kx)$
Pressure nodes at distances $d_n = \dfrac{(2n+1)\lambda}{4}$, n = 0, 1, 2 … from the wall.
(plain: |P| = 2*Pi*|cos(k*d)|; nodes at lambda/4, 3*lambda/4, 5*lambda/4 ...)

**Rules of thumb:** the wall is a pressure maximum (antinode) and a velocity node. Nodes are λ/2 apart. Pressure maxima at 0, λ/2, λ …

**Traps:** a pressure-release end (R = −1) has the opposite pattern: P = −2jP_i sin(kx), pressure node at the end. In a perfect standing wave p and u are 90° apart in time and the net intensity is zero.

**Example:** 686 Hz → λ = 0.5 m → nodes at 0.125, 0.375, 0.625 m from the wall.

## How to solve: where is the pressure small in a rigidly terminated tube?
type: recipe
keywords: pressure nodes, pressure minimum position, rigid termination tube, distance from wall, first minimum, standing wave tube, node positions
source: Week 2 P1; Lecture 2 §2

**Recognise it by:** "tube driven at f, rigidly terminated: at which distances is the pressure very small?"

**Steps:**
1. λ = c/f.
2. Rigid end: |P| = 2|P_i||cos(kd)|, d = distance from the wall.
3. cos(kd) = 0 → kd = (2n+1)π/2 → d_n = (2n+1)λ/4.
4. List the first few: λ/4, 3λ/4, 5λ/4 …

**Check:** first node at λ/4, then every λ/2. For a pressure-release end the first node is AT the end and then every λ/2.

**Example:** f = 1500 Hz, c = 343: λ = 0.229 m → nodes at 5.7, 17.2, 28.6 cm.

## How to solve: tube driven by a vibrating end wall (piston), any termination
type: recipe
keywords: driven tube, vibrating wall, piston in tube, tunnel, velocity amplitude, termination, absorber at end, rigid end, water end, standing wave SPL, resonance of tube, A = rho c U0
source: Cheat Sheet §1; toolkit T02

**Recognise it by:** "a wall/piston at the end of a tube or tunnel vibrates with velocity amplitude U₀; the far end is an absorber / rigid / water. Find the SPL at a point."

**Steps:**
1. Put the termination at x = 0 and the vibrating wall at x = −L. k = 2πf/c. Field point x = −L + (distance from the wall).
2. R = (Z_end − ρc)/(Z_end + ρc): absorber α = 1 → R = 0; rigid or water → R ≈ +1; open end → R ≈ −1.
3. Field: P = A(e^{−jkx} + R e^{jkx}), U = (A/ρc)(e^{−jkx} − R e^{jkx}).
4. Velocity condition at the wall U(−L) = U₀: **A = ρcU₀/(e^{jkL} − R e^{−jkL})**.
5. Evaluate |P| at the point, p_rms = |P|/√2, L_p = 20 log10(p_rms/20 µPa).

**Special cases:** R = 0 → pure travelling wave, |P| = ρcU₀ everywhere. R = 1 → A = ρcU₀/(2j sin kL), P = 2A cos(kx); blows up where sin kL = 0 (f = nc/2L, closed–closed resonance).

**Check:** with R ≈ 1 report how close sin kL is to 0; near a resonance the lossless answer is extremely sensitive to c.

**Example:** f = 200 Hz, U₀ = 2 mm/s, L = 10 m, point 4 m from the wall. Absorber: |P| = 411.6·0.002 = 0.823 Pa → 89.3 dB everywhere. Rigid end: k = 3.664, sin kL = −0.874, |A| = 0.471 Pa, |P(−6)| = 2·0.471·|cos(6k)| = 0.942 Pa → 90.5 dB.

## Two coherent waves: adding pressure phasors
type: formula
keywords: two loudspeakers, same tone, phase lag, coherent addition, phasor sum, 2a cos(theta/2), interference, cancellation, antiphase, in phase, superposition
source: Lecture 1 §5; Week 1 P2

**Use when:** two contributions at the same frequency with a known phase difference (same signal, equal paths).

**Formula:** $P_{tot} = P_1 + P_2$; for equal amplitudes a and lag θ: $|P_{tot}| = |a(1 + e^{-j\theta})| = 2a\left|\cos\dfrac{\theta}{2}\right|$
(plain: abs(a + a*exp(-1j*theta)) = 2*a*abs(cos(theta/2)))

**Rules of thumb:** 0° → 2a; 90° → √2·a; 120° → a; 180° → 0. A small departure from 180° leaves a residual ≈ a·(departure in rad).

**Traps:** add complex amplitudes first, then take the magnitude. Adding magnitudes (always 2a) or adding powers (always √2·a) is wrong for coherent sources.

**Example:** two 0.3 Pa amplitudes, 60° lag → |P| = 2·0.3·cos 30° = 0.520 Pa.

**MATLAB:** `abs(a + a*exp(-1j*theta*pi/180))`

## Traps in plane waves and tubes
type: trap
keywords: plane wave traps, tube traps, wrong answers, wavelength upside down, rms velocity, closed-open, kelvin, direction sign, distractor
source: MC Bank L1, L2 (types only); Lecture 1, 2

- λ = c/f, not f/c. 1/k = c/(2πf) is not the wavelength.
- Asked for a velocity **amplitude**: U = P/ρc with P the amplitude; dividing by √2 gives the rms (a distractor).
- Dividing by c only (forgetting ρ) gives a velocity 1.2× too large.
- In a plane wave towards +x, p and u are in phase (0°). 90° is the displacement–velocity relation or the monopole near field. 180° is a wave travelling towards −x.
- c ∝ √T in kelvin; scaling with T itself or with °C is wrong.
- Closed–open tube: fundamental c/(4L) and only odd multiples; c/(2L) is the open–open answer.
- First pressure node in front of a rigid wall is λ/4 (not 0 and not λ/2).
- Static pressure p₀ does not change c of an ideal gas; it is often distractor data.
