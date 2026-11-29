# Lecture 8 — Loudspeakers (34840 version: forces, Z_M and the monopole formula)

## Loudspeaker as a volume-velocity source: monopole or dipole
type: concept
keywords: loudspeaker, volume velocity source, monopole, dipole, enclosure, box, infinite baffle, bare driver, front and back cancel, why loudspeakers have boxes, radiation load small
source: Lecture 8 §1–2; Lecture 5 §9

- The driver's internal mechanical impedance is much larger than the air's radiation impedance, so the cone moves with the same volume velocity Q = S·U whatever the load (room, wall, baffle). It is a volume-velocity source.
- Low frequency (ka ≪ 1), without enclosure: front and back radiate in antiphase → dipole, output ∝ f⁴ and cos θ, very little bass.
- Low frequency, with a closed box or an infinite baffle: only the front radiates → monopole, much more output.
- High frequency (ka > 1), either case: (1) directivity, because the diaphragm is no longer small; (2) diaphragm break-up (the cone stops moving as one piece).
- Pressure follows the cone's acceleration: p ∝ ωQ = S × acceleration. A flat response needs constant acceleration, so velocity ∝ 1/f and displacement ∝ 1/f².
- Parts: magnet and pole pieces concentrate flux in an air gap; voice coil in the gap glued to the diaphragm (cone + dust cap); spider and surround are the suspension spring K.

## Far-field pressure of a small driver: 2π (baffle) or 4π (free space)
type: formula
keywords: loudspeaker pressure, baffled monopole, infinite baffle, free space, small box, volume velocity, p = rho omega Q/(2 pi r), 4 pi r, half space, sound power of loudspeaker
source: Lecture 8 §2; Cheat Sheet §7; toolkit T08 steps 4–5

**Use when:** ka ≪ 1 (a = cone radius), far field.

**Formula:** $|\hat p(r)|=\dfrac{\rho\omega|Q|}{\Omega\,r}$, Ω = 2π in an infinite baffle (or flush in a large wall), Ω = 4π for a small closed box in free space
(plain: p = rho*w*Q/(Omega*r))

**Power:** $W=\Omega r^2\dfrac{|\hat p|^2}{2\rho c}=\dfrac{\rho ck^2|Q|^2}{2\Omega}$ (peak values).

**Rules of thumb:** moving the same driver (same Q) from free space into a baffle: pressure ×2 (+6 dB), power ×2 (+3 dB). The 2π is the baffle's mirror image (pressure doubling).

**Traps:** "infinite baffle" → 2π; "free space" / small speaker in the air → 4π. Q here is peak volume velocity; SPL needs p/√2.

**Example:** |Q| = 10⁻³ m³/s at 100 Hz in a baffle, r = 2 m: |p| = 1.2·628.3·10⁻³/(2π·2) = 0.060 Pa peak, 0.0424 Pa rms = 66.5 dB.

**MATLAB:** `p = rho*w*abs(Q)/(Omega*r)`

## How to solve: SPL, intensity and power of a speaker from one measured SPL
type: recipe
keywords: loudspeaker sound power from SPL, Bluetooth speaker, infinite baffle speaker, intensity level, L_I, L_W, amplitude to rms, hemisphere, sphere, distance scaling
source: Week 8 P1–P2; toolkit T06 block E

**Recognise it by:** "a small speaker gives pressure amplitude X Pa (or Y dB) at r₁; find L_p and L_I at r₂, the radiated power and L_W", in free space or in an infinite baffle.

**Steps:**
1. Check ka ≪ 1 (monopole). Decide Ω: free space 4π, infinite baffle 2π.
2. Amplitude → rms: p_rms = |p|/√2.
3. New distance: p_rms(r₂) = p_rms(r₁)·r₁/r₂, or L(r₂) = L(r₁) + 20 log10(r₁/r₂).
4. I = p_rms²/ρc (valid at any distance for a monopole); L_I = L_p − 0.12 dB.
5. W = Ω r²·I (same at any r). L_W = 10 log10(W/10⁻¹²).

