# 34870 Dynamic microphones (oral topic 4)

## Explain: how a dynamic microphone works
type: concept
keywords: dynamic microphone, moving coil microphone, explain dynamic microphone, construction, diaphragm, voice coil, magnet gap, back cavity, felt damping, e = Bl u, oral topic 4
source: Lecture 4 §4a; Oral Topic 04

- A dynamic microphone is a small loudspeaker run backwards: sound pressure pushes a diaphragm, the attached coil moves in a magnet gap, and Faraday gives the voltage e = Bl·u.
- Construction: diaphragm exposed to the sound at the front, moving coil in the magnetic field, a closed volume behind the diaphragm, acoustic damping material (felt or screen) behind the diaphragm, often an extra tube or vent.
- The output follows the diaphragm velocity, so the response is flat only where velocity is proportional to pressure: where the resistance dominates (damping-controlled).
- The full circuit is three domains: incident pressure p_i and front air mass (acoustic) → area S_D → diaphragm mass, suspension compliance and damping (mechanical) → Bl → coil resistance R_E and load R_L (electrical).
- The result is one second-order band-pass: e/p = −Bl·S_D/Z_MT. Its level is set by R_MT, mostly the felt resistance S_D²R_AF.
- It is robust and needs no supply, but it has low sensitivity, a heavy moving mass and depends on a damped resonance, so it is not a measurement microphone.

## Dynamic microphone: element list
type: table
keywords: dynamic microphone elements, R_L, R_E, Bl, M_MD, C_MS, R_MS, S_D, M_A1, R_AF, C_AB, p_i, T(s), equivalent circuit glossary
source: Lecture 4 §4a

| Domain | Element | Meaning | Unit |
|---|---|---|---|
| electrical | R_L | amplifier (load) input resistance | Ω |
| | R_E | coil resistance | Ω |
| coupling | Bl | magnetic force factor | T·m |
| mechanical | M_MD | moving mass of diaphragm + coil | kg |
| | C_MS | compliance of the suspension | m/N |
| | R_MS | damping of the suspension | N·s/m |
| coupling | S_D | diaphragm area | m² |
| acoustic | M_A1 | air mass in front (radiation, piston on a cylinder) | kg/m⁴ |
| | R_AF | acoustic resistance of the felt/damping material | Pa·s/m³ (N·s/m⁵) |
| | C_AB | compliance of the back volume, V_AB/(ρc²) | m⁵/N |
| | p_i | incident sound pressure | Pa |
| | T(s) | free-field scattering correction (normal incidence) | – |

## Dynamic microphone transfer function and the three totals
type: formula
keywords: dynamic microphone transfer function, sensitivity, e/p, band-pass, M_MT, R_MT, C_MT, total mass, total resistance, total compliance, electrical damping, Bl S_D
source: Lecture 4 §4b; Board Derivations D9

**Use when:** the output voltage per pascal of a moving-coil pressure microphone.

**Formula:** $\dfrac{e}{p_i} = \dfrac{R_L}{R_E+R_L}\cdot\dfrac{-Bl\,S_D}{j\omega M_{MT} + R_{MT} + \dfrac{1}{j\omega C_{MT}}}$
$M_{MT} = M_{MD} + S_D^2 M_{A1}$; $R_{MT} = R_{MS} + S_D^2 R_{AF} + \dfrac{(Bl)^2}{R_E+R_L}$; $\dfrac{1}{C_{MT}} = \dfrac{1}{C_{MS}} + \dfrac{S_D^2}{C_{AB}}$
(plain: e/p = RL/(RE+RL) * (-Bl*SD)/(j*w*MMT + RMT + 1/(j*w*CMT)))

**Symbols:** as in the element list. Normally R_L ≫ R_E, so the divider ≈ 1.

**Rules of thumb:** f0 = 1/(2π√(M_MT C_MT)), Q = √(M_MT/C_MT)/R_MT. Back volume and suspension are springs in parallel: stiffnesses add. The felt term S_D²R_AF usually dominates R_MT.

**Traps:** Leach eq. 5.27 has a typo (C_MD should be C_MS). The minus sign is a polarity convention; the magnitude is what matters.

