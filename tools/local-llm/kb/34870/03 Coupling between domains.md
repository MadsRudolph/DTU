# 34870 Coupling between electrical, mechanical and acoustic systems (oral topic 3)

## Explain: transduction and transducers
type: concept
keywords: transduction, transducer, explain transducer, two-port, controlled sources, bidirectional, reversible, transduction factor, coupling, oral topic 3
source: Lecture 4 §1–2; Oral Topic 03; Oral Question Bank Topic 3 E1

- Transduction is the transfer of energy between physical domains; the domains become coupled and depend on each other.
- The coupling is bidirectional: excitation in one domain always produces a reaction back (a moving coil both feels a force and generates a voltage).
- A transducer is modelled as a two-port: a pair of controlled sources, one per direction, or one transformer/gyrator.
- Each coupling is fixed by one physical law and one constant transduction factor: area S (diaphragm), Bl (moving coil), E/x0 (condenser, with bias), 1/d (piezo).
- Because the ideal transducer is reversible, the same device works as a microphone or as a loudspeaker; reciprocity calibration relies on this.
- Once the coupling is drawn, every element can be moved into one domain and the circuit reduced to totals (M_MT, R_MT, C_MT).
- The reaction source must always oppose the motion; a wrong sign turns a load into a negative damper and the response blows up.

## Transduction laws and factors
type: table
keywords: transduction factor, Bl, force factor, area S, f = S p, U = S u, Lorentz, Faraday, electrostatic, piezoelectric, coupling constants, units T·m
source: Lecture 4 §1 (Q2), §2b–2d

| Transducer | Physical law | Equations | Factor |
|---|---|---|---|
| diaphragm / piston (mech ↔ acoustic) | pressure on an area | f = S·p, U = S·u | S (m²) |
| moving coil (elec ↔ mech) | Lorentz force + Faraday induction | f = Bl·i, e = Bl·u | Bl (T·m = N/A = V·s/m) |
| condenser (elec ↔ mech) | electrostatics, linearised around bias E | e = i/(jωC_E0) + E·u/(jωx0), f = −E·i/(jωx0) − u/(jωC_M) | E/x0 (V/m) |
| piezo (elec ↔ mech) | piezoelectricity | v = −u/(jωd) + i/(jωC_E), f = i/(jωd) − u/(jωC_M) | 1/d (d in C/N) |

**Rules of thumb:** S and Bl are frequency independent; the electrostatic and piezo couplings carry 1/(jω) because they act on charge and displacement, which is moved into the elements for SPICE.

## The four controlled sources (E, F, G, H) and how to pick one
type: table
keywords: controlled source, dependent source, VCVS, CCCS, VCCS, CCVS, E source, F source, G source, H source, LTspice, KiCad, ngspice
source: Lecture 4 §2a; Lecture 4 §4d

| Coupling | Source | SPICE letter |
|---|---|---|
| across → across | voltage-controlled voltage source (VCVS) | E |
| through → through | current-controlled current source (CCCS) | F |
| across → through | voltage-controlled current source (VCCS) | G |
| through → across | current-controlled voltage source (CCVS) | H |

Procedure: (1) write the physical relations between the domains for all network variables; (2) connect the domains with the sources that match those relations; (3) take the control from the right variable and set the gain to the transduction factor.

**Example:** f = Bl·i in the impedance analogy (f = voltage, i = current) is an H (CCVS); in the mobility analogy (f = current) it is an F (CCCS).

**Traps:** the source type depends on the analogy, not on the physics. KiCad has only E and G symbols: sense a current as the voltage over a small resistor and use E or G.

## Area transformer: acoustic impedance seen mechanically
type: formula
keywords: area transformer, diaphragm coupling, f = S p, U = S u, Z_M = S^2 Z_A, impedance conversion, mechanical acoustic coupling, front and back load in series
source: Lecture 4 §2b, §2e; Board Derivations D7

**Use when:** a diaphragm or piston of area S couples a mechanical system to acoustic loads.

**Formula:** $f = S\,p$, $U = S\,u$ ⇒ $Z_{M} = S^2 Z_A = S^2(Z_{Af} + Z_{Ab})$ (impedance analogy)
(plain: Z_M = S^2*(Z_Af + Z_Ab))

**Symbols:** S area (m²), Z_A acoustic impedance (Pa·s/m³), Z_M (N·s/m); p = p_f − p_b net pressure.

