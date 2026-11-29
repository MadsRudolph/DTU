# 34870 Topic 6: Metrology, uncertainty, acoustic calibration (Lecture 6, Lab C)

## Explain: the metrology vocabulary (uncertainty, traceability, repeatability, reproducibility)
type: concept
keywords: explain uncertainty, traceability, repeatability, reproducibility, true value, measurement error, measurand, GUM, VIM, metrology, usikkerhed, sporbarhed, oral topic 6
source: Lecture 6 §4–5; Oral Topics 06; Oral Question Bank Topic 6 E3

- **Metrology** (BIPM): the science of measurement and its application, whatever the uncertainty and field.
- **Measurand**: the quantity you want, e.g. a microphone's sensitivity in mV/Pa.
- **True value**: the value we seek. It is never known, only estimated.
- **Measurement error** = result minus true value. So the error is also unknown.
- **Measurement uncertainty**: a parameter (e.g. a standard deviation) describing the spread of values that could reasonably be attributed to the measurand. You state it with every result.
- **Repeatability**: spread under the *same* conditions (same operator, instrument, place, short time). Lab C: same mic in the same calibrator, re-seated 2–3 times.
- **Reproducibility**: spread under *changed* conditions (another operator, lab, day, instrument or calibrator). It is larger than repeatability.
- **Traceability**: an unbroken, documented chain of calibrations back to the SI, each step with its own uncertainty.

**Traps:** error ≠ uncertainty. A result without an uncertainty says nothing about how far it can be trusted.

## GUM combined standard uncertainty
type: formula
keywords: GUM, combined standard uncertainty, uncertainty propagation, sensitivity coefficient, partial derivative, correlation, covariance, measurement model, u_c, usikkerhedsbudget
source: Lecture 6 §5; Board Derivations D13

**Use when:** a result y is computed from several measured inputs x_i and you need its uncertainty.

**Formula (uncorrelated inputs):** $u_c^2(y) = \sum_i \left(\dfrac{\partial f}{\partial x_i}\right)^2 u^2(x_i)$
(plain: uc^2 = sum( (df/dxi)^2 * u(xi)^2 ))

**Correlated inputs** add $2\sum_{i<j} \dfrac{\partial f}{\partial x_i}\dfrac{\partial f}{\partial x_j}u(x_i)u(x_j)r(x_i,x_j)$.

**Symbols:** measurement model $Y = f(X_1,\dots,X_n)$, estimate $y = f(x_1,\dots,x_n)$; $c_i = \partial f/\partial x_i$ the **sensitivity coefficient** (how much y moves per unit of x_i; can be found as Δy/Δx_i by "vary one input and see the effect"); $u(x_i)$ the standard uncertainty (a standard deviation); $r$ the correlation coefficient.

**Rules of thumb:** by the central limit theorem y tends to a normal distribution even if the x_i are not normal.

**Traps:** the GUM "sensitivity coefficient" ∂f/∂x has nothing to do with a microphone's "pressure sensitivity" M in mV/Pa. Same word, different thing.

## Type A, type B and expanded uncertainty
type: formula
keywords: type A, type B, rectangular distribution, a over sqrt 3, expanded uncertainty, coverage factor k=2, 95 %, standard deviation of the mean, s/sqrt(n), certificate, calibrator tolerance
source: Board Derivations D13; Oral Topics 06; Oral Question Bank Topic 6 F4

**Type A:** evaluated by statistics of repeated readings. Standard uncertainty of a mean of n readings: $u = s/\sqrt{n}$.

**Type B:** everything else: certificate, data sheet, stated tolerance, model constants. A tolerance ±a with a rectangular distribution gives $u = a/\sqrt3$.

**Expanded uncertainty:** $U = k\,u_c$ with $k = 2$ for about 95 % coverage.

**In Lab C:** spread of repeated readings and the averaging = type A; the calibrator certificate value, the card's stated tolerance and the model constants = type B.

