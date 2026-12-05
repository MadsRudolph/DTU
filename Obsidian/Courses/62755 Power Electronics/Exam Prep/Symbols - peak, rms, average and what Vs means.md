---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
date: 2026-12-05
tags: [PowerElectronics, exam-prep, symbols, rms, peak]
aliases: [What Vs means, Vs rms or peak, Vm peak, rms vs peak vs average, Which voltage do I use]
---

# Symbols: peak, rms, average, and what V_s means

> [!danger] The one rule
> **Power, PF, TUF, VA: always rms × rms.** Peak values ($V_m$, $I_m$, $I_p$) only go into PIV, peak currents, crest factor and the formulas that literally say $V_m$. Average values ($V_{dc}$, $I_{dc}$, $V_a$, $I_a$) only go into $P_{dc}$ and the DC side.

## How to read a symbol

| Looks like | Means | Example |
|---|---|---|
| lowercase $v_s$, $i_0$, $v_0(t)$ | **instantaneous** value, changes with time | $v_s = V_m\sin\omega t$ |
| subscript m or p: $V_m$, $I_m$, $I_p$ | **peak** of that waveform | $V_m$ = 230 V in exam 2023 Q2a |
| capital, no other subscript: $V_s$, $I_s$, $V_o$, $I_o$ | **rms** (for AC) or the **DC value** (for a DC source) | $V_s = V_m/\sqrt2$ |
| subscript dc, a, avg: $V_{dc}$, $I_{dc}$, $V_a$, $I_a$, $I_{avg}$ | **average** | $V_{dc} = 2V_m/\pi$ |
| subscript rms | rms, said explicitly | $V_{rms} = V_m/\sqrt2$ (bridge output) |
| subscript 1 or n: $I_{s1}$, $V_{o1}$, $V_{on}$ | rms of the **fundamental** / n-th harmonic | $I_{s1} = 0.9I_a$ |

Sine conversions: rms = peak/√2 = 0.707·peak; peak = √2·rms = 1.414·rms; full-wave average = 2·peak/π = 0.637·peak.

## What V_s means, topic by topic

The same letter changes meaning between topics. The formula sheet shows the same thing in a box at the top of each page.

| Topic | $V_s$ is | Watch out for |
|---|---|---|
| [[Topic 1 - Introduction, Switches, Protection and Losses\|1]] Waveforms, losses | — ($I_p$ = pulse peak) | half-sine vs rectangular pulse formulas |
| [[Topic 2 - Power Diodes and Diode Circuits\|2]] Diode circuits (RC, RL, LC) | a **DC** source | — |
| [[Topic 3 - Diode Rectifiers\|3]] 1-phase rectifiers | **rms** secondary; $V_m$ = peak | TUF and PF with $V_m$ instead of $V_s$ (gives PF 0.707 for the bridge instead of 1) |
| [[Topic 3 - Diode Rectifiers\|3]] 3-phase rectifiers | **rms phase**; $V_m$ = peak phase; $V_{LL}$ = rms line = √3·$V_s$ | a "400 V" supply is usually $V_{LL}$ rms |
| [[Topic 5 - DC-DC Converters\|5]] Choppers, buck, boost | the **DC** supply | no rms or peak to convert |
| [[Topic 6 - Inverters\|6]] Inverters | the **DC** link; outputs $V_o$, $V_{o1}$ are rms | half bridge: the square wave is ±$V_s/2$ |
| [[Topic 7 - Thyristors and Controlled Rectifiers\|7]] Controlled rectifiers | **rms** secondary; $V_m$ = √2·$V_s$ | read whether the paper's number is rms or peak |
| [[Topic 9 - AC Voltage Controllers and Cycloconverters\|9]] AC controllers | **rms** supply (phase voltage for a 3φ star) | — |

## Checklist before plugging in a voltage

1. Is the given number a **peak**, an **rms** or a **DC** value? The figure label decides: $v_s = V_m\sin\omega t$ → peak. "230 V mains" → rms.
2. What does the formula want? Power/PF/TUF → rms. PIV/peak current → peak. $P_{dc}$ → average.
3. Write the assumption in the answer if the paper is ambiguous, and say which results would change.

## Seen in the sample exams

- **2023 Q2a:** $V_m$ = 230 V is the peak (figure label). $V_s$ = 162.6 V. PF = 1, TUF = 0.8106 = η. Only PIV = 230 V uses the peak. → [[Sample Exam 2023 - Worked]]
- **2023 Q3d:** $V_s$ = 220 V is rms, so the sketch's peak is 311 V.

Related: [[00 Exam Hub - 62755]] · [[Topic 3 - Diode Rectifiers]] · formula sheet `5. Semester/Power Electronics/Exam/formulas/power-formulas.html`