## How to derive: the dynamic microphone sensitivity (three loops)
type: recipe
keywords: derive dynamic microphone, board derivation D9, loop equations, eliminate, acoustical loop, mechanical loop, electrical loop, band-pass derivation
source: Lecture 4 §4b; Board Derivations D9

**Recognise it by:** "derive the transfer function of the dynamic microphone from its circuit".

**Steps:**
1. Acoustic loop: $p_D = p_i - S_D u_D\,(j\omega M_{A1} + R_{AF} + 1/(j\omega C_{AB})) = p_i - S_D u_D Z_A$.
2. Mechanical loop: $S_D p_D + Bl\,i = u_D\,Z_M$, $Z_M = j\omega M_{MD} + R_{MS} + 1/(j\omega C_{MS})$.
3. Electrical loop: $i = -Bl\,u_D/(R_E+R_L)$, $e = i R_L = -Bl\,u_D\,R_L/(R_E+R_L)$.
4. Insert 1 and 3 into 2: $S_D p_i = u_D\,[Z_M + S_D^2 Z_A + (Bl)^2/(R_E+R_L)] = u_D Z_{MT}$.
5. So $e/p_i = -\dfrac{R_L}{R_E+R_L}\cdot\dfrac{Bl\,S_D}{Z_{MT}}$: transduction factor over the total mechanical impedance, acoustics reflected by S_D², electrical load by (Bl)².
6. Collect: masses add (M_MT), resistances add (R_MT), stiffnesses add (1/C_MT): a series RLC, hence a band-pass.

**Check:** at f0 the reactances cancel and |e/p| = Bl·S_D/R_MT (times the divider).

## Explain: why the dynamic microphone is a damping-controlled band-pass
type: concept
keywords: band-pass, damping controlled, resistance controlled, why band-pass, compare condenser loudspeaker, control regions, velocity output, 6 dB per octave
source: Lecture 4 §4b; Lecture 5 §1; Oral Question Bank Topic 4 F2

- The output voltage follows velocity: e = Bl·u, and u = S_D p/Z_MT.
- Z_MT is a series mass–resistance–compliance, so u/p is a second-order band-pass.
- Below f0 the compliance dominates: +6 dB/octave (stiffness-controlled). Above f0 the mass dominates: −6 dB/octave (mass-controlled).
- Only where R_MT dominates is velocity proportional to pressure: the flat band. So the dynamic mic must be heavily damped (low Q) to be flat over a useful band.
- The designer's main knob is the felt resistance R_AF (via S_D²R_AF in R_MT).
- Compare: the condenser mic outputs displacement → stiffness-controlled low-pass; the loudspeaker's far-field pressure follows acceleration → mass-controlled high-pass. Same circuit type, different control region.

## Sensitivity of a dynamic microphone
type: formula
keywords: sensitivity, mV/Pa, dB re 1 V/Pa, M = Bl S_D / R_MT, midband sensitivity, microphone sensitivity level
source: Lecture 4 §4c

**Use when:** mid-band (at f0) sensitivity of a damping-controlled dynamic microphone.

**Formula:** $M \simeq \dfrac{R_L}{R_E+R_L}\cdot\dfrac{Bl\,S_D}{R_{MT}} \approx \dfrac{Bl\,S_D}{R_{MT}}$; level $M_{dB} = 20\log_{10}\dfrac{M}{1\ \text{V/Pa}}$
(plain: M = Bl*SD/RMT; MdB = 20*log10(M/1))

**Symbols:** M in V/Pa; R_MT total mechanical resistance (N·s/m).

**Rules of thumb:** M ∝ 1/R_MT: halving the damping doubles the sensitivity but narrows the band. Also $M = Q\,Bl\,S_D\sqrt{C_{MT}/M_{MT}}$.

**Example:** 5 mV/Pa = 20 log10(0.005) = −46 dB re 1 V/Pa. 1.5 mV/Pa = −56.5 dB re 1 V/Pa.

## Bandwidth, Q and the −3 dB frequencies of a band-pass
type: formula
keywords: bandwidth, Q, quality factor, -3 dB frequencies, f_a, f_b, lower and upper cut-off, f_a f_b = f0^2, BW = f0/Q, dynamic microphone bandwidth
source: Lecture 4 §4c