**Example:** a calibrator certificate says ±0.2 dB (rectangular) → u = 0.2/√3 = 0.115 dB, i.e. 1.34 % in pressure ((10^(0.2/20) − 1)/√3). Five repeated readings with s = 0.05 dB → u_A = 0.05/√5 = 0.022 dB.

**Rules of thumb:** 0.1 dB ≈ 1.2 %.

## How to derive: relative uncertainty of a sensitivity M = e/p (product or quotient)
type: recipe
keywords: derive, uncertainty of sensitivity, relative uncertainty, quotient, product, quadrature, M = e/p, calibration uncertainty, D13
source: Board Derivations D13

**Recognise it by:** "what is the uncertainty of the sensitivity measured with a calibrator?" or any result that is a product/quotient of inputs.

**Steps:**
1. Model: $M = e/p$ (output voltage over the calibrator pressure).
2. Sensitivity coefficients: $c_e = \partial M/\partial e = 1/p$, $c_p = \partial M/\partial p = -e/p^2$.
3. GUM: $u_c^2(M) = c_e^2u^2(e) + c_p^2u^2(p)$.
4. Divide by $M^2 = e^2/p^2$: $\left(\dfrac{u_c}{M}\right)^2 = \left(\dfrac{u(e)}{e}\right)^2 + \left(\dfrac{u(p)}{p}\right)^2$. For a product or quotient the **relative** uncertainties add in quadrature.
5. Expand: $U = 2u_c$ (≈ 95 %).

**Check:** the largest relative term dominates; a term 3× smaller adds only ~5 %.

**Example:** e = 12.0 mV with u(e) = 0.03 mV (0.25 %); calibrator ±0.2 dB rectangular → u(p)/p = 1.34 %. Then u_c/M = √(0.25² + 1.34²) % = 1.37 %, U = 2.7 % (k = 2). The calibrator dominates.

## How to solve: uncertainty of a condenser-microphone sensitivity from a diaphragm parameter
type: recipe
keywords: Problems 6, uncertainty condenser microphone, sensitivity coefficient dM/dC_MD, C_MD, compliance, M = E S_D C_MT / x0, quotient rule, LTspice tolerance, finite difference
source: Lecture 6 §10 Problems 6.1–6.2

**Recognise it by:** "which parameters affect the low-frequency sensitivity, and what is u_c(M) for a 10 % spread in C_MD?"

**Steps:**
1. Model (flat band): $M = \dfrac{E S_D C_{MT}}{x_0}$, $C_{MT} = \left(\dfrac{1}{C_{MD}} + \dfrac{S_D^2}{C_{AB}}\right)^{-1}$.
2. M does not contain $M_{MD}$ or $R_{MD}$, so those coefficients are 0 (mass and damping matter only near and above resonance).
3. $\dfrac{\partial M}{\partial C_{MD}} = \dfrac{E S_D}{x_0}\cdot\dfrac{1}{C_{MD}^2(1/C_{MD} + S_D^2/C_{AB})^2}$ (quotient rule).
4. $u_c(M) = \dfrac{\partial M}{\partial C_{MD}}\,u(C_{MD})$.
5. LTspice check: change C_MD by ± the uncertainty and read the change in M at 250 Hz (finite difference).

**Example:** E = 200 V, S_D = 2.5447·10⁻⁴ m², x₀ = 20 µm, C_MD = 4·10⁻⁶ m/N, S_D²/C_AB = 9042 N/m → M = 9.82 mV/Pa, ∂M/∂C_MD = 2370 (V/Pa)/(m/N). With **5 %** on C_MD: u_c = 2370 × 2·10⁻⁷ = **0.474 mV/Pa** (finite difference: +0.473 / −0.475). (With 10 %: 0.948 mV/Pa.)

**Traps:** too simple in reality: C_MD changes the static deflection and hence x₀ (correlated inputs); E, x₀, S_D, temperature and static pressure (through C_AB) also contribute.

## Explain: the calibration hierarchy and traceability chain
type: concept
keywords: calibration chain, hierarchy, primary standard, secondary standard, working standard, national metrology institute, DFM, BIPM, key comparison, traceability, kalibreringskæde, pistonphone, sound calibrator
source: Lecture 6 §6; Quiz Feedback Lab C Q10; Oral Topics 06