**Rules of thumb:** acoustic mass M_A → mechanical mass S²M_A (kg); acoustic compliance C_A → mechanical compliance C_A/S² (stiffness S²/C_A); R_A → S²R_A. Shapes stay the same: it is a scaling.

**Traps:** front and back loads carry the same U, so they are in series; that hides the separate front pressure when you need p_front for the far field.

**Example:** box V = 10 L, ρ = 1.18, c = 344 → C_A = 7.16·10⁻⁸ m⁵/N; seen by a piston S = 0.02 m²: C_M = C_A/S² = 1.79·10⁻⁴ m/N, stiffness S²/C_A = 5585 N/m.

## How to derive: the area transformer Z_M = S² Z_A
type: recipe
keywords: derive area transformer, board derivation D7, diaphragm, S squared, two faces, series loads
source: Board Derivations D7; Lecture 4 §2b

**Recognise it by:** "how does an acoustic load appear on the mechanical side?"

**Steps:**
1. Pressure on the area gives a force: $f = S\,p$.
2. The moving area pumps air: $U = S\,u$.
3. $Z_M = \dfrac{f}{u} = \dfrac{S p}{U/S} = S^2\,\dfrac{p}{U} = S^2 Z_A$.
4. In the impedance analogy this is an ideal transformer 1:S (across↔across and through↔through).
5. The diaphragm has two faces with the same velocity u, so the front and back loads appear (each scaled by S²) in series in the mechanical loop: $Z_M = S^2(Z_{Af} + Z_{Ab})$.

**Check:** a box behind the piston shows up as an extra spring S²/C_A that raises the resonance.

## Electrodynamic coupling and the electrical input impedance
type: formula
keywords: electrodynamic, moving coil, voice coil, Lorentz force, Faraday, back EMF, Bl, Z_E, electrical impedance, motional impedance, (Bl)^2/Z_M, gyrator, impedance peak
source: Lecture 4 §2c, §2e, §3 (Problem 4.3); Board Derivations D8

**Use when:** a coil of length l in a field B drives (or is driven by) a mechanical system Z_M.

**Formula:** $f = Bl\,i$, $e = Bl\,u$ ⇒ $Z_E = R_E + j\omega L_E + \dfrac{(Bl)^2}{Z_M}$, with $Z_M = j\omega M + R_M + 1/(j\omega C_M)$
(plain: Z_E = R_E + j*w*L_E + Bl^2/Z_M)

**Symbols:** Bl force factor (T·m), R_E coil resistance (Ω), L_E coil inductance (H), Z_M total mechanical impedance (N·s/m).

**Rules of thumb:** at f0 = 1/(2π√(MC)) Z_M is minimal, so the motional term is maximal: |Z_E| peaks at $R_E + (Bl)^2/R_M$. Low frequency: |Z_E| → R_E. High frequency: rises as ωL_E.

**Example:** Bl = 3 T·m, M = 15 g, C_M = 0.8 mm/N, R_M = 1.5 N·s/m, R_E = 6 Ω, L_E = 0.5 mH → f0 = 45.9 Hz, Z_max = 6 + 9/1.5 = 12.0 Ω; ωL_E = R_E at 1.91 kHz.

**MATLAB:** `ZM = 1j*w*M + R + 1./(1j*w*C); ZE = RE + 1j*w*LE + Bl^2./ZM;`

## How to derive: Z_E of a moving-coil transducer and the electrical damping
type: recipe
keywords: derive Z_E, board derivation D8, gyrator inversion, electrical damping, voltage drive, back EMF, eliminate velocity, Bl^2/R_E
source: Board Derivations D8; Lecture 4 §3 (Problem 4.3b, d)

**Recognise it by:** "derive the electrical impedance of a voice coil on a suspension" or "why does the amplifier damp the cone?"

**Steps:**
1. Lorentz: $f = Bl\,i$. Faraday: back-EMF $e_b = Bl\,u$.
2. Electrical loop: $e_g = (R_E + j\omega L_E)\,i + Bl\,u$.
3. Mechanical loop: $Bl\,i = Z_M\,u$ → $u = Bl\,i/Z_M$.
4. Insert: $Z_E = e_g/i = R_E + j\omega L_E + (Bl)^2/Z_M$. The motional term is the inverse of Z_M: mechanical resonance (Z_M minimum) → electrical peak.
5. Eliminate i instead (voltage drive, L_E ignored): $i = (e_g - Bl\,u)/R_E$ ⇒ $u = \dfrac{Bl\,e_g/R_E}{Z_M + (Bl)^2/R_E}$.
6. So a voltage source adds the mechanical resistance $(Bl)^2/R_E$: electrical damping. With a source resistance R_g: $(Bl)^2/(R_E + R_g)$.

