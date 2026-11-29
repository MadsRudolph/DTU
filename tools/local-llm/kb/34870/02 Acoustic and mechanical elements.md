# 34870 Acoustic and mechanical elements and systems (oral topic 2)

## Mechanical elements from real objects
type: formula
keywords: mechanical elements, mass rho V, compliance L/(ES), elastic rod, Young's modulus, viscous damper, R_M mu A/g, real objects, compute element values, stiffness, spring 1/k
source: Lecture 2 §2, §5; Oral Topic 02

**Use when:** turning a physical part into M_M, C_M or R_M.

**Formula:** mass $M_M = \rho V = \rho L S$; compliance of an elastic rod $C_M = \dfrac{L}{ES}$; spring $C_M = 1/k$; viscous gap damper $R_M = \dfrac{\mu A}{g} = \dfrac{2\pi\mu r L}{g}$ (cylindrical)
(plain: M = rho*V; C = L/(E*S); R = mu*A/g = 2*pi*mu*r*L/g)

**Symbols:** ρ density (kg/m³), V volume, L length, S cross-section (m²), E Young's modulus (Pa), μ dynamic viscosity (Pa·s), A sheared area, g gap width, r radius. Units: kg, m/N, N·s/m.

**Rules of thumb:** ask which part moves as one piece (mass), which only deforms (compliance), where energy is lost (resistance). Valid only for rigid masses at low frequency.

**Example:** steel rod L = 0.1 m, S = 1 cm², E = 200 GPa → C_M = 0.1/(200·10⁹·10⁻⁴) = 5·10⁻⁹ m/N. Oil damper μ = 1 Pa·s, r = 1 cm, L = 5 cm, g = 1 mm → R_M = 2π·1·0.01·0.05/0.001 = 3.14 N·s/m.

## Acoustic elements: definitions and units
type: table
keywords: acoustic elements, acoustic mass, acoustic compliance, acoustic resistance, M_A, C_A, R_A, units kg/m^4, m^5/N, Pa s/m^3, acoustic network variables
source: Lecture 3 §1

| Element | Definition | Typical object | Unit |
|---|---|---|---|
| acoustic resistance R_A | p = R_A U (in phase) | screen, felt, slit, porous material | Pa·s/m³ = kg/(m⁴·s) |
| acoustic mass M_A | p = jω M_A U | short open tube, neck, port | kg/m⁴ |
| acoustic compliance C_A | U = jω C_A p | closed cavity, box | m⁵/N (= m³/Pa) |

Variables: pressure p (Pa) and volume velocity U (m³/s). Rough dependence: M_A ∝ ρ, l, 1/S; C_A ∝ V/(ρc²); R_A ∝ viscosity and thermal conduction.

**Traps:** acoustic systems are continuous media, not discrete; these elements hold only in a limited low-frequency range (l < λ/10). A compliance representing an enclosed volume always has one terminal on ground (ambient pressure).

## Acoustic mass of a short open tube
type: formula
keywords: acoustic mass, open tube, neck, port, vent, M_A = rho l / S, inertance, air slug, effective length, l*
source: Lecture 3 §3a; Board Derivations D3

**Use when:** a short tube open at both ends (or open into a cavity), kl ≪ 1.

**Formula:** $M_A = \dfrac{\rho\,l^*}{S}$ (plain: M_A = rho*l_eff/S), unit kg/m⁴

**Symbols:** l* effective length = physical length + end corrections (m); S = πa² cross-section (m²); ρ = 1.18 kg/m³ in the problem sheets (1.2 in the oral notes).

**Rules of thumb:** a narrow tube is a big mass (M_A ∝ 1/a²): 10× smaller radius = 100× larger M_A. Narrow tubes also add viscous/thermal resistance at the walls.