- **National standard (primary):** laboratory standard microphones (B&K 4160/4180) calibrated absolutely by **reciprocity**. In Denmark DFM does it (cellar of building 352).
- **Secondary standard → working standard → measurement instrument.** Each step is a comparison against the step above, and **uncertainty grows on the way down**.
- National institutes (DFM, NPL, PTB, NIST …) sit under the BIPM and check each other through **key comparisons** (travelling microphone sets). There is no single world standard.
- **Pistonphone** = laboratory reference (secondary calibration, low uncertainty).
- **Sound calibrator** = field instrument for **verification** of a measurement chain, "should be called a verificator".
- Draw at the board: a vertical chain national → secondary → working → instrument, with an arrow "uncertainty grows".

**Traps:** the teachers' Lab C feedback: a calibrator is not meant for calibration despite its name; the actuator calibration should use the pistonphone for the level.

## How to derive: reciprocity calibration of three microphones
type: recipe
keywords: reciprocity calibration, primary calibration, three microphones, pairs, coupler, pressure reciprocity, free-field reciprocity, transfer impedance, absolute calibration, D16, reciprocal transducer
source: Lecture 6 §6; Board Derivations D16; Oral Question Bank Topic 6 E2

**Recognise it by:** "how is the primary reference for acoustic measurement realised?"

**Steps:**
1. A condenser microphone is **reciprocal**: the same constant links pressure→voltage and current→volume velocity. As a source: $U_1 = M_1 i_1$.
2. In a small coupler: $p_2 = Z_{a,12}U_1$ with $Z_{a,12} \approx \gamma p_s/(j\omega V)$ (a compliance, known from geometry and static pressure).
3. Receiver: $e_2 = M_2 p_2$. Measured electrical transfer impedance: $Z_{e,12} = e_2/i_1 = M_1M_2Z_{a,12}$ → gives the product $M_1M_2$.
4. Repeat for pairs (1,3) and (2,3).
5. $M_1 = \sqrt{\dfrac{(M_1M_2)(M_1M_3)}{M_2M_3}}$, then $M_2 = (M_1M_2)/M_1$, $M_3 = (M_1M_3)/M_1$. Absolute: no reference microphone.

**Example:** products 1.2·10⁻⁴, 1.5·10⁻⁴, 1.8·10⁻⁴ (V/Pa)² for pairs 12, 13, 23 → M₁ = √(1.2·1.5/1.8)·10⁻² = 10 mV/Pa, M₂ = 12 mV/Pa, M₃ = 15 mV/Pa.

**Variants:** **pressure reciprocity** in a coupler (4 coupler lengths 3.5/5.5/7.5/9.5 mm; unreliable at high frequency because the cavity field gets complicated); **free-field reciprocity** facing each other at distance d₁₂ in an **anechoic** room. "The standard is the method, not the microphones": a 4th mic can ride along and come out calibrated.

## Pistonphone pressure
type: formula
keywords: pistonphone, p = gamma p_s dV/V, adiabatic compression, 124 dB, 250 Hz, barometer correction, static pressure, B&K 4228, volume velocity source, D14
source: Lecture 6 §8; Board Derivations D14; Oral Question Bank Topic 6 F5

**Use when:** explaining why a pistonphone gives a trustworthy pressure, or deriving its level.

**Formula:** $|p| = \gamma p_s \dfrac{\Delta V}{V} \;(= \rho c^2\,\Delta V/V)$
(plain: p = gamma*ps*dV/V)

**Derivation:** adiabatic $pV^\gamma$ = const → $dp/p_s = -\gamma\,dV/V$. In circuit form: a rigid piston is a volume-velocity source into the cavity compliance $C_A = V/(\gamma p_s)$, $p = U/(j\omega C_A)$.

**Symbols:** γ = 1.4, p_s static pressure (≈ 101.3 kPa), ΔV swept volume, V cavity volume.