**Use when:** the −3 dB band of the dynamic mic (or any second-order band-pass).

**Formula:** $f_a f_b = f_0^2$, $f_b - f_a = f_0/Q$, $f_{a,b} = f_0\left(\sqrt{1 + \dfrac{1}{4Q^2}} \mp \dfrac{1}{2Q}\right)$, $Q = \dfrac{1}{R_{MT}}\sqrt{\dfrac{M_{MT}}{C_{MT}}}$
(plain: fa = f0*(sqrt(1+1/(4*Q^2)) - 1/(2*Q)); fb = f0*(sqrt(1+1/(4*Q^2)) + 1/(2*Q)))

**Rules of thumb:** a useful dynamic mic has Q well below 1 (heavily damped); the course problems land at Q ≈ 0.13–0.37.

**Example:** f0 = 800 Hz, Q = 0.367 → BW = 2.18 kHz, f_a = 262 Hz, f_b = 2.44 kHz; check f_a·f_b = 800².

## Explain: the sensitivity–bandwidth trade-off
type: concept
keywords: sensitivity bandwidth trade-off, gain bandwidth product, Q trade-off, more damping, felt, tuning dynamic microphone, level times bandwidth constant
source: Lecture 4 §4c; Board Derivations D9 step 4; Oral Question Bank Topic 4 E3

- At f0 the sensitivity is Bl·S_D/R_MT.
- The bandwidth is f0/Q = R_MT/(2π M_MT).
- Their product, sensitivity × bandwidth = Bl·S_D/(2π M_MT), does not contain R_MT: it is fixed by the force factor, the area and the moving mass.
- More felt damping (larger R_AF) → lower Q → wider, flatter band but lower level. Less damping → higher, narrower peak.
- To get more product you need more Bl·S_D or less moving mass, not more damping.
- To widen the band without losing level, add resonances: split the back cavity (HF) and vent the large cavity (LF).
- Example: changing R_AF so the level goes from 1.6 to 3 mV/Pa shrank the band from about 0.3–5 kHz to 0.48–3.1 kHz in the course problem.

## How to solve: design a dynamic microphone (back volume, felt, bandwidth)
type: recipe
keywords: design dynamic microphone, back volume for f0, felt resistance for sensitivity, R_AF, V_AB, Q, bandwidth, -3 dB frequencies, Problems 4 type
source: Lecture 4 §5 (Problems 4, Problem 1); official Solutions 4

**Recognise it by:** diaphragm mass, suspension C_MS and R_MS, diameter, Bl, R_E, R_L; "find V for f0, R_AF for a sensitivity, then BW, f_a, f_b".

**Steps:**
1. S_D = πa²; front air mass M_A1 = 0.6133ρ/(πa) (course convention); M_MT = M_MD + S_D²M_A1.
2. C_MT = 1/((2πf0)² M_MT).
3. Back-volume stiffness S_D²/C_AB = 1/C_MT − 1/C_MS → C_AB → V = C_AB·ρc².
4. R_MT = (R_L/(R_E+R_L))·Bl·S_D/M.
5. R_AF = (R_MT − R_MS − (Bl)²/(R_E+R_L))/S_D².
6. Q = √(M_MT/C_MT)/R_MT, BW = f0/Q, f_a and f_b from the −3 dB formula.

**Check:** f_a·f_b = f0²; Q well below 1; V a few cm³ to tens of cm³.

**Example:** ρ = 1.18, c = 344; a = 1 cm, M_MD = 0.15 g, C_MS = 0.3 mm/N, R_MS = 0.8 N·s/m, Bl = 10 T·m, R_E = 150 Ω, R_L = 47 kΩ; target f0 = 800 Hz, M = 1.5 mV/Pa. S_D = 3.14·10⁻⁴ m², M_A1 = 23.0 kg/m⁴, M_MT = 0.1523 g; C_MT = 2.60·10⁻⁴ m/N; S_D²/C_AB = 3847 − 3333 = 514 N/m → C_AB = 1.92·10⁻¹⁰ m⁵/N → V = 26.8 cm³. R_MT = 0.9968·10·3.14·10⁻⁴/0.0015 = 2.09 N·s/m → R_AF = (2.09 − 0.8 − 0.002)/9.87·10⁻⁸ = 1.30·10⁷ Pa·s/m³. Q = 0.367, BW = 2.18 kHz, f_a = 262 Hz, f_b = 2.44 kHz.