**Traps:** use the effective length l*, not the bare length, unless the radiation impedance is modelled separately (then don't add the end correction twice).

**Example:** a = 1 cm, l* = 5 cm, ρ = 1.18 → S = 3.14·10⁻⁴ m², M_A = 1.18·0.05/3.14·10⁻⁴ = 188 kg/m⁴.

**MATLAB:** `MA = rho*l/(pi*a^2)`

## How to derive: acoustic mass of a tube (Newton on the air slug)
type: recipe
keywords: derive acoustic mass, air slug, Newton, board derivation D3, open tube derivation, M_A derivation
source: Board Derivations D3; Lecture 3 §3a

**Recognise it by:** "derive why a short open tube is an acoustic mass".

**Steps:**
1. The air in the tube moves as one slug: mass ρSl, pushed by the pressure difference p across the area S.
2. Newton: $pS = \rho S l \cdot j\omega u$ (u = particle velocity).
3. Volume velocity $U = S u \Rightarrow u = U/S$.
4. $p = j\omega\,\dfrac{\rho l}{S}\,U \Rightarrow M_A = \rho l/S$ (kg/m⁴).
5. Validity: kl ≪ 1, so the slug moves in phase as one piece (no wave inside).
6. Plane-wave version: open end (Z_L ≈ 0) gives $Z(0) = j\frac{\rho c}{S}\tan(kl) \approx j\omega\rho l/S$ for small kl.

**Check:** the impedance rises with frequency, +90° phase, like an inductor.

## Acoustic compliance of a closed cavity
type: formula
keywords: acoustic compliance, closed volume, cavity, box, C_A = V/(rho c^2), air spring, enclosure, back volume, grounded compliance
source: Lecture 3 §3b; Board Derivations D4

**Use when:** a closed volume of any shape whose dimensions are < λ/10.

**Formula:** $C_A = \dfrac{V}{\rho c^2}$ (plain: C_A = V/(rho*c^2)), unit m⁵/N

**Symbols:** V volume (m³); ρc² = 1.18·344² = 1.396·10⁵ Pa (sheets) or 1.2·343² = 1.412·10⁵ Pa (oral notes).

**Rules of thumb:** a box always goes to ground in the circuit (one side is ambient pressure). Seen from a diaphragm of area S it is a mechanical spring with stiffness S²/C_A (compliance C_A/S²).

**Traps:** 1 L = 10⁻³ m³, 1 cm³ = 10⁻⁶ m³. Write 1.43·10⁻⁸ m⁵/N, not "14.3n".

**Example:** V = 2 L, ρ = 1.18, c = 344 → C_A = 0.002/(1.18·344²) = 1.43·10⁻⁸ m⁵/N.

**MATLAB:** `CA = V/(rho*c^2)`

## How to derive: acoustic compliance of a cavity
type: recipe
keywords: derive acoustic compliance, adiabatic compression, mass conservation, board derivation D4, closed tube cot, compliance derivation
source: Board Derivations D4; Lecture 3 §3b

**Recognise it by:** "derive why a closed volume is a compliance".

**Steps:**
1. A volume velocity U into the cavity V compresses it by $\Delta V = U/(j\omega)$.
2. Mass conservation: $\Delta\rho/\rho = \Delta V/V$.
3. Adiabatic compression: $p = c^2\Delta\rho$.
4. Combine: $p = \dfrac{\rho c^2}{V}\dfrac{U}{j\omega} \Rightarrow C_A = V/(\rho c^2)$, one end to ground.
5. Plane-wave version: closed end (Z_L → ∞) gives $Z(0) = -j\frac{\rho c}{S}\cot(kl)$; with $\cot(kl) \approx 1/(kl) - kl/3$: $Z \approx \frac{\rho c^2}{j\omega S l} + j\omega\frac{\rho l}{3S}$.
6. So: dominant compliance $V/(\rho c^2)$ plus a small series mass correction $\rho l/(3S)$ (the air moving inside before it hits the wall).

**Check:** −90° phase, impedance falls with frequency, like a capacitor.

## Explain: why an open tube is a mass and a closed tube a compliance
type: concept
keywords: open tube mass, closed tube compliance, boundary condition, plane wave tube, termination, tan cot, explain acoustic elements, four step recipe
source: Lecture 3 §3; Oral Question Bank Topic 2 F3

- The boundary decides, not the shape: the same tube is a mass if open and a compliance if closed.
- Open end: air can leave freely, so the air slug is pushed back and forth without compression: inertance (mass).
- Closed end: the air cannot leave, so it is compressed: a spring (compliance), plus a small mass correction ρl/(3S).
- Both follow from the plane-wave tube input impedance with load Z_L: $Z(0) = \frac{\rho c}{S}\frac{Z_L\cos kl + j\frac{\rho c}{S}\sin kl}{\frac{\rho c}{S}\cos kl + jZ_L\sin kl}$.
- Z_L = 0 gives $j\frac{\rho c}{S}\tan kl$ (mass for small kl); Z_L → ∞ gives $-j\frac{\rho c}{S}\cot kl$ (compliance for small kl).
- An infinite tube (no reflection) gives the pure resistance ρc/S, the characteristic acoustic impedance: nothing stores energy.
- Recipe for every element: set up p and U → find Z(ω) → split into real, jω and 1/(jω) parts → assign R, M, C within the valid frequency range.

## Helmholtz resonator
type: formula
keywords: Helmholtz resonator, bottle, neck and cavity, resonance frequency, f0 = c/(2 pi) sqrt(S/(l V)), tube in a box, vented box tuning
source: Lecture 3 §2 (Problem 2.1), §7; Board Derivations D5

**Use when:** a neck (tube) opening into a closed cavity, both ≪ λ.

**Formula:** $f_0 = \dfrac{1}{2\pi\sqrt{M_A C_A}} = \dfrac{c}{2\pi}\sqrt{\dfrac{S}{l^*\,V}}$
(plain: f0 = c/(2*pi)*sqrt(S/(l_eff*V)))

**Symbols:** S neck area (m²), l* effective neck length incl. end corrections (m), V cavity volume (m³). ρ cancels.

**Rules of thumb:** circuit = neck M_A in series with cavity C_A to ground, same U through both. Lossless: |Z| dips to zero at f0 (V-shaped), phase −90° → +90°. Losses (R_A) round it off.

**Traps:** forgetting the end corrections puts f0 too high.

**Example:** neck a = 1 cm, l = 5 cm, one end flanged + one unflanged: l* = 0.05 + 1.4621·0.01 = 0.0646 m; V = 0.75 L; c = 344 → f0 = (344/2π)·√(3.14·10⁻⁴/(0.0646·0.75·10⁻³)) = 139 Hz. Check: λ/10 = 0.25 m > l*.

**MATLAB:** `f0 = c/(2*pi)*sqrt(pi*a^2/(leff*V))`

## How to solve: box with two tubes (resonance and anti-resonance)
type: recipe
keywords: box with two tubes, two openings, anti-resonance, resonance, parallel M_A C_A, impedance from one tube, Problem 2.3, vented box, bass reflex preview
source: Lecture 3 §7, §9 (Problem 2.3)

**Recognise it by:** one cavity V with two tubes (M_A1, M_A2); "find the impedance seen from one tube and the pressure in the box".

**Steps:**
1. Elements: M_A1 = ρl1*/S1, M_A2 = ρl2*/S2, C_A = V/(ρc²).
2. Circuit driven from tube 1: U → M_A1 → node p; from p: C_A to ground and M_A2 to ground (outside = 0 Pa).
3. Box pressure: $p = U\cdot(Z_{C_A}\|Z_{M_{A2}})$ → peaks (anti-resonance) at $f' = 1/(2\pi\sqrt{M_{A2}C_A})$.
4. Input impedance $Z_{in} = j\omega M_{A1} + Z_{C_A}\|Z_{M_{A2}}$; zero (resonance) at $\omega^2 = \dfrac{M_{A1}+M_{A2}}{M_{A1}M_{A2}C_A}$.
5. Driving from tube 2 instead: same resonance, but the anti-resonance moves to $1/(2\pi\sqrt{M_{A1}C_A})$.

**Check:** p → 0 at DC (flow escapes through the other tube); above f′ p falls ∝ 1/f.

**Example:** M_A1 = 20 kg/m⁴, M_A2 = 500 kg/m⁴, C_A = 1.5·10⁻⁷ m⁵/N. From tube 1: anti-resonance 18.4 Hz, resonance 93.7 Hz (tube 1 alone: 91.9 Hz). From tube 2: anti-resonance 91.9 Hz, resonance still 93.7 Hz, so the two features sit almost on top of each other.

## Radiation impedance of a baffled piston
type: formula
keywords: radiation impedance, baffled piston, infinite baffle, Bessel, Struve, J1, H1, ka, rho c / S, air load, radiation resistance, radiation mass, Z_AR
source: Lecture 3 §8b; Board Derivations D6

**Use when:** the load the outside air puts on a vibrating piston (loudspeaker cone, microphone diaphragm, port opening).

**Formula:** $Z_{AR} = \dfrac{\rho c}{\pi a^2}\left[1 - \dfrac{J_1(2ka)}{ka} + j\dfrac{H_1(2ka)}{ka}\right]$
Low ka: $Z_{AR} \approx \dfrac{\rho c}{\pi a^2}\left[\dfrac{(ka)^2}{2} + j\dfrac{8ka}{3\pi}\right]$, i.e. $M_{A1} = \dfrac{8\rho}{3\pi^2 a}$ and $R = \dfrac{\rho\omega^2}{2\pi c}$. High ka: $Z_{AR} \to \rho c/(\pi a^2)$.
(plain: low ka: M_A1 = 8*rho/(3*pi^2*a); R_rad = rho*w^2/(2*pi*c); high ka: rho*c/(pi*a^2))

**Symbols:** a piston radius (m), k = ω/c, J1 Bessel and H1 Struve functions of order 1. Per face (one side).

**Rules of thumb:** ka = 1 at f = c/(2πa). Below it: mass-like, small resistance ∝ f² (radiated power ∝ f² for constant U). Above: resistive, the piston radiates efficiently.

**Example:** a = 5 cm, ρ = 1.18, c = 344: M_A1 = 6.38 kg/m⁴, ρc/(πa²) = 5.17·10⁴ Pa·s/m³, ka = 1 at 1095 Hz; at 100 Hz the resistance is 216 Pa·s/m³.

## Lumped radiation-impedance network (element values)
type: table
keywords: radiation network, lumped radiation impedance, M_A1, R_A1, R_A2, C_A1, piston in baffle, piston in tube, unflanged, Beranek network, LTspice radiation impedance
source: Lecture 3 §8b; Lecture 4 §3 (Problem 4.1b, 4.2e)

Topology: **M_A1 in parallel with [R_A2 in series with (R_A1 ∥ C_A1)]**. At low frequency M_A1 shorts the rest; at high frequency C_A1 shorts R_A1 and M_A1 is open, leaving R_A2 = ρc/S.

| Element | Piston in infinite baffle | Piston at the end of a long tube (unflanged, approximate) |
|---|---|---|
| M_A1 (kg/m⁴) | 8ρ/(3π²a) | 0.6133 ρ/(πa) |
| R_A1 (Pa·s/m³) | 0.441 ρc/(πa²) | 0.5045 ρc/(πa²) |
| R_A2 (Pa·s/m³) | ρc/(πa²) | ρc/(πa²) |
| C_A1 (m⁵/N) | 5.94 a³/(ρc²) | 0.55 π² a³/(ρc²) |

Regimes (baffled): ka ≪ 1 → M_A1 only (p = jωM_A1 U); ka < 1 → M_A1 ∥ (R_A1 + R_A2); ka ≫ 1 → R_A2 only.

**Example (a = 5 cm, ρ = 1.18, c = 344):** baffled M_A1 = 6.38 kg/m⁴, R_A1 = 2.28·10⁴, R_A2 = 5.17·10⁴ Pa·s/m³, C_A1 = 5.32·10⁻⁹ m⁵/N. Tube: M_A1 = 4.61 kg/m⁴.

**Rules of thumb:** the network follows the exact Bessel/Struve curve within about 1 dB for all ka (near-perfect below ka ≈ 2).

## Explain: what the radiation impedance is
type: concept
keywords: explain radiation impedance, air load, radiation mass, radiation resistance, radiated power, air plug, end correction link, oral topic 2, mass loading
source: Oral Topic 02; Oral Question Bank Topic 2 E3; Lecture 4 §3 (Problem 4.2b)

- The radiation impedance is the load the outside air puts on a vibrating surface: the pressure on the surface divided by the volume velocity it sends out.
- At low ka it is mainly a mass: an air plug of acoustic mass 8ρ/(3π²a) moves with a baffled piston. Mechanically the piston looks heavier by S²M_A1 per face.
- Its small real part grows as (ka)²; that resistance carries the radiated power, P = ½R|U|².
- At high ka it tends to the pure resistance ρc/S: the piston radiates like a plane wave, with no reactive air load.
- It is modelled with the lumped network M_A1 ∥ [R_A2 + (R_A1 ∥ C_A1)], which follows the exact curve within about 1 dB.
- The same physics appears as the end correction of a tube, the air load on a loudspeaker cone, the vent's added mass and the microphone body correction T(s).
- Own number: the System D woofer (a = 10.55 cm) carries M_A1 = 3.1 kg/m⁴, i.e. 3.8 g of air per face.

## End corrections (effective length of a tube)
type: formula
keywords: end correction, length correction, effective length, flanged, unflanged, baffled end, 0.85 a, 0.61 a, 1.46 a, vent effective length, added mass
source: Lecture 3 §8c; Board Derivations D6

**Use when:** a tube opens into free air or a cavity, and the tube is not long compared with its radius.

**Formula:** flanged (baffled) end $\Delta l_f = \dfrac{8a}{3\pi} \approx 0.8488\,a$; unflanged end $\Delta l_{uf} = 0.6133\,a$; tube with one end of each: $l^* = l + 1.4621\,a$
(plain: dl_flanged = 8*a/(3*pi); dl_unflanged = 0.6133*a)

**Symbols:** a tube radius (m), l physical length.

**Rules of thumb:** a vent in a box has two ends; the course uses ≈ 1.46a in total (inner end flanged by the box wall, outer end unflanged), or 2·0.85a if both ends are flanged.

**Traps:** if the radiation impedance network is put in the circuit separately, do not also add its end correction to l* (double counting). In Lab A the last pipe's given effective length already contained it, so its mass had to be reduced by the radiation mass.

**Example:** a = 2 cm: Δl_f = 1.70 cm, Δl_uf = 1.23 cm, both = 2.92 cm.

## How to derive: the end correction from the radiation mass
type: recipe
keywords: derive end correction, radiation mass equals extra tube length, board derivation D6, 8a/3pi, low ka expansion
source: Board Derivations D6

**Recognise it by:** "how does the end correction relate to the radiation impedance?"

**Steps:**
1. Start from the baffled piston $Z_{AR} = \frac{\rho c}{\pi a^2}[1 - J_1(2ka)/ka + jH_1(2ka)/ka]$.
2. Low ka: $1 - J_1(2ka)/ka \approx (ka)^2/2$ and $H_1(2ka)/ka \approx 8ka/(3\pi)$.
3. Reactance: $\frac{\rho c}{\pi a^2}\cdot\frac{8ka}{3\pi} = \omega\,\frac{8\rho}{3\pi^2 a}$ → mass $M_{A1} = 8\rho/(3\pi^2 a)$.
4. Write it as an extra tube length: $M_{A1} = \rho\,\Delta l/S = \rho\,\Delta l/(\pi a^2)$.
5. Solve: $\Delta l = 8a/(3\pi) \approx 0.85a$ (flanged). Unflanged gives 0.61a; a vent has both ends, ≈ 1.46a.
6. Physical meaning: the air just outside the opening moves with the air inside, so the moving air column is longer than the tube.

## Spherical-wave (point-source) acoustic impedance
type: formula
keywords: spherical wave, point source, wave impedance, near field, far field, Z_A(r), monopole, kr, mass-like near field
source: Lecture 3 §8a; Lecture 4 §3 (Problem 4.1d)

**Use when:** the acoustic impedance a small pulsating sphere (point source) sees at radius r, or the far-field pressure of a small source.

**Formula:** $Z_A(r) = \dfrac{\rho c}{4\pi r^2}\cdot\dfrac{jkr}{1+jkr}$ = resistance $\dfrac{\rho c}{4\pi r^2}$ in parallel with mass $\dfrac{\rho r}{4\pi r^2} = \dfrac{\rho}{4\pi r}$. Far-field pressure of a source of volume velocity U: $p(r) = \dfrac{j\omega\rho U}{4\pi r}e^{-jkr}$ (free field; 2πr in half space).
(plain: Z_A = rho*c/(4*pi*r^2) * j*k*r/(1+j*k*r); p = j*w*rho*U/(4*pi*r))

**Rules of thumb:** kr ≪ 1 (near/low frequency): mass-like, pressure and velocity 90° apart. kr ≫ 1: resistive ρc/S. |p| ∝ 1/r: −6 dB per doubling of distance.

**Traps:** the lecture note writes the parallel resistance as 1/(4πr), which is dimensionally wrong; the correct parallel resistance is ρc/(4πr²) (it reproduces ρc/S·jkr/(1+jkr)).

## Acoustic losses and acoustic sources
type: concept
keywords: acoustic resistance, losses, porous material, mineral wool, felt, viscous losses, thermal losses, pressure source, volume velocity source, ideal source
source: Lecture 3 §5, §6

- An acoustic resistance R_A models all dissipation: p = R_A U, pressure and volume velocity in phase.
- Real losses come from viscous and thermal boundary layers in narrow tubes, slits, screens, felt, foam and mineral wool.
- Porous materials are not purely resistive; there is no clean analytic formula, so their impedance is measured or simulated and then fitted.
- An ideal pressure source fixes p whatever U is drawn (like a voltage source); an incident sound wave on a microphone is modelled this way.
- An ideal volume-velocity source fixes U whatever p is (like a current source): a stiff piston, a port, a loudspeaker cone in some regimes.
- A real source = ideal source + output impedance (Thévenin pressure source in series, or Norton volume-velocity source in parallel), with p_Th = Z0·U_No.

## Traps: acoustic and mechanical elements
type: trap
keywords: traps, common mistakes, open closed tube, compliance to ground, units powers of ten, double counting end correction, lumped validity, rho c values, kl limit
source: Oral Topic 02 Traps; Oral Question Bank Topic 2

- "A tube is always a mass" is wrong: an open tube is a mass, a closed tube a compliance. The boundary decides.
- A volume compliance must go to ground; drawing it in series between two nodes is a wrong topology.
- Writing "112.5 p m⁵/N": use powers of ten, 1.125·10⁻¹⁰ m⁵/N.
- Adding both an end correction and a separate radiation network counts the outside air twice.
- Using the lumped model above l ≈ λ/10 (kl ≳ 0.3–0.6): use a transmission line (ABCD matrix) or FEM/BEM there.
- Mixing constants: the problem sheets use ρ = 1.18 kg/m³, c = 344 m/s; the oral notes use ρ = 1.2, c = 343. State which one you use.
- 1 L = 10⁻³ m³, 1 cm³ = 10⁻⁶ m³, 1 cm² = 10⁻⁴ m².
- The front air mass of a microphone diaphragm: the official Problems 4/5 solutions use the unflanged-tube value 0.6133ρ/(πa), not the baffled 8ρ/(3π²a).