**Rules of thumb:** only geometry and p_s enter → very stable; the level ∝ p_s, so read a barometer at the same time and correct (no feedback inside).

**Example:** 124 dB = 31.7 Pa rms needs ΔV/V = 31.7/(1.4 × 101 325) = 2.2·10⁻⁴ (rms). At p_s = 990 hPa instead of 1013.25 hPa the level is 20 log(990/1013.25) = −0.20 dB lower.

## Explain: sound calibrator vs pistonphone
type: concept
keywords: sound calibrator, pistonphone, 94 dB, 1 kHz, 114 dB, 124 dB, 250 Hz, field verification, laboratory reference, feedback microphone, B&K 4231, 4230, 4228, low source impedance, verificator
source: Lecture 6 §8, Problems 6.3; Oral Question Bank Topic 6 F2

| | Sound calibrator | Pistonphone |
|---|---|---|
| Signal | 1 kHz (or 250 Hz), **94 dB** (1 Pa) or 114 dB (10 Pa) | **250 Hz, 124 dB** (31.7 Pa) |
| Use | field verification of the whole chain | laboratory reference, secondary calibration |
| How | small loudspeaker in a coupler; 4231 holds the level with a built-in feedback mic; older 4230 uses a Helmholtz resonator behind the diaphragm | cam-driven pistons pump a known volume into a closed cavity (4228); no feedback, barometer correction |
| Uncertainty | larger | lower: depends only on ΔV, V and p_s |

- Both apply a **known pressure** to the microphone. For that pressure not to depend on which microphone is inserted, the device needs a **low internal (source) impedance**.
- The commercial calibrator achieves low source impedance by tuning two resonances (diaphragm/suspension and the Helmholtz neck + rear volume) to the calibration frequency.
- One mid-band frequency is enough for verification; the frequency shape comes from elsewhere (actuator).

## How to solve: why the calibrator pressure is independent of the microphone (cavity loading)
type: recipe
keywords: Problems 6.3, pistonphone circuit, cavity compliance, microphone acoustic impedance, parallel, volume velocity source, equivalent volume, larger cavity, lumped
source: Lecture 6 §10 Problem 3

**Recognise it by:** "draw the pistonphone circuit; when is the pressure independent of the inserted microphone?"

**Steps:**
1. The piston is heavy and stiff → ideal **volume-velocity source** $U_i$.
2. It feeds the cavity compliance $C_A = V/(\rho c^2)$ **in parallel** with the microphone's acoustic impedance $Z_A$, both to ground (ambient).
3. $p = \left(\dfrac{1}{j\omega C_A} \,\Big\|\, Z_A\right)U_i$.
4. Independence requires $|Z_A| \gg 1/(\omega C_A)$: a **larger cavity** makes the microphone matter less.
5. Limit: the cavity must stay small against the wavelength so it is still one lumped compliance.

**Check:** if the mic is stiff (a compliance with equivalent volume V_eq), the pressure drops by V/(V + V_eq).

**Example:** cavity 20 cm³, microphone equivalent volume 0.05 cm³ → 20 log(20/20.05) = −0.022 dB. Environment: C_A contains p_s → barometric correction.

## Explain: calibrating a condenser microphone with an electrostatic actuator (Lab C)
type: concept
keywords: electrostatic actuator, Lab C, actuator calibration, frequency response shape, pressure response, no scattering, H_21_ref, system reference, absolute level from calibrator, 4133, 4134, free-field, pressure-field, GRAS 14AA
source: Lecture 6 §9; Lab C Preparation; Oral Question Bank Topic 6 E1