## Explain: extending the bandwidth of a dynamic microphone
type: concept
keywords: extend bandwidth, split back volume, two back cavities, tube in back cavity, vent, Helmholtz resonance, low frequency boost, high frequency resonance, multi-cavity, notch
source: Lecture 4 §4d, §5 (Problems 4, Problem 2c–d)

- Upper band: split the back volume into a small V1 right behind the diaphragm and a large V2, joined by a tube with damping.
- At low frequency the tube conducts and both volumes count, so f0 is unchanged. At high frequency the tube's air mass blocks V2, and the diaphragm sees only the stiff small V1: a new, higher resonance with the moving mass props up the top end.
- Lower band: add a tube (vent) from the outside into V2. Tube mass and V2 compliance form a Helmholtz resonator that lifts the response around its frequency; below it the vent short-circuits the cavity pressure, so the roll-off below is steeper (same physics as a bass-reflex box).
- Both extra branches need damping in the tube (R_A in series with the tube mass); with too little damping the same network gives a deep notch at its parallel resonance.
- Course result: with both tricks the response was flat ±2 dB from 100 Hz to 10 kHz, at the cost of sensitivity (0.67 mV/Pa against 1.64 mV/Pa for the plain design).

## Dynamic gradient (ribbon) microphone
type: formula
keywords: gradient microphone, ribbon microphone, dynamic gradient, open back, figure-8, high-pass, mass controlled, 12 dB per octave, velocity microphone, pressure gradient
source: Lecture 5 §2b, §2c

**Use when:** a moving-coil or ribbon microphone with an open back (no back cavity), plane wave.

**Formula:** $\dfrac{e}{p} = \dfrac{R_L}{R_E+R_L}\cdot\dfrac{-j\omega\,Bl\,S_D\,\Delta l\cos\theta/c}{j\omega M_{MT} + R_{MT} + 1/(j\omega C_{MS})}$
(plain: e/p = RL/(RE+RL) * (-j*w*Bl*SD*dl*cos(th)/c)/(j*w*MMT + RMT + 1/(j*w*CMS)))

**Symbols:** Δl effective front-to-back path (m), θ angle of incidence; only the suspension compliance C_MS (no cavity).

**Rules of thumb:** the driving pressure p_D = jkΔl·p·cosθ grows with frequency, so the response is flat only where the denominator is mass-controlled (above f0). Below f0 it falls 12 dB/octave. Pattern: figure-8. Low-frequency signal-to-noise is the weakness; the proximity effect compensates near a source.

**Example:** a ribbon is diaphragm and conductor at once: a thin corrugated aluminium strip between pole pieces, with a very low resonance so the flat (mass-controlled) band covers the audio range.

## Proximity effect (near-field bass boost of a gradient microphone)
type: formula
keywords: proximity effect, near field, bass boost, gradient microphone, spherical wave, 1/(jkr), kr, c/(2 pi r), singer close to microphone, figure-8, cardioid
source: Lecture 5 §2d; Board Derivations D10; Oral Topic 04

**Use when:** a gradient (pressure-difference) microphone at distance r from a small source.

**Formula:** boost relative to the far field (plane wave): $\left|1 + \dfrac{1}{jkr}\right| = \sqrt{1 + \dfrac{1}{(kr)^2}}$, corner at $kr = 1$, $f_c = \dfrac{c}{2\pi r}$
(plain: boost_dB = 20*log10(sqrt(1 + 1/(k*r)^2)), k = 2*pi*f/c; fc = c/(2*pi*r))

**Symbols:** k = 2πf/c, r source distance (m); c = 343 m/s in the oral notes.

**Rules of thumb:** below f_c the boost rises 6 dB/octave. Stronger closer to the source and for more gradient-type mics: figure-8/ribbon most, cardioid less, omni pressure mic none.

