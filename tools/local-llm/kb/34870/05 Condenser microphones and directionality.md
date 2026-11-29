# 34870 Condenser microphones and microphone directionality (oral topic 5, plus directional microphones)

## Explain: how a condenser microphone works
type: concept
keywords: condenser microphone, capacitor microphone, explain condenser microphone, polarisation voltage, bias, displacement, stiffness controlled, low-pass, backplate, measurement microphone, oral topic 5
source: Lecture 5 §4; Oral Topic 05; Oral Question Bank Topic 5 E2

- A condenser microphone is a capacitor whose one plate is a thin, tensioned diaphragm and the other a fixed, perforated backplate at gap x0.
- A polarisation voltage E (through a very large resistor) keeps the charge practically constant, so the voltage follows the gap: e = E·x/x0. The output follows displacement.
- Below its resonance the diaphragm is stiffness-controlled: displacement x = C_MT·S_D·p is proportional to pressure, so the response is flat.
- Above the resonance the mass dominates and the output falls: a second-order low-pass. Sensitivity M = E·S_D·C_MT/x0.
- The air film between diaphragm and backplate, the backplate holes and the back volume set the damping (Q) and add stiffness.
- High quality, long-term stability, wide bandwidth, small size: this is why it is the measurement and calibration microphone. The price is the need for a polarisation voltage (or an electret) and a very high-impedance preamplifier.

## Explain: what you want from a measurement microphone and from an audio microphone
type: concept
keywords: measurement microphone requirements, audio microphone requirements, ideal microphone, flat response, stability, self-noise, directivity, small size, does not disturb the field
source: Lecture 5 §4a; Oral Question Bank Topic 5 E1; Oral Topic 05

- Measurement microphone: flat frequency response, known and stable sensitivity over years, high resonance frequency (wide band), low noise, insensitive to temperature, humidity and static pressure.
- It should be small so it barely disturbs the sound field, and ideally orientation-independent; these two are aspirations, never fully achieved.
- Audio microphone: high sensitivity, low self-noise, a chosen directivity (cardioid, figure-8, …), robustness and price; a perfectly flat response is less critical.
- The condenser microphone meets the measurement wishes: stiffness-controlled, flat up to its resonance, and very stable when externally polarised.
- Dynamic microphones suit stage audio (robust, no supply) but not measurement (heavy moving mass, response hangs on a damped resonance).

## Static capacitance of a condenser capsule
type: formula
keywords: capacitance, C_E0, parallel plate capacitor, epsilon0, gap x0, static charge Q = C E, condenser capsule capacitance
source: Lecture 5 §4b

**Use when:** the rest capacitance of a condenser capsule (needed for the preamp load and the transducer circuit).

**Formula:** $C_{E0} = \varepsilon_0\dfrac{S}{x_0}$, static charge $Q = C_{E0}E$
(plain: CE0 = 8.85e-12*S/x0)

**Symbols:** ε0 = 8.85·10⁻¹² F/m, S electrode area (m²), x0 rest gap (m), E polarisation voltage (V).

**Rules of thumb:** a measurement capsule has C_E0 of tens of pF, so the electrical source impedance at low frequency is huge (gigaohms at audio frequencies).

**Example:** a = 7 mm (S = 1.54·10⁻⁴ m²), x0 = 20 µm → C_E0 = 8.85·10⁻¹²·1.54·10⁻⁴/20·10⁻⁶ = 68 pF.

## How to derive: linearisation of the condenser transducer
type: recipe
keywords: derive condenser transducer, linearisation, small signal, board derivation D11, Q + q = C_E (E + e), e = q/C_E0 + E x/x0, open circuit voltage, bias linearises
source: Board Derivations D11; Lecture 5 §4c–4d

**Recognise it by:** "explain the transduction of a condenser microphone" or "why the output is linear in x".

**Steps:**
1. Moving diaphragm: gap x0 + x(t), so $C_E(t) = \dfrac{\varepsilon_0 S}{x_0 + x} = \dfrac{C_{E0}}{1 + x/x_0}$.
2. Charge balance: $Q + q = C_E(t)\,(E + e)$ with E, Q the DC bias and e, q, x small signals.
3. Solve: $E + e = \dfrac{Q + q}{C_{E0}}\,(1 + x/x_0)$.
4. Use Q = C_E0·E and drop the product q·x (small × small): $e = \dfrac{q}{C_{E0}} + E\,\dfrac{x}{x_0}$.
5. Frequency domain (q = i/(jω), x = u/(jω)): $e = \dfrac{i}{j\omega C_{E0}} + \dfrac{E}{j\omega x_0}u$: a capacitor in series with a velocity-controlled source.
6. Open circuit (large R_L, i ≈ 0, q ≈ 0): $e = E\,x/x_0$. The bias makes the output linear in x and sets its size E/x0.
7. Mechanical side (energy method, f = −dW/dx): $f = -\dfrac{E}{j\omega x_0}i - \dfrac{u}{j\omega C_M}$ after the static bias force is balanced by the rest position.