- A metal grid sits just above the diaphragm (protection grid removed), driven by a **high DC voltage (≈ 800 V) plus an AC signal**. The electric field pulls directly on the diaphragm.
- **No sound field → no scattering, no room**: it gives the **pressure** frequency response, cleanly.
- It gives the **shape** only. The absolute force depends on the grid–diaphragm distance and voltages, which are not known accurately. The **level** comes from a calibrator or pistonphone at one frequency: scale the actuator curve so it equals that sensitivity at the calibration frequency (choose a frequency where the response is still flat).
- First measure the measurement system alone ($H_{21,ref}$) and divide by it: the DAQ and conditioning amplifier are not flat in magnitude or phase near 50 kHz.
- **Which mic is which:** the free-field mic (B&K 4133) is heavily damped and droops early in the actuator response (it must cancel the +6…+10 dB body scattering in a free field); the pressure mic (4134) is flat. The difference ≈ the free-field correction.

**Our result (Lab C):** 4134 f_s 20.2 kHz, Q 0.84; 4133 f_s 22.9 kHz, Q 0.34 (fit: 20.8/0.81 and 21.1/0.39). Sensitivities at 1 kHz 10.98 and 13.03 mV/Pa.

## How to derive: reading f_s and Q from a measured response
type: recipe
keywords: resonance frequency f_s, quality factor Q, phase -90 degrees, read off, |H(fs)|/|H(low)|, second-order low-pass, condenser microphone, actuator response, D15, Q less than 1, drop
source: Lecture 6 §7; Board Derivations D15; Lab C Preparation

**Recognise it by:** "how do you get f_s and Q from the measured actuator response?"

**Steps:**
1. Model: $H = \dfrac{G}{1 - x^2 + jx/Q}$, $x = f/f_s$ (2nd-order low-pass, stiffness-controlled below f_s).
2. At $x = 1$: $H = G/(j/Q) = -jGQ$ → phase **−90°**, $|H| = GQ$.
3. So **f_s** = the frequency where the phase has fallen 90° from its low/mid-frequency value.
4. **Q** = $|H(f_s)|/|H(f \ll f_s)|$, a **linear** ratio.
5. Better: least-squares fit of $G/(1 - x^2 + jx/Q)$ to the complex data (needs no phase reference).

**Check:** Q < 1 → the response is **down** at f_s and 20 log Q is negative.

**Example:** phase −90° at 18.0 kHz, |H| there 7.1 mV/Pa, flat value 12.5 mV/Pa → f_s = 18.0 kHz, Q = 0.568 (−4.9 dB).

**Traps:** with a heavily damped capsule the phase has already fallen several degrees at 1 kHz (−8° at f/f_s = 0.05 for Q = 0.34). Referencing the phase near 1 kHz puts f_s about 2 % high: reference it at 60–300 Hz. For the 4133 the read-off and the fit differ by 9 % (the air-film damping is not one lumped resistor).

## Backplate mass and damping from measured f_s and Q (Lab C LTspice fit)
type: formula
keywords: Lab C LTspice, backplate, M_AS, R_AS, M_MT, C_MT, fit model to f_s and Q, condenser microphone model, squeeze film damping, 11.1 mV/Pa
source: Lab C Preparation (LTspice model)

**Use when:** turning a measured f_s and Q into the circuit's acoustic mass and resistance behind the diaphragm.

**Formula:** $M_{MT} = \dfrac{1}{(2\pi f_s)^2C_{MT}}$, $\;M_{AS} = \dfrac{M_{MT} - M_{MD}}{S_D^2} - M_{A1}$, $\;R_{AS} = \dfrac{1}{S_D^2}\dfrac{1}{Q}\sqrt{\dfrac{M_{MT}}{C_{MT}}}$
(plain: MMT = 1/((2*pi*fs)^2*CMT); MAS = (MMT-MMD)/SD^2 - MA1; RAS = 1/SD^2/Q*sqrt(MMT/CMT))

**Symbols (Lab C brief):** S_D = 62.9 mm² (8.95 mm effective diameter), C_MT = 18.4 µm/N (C_MD 0.02 mm/N stiffened 9 % by the 126.4 mm³ back volume), M_MD = 1.5 mg.

**Example:** f_s = 20 kHz, Q = 0.45 → M_MT = 3.44 mg, R_AS = 2.4·10⁸ Pa·s/m³ (Q = 0.95 → 1.15·10⁸). M_AS ≈ 440 kg/m⁴ with an unflanged-end radiation mass M_A1 = 0.6133ρ/(πa) ≈ 52 kg/m⁴ (418 kg/m⁴ with the baffled 8ρ/(3π²a) = 72 kg/m⁴).