**Check:** the same Z_E comes out of the mobility circuit (E and F sources) and the impedance circuit (two H sources).

## Transformer or gyrator? It depends on the analogy
type: concept
keywords: transformer, gyrator, impedance inversion, which analogy, Bl gyrator, S transformer, mobility transformer, duality, two-port
source: Lecture 4 §2a, §2b, §2c tip; Oral Question Bank Topic 3 E3

- A transformer couples across↔across and through↔through; it scales impedances (by S² or (Bl)²) and keeps their shape.
- A gyrator couples across↔through crosswise; it inverts impedances: Z seen = (factor)²/Z, series becomes parallel, L becomes C.
- Area S in the impedance analogy: f = Sp (across↔across) and U = Su (through↔through) → transformer, Z_M = S²Z_A.
- Area S in the mobility analogy: f is a through variable, p across → two G sources → a gyrator.
- Bl in the impedance analogy: f = Bl·i is current→voltage, e = Bl·u is current→voltage → gyrator, Z_E = (Bl)²/Z_M.
- Bl in the mobility analogy: f = Bl·i is through→through (F), e = Bl·u is across→across (E) → transformer with ratio Bl, and the mechanical parallel RLC hangs directly off the electrical loop.
- The physics is unchanged; the inversion (mechanical resonance → electrical impedance peak) is real and measurable whichever drawing you choose. The course default (mobility mechanics, impedance acoustics) makes Bl a transformer and S a gyrator.

## Motional impedance: mechanical elements seen from the electrical terminals
type: table
keywords: motional impedance, motional capacitance, motional inductance, motional resistance, C_mot, L_mot, R_mot, parallel RLC, (Bl)^2, dual elements, electrical equivalent of mechanics
source: Lecture 4 §2e, §3 (Problem 4.3d)

Through the Bl gyrator every series mechanical element becomes its dual in a parallel RLC on the electrical side.

| Mechanical (series, impedance analogy) | Electrical motional element (parallel) |
|---|---|
| mass M_M (kg) | C_mot = M_M/(Bl)² (F) |
| compliance C_M (m/N) | L_mot = (Bl)²·C_M (H) |
| damper R_M (N·s/m) | R_mot = (Bl)²/R_M (Ω) |

Z_E = R_E + jωL_E + (R_mot ∥ L_mot ∥ C_mot). The parallel RLC resonates at the same f0 = 1/(2π√(M_M C_M)).

**Example:** Bl = 3 T·m, M = 15 g, C_M = 0.8 mm/N, R_M = 1.5 N·s/m → C_mot = 1.67 mF, L_mot = 7.2 mH, R_mot = 6.0 Ω, resonance 45.9 Hz in both pictures.

## Explain: why the gyrator inversion matters
type: concept
keywords: inversion, impedance peak at resonance, blocked impedance, motional impedance, electrical damping, short circuit terminals, voltage drive, current drive, anti-resonance invisible, measure from terminals
source: Lecture 4 §2e tip; Oral Question Bank Topic 3 F1, F3; Oral Topic 03

- The mechanics can be measured from the terminals: at f0 Z_M is minimal, velocity and back-EMF maximal, current minimal, so |Z_E| peaks at R_E + (Bl)²/R_M. One impedance sweep gives f_s and the Q's.
- Clamping the diaphragm (Z_M → ∞) removes the motional term: you measure the blocked impedance R_E + jωL_E. Free minus blocked is the motion alone.
- Damping flows back through the gyrator: a low impedance across the terminals short-circuits the motional parallel RLC, giving maximal electrical braking (Bl)²/(R_E + R_load).
- That is why a voltage amplifier controls a woofer at resonance and why a speaker with shorted terminals feels stiff to push; open terminals or current drive remove the electrical damping.
- A mechanical anti-resonance (Z_M huge) makes (Bl)²/Z_M tiny: the coil is blocked and the feature disappears under R_E. In Lab A part 4 the 158.5 Hz anti-resonance gave only 0.3 mΩ, invisible in Z_E.
- In Lab A part 4 the mechanical resonances at 4.90 Hz and 733 Hz appeared as Z_E peaks (22.6 Ω at 4.9 Hz).