**Check:** without E the term E·x/x0 vanishes; the output would then come only from the nonlinear (squared) term.

## Explain: why a polarisation voltage is used (and electrets)
type: concept
keywords: polarisation voltage, polarization, bias voltage, why bias, linearise, double frequency, electret, prepolarized, externally polarised, stability, 200 V
source: Lecture 5 §4g–4h; Oral Question Bank Topic 5 E3; Oral Topic 05 Traps

- The electrostatic force goes as voltage squared, so without a bias a sinusoidal signal would give output at twice the frequency, and it would be tiny.
- A large bias E makes the small-signal relation linear: e = E·x/x0. The bias linearises; it does not merely "make it louder".
- E/x0 is the transduction factor, so a larger bias or a smaller gap gives a higher sensitivity (M = E·S_D·C_MT/x0).
- The bias is fed through a very large polarisation resistor R1 and blocked from the preamp by a coupling capacitor C1; both must be large enough not to disturb the audio band. The effective load is R_L' = R_L ∥ R_1.
- An electret (pre-polarised) microphone has a permanent charge built into a foil or backplate, so no external supply is needed: used in phones and hearing aids, small and cheap.
- Electrets are less stable over time than externally polarised capsules because the charge slowly decays; measurement microphones are usually externally polarised (typically 200 V).

## Condenser microphone transfer function and sensitivity
type: formula
keywords: condenser microphone sensitivity, e_OC, transfer function, low-pass, M = E S_D C_MT / x0, M_MT, R_MT, C_MT, resonance, Q, open circuit voltage
source: Lecture 5 §4j; Board Derivations D11

