# 34870 Analogies: impedance and mobility (oral topic 1)

## Explain: why electro-mechano-acoustic analogies work
type: concept
keywords: analogy, analogies, why analogies, lumped element, equivalent circuit, constitutive equations, network variables, explain analogies, oral topic 1, PDE to ODE
source: Lecture 1 §2; Lecture 3 §1; Oral Topic 01

- An analogy represents a mechanical or acoustic system by an electrical circuit that obeys the same equations.
- It works because the domains have the same kind of constitutive equations: a mass obeys f = M du/dt just as an inductor obeys v = L di/dt.
- Electrical engineering already has powerful tools (Kirchhoff, impedances, Thévenin/Norton, LTspice), and all of them transfer once the system is a circuit.
- A common framework lets one circuit hold several domains at once, e.g. a whole microphone or loudspeaker.
- A lumped element is a distributed object approximated as one ideal element with its property concentrated at a point: the PDE collapses to an ODE.
- An equivalent circuit is a network of lumped elements: a linear system of ODEs, solved with the jω method as algebra.
- It only holds while every part is much smaller than the wavelength (l < λ/10), the elements are homogeneous and idealised, and the amplitudes are small (linear).

## Network variables, power and impedance in the three domains
type: table
keywords: network variables, across variable, through variable, force, velocity, pressure, volume velocity, power, impedance, admittance, mobility, units, kg/s, Pa·s/m³, power conjugate
source: Lecture 1 §4, §6; Oral Question Bank Topic 1 E1

Each domain has an across and a through variable whose product is power (power-conjugate pair).

| | Electrical | Mechanical | Acoustic |
|---|---|---|---|
| potential variable | voltage v (V) | force f (N) | pressure p (Pa) |
| kinetic variable | current i (A) | velocity u (m/s) | volume velocity U (m³/s) |
| power | v·i (W) | f·u (W) | p·U (W) |
| impedance | Z = v/i (Ω) | Z_M = f/u (N·s/m = kg/s) | Z_A = p/U (Pa·s/m³ = kg/(m⁴·s)) |
| admittance / mobility | Y = i/v (S) | Y_M = u/f (s/kg) | U/p (m³/(Pa·s)) |

**Rules of thumb:** with complex amplitudes (phasors), time-averaged power is $P = \tfrac12\mathrm{Re}\{f u^*\}$ (plain: P = 0.5*Re(f*conj(u))), with peak amplitudes. Acoustics in this course is always drawn in the impedance analogy: p ↔ voltage, U ↔ current.

**Traps:** "network mapping ≠ impedance mapping": which variable you call across decides the circuit, so always say which analogy you use.

## Element mapping: impedance analogy vs mobility analogy
type: table
keywords: impedance analogy, mobility analogy, through-across analogy, admittance analogy, mass inductor, mass capacitor, compliance capacitor, compliance inductor, damper resistor, 1/R_M, dual, element table
source: Lecture 1 §6; Lecture 2 §1; Lecture 4 §1

| Element | Impedance analogy (IA): f ↔ v, u ↔ i | Mobility analogy (MA): u ↔ v, f ↔ i |
|---|---|---|
| mass M_M (kg) | inductor L = M_M | capacitor C = M_M, always to ground |
| compliance C_M = 1/k (m/N) | capacitor C = C_M | inductor L = C_M |
| damper R_M (N·s/m) | resistor R = R_M | resistor 1/R_M (a conductance R_M) |
| force source | voltage source | current source |
| velocity source | current source | voltage source |
| acoustic mass M_A (kg/m⁴) | inductor | (acoustics stays in IA) |
| acoustic compliance C_A (m⁵/N) | capacitor to ground | (acoustics stays in IA) |
| acoustic resistance R_A | resistor | (acoustics stays in IA) |

**Rules of thumb:** the course default is mobility for mechanics and impedance for acoustics, because then the mechanical circuit looks like the sketch and the voice coil becomes a transformer.

**Traps:** mass and compliance swap places between the two analogies. This swap is the most common source of confusion: check which analogy a circuit uses before reading values. Never write electrical units (H, F) on mechanical elements.

## Explain: the impedance analogy and the mobility analogy
type: concept
keywords: explain impedance analogy, explain mobility analogy, difference between analogies, series parallel, mesh node, Kirchhoff, same velocity in series, mass to ground, inertial frame, oral topic 1
source: Lecture 2 §1, §3; Oral Topic 01; Board Derivations D1; Oral Question Bank Topic 1 E3, F3