## How to solve: electrical impedance and damping of a coil on a suspension
type: recipe
keywords: coil on suspension, impedance peak, Z_max, motional resistance, Q_ms, Q_es, electrical damping, voltage driven, numerical example, Problem 4.4b type
source: Lecture 4 §3 (Problem 4.3, 4.4b); Board Derivations D8

**Recognise it by:** Bl (or B and l), coil mass, suspension compliance and damping, R_E, L_E; "find the impedance curve, peak and damping".

**Steps:**
1. Bl = B·l if given separately.
2. f0 = 1/(2π√(M·C_M)).
3. Mechanical Q: Q_m = √(M/C_M)/R_M.
4. Peak: |Z_E(f0)| ≈ R_E + (Bl)²/R_M (L_E negligible at f0).
5. Electrical damping with a voltage source: R_el = (Bl)²/R_E; total R = R_M + R_el; electrical Q_e = √(M/C_M)/R_el; total Q = √(M/C_M)/(R_M + R_el).
6. Inductive rise starts near f = R_E/(2πL_E).

**Check:** Z_E → R_E at low frequency; the peak lies on top of R_E, never below it.

**Example:** Bl = 3 T·m, M = 15 g, C_M = 0.8 mm/N, R_M = 1.5 N·s/m, R_E = 6 Ω, L_E = 0.5 mH. f0 = 45.9 Hz, Q_m = 2.89, Z_max = 12.0 Ω, R_el = 9/6 = 1.5 N·s/m, Q_e = 2.89, Q_total = 1.44; L_E corner 1.91 kHz.

## How to solve: piston with air load and a closed box behind it
type: recipe
keywords: piston in baffle, air load, closed box, enclosure stiffness, total mechanical impedance, resonance, Problem 4.2, 4.4a, mass loading, coupled mechanical acoustic
source: Lecture 4 §3 (Problem 4.2, 4.4a)

**Recognise it by:** a piston of mass M and area S in a baffle, a box V behind it, a force f; "find Z_M,tot and the resonance".

**Steps:**
1. a = √(S/π); front radiation mass M_A1 = 8ρ/(3π²a) (baffled).
2. Box: C_AB = V/(ρc²) to ground on the back side.
3. Total: $Z_{M,tot} = j\omega M + S^2\big(Z_{Af} + 1/(j\omega C_{AB})\big)$ (add jωM_Ad for a baffle thickness tube ρd/S).
4. Low frequency: mass M_tot = M + S²M_A1, compliance C_M = C_AB/S².
5. f0 = 1/(2π√(M_tot·C_M)); damping only from the front radiation resistance (∝ (ka)²), so the peak is very sharp.
6. If a suspension C_ms is also present: springs add as stiffnesses, 1/C = 1/C_ms + S²/C_AB.

**Example:** S = 150 cm², M = 15 g, V = 30 L, ρ = 1.18, c = 344: a = 6.91 cm, M_A1 = 4.61 kg/m⁴, air load S²M_A1 = 1.04 g, M_tot = 16.04 g; C_AB = 2.15·10⁻⁷ m⁵/N, C_M = 9.55·10⁻⁴ m/N → f0 = 40.7 Hz.

**Traps:** with both faces radiating (no box) the air load doubles: 2S²M_A1.

## Electrostatic (condenser) transducer as a circuit
type: formula
keywords: electrostatic transducer, condenser coupling, E/x0, bias voltage, linearised, frequency independent sources, Norton form, negative electrostatic spring, capacitive transducer
source: Lecture 4 §2d; Lecture 5 §4d–4f; Oral Topic 03

**Use when:** modelling a condenser microphone (or electrostatic speaker) in a circuit.

**Formula:** $e = \dfrac{i}{j\omega C_{E0}} + \dfrac{E}{j\omega x_0}u$, $\quad f = -\dfrac{E}{j\omega x_0}i - \dfrac{u}{j\omega C_M}$
SPICE form (1/jω moved into elements): electrical side C_E0 in parallel with a current source $\dfrac{E C_{E0}}{x_0}u$; mechanical side C_M with a source $\dfrac{E C_M}{x_0}i$.
(plain: e = i/(j*w*CE0) + E/(j*w*x0)*u; f = -E/(j*w*x0)*i - u/(j*w*CM))

