---
course: "34870"
type: exam-prep
topic: 5
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 5: Condenser microphones

> [!abstract] Opening line
> "A condenser microphone is a capacitor whose one plate is the diaphragm. With a bias voltage the charge stays fixed, so the voltage follows the **displacement**. A stiff diaphragm makes displacement follow pressure, so it is flat below its resonance: a stiffness-controlled low-pass. That, plus stability, is why it is the measurement microphone."

## 5-minute story arc
1. **(0:45) Wants**: measurement mic: flat, stable, known sensitivity, small (does not disturb the field), high $f_0$, low noise. Audio mic: high sensitivity, low self-noise, a chosen directivity, robust.
2. **(1:00) Transduction**: $Q + q = C_E(t)(E + e)$, $C_E = \varepsilon_0 S/(x_0 + x)$. Linearise around $E$: $e = q/C_{E0} + E x/x_0$. The **bias** makes the output linear in $x$ and sets its size $E/x_0$; without it the force $\propto (E+e)^2$ gives output at $2f$ and tiny. Electret = built-in charge.
3. **(1:00) Circuit**: three domains: $C_{E0}$ with source $E u/(j\omega x_0)$; diaphragm $M_{MD}$, $C_{MD}$, $R_{MD}$; air gap $C_{AB1}$, backplate holes $R_{AS}$, $M_{AS}$, back volume $C_{AB2}$; front $M_{A1}$ and $T(s)p_i$.
4. **(1:00) Response**: $e_{OC} = -(E S_D C_{MT}/x_0)\,T p_i\,H$ with $H = 1/[1 - (\omega/\omega_0)^2 + j\omega/(\omega_0 Q)]$: sensitivity $E S_D C_{MT}/x_0$ below $f_0$. The air film (mostly the front gap, not the holes) sets $Q$.
5. **(1:15) The body**: once $kR \gtrsim 0.3$ the microphone scatters. Plane-reflection model $T = 1 + Z_{AR}/(\rho c/S) \to 2$ (+6 dB); with rim diffraction up to +10 dB at $kR \approx 3$. **Free-field** mics are over-damped so that capsule × body is flat; **pressure** mics are flat in pressure (couplers, walls, diffuse field).

## Draw this at the board
Capsule cross-section (diaphragm, gap, backplate with holes, back volume), the low-pass curve for two $Q$s, and the body boost $T$.

![[F10_condenser_lowpass_T.png]]

## Derive these
1. Linearisation of $Q + q = C_E(E + e)$ → $e = q/C_{E0} + E x/x_0$ (D11).
2. Sensitivity $M = E S_D C_{MT}/x_0$ from $x = S_D p\,C_{MT}$ below resonance (D11).
3. $T(s) = 1 + Z_{AR}/(\rho c/S)$ for a rigid diaphragm (D12).

## Our own result
- **Lab C**: Mic 1 = **4134 pressure**, $f_s$ 20.2 kHz, $Q$ 0.84; Mic 2 = **4133 free field**, $f_s$ 22.9 kHz, $Q$ 0.34 (heavily damped, −8.6 dB at 20 kHz). Sensitivities 10.98 and 13.03 mV/Pa; model 11.14 mV/Pa.
- **Lab B** (F08): 0.25 m mock-up, **+8.6 dB at 1155 Hz** on axis ($kR = 2.6$), 90° within +2 dB, invisible below 200 Hz.

![[F08_labB_scattering.png]]

## Traps
- Low-pass, not band-pass: no gyrator, the output follows displacement.
- Don't say "the bias makes it louder" only: it **linearises**.
- Free-field vs pressure mic is about **compensation of the body**, not about the capsule type.
- Preamp input impedance: too low $R_L$ and the output droops at low frequency ($C_{E0}$ is tens of pF).

## Bridges
Topic 6 (calibrating it), topic 10 (scattering by the body = box diffraction by reciprocity), topic 2 (radiation impedance inside $T$).

See also: [[Oral Question Bank#Topic 5]] · [[Board Derivations]] · [[Lecture 5 - Microphone Directionality & Condenser Microphones|L5 §4]] · [[Lecture 6 - Microphone Scattering, Metrology & Calibration|L6 §1-3]] · [[Lab B - Runthrough]]