**Use when:** open-circuit output of a condenser capsule (R_L' very large, i ≈ 0), C_AB1 ≪ C_AB2.

**Formula:** $e_{OC} = -\dfrac{E S_D C_{MT}}{x_0}\cdot\dfrac{1}{1 - (\omega/\omega_0)^2 + j(\omega/\omega_0)/Q}\;T(j\omega)\,p_i$
$M_{MT} = M_{MD} + S_D^2(M_{A1} + M_{AS})$, $R_{MT} = R_{MD} + S_D^2 R_{AS}$, $\dfrac{1}{C_{MT}} = \dfrac{1}{C_{MD}} + \dfrac{S_D^2}{C_{AB2}}$
$\omega_0 = 1/\sqrt{M_{MT}C_{MT}}$, $Q = \frac{1}{R_{MT}}\sqrt{M_{MT}/C_{MT}}$, sensitivity $M = \dfrac{E S_D C_{MT}}{x_0}$
(plain: M = E*SD*CMT/x0; f0 = 1/(2*pi*sqrt(MMT*CMT)); Q = sqrt(MMT/CMT)/RMT)

**Symbols:** E polarisation (V), x0 gap (m), S_D diaphragm area, M_MD/C_MD/R_MD diaphragm mass/compliance/damping, M_AS/R_AS backplate holes, C_AB2 = V_AB2/(ρc²) back volume, M_A1 front air mass, T(jω) body scattering (1 at low frequency).

**Rules of thumb:** flat (= M) below f0; peak near f0 if Q > 1/√2, at f0·√(1 − 1/(2Q²)); falls 12 dB/octave above.

## How to derive: the condenser microphone sensitivity M = E·S_D·C_MT/x0
type: recipe
keywords: derive condenser sensitivity, board derivation D11, stiffness controlled, displacement, three loop equations, low-pass derivation
source: Board Derivations D11 steps 3–5; Lecture 5 §4j

**Recognise it by:** "derive the sensitivity of the condenser microphone" or "why is it flat below resonance?"

**Steps:**
1. Electrical: large R_L' ⇒ i ≈ 0 ⇒ $e_{OC} = \dfrac{E}{j\omega x_0}u_D = E\,x/x_0$.
2. Acoustic loop: $p_D = T p_i + S_D u_D\,[j\omega(M_{A1} + M_{AS}) + R_{AS} + 1/(j\omega C_{AB2})]$ (C_AB1 dropped).
3. Mechanical loop (with i ≈ 0): $-S_D p_D = u_D\,[j\omega M_{MD} + R_{MD} + 1/(j\omega C_{MD})]$.
4. Eliminate p_D: $S_D T p_i = -u_D\,Z_{MT}$ with $Z_{MT} = j\omega M_{MT} + R_{MT} + 1/(j\omega C_{MT})$.
5. $e_{OC} = -\dfrac{E S_D}{j\omega x_0 Z_{MT}}T p_i$.
6. Below f0 the compliance term dominates: $j\omega Z_{MT} \approx 1/C_{MT}$, so x = C_MT·S_D·p and $M = E S_D C_{MT}/x_0$: frequency independent.
7. Above f0 the mass dominates: $j\omega Z_{MT} \approx -\omega^2 M_{MT}$ → falls as 1/f² (−12 dB/octave): low-pass.

## How to solve: condenser microphone f0, Q and sensitivity
type: recipe
keywords: condenser microphone problem, resonance frequency, quality factor, sensitivity mV/Pa, back volume, backplate holes, Problems 5 type, numerical example
source: Lecture 5 §5 (Problem 5.1); Problems 5 worked; official Solutions 5

**Recognise it by:** diaphragm M_MD, C_MD, R_MD, radius a, backplate M_AS and R_AS, back volume V_AB2, bias E, gap x0; "find f0, Q and the sensitivity".

**Steps:**
1. S_D = πa², S_D².
2. Front air mass M_A1 = 0.6133ρ/(πa) (course convention; the baffled 8ρ/(3π²a) changes f0 by < 1 %).
3. C_AB2 = V_AB2/(ρc²).
4. M_MT = M_MD + S_D²(M_A1 + M_AS); 1/C_MT = 1/C_MD + S_D²/C_AB2; R_MT = R_MD + S_D²R_AS.
5. f0 = 1/(2π√(M_MT C_MT)); Q = √(M_MT/C_MT)/R_MT; M = E·S_D·C_MT/x0; level 20 log10(M/1 V/Pa).

**Check:** f0 of a measurement capsule is 10–50 kHz; Q around 0.3–2.5; M a few to tens of mV/Pa. Watch exponents in S_D²R_AS (10⁻⁸ × 10⁷ = 10⁻¹).

**Example:** ρ = 1.18, c = 344; a = 7 mm, M_MD = 30 mg, C_MD = 2·10⁻⁶ m/N, R_MD = 0.5 N·s/m, M_AS = 200 kg/m⁴, R_AS = 6·10⁷ Pa·s/m³, V_AB2 = 0.5 cm³, E = 200 V, x0 = 20 µm. S_D² = 2.37·10⁻⁸ m⁴, M_A1 = 32.9 kg/m⁴, M_MT = 3.55·10⁻⁵ kg; C_AB2 = 3.58·10⁻¹² m⁵/N, S_D²/C_AB2 = 6618 N/m, C_MT = 1.97·10⁻⁶ m/N; R_MT = 0.5 + 1.42 = 1.92 N·s/m. f0 = 19.0 kHz, Q = 2.21, M = 3.04 mV/Pa (−50.3 dB re 1 V/Pa).

## Condenser microphone: the three-domain equivalent circuit
type: table
keywords: condenser microphone circuit, element glossary, C_AB1, C_AB2, M_AS, R_AS, M_A1, T(s), R_L', C_E0, M_MD, C_MD, R_MD, backplate holes, air gap, LTspice condenser
source: Lecture 5 §4i, §4m

| Domain | Element | Meaning |
|---|---|---|
| electrical | C_E0 | rest capacitance ε0S/x0 |
| | source E·u/(jωx0) (or E·C_E0·u/x0 in parallel with C_E0) | electrostatic transduction |
| | R_L' = R_L ∥ R_1 | preamp input in parallel with the polarisation resistor |
| mechanical | M_MD, C_MD, R_MD | diaphragm mass, compliance (tension), damping |
| | sources E·i/(jωx0) and S_D·p_D | electrostatic and acoustic reaction forces |
| acoustic | C_AB1 | small air volume between diaphragm and backplate (gap) |
| | M_AS, R_AS | mass and damping of the backplate holes |
| | C_AB2 | larger back volume |
| | M_A1 | front air mass (radiation impedance) |
| | T(s)·p_i | incident pressure with body scattering |

Topology: diaphragm volume velocity S_D·u_D is injected at the gap node (C_AB1 to ground), which connects through R_AS + M_AS to C_AB2 (to ground). With C_AB1 ≪ C_AB2 the gap compliance drops out.

**Traps:** the lecturer's correction (not in Leach or Beranek): most loss happens as squeeze-film damping in the thin front gap, not in the backplate holes. The model still puts it in R_AS.

## How to read f_s and Q from a measured condenser microphone response
type: recipe
keywords: resonance frequency from measurement, Q from measurement, phase -90 degrees, sensitivity ratio, Lab C, f_s, extract Q, calibration curve, 4133, 4134
source: Lecture 5 §4k; Board Derivations D15; Oral Question Bank Topic 5 F1

**Recognise it by:** a measured sensitivity (magnitude and phase) of a condenser mic; "find f_s and Q".

**Steps:**
1. Model: $H = \dfrac{G}{1 - x^2 + jx/Q}$, x = f/f_s.
2. At x = 1: H = −jGQ: the phase is 90° below its low-frequency value and |H| = G·Q.
3. f_s = the frequency where the phase has dropped 90° from the mid-band phase.
4. Q = |H(f_s)| / |H(f ≪ f_s)|, the linear ratio.
5. In dB: 20 log10(Q) relative to the flat band.

**Check:** Q < 1 gives a drop at f_s (negative dB), not a bump. Don't assume a resonance always means a peak.

**Example:** flat band 12 mV/Pa, phase −90° at 22 kHz where |H| = 6 mV/Pa → f_s = 22 kHz, Q = 0.5 (−6.0 dB). Lab C: 4134 pressure mic f_s 20.2 kHz, Q 0.84; 4133 free-field mic f_s 22.9 kHz, Q 0.34.

## Low-frequency droop: preamplifier input impedance
type: formula
keywords: low frequency droop, preamplifier input impedance, polarisation resistor, high-pass, R_L C_E0, gigaohm, output impedance condenser, capacitive source
source: Lecture 5 §4g, §4l; Oral Question Bank Topic 5 F3; Oral Topic 05 Traps

**Use when:** checking whether the preamp load keeps a condenser mic flat at low frequency.

**Formula:** the capsule is a capacitive source (≈ C_E0); with the load R_L' it forms a first-order high-pass with corner $f_c \approx \dfrac{1}{2\pi R_L' C_{E0}}$
(plain: fc = 1/(2*pi*RL*CE0))