**Symbols:** E bias voltage (V), x0 rest gap (m), C_E0 = ε0S/x0 rest capacitance (F), C_M diaphragm compliance.

**Rules of thumb:** it is linear only around the bias (small signal). For capacitive transducers the reflected impedance is $(E/(j\omega x_0))^2/Z_M$. The static force term is balanced by the rest position; the oral notes also mention a negative electrostatic spring from the bias.

**Traps:** a plain SPICE E/G source has constant gain, so tap the voltage across C_E0 (= i/(jωC_E0)) or the current in the compliance branch to realise the 1/(jω) couplings.

## How to simplify a coupled circuit into one domain
type: recipe
keywords: simplify coupled circuit, reflect impedances, one domain, total mass, total compliance, total resistance, M_MT, C_MT, R_MT, impedance conversion, combine circuits
source: Lecture 4 §2e, §4b; Oral Question Bank Topic 3 E4

**Recognise it by:** "combine and simplify the coupled circuit", "refer everything to the mechanical side".

**Steps:**
1. Choose the domain to keep (usually mechanical, impedance analogy: one series loop with velocity u).
2. Acoustic elements: multiply by S² (masses S²M_A, resistances S²R_A, compliances C_A/S²).
3. Electrical load through Bl: the electrical loop impedance Z_e (e.g. R_E + R_L) appears as the resistance (Bl)²/Z_e in series.
4. Source: incident pressure p becomes force S·p; generator voltage e_g becomes force Bl·e_g/Z_e.
5. Add series elements: $M_{MT} = \sum M$, $R_{MT} = \sum R$, $1/C_{MT} = \sum 1/C$ (stiffnesses add).
6. Read f0 = 1/(2π√(M_MT C_MT)), Q = √(M_MT/C_MT)/R_MT, and the output from u.

**Check:** each reflected term has mechanical units: S²M_A in kg, S²R_A and (Bl)²/R in N·s/m.

## How to draw a coupled circuit in LTspice and check it
type: recipe
keywords: LTspice coupled circuit, draw transducer circuit, sign convention, reaction force, polarity, verify both analogies, Lab A parts 3 and 4, DC path, leak resistor
source: Lecture 4 §2a, §2b warning, §3; Oral Topic 03 Traps

**Recognise it by:** "build the coupled mechanical–acoustic or electrical–mechanical circuit in LTspice".

**Steps:**
1. Draw each domain separately with its own ground (mobility for mechanics, impedance for acoustics is the course default).
2. Write both coupling relations (e.g. f = S·p and U = S·u, or f = Bl·i and e = Bl·u).
3. Pick the source letter from the variable pair (E, F, G, H) and set the gain to the factor (S or Bl).
4. Orient the reaction source so it opposes the motion (e.g. f = S·p draws current out of node u when p > 0).
5. Give every node a DC path (a large leak resistor, e.g. 100 MΩ–1 TΩ, across a lone capacitor).
6. Verify: build the other analogy too, or compare with the closed form; both must give the same curve.

**Check:** you should see the expected mass loading and damping; a response that grows instead of being damped means a sign error.

## Traps: coupling between domains
type: trap
keywords: traps, coupling mistakes, wrong sign, controlled source name, Bl CCVS CCCS, front back series, gyrator always, transformer always, Lab A Q16 Q18
source: Oral Topic 03 Traps; Oral Question Bank Topic 3 F2; Lecture 4 §2b

- "f = Bl·i is always a CCCS": no. It is a CCVS (H) in the impedance analogy and a CCCS (F) in the mobility analogy.
- "Bl is always a gyrator": only in the impedance analogy; in the mobility analogy it is a transformer. Likewise S is a transformer only in the impedance analogy.
- A reaction source with the wrong polarity makes the acoustic load a negative damper: the response blows up.
- Combining front and back radiation loads in series is fine for the velocity, but then you cannot read the front pressure alone for the far field (Lab A Q18).
- Forgetting the S² (or using S) when moving an acoustic impedance to the mechanical side.
- Saying the electrical load "has no effect": it adds (Bl)²/(R_E + R_load) of mechanical damping.
- Expecting every mechanical feature in Z_E: anti-resonances (Z_M large) vanish under R_E.