- Impedance analogy (IA): force ↔ voltage, velocity ↔ current. A mass is an inductor, a compliance a capacitor, a damper a resistor.
- In the IA, elements that share one velocity are in series, and the circuit is solved with Kirchhoff's voltage law around a loop (forces add).
- Mobility analogy (MA): velocity ↔ voltage, force ↔ current. A mass is a capacitor, a compliance an inductor, a damper a conductance 1/R_M.
- In the MA, elements that share one velocity hang from the same node, and the circuit is solved with the node law (forces split between branches).
- In the MA a mass always has one terminal on ground, because its velocity is measured against the inertial frame (Newton's law uses absolute acceleration); ground is that frame.
- The MA circuit has the same topology as the mechanical sketch; the IA circuit is its dual.
- Both give identical answers. They are dual circuits: across ↔ through, series ↔ parallel, mesh ↔ node, L ↔ C, R ↔ 1/R, Z ↔ Y.

## How to derive: impedance of a mass-spring-damper (both analogies)
type: recipe
keywords: derive, mass spring damper, 1-DOF, single degree of freedom, Z_M, mechanical impedance, Newton, Hooke, board derivation D1, both analogies, draw circuit
source: Lecture 2 §3; Board Derivations D1

**Recognise it by:** "derive the impedance of a mass on a spring with damping and draw it in both analogies".

**Steps:**
1. Sketch: mass M on a spring C (= 1/k) and damper R, both fixed to a rigid wall; force f on the mass. Mark the wall as zero velocity (ground).
2. Newton on the mass: $f = M\dot u + R u + \frac{1}{C}\int u\,dt$ (spring force x/C, damper force R·u).
3. jω method: $\dot u \to j\omega u$, $\int u\,dt \to u/(j\omega)$.
4. Result: $Z_M = f/u = j\omega M + R + \dfrac{1}{j\omega C}$ (plain: Z_M = j*w*M + R + 1/(j*w*C)).
5. IA: one velocity through all three, so a series L-R-C loop driven by a voltage source f.
6. MA: $Y_M = u/f = 1/(j\omega M) \,\|\, j\omega C \,\|\, 1/R$ as parallel admittances: current source f into one node, mass = capacitor to ground, spring = inductor to ground, damper = resistor 1/R to ground.
7. Check: both circuits give the same u for the same f.

**Check:** at DC Z_M → ∞ (the spring holds), at high frequency Z_M ≈ jωM.

## Resonance frequency, Q and bandwidth of a series resonator
type: formula
keywords: resonance frequency, natural frequency, f0, omega0, quality factor, Q, bandwidth, -3 dB bandwidth, half power, mechanical resonator, series resonance
source: Lecture 2 §3; Board Derivations D2; Lecture 4 §4b

**Use when:** a series M–R–C (mechanical impedance analogy, or acoustic mass + resistance + compliance carrying one flow).

**Formula:** $\omega_0 = \dfrac{1}{\sqrt{MC}}$, $Q = \dfrac{\omega_0 M}{R} = \dfrac{1}{R}\sqrt{\dfrac{M}{C}}$, bandwidth $\Delta f = f_0/Q$
(plain: f0 = 1/(2*pi*sqrt(M*C)); Q = sqrt(M/C)/R; BW = f0/Q)

**Symbols:** M in kg, C in m/N, R in N·s/m (acoustic: kg/m⁴, m⁵/N, Pa·s/m³).

**Rules of thumb:** at f0 the reactances cancel, |Z| = R (minimum) and the phase is 0°. Larger R → lower Q, wider and lower peak. The −3 dB points satisfy f_a·f_b = f0² and f_b − f_a = f0/Q.

**Traps:** C is the compliance 1/k, not the stiffness. f0 uses 2π: ω0 is in rad/s.

**Example:** M = 25 g, k = 2000 N/m (C = 5·10⁻⁴ m/N), R = 0.8 N·s/m → f0 = 1/(2π√(0.025·5·10⁻⁴)) = 45.0 Hz, Q = √(0.025/5·10⁻⁴)/0.8 = 8.84, BW = 5.1 Hz.

**MATLAB:** `f0 = 1/(2*pi*sqrt(M*C)); Q = sqrt(M/C)/R`

## How to derive: Q and the −3 dB bandwidth of a resonator
type: recipe
keywords: derive Q, derive bandwidth, half-power points, quality factor derivation, board derivation D2, stiffness controlled, mass controlled, phase
source: Board Derivations D2

**Recognise it by:** "show that Q = ω0 M/R and that the bandwidth is f0/Q".

**Steps:**
1. Write $Z_M = R + j(\omega M - 1/(\omega C))$.
2. Reactance zero at $\omega_0 = 1/\sqrt{MC}$: |Z_M| minimum = R, phase 0 → resonance.
3. Below ω0 the term 1/(ωC) wins: phase −90°, stiffness-controlled. Above ω0 the term ωM wins: phase +90°, mass-controlled.
4. Half power (−3 dB in velocity for force drive) where |X| = R: $\omega M - 1/(\omega C) = \pm R$.
5. Subtract the two roots: $\Delta\omega = \omega_2 - \omega_1 = R/M$.
6. $Q = \omega_0/\Delta\omega = \omega_0 M/R = \frac{1}{R}\sqrt{M/C}$; bandwidth in Hz = f0/Q.
7. Anti-resonance is the dual: a parallel resonance with |Z| maximum, phase through 0.

**Check:** Q is dimensionless; high Q = sharp, lightly damped peak.

## Explain: resonance and anti-resonance
type: concept
keywords: resonance, anti-resonance, antiresonance, impedance minimum, impedance maximum, parallel resonance, series resonance, phase zero crossing, tuned absorber, explain resonance, oral topic 1
source: Oral Topic 01; Oral Question Bank Topic 1 E4, F1, F2; Lecture 2 §7

- Resonance is where the reactances cancel and the impedance seen by the source is a minimum, equal to the resistance, with phase 0°: the system is easy to move.
- Anti-resonance is the dual, a parallel resonance: the impedance is a maximum and the source can hardly move the driven point.
- Resonance is a property of the impedance. Find it from the zero crossing of the impedance phase (or a Nyquist plot) on a fine frequency grid, not from the visual peak of a velocity curve.
- For a force-driven 1-DOF resonator the velocity peaks at f0 with u = f/R; driven by a velocity source, the force needed dips at f0.
- In a two-mass system (two masses joined by a soft spring) you get resonance – anti-resonance – resonance. At the anti-resonance the second mass and link spring act as a tuned absorber: the driven mass stands still while the other swings in anti-phase.
- Lab A part 1 (soft link): resonance 51.2 Hz (both masses move together), anti-resonance 1.29 kHz (|Z_M| = 334 N·s/m), second resonance 1.79 kHz (masses move against each other).
- An undamped anti-resonance has infinite Q in the ideal model; in reality it is limited by the losses that were neglected.

## Explain: stiffness-, damping- and mass-controlled regions
type: concept
keywords: stiffness controlled, damping controlled, resistance controlled, mass controlled, compliance controlled, frequency regions, velocity response, force drive, phase lead lag, control region
source: Lecture 4 §3 (Problem 4.3e); Board Derivations D2; Oral Question Bank Topic 4 F2

- For a force-driven series resonator $u = f/Z_M$ with $Z_M = j\omega M + R + 1/(j\omega C)$.
- Below f0 the compliance dominates: $u \approx j\omega C f$. Velocity rises 20 dB/decade and leads the force by 90°; displacement x = Cf is flat (stiffness-controlled).
- At f0 mass and spring cancel: u = f/R, in phase with the force (damping-controlled). The whole force goes into the damper.
- Above f0 the mass dominates: $u \approx f/(j\omega M)$. Velocity falls 20 dB/decade and lags by 90°; acceleration a = f/M is flat (mass-controlled).
- A transducer is flat where its output quantity is flat: the condenser mic outputs displacement → stiffness-controlled; the dynamic mic outputs velocity → damping-controlled; the loudspeaker's far-field pressure follows acceleration → mass-controlled.
- Driving with a velocity source instead gives the dual picture: the force needed is a minimum at f0.

## How to solve: force-driven mass-spring-damper numbers
type: recipe
keywords: mass on a spring, force driven, velocity response, resonance frequency, Q, velocity at resonance, impedance magnitude, phase, loudspeaker-like parameters, numerical example
source: Lecture 2 §8 (Problem 2.2); Board Derivations D1–D2

**Recognise it by:** mass in g, spring stiffness k in N/m, damping in N·s/m, a force amplitude; "find f0, Q and the velocity".

**Steps:**
1. Convert: M in kg, C_M = 1/k in m/N.
2. f0 = 1/(2π√(M·C_M)).
3. Q = √(M/C_M)/R_M.
4. At any f: ω = 2πf, $Z_M = R + j(\omega M - 1/(\omega C))$, |u| = |f|/|Z_M|, phase of u = −phase of Z_M.
5. At f0: |u| = f/R_M (maximum velocity).

**Check:** phase of Z_M near −90° well below f0 and +90° well above.

**Example:** M = 25 g, k = 2000 N/m, R = 0.8 N·s/m, f = 5 N peak. C = 5·10⁻⁴ m/N, f0 = 45.0 Hz, Q = 8.84, u(f0) = 5/0.8 = 6.25 m/s. At 10 Hz: |Z_M| = 30.3 N·s/m, phase −88.5°, |u| = 0.165 m/s. At 100 Hz: |Z_M| = 12.6 N·s/m, phase +86.3°, |u| = 0.398 m/s.

**MATLAB:** `w=2*pi*f; Z = R + 1j*(w*M - 1./(w*C)); u = F./Z;`

## How to solve: build a mechanical and an acoustic resonator equal to an electrical one
type: recipe
keywords: translate between domains, equivalent mechanical resonator, equivalent acoustic resonator, same impedance, element values, series RLC, Problem 1.3, domain conversion
source: Lecture 1 §8 (Problem 1.3); Lecture 1 §6

**Recognise it by:** "find mechanical and acoustical element values that give the same impedance as this series RLC".

**Steps:**
1. Electrical series R-L-C: $Z = R + j\omega L + 1/(j\omega C)$, f0 = 1/(2π√(LC)), Q = √(L/C)/R.
2. Mechanical, impedance analogy: same numbers, new units: M_M = L (kg), C_M = C (m/N), R_M = R (N·s/m). Mass, spring and damper share one velocity (series).
3. Acoustic, impedance analogy: M_A = L (kg/m⁴), C_A = C (m⁵/N), R_A = R (Pa·s/m³).
4. Optionally turn values into geometry: tube with ρl/S = M_A, box with V = C_A·ρc².
5. f0 and Q are identical in all three domains.

**Example:** L = 10 mH, C = 10 µF, R = 2 Ω → f0 = 503 Hz, Q = 15.8. Mechanical: M_M = 0.01 kg = 10 g, C_M = 10⁻⁵ m/N, R_M = 2 N·s/m. Acoustic: M_A = 0.01 kg/m⁴, C_A = 10⁻⁵ m⁵/N, R_A = 2 Pa·s/m³ (same f0 = 503 Hz).

**Traps:** in LTspice the value typed into an L or C is the number only; the unit meaning changes with the domain.

## How to convert an impedance-analogy circuit to its mobility dual
type: recipe
keywords: dual circuit, graphical conversion, impedance to mobility, mesh to node, duality, convert analogy, Problem 2.1, dot method
source: Lecture 1 §4; Lecture 2 §4 (Problem 2.1); Lecture 4 §1 pop quiz

**Recognise it by:** "convert this impedance-analogy circuit into the mobility analogy" or the reverse.

**Steps:**
1. Put a node inside every mesh (loop) of the given circuit, plus one node outside = ground.
2. For every element shared by two meshes, draw its dual between the two corresponding nodes.
3. Swap each element for its dual: L ↔ C, R ↔ 1/R (conductance), voltage source ↔ current source.
4. Mechanically: in the new MA circuit each mass sits as a capacitor from its velocity node to ground.
5. Check the result: series ↔ parallel, Σv = 0 per mesh ↔ Σi = 0 per node, and the same velocity for the same force.

**Example:** IA series loop f → M → C → R → ground becomes MA: current source f into node u, with capacitor M, inductor C and resistor 1/R from u to ground in parallel.

**Traps:** units change in LTspice when building the dual (a 1 Ω resistor becomes a 1 S conductance, typed as 1/R). Don't copy component values across without converting.

## Real sources: Thévenin and Norton in mechanics and acoustics
type: formula
keywords: real source, Thevenin, Norton, output impedance, force source, velocity source, pressure source, volume velocity source, source conversion, Lorentz force source
source: Lecture 2 §6; Lecture 3 §6

**Use when:** a source has finite internal impedance, or a force source must be converted to a velocity source.

**Formula:** impedance analogy $f_{Th} = Z_0\,u_{No}$; mobility analogy $u_{Th} = Y_0\,f_{No}$; acoustic $p_{Th} = Z_0\,U_{No}$.
(plain: f_Th = Z0*u_No; u_Th = Y0*f_No; p_Th = Z0*U_No)

**Symbols:** Z0 output impedance (N·s/m or Pa·s/m³), Y0 = 1/Z0.

**Rules of thumb:** ideal force source = voltage source in IA (fixed f, any u). Ideal velocity source = fixed u, any f (external vibration, a stiff rotating drive). Ideal pressure source ↔ voltage source; ideal volume-velocity source ↔ current source (a piston, a port; a loudspeaker membrane depending on regime). Lorentz force, Coulomb force and the inverse piezo effect are force sources.

**Example:** velocity source 0.1 m/s in parallel with Z0 = 10 N·s/m (Norton) = force source 1 N in series with 10 N·s/m (Thévenin).

## Explain: limits of analogies and lumped models
type: concept
keywords: limits, limitations, lumped model validity, wavelength, lambda/10, kl, homogeneous, linear, small amplitude, distributed model, transmission line, FEM, BEM, when lumped breaks
source: Lecture 1 §2; Lecture 3 §1, §4; Oral Question Bank Topic 1 E2

- Every element must be much smaller than the wavelength, in practice l < λ/10 (kl ≲ 0.6; the oral notes use kl ≲ 0.3 for acoustic elements), so pressure or velocity is uniform over it.
- Element properties must be homogeneous, and behaviour idealised: no parasitics; incompressible, massless or lossless as the element requires; rigid walls and rigid masses.
- The system must be linear, i.e. small amplitudes (transducers like the condenser mic are only linearised around a bias).
- Losses must be lumpable into resistors; porous materials usually need fitted, frequency-dependent models.
- A lumped element is 0-dimensional: it cannot show wave propagation or arrival-time differences.
- Beyond the limits: distributed models (transmission line, two-port ABCD transfer matrix) or numerical FEM/BEM.
- Example: a 100 mm pipe is lumped only below about 344 Hz (λ/10 = 0.1 m at c = 344 m/s).

## The jω method: time domain to frequency domain
type: formula
keywords: j omega method, phasor, complex amplitude, differentiation, integration, frequency domain, time harmonic, Euler, e^{jωt}, sign convention
source: Lecture 1 §3

**Use when:** turning any ODE of the course (mass, spring, damper, tube, cavity) into algebra.

**Formula:** with $x(t) = \mathrm{Re}\{\underline{x}\,e^{j\omega t}\}$: $\frac{d}{dt} \to j\omega$, $\int dt \to \frac{1}{j\omega}$, sums stay sums.
(plain: d/dt -> j*w ; integral -> 1/(j*w); w = 2*pi*f)

**Symbols:** ω = 2πf in rad/s; phasor $\underline{x} = A e^{j\varphi}$ with A the peak amplitude.

**Rules of thumb:** the course uses $e^{j\omega t}$ (so an outgoing wave is $e^{j(\omega t - kr)}$); phase rotates counter-clockwise. Mass: f = jωMu. Spring: f = u/(jωC). dB: 20 log10 for amplitude ratios, 10 log10 for power ratios, always with a reference.

**Traps:** ω vs f (factor 2π). RMS depends on the waveform; for a sine, rms = peak/√2.

## Traps: analogies and resonators (lost points in Lab A)
type: trap
keywords: common mistakes, traps, resonance velocity peak, units, powers of ten, LTspice prefixes, electrical units on mechanical elements, magnitude and phase, mass to ground, analogy swap
source: Oral Topic 01 Traps; Oral Question Bank Topic 1; Quiz feedback

- "Resonance = the peak of the velocity plot" is wrong as a definition. Resonance is the impedance minimum (series) or maximum (parallel, anti-resonance); read the phase zero crossing.
- Showing only the magnitude is incomplete: always give magnitude and phase.
- Writing "112.5p m⁵/N" or "10m kg" is wrong style; write powers of ten: 1.125·10⁻¹⁰ m⁵/N, 0.01 kg.
- Writing H or F on a mechanical mass or spring is wrong; use kg, m/N, N·s/m (acoustic: kg/m⁴, m⁵/N, Pa·s/m³).
- "Mass = inductor" is only true in the impedance analogy. In the mobility analogy the mass is a capacitor to ground.
- In the mobility analogy the damper is 1/R_M, not R_M.
- Forgetting to ground the mass (MA) or the zero-velocity wall: the reference must be shown explicitly.
- A coarse frequency sweep can miss or clip a sharp resonance; refine the grid near it.