**Symbols:** R_L' = R_L ∥ R_1 (Ω), C_E0 rest capacitance (F). The exact output capacitance from the lecture, $C_1 = [1/C_{E0} - E^2C_{MT}/x_0^2]^{-1}$, is only slightly larger than C_E0.

**Rules of thumb:** with tens of pF the load must be in the gigaohm range: that is why polarisation resistors and preamp inputs are GΩ.

**Example:** C_E0 = 68 pF, R_L' = 1 GΩ → f_c = 1/(2π·10⁹·68·10⁻¹²) = 2.3 Hz. With only 10 MΩ: 234 Hz, a clearly audible bass loss.

## Microphone body scattering: T(s) and the plane-reflection model
type: formula
keywords: scattering, diffraction, microphone body, T(s), free-field correction, pressure doubling, 6 dB, kR, radiation impedance, plane reflection, rigid diaphragm, +10 dB
source: Lecture 6 §2–3; Board Derivations D12; Oral Topic 05

**Use when:** the pressure on the diaphragm of a microphone in a free field at normal incidence, up to the first scattering peak.

**Formula:** $p_D = \left(1 + \dfrac{Z_{AR}}{\rho c/S}\right)p_i = T(s)\,p_i$
(plain: T = 1 + Z_AR/(rho*c/S))

**Symbols:** Z_AR radiation impedance of the diaphragm face, S its area, p_i the undisturbed incident pressure.

**Rules of thumb:** low ka: Z_AR ≈ jωM_A1 ≪ ρc/S → T → 1 (0 dB). High ka: Z_AR → ρc/S → T → 2 (+6 dB, pressure doubling at a rigid wall). The full numerical result with rim diffraction: ≈ 0 dB for kR ≲ 0.3, +4 dB at kR = 1, ≈ +10 dB at kR ≈ 3, a dip near kR ≈ 6.

**Traps:** the plane-reflection model ignores the corners/rim, so it under-predicts the +10 dB peak.