**Check:** using 4π in a baffle problem gives W twice too large (+3 dB).

**Example (free space):** amplitude 0.2 Pa at 1 m: p_rms = 0.141 Pa; at 0.5 m 0.283 Pa → 83.0 dB, L_I = 82.9 dB; W = 4π·0.141²/411.6 = 0.611 mW, L_W = 87.9 dB.
**Example (baffle):** 72 dB at 3 m, a = 4 cm, 60 Hz (ka = 0.044): at 1 m 81.5 dB, p_rms = 0.239 Pa, L_I = 81.4 dB, W = 2π·0.239²/411.6 = 0.871 mW, L_W = 89.4 dB (92.4 dB with the wrong 4π).

**MATLAB:** `W = Omega*r^2*p_rms^2/(rho*c)`

## Driver chain: voltage → force → velocity → volume velocity
type: formula
keywords: moving coil, voice coil, force factor Bl, Re, mechanical impedance Z_M, resonance frequency fs, total damping Rt, Qt, suspension stiffness K, moving mass M, equation of motion
source: Lecture 8 §3, §6; toolkit T08 steps 2–3

**Chain:** $\hat\imath\approx\hat e_g/R_e$, $\hat F=Bl\,\hat\imath$, $\hat U=\hat F/Z_M$, $\hat Q=S\hat U$, S = πa²
**Mechanical impedance:** $Z_M=R_t+j\left(\omega M-\dfrac{K}{\omega}\right)$
**Resonance and Q:** $f_s=\dfrac1{2\pi}\sqrt{K/M}$, $\quad Q_t=\dfrac{\sqrt{KM}}{R_t}$
(plain: Q = S*Bl*e/(Re*abs(Rt + 1j*(w*M - K/w))))

**Symbols:** e_g amplifier voltage (use peak = √2·rms); R_e coil DC resistance (Ω); Bl force factor (T·m); M moving mass incl. air load (kg); K suspension stiffness (N/m); R_t total damping (N·s/m).

**R_t includes electrical damping:** the back-EMF Bl·U drives a current through R_e that brakes the cone like a resistance (Bl)²/R_e. R_t = R_m + (Bl)²/R_e. Do not add (Bl)²/R_e again if R_t is called "total".

**Regions:** f ≪ f_s stiffness controlled (U ≈ Fjω/K); f = f_s resistance controlled (U = F/R_t); f ≫ f_s mass controlled (U ≈ F/(jωM)).

**Example:** M = 15 g, K = 2500 N/m, R_t = 3 N·s/m: f_s = 65.0 Hz, Q_t = 2.04.

## Mass-controlled region: the flat response formula
type: formula
keywords: mass controlled, flat frequency response, above resonance, rho S Bl e/(2 pi r Re M), frequency independent, sensitivity, efficiency, Bl/(Re M), woofer design
source: Lecture 8 §3; Week 8 P3.1; toolkit T08 step 7

**Use when:** well above resonance (f ≫ f_s), below beaming/break-up, ka small.

**Formula:** $|\hat p(r)|\approx\dfrac{\rho\,S\,Bl\,\hat e_g}{\Omega\,r\,R_e\,M}$ (Ω = 2π baffle, 4π free box), $\quad|\hat Q|=\dfrac{S\,Bl\,\hat e_g}{\omega R_eM}$
(plain: p = rho*S*Bl*e/(Omega*r*Re*M))

**Why flat:** Q ∝ 1/ω (mass-controlled velocity) and p ∝ ωQ, so the ω cancels. Three times the frequency → a third of the Q → the same p.

**Design reading:** high output needs large S, large Bl, small M, small R_e. A bigger magnet raises Bl, but a longer coil raises R_e and M.

**Traps:** only valid well above f_s; near or below f_s use the full Z_M. Use peak voltage (√2·rms) with peak p, or rms with rms consistently.

**Example:** Bl = 6 T·m, R_e = 6 Ω, a = 8 cm (S = 0.0201 m²), M = 30 g, 2.83 V rms, baffle, r = 1 m: |p| = 1.2·0.0201·6·4.0/(2π·1·6·0.03) = 0.512 Pa peak → 85.2 dB. Q = 2.13×10⁻³ m³/s at 200 Hz, 0.71×10⁻³ at 600 Hz.

