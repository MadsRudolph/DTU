---
course: "34870"
type: exam-prep
topic: 9
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 9: Loudspeaker systems, crossover networks

> [!abstract] Opening line
> "No single driver covers 20 Hz to 20 kHz: a woofer big enough for the bass beams and breaks up in the treble, a tweeter small enough for the treble cannot move the air for bass. So we split the band, and the crossover's job is that the acoustic outputs, **with their phase**, add up to a flat response."

## 5-minute story arc
1. **(0:45) Why**: excursion (volume velocity ∝ 1/f² for constant SPL), beaming once $ka > 1$, break-up, IMD from big excursions, power handling.
2. **(1:15) Ideal sums**: BW1 flat but 90° apart; BW2 180° apart → **null** at $f_c$ unless one driver is inverted (then +3 dB); LR2 inverted is flat; **LR4 in phase is an all-pass**: flat magnitude.
3. **(1:00) Passive vs active**: passive = one amplifier, LC filters that see the driver's real impedance (rising with $L_E$, peaking at $f_s$) → Zobel, L-pad, notch, component losses. Active/DSP = one amplifier per driver, exact slopes, delays, EQ and levels, no impedance interaction.
4. **(1:00) Real drivers**: different sensitivities (L-pad), acoustic centres at different depths (delay), the drivers' own phase (choose order/polarity), directivity match at the crossover, the tweeter's resonance (cross well above it), baffle step.
5. **(1:00) Phase correction**: a measured phase contains the flight time $e^{-jkr}$; unwrap and remove one **common** distance so all units share one reference. Only then do complex sums predict the system. Then check by flipping polarity: a deep notch means the units were in phase.

## Draw this at the board
LP/HP sum curves for BW2 and LR4, then our System D design.

![[F13_crossover_sums.png]]

## Derive these
1. BW2 sum: $(1+s^2)/(s^2 + \sqrt2 s + 1)$ = 0 at $s = j$ (D23).
2. LR4 sum is an all-pass: $1 + s^4 = (s^2 + \sqrt2 s + 1)(s^2 - \sqrt2 s + 1)$ (D23).
3. L-pad: $R_s$, $R_p$ for a given attenuation and constant load (D24).
4. Distance compensation: multiply by $e^{+jk d}$ (D25).

## Our own result
**System D** (woofer Scan-Speak 26W in 88 L vented; mid + tweeter of a DALI Spektor 2):
- woofer: LR4 at 325 Hz in the MiniDSP, gain −4.5 dB in the design (−5.8 dB set on the lab day);
- mid: passive LP2 0.82 mH / 6.8 µF; tweeter: HP2 5.6 µF / 0.22 mH + L-pad 4.7/3.3 Ω; all polarities +;
- model on axis: 3.9 dB spread 150 Hz–15 kHz (about ±2 dB), acoustic crossovers 324 Hz and 3.8 kHz;
- phase reference $d = -1.15$ m (Lab E);
- lab day 10-Nov: flip notches **315 Hz −32 dB and 4161 Hz −28.6 dB** (well in phase); tweeter about 2.7 dB low → proposed $R_p$ 3.3 → 8.2 Ω.

![[F14_systemD_design.png]]

## Traps
- The tweeter crosses the mid near 950 Hz acoustically, but its resonance is at 1.45 kHz: cross at 2.5–3 kHz (DALI's own: 2.6 kHz).
- The course `DigitalCrossover.m` makes **Butterworth** biquads; LR4 = two identical BW2 sections.
- Separate measurement runs are not phase-coherent; Lab E measured all three units in one run so their relative phase is real.
- Zobel networks: on the slide "DO NOT USE IN THE PROJECT".

## Bridges
Topic 7 (driver impedance loads the passive filter), topic 8 (the woofer's vented response is part of the sum), topic 10 (directivity mismatch at the crossover, power response).

See also: [[Oral Question Bank#Topic 9]] · [[Board Derivations]] · [[Lecture 9 - Loudspeaker Systems & Crossovers|L9]] · [[Tuning plan - System D]] · [[Lab E - Runthrough]]
