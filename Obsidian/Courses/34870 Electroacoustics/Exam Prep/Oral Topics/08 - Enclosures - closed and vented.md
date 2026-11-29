---
course: "34870"
type: exam-prep
topic: 8
date: 2026-11-29
tags: [Electroacoustics, exam, oral, topic-page]
---
# Topic 8: Loudspeaker enclosures, closed and vented

> [!abstract] Opening line
> "A bare driver short-circuits itself at low frequency: front and back cancel. The box stops that. A closed box does it at the price of an extra air spring; a vented box turns that spring into a Helmholtz resonator that radiates the bass the cone cannot."

## 5-minute story arc
1. **(0:30) Why a box**: the back wave is in antiphase; an infinite baffle is impractical; the box seals the back.
2. **(1:15) Closed box**: adds $C_{AB} = V_{AB}/(\rho c^2)$ (plus a small air mass and losses; filling makes it isothermal, +10–20 % volume). $\alpha = V_{AS}/V_{AB}$: $f_C = f_S\sqrt{1+\alpha}$, $Q_{TC} = Q_{TS}\sqrt{1+\alpha}$. 2nd-order high-pass, 12 dB/oct; lowest $f_3$ at $Q_{TC} \approx 0.707$.
3. **(1:30) Vented box**: vent mass $M_{AP} = \frac{\rho}{S_P}(L_P + 1.46 a_P)$ resonates with $C_{AB}$ at $f_B$. Near $f_B$ the box/vent branch has a very high impedance: **the cone hardly moves, the vent radiates**. 4th-order high-pass, 24 dB/oct, cone and vent in antiphase below $f_B$. Alignments (QB3, B4, C4) set by $Q_{TS}$; losses $Q_L$ from leaks, port and filling.
4. **(1:00) Impedance tells you the tuning**: closed: one peak, moved up to $f_C$; vented: **two peaks with $f_B$ at the dip** between them.
5. **(0:45) Near field → far field** (Keele): with the mic close to cone and vent, $p_{near} \propto U/a$, so $p_{far} \propto a_D p_{cone} + a_P p_{vent}$, a **complex** sum, valid for $ka < 1$; no anechoic room needed.

## Draw this at the board
Closed and vented circuits (acoustic side: $C_{AB}$ alone vs $C_{AB} \parallel M_{AP}$), then the three measured impedance curves.

![[F11_labD_box_impedance.png]]

## Derive these
1. $f_C = f_S\sqrt{1+\alpha}$ from $1/C_{MT} = 1/C_{MS} + S_D^2/C_{AB}$ (D20).
2. $V_{AS}$ from the added-box measurement (D19).
3. Why the cone stops at $f_B$: parallel $C_{AB} \parallel M_{AP}$ is infinite at $f_B$ (D21).
4. Near-field to far-field factor $p_{far}/p_{near} = a/(2r)$ (D22).

## Our own result
- **Lab D**, 88 L box, vent Ø 6.5 cm: closed $f_C$ **42.0 Hz**; vented dips $f_B$ **23.4 / 22.8 / 21.5 Hz** for L = 160 / 200 / 240 mm. $f_B$ moves only about half as much with $L$ as the tube formula says: the vent mass had to be fitted.
- **Project Task 1** design: one vent, L = 160 mm, $f_B$ 24.6 Hz, $f_3$ 33 Hz. Losses appear only with the vent open (port losses).

![[F12_labD_nearfield.png]]

## Traps
- The textbook response functions assume an infinite baffle, no losses, half space. A measured curve also has the baffle step, diffraction, room, port losses and leaks.
- **Our cone and vent near-field curves came from separate runs**: not phase-coherent, so a complex sum of them is not valid (Lab D feedback). Only a simultaneous two-channel measurement or a magnitude argument holds.
- Free air and closed box were measured **without** filling; the vented runs **with** filling.

## Bridges
Topic 2 (Helmholtz resonator, end correction 1.46 $a$), topic 7 (T-S parameters decide the alignment), topic 10 (the box is also a diffracting baffle).

See also: [[Oral Question Bank#Topic 8]] · [[Board Derivations]] · [[Lecture 8 - Loudspeaker Enclosures|L8]] · [[Project Quiz 1 - Submitted answers]] · [[Lab D+E - Study Plan]]
