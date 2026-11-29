---
course: "34870"
type: exam-prep
topic: 2
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 2: Acoustic and mechanical elements and systems

> [!abstract] Opening line
> "A real object becomes a lumped element when it is small compared with the wavelength. Then a short open tube is a mass, a closed volume is a spring, and the air outside a radiating surface is the radiation impedance."

## 5-minute story arc
1. **(0:45) Mechanical elements from real objects.** Rigid body $M_M = \rho V$; elastic rod $C_M = L/(ES)$; viscous gap $R_M = \mu A/g$.
2. **(1:15) Acoustic mass** (Newton on the air slug in a tube): $M_A = \rho l/S$. **Acoustic compliance** (adiabatic compression of a cavity): $C_A = V/(\rho c^2)$. Both are the low-$kl$ limits of the plane-wave tube.
3. **(0:45) Losses**: viscous and thermal boundary layers, screens, felt: $R_A$.
4. **(0:45) Helmholtz resonator**: neck mass on cavity spring, $f_0 = \frac{c}{2\pi}\sqrt{S/(V l')}$.
5. **(1:30) Radiation impedance** of a baffled piston: low $ka$ it is an air mass plus a small resistance $\propto (ka)^2$; high $ka$ it tends to $\rho c/S$. The mass part *is* the end correction: $\Delta l = 8a/(3\pi) \approx 0.85a$ flanged, $0.61a$ unflanged.

## Draw this at the board
A tube on a cavity (Helmholtz), its circuit $p \to M_A$ series, $C_A$ to ground, then the radiation-impedance curve $R$ and $X$ vs $ka$ with the lumped network $M_{A1} \parallel [R_{A2} + (R_{A1} \parallel C_{A1})]$.

![[F03_radiation_impedance.png]]

## Derive these
1. $M_A = \rho l/S$ from $pS = \rho S l\, j\omega u$ and $U = S u$ (D3).
2. $C_A = V/(\rho c^2)$ from $dp = -\rho c^2\, dV/V$ (D4).
3. Helmholtz $f_0$ (D5).
4. End correction from the low-$ka$ radiation mass: $M_{A1} = 8\rho/(3\pi^2 a) = \rho \Delta l/S \Rightarrow \Delta l = 8a/3\pi$ (D6).

## Our own result
- **Lab A part 2** (silencer): chambers $C_A = 1.125, 7.200, 3.037\cdot10^{-10}$ m⁵/N, tubes $M_A = 2.348 \ldots 9.390\cdot10^{3}$ kg/m⁴; peaks +38.6/+40.9/+41.1 dB at 47/176/191 Hz. The effective length of the last pipe already includes the end correction, so its mass is reduced by the radiation mass.
- **System D woofer**, $a = 10.55$ cm: $M_{A1} = 3.1$ kg/m⁴, i.e. **3.8 g of air per face** added to the cone.
- The lumped radiation network follows the exact curve within about 1 dB for all $ka$.

## Traps
- An open tube is a **mass**, a closed one a **compliance**. Which one depends on the boundary, not the shape.
- Volume compliances go to **ground** (one side is the ambient pressure).
- Write $1.125\cdot10^{-10}$ m⁵/N, never "112.5 p m⁵/N" (Lab A Q10).
- Lumped valid only for $kl \lesssim 0.3$; above that a transmission line (L3) or FEM/BEM (L10).

## Bridges
The radiation mass returns as part of $M_{MS}$ (topic 7), as the vent's end correction (topic 8), in the power response and beaming (topic 10), and as $T(s)$ for the microphone body (topic 5).

See also: [[Oral Question Bank#Topic 2]] · [[Board Derivations]] · [[Lecture 3 - Analogies - Acoustic Systems|L3]] · [[Lab A - Runthrough]]
