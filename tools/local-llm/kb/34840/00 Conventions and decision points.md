# 34840 Conventions, constants and decision points (course-wide)

## Constants for air, water and gases (34840 exam values)
type: table
keywords: constants, density of air, rho, speed of sound, c, 343, 1.2, rho c, characteristic impedance, 411.6, 413, rho c squared, water impedance, gamma, gas constant, static pressure, which constants
source: Cheat Sheet §0; Quick Tables "Which ρ and c"

**Use when:** any calculation. The exam papers 2022–2024 all print ρ = 1.2 kg/m³ and c = 343 m/s: use those unless the question gives others.

| Quantity | Value | Unit |
|---|---|---|
| ρ air | 1.2 | kg/m³ |
| c air (20 °C) | 343 | m/s |
| ρc air | 411.6 | Pa·s/m (= kg/(m²·s), = rayl) |
| ρc² air | 1.41×10⁵ | Pa (air spring, cavity stiffness) |
| ρ water, c water | 1000, 1480 | kg/m³, m/s |
| ρc water | 1.48×10⁶ | Pa·s/m |
| γ air (adiabatic exponent) | 1.4 (1.401) | – |
| R_s air (specific gas constant) | 287 | J/(kg·K) |
| p₀ static pressure | 101.3×10³ | Pa |
| c(T) | 20.05·√(T in K) | m/s (331.3 m/s at 0 °C) |
| g | 9.81 | m/s² |

**Traps:** the weekly sheets sometimes use ρ = 1.204 (ρc = 413) or c = 344. That only changes the 3rd digit. Never mix 343 and 344 inside one problem. ρc² is not the static pressure (γp₀ = 1.418×10⁵ Pa ≈ ρc²).

## Reference values for levels (dB re what)
type: table
keywords: reference pressure, 20 micropascal, 20 µPa, p_ref, reference intensity, 1e-12 W/m2, reference power, 1 pW, reference velocity, 1 nm/s, water reference 1 µPa, dB re, level definitions
source: Lecture 3 §3; Cheat Sheet §0

| Level | Formula | Reference |
|---|---|---|
| Sound pressure level L_p | 20 log10(p_rms/p_ref) | p_ref = 20 µPa = 2×10⁻⁵ Pa (air), 1 µPa (water) |
| Particle velocity level L_u | 20 log10(u_rms/u_ref) | u_ref = 1 nm/s = 10⁻⁹ m/s |
| Intensity level L_I | 10 log10(I/I_ref) | I_ref = 10⁻¹² W/m² |
| Sound power level L_W | 10 log10(W/W_ref) | W_ref = 10⁻¹² W (1 pW) |

**Anchors:** 20 µPa = 0 dB (threshold of hearing at 1 kHz); 1 Pa rms = 94.0 dB (calibrator level); 2 Pa = 100 dB; 10 Pa = 114 dB.

**Traps:** L_p always uses the rms pressure. A dishwasher label "50 dB" is a sound power level L_WA re 1 pW, not a pressure level. In a plane wave in air L_I ≈ L_p − 0.1 dB (−0.12 dB with ρc = 411.6, −0.14 dB with 413), not exactly equal.

## Peak amplitude versus rms: the course convention
type: concept
keywords: peak, rms, amplitude, root mean square, sqrt 2, factor 1/2, capital letters, phasor amplitude, peak-to-peak, crest factor, convention, room acoustics rms
source: Lecture 1 §5; Lecture 4 §1; Cheat Sheet §0

- In 34840 capital letters P, U, Q, F are **complex peak amplitudes** (phasors): p(t) = Re{P e^{jωt}}.
- "Pressure amplitude", "velocity amplitude" in a question = **peak** value.
- For a sinusoid p_rms = |P|/√2 = 0.707|P|. Divide by √2 **exactly once** before computing a level.
- Intensity and power written with peak phasors carry a factor ½: I = ½Re{PU*}. Written with rms values there is no ½: I = p_rms·u_rms·cos φ.
- Room acoustics (reverberation, diffuse field, sound insulation) uses rms values throughout, no ½.
- "Peak-to-peak" displacement: halve it to get the peak amplitude, then divide by √2 for rms.
- Voltages on the sheets are rms unless the word "amplitude" is used.
- Crest factor (peak/rms) of a pure tone is √2 = 3 dB.

