---
course: "34870"
type: exam-prep
topic: 10
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 10: Loudspeakers: directivity, box diffraction, room interaction

> [!abstract] Opening line
> "Once the source is comparable to the wavelength, sound from different parts of it arrives with different delays in different directions. That gives directivity. The same thing happens at the edges of the box, which gives diffraction, and in a room the radiated **power** and the directivity decide what we hear."

## 5-minute story arc
1. **(1:15) Piston in a baffle**: summing the point sources over the face gives $D(\theta) = 2J_1(ka\sin\theta)/(ka\sin\theta)$: omni for $ka < 1$, −6 dB at $ka\sin\theta = 2.215$, first null at 3.832.
2. **(1:00) Directivity factor and coverage**: $Q = 4\pi/\oint D^2\, d\Omega$, DI = $10\log Q$; piston $Q = (ka)^2/(1 - J_1(2ka)/ka)$: 2 at LF (half space), $\approx (ka)^2$ at HF. Coverage = the angle where $D > -6$ dB. Narrow coverage ↔ high Q ↔ more direct sound and longer reach $r_c = \sqrt{QA/(16\pi)}$.
3. **(1:00) Power response**: if on-axis is flat but the source beams, the radiated power falls. The reverberant field is fed by power: "the power response is as important as on-axis".
4. **(1:15) Box diffraction**: each edge re-radiates an **inverted, delayed** copy of the direct wave: path difference λ/2 → peak, λ → dip. Below $c/(\pi W)$ the box is too small to matter and the response drops 6 dB from $2\pi$ to $4\pi$ space: the **baffle step**. Fixes: offset driver, rounded edges, baffle-step EQ. Terai's model = `diffrac.m`.
5. **(0:30) Room**: LF modes $f = \frac c2\sqrt{\sum (n_i/l_i)^2}$; a nearby wall gives +6 dB per halving of the solid angle (image source doubles $\mathrm{Re}\,Z_{rad}$). **Reciprocity**: the box diffraction and the microphone's free-field correction are the same physics.

## Draw this at the board
The polar plot for a few $ka$ and the DI curve; then the box with two edge paths and the measured baffle curves.

![[F15_piston_directivity.png]]

## Derive these
1. Far field of the baffled piston (Rayleigh integral → $2J_1(v)/v$), D26.
2. $Q$ from the radiation resistance: $Q = (ka)^2/\mathrm{Re}\{Z_{AR}/(\rho c/S)\}$, D27.
3. Edge path difference and the dip frequencies $f_n = n c/\Delta$, D28.
4. Critical distance $r_c$, D29.

## Our own result
- **Lab E** (F16): circular screen $a = 0.30$ m, centred driver, dips **1059 / 2115 Hz** (formula 1078 / 2156 Hz with $\Delta = 0.318$ m); ripple box / circle / IEC = 6 / 17 / 10 dB; box 5.7 dB below the screens at 250–600 Hz (baffle step, $c/\pi W = 243$ Hz). Circle − IEC matches `diffrac.m` to 1.4 dB RMS.
- **IEC screen directivity** (F17): at 60° measured −3 dB 3.45 kHz and null 7.96 kHz against the 3 cm piston's 3.4 / 8.1 kHz. The System D woofer is −15.6 dB at 30° above 3 kHz.
- Our woofer: $ka = 1$ at 517 Hz.

![[F16_labE_baffles.png]]

## Traps
- A centred driver on a round baffle is the **worst** case: all edges are equally far, so one coherent edge wave.
- $Q$ is one number per frequency; $D(\theta)$ is a shape. Don't mix them.
- "Beaming" does not lower on-axis level; it lowers the **power**.

## Bridges
Topic 5 (scattering on the mic body, Lab B, by reciprocity), topic 2 (radiation impedance gives the power), topic 9 (directivity match at the crossover), topic 8 (vent and cone both radiate; near field works because $ka < 1$).

See also: [[Oral Question Bank#Topic 10]] · [[Board Derivations]] · [[Lecture 11 - Radiation, Environment, Micro-speakers & Nonlinear Models|L11]] · [[Lab E - Runthrough]]