**MATLAB:** `p = rho*S*Bl*e_hat/(Omega*r*Re*M)`

## How to solve: driver specs + voltage → volume velocity, SPL and power
type: recipe
keywords: loudspeaker problem, voice coil driver, Re Bl M K Rt given, voltage drive, volume velocity, sound pressure at distance, radiated power, infinite baffle, rms voltage
source: toolkit T08; Week 8 P3; old-exam problem type (part 1)

**Recognise it by:** "a driver with R_e, Bl (or B and l), M, K, R_t, radius a, in an infinite baffle, driven by U V rms at f Hz: find Q, the pressure at r and the radiated power".

**Steps:**
1. S = πa², ω = 2πf, k = ω/c; check ka < 1 (monopole on a plane). ê = √2·e_rms.
2. Z_M = R_t + j(ωM − K/ω); |Z_M|.
3. F = Bl·ê/R_e; |U| = F/|Z_M|; |Q| = S|U|.
4. |p| = ρω|Q|/(2πr) (4πr if free-field box). L_p = 20 log10(|p|/√2/20 µPa).
5. W = 2πr²|p|²/(2ρc) = ρck²|Q|²/(4π) (baffle).
6. Optional: excursion |x| = |U|/ω; f_s = √(K/M)/2π.

**Check:** if f ≫ f_s, |p| ≈ ρS Bl ê/(2πrR_eM). Bl = B·l if given separately.

**Example:** R_e = 6 Ω, Bl = 5 T·m, M = 15 g, K = 2500 N/m, R_t = 3 N·s/m, a = 5 cm, 2 V rms, 250 Hz, baffle, r = 3 m: S = 7.85×10⁻³ m², ka = 0.23, Z_M = 3 + j21.97 (|Z_M| = 22.17), F = 2.357 N, |U| = 0.106 m/s, |Q| = 8.35×10⁻⁴ m³/s, |p| = 0.0835 Pa → 69.4 dB, W = 0.479 mW (86.8 dB). Excursion 0.068 mm.

**MATLAB:** toolkit T08 (fill the GIVEN block).

## How to solve: SPL near and below resonance (full Z_M)
type: recipe
keywords: below resonance, near resonance, stiffness controlled, spring wins, mass wins, second order high pass, 12 dB per octave, SPL at low frequency, full mechanical impedance, compare with mass-controlled
source: Week 8 P3.2; Lecture 8 §6

**Recognise it by:** the same driver now "with suspension stiffness K and damping R_t": SPL at a low frequency (near/below f_s) and a higher one.

**Steps:**
1. For each f: ωM and K/ω. Which is larger tells mass or spring control.
2. |Z_M| = √(R_t² + (ωM − K/ω)²).
3. |Q| = S·Bl·ê/(R_e|Z_M|); |p| = ρω|Q|/(Ωr); L_p.
4. Compare with the mass-controlled level ρS Bl ê/(ΩrR_eM).

**Check:** far above f_s the two agree within a fraction of a dB. Below f_s the level falls toward 12 dB/octave. f_s = √(K/M)/2π.

**Example:** Bl = 6, R_e = 6 Ω, a = 8 cm, M = 30 g, 2.83 V rms, baffle, r = 1 m, K = 4000 N/m, R_t = 15 N·s/m (f_s = 58.1 Hz, Q_t = 0.73). 25 Hz: ωM = 4.71, K/ω = 25.5 (spring wins), |Z_M| = 25.6 → |p| = 0.094 Pa → 70.5 dB (14.7 dB below the flat 85.2 dB). 250 Hz: ωM = 47.1, K/ω = 2.55, |Z_M| = 47.0 → 85.2 dB (mass controlled).

**MATLAB:** `ZM = Rt + 1j*(w*M - K/w); p = rho*w*S*Bl*e_hat/(Re*abs(ZM))/(Omega*r)`

