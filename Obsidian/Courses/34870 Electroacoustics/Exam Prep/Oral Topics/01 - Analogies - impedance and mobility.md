---
course: "34870"
type: exam-prep
topic: 1
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 1: Analogies, impedance and mobility

> [!abstract] Opening line
> "Mechanical and acoustic systems obey the same kind of equations as electrical circuits, so I can draw them as circuits. There are two ways to map the variables, the impedance and the mobility analogy, and they are duals of each other."

## 5-minute story arc
1. **(0:30) Network variables.** Every domain has an across variable and a through variable whose product is power: $v,i$; $f,u$; $p,U$. Power $\tfrac12\mathrm{Re}\{f u^*\}$, impedance = across/through in the impedance analogy.
2. **(1:00) Elements from physics.** Mass $f = j\omega M_M u$ (Newton), spring $f = u/(j\omega C_M)$ (Hooke, $C_M = 1/k$), damper $f = R_M u$. Acoustic: $M_A = \rho l/S$, $C_A = V/(\rho c^2)$, $R_A$.
3. **(1:00) The two analogies.** Impedance analogy (IA): $f \leftrightarrow v$, $u \leftrightarrow i$, mass $\to L$, compliance $\to C$, things with the *same velocity* in series. Mobility analogy (MA): $u \leftrightarrow v$, $f \leftrightarrow i$, mass $\to C$ **to ground**, compliance $\to L$; the circuit looks like the sketch. Acoustics always uses IA ($p \leftrightarrow v$); volume compliances go to ground.
4. **(1:30) Draw the 1-DOF resonator** both ways and the curve: $|Z_M|$ minimum at $\omega_0 = 1/\sqrt{MC}$, phase $-90^\circ \to 0 \to +90^\circ$: stiffness-, damping- and mass-controlled regions. $Q = \omega_0 M/R$.
5. **(0:30) Resonance vs anti-resonance** with the Lab A dual diaphragm, then **(0:30) limits**: lumped only while every part is $\ll \lambda$ ($l < \lambda/10$), linear, losses lumped.

## Draw this at the board
The mass-spring-damper sketch, its IA circuit (series L-R-C driven by a voltage source $f$) and MA circuit (parallel, mass to ground), then the $|Z|$/phase curve with the three regions.

![[F02_resonator_Q.png]]

## Derive these
1. $Z_M$ of the 1-DOF system from Newton: $f = M\dot u + R u + \frac1{C}\int u\,dt \Rightarrow Z_M = j\omega M + R + \frac1{j\omega C}$.
2. $\omega_0$, $Q$ and the $-3$ dB bandwidth $f_0/Q$ (Board Derivations D1–D2).
3. Duality: swap across/through, series/parallel, L/C, R and 1/R.

## Our own result
- **Lab A part 1** (figure F01): soft link gives resonance 51.2 Hz, **anti-resonance 1.29 kHz** ($|Z_M| = 334$ N·s/m, the coil is blocked while the outer cone swings in anti-phase), resonance 1.79 kHz. Stiff link: one resonance only.

![[F01_labA_ZM_resonance.png]]

## Traps
- Resonance is a property of the **impedance** (minimum), not "a peak in a velocity plot". Read the phase zero crossing or a Nyquist plot. (Lab A Q3, Q6, Q25 lost points.)
- Always magnitude **and** phase. Units with powers of ten, never LTspice prefixes; no electrical units (H, F) on mechanical elements.
- In MA the mass has one end on ground: the inertial frame is the reference.

## Bridges
Topic 2 (where the element values come from), topic 3 (the transducer joins two domains), topic 7 (the loudspeaker impedance curve is a resonance seen through a gyrator).

See also: [[Oral Question Bank#Topic 1]] · [[Board Derivations]] · [[Lecture 1 - Analogies - Introduction|L1]] · [[Lecture 2 - Analogies - Mechanical Systems|L2]] · [[Lab A - Runthrough]]