**Rules of thumb:** model sensitivity E S_D C_MT/x₀ = 11.1 mV/Pa (below the nominal 12.5); bare resonance without backplate air 28.4 kHz, so a measured ≈ 20 kHz means the air in the backplate roughly doubles the moving mass.

**Traps:** don't align both microphones' model curves to the data at 1 kHz: one diaphragm data set for two microphones should leave a bias (4133 sits 1.4 dB above the model), and that bias is the result.

## Explain: free-field vs pressure microphones and body scattering
type: concept
keywords: free-field microphone, pressure microphone, scattering, diffraction by microphone body, kR, excess pressure, +10 dB, free-field correction, Lab B, cylinder, 1/2 inch, size effect
source: Lecture 6 §1–2, §9

- A microphone is an obstacle. Once it is not small against λ, the pressure on its diaphragm differs from the undisturbed pressure.
- **Free-field microphone:** meant to report the pressure that existed *before* it was placed in the field (0°, pointed at the source). Its own response **compensates** (droops) for the pressure build-up of its body.
- **Pressure microphone:** for places where it does not disturb the field: flush in a wall, closing a coupler/calibrator cavity, ear simulators, diffuse field. Flat to the pressure actually on the diaphragm.
- Excess pressure at the diaphragm centre, normal incidence: kR ≲ 0.3 → 0 dB; kR = 1 → +4 dB; kR ≈ 3 → **+10 dB** (first peak); kR ≈ 6 → −1 dB (edge waves in antiphase); kR ≈ 9 → +10 dB.
- ½″ capsule (R = 6.35 mm, c = 343): kR = 1 at 8.6 kHz, kR = 3 at 25.8 kHz. 1″: 4.3 / 12.9 kHz; ¼″: 17 / 52 kHz.
- **Free-field correction** = undisturbed pressure / pressure at the diaphragm (not the mic output). Largest at 0°.
- Bigger mic → more field disturbance, more sensitivity, lower maximum frequency.
- Lab B measured it on a 250 mm wooden cylinder: 0° peak +8.6 dB at 1155 Hz.

## How to derive: the plane-reflection model of body scattering, T(s)
type: recipe
keywords: derive T(s), scattering factor, plane reflection, pressure doubling, +6 dB, radiation impedance, Z_ar, rho c / S, Gpb, controlled source, Leach eq 5.1, D12
source: Lecture 6 §3; Board Derivations D12

**Recognise it by:** "include the scattering of the microphone body in the model" / "where does T(s) come from?"

**Steps:**
1. Incident wave on the diaphragm area S: $p_i = \dfrac{\rho c}{S}U$.
2. Reflection: $U_r = \dfrac{Z_{ad} - \rho c/S}{Z_{ad} + \rho c/S}U$. A condenser diaphragm is acoustically rigid ($Z_{ad} \to \infty$) → $U_r = U$.
3. Re-radiated pressure on the face: $p_r = Z_{ar}U_r = Z_{ar}\dfrac{S}{\rho c}p_i$.
4. $p_D = p_i + p_r = \left(1 + \dfrac{Z_{ar}}{\rho c/S}\right)p_i = T(s)\,p_i$.
5. Low frequency: $Z_{ar} \approx j\omega M_{A1}$ tiny → T → 1. High frequency: $Z_{ar} \to \rho c/S$ → T → 2 (**+6 dB**, rigid-wall doubling).
6. Circuit: a VCCS of gain $1/R_{A2}$ ($R_{A2} = \rho c/S$), controlled by p_i, drives a copy of the radiation network in series with the p_i source.

**Check:** the model ignores the rim (edge diffraction), so it stays near +6 dB where the true curve peaks at about +10 dB (kR ≈ 3). Valid up to the first peak, which is enough because mics are not used above it.