## Loudspeaker frequency regions and slopes
type: concept
keywords: loudspeaker frequency response, below resonance 12 dB per octave, mass controlled flat, beaming, break-up, high frequency, low frequency limit, second order high pass, fs lowest frequency
source: Lecture 8 §4–6; MC type

- Pressure response (baffle): $p\propto\dfrac{\omega^2}{\omega^2-j\omega R_t/M-\omega_0^2}$ — a second-order high-pass.
- Below f_s: stiffness controlled, velocity ∝ ω, acceleration ∝ ω², SPL falls 12 dB per octave.
- Around f_s: resistance (damping) controlled; Q_t sets the shape (Q_t < 0.7 no peak).
- Above f_s: mass controlled, flat on-axis SPL. f_s is the lowest frequency the driver produces "with ease".
- Higher still (ka > 1): the cone beams (off-axis output falls, power response falls) while the on-axis response stays flat for an ideal piston.
- Highest: break-up — bending waves on the cone give peaks and dips and irregular polar patterns. The Rayleigh integral still applies with the real U(r, φ) but needs FEM.
- A closed box keeps 12 dB/octave below its (raised) resonance; a vented box falls 24 dB/octave below f_B.

## Cone excursion
type: formula
keywords: excursion, displacement, cone displacement, x = U/(j omega), 1/f^2, bass needs excursion, Xmax, subwoofer large cone, static deflection F/K
source: Lecture 8 §8; toolkit T08 step 6

**Formula:** $\hat x=\int\hat U\,dt=\dfrac{\hat U}{j\omega}$, $\quad|x|=|U|/\omega$
(plain: x = abs(U)/w)

**Rules of thumb:** same SPL in the mass-controlled range needs constant acceleration, so x ∝ 1/f²: halve the frequency → 4× the excursion; one decade down → 100×. Below f_s the excursion levels off at the static value F/K.

**Why big woofers:** excursion runs out before power does. More bass at the same excursion needs more cone area S (Q = S·U).

**Traps:** the velocity ratio is only 1/f (×10 per decade); the excursion ratio is 1/f² (×100).

**Example:** the driver in the full-Z_M example (2.83 V rms, Bl = 6, R_e = 6 Ω): rms excursion 0.70 mm at 25 Hz, 0.038 mm at 250 Hz.

**MATLAB:** `x_mm = abs(U)/w*1e3`

## Electrical input impedance of a driver
type: formula
keywords: electrical impedance, input impedance, impedance peak at resonance, back EMF, motional impedance, (Bl)^2/Z_M, voice coil inductance Le, Thiele-Small, Re
source: Lecture 8 §10; Cheat Sheet §7; toolkit T08 step 8

**Formula:** $Z_e=R_e+j\omega L_e+\dfrac{(Bl)^2}{Z_M}$; peak at f_s: $Z_{e,\max}=R_e+\dfrac{(Bl)^2}{R_m}$
(plain: Ze = Re + 1j*w*Le + Bl^2/ZM)

**Meaning:** at resonance Z_M is minimum, the cone moves most and its back-EMF e = Bl·U opposes the current: the impedance peaks (tens of ohms). Above, it rises again because of L_e. All box-design parameters can be found from electrical measurements (added mass or added box).

**Traps:** in Z_e the Z_M must be the purely mechanical one, R_m = R_t − (Bl)²/R_e. Using the total R_t (which already contains the electrical damping) underestimates the peak.

**Impedance analogy:** voltage ↔ force ↔ pressure; current ↔ velocity ↔ volume velocity. A loudspeaker is designed mass controlled (flat p); a dynamic microphone resistance controlled (flat velocity, so flat EMF).

**Example:** R_e = 6 Ω, Bl = 6 T·m, R_t = 15 N·s/m: electrical damping 36/6 = 6, R_m = 9 N·s/m, Z_e peak = 6 + 36/9 = 10 Ω (with R_t instead: 8.4 Ω).

## Loudspeaker directivity: −3 dB and null frequencies at an angle
type: formula
keywords: loudspeaker directivity, beaming, off-axis response, piston directivity, -3 dB frequency at angle, first null, ka sin theta, 1.62, 3.83, woofer beams above 1 kHz, crossover reason
source: Lecture 8 §4; toolkit T08 step 9