**Traps:** forgetting √2 makes an SPL 3.01 dB too high. Using peak-to-peak as peak adds 6.02 dB. Putting ½ on an rms value halves the intensity.

## Phasor (complex) notation and the e^{jωt} convention
type: concept
keywords: phasor, complex amplitude, e^{jwt}, time convention, j omega, derivative, integral, phase lag, phase lead, Re, complex notation, harmonic, 1i MATLAB
source: Lecture 1 §5; Lecture 4 §1

- Physical signal: p(t) = Re{P e^{jωt}}; the common factor e^{jωt} is dropped and only P is carried.
- Time derivative → multiply by jω. Time integral → divide by jω. So velocity = jω·displacement, acceleration = jω·velocity.
- A wave travelling towards +x is P = A e^{−jkx}; towards −x is A e^{+jkx}.
- A **lag** of θ is written as multiplication by e^{−jθ}; a lead by e^{+jθ}. Convert degrees to radians before using exp.
- Dividing by j turns a phasor 90° backwards: displacement lags velocity by 90°.
- sin ωt = Re{−j e^{jωt}}, so a sine of amplitude a is the phasor −ja; a cosine of amplitude a is the phasor a.
- MATLAB: `1i`, `abs`, `angle`, `exp`, `conj`, `real`.

## Decision: coherent (complex sum) or incoherent (add mean squares)?
type: concept
keywords: coherent, incoherent, uncorrelated, correlated, same frequency, different frequency, add complex amplitudes, add mean squares, add levels, phase difference, interference, beat, +3 dB, +6 dB, decision
source: Lecture 3 §4; Cheat Sheet §0.5

**Ask:** do the two contributions have the **same frequency AND a fixed phase relation**?

- **Yes (coherent):** one tone fed to two loudspeakers, a wave and its reflection, a source and its image in a wall, components of two sources that sit at exactly the same frequency. Add the complex amplitudes first, then take the magnitude: p_rms = |P₁ + P₂|/√2. Result for two equal levels: anything from −∞ dB (antiphase) to +6 dB (in phase).
- **No (incoherent):** different frequencies, independent machines, noise, traffic, wind, harmonics of one engine (they are at different frequencies). Add mean squares: p²_rms,tot = Σ p²_rms,i, i.e. L = 10 log10 Σ 10^{L_i/10}. Two equal levels: +3 dB.
- Two tones close in frequency (e.g. 0.1 Hz apart) averaged over at least one beat period 1/|f₁−f₂|: treat as incoherent.
- A slightly detuned instrument turns a coherent pair into an incoherent pair.
- Coherent pair 90° apart gives the same +3 dB as the incoherent sum (coincidence).

**Traps:** never add dB values (70 + 70 dB ≠ 140 dB). Do not add magnitudes of coherent phasors without the phase.

## Decision: 20 log or 10 log?
type: concept
keywords: 20 log, 10 log, field quantity, power quantity, linear quantity, quadratic quantity, pressure ratio, intensity ratio, dB conversion, 10^(L/20), 10^(L/10)
source: Lecture 3 §3, §12; Cheat Sheet §0.5

- **20 log10** for field (linear) quantities: pressure p, particle velocity u, mechanical velocity v, force F, volume velocity Q, voltage, reflection coefficient |R|, pressure transmission T_p, standing-wave ratio s.
- **10 log10** for power (quadratic) quantities: intensity I, power W, mean square p², energy, transmission coefficient τ, absorption-related power ratios, |R|².
- Back-conversion: p_rms = p_ref·10^{L/20}; p²_rms = p²_ref·10^{L/10}.
- Doubling pressure = +6.02 dB; doubling power = +3.01 dB; ×10 pressure = +20 dB; ×10 power = +10 dB.
- A level difference ΔL as a pressure ratio is 10^{ΔL/20}; as a power ratio 10^{ΔL/10}.