**Traps:** switch the scattering source **on only in a sound field**, off for an actuator (Lab C).

## Noise floor and synchronous averaging
type: formula
keywords: noise floor, averaging, Nav, synchronous averaging, multitone, 10 log N, signal-to-noise, Lab C noise, 12 dB
source: Lab C Preparation Part 3; Oral Topics 06 (own result)

**Use when:** predicting how much more averaging lowers the noise floor of a synchronous (multitone) measurement.

**Formula:** noise floor drop $= 10\log_{10}(N_2/N_1)$ dB
(plain: dL = 10*log10(N2/N1))

**Why:** the averaging is synchronous with the signal, so the signal stays; uncorrelated noise drops by √N in amplitude.

**Example:** Nav 8 → 128: 10 log 16 = 12.0 dB lower. Lab C measured 11.6 dB for Nav 4 → 64 (expected 12.0 dB).

**Traps:** mains hum (50 Hz and harmonics) is not random and does not average away.

## Explain: SI units and how to write values
type: concept
keywords: SI, 2019 redefinition, seven defining constants, writing units, unit symbols, prefixes, powers of ten, acoustic units, m^5/N, kg/m^4, Pa s/m^3, unit brackets, BIPM SI brochure
source: Lecture 6 §4; Quiz Feedback §1 points 4–6

- Since **20 May 2019** all SI units are defined through seven exact constants (Δν_Cs, c, h, e, k, N_A, K_cd). The base units are derived from them; the uncertainty now sits in how a unit is *realised*, not in the constants.
- A value = number × unit (a product). Unit symbols upright, no full stop, no plural s. Capital symbol only when named after a person (Pa, V, N, Hz, Ω); spelled out in lower case (pascal, kelvin).
- Course units: pressure Pa = N/m²; volume velocity m³/s; acoustic impedance Pa·s/m³ (= N·s/m⁵); acoustic mass kg/m⁴; acoustic compliance m⁵/N; mechanical impedance N·s/m.
- **Prefixes go with the unit and are raised with it:** 1 mm² = 10⁻⁶ m². "112.5 p m⁵/N" would mean 10⁻⁶⁰. Write acoustic/mechanical element values with **powers of ten**: 1.125·10⁻¹⁰ m⁵/N, 2.348·10³ kg/m⁴. LTspice's k, n, p are not SI notation; "kkg" and "Mg" do not exist.
- No electrical units (H, F, Ω) on mechanical or acoustic elements in circuit figures.
- Axis labels "Force / N" or "Force (N)", never [N]. dB always with a reference (dB re 1 Pa, dB re 1 V/Pa).

## Traps: metrology and calibration
type: trap
keywords: calibrator vs pistonphone, field verification, systematic error, bias, model fit too good, Q less than 1, sensitivity word, 0.35 dB at 250 Hz, Lab C feedback
source: Quiz Feedback Lab C Q10; Oral Question Bank Topic 6 F1–F5; Lecture 6 recording slips

- **"Calibrate with the sound calibrator"** — wrong in the teachers' words: it is a field verification device. The lab reference is the pistonphone (lower uncertainty).
- **"Our LTspice model fits both mics perfectly, so it is good"** — suspicious. One diaphragm data set for two mics should show a bias; aligning both at 1 kHz hid the 1.4 dB offset. Show the bias and explain it (one lumped damping element for the air film).
- **"Both mics read 0.35 dB low at 250 Hz, that is noise"** — no: the same offset for every mic and every calibrator is **systematic** (likely the analysis script's narrow summation window at 250 Hz). Random effects differ between instruments.
- **"Q = 0.84 means the response rises at f_s"** — no: Q < 1 is a drop (20 log Q < 0).
- **"The constants carry the uncertainty since 2019"** — no: they are exact by definition.
- **Free-field reciprocity in an "echo chamber"** — it is the **anechoic** chamber.
- **Sensitivity** (mV/Pa) vs **sensitivity coefficient** (∂f/∂x): different quantities.
- The actuator gives no absolute level; the calibrator gives no frequency shape.
