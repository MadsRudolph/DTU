---
course: "34870"
type: exam-prep
topic: 4
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 4: Dynamic microphones

> [!abstract] Opening line
> "A dynamic microphone is a small loudspeaker run backwards: the pressure pushes a diaphragm, the coil moves in the field and $e = Bl\,u$. Because the voltage follows the **velocity**, it has to be resistance-controlled to be flat, and that is the whole design story."

## 5-minute story arc
1. **(0:45) Construction**: diaphragm, coil in a magnet gap, back cavity, felt/screen damping, often a vent or tube.
2. **(1:00) Circuit**: $p_i$ → front air mass $M_{A1}$ → transformer $S_D$ → $M_{MD}$, $C_{MS}$, $R_{MS}$ → gyrator $Bl$ → $R_E$, load $R_L$. Back cavity adds stiffness $C_{AB}$, felt adds $R_{AF}$.
3. **(1:00) Transfer function**: $e/p = -Bl\,S_D/Z_{MT}$ with $Z_{MT} = j\omega M_{MT} + R_{MT} + 1/(j\omega C_{MT})$: a 2nd-order **band-pass**, flat only where $R_{MT}$ dominates, level $Bl S_D/R_{MT}$.
4. **(1:00) Sensitivity × bandwidth**: more damping lowers $Q = \omega_0 M_{MT}/R_{MT}$, widens the band $f_0/Q$ and lowers the level. Extend the band with an extra resonance: a split back cavity (HF, with the diaphragm mass) and a vent/tube on the big cavity (Helmholtz, LF).
5. **(1:15) Directional mics and the proximity effect**: a gradient mic responds to $\partial p/\partial x$. Near a point source the gradient has an extra $1/(jkr)$ term, so the bass rises 6 dB/oct below $c/(2\pi r)$; strongest for a pure gradient (figure 8, ribbon), about half for a cardioid, and stronger the closer you get.

## Draw this at the board
The cross-section, then the band-pass curve for low/medium/high damping. Second sketch: the proximity bass boost for a few distances.

![[F07_dynamic_mic.png]]

## Derive these
1. $e/p$ from the mechanical loop: $S_D p = Z_{MT} u$ and $e = Bl\,u$ (D9).
2. Why $Q$ trades against sensitivity: at $f_0$, $|e/p| = Bl S_D/R_{MT}$, band $f_0/Q = R_{MT}/(2\pi M_{MT})$, so level × bandwidth $= Bl S_D/(2\pi M_{MT})$ is fixed by the mass.
3. Proximity effect: $p = A e^{-jkr}/r \Rightarrow \partial p/\partial r = -jk\,p\,(1 + 1/(jkr))$ (D10).

## Our own result
No lab on this topic. Numbers ready: a figure-8 mic at 5 cm gets **+20.8 dB at 100 Hz** against the far field, corner $c/(2\pi r) = 1.09$ kHz. Electrical damping $(Bl)^2/(R_E + R_L)$ is part of $R_{MT}$, so the preamp load changes the response.

## Traps
- Dynamic mic = band-pass, **damping**-controlled. Condenser = low-pass, stiffness-controlled. Loudspeaker = high-pass, mass-controlled. Don't mix them up.
- The proximity effect is a near-field property of the source, not a resonance.
- Cardioid = pressure + gradient in equal parts: $R(\theta) = (1 + B\cos\theta)/(1+B)$, $B = 1$.

## Bridges
Topic 3 (same chain), topic 7 (the loudspeaker is the reverse; reciprocity), topic 5 (why condenser mics are used for measurement instead).

See also: [[Oral Question Bank#Topic 4]] · [[Board Derivations]] · [[Lecture 4 - Analogies - Transducers & Dynamic Microphones|L4]] · [[Lecture 5 - Microphone Directionality & Condenser Microphones|L5 §2]]