**Formula:** $D(\theta)=\dfrac{2J_1(ka\sin\theta)}{ka\sin\theta}$; −3 dB at ka sin θ = 1.62, −6 dB at 2.22, first null at 3.83.
**At angle θ:** $f_{-3\,\rm dB}=\dfrac{1.62\,c}{2\pi a\sin\theta}$, $\quad f_{\rm null}=\dfrac{3.83\,c}{2\pi a\sin\theta}$
(plain: f3 = 1.62*c/(2*pi*a*sind(theta)))

**Facts:** on axis D = 1 at every frequency (on-axis response stays flat), but the power response falls as the beam narrows. ka = 1 at f = c/(2πa). An 8″ woofer starts to beam above about 1 kHz: one reason two-way systems cross to a tweeter at 2–3 kHz.

**Traps:** a = radius. Far-field result.

**Example:** cone radius 6.5 cm, θ = 30°: −3 dB at 1.62·343/(2π·0.065·0.5) = 2.72 kHz, first null at 6.43 kHz; ka = 1 at 840 Hz.

**MATLAB:** `D_dB = 20*log10(abs(2*besselj(1,x)/x)), x = k*a*sind(theta)`

## Closed box: air spring raises the resonance
type: formula
keywords: closed box, sealed enclosure, box stiffness, air spring, K_box = rho c^2 S^2/V, box resonance fc, compact box, acoustic compliance, internal pressure
source: Lecture 8 §7; toolkit T08 step 10

**Formula:** $K_{mb}=\dfrac{\rho c^2S^2}{V_{ab}}$ (mechanical), $\quad f_c=\dfrac1{2\pi}\sqrt{\dfrac{K+K_{mb}}{M}}$
(plain: Kb = rho*c^2*S^2/V; fc = sqrt((K+Kb)/M)/(2*pi))

**Internal pressure** at excursion x: p = ρc²Sx/V.

**Rules of thumb:** smaller box → stiffer → higher f_c (the price of compactness). Below f_c the closed box falls 12 dB/octave.

**Example:** a = 8 cm (S = 0.0201 m²), V = 30 L, K = 1500 N/m, M = 25 g: K_box = 1.41×10⁵·0.0201²/0.03 = 1902 N/m; f_s = 39.0 Hz → f_c = 58.7 Hz. At x = 2 mm the box pressure is 189 Pa.

**MATLAB:** `fc = sqrt((K + rho*c^2*S^2/V)/M)/(2*pi)`

## Vented (bass-reflex) box
type: concept
keywords: vented box, bass reflex, port, vent, Helmholtz resonator, tuning frequency fB, 24 dB per octave, fourth order, port and cone antiphase, lower excursion, more bass
source: Lecture 8 §7