**Traps:** standing-wave ratio from L_max − L_min uses /20. Air–water intensity transmission uses 10 log τ (−29.5 dB); using 20 log on it gives the distractor −59 dB.

## Decision: free field (4π) or half space (2π)?
type: concept
keywords: free field, half space, hemisphere, 4 pi r^2, 2 pi r^2, infinite baffle, rigid plane, on the ground, source near wall, image source, solid angle, spherical spreading, directivity
source: Cheat Sheet §0.5, §4, §12

- Small source in free air (or a small box in free space): power spreads over 4πr². W = 4πr²I, |P| ∝ 1/(4πr).
- Source in an infinite baffle, flush on a rigid floor or on "a rigid plane": half space. W = 2πr²I, |P| twice as large for the same volume velocity.
- Source at distance h from a rigid wall: use an in-phase image source at distance 2h, not simply 2π. If kh ≪ 1 the pressure doubles (+6 dB) and power doubles (+3 dB). If kh > π/2 the wall hardly matters.
- A tube (plane wave): W = I·S, no 4π at all.
- Free field from one point to another: L₂ = L₁ − 20 log10(r₂/r₁), −6 dB per distance doubling.

**Traps:** "infinite baffle", "on the ground", "rigid plane" all mean 2π. Using 4πr² in a tube is wrong.

## Decision: which intensity formula fits the field?
type: concept
keywords: intensity formula, which formula, plane wave intensity, standing wave intensity, net intensity, spherical wave intensity, near field intensity, p^2/rho c, 1/2 Re p u*, active intensity, choose
source: Lecture 4 §5–7; Cheat Sheet §3

- **Any field, complex P and U known:** I = ½Re{P U*} (peak phasors). Always correct.
- **One progressive plane wave:** I = p²_rms/(ρc) = |P|²/(2ρc).
- **One outgoing spherical wave (monopole), any distance including the near field:** I = |P|²/(2ρc). The extra near-field velocity is 90° out of phase and carries no net power.
- **Standing wave in a tube (incident + reflected):** I_net = (|P_i|² − |P_r|²)/(2ρc) = I_i(1 − |R|²), the same at every x. The local p²_rms/ρc is NOT the net intensity.
- **Two waves meeting head-on (rms):** I ≈ (p₁² − p₂²)/(ρc); exact only where cross terms vanish.
- **Diffuse field, intensity incident on a wall:** I = p²_rms/(4ρc).

**Traps:** |P||U|/2 without the cos φ overestimates the flow near a source or in a standing wave.

## Decision table: which formula family to pick (whole course)
type: table
keywords: decision table, which formula, choose method, formula family, sabine or eyring, mass law, field incidence, vibration isolation, loudspeaker, room acoustics, ERB, below above resonance, double wall
source: Cheat Sheet §0.5

| The question says / shows | Use |
|---|---|
| tube, plane wave, normal incidence, "termination" | plane-wave pair P_i e^{−jkx} + P_r e^{jkx} |
| small source, distance r, free field | monopole / spherical wave, 1/r |
| kr < 1, "close to the source" | near-field velocity U = (P/ρc)(1 + 1/(jkr)) |
| L_max and L_min in a tube | standing-wave ratio → α |
| several machines / periods in a day | incoherent sum, L_eq |
| list of tones with complex amplitudes | merge equal frequencies, then bands |
| bottle, neck + cavity | Helmholtz f₀ = (c/2π)√(S/(V l_eff)) |
| ᾱ < 0.3 | Sabine T = 0.16V/A; ᾱ > 0.3: Eyring |
| wall below f_c | mass law R₀ = 20 log(ωm/2ρc); field incidence R₀ − 5 dB |
| loudspeaker above f_s | mass-controlled, flat pressure response |
| isolator | isolation only above √2·f₀ |
| hearing filter width | ERB = 24.7(4.37F + 1) Hz, F in kHz |

