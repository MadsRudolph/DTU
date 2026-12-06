---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
topic: "Diode rectifiers: performance parameters, single-phase (half wave, centre tap, bridge) with R, RL, RLE and highly inductive loads, q-phase star, three-phase bridge, L/C/LC filters, source inductance"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, rectifiers, diodes]
---

# Topic 3 — Diode Rectifiers

> [!info] Sources and how this note relates to the others
> **Built from:** revision deck [[Courses/62755 Power Electronics/_Learn/Revision/Part 3.pdf|Revision Part 3]] (33 slides, the lecturer's own map of what is examinable), lecture deck [[Courses/62755 Power Electronics/_Learn/Lecture 3 Diode Rectifier/Diodes Rectifiers.pdf|Diodes Rectifiers.pdf]] (30 slides), the older 47-slide `Slides/Lecture 3 Diode Rectifier.pdf` (the only one with the **C- and LC-filter derivations**, slides 35–41), and [[Courses/62755 Power Electronics/Exercises/Assignment 2.pdf|Assignment 2]]. Course MATLAB/Simulink files: `_Learn/Lecture 3 Diode Rectifier/Rectifier.zip` (`FW_Rectifier.slx`, `Star_Rectifier.slx`, `three_phase_rectifier.slx`, `Fourier_Coefficients_FWR.m`, `rectifiercurrent.m`).
> **Companion:** [[Lecture 3 - Diode Rectifiers (pre-read)]] is the shorter pre-read from September. This note is the exam version: every formula, every symbol, the numbers worked, and the exam questions mapped at the end.
> **Numbers:** every number in this note was computed in Python (numpy, numerical integration where the slides integrate) on 29-Nov-2026, and checked against Rashid's (4th ed., ch. 3) printed answers where the problem is one of his examples.
> Numbering: the revision deck calls the problems "Problem 3.x / Assignment A.3.x"; the assignment sheet calls the same ones "Problem 2.x / Assignment 2.x". Same problems.

## The one idea

A diode is a switch that operates itself: it conducts whenever its anode is more positive than its cathode. So in a rectifier **there is nothing to control** — the circuit and the waveform decide everything. The rule to find which diodes conduct is always the same: **the diode(s) connected to the most positive point (top group) and the most negative point (bottom group) conduct.**

A good rectifier does two things: it gives a DC output with little ripple, and it draws an input current that is a sine in phase with the voltage (PF near 1). All the "performance parameters" are just numbers that say how far a circuit is from that ideal. More pulses per period (bridge instead of half wave, three phases instead of one) gets you closer on both counts.

```mermaid
flowchart LR
    A["Performance parameters<br/>eta, FF, RF, TUF, PF, CF, HF, DF"] --> B["1-phase, R load<br/>half wave, centre tap, bridge"]
    B --> C["1-phase, RL + E load<br/>continuous / discontinuous"]
    C --> D["Highly inductive load<br/>square-wave input current"]
    D --> E["q-phase star"]
    E --> F["3-phase bridge<br/>6 pulses"]
    F --> G["Filters: L, C, LC"]
    G --> H["Source inductance<br/>overlap mu, voltage loss Vx"]
```

## 1. Performance parameters (Rev. slides 3–5)

Symbols used everywhere below:
- $v_s = V_m\sin\omega t$ — the (transformer secondary) supply voltage; $V_m$ = its **peak**, $V_s = V_m/\sqrt2$ = its **rms**; $\omega = 2\pi f$, f = supply frequency (50 Hz).
- $v_0$, $i_0$ — instantaneous output (load) voltage and current.
- $I_s$ — rms of the **input** (secondary) current; $I_{s1}$ its fundamental (50 Hz) component, rms; $I_{s(peak)}$ its peak.

| Quantity | Formula | Meaning | Ideal |
|---|---|---|---|
| Average output voltage | $V_{dc} = \frac1T\int_0^T v_0\,dt$ | the DC you get | — |
| Average output current | $I_{dc} = V_{dc}/R$ (R load) | | — |
| DC output power | $P_{dc} = V_{dc}I_{dc}$ | useful power | — |
| RMS output voltage / current | $V_{rms} = \sqrt{\frac1T\int_0^T v_0^2dt}$, $I_{rms}$ likewise | heating value | — |
| AC output power | $P_{ac} = V_{rms}I_{rms}$ | total power into R | — |
| Efficiency (rectification ratio) | $\eta = P_{dc}/P_{ac}$ | share of the power that is DC | 100 % |
| AC component of output | $V_{ac} = \sqrt{V_{rms}^2 - V_{dc}^2}$ | rms of the ripple alone | 0 |
| Form factor | $FF = V_{rms}/V_{dc}$ | shape of the output | 1 |
| Ripple factor | $RF = V_{ac}/V_{dc} = \sqrt{FF^2 - 1}$ | ripple content | 0 |
| Transformer utilization factor | $TUF = \dfrac{P_{dc}}{V_sI_s}$, $V_s$ and $I_s$ **rms** | how much DC you get per VA of transformer | 1 |
| Displacement angle / factor | $\phi$ = angle between $v_s$ and the **fundamental** of $i_s$; $DF = \cos\phi$ | phase shift | 1 |
| Harmonic factor = THD | $HF = \sqrt{\dfrac{I_s^2 - I_{s1}^2}{I_{s1}^2}} = \sqrt{\left(\dfrac{I_s}{I_{s1}}\right)^2 - 1}$ | distortion of the input current | 0 |
| Power factor | $PF = \dfrac{V_sI_{s1}}{V_sI_s}\cos\phi = \dfrac{I_{s1}}{I_s}\cos\phi$ (general: $PF = P/(V_sI_s)$, $V_s$ and $I_s$ **rms**) | real power / apparent power | 1 |
| Crest factor | $CF = I_{s(peak)}/I_s$ | how peaky the input current is | $\sqrt2$ (sine) |

> [!tip] "Efficiency" here is not about losses
> The diodes are ideal. $\eta < 1$ only means part of the power in the resistor comes from the ripple, not from the DC component. An ideal rectifier with η = 81 % dissipates nothing.

> [!note] Two ways the decks write PF
> Revision slide 5 writes $PF = P_{ac}/(V_sI_s)$ (true power over VA, valid for an R load where all the power goes into R). Slide 16 writes $PF = (I_{s1}/I_s)\cos\phi$ (distortion × displacement). They are the same thing; use the second when the input current is non-sinusoidal (inductive load).

> [!warning] V_s in PF and TUF is the RMS value, never the peak V_m
> Apparent power is always **rms × rms**. If the question gives $v_s = V_m\sin\omega t$ with $V_m$ = 230 V, then $V_s = V_m/\sqrt2$ = 162.6 V goes into PF and TUF. Plugging in $V_m$ makes the bridge's PF come out as 0.707 instead of 1, and TUF wrong by the same √2 (exam 2023 Q2a). Only PIV and peak currents use $V_m$. Full list of what each symbol means per topic: [[Symbols - peak, rms, average and what Vs means]].

## 2. Single-phase rectifiers with a resistive load (Rev. slides 6–8)

### 2.1 The three circuits

```mermaid
flowchart TB
    subgraph HW["Half wave: 1 diode"]
      h1["D conducts when vs > 0<br/>output = positive half-sines only"]
    end
    subgraph CT["Full wave, centre-tapped transformer: 2 diodes"]
      c1["D1 conducts in the + half (upper winding)<br/>D2 in the - half (lower winding)<br/>each diode blocks 2Vm"]
    end
    subgraph BR["Full wave bridge: 4 diodes"]
      b1["+ half: D1 + D2 conduct<br/>- half: D3 + D4 conduct<br/>each diode blocks Vm"]
    end
```

**Bridge conduction (the 2023 Q2a figure, D1/D3 on top, D4/D2 at the bottom):**
- $0 < \omega t < \pi$, $v_s > 0$: top of the secondary is most positive → **D1** (top group) and **D2** (bottom group) conduct; $v_0 = +v_s$, current flows D1 → R → D2. D3 and D4 are reverse biased with $v_{D3} = v_{D4} = -v_s$.
- $\pi < \omega t < 2\pi$, $v_s < 0$: the bottom of the secondary is most positive → **D3** and **D4** conduct; $v_0 = -v_s = |v_s|$, the current through R is in the **same** direction. D1 and D2 block $|v_s|$.
- So $v_0 = |V_m\sin\omega t|$, $i_0 = v_0/R$, each diode carries a half-sine of peak $I_m = V_m/R$ every other half cycle, and the **input current $i_s$ is a full sine** in phase with $v_s$ (positive half through D1/D2, negative half through D3/D4).

### 2.2 The general results (all three)

With $V_m$ the peak secondary voltage (per half winding for the centre tap) and $I_m = V_m/R$:

$$V_{dc,\,full} = \frac{2}{T}\int_0^{T/2}V_m\sin\omega t\,dt = \frac{2V_m}{\pi} = 0.6366\,V_m, \qquad V_{rms,\,full} = \frac{V_m}{\sqrt2} = 0.7071\,V_m$$

$$V_{dc,\,half} = \frac{V_m}{\pi} = 0.318\,V_m, \qquad V_{rms,\,half} = \frac{V_m}{2}$$

| | Half wave | Full wave, centre tap | Full wave, bridge |
|---|---|---|---|
| $V_{dc}$ | $0.318\,V_m$ | $0.6366\,V_m$ | $0.6366\,V_m$ |
| $V_{rms}$ | $0.5\,V_m$ | $0.7071\,V_m$ | $0.7071\,V_m$ |
| η = $(V_{dc}/V_{rms})^2$ | 40.5 % | **81.06 %** ($8/\pi^2$) | **81.06 %** |
| FF | 1.571 | **1.1107** ($\pi/2\sqrt2$) | 1.1107 |
| RF | 121 % | **48.34 %** | 48.34 % |
| TUF | 0.2866 | **0.5732** | **0.8106** |
| PIV per diode | $V_m$ | $2V_m$ | $V_m$ |
| Input current | half-sine (has DC!) | sine (primary) | sine |
| CF of input current | 2 | $\sqrt2$ | $\sqrt2$ |
| PF (R load) | 0.707 | 1.0 | 1.0 |
| Ripple frequency | f | 2f | 2f |

Why the TUFs differ: the bridge's single secondary carries a full sine ($V_s = V_m/\sqrt2$, $I_s = I_m/\sqrt2$), so $TUF = \dfrac{(2V_m/\pi)^2/R}{V_m^2/(2R)} = 8/\pi^2 = 0.8106$. The centre-tap transformer has **two** half-windings, each carrying a half-wave current ($I_s = I_m/2$), so $TUF = \dfrac{P_{dc}}{2V_sI_s} = 0.5732$: you pay for twice the copper.

> [!note] Rashid prints RF = 48.2 %
> That is $\sqrt{1.11^2 - 1}$ with FF rounded to 1.11. Unrounded: FF = 1.1107, RF = **48.34 %**. Either is fine on the exam; write which you used.

### 2.3 Worked: the 2023 exam Q2a (bridge with transformer, $V_m$ = 230 V, R = 10 Ω)

The figure is the **bridge** (D1–D4 + transformer), so use the bridge column. $V_m$ = 230 V is given as the peak of $v_s$.

| | Formula | Value |
|---|---|---|
| $V_{dc}$ | $2V_m/\pi$ | 146.42 V |
| $I_{dc}$ | $V_{dc}/R$ | 14.64 A |
| $V_{rms}$ | $V_m/\sqrt2$ | 162.63 V |
| $I_{rms}$ | $V_{rms}/R$ | 16.26 A |
| $P_{dc}$ / $P_{ac}$ | | 2144.0 W / 2645.0 W |
| (1) η | $P_{dc}/P_{ac}$ | **81.06 %** |
| (2) FF | $V_{rms}/V_{dc}$ | **1.1107** |
| (3) RF | $\sqrt{FF^2-1}$ | **48.34 %** |
| (4) TUF | $P_{dc}/(V_sI_s)$ with $V_s$ = 162.63 V, $I_s$ = 16.26 A | **0.8106** |
| (5) PIV of D1 | when D3/D4 conduct, D1 sees the whole secondary | **230 V** ($V_m$) |
| (6) CF of input current | $I_{s(peak)}/I_s = (V_m/R)/(V_m/\sqrt2R)$ | **1.414** |
| (7) PF | $P_{ac}/(V_sI_s)$ | **1.0** |

> [!warning] Assumptions to write on the exam
> $V_m$ = 230 V is read as the **secondary peak** (the figure labels the waveform $v_s = V_m\sin\omega t$). Ideal diodes (no 0.7 V drops), ideal transformer, PF referred to the secondary. If you read 230 V as rms instead, every voltage scales by √2 (Vdc = 207.1 V), but all the ratios (η, FF, RF, TUF, CF, PF) are **unchanged** — say so.

### 2.4 Fourier series of the full-wave output (Rev. slide 7, Problem 3.2)

$$v_0(t) = \frac{2V_m}{\pi} - \frac{4V_m}{\pi}\sum_{n=2,4,6,\dots}\frac{1}{(n-1)(n+1)}\cos n\omega t = \frac{2V_m}{\pi} - \frac{4V_m}{3\pi}\cos2\omega t - \frac{4V_m}{15\pi}\cos4\omega t - \frac{4V_m}{35\pi}\cos6\omega t - \dots$$

Only **even** harmonics (the output repeats every half period). With an RL load, divide each harmonic by the load impedance at that frequency (superposition):

$$i_0(t) = \frac{V_{dc}}{R} + \sum_n \frac{V_n}{\sqrt{R^2 + (n\omega L)^2}}\cos(n\omega t + \pi - \theta_n),\qquad \theta_n = \tan^{-1}\frac{n\omega L}{R},\quad V_n = \frac{4V_m}{\pi(n^2-1)}$$

For $V_m$ = 230 V: $V_2$ = 97.6 V peak, $V_4$ = 19.5 V, $V_6$ = 8.37 V. The 2nd harmonic dominates, which is why filter design (§7) only looks at it.

## 3. Single-phase bridge with an RL + E load (Rev. slides 10–14)

The load is R in series with L and a battery/back-emf E (a DC motor or a battery charger). While the current flows, KVL over one half cycle:

$$L\frac{di_0}{dt} + Ri_0 + E = |\sqrt2V_s\sin\omega t| \qquad (i_0 \ge 0)$$

- $V_s$ = rms supply, $Z = \sqrt{R^2 + (\omega L)^2}$ = load impedance at f, $\theta = \tan^{-1}(\omega L/R)$ = **load angle** (0 for pure R, → 90° for pure L), E = battery voltage.

General solution: forced response + natural response:

$$i_0 = \left|\frac{\sqrt2V_s}{Z}\sin(\omega t - \theta)\right| + A_1e^{-(R/L)t} - \frac ER$$

### 3.1 Case 1: continuous current

The current never reaches zero. **Steady state** means it ends each half cycle where it started: $i_0(\omega t = 0) = i_0(\omega t = \pi) = I_0$. That fixes $A_1 = \left(I_0 + \frac ER - \frac{\sqrt2V_s}{Z}\sin(-\theta)\right)$ and

$$\boxed{I_0 = \frac{\sqrt2V_s}{Z}\sin\theta\;\frac{1 + e^{-(R/L)(\pi/\omega)}}{1 - e^{-(R/L)(\pi/\omega)}} - \frac ER}\qquad (I_0 \ge 0)$$

$$i_0 = \frac{\sqrt2V_s}{Z}\left[\sin(\omega t - \theta) + \frac{2}{1 - e^{-(R/L)(\pi/\omega)}}\sin\theta\,e^{-(R/L)t}\right] - \frac ER,\qquad 0 \le \omega t \le \pi$$

Each diode pair carries the load current for one half period:

$$I_{D(av)} = \frac{1}{2\pi}\int_0^{\pi}i_0\,d(\omega t), \qquad I_{D(rms)} = \sqrt{\frac{1}{2\pi}\int_0^{\pi}i_0^2\,d(\omega t)}, \qquad I_{o(rms)} = \sqrt{I_{D(rms)}^2 + I_{D(rms)}^2} = \sqrt2\,I_{D(rms)}$$

Short-cut for the average: in continuous conduction $v_0 = |v_s|$ exactly, L has zero average voltage, so $I_{dc} = 2I_{D(av)} = (2\sqrt2V_s/\pi - E)/R$ — no integral needed.

**Input PF:** $PF = \dfrac{P}{V_sI_s} = \dfrac{I_{o(rms)}^2R + E\,I_{dc}}{V_s\,I_{o(rms)}}$ (the input current is $\pm i_0$, so $I_s = I_{o(rms)}$).

### 3.2 Worked: Assignment A.3.1 / A 2.1 and the 2022 exam Q2

Bridge, R = 2.5 Ω, L = 6.5 mH, E = 10 V, 50 Hz → $Z$ = 3.228 Ω, $\theta$ = 39.24°, $e^{-(R/L)(\pi/\omega)}$ evaluated at 50 Hz.

| | A 2.1: $V_s$ = 120 V | **2022 Q2c: $V_s$ = 230 V** | Rashid Ex. 3.4 (60 Hz, 120 V) |
|---|---|---|---|
| $I_0$ at ωt = 0 | 30.71 A | **62.53 A** | 32.80 A |
| min / max of $i_0$ | 22.87 / 53.17 A | 47.51 / 105.58 A | 25.20 / 51.46 A |
| $I_{D(av)}$ | 19.61 A | 39.41 A | 19.61 A |
| $I_{D(rms)}$ | 28.74 A | 57.60 A | 28.50 A |
| $I_{o(rms)}$ | 40.65 A | 81.46 A | 40.31 A |
| PF | 0.927 | 0.927 | 0.921 |

The A 2.1 column matches the group report's corrected values (19.61 / 28.74 / 40.65 A, PF 0.927). The Rashid column reproduces his printed answers, which is the check that the formulas are typed right; A 2.1 differs only because the course moved it to 50 Hz.

**2022 Q2d — PIV:** with $V_s$ = 230 V rms the diodes block the full secondary peak, $PIV = V_m = \sqrt2\cdot230$ = **325.3 V** (the battery does not change it: the blocking diode sits across the source, not the load).

**2022 Q2a — L = 0, E = 0** (pure R = 2.5 Ω): $v_0 = |v_s|$, full-wave rectified sine of peak 325.3 V, $V_{dc}$ = 207.1 V, $I_{dc}$ = 82.8 A, $V_{rms}$ = 230 V, $I_{rms}$ = 92 A; $i_0 = v_0/R$ has exactly the same shape (half-sines of 130.1 A peak, touching zero every 10 ms).

### 3.3 Case 2: discontinuous current

If E is large or L small, the current dies out. Conduction then **starts** at $\alpha$ where the supply overtakes the battery and **stops** at $\beta$:

$$\alpha = \sin^{-1}\frac{E}{V_m} = \sin^{-1}x, \qquad x = \frac{E}{V_m} = \frac{E}{\sqrt2V_s}$$

With $i_0(\omega t = \alpha) = 0$:

$$i_0 = \frac{\sqrt2V_s}{Z}\sin(\omega t - \theta) + \left[\frac ER - \frac{\sqrt2V_s}{Z}\sin(\alpha - \theta)\right]e^{(R/L)(\alpha/\omega - t)} - \frac ER \qquad (\alpha \le \omega t \le \beta)$$

and $\beta$ from $i_0(\beta) = 0$, the **transcendental equation** (solve by trial/`fzero`):

$$\sin(\beta - \theta) + \left(\frac{x}{\cos\theta} - \sin(\alpha - \theta)\right)e^{(\alpha - \beta)/\tan\theta} - \frac{x}{\cos\theta} = 0$$

Then $I_{D(av)} = \frac{1}{2\pi}\int_\alpha^\beta i_0\,d(\omega t)$, $I_{D(rms)} = \sqrt{\frac{1}{2\pi}\int_\alpha^\beta i_0^2\,d(\omega t)}$.

The slide's β table (degrees) — **verified numerically, every entry reproduces**:

| x | 0 | 0.1 | 0.2 | 0.3 | 0.4 | 0.5 | 0.6 | 0.7 | 0.8 | 0.9 | 1.0 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| β at θ = 30° | 210 | 203 | 197 | 190 | 183 | 175 | 167 | 158 | 147 | 132 | 90 |
| β at θ = 60° | 244 | 234 | 225 | 215 | 205 | 194 | 183 | 171 | 157 | 138 | 90 |

### 3.4 The boundary (Rev. slide 14)

Set $I_0 = 0$ in the continuous formula: the current is continuous only if

$$x = \frac{E}{V_m} \;<\; \sin\theta\cos\theta\,\frac{1 + e^{-\pi/\tan\theta}}{1 - e^{-\pi/\tan\theta}}$$

(using $R/Z = \cos\theta$ and $(R/L)(\pi/\omega) = \pi/\tan\theta$). Check points: θ = 1.5567 rad → 63.66 %; θ = 30° → 43.68 % (slide prints 43.65 %, rounding); θ = 0 → 0 (pure R: **any** battery makes the current discontinuous, because $v_s$ dips below E near every zero crossing).

## 4. Highly inductive load (Rev. slide 16, A.3.2 / A 2.2)

If $\omega L \gg R$ the load current is flat: $i_0 = I_a$ (constant). Each diode pair carries $I_a$ for a half period, so the **input current is a square wave** of height $\pm I_a$ in phase with $v_s$:

$$i_s(t) = \frac{4I_a}{\pi}\left(\sin\omega t + \frac13\sin3\omega t + \frac15\sin5\omega t + \dots\right) = \sum_{n=1,3,5}\frac{4I_a}{n\pi}\sin n\omega t$$

- $I_s = I_a$ (rms of a square wave = its height)
- $I_{s1} = \dfrac{4I_a}{\sqrt2\pi} = 0.9003\,I_a$; in general $I_{sn} = 0.9003\,I_a/n$
- $\phi = 0$ → $DF = 1$
- $HF = THD = \sqrt{(1/0.9003)^2 - 1}$ = **48.34 %**
- $PF = (I_{s1}/I_s)\cos\phi$ = **0.9003**

So the PF is below 1 with **zero** phase shift: the whole loss is distortion. The motor still sees $V_{dc} = 2V_m/\pi$.

### 4.1 A series inductor with an R load: what changes (2025 Q2d)

Between the pure R load (§2) and the "highly inductive" limit above, the inductor works as a **current filter**:

- **The output voltage does not change** while the current is continuous: one diode pair always conducts, so $v_o = |v_s|$ and $V_{dc} = 2V_m/\pi$, exactly as with R alone. (Only with a back-emf E, or a very small L, can the current reach zero; then $v_o$ follows E in the gaps, see §3.3.)
- **The current is smoothed.** Write $v_o$ as its Fourier series (§2.4): the DC part $2V_m/\pi$ drives $I_{dc} = V_{dc}/R$ (L has no effect on DC), and each ripple harmonic at $n\cdot2f$ drives only $I_n = V_n/\sqrt{R^2 + (n2\omega L)^2}$. The larger $\omega L/R$, the flatter $i_o$.
- **The input current changes shape:** $i_s = \pm i_o$, so it goes from a sine (R load) toward a **square wave** (large L), the PF falls from 1 toward 0.90 (§4) and the input harmonics rise.

Simulated, $V_m$ = 100 V, R = 20 Ω ($I_{dc}$ = 3.18 A in every case):

| L | $\omega L/R$ | $i_o$ swings between | input PF |
|---|---|---|---|
| 0 | 0 | 0 … 5.0 A (half-sines) | 1.00 |
| 10 mH | 0.16 | 0.5 … 4.9 A | 0.99 |
| 50 mH | 0.79 | 1.9 … 4.2 A | 0.93 |
| 200 mH | 3.1 | 2.8 … 3.5 A | 0.90 |

Plot: `pe_rectifier_rle(Vm, R, L, 0)` with your assumed L (it draws $v_o$ unchanged and $i_o$ smoothed).

## 5. Multiphase star rectifiers (Rev. slides 18–21)

q secondary phases, one diode each, cathodes joined. The diode on the **most positive phase** conducts, for $2\pi/q$ each; output = the top of the q sine waves, ripple at $q\cdot f$. Integrating a cosine over $-\pi/q \dots \pi/q$:

$$V_{dc} = \frac{2}{2\pi/q}\int_0^{\pi/q}V_m\cos\omega t\,d(\omega t) = V_m\frac q\pi\sin\frac\pi q$$

$$V_{rms} = V_m\sqrt{\frac{q}{2\pi}\left(\frac\pi q + \frac12\sin\frac{2\pi}{q}\right)}, \qquad I_s = I_m\sqrt{\frac{1}{2\pi}\left(\frac\pi q + \frac12\sin\frac{2\pi}q\right)} = \frac{V_{rms}}{R}\Big/\sqrt q \;\;(\text{per diode})$$

$V_m$ = peak phase voltage, $I_m = V_m/R$ = peak diode current, $I_s$ = rms current of one diode = one secondary winding.

> [!bug] Rev. slide 20 ends with $I_s = \dots = V_{rms}/R$
> $V_{rms}/R$ is the rms **load** current. One diode carries only $1/q$ of the time, so $I_s = I_{rms,load}/\sqrt q$. The bracket formula before the last "=" is right.

**Problem 3.3 / 2.3 (q = 3, $I_{dc}$ = 30 A, $V_{dc}$ = 140 V):** $V_{dc} = 0.827V_m$ → $V_m$ = 169.3 V, R = 4.667 Ω. η = **96.77 %**, FF = **1.0165**, RF = **18.27 %**, TUF = **0.6642**, PIV = $\sqrt3V_m$ = **293.2 V** (line-to-line peak), peak diode current $I_m = V_m/R$ = **36.28 A**. (Rashid Ex. 3.6: same.)

**Fourier:** only harmonics $n = q, 2q, 3q, \dots$: $v_0 = V_{dc}\left[1 - \sum_{n = q,2q,\dots}\frac{2\cos(n\pi/q)}{n^2 - 1}\cos n\omega t\right]$, i.e. amplitude $\frac{2V_{dc}}{n^2-1}$. **q = 6, $V_m$ = 170 V, 50 Hz:** $V_{dc}$ = 162.34 V, dominant harmonic n = 6 at **300 Hz**, peak $2V_{dc}/35$ = 9.28 V, **rms 6.56 V**.

## 6. Three-phase bridge rectifier (Rev. slides 22–28)

Six diodes, numbered in order of conduction. The pair across the **largest line-to-line voltage** conducts; each diode conducts 120°, each pair 60°. Sequence: **D1-D2, D3-D2, D3-D4, D5-D4, D5-D6, D1-D6** (then repeat).

```mermaid
gantt
    title Three-phase bridge: which diodes conduct (one 20 ms period, 60 deg = 3.33 ms per step)
    dateFormat X
    axisFormat %s
    section Top group (most positive phase)
    D1 (a)      :0, 120
    D3 (b)      :120, 240
    D5 (c)      :240, 360
    section Bottom group (most negative phase)
    D6 (b)      :0, 60
    D2 (c)      :60, 180
    D4 (a)      :180, 300
    D6 (b)      :300, 360
```

(Axis in degrees from ωt = 30°, where $v_{ab}$ starts being the largest line voltage.) Phase voltages $v_{an} = V_m\sin\omega t$, $v_{bn} = V_m\sin(\omega t - 120°)$, $v_{cn} = V_m\sin(\omega t - 240°)$; line voltages $v_{ab} = \sqrt3V_m\sin(\omega t + 30°)$ etc. **$V_m$ = peak phase voltage.**

**Waveforms in words (2023 Q2d):** the output is the top envelope of the six line voltages $v_{ab}, v_{ac}, v_{bc}, v_{ba}, v_{ca}, v_{cb}$: six 60°-wide caps per period, never falling below $\sqrt3V_m\cos30° = 1.5V_m$, ripple at 6f = 300 Hz. Each diode current (R load) is a 120° block made of two 60° caps; the line current $i_a = i_{D1} - i_{D4}$ is two 120° humps per period (positive while D1 conducts, negative while D4 does), zero for 60° between them.

$$V_{dc} = \frac{2}{2\pi/6}\int_0^{\pi/6}\sqrt3V_m\cos\omega t\,d(\omega t) = \frac{3\sqrt3}{\pi}V_m = 1.654\,V_m, \qquad V_{rms} = \sqrt{\frac32 + \frac{9\sqrt3}{4\pi}}\;V_m = 1.6554\,V_m$$

$$I_{D(rms)} = I_m\sqrt{\frac1\pi\left(\frac\pi6 + \frac12\sin\frac{2\pi}6\right)} = 0.5518\,I_m, \qquad I_s = I_m\sqrt{\frac2\pi\left(\frac\pi6 + \frac12\sin\frac{2\pi}6\right)} = 0.7804\,I_m$$

with $I_m = \sqrt3V_m/R$ = peak load (and diode) current, $I_s$ = rms transformer secondary (line) current.

$$v_0(t) = 0.9549\,V_{m,LL}\left(1 + \frac{2}{35}\cos6\omega t - \frac{2}{143}\cos12\omega t + \dots\right)$$

> [!bug] Rev. slide 24's Fourier series uses a different $V_m$
> The slide writes $0.9549\,V_m(\dots)$ right under $V_{dc} = 1.654V_m$. The two only agree if the Fourier $V_m$ is the **line-to-line** peak ($0.9549\cdot\sqrt3 = 1.654$). Write $V_{m,LL} = \sqrt3V_m$ there.

**Problem 3.4 / 2.4** ($I_{dc}$ = 60 A at $V_{dc}$ = 280.7 V, R load): $V_m$ = 169.7 V, R = 4.678 Ω. η = **99.83 %**, FF = **1.0009**, RF = **4.2 %**, TUF = **0.954**, PIV = $\sqrt3V_m$ = **293.9 V**, peak diode current $I_m$ = **62.83 A** ($I_{D(rms)}$ = 34.67 A, $I_s$ = 49.03 A). Compare the single-phase bridge (81 %, 48 %): almost pure DC without a filter.

### 6.1 Three-phase bridge with RL + E (Rev. slides 26–28, A.3.3 / A 2.3)

Analyse one 60° pulse, $\pi/3 \le \omega t \le 2\pi/3$, where $v_0 = v_{ab} = \sqrt2V_{ab}\sin\omega t$ ($V_{ab}$ = rms line voltage):

$$I_0 = \frac{\sqrt2V_{ab}}{Z}\,\frac{\sin(2\pi/3 - \theta) - \sin(\pi/3 - \theta)e^{-(R/L)(\pi/3\omega)}}{1 - e^{-(R/L)(\pi/3\omega)}} - \frac ER\qquad (I_0 = i_0(\pi/3) = i_0(2\pi/3) \ge 0)$$

$$I_{D(av)} = \frac{2}{2\pi}\int_{\pi/3}^{2\pi/3}i_0\,d(\omega t), \quad I_{D(rms)} = \sqrt{\frac{2}{2\pi}\int_{\pi/3}^{2\pi/3}i_0^2\,d(\omega t)}, \quad I_{o(rms)} = \sqrt3\,I_{D(rms)}$$

**A 2.3** ($V_{ab}$ = 208 V, L = 1.5 mH, R = 2.5 Ω, E = 10 V, **50 Hz**): Z = 2.544 Ω, θ = 10.67°, $I_0$ = **105.19 A**, $I_{D(av)}$ = **36.12 A**, $I_{D(rms)}$ = **62.59 A**, $I_{o(rms)}$ = **108.40 A**, PF = **0.955** (input line current rms = $\sqrt2I_{D(rms)}$). At Rashid's 60 Hz: $I_0$ = 105.85 A, $I_{D(rms)}$ = 62.58 A, PF = 0.955.

**Boundary:** $x = E/(\sqrt2V_{ab}) < \cos\theta\,\dfrac{\sin(2\pi/3-\theta) - \sin(\pi/3-\theta)e^{-\pi/(3\tan\theta)}}{1 - e^{-\pi/(3\tan\theta)}}$: 95.49 % at θ = 1.5598 rad, 95.04 % at 30°, 86.60 % at θ = 0 (all reproduce the slide). The output never dips below $0.866\cdot\sqrt2V_{ab}$, so only a battery above that can interrupt the current.

## 7. Rectifier design and filters (Rev. slide 30; old deck slides 33–41)

**Diode ratings** are given by average current, rms current, peak current and PIV (Problem 2.5: three-phase bridge, 60 A ripple-free, 120 V phase → $I_{D(av)} = I_{dc}/3$ = 20 A, $I_{D(rms)} = I_{dc}/\sqrt3$ = 34.64 A, $I_{peak}$ = 60 A, PIV = $\sqrt3\sqrt2\cdot120$ = 293.9 V).

DC filters: **(a) series L**, **(b) shunt C**, **(c) LC**. Design = make the dominant harmonic (n = 2 for single phase, n = 6 for the three-phase bridge) small enough.

### 7.1 L filter (Problem 2.6)

The ripple current at harmonic n is $I_n = V_n/\sqrt{R^2 + (n\omega L)^2}$. Single-phase bridge, keep only n = 2: $I_{ac}/I_{dc} = \dfrac{\sqrt2}{3}\dfrac{R}{\sqrt{R^2 + (2\omega L)^2}}$ (because $V_2/\sqrt2 \big/ V_{dc} = \frac{4V_m}{3\pi\sqrt2}\cdot\frac{\pi}{2V_m} = \frac{\sqrt2}{3}$).
**Problem 2.6** (220 V, 50 Hz, R = 500 Ω, $I_{ac} < 5\,\%\,I_{dc}$): $\sqrt{R^2 + (2\omega L)^2} = \frac{\sqrt2}{3\cdot0.05}R$ → **L = 7.46 H** (Rashid's 60 Hz version: 6.22 H). Big: L filters only make sense with low-resistance loads.

### 7.2 C filter (Problem 2.7, old slides 35–36)

The capacitor charges to $V_m$ at each peak, then discharges through R for nearly a half period $T/2 = 1/(2f)$:

$$V_{r(pp)} = V_{o(max)} - V_{o(min)} \approx \frac{V_m}{2fRC}, \qquad V_{dc} \approx V_m - \frac{V_{r(pp)}}{2} = V_m\left(1 - \frac{1}{4fRC}\right), \qquad RF = \frac{V_{ac}}{V_{dc}} = \frac{1}{\sqrt2\,(4fRC - 1)}$$

($V_{ac} = V_{r(pp)}/(2\sqrt2)$ treating the ripple as a sine-ish wave of that peak-peak; f = supply frequency, the 2f ripple is already built in.) Table 3.5 also defines $RF_v = V_{r(pp)}/V_m = 1 - V_{o(min)}/V_m$ — a **different** ripple factor (peak-peak over peak). Say which you use.
**Problem 2.7** (220 V, 50 Hz, R = 500 Ω, RF < 5 %): $4fRC - 1 = 1/(0.05\sqrt2)$ → **C = 151.4 µF**, $V_{dc}$ = **290.6 V**. The price: the diodes conduct only in a short window before each peak → tall current pulses, high CF, PF far below 1. **2023 Q2c** asks for exactly this sketch: $v_0$ rises with the supply to $V_m$, then decays exponentially ($\tau = RC$) until the next half-sine catches it; a sawtooth-like ripple riding just below $V_m$.

### 7.3 LC filter (A.3.4 / A 2.4, old slides 37–41)

Choose $C_e$ so it shunts the harmonic past the load: rule of thumb $X_{Ce} = Z_{load}(n\omega)/10$:

$$C_e = \frac{10}{2\omega\sqrt{R^2 + (2\omega L)^2}}$$

then $L_e$ from the ripple spec, with the LC divider $V_{on} = \dfrac{V_n}{(n\omega)^2L_eC_e - 1}$ and $V_2 = \frac{4V_m}{3\pi}$:

$$RF = \frac{\sqrt2/3}{(2\omega)^2L_eC_e - 1}\;\Rightarrow\; L_e = \frac{1 + \frac{\sqrt2}{3\,RF}}{(2\omega)^2C_e}$$

**A 2.4** (R = 40 Ω, L = 10 mH, 50 Hz, RF = 10 %): $C_e$ = **393 µF**, $L_e$ = **36.8 mH** (matches the group report; Rashid's 60 Hz: 326 µF, 30.83 mH).

**Critical inductance** (old slides 38–40). With $C_e$ big, $V_{dc}$ is constant; the inductor current starts at $\alpha = \sin^{-1}(V_{dc}/V_m) = \sin^{-1}x$ and

$$i_0 = \frac{V_m}{\omega L_e}(\cos\alpha - \cos\omega t) - \frac{V_{dc}}{\omega L_e}(\omega t - \alpha),\qquad I_{dc} = \frac{V_m}{\omega L_e}\left[\sqrt{1 - x^2} + x\left(\frac2\pi - \frac\pi2\right)\right]$$

Continuous at the limit $V_{dc} = 2V_m/\pi$, $I_{dc} = 2V_m/(\pi R)$:

$$L_{cr} = \frac{\pi R}{2\omega}\left[\sqrt{1 - x^2} + x\left(\frac2\pi - \frac\pi2\right)\right],\quad x = \frac2\pi \;\Rightarrow\; L_{cr} = 0.1765\,\frac{\pi R}{2\omega}$$

For A 2.4 (R = 40 Ω, 50 Hz): $L_{cr}$ = **35.3 mH**, so $L_e$ = 36.8 mH is (just) continuous by the slide formula.

> [!warning] The group report's A 2.4 uses a different rule
> `Assignments/Matlab/assignment_2_4.m` uses $L_{crit} = R/(3\omega)$ = 42.4 mH (the textbook rule of thumb from the 2nd-harmonic approximation) and concludes "discontinuous". The course slide's exact formula gives 35.3 mH and "continuous, just". The simulated RF (8.3 %) is the tie-breaker. Know both; quote the slide's on the exam.

**Problem 2.8** (220 V, $V_{dc}$ = 100 V at $I_{dc}$ = 10 A): x = 0.3214, α = 18.75°, k(x) = 0.6467, $L_e = V_mk/(\omega I_{dc})$ = 64.0 mH.

> [!bug] Old slide 39: "$i_0(\omega t = \beta) = \pi + \alpha = 0$"
> Garbled. Meant: the critical case is when the current just reaches zero at $\beta = \pi + \alpha$, i.e. $i_0(\pi + \alpha) = 0$.

### 7.4 The capacitor and the input power factor (2025 Q2c)

Why a smoothing capacitor makes the PF **worse** even though nothing is inductive:

1. The capacitor holds $v_o$ near $V_m$. A diode pair can only conduct while $|v_s| > v_o$, which is a **short window just before each peak**.
2. In that window the source has to recharge C (everything it lost through R over the half period) **and** feed R. The same charge arrives in a much shorter time, so the input current is a **tall, narrow pulse** near each peak.
3. A narrow pulse has a high rms value compared with its fundamental (high crest factor, lots of 3rd, 5th, 7th … harmonics), so the distortion part $I_{s1}/I_s$ falls. The pulse also sits *before* the voltage peak, so the fundamental leads $v_s$ a little (displacement factor 0.85–0.96). $PF = \frac{I_{s1}}{I_s}\cos\phi_1$ **falls**, mostly through the distortion.
4. A bigger C gives less ripple but **narrower, taller pulses → lower PF**: there is a trade-off.

Simulated, $V_m$ = 100 V, R = 20 Ω, 50 Hz, ideal source and diodes (`pe_capfilter(Vm, R, C, PF=true)`, checked against an independent ODE):

| C | $\omega RC$ | $V_{dc}$ | $V_{r(pp)}$ | $\cos\phi_1$ | $I_{s1}/I_s$ | input PF | CF |
|---|---|---|---|---|---|---|---|
| 0 (R only) | 0 | 63.7 V | 100 V | 1 | 1 | 1.00 | 1.41 |
| 100 µF | 0.6 | 65.8 V | 83.3 V | 0.92 | 0.97 | 0.89 | 1.47 |
| 470 µF | 3.0 | 78.4 V | 48.3 V | 0.85 | 0.79 | 0.67 | 2.29 |
| 1 mF | 6.3 | 86.4 V | 30.2 V | 0.89 | 0.67 | 0.60 | 2.94 |
| 4.7 mF | 29.5 | 96.0 V | 8.7 V | 0.96 | 0.47 | 0.45 | 4.48 |

**To show it in the exam:** run `pe_capfilter(Vm, R, C, PF=true)` (top: $v_o$ with the ripple; bottom: the narrow $i_s$ pulses under $v_s$, with PF, $\cos\phi_1$, $I_{s1}/I_s$ and CF in the title). Run it once more with a 10× smaller or larger C and compare the two PFs, or compare with PF = 1 for the R load.

What helps: a series inductor before C (**LC filter**, §7.3) widens the conduction window; a **PFC boost** stage (Topic 5 §7) forces a sinusoidal input current (PF ≈ 1); real source inductance also widens the pulses a little.

## 8. Effect of source inductance: commutation overlap (Rev. slides 32–33)

A real supply has leakage inductance $L_c$ per phase, so the current cannot jump from one diode to the next. For an **overlap (commutation) angle μ** the outgoing and incoming diodes conduct together, their phases are shorted through the two inductances, and the output follows the **average** of the two phase voltages instead of the higher one: volts are lost.

Assume the current in the incoming phase rises linearly from 0 to $I_{dc}$ in Δt: $v_{L}\Delta t = L_c\Delta i = L_cI_{dc}$ volt-seconds lost per commutation.

- **Three-phase bridge**, 6 commutations per period: $V_x = \frac1T\cdot2(v_{L1} + v_{L2} + v_{L3})\Delta t = 2f(L_1 + L_2 + L_3)I_{dc}$, and with equal inductances
$$\boxed{V_x = 6fL_cI_{dc}}$$
- **Single-phase bridge**, the current reverses from $+I_{dc}$ to $-I_{dc}$ (Δi = $2I_{dc}$) twice per period: $V_x = 4fL_cI_{dc}$.
- **Overlap angle** (three-phase diode bridge): $\cos\mu = 1 - \dfrac{2\omega L_cI_{dc}}{\sqrt3V_m}$; single-phase bridge: $\cos\mu = 1 - \dfrac{2\omega L_cI_{dc}}{V_m}$. ($V_m$ = peak phase voltage; $\sqrt3V_m$ = peak line voltage.)

$V_x$ behaves like an internal resistance $6fL_c$ that dissipates nothing: the output drops linearly with load current. Load inductance has the opposite, benign effect (smooths $i_0$, see §3–4).

**Problem 2.9** (208 V line, Y, 50 Hz, $I_{dc}$ = 60 A, $L_c$ = 0.5 mH): $V_{dc}$ = 280.9 V, $V_x = 6\cdot50\cdot0.5\cdot10^{-3}\cdot60$ = **9.0 V = 3.20 %**, μ = 20.6°.

**Problem 2.10** (reverse recovery, $t_{rr}$ = 50 µs, 120 V): during $t_{rr}$ after each zero crossing the "off" diode still conducts backwards, so part of each half-sine is lost: $V_{rr} = \frac{V_m}{\pi}(1 - \cos2\pi ft_{rr})$. At **2 kHz**: 10.32 V = **9.55 %** of $V_{dc}$; at **50 Hz**: 0.0067 V = 0.006 % — fast diodes matter only at high frequency.

## On the exam

| Exam question | Section | What to do |
|---|---|---|
| **2023 Q2a** (1)–(7) | §1, §2.2–2.3 | bridge column; table in §2.3 |
| **2023 Q2b** diode currents, $v_0$, $i_0$ | §2.1 | D1/D2 in the + half, D3/D4 in the − half, $v_0 = |v_s|$, $i_0 = v_0/R$, each diode a half-sine every other half, $i_s$ a full sine |
| **2023 Q2c** smoothing capacitor | §7.2 | sketch: charge to $V_m$, exponential decay, sawtooth ripple; mention short charging pulses |
| **2023 Q2d** three-phase bridge | §6 | conduction sequence D1-D2 … D1-D6, 120° per diode, six-pulse envelope of line voltages, 1.654 $V_m$ |
| **2022 Q2a** L = 0, $V_x$ = 0 | §2, §3.2 | full-wave rectified sine, 325.3 V peak, 207.1 V average; $i_0$ same shape |
| **2022 Q2b** D1–D4 currents | §2.1, §3.1 | with the RLE load: D1/D2 carry $i_0$ for 0–π, D3/D4 for π–2π, each a 10 ms slice of the (continuous) load current, jumping on/off at the zero crossings |
| **2022 Q2c** $I_0$ at ωt = 0 | §3.1–3.2 | **62.53 A** (assumes $V_s$ = 230 V rms, L = 6.5 mH, E = 10 V from the figure) |
| **2022 Q2d** PIV | §3.2 | **325.3 V** |
| **2022 Q2e** highly inductive load | §4 | flat $i_0 = I_a$, $v_0 = |v_s|$ unchanged, square-wave $i_s$, HF 48.3 %, PF 0.90 |
| **2022 Q2f** effect of L, $V_x$, $L_s$ | §3.3–3.4, §4, §8 | below |

**Model answer outlines (theory parts):**
- *Load inductance* (2022 Q2f a): smooths the load current (less ripple, $i_0$ continuous for $\omega L \gg R$), does **not** change $V_{dc}$ while current is continuous, makes the input current square-wave-like (HF ↑ to 48 %, PF → 0.90). Too little L with a battery → discontinuous current (§3.4 boundary).
- *Battery / $V_x$* (2022 Q2f b): delays the start of conduction to $\alpha = \sin^{-1}(E/V_m)$, can make the current discontinuous, reduces the average current $(V_{dc} - E)/R$; diodes conduct only while $|v_s| > E$ (with low L). Raises the required L for continuity.
- *Source inductance* (2022 Q2f c): commutation is no longer instantaneous, overlap angle μ, output voltage drops by $V_x = 4fL_cI_{dc}$ (1-ph) or $6fL_cI_{dc}$ (3-ph) — a lossless "internal resistance"; notches in the supply voltage; input current edges become sloped (slightly lower harmonics, slightly lagging DF).
- *Why the bridge over the centre tap:* half the PIV, TUF 0.81 vs 0.57, no centre-tapped transformer; the cost is two diode drops in the current path.