- A port (vent) in the box: the air plug in the port on the box's air spring is a Helmholtz resonator, tuned near or below f_s: $f_B=\dfrac{c}{2\pi}\sqrt{\dfrac{s}{V\,l'}}$ (s port area, l' effective port length, V box volume).
- Total output Q = Q_driver + Q_port.
- Around f_B the port does most of the radiating and the cone hardly moves (lower excursion, lower distortion).
- Below f_B port and cone move in antiphase and cancel: the response falls 24 dB per octave (4th order) instead of the closed box's 12.
- Net result: more bass from the same driver and box size, at the cost of a steeper roll-off and slower transient response.

## Headphone or sealed cavity: pressure follows displacement
type: formula
keywords: headphone, sealed cavity, ear canal, acoustic compliance, C_A = V/(rho c^2), pressure in small volume, flat below resonance, leak, seal, off the head, in-ear, balanced armature
source: Lecture 8 §12; Week 8 P4; toolkit T08 block G

**Use when:** a driver loads a small sealed volume V (≪ λ): headphone cup + ear canal, hearing aid in a sealed ear canal.

**Formula:** $C_A=\dfrac{V}{\rho c^2}$, $\quad\hat p=\dfrac{\hat Q}{j\omega C_A}$ (|Q| = ωC_A|p|)
(plain: CA = V/(rho*c^2); p = Q/(w*CA))

**Meaning:** in a cavity p follows the volume displacement Q/jω; in free space p = jωρQ/(4πr) follows the acceleration. Below the driver resonance the diaphragm is stiffness controlled with constant displacement, so the cavity pressure is flat below resonance: deep bass from a small driver.

**Ratio, same Q:** p_free/p_cavity = k²V/(4πr) (ρ cancels).

**Traps:** needs a seal; a leak bleeds away the low frequencies. Off the head use the free-field monopole 4πr.

**Example:** V = 30 cm³, 94 dB (1.0 Pa rms) inside at 200 Hz: C_A = 2.12×10⁻¹⁰ m⁵/N, Q = 2π·200·2.12×10⁻¹⁰·1.0 = 2.68×10⁻⁷ m³/s. Off the head at 1 m: p = 1.2·1257·2.68×10⁻⁷/(4π) = 32 µPa → 4.1 dB (−89.9 dB).

**MATLAB:** `Q = w*V/(rho*c^2)*p_in; p_free = rho*w*Q/(4*pi*r)`

## Loudspeaker systems, drivers and other transducers
type: concept
keywords: woofer, midrange, tweeter, crossover, two-way system, driver sizes, resonance frequencies, nonlinearities, harmonic distortion, intermodulation, balanced armature, micro speaker, microphone vs loudspeaker
source: Lecture 8 §9–13

| Driver | Diameter | f_s |
|---|---|---|
| Woofer | 5–18+ inch | 20–50 Hz |
| Midrange | 2–5 inch | 50–200 Hz |
| Tweeter | 0.75–1.5 inch | 500–1000 Hz |

- Several drivers: a big cone moves much air for bass without huge excursion but beams and breaks up at high f; a small light dome does treble. Typical two-way: 6″ woofer up to ~3 kHz, 1″ tweeter above.
- Crossover: low-pass to the woofer, high-pass to the tweeter (passive or active, analogue or digital). Keep the tweeter crossover well above its own f_s.
- Nonlinearities: Bl(x) (coil leaves the gap), K(x) (suspension stiffens), L_e(x) → harmonic distortion and intermodulation (sum/difference tones).
- Balanced armature (hearing aids, in-ear monitors): stationary coil, tiny moving armature/reed; very efficient for its size; drives a small sealed ear-canal volume.
- Micro speakers (phones, laptops): no spider, very flat diaphragm.

## Loudspeakers: classic traps
type: trap
keywords: loudspeaker traps, 2 pi vs 4 pi, rms voltage, amplitude, p proportional to omega Q, mass controlled assumption, Rt includes electrical damping, headphone pressure, vented box slope, LI vs Lp, excursion ratio
source: Lecture 8 §14; Cheat Sheet §12

- **2π or 4π:** "infinite baffle" → 2πr and 2πr²; "free space"/small box → 4πr and 4πr². Wrong choice: 6 dB in p, 3 dB in W.
- **Voltages are rms** unless the sheet says amplitude; pressures may be given as amplitudes. Convert exactly once (√2 = 3 dB).
- **p ∝ ωQ, not Q:** at 3× the frequency a mass-controlled cone has ⅓ of the Q and the same p.
- **Ignoring the suspension** = mass-controlled limit, valid only well above f_s.
- **R_t ("total damping") already contains (Bl)²/R_e**; do not add it twice. For the electrical impedance peak use the mechanical R_m.
- **Below f_s:** −12 dB/octave (closed box). **Below f_B (vented):** −24 dB/octave.
- **L_I ≠ L_p:** L_I = L_p − 0.12 dB with ρc = 411.6, not 400.
- **Headphone:** p = Q/(jωC_A) (displacement), not jωρQ/(4πr).
- **Excursion ratio is (f₁/f₂)²**, the velocity ratio only f₁/f₂.
- **Piston directivity is 1 on axis** at all frequencies; only off-axis curves fall.