## Units and conversions that cause slips
type: trap
keywords: unit conversion, litres to m3, ml, mm to m, diameter radius, area of circle, percent, celsius kelvin, peak-to-peak, cm, micro, milli, dB arithmetic, slips
source: Lecture 4 §8; Lecture 1 §7

- 1 L = 10⁻³ m³; 1 ml = 10⁻⁶ m³ (400 ml = 4×10⁻⁴ m³).
- Area of a circular neck, tube or cone: S = π(d/2)² from the **diameter** d. Using d as the radius gives 4× the area.
- mm → m before any formula; µm = 10⁻⁶ m.
- Percent volume change: 0.002 % = 2×10⁻⁵ (divide by 100).
- Temperature in kelvin: T[K] = T[°C] + 273.15 in every c ∝ √T ratio.
- Peak-to-peak → peak: divide by 2. Peak → rms: divide by √2.
- Hz vs rad/s: ω = 2πf. k = ω/c, not f/c.
- Degrees to radians before exp(jθ) or cos in MATLAB (or use `cosd`).

**Example:** a 25 mm diameter neck has S = π(0.0125)² = 4.91×10⁻⁴ m², not π(0.025)² = 1.96×10⁻³ m².

## Classic wrong answers across the course (MC distractors)
type: trap
keywords: traps, distractors, common mistakes, wrong answer, multiple choice, adding dB, peak rms, empty band, minus sign reflected velocity, Q volume velocity, 4 pi 2 pi
source: Cheat Sheet §12; Lecture 3 §12; Old Exams §7

- **Peak vs rms:** forgetting √2 = +3 dB error; the ½ in intensity belongs only to peak amplitudes.
- **Adding dB directly:** 70 dB + 70 dB is 73 dB (uncorrelated) or 76 dB (coherent in phase), never 140 dB.
- **Coherent vs incoherent:** same frequency + fixed phase → complex sum (can cancel). Different frequencies → mean squares.
- **Empty frequency band = −∞ dB** (zero mean square), not 0 dB. A band at 0 dB still holds p_ref².
- **Reflected wave velocity has a minus sign:** U = (P_i e^{−jkx} − P_r e^{jkx})/ρc.
- **Q** in radiation formulas is volume velocity (m³/s), not quality factor or directivity factor.
- **20 log vs 10 log:** pressure ratios use 20, power ratios use 10.
- **4π vs 2π:** baffle, ground, rigid plane = 2π.
- **Band edges** are geometric: f_c/√2 … f_c√2 for octaves, f_c·2^{∓1/6} for third octaves; not f_c ± 10 %.
- **A-weighting** is applied to each tone/band before adding, not to the total.
- **Distractor data:** static pressure, temperature or tube length given but not needed.

## Plausibility checks: typical magnitudes
type: table
keywords: sanity check, plausible, typical values, order of magnitude, particle velocity typical, displacement typical, SPL range, intensity typical, check answer
source: Lecture 1 §6; Lecture 3 §3; Week 1, Week 4

| Quantity | Typical value |
|---|---|
| 1 Pa amplitude plane wave | u ≈ 2.4 mm/s, ξ at 1 kHz ≈ 0.39 µm |
| Conversation | ≈ 60 dB (0.02 Pa) |
| Occupational limit | 85 dB(A) over 8 h |
| Intensity of 94 dB plane wave | 2.43 mW/m² |
| Wavelength in air | 17 m at 20 Hz, 0.343 m at 1 kHz, 17 mm at 20 kHz |
| Air–water intensity transmission | 0.11 % (−29.5 dB) |
| Absorption coefficient | 0 ≤ α ≤ 1 (normal incidence) |

**Check:** particle velocities above about 1 m/s or SPLs above 150 dB in ordinary problems signal a unit slip (mm vs m, peak-to-peak, wrong power of ten).
