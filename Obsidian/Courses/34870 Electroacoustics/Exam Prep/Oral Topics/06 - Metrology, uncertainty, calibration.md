---
course: "34870"
type: exam-prep
topic: 6
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 6: Metrology, uncertainty, acoustic calibration

> [!abstract] Opening line
> "A measurement is only worth something if it says how uncertain it is and how it connects back to the SI. In acoustics that chain starts with reciprocity calibration of laboratory microphones and ends with the calibrator I put on my sound level meter."

## 5-minute story arc
1. **(1:00) Vocabulary**: measurand, error vs uncertainty, **repeatability** (same conditions, short time) vs **reproducibility** (changed operator/lab/setup), **traceability** (unbroken documented chain of calibrations to the SI, each step with its uncertainty).
2. **(1:00) GUM**: model $y = f(x_1, \ldots, x_N)$, $u_c^2 = \sum c_i^2 u^2(x_i)$ (+ covariances), $c_i = \partial f/\partial x_i$; type A = statistics ($s/\sqrt n$), type B = everything else (data sheet, rectangular $a/\sqrt3$); expanded $U = k u_c$, $k = 2$ for about 95 %.
3. **(1:15) Primary standard: reciprocity.** Three reciprocal microphones in pairs (one sends, one receives) in a coupler or free field. Each pair gives the product of two sensitivities; three pairs give all three. Absolute, no reference mic needed. DFM does this in the cellar of b.352.
4. **(1:00) Level devices**: pistonphone (250 Hz, 124 dB, lab, $p = \gamma p_s \Delta V/V$, barometer correction) and sound calibrator (1 kHz, 94 dB, field check, feedback mic).
5. **(0:45) Frequency response with an actuator**: an electrostatic grid drives the diaphragm directly, gives the **shape** without scattering; the level comes from the calibrator/pistonphone. Read $f_s$ where the phase has fallen 90° and $Q = |H(f_s)|/|H(f \ll f_s)|$, linear.

## Draw this at the board
The calibration hierarchy (national standard → secondary → working → instrument, uncertainty growing down the chain), then the measured actuator response with the $f_s$ and $Q$ read-off.

![[F09_labC_fs_Q.png]]

## Derive these
1. GUM propagation for a product, e.g. a sensitivity $M = e/p$: relative uncertainties add in quadrature (D13).
2. Pistonphone pressure $p = \gamma p_s\,\Delta V/V$ from adiabatic compression (D14).
3. Why the phase is $-90^\circ$ and $|H| = GQ$ at $f_s$ for $H = G/(1 - x^2 + jx/Q)$ (D15).
4. Reciprocity: three pair measurements → three sensitivities (D16, outline only).

## Our own result
- **Lab C**: 4134 $f_s$ 20.2 kHz, $Q$ 0.84; 4133 $f_s$ 22.9 kHz, $Q$ 0.34. A least-squares fit of the whole curve gives 20.8/0.81 and 21.1/0.39: for the 4133 the read-off and the fit differ by 9 %, because its air-film damping is not one lumped resistance.
- Sensitivities at 1 kHz: 10.98 and 13.03 mV/Pa, spread about 0.2 % over three calibrators; at 250 Hz both read **0.35 dB low**, the same for every mic and calibrator: a systematic error, not noise.
- Repeatability check: Nav 4 → 64 lowered the noise by 11.6 dB (expected $10\log 16 = 12$ dB).

## Traps
- **Calibrator = field verification, pistonphone = lab reference** (Lab C feedback, verbatim from the teachers).
- Don't tune a model onto data so hard that its bias disappears: the 4133 sits 1.4 dB above the one-data-set model, and that **is** the result (Lab C Q10).
- $Q < 1$ gives a **drop** at $f_s$ ($20\log Q < 0$).
- The Lecture 6 open questions (type A/B for Lab C) were never answered in the recordings: if asked, reason it out (repeated readings = A, calibrator certificate = B).

## Bridges
Topic 5 (what is calibrated), topic 3 (reciprocity needs a reversible transducer), topic 10 (scattering explains why the actuator response is not the free-field response).

See also: [[Oral Question Bank#Topic 6]] · [[Board Derivations]] · [[Lecture 6 - Microphone Scattering, Metrology & Calibration|L6]] · [[Lab C - Preparation]] · [[Lab BC - Quiz model answers]]