**Example:** ½-inch capsule R = 6.35 mm: kR = 1 at c/(2πR) = 8.6 kHz (c = 343); 1-inch: 4.3 kHz.

## How to derive: T(s) for a rigid diaphragm
type: recipe
keywords: derive T(s), board derivation D12, reflection factor, rigid diaphragm, re-radiated pressure, scattering derivation
source: Board Derivations D12; Lecture 6 §3

**Recognise it by:** "how does the microphone body affect the measured pressure?"

**Steps:**
1. Incident plane wave on the diaphragm area S: $p_i = \frac{\rho c}{S}U$.
2. Reflection factor of the face: $R = \dfrac{Z_{ad} - \rho c/S}{Z_{ad} + \rho c/S}$; a condenser diaphragm is acoustically very stiff (Z_ad → ∞), so R = 1 and the reflected volume velocity U_r = U.
3. The reflected flow is re-radiated through the radiation impedance: $p_r = Z_{AR}U_r = Z_{AR}\frac{S}{\rho c}p_i$.
4. $p_D = p_i + p_r = (1 + Z_{AR}/(\rho c/S))\,p_i = T p_i$.
5. Limits: 1 at low ka, 2 (+6 dB) at high ka. In the circuit: p_i in series with a copy of the radiation network driven by a VCCS of gain 1/R_A2.

## Explain: free-field versus pressure microphones
type: concept
keywords: free-field microphone, pressure microphone, diffuse-field microphone, compensation, over-damped, body boost, 4133, 4134, coupler, flush mount, pointed at source, Lab B
source: Lecture 6 §1; Oral Topic 05; Oral Question Bank Topic 5 E4, F1, F4

- Once the body is comparable to the wavelength it reflects and diffracts the wave, so the pressure on the diaphragm rises above the undisturbed field (up to about +10 dB at kR ≈ 3 at normal incidence).
- A free-field microphone should report the pressure that existed before it was placed. Its capsule is over-damped so that capsule response × body boost is flat; it must be pointed at the source (0° incidence).
- A pressure microphone is flat to the pressure actually on its diaphragm. It belongs in couplers, calibrators, ear simulators, flush in a wall, and (with care) diffuse fields.
- The difference is the compensation of the body, not the capsule principle.
- Lab C: 4134 (pressure) Q = 0.84, small rise before resonance; 4133 (free field) Q = 0.34, −8.6 dB at 20 kHz, which cancels its own body boost.
- Lab B: a 0.25 m cylinder mock-up gave +8.6 dB at 1155 Hz on axis (kR = 2.6), 90° within +2 dB, invisible below 200 Hz.
- Body scattering of a microphone and box diffraction of a loudspeaker are the same physics by reciprocity.

## Gradient (pressure-difference) microphone principle
type: formula
keywords: gradient microphone, pressure gradient, pressure difference, open back, figure-8, bidirectional, cos theta, p_D = j k dl p cos theta, directional microphone
source: Lecture 5 §2a

**Use when:** sound reaches both sides of the diaphragm (open back), plane wave, path difference Δl.

**Formula:** $p_D = p_F - p_B = -\Delta l\cos\theta\,\dfrac{dp}{dx} = jk\,\Delta l\,p\cos\theta$
(plain: |pD/p| = k*dl*|cos(theta)|, k = 2*pi*f/c)

**Symbols:** Δl effective acoustic path from front to back (m), θ angle of incidence, k = ω/c.

**Rules of thumb:** figure-8 pattern (cos θ), nulls at 90°, back lobe in antiphase. The driving pressure rises 6 dB/octave, so the diaphragm must be mass-controlled to be flat; weak bass and poor low-frequency signal-to-noise.

**Example:** Δl = 1 cm, c = 343: at 1 kHz kΔl = 0.183 → −14.7 dB re the pressure; at 100 Hz −34.7 dB.

## The cardioid family: combination microphones
type: table
keywords: cardioid, supercardioid, hypercardioid, subcardioid, omnidirectional, figure-8, polar pattern, directivity pattern, B parameter, combination microphone, 1 + B cos theta, null angle, rear rejection
source: Lecture 5 §2e

A combination microphone adds an internal delay path Δl' to the external path Δl cos θ: $p_D = jk\,p\,\Delta l'(1 + B\cos\theta)$, $B = \Delta l/\Delta l'$, normalised pattern $R(\theta) = \dfrac{1 + B\cos\theta}{1 + B}$ (plain: R = (1+B*cos(th))/(1+B)).