**Example:** figure-8 at r = 10 cm, f = 200 Hz: k = 3.66 m⁻¹, kr = 0.366, boost = √(1 + 7.45) = 2.91 → +9.3 dB; f_c = 546 Hz. At 5 cm and 100 Hz: +20.8 dB, f_c = 1.09 kHz.

**MATLAB:** `k=2*pi*f/343; boost = 20*log10(sqrt(1+1./(k*r).^2))`

## How to derive: the proximity effect
type: recipe
keywords: derive proximity effect, board derivation D10, spherical wave gradient, dp/dr, point source, near field term
source: Board Derivations D10; Lecture 5 §2d

**Recognise it by:** "what is the proximity effect and what makes it more pronounced?" (an examiners' example question).

**Steps:**
1. A gradient microphone responds to the pressure difference across the diaphragm, i.e. to ∂p/∂r (times Δl cosθ).
2. Point source: $p = A\,e^{-jkr}/r$.
3. Differentiate: $\dfrac{\partial p}{\partial r} = -\left(jk + \dfrac{1}{r}\right)p = -jk\,p\left(1 + \dfrac{1}{jkr}\right)$.
4. Far field (plane wave): only $-jkp$ remains; this is the reference response.
5. Near-field boost = $|1 + 1/(jkr)| = \sqrt{1 + 1/(kr)^2}$: ≈ 1 for kr ≫ 1, ≈ 1/(kr) for kr ≪ 1.
6. So below f = c/(2πr) the bass rises 6 dB/octave, more at small r. The extra term exists because the amplitude itself falls as 1/r, which adds a gradient a plane wave does not have.

**Check:** a pure pressure (omni) mic responds to p, not ∂p/∂r, so it has no proximity effect.

## Explain: the proximity effect
type: concept
keywords: explain proximity effect, why bass boost close, gradient principle, near field, ribbon, cardioid, omni, what makes it more pronounced
source: Oral Question Bank Topic 4 E1; Lecture 5 §2d

- A gradient microphone senses the pressure difference between the front and back of the diaphragm.
- For a plane wave that difference comes only from the phase change over the path Δl, so it is proportional to k: weak at low frequency.
- Near a point source the amplitude also falls as 1/r, which adds a second, frequency-independent gradient term: ∂p/∂r = −jkp(1 + 1/(jkr)).
- At low frequency and short distance (kr < 1) the 1/r term dominates, so the bass is boosted 6 dB/octave below f = c/(2πr).
- It is more pronounced the closer the source and the larger the gradient share of the microphone: figure-8 (ribbon) most, cardioid less, an omni pressure mic not at all.
- It is a near-field property of the source, not a resonance of the microphone. Singers use it for a fuller voice; it partly compensates the gradient mic's weak bass.

## Traps: dynamic microphones
type: trap
keywords: traps, dynamic microphone mistakes, band-pass vs low-pass, control region, front air mass convention, electrical damping, preamp load, proximity resonance, measurement microphone
source: Oral Topic 04 Traps; Lecture 4 §5; Oral Question Bank Topic 4

- "The dynamic mic is a low-pass like the condenser" is wrong: dynamic = damping-controlled band-pass; condenser = stiffness-controlled low-pass; loudspeaker = mass-controlled high-pass.
- "The preamp does not matter" is wrong: (Bl)²/(R_E + R_L) is part of R_MT, so a low load damps the microphone more. With R_L = 47 kΩ it is negligible.
- "The proximity effect is a resonance" is wrong: it is the near-field 1/r term of the source.
- Front air mass: the official Problems 4 solution uses the unflanged-tube value M_A1 = 0.6133ρ/(πa) ("piston on a cylinder"), not the baffled 8ρ/(3π²a). With the baffled value the back volume for f0 = 1 kHz comes out 10.6 cm³ instead of the sheet's 10.8 cm³.
- Back cavity and suspension are springs in parallel mechanically: add the stiffnesses 1/C_MS + S_D²/C_AB, don't add the compliances.
- A resonance does not mean a peak: with Q < 0.5 the response at f0 is the flat top of a broad band.
- Dynamic mics are not used for measurement: heavy moving mass, low sensitivity, response hangs on a damped resonance, less stable.
