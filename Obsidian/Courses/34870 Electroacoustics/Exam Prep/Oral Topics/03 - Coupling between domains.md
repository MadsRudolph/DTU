---
course: "34870"
type: exam-prep
topic: 3
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 3: Coupling between electrical, mechanical and acoustic systems

> [!abstract] Opening line
> "A transducer is a two-port: two controlled sources tied by one physical constant. Area $S$ couples mechanics to acoustics like a transformer, $Bl$ couples electrics to mechanics like a gyrator. Once drawn, I can move every element into one domain and read the totals."

## 5-minute story arc
1. **(0:30) Transduction**: energy changes domain, a reversible two-port. Four source types: E (across→across), F (through→through), G (across→through), H (through→across).
2. **(1:00) Mechanical–acoustic**: $f = S p$, $U = S u$: a **transformer**, $Z_M = S^2 Z_A$. A diaphragm has two faces, so front and back acoustic loads appear in series in the mechanical loop.
3. **(1:30) Electrodynamic**: Lorentz $f = Bl\,i$, Faraday $e = Bl\,u$. In IA a current makes a force: a **gyrator**, so $Z_E = (Bl)^2/Z_M$: an **inversion**. Mechanical series resonance (Z_M min) becomes an electrical **peak**.
4. **(1:00) Electrostatic**: $e = \frac{i}{j\omega C_{E0}} + \frac{E}{j\omega x_0} u$, $f = -\frac{E}{j\omega x_0} i - \frac{u}{j\omega C_M}$, linearised around the bias $E$; plus a negative electrostatic spring.
5. **(1:00) Simplify**: reflect everything into one domain, e.g. $M_{MT} = M_{MD} + S_D^2 M_{A1}$, $R_{MT} = R_{MS} + (Bl)^2/R_E$. The source impedance damps through the gyrator.

## Draw this at the board
The loudspeaker/dynamic-mic chain: $e_g$, $R_E$, $L_E$ → gyrator $Bl$ → $M_{MD}$, $C_{MS}$, $R_{MS}$ → transformer $1:S_D$ → radiation loads. Then our measured $Z_E$ with the blocked and motional parts.

![[F04_labD_gyrator_inversion.png]]

## Derive these
1. $Z_M = S^2 Z_A$ from $f = Sp$, $U = Su$ (D7).
2. $Z_E = R_E + j\omega L_E + (Bl)^2/Z_M$: put $u = Bl\,i/Z_M$ into $e = (R_E + j\omega L_E) i + Bl\,u$ (D8).
3. Electrical damping: a voltage source (zero impedance) adds $R = (Bl)^2/R_E$ to the mechanics (D8).

## Our own result
- **Lab A part 4**: resonances at 4.90 Hz and 733 Hz appear as $Z_E$ **peaks** (22.6 Ω at 4.9 Hz); the mechanical anti-resonance at 158.5 Hz **vanishes** from $Z_E$ because $(Bl)^2/Z_M = 0.3$ mΩ is hidden under $R_c$.
- **Our woofer** (Lab D, F04): measured $|Z_E|$ peak 117 Ω at 22.7 Hz on $R_E = 5.7$ Ω, model with fitted $Bl = 8.28$ T·m lies on top.

## Traps
- Controlled-source names depend on the analogy: $f = Bl\,i$ is a CCVS in IA but a CCCS in MA (Lab A Q16).
- Front and back radiation loads combined in series hide the separate front pressure (Lab A Q18).
- The reaction source always **opposes** the motion (sign!).

## Bridges
Topic 4 and 7 are this chain run in the two directions; topic 5 is the electrostatic version; reciprocity (topic 6) needs a reversible transducer.

See also: [[Oral Question Bank#Topic 3]] · [[Board Derivations]] · [[Lecture 4 - Analogies - Transducers & Dynamic Microphones|L4]] · [[Lab A - Runthrough]]