| Pattern | B | R(90°) | R(180°) | null angle (cos θ = −1/B) |
|---|---|---|---|---|
| omnidirectional | 0 | 0 dB | 0 dB | none |
| subcardioid | 1/2 | −3.5 dB | −9.5 dB | none |
| cardioid | 1 | −6.0 dB | null | 180° |
| supercardioid | √3 | −8.7 dB | −11.4 dB | 125.3° |
| hypercardioid | 3 | −12.0 dB | −6.0 dB | 109.5° |
| figure-8 (pure gradient) | ∞ | null | 0 dB (antiphase) | 90° |

**Rules of thumb:** "1" is the pressure part, "B cos θ" the gradient part; a cardioid is equal parts. More gradient → stronger proximity effect.

## How to solve: a directional microphone's response at an angle
type: recipe
keywords: polar pattern value, response at angle, null angle, front to back ratio, cardioid calculation, B from path lengths, directional microphone problem
source: Lecture 5 §2e

**Recognise it by:** external path Δl and internal path Δl' (or a named pattern); "find the response at θ, the null, the rear rejection".

**Steps:**
1. B = Δl/Δl' (or from the table: cardioid 1, supercardioid √3, hypercardioid 3).
2. R(θ) = (1 + B cos θ)/(1 + B); in dB: 20 log10|R|.
3. Null where 1 + B cos θ = 0: θ = arccos(−1/B) (exists only for B ≥ 1).
4. Rear (180°): |1 − B|/(1 + B).
5. Absolute level on axis: |p_D| = k·Δl'·(1 + B)·|p|.

**Check:** R(0°) = 1 always; a negative R means the lobe is in antiphase.

**Example:** Δl = 6 mm, Δl' = 6 mm → B = 1 (cardioid): R(90°) = 0.5 (−6.0 dB), null at 180°. Δl = 9 mm, Δl' = 3 mm → B = 3 (hypercardioid): null at 109.5°, rear lobe 0.5 (−6.0 dB) in antiphase.

## Explain: classification of microphones (closed/open, two meanings of "pressure")
type: concept
keywords: microphone classification, closed microphone, open microphone, pressure microphone meaning, gradient, combination, free field, diffuse field, flush mount, audio jargon
source: Lecture 5 §3; Lecture 6 §1

- Closed microphones have a sealed back and respond to the pressure p alone; in audio jargon they are called "pressure" microphones and are omnidirectional at low frequency.
- Closed microphones come in two measurement flavours: (a) for cavities, flush mounting and diffuse fields ("pressure" microphones in the measurement sense, flat to the pressure at the diaphragm) and (b) for free field at normal incidence, designed to compensate the body's pressure build-up (T(s)).
- Open microphones let sound reach the back of the diaphragm: pure gradient (figure-8, ribbon) or combination (cardioid family, with an internal delay path).
- Do not confuse "pressure" in the audio sense (sealed back) with "pressure" in the measurement sense (not compensated for the body, used in couplers and walls).
- The condenser principle can be built in any of these forms; the dynamic principle too (moving coil pressure mic, ribbon gradient mic).

## Traps: condenser and directional microphones
type: trap
keywords: traps, condenser microphone mistakes, band-pass, gyrator, bias louder, free-field vs pressure, low preamp impedance, Q below 1, exponent slip, front air mass, droop
source: Oral Topic 05 Traps; Lecture 5 §4k, §5; Problems 5 worked

- "The condenser mic is a band-pass like the dynamic mic" is wrong: it is a stiffness-controlled low-pass, because the output follows displacement (e = E·x/x0) and x ∝ p below resonance. The lecture note's phrase "no gyrator, so low-pass" is a loose way of saying this.
- "The bias just makes it louder" is incomplete: the bias linearises the transducer (no 2f output) and sets the factor E/x0.
- "Free-field vs pressure mic is a capsule type" is wrong: it is about compensating the body boost.
- A too-low preamp input impedance makes the output droop at low frequency (C_E0 is only tens of pF).
- "A resonance always gives a peak" is wrong: for Q < 1 the level at f_s is below the flat band (negative dB).
- S_D²R_AS: 10⁻⁸ × 10⁷ = 10⁻¹, not 10². A slip of 1000× turns Q ≈ 2.4 into 0.006.
- Forgetting the front air mass M_A1 raises f0 by ~2 % in the course problem (10.8 kHz instead of 10.6 kHz).
- A free-field microphone pointed sideways is wrongly compensated; its correction is for 0° incidence.
- The cardioid has its null at 180°, not at 90° (that is the figure-8).
