---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
lecture: 6
topic: "DC-AC inverters: half and full bridge, RL/RLC loads, three-phase 180/120 degree, PWM (single, multiple, sinusoidal, modified), harmonic elimination, SVPWM, multilevel (diode-clamped, flying capacitor, cascaded)"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, inverter, PWM, SVPWM, multilevel]
---

# Topic 6 — Inverters (DC → AC), SVPWM and multilevel

> [!info] Sources and status
> **Decks:** [[Courses/62755 Power Electronics/_Learn/Lecture 6 Inverters/Inverters.pdf|Inverters.pdf]] (59 slides, newest; "slide N" below means this deck), [[Courses/62755 Power Electronics/_Learn/Lecture 6 Inverters/SVPWM.pdf|SVPWM.pdf]] (22 slides), revision deck `_Learn/Revision/Part 5.pdf` (same content as slides 1–56), the older `Slides/Lecture 6 Inverters.pdf` (70 slides, has Rashid's A6.3 figure on slide 15). **Homework:** [[Courses/62755 Power Electronics/Exercises/Assignment 4.pdf|Assignment 4]] = the deck's Assignments 6.1–6.6 renumbered 4.1–4.6 (same text). **Course files:** `invertes.zip` (Simulink: `Hbridge_inverter`, `Fbridge_inverter`, `inverter_MPWM`, `inverter_SPWM`, `three_phase_inverter_2018(_120)`, `Three_Phase_SPWM*`, `inverter_SVM4.mdl`, `Five_Level_Multi_Level_Inverter`, `Cascaded_Multilevel_Single_Phase`, `capacitor_clamped.mdl`, `three_level_diode_clamped_PWM.mdl`, plus `Fourier_Coefficient.m`, `MultiPWMref.m`).
> **Every number in this note** was computed in Python (harmonics summed to n = 1999 unless a line says otherwise) on 29-Nov-2026. The book is Rashid, *Power Electronics*, 4th ed., ch. 6 (inverters) and ch. 7 (multilevel, there called ch. 8 in the table numbers).

## The one idea

An inverter is a set of switches that connects a DC source to the load **one way round, then the other way round**. Flip it fast and regularly and the load sees an AC voltage. The raw result is a square wave (lots of odd harmonics); everything else in the topic is about (1) **how much fundamental** you get, (2) **how many harmonics** come with it, and (3) **how to shape the switching** (PWM, SVPWM, more levels) so the fundamental is adjustable and the harmonics get small or move to high frequencies where the load's inductance kills them.

The workhorse tool is the **Fourier series**: a square-ish voltage becomes a sum of sines, the load is linear, so each harmonic current is that harmonic voltage divided by the load impedance **at that harmonic's frequency**, and the pieces add up again.

```mermaid
flowchart LR
    A["Square wave<br/>half / full bridge"] --> B["Fourier series<br/>4Vs/(n pi)"]
    B --> C["Load current<br/>In = Vn / Zn"]
    C --> D["Quality numbers<br/>THD, DF, HF, LOH"]
    A --> E["Three-phase<br/>180 / 120 degree"]
    A --> F["Voltage control<br/>single, multiple, SPWM, MSPWM"]
    F --> G["Harmonic elimination<br/>notches"]
    E --> H["SVPWM<br/>8 vectors, dwell times"]
    A --> I["Multilevel<br/>diode-clamped, flying-C, cascaded"]
```

---

## 1. Performance parameters (slide 5)

Throughout: $V_s$ = DC input voltage, $v_o$ = output voltage, $V_{on}$ = **rms** value of the n-th harmonic of the output, $V_{o1}$ = rms of the fundamental (n = 1), $V_o$ = total rms output, $I_o$ = rms load current, $\theta$ = load (impedance) angle.

| Quantity | Formula | Symbols / meaning |
|---|---|---|
| Output power | $P_{ac} = I_o V_o\cos\theta = I_o^2 R$ | the second form is the safe one: only R burns power |
| DC input power | $P_s = I_s V_s$ | $I_s$ = **average** DC supply current |
| Input ripple | $I_r = \sqrt{I_i^2 - I_s^2}$, $\;RF_s = I_r/I_s$ | $I_i$ = rms input current |
| Harmonic factor of harmonic n | $HF_n = \dfrac{V_{on}}{V_{o1}}$ (n > 1) | size of one harmonic relative to the fundamental |
| Total harmonic distortion | $THD = \dfrac{1}{V_{o1}}\left(\sum_{n=2,3,\dots}^{\infty}V_{on}^2\right)^{1/2} = \dfrac{\sqrt{V_o^2 - V_{o1}^2}}{V_{o1}}$ | all harmonics lumped; the second form avoids summing a series |
| Distortion factor | $DF = \dfrac{1}{V_{o1}}\left[\sum_{n=2,3,\dots}^{\infty}\left(\dfrac{V_{on}}{n^2}\right)^2\right]^{1/2}$, $\;DF_n = \dfrac{V_{on}}{V_{o1}n^2}$ | THD **after a second-order filter**: an LC filter attenuates harmonic n by about $1/n^2$, so DF says how much distortion survives filtering |
| Lowest-order harmonic | LOH | the harmonic **closest to the fundamental** whose amplitude is **≥ 3 %** of the fundamental |

> [!tip] THD vs DF in one sentence
> THD tells you how ugly the raw waveform is; DF tells you how ugly it still is after a simple filter. A square wave has THD = 48.3 % but DF = 3.8 %, because its harmonics fall as 1/n and the filter adds another $1/n^2$.

---

## 2. Single-phase half-bridge (slides 6–9)

Two switches Q1 (top) and Q2 (bottom) and a **capacitive midpoint 0** that splits $V_s$ into two halves of $V_s/2$. The load sits between leg point *a* and midpoint 0. Q1 on for $T_0/2$: $v_o = +V_s/2$. Q2 on for $T_0/2$: $v_o = -V_s/2$. ($T_0 = 1/f_0$ = output period.)

$$V_o = \left(\frac{2}{T_0}\int_0^{T_0/2}\frac{V_s^2}{4}dt\right)^{1/2} = \frac{V_s}{2}$$

Quarter-wave symmetry kills $a_0$ and all $a_n$:

$$b_n = \frac{2V_s}{n\pi}\;\;(n\text{ odd}),\qquad v_o = \sum_{n=1,3,5,\dots}^{\infty}\frac{2V_s}{n\pi}\sin n\omega t,\qquad V_{o1} = \frac{2V_s}{\sqrt2\,\pi} = 0.45\,V_s$$

($\omega = 2\pi f_0$; even harmonics are zero.)

**RL load** (slide 8): divide each harmonic by its impedance,

$$i_o = \sum_{n=1,3,5,\dots}^{\infty}\frac{2V_s}{n\pi\sqrt{R^2 + (n\omega L)^2}}\sin(n\omega t - \theta_n),\qquad \theta_n = \tan^{-1}\frac{n\omega L}{R}$$

$$P_{01} = V_{o1}I_{01}\cos\theta_1 = I_{01}^2R = \left[\frac{2V_s}{\sqrt2\,\pi\sqrt{R^2+(\omega L)^2}}\right]^2 R$$

$P_{01}$ = power carried by the fundamental. In motor drives that is the useful power; harmonic power only heats the load.

**DC supply current** (slide 9). Lossless, so average power in = average power out. With only the fundamental:

$$I_s = \frac{V_{o1}}{V_s}I_{o1}\cos\theta_1$$

> [!bug] Slides 9 and 11 call $I_o$ "the rms load current"
> In $I_s = \frac{V_{o1}}{V_s}I_o\cos\theta_1$ the current must be the **fundamental** rms current $I_{o1}$ (it comes from multiplying the fundamental voltage by the fundamental current). With harmonics present use the exact power balance $I_s = P_0/V_s = I_o^2R/V_s$, which is what the worked numbers below do.

**Output current shape with a square-wave drive** (slide 6 c):
- **R load:** a square wave $\pm V_s/(2R)$ in phase with the voltage. Each transistor carries $V_s/(2R)$ for half a period; the diodes never conduct.
- **RL load:** exponential segments with time constant $\tau = L/R$. Right after each voltage reversal the current still flows the old way, so it goes through the **diode** of the switch that has just been turned on (energy back into the source), crosses zero, and only then the transistor takes over.
- **Highly inductive load:** the exponentials become straight lines: a **triangle**. With $\pm V_s/2$ across L for $T_0/2$, the peak-to-peak is $V_s/(4fL)$ and the peak $V_s/(8fL)$.

> [!bug] Slide 6 (c) labels the peak of the half-bridge triangle $V_s/(4fL)$
> That is the full-bridge value (slide 10 has the same label, correctly). With only $V_s/2$ across the inductor the half-bridge peak is $V_s/(8fL)$; $V_s/(4fL)$ is its peak-to-peak.

**Transistor ratings:** each transistor blocks the whole $V_s$ when off (the other one is on), so $V_{BR} = V_s$.

### Worked: Assignment 6.1 = 4.1 (R = 2.4 Ω, Vs = 48 V, half-bridge; Rashid Ex. 6.1)

| Part | Formula | Result |
|---|---|---|
| (a) $V_{o1}$ | $0.45V_s$ | **21.61 V** |
| (b) $P_o$ | $V_o^2/R = 24^2/2.4$ | **240 W** |
| (c) transistor peak / average | $I_p = 24/2.4$, $I_Q = I_p/2$ (on half the time) | **10 A / 5 A** |
| (d) $V_{BR}$ | $V_s$ | **48 V** |
| (e) $I_s$ | $P_o/V_s$ | **5 A** |
| (f) THD | $\sqrt{V_o^2 - V_{o1}^2}/V_{o1} = \sqrt{(\pi^2/8) - 1}$ | **48.34 %** |
| (g) DF | series above | **3.80 %** |
| (h) LOH, $HF_3$, $DF_3$ | 3rd: $V_{o3} = V_{o1}/3$ | **3rd, 33.33 %, 3.70 %** |

These match Rashid's printed answers.

---

## 3. Single-phase full bridge (H-bridge) (slides 10–11)

Four switches. **Read the deck's figure (and both exam figures) carefully:** Q1 = top-left, Q4 = bottom-left (leg *a*), Q3 = top-right, Q2 = bottom-right (leg *b*). The two capacitors $C_1, C_2$ are drawn only to define the midpoint 0 for $v_{ao}$ and $v_{bo}$; the load is between *a* and *b*.

| State | On | $v_{ao}$ | $v_{bo}$ | $v_o = v_{ab}$ | Conducts if $i_o > 0$ / $< 0$ |
|---|---|---|---|---|---|
| 1 | **Q1 + Q2** | $+V_s/2$ | $-V_s/2$ | $+V_s$ | Q1, Q2 / D1, D2 |
| 2 | **Q3 + Q4** | $-V_s/2$ | $+V_s/2$ | $-V_s$ | D4, D3 / Q4, Q3 |
| 3 | Q1 + Q3 | $+V_s/2$ | $+V_s/2$ | 0 | Q1, D3 / D1, Q3 |
| 4 | Q4 + Q2 | $-V_s/2$ | $-V_s/2$ | 0 | D4, Q2 / Q4, D2 |
| 5 | all off | | | $-V_s$ or $+V_s$ | D4, D3 / D1, D2 |

(This is Rashid's Table 6.1, slide 10, with S = Q.) So "complementary gate signals to Q1&Q2 and Q3&Q4 at 50 Hz, 50 % duty" means **the diagonal pairs alternate**: $v_o = +V_s$ for half a period, $-V_s$ for the other half. Never gate Q1 and Q4 (or Q3 and Q2) together: that shorts $V_s$ (shoot-through), so real gate drives add a dead time.

$$V_o = \left(\frac{2}{T_0}\int_0^{T_0/2}V_s^2dt\right)^{1/2} = V_s,\qquad v_o = \sum_{n=1,3,5,\dots}^{\infty}\frac{4V_s}{n\pi}\sin n\omega t,\qquad V_{o1} = \frac{4V_s}{\sqrt2\,\pi} = 0.90\,V_s$$

Twice the half-bridge voltage from the same supply, so four times the power into the same R. THD, DF, HF and LOH are the **same** as the half-bridge (same shape, just doubled).

**RL load:**

$$i_o = \sum_{n=1,3,5,\dots}^{\infty}\frac{4V_s}{n\pi\sqrt{R^2+(n\omega L)^2}}\sin(n\omega t - \theta_n),\qquad \theta_n = \tan^{-1}\frac{n\omega L}{R}$$

Square-wave current shape with RL: same exponential story as §2, but between $\pm V_s$. Steady-state peak (where the current flips sign at each switching edge's exponential):

$$I_p = \frac{V_s}{R}\tanh\frac{R}{4fL}\;\;\xrightarrow{\;L\text{ large}\;}\;\;\frac{V_s}{4fL}$$

($f = f_0$.) That is the same tanh as the DC-DC chopper ripple, because it is the same RL circuit driven by a square wave. Sequence in one period (slide 10 c): **D1 D2 → Q1 Q2 → D3 D4 → Q3 Q4**.

**Supply current** (slide 11), from the instantaneous power balance $v_s i_s = v_o i_o$ with fundamentals only:

$$i_s(t) = \frac{V_{o1}}{V_s}I_{o1}\cos\theta_1 - \frac{V_{o1}}{V_s}I_{o1}\cos(2\omega t - \theta_1)$$

A DC part plus a ripple at **twice** the output frequency: that is why single-phase inverters need a big DC-link capacitor.

### 3.1 RLC load (Assignment 6.3 = 4.3; both exams' Q4c)

Only the impedance changes:

$$Z_n = \sqrt{R^2 + \left(n\omega L - \frac{1}{n\omega C}\right)^2},\qquad \theta_n = \tan^{-1}\frac{n\omega L - 1/(n\omega C)}{R},\qquad i_o = \sum_{n\,odd}\frac{4V_s}{n\pi Z_n}\sin(n\omega t - \theta_n)$$

- $\theta_n < 0$ means the harmonic is **capacitive** (current leads). Usually only the fundamental can be capacitive; from the 3rd up the inductor wins.
- $I_o = \sqrt{\sum I_n^2}$ with $I_n = \frac{4V_s}{\sqrt2\,n\pi Z_n}$ (rms of harmonic n), $\;THD_i = \sqrt{I_o^2 - I_{o1}^2}/I_{o1}$.
- $P_0 = I_o^2R$, $P_{01} = I_{o1}^2R$, $I_s = P_0/V_s$.
- **Each transistor** conducts one half-cycle of the load current, so $I_{Q,rms} = I_o/\sqrt2$. Its **peak** current is the peak of $i_o$; Rashid approximates it by adding the harmonic peak amplitudes ($I_p \approx \sum I_{n,peak}$, an upper bound). The note gives both.
- **Conduction intervals** (part g–j). With a **lagging** load the current is still positive when the voltage flips to $-V_s$, so D3 + D4 conduct from the switching instant until the current crosses zero, then Q3 + Q4. With a **leading** load the current crosses zero *before* the voltage flips: Q1 + Q2 conduct from the start of the half-cycle to the zero crossing, then D1 + D2 carry the reversed current until the switching instant. The **effective load angle** is the angle between the voltage edge and the actual current zero crossing ($\omega t_d$), which differs from $\theta_1$ because the harmonics shift the zero crossing.

**Assignment 6.3 at 50 Hz** (R = 10 Ω, L = 31.5 mH, C = 112 µF, Vs = 220 V; Rashid's Ex. 6.3 is the same circuit at **60 Hz**):

| n | $Z_n$ [Ω] | $\theta_n$ | $I_{n,peak}$ [A] |
|---|---|---|---|
| 1 | 21.05 | −61.64° | 13.31 |
| 3 | 22.55 | +63.68° | 4.140 |
| 5 | 44.92 | +77.14° | 1.247 |
| 7 | 65.97 | +81.28° | 0.607 |
| 9 | 86.49 | +83.36° | 0.360 |

$$i_o = 13.31\sin(314.16t + 61.64°) + 4.14\sin(3\omega t - 63.68°) + 1.25\sin(5\omega t - 77.14°) + 0.61\sin(7\omega t - 81.28°) + \dots$$

$I_{o1}$ = **9.41 A**, $I_o$ = **9.91 A**, THD = **33.0 %**, $P_0$ = **982 W**, $P_{01}$ = **885 W**, $I_s$ = **4.46 A**, $I_{Q,rms}$ = **7.01 A**, $I_p$ ≈ **19.66 A** (sum of peaks to n = 9) / true waveform peak **17.10 A**. The fundamental **leads** (resonance is at 84.7 Hz, above 50 Hz, so the capacitor dominates). Current zero crossing at 5.836 ms: **transistors 5.84 ms, diodes 4.16 ms** per half-cycle, effective load angle **75.0° leading** (fundamental alone would say 61.6°, 3.42 ms).

> [!bug] Old deck slide 15 (Assignment 6.3 figure) is Rashid's 60 Hz plot
> The time axis ends at 16.667 ms, peak 21.14 A, $t_d$ = 2.639 ms: those are the book's 60 Hz numbers, not the assignment's 50 Hz. At 60 Hz my run gives $I_{o1}$ = 12.80 A, THD 18.7 %, $P_0$ = 1696 W, $I_s$ = 7.71 A, diode time 2.67 ms (book figure 2.639 ms; the small difference is the number of harmonics kept), which confirms the method.

---

## 4. Three-phase inverters (slides 12–20)

Three legs (Q1/Q4, Q3/Q6, Q5/Q2), each like a half-bridge, shifted 120°. Two classic gatings:

### 4.1 180° conduction (slides 13–18)

Each transistor conducts 180°, **three are on at any time**, six 60° modes, gating order 123, 234, 345, 456, 561, 612. In each mode the Y load becomes one resistor in series with two in parallel ($R_{eq} = 3R/2$), so the **phase** voltage is a six-step wave with levels $\pm V_s/3$ and $\pm 2V_s/3$, and the **line** voltage is a 120°-wide quasi-square wave of height $V_s$.

$$v_{ab} = \sum_{n=1,3,5,\dots}^{\infty}\frac{4V_s}{n\pi}\sin\frac{n\pi}{2}\sin\frac{n\pi}{3}\sin n\left(\omega t + \frac{\pi}{6}\right)$$

($v_{bc}$, $v_{ca}$: replace $+\pi/6$ by $-\pi/2$ and $-7\pi/6$.) The factor $\sin(n\pi/3)$ is zero for n = 3, 9, 15…: **no triplen harmonics in the line voltage**, so the LOH is the 5th.

$$V_L = \left[\frac{2}{2\pi}\int_0^{2\pi/3}V_s^2\,d(\omega t)\right]^{1/2} = \sqrt{\tfrac23}V_s = 0.8165\,V_s,\qquad V_{L1} = \frac{4V_s\sin 60°}{\sqrt2\,\pi} = 0.7797\,V_s$$

$$V_p = \frac{V_L}{\sqrt3} = \frac{\sqrt2\,V_s}{3} = 0.4714\,V_s\quad(\text{Y load})$$

Phase current for a Y-connected RL load, $Z_n = \sqrt{R^2 + (n\omega L)^2}$: with the time origin at the start of phase *a*'s six-step wave, $v_{aN} = \sum_{n = 1,5,7,11,\dots}\frac{2V_s}{n\pi}\sin n\omega t$, so

$$i_a = \sum_{n=1,5,7,11,\dots}\frac{2V_s}{n\pi Z_n}\sin(n\omega t - \theta_n),\qquad \theta_n = \tan^{-1}\frac{n\omega L}{R}$$

(slide 17 writes the same thing as $\frac{4V_s}{\sqrt3\,n\pi Z_n}\sin\frac{n\pi}{2}\sin\frac{n\pi}{3}$ with the line-voltage time origin; for n = 1 both give $2V_s/(\pi Z_1)$.)

DC supply current (slide 18): $I_s = 3\frac{V_{o1}}{V_s}I_o\cos\theta_1$ with $V_{o1}$ the fundamental **phase** voltage and $I_o$ the fundamental phase current; exact version $I_s = P_o/V_s$. Each transistor: $I_{Q,av} = I_s/3$, $I_{Q,rms} = I_L/\sqrt2$.

> [!bug] Slides 17–18
> - Slide 17 labels the third phase voltage $v_{bN}$ again; it is $v_{cN}$ (shift $-7\pi/6$).
> - Slide 18 says "$I_L = \sqrt3 I_o$ is the rms load line current, $I_o$ the rms phase current". That is the **delta** relation. For the **Y** load used everywhere else on these slides, line current = phase current.

**Assignment 6.4 = 4.4** (Y, R = 5 Ω, L = 23 mH, 50 Hz, Vs = 220 V):

| | Result |
|---|---|
| (a) $v_{ab}$ peaks | $\frac{4\cdot220}{n\pi}\sin\frac{n\pi}{3}$: 242.6 V (n=1), 48.5 V (5), 34.7 V (7) |
| (a) $i_a$ peaks | 15.94 A at −55.32° (n=1), 0.768 A at −82.12° (5), 0.394 A at −84.35° (7) |
| (b) $V_L$ / (c) $V_p$ | **179.63 V / 103.71 V** |
| (d) $V_{L1}$ / (e) $V_{p1}$ | **171.53 V / 99.03 V** |
| (f) THD / (g) DF | **31.08 % / 0.86 %** (n ≤ 1999) |
| (h) LOH | **5th**: $HF_5$ = 20.0 %, $DF_5$ = 0.80 % |
| (i) $P_o$ | $3I_L^2R$ with $I_L$ = 11.29 A → **1911 W** |
| (j) $I_{Q,av}$ / (k) $I_{Q,rms}$ | **2.90 A / 7.98 A** |

### 4.2 120° conduction (slides 19–20)

Each transistor conducts 120°, **only two are on at a time**, order 61, 12, 23, 34, 45, 56. One phase floats in each mode, so the phase voltage is $\pm V_s/2$ for 120° and 0 for 60°:

$$v_{an} = \sum_{n\,odd}\frac{2V_s}{n\pi}\sin\frac{n\pi}{2}\sin\frac{n\pi}{3}\sin n\left(\omega t + \frac{\pi}{6}\right),\qquad v_{ab} = \sum\frac{2\sqrt3\,V_s}{n\pi}\sin\frac{n\pi}{2}\sin\frac{n\pi}{3}\sin\left[n\left(\omega t + \frac{\pi}{6}\right) + \frac{\pi}{6}\right]$$

Phase rms $= V_s/\sqrt6 = 0.408V_s$, line rms $0.707V_s$, line fundamental rms $0.675V_s$: **less output than 180°** for the same $V_s$. The upside: there is a 60° gap between one transistor turning off and its leg partner turning on, so no shoot-through risk. The deck prefers 180° ("better utilisation of the switches", slide 13).

---

## 5. Voltage control of single-phase inverters (slides 21–25)

Why control at all: (1) the DC input varies, (2) the output must be regulated, (3) motor drives want constant **V/f**. Five methods on slide 21.

### 5.1 Single-pulse modulation

One pulse of width δ (in radians) centred in each half-cycle (made by comparing a rectangular reference with a triangular carrier, or by **phase-displacement control**: two legs shifted by δ, method 5):

$$V_o = V_s\sqrt{\frac{\delta}{\pi}},\qquad v_o = \sum_{n\,odd}\frac{4V_s}{n\pi}\sin\frac{n\delta}{2}\sin n\omega t$$

δ = π gives the square wave; **δ = 120° kills the 3rd harmonic** ($\sin(3\cdot60°) = 0$). Downside: at small δ the harmonics are huge relative to the fundamental.

### 5.2 Multiple-pulse (uniform) PWM (slides 22–23)

Compare a rectangular reference (amplitude $A_r$) with a triangular carrier (amplitude $A_c$, frequency $f_c$). Gives p equal pulses per half-cycle:

$$p = \frac{f_c}{2f_o} = \frac{m_f}{2},\qquad m_f = \frac{f_c}{f_o}\;(\text{frequency modulation ratio}),\qquad \delta = M\frac{\pi}{p},\; M = \frac{A_r}{A_c}$$

$$V_o = V_s\sqrt{\frac{p\delta}{\pi}},\qquad B_n = \sum_{m=1}^{2p}\frac{4V_s}{n\pi}\sin\frac{n\delta}{2}\left[\sin n\left(\alpha_m + \frac{\delta}{2}\right)\right],\qquad v_o = \sum_{n\,odd}B_n\sin n\omega t$$

$\alpha_m$ = angle where pulse m starts (the deck sums over all 2p pulses of the period with the sign handled by the integral; summing the p pulses of the positive half-cycle with $4V_s/(n\pi)$ gives the same $B_n$). Harmonics move up to around $2p$, where a filter or the load inductance handles them more easily.

**Assignment 6.6 = 4.6** (p = 5, M = 0.6, Vs = 100 V, 50 Hz): δ = 21.6°, pulses centred at 18°, 54°, 90°, 126°, 162° (start angles 7.2°, 43.2°, 79.2°, 115.2°, 151.2°), $V_o$ = **77.46 V**; $B_1$ = 77.21 V (rms 54.59 V), $B_3$ = 28.11, $B_5$ = 20.60, $B_7$ = 21.78, $B_9$ = 45.42, $B_{11}$ = −32.82, $B_{13}$ = −7.72 V: the big harmonics sit at 9 and 11, either side of $2p = 10$.

### 5.3 Sinusoidal PWM (slide 24)

Reference = sine $v_r = V_r\sin\omega t$, so each pulse is as wide as the sine is high at the pulse centre. With $\delta_m$ = width of pulse m:

$$M = \frac{A_r}{A_c},\qquad V_o = V_s\left(\sum_{m=1}^{2p}\frac{\delta_m}{\pi}\right)^{1/2},\qquad B_n = \sum_{m=1}^{2p}\frac{4V_s}{n\pi}\sin\frac{n\delta_m}{2}\left[\sin n\left(\alpha_m + \frac{\delta_m}{2}\right)\right]$$

What to remember (Rashid §6.7.3):
- **Linear range** $0 \le M \le 1$: the fundamental amplitude is proportional to M ($\hat V_{o1} = M V_s$ for the full bridge, $M V_s/2$ per leg).
- The lowest harmonics move to **around $m_f$** (sidebands $m_f \pm 2$, $2m_f \pm 1$…); choose $m_f$ odd (and a multiple of 3 for three-phase) so the harmonics stay odd and balanced.
- **Overmodulation** $M > 1$: pulses merge, the fundamental grows **non-linearly** towards the square-wave value $4V_s/\pi$, and low harmonics come back (slide 25's curve, $V_{m1}/V_s$ saturates at $4/\pi$ around M ≈ 3).

### 5.4 Modified SPWM (slide 25)

The carrier is applied only in the **first and last 60°** of each half-cycle; in the middle 60° the switch stays on (the sine is near its top anyway). Result: higher fundamental, fewer switchings (lower losses), better harmonic content.

### 5.5 Three-phase voltage control (slides 26–28)

Sinusoidal PWM with three references 120° apart and a common carrier, third-harmonic PWM, 60° PWM, and **space-vector modulation** (§7). Third-harmonic PWM adds a 3rd-harmonic to each reference; it cancels in the line voltages but flattens the references, so M can go to 1.15 before overmodulation: the same 15.5 % gain as SVPWM.

### 5.6 Current-source and variable DC-link inverters (slides 29–30)

- **CSI:** the DC side is a large inductor (constant current $I_L$); the switches steer that current into the load. The load current is quasi-square, $i_o = \sum\frac{4I_L}{n\pi}\sin\frac{n\delta}{2}\sin n\omega t$, and the load voltage is set by the load. Inherent short-circuit protection; switches need reverse-blocking capability.
- **Variable DC-link:** the output is a plain six-step wave and the amplitude is set by a DC-DC stage in front (no PWM losses in the inverter, but slow response).

---

## 6. Harmonic elimination with notches (Assignment 6.5 = 4.5)

Put symmetric notches in the square wave at angles $\alpha_1 < \alpha_2$ in each quarter-cycle. With two notches per quarter the full-bridge output is

$$B_n = \frac{4V_s}{n\pi}\left(1 - 2\cos n\alpha_1 + 2\cos n\alpha_2\right)$$

Choose the angles so $B_3 = B_5 = 0$: two equations, two unknowns. Solving numerically: **α1 = 23.64°, α2 = 33.33°** (Rashid prints 23.62° and 33.3°; the difference is his rounding).

With the A6.3 load (R = 10 Ω, L = 31.5 mH, C = 112 µF, Vs = 220 V, 50 Hz):

| n | $B_n$ [V] | $Z_n$ [Ω] | $\theta_n$ | $I_{n,peak}$ [A] |
|---|---|---|---|---|
| 1 | 235.0 | 21.05 | −61.64° | 11.16 |
| 3, 5 | 0 | | | 0 |
| 7 | 69.67 | 65.97 | 81.28° | 1.056 |
| 9 | 114.5 | 86.49 | 83.36° | 1.324 |
| 11 | 84.82 | 106.7 | 84.62° | 0.795 |
| 13 | 7.80 | 126.9 | 85.48° | 0.061 |

$$i_o(t) = 11.16\sin(\omega t + 61.64°) + 1.06\sin(7\omega t - 81.28°) + 1.32\sin(9\omega t - 83.36°) + 0.80\sin(11\omega t - 84.62°) + \dots$$

Price of the notches: the fundamental drops from $4V_s/\pi = 280$ V to 235 V, and the 7th–11th grow.

**(b) Output C filter** for the 7th and up: a capacitor $C_e$ across the load must offer the harmonics a much lower impedance than the load does. Rule used here (Rashid's style of answer, **an assumption**: the assignment does not say how much "eliminate" means): make $X_{Ce}$ at the 7th **one tenth** of $|Z_7|$:

$$\frac{1}{7\omega C_e} = \frac{|Z_7|}{10} = 6.60\;\Omega\;\Rightarrow\; C_e = 68.9\;\mu F$$

Higher harmonics are bypassed even better since $X_{Ce}$ falls and $|Z_n|$ rises with n.

---

## 7. Space-vector PWM (SVPWM.pdf)

### 7.1 Why vectors

Three balanced sinusoids 120° apart add up to **one vector of constant length rotating at ω** (slides 2–7 show this for the magnetic field of a machine: $\mathbf B_{net} = 1.5B_M$, rotating; swapping two phases reverses the rotation). SVPWM treats the whole three-phase inverter as **one unit** that produces such a rotating vector, instead of three independent legs.

**Clarke (abc → αβ) transformation** (slide 13; the αβ frame does not rotate):

$$\begin{bmatrix}u_\alpha\\u_\beta\\u_0\end{bmatrix} = \begin{bmatrix}\frac23 & -\frac13 & -\frac13\\ 0 & \frac{1}{\sqrt3} & -\frac{1}{\sqrt3}\\ \frac13&\frac13&\frac13\end{bmatrix}\begin{bmatrix}u_a\\u_b\\u_c\end{bmatrix},\qquad \mathbf u(t) = \frac23\left[u_a + u_b e^{j2\pi/3} + u_c e^{-j2\pi/3}\right] = u_\alpha + ju_\beta$$

For $u_a = V_m\cos\omega t$, $u_b = V_m\cos(\omega t - 2\pi/3)$, $u_c = V_m\cos(\omega t + 2\pi/3)$ this gives $\mathbf u = V_m e^{j\omega t}$: a vector of length $V_m$ (the **peak phase voltage**) rotating at ω. (The dq transform of slides 9–12 just rotates αβ by θ = ωt so the vector stands still: used for control.)

### 7.2 The eight switching states (slides 14–17)

Each leg is either up (1: top switch on) or down (0). Three legs → $2^3 = 8$ states $[a\,b\,c]$:

| Vector | abc | $v_{an}$ | $v_{bn}$ | $v_{cn}$ (× $V_s$) | Position |
|---|---|---|---|---|---|
| $V_0$ | 000 | 0 | 0 | 0 | origin (zero vector) |
| $V_1$ | 100 | 2/3 | −1/3 | −1/3 | 0° |
| $V_2$ | 110 | 1/3 | 1/3 | −2/3 | 60° |
| $V_3$ | 010 | −1/3 | 2/3 | −1/3 | 120° |
| $V_4$ | 011 | −2/3 | 1/3 | 1/3 | 180° |
| $V_5$ | 001 | −1/3 | −1/3 | 2/3 | 240° |
| $V_6$ | 101 | 1/3 | −2/3 | 1/3 | 300° |
| $V_7$ | 111 | 0 | 0 | 0 | origin (zero vector) |

$$\mathbf V_n = \frac23V_s e^{j(n-1)\pi/3},\quad n = 1\dots6$$

($V_s$ = DC-link voltage, called $V_D$ on slide 18.) The six **active** vectors are the corners of a hexagon of radius $\frac23V_s$; the hexagon is cut into six 60° **sectors**. $V_0$ and $V_7$ are the **zero vectors**: they put no voltage on the load and only fill up time.

> [!note] Two angle conventions in the decks
> Rashid's Table 6.2 (slide 14 of `Inverters.pdf`, repeated on SVPWM slide 14) lists $V_1 = 1 + j0.577 = \frac{2}{\sqrt3}\angle30°$ etc. That vector is built from the **line** voltages (normalised to $V_s$), which lead the phase voltages by 30°. SVPWM slides 15–19 use the **phase-voltage** vectors above ($V_1$ at 0°). Same idea, rotated by 30° and scaled by $\sqrt3$; use the phase-voltage version for dwell times.

### 7.3 Dwell times (slide 18)

In each switching period $T_s$ the inverter cannot sit on the reference $\mathbf V_R$ (length $V_R$, angle θ inside the sector), so it **averages** the two neighbouring active vectors and a zero vector (volt-second balance):

$$\mathbf V_R T_s = \mathbf V_1 T_1 + \mathbf V_2 T_2 + \mathbf V_0 T_0,\qquad T_s = T_1 + T_2 + T_0$$

The law of sines on the triangle O-A-C (slide 18) gives

$$T_1 = \sin\left(\frac\pi3 - \theta\right)\frac{V_R}{V_1}\frac{2}{\sqrt3}T_s = \sqrt3\,\frac{V_R}{V_s}\,T_s\sin\left(\frac\pi3 - \theta\right) = M\,T_s\sin(60° - \theta)$$

$$T_2 = \sqrt3\,\frac{V_R}{V_s}\,T_s\sin\theta = M\,T_s\sin\theta,\qquad T_0 = T_s - T_1 - T_2,\qquad M = \frac{\sqrt3\,V_R}{V_s}$$

- θ = angle of $\mathbf V_R$ measured from the **first** vector of the sector ($0 \le \theta < 60°$).
- $T_1$ = time on the first vector of the sector ($V_1$ = 100 in sector 1), $T_2$ = time on the second ($V_2$ = 110).
- M = modulation index (slide 16's block diagram: $\sqrt3$, then ÷ $V_s$).
- $T_0$ is split equally: $T_{0}/2$ on 000 and $T_0/2$ on 111.

**Linear limit:** $T_0 \ge 0$ for every θ requires M ≤ 1, i.e. the reference circle must fit inside the hexagon (inscribed radius $\frac23V_s\cos30° = V_s/\sqrt3$):

$$V_{R,max} = \frac{V_s}{\sqrt3} = 0.577V_s\;\text{(peak phase)}\quad\text{vs. SPWM } \frac{V_s}{2} = 0.5V_s\;\Rightarrow\;\frac{2}{\sqrt3} = 1.155\;(+15.5\,\%)$$

**Switching order** (slide 19): the usual symmetric sequence in sector 1 is $000 \to 100 \to 110 \to 111 \to 110 \to 100 \to 000$, so **only one leg switches at each step** (fewest switchings, lowest losses). Odd sectors run 0-1-2-7, even sectors 0-2-1-7, so the order always moves one bit at a time.

> [!bug] Slide 19 swaps the vectors of $T_1$ and $T_2$ (and slide 18 the zero-vector names)
> Slide 19: "111 for $T_{01}$, 110 for $T_1$, 100 for $T_2$, 000 for $T_{07}$". With slide 18's own formulas, $T_1$ (the one with $\sin(60° - \theta)$) belongs to $V_1$ = **100** and $T_2$ to $V_2$ = **110**. The names $T_{01}$/$T_{07}$ are also used for 111/000 the wrong way round on slide 19 ($T_{07}$ is the time on $V_7$ = 111). Slide 18 also writes $\mathbf V_0T_{01} + \mathbf V_0T_{07}$ where the second should be $\mathbf V_7$ (harmless, both are zero).

**Worked example** (own numbers): $V_s$ = 300 V, $V_R$ = 100 V peak phase, θ = 20° in sector 1, $T_s$ = 100 µs → M = $\sqrt3\cdot100/300$ = 0.577, $T_1$ = 0.577 · 100 · sin 40° = **37.1 µs** (on 100), $T_2$ = 0.577 · 100 · sin 20° = **19.7 µs** (on 110), $T_0$ = **43.1 µs** (21.6 µs each on 000 and 111).

```mermaid
flowchart LR
    A["v_a*, v_b*, v_c*"] --> B["abc to alpha-beta"]
    B --> C["V_R = sqrt(alpha^2 + beta^2)<br/>theta = atan(beta/alpha)"]
    C --> D["Sector 1..6<br/>angle inside sector"]
    C --> E["M = sqrt3 V_R / V_s"]
    D --> F["Dwell times T1, T2, T0"]
    E --> F
    F --> G["Switching sequence<br/>gates g1..g6"]
```

(Slide 16's block diagram.) Slides 20–22 show the course's Simulink model of two parallel SVPWM inverters with dq current and voltage loops (`inverter_SVM4.mdl`): context, not formulas.

---

## 8. Multilevel inverters (slides 31–57)

**Why:** a two-level inverter only gives 0 or $\pm V_{dc}$, so good waveforms need fast PWM, which costs switching losses and device voltage rating at high power. More levels = a staircase that is already close to a sine, each device only blocks part of $V_{dc}$, devices can switch at the fundamental frequency, and filters shrink.

**General** (slides 33–35): an m-level inverter needs **(m − 1) capacitors**, each at

$$E_m = \frac{V_{dc}}{m-1},\qquad v_{ao} = \sum_{n=1}^{m}E_nSF_n,\qquad v_{ao(peak)} = (m-1)E_m = V_{dc}$$

($SF_n$ = switching function, 0 or 1; "level" = number of nodes the output can be connected to.) Three families: **diode-clamped, flying-capacitor, cascaded**.

### 8.1 Diode-clamped (neutral-point-clamped) (slides 36–41)

Per leg, m levels need **(m − 1) capacitors, 2(m − 1) switches and (m − 1)(m − 2) clamping diodes**. For m = 5: 4 capacitors at $V_{dc}/4$, 8 switches ($S_{a1}$–$S_{a4}$, $S'_{a1}$–$S'_{a4}$), 12 clamping-diode units (drawn as 6 series strings in the figure). Each switch only blocks $V_{dc}/4$.

**Switching table (Rashid Table 8.1, slide 38)**, levels measured from the bottom rail $V_1 = 0$:

| Output $v_{ao}$ | $S_{a1}$ | $S_{a2}$ | $S_{a3}$ | $S_{a4}$ | $S'_{a1}$ | $S'_{a2}$ | $S'_{a3}$ | $S'_{a4}$ |
|---|---|---|---|---|---|---|---|---|
| $V_5 = V_{dc}$ | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| $V_4 = 3V_{dc}/4$ | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 |
| $V_3 = V_{dc}/2$ | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 |
| $V_2 = V_{dc}/4$ | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| $V_1 = 0$ | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |

Rules: **always four switches on** (m − 1 neighbours), and $(S_{ak}, S'_{ak})$ are **complementary pairs** (one on, the other off). Each switch turns on and off **once per cycle**.

**Gating sequence over one cycle** (what 2022 Q6b wants). Take the middle node $V_3$ as the AC zero, so the leg swings $\pm V_{dc}/2$ in a staircase with switching angles $\alpha_1 < \alpha_2$ in each quarter:

| ωt interval | Level | On |
|---|---|---|
| 0 → α1 | $V_3$ (0) | $S_{a3}, S_{a4}, S'_{a1}, S'_{a2}$ |
| α1 → α2 | $V_4$ (+$V_{dc}/4$) | $S_{a2}, S_{a3}, S_{a4}, S'_{a1}$ |
| α2 → π − α2 | $V_5$ (+$V_{dc}/2$) | $S_{a1}$–$S_{a4}$ |
| π − α2 → π − α1 | $V_4$ | $S_{a2}, S_{a3}, S_{a4}, S'_{a1}$ |
| π − α1 → π + α1 | $V_3$ (0) | $S_{a3}, S_{a4}, S'_{a1}, S'_{a2}$ |
| π + α1 → π + α2 | $V_2$ (−$V_{dc}/4$) | $S_{a4}, S'_{a1}, S'_{a2}, S'_{a3}$ |
| π + α2 → 2π − α2 | $V_1$ (−$V_{dc}/2$) | $S'_{a1}$–$S'_{a4}$ |
| 2π − α2 → 2π − α1 | $V_2$ | $S_{a4}, S'_{a1}, S'_{a2}, S'_{a3}$ |
| 2π − α1 → 2π | $V_3$ (0) | $S_{a3}, S_{a4}, S'_{a1}, S'_{a2}$ |

So, as gate signals: **$S_{a1}$ on from α2 to π − α2; $S_{a2}$ on from α1 to π − α1; $S_{a3}$ on except from π + α1 to 2π − α1; $S_{a4}$ on except from π + α2 to 2π − α2**; each $S'_{ak}$ is the inverse of $S_{ak}$. (Choosing the angles, e.g. $\alpha_k = \sin^{-1}\frac{k - 0.5}{2}$ = 14.5°, 48.6°, or by harmonic elimination as in §8.3.)

**Phase vs line:** an m-level phase-leg voltage gives a **(2m − 1)-level line voltage** (slide 39: two 5-level legs → 9-level $v_{ab}$).

**Features** (slides 40–41): clamping diodes see different reverse voltages, $V_D = \frac{m - 1 - k}{m - 1}V_{dc}$ for k = 1 … m − 2 (two diodes per value), unequal switch duty (inner switches conduct longer), **capacitor voltage unbalance** when real power flows. Pros: few filters needed at high m, high efficiency (fundamental-frequency switching), simple control. Cons: the number of clamping diodes explodes with m, real-power flow of individual converters is hard to control.

### 8.2 Flying-capacitor (slides 42–50)

Clamping diodes are replaced by capacitors that "fly" between switch pairs. Levels can be made by **several switch combinations** (redundancy): for 5 levels, $V_{dc}$ and 0 have one combination each, $3V_{dc}/4$ and $V_{dc}/4$ four each, $V_{dc}/2$ six (e.g. $3V_{dc}/4$ = $V_{dc} - V_{dc}/4$ with $S_{a1}S_{a2}S_{a3}S'_{a4}$, or $3V_{dc}/4$ directly with $S_{a2}S_{a3}S_{a4}S'_{a1}$, …). The redundancy is what lets the controller keep the capacitors balanced. Pros: ride-through from the stored energy, real **and** reactive power control, low harmonics. Cons: very many large capacitors, complicated control, higher switching frequency and losses for real power.

### 8.3 Cascaded H-bridge (slides 51–55)

Separate DC sources (SDCS: batteries, PV, fuel cells), each feeding its **own H-bridge**; the bridges' AC outputs are in series:

$$v_{an} = v_{a1} + v_{a2} + \dots + v_{as}$$

Each bridge gives **+V_dc, 0 or −V_dc** (Q1+Q2 → +, Q3+Q4 → −, Q1+Q3 or Q4+Q2 → 0). With **s bridges** the phase voltage has

$$m = 2s + 1\;\text{levels}\quad\Rightarrow\quad \textbf{5-level} = 2\text{ bridges},\quad \textbf{7-level} = 3\text{ bridges},\quad\text{9-level} = 4\text{ (slide 51)}$$

Bridge k outputs a quasi-square pulse $+V_{dc}$ from $\alpha_k$ to $\pi - \alpha_k$ and $-V_{dc}$ from $\pi + \alpha_k$ to $2\pi - \alpha_k$ (slide 53's $P_i$). Stacking pulses with $\alpha_1 < \alpha_2 < \dots < \alpha_s$ builds the staircase. Fourier series (quarter-wave symmetric):

$$v_{an} = \sum_{n\,odd}\frac{4V_{dc}}{n\pi}\left[\cos n\alpha_1 + \cos n\alpha_2 + \dots + \cos n\alpha_s\right]\sin n\omega t$$

The maximum fundamental (all $\alpha_k = 0$) is $s\cdot4V_{dc}/\pi$. The s angles are free: one sets the fundamental, the other s − 1 can **eliminate** s − 1 harmonics. Slide 53: each device conducts 180° regardless of the pulse width (the zero state alternates between the top pair and the bottom pair), so all devices see equal current stress.

| Example | Angles | $B_1$ | THD (n ≤ 19999) |
|---|---|---|---|
| 5-level, 2 bridges, $\alpha_k = \sin^{-1}\frac{k-0.5}{s}$ | 14.48°, 48.59° | 2.075 $V_{dc}$ | 17.6 % |
| 7-level, 3 bridges, same rule | 9.59°, 30.00°, 56.44° | 3.062 $V_{dc}$ | 12.2 % |
| **A6.7**: 11-level, 5 bridges, $B_1$ = 80 % of max, no 5th/7th/11th/13th | **6.57°, 18.94°, 27.18°, 45.14°, 62.24°** | 5.093 $V_{dc}$ | 7.93 %, DF 0.077 % |

The A6.7 angles match Rashid's printed answer. ("m = 6 including the 0 level" there means six levels in the positive half, 0 … 5 $V_{dc}$, i.e. five bridges and 11 levels in total.) The 3rd harmonic is not eliminated in A6.7 on purpose: in a three-phase Y system it cancels in the line voltages.

**Features** (slide 55): fewest components for a given number of levels, modular layout (identical cells), soft switching possible; **needs separate DC sources** for real power, which limits it to PV/battery/fuel-cell systems or STATCOMs (reactive power only, where the DC sides can be capacitors: slides 56–57, static VAR generator).

### 8.4 Comparison

| | Diode-clamped | Flying-capacitor | Cascaded |
|---|---|---|---|
| Extra parts per leg | (m−1)(m−2) diodes | many capacitors | s separate DC sources |
| Balancing | capacitor drift with real power | redundant states balance it | each source independent |
| Real-power control | difficult | yes | needs SDCS |
| Modularity | low | low | high |

---

## On the exam

Both sample exams spend ~one full question on this topic.

| Exam question | Section | Model answer outline |
|---|---|---|
| **2023 Q3c** — 7-level from cascaded inverters, plot $v_o$ | §8.3 | three H-bridges with equal $V_{dc}$ in series; each gives $+V_{dc}$/0/$-V_{dc}$; switch bridge k on at $\alpha_k$, off at $\pi-\alpha_k$ (negative pulse $\pi+\alpha_k$ … $2\pi-\alpha_k$); sum = staircase 0, ±1, ±2, ±3 $V_{dc}$ (7 levels); sketch the three pulses under the staircase; Fourier series with $\cos n\alpha_k$; angles e.g. 9.6°/30°/56.4° or chosen to cancel 5th and 7th |
| **2022 Q6a** — 5-level cascaded | §8.3 | same with **two** bridges: levels 0, ±$V_{dc}$, ±$2V_{dc}$ |
| **2022 Q6b** — gating for the 5-level diode-clamped leg in the figure | §8.1 | the switching table + the gating-interval table/timing (each $S_{ak}$ one pulse per cycle, $S'_{ak}$ complementary, always 4 on) |
| **2023 Q4a / 2022 Q4a** — current with Q1&Q2 / Q3&Q4 at 50 Hz, 50 % | §3, §2 | the figure is a **full bridge** (the capacitors only mark the midpoint): $v_o = \pm V_s$ square wave. R load: square current in phase. RL load: exponential rise/fall with τ = L/R, peak $\frac{V_s}{R}\tanh\frac{R}{4fL}$, diodes D3D4 (D1D2) conduct right after each edge until the current reverses, then Q3Q4 (Q1Q2); very inductive → triangle, peak $V_s/(4fL)$. Mention dead time / no Q1+Q4 shoot-through |
| **2023 Q4b / 2022 Q4b** — techniques to improve power quality | §5, §6, §7, §8 | single-pulse, multiple-pulse, **sinusoidal PWM** (M, $m_f$, harmonics pushed to $m_f$), modified SPWM, harmonic elimination by notches, output LC/C filters, multilevel; pick three and say what each does to the spectrum |
| **2023 Q4c** — full bridge, RLC | §3.1 | numbers below |
| **2022 Q4c** — R = 5 Ω, Vs = 48 V | §2, §3 | numbers below (two readings) |

### 2023 Q4c (R = 10 Ω, L = 50 mH, C = 200 µF, f0 = 50 Hz, Vs = 230 V, full bridge)

Notice first: $\omega L$ = 15.71 Ω and $1/(\omega C)$ = 15.92 Ω almost cancel (series resonance at 50.3 Hz), so the fundamental sees almost only R. Harmonics see the inductor.

| n | $Z_n$ [Ω] | $\theta_n$ | $I_{n,peak}$ [A] |
|---|---|---|---|
| 1 | 10.00 | −1.19° | 29.28 |
| 3 | 43.00 | +76.55° | 2.270 |
| 5 | 76.02 | +82.44° | 0.771 |
| 7 | 108.1 | +84.69° | 0.387 |
| 9 | 140.0 | +85.90° | 0.233 |

- (i) $i_o(t) = 29.28\sin(314.16t + 1.19°) + 2.27\sin(3\omega t - 76.55°) + 0.771\sin(5\omega t - 82.44°) + 0.387\sin(7\omega t - 84.69°) + 0.233\sin(9\omega t - 85.90°) + \dots$ A
- (ii) $I_{o1}$ = 29.28/√2 = **20.70 A**
- (iii) $I_o$ = 20.78 A, THD = **8.37 %**
- (iv) $P_0$ = $I_o^2R$ = **4316 W**, $P_{01}$ = **4286 W**
- (v) $I_s = P_0/V_s$ = **18.77 A**
- (vi) $I_{Q,rms} = I_o/\sqrt2$ = **14.69 A**; peak ≈ **32.9 A** (Rashid-style sum of peaks to n = 9) or **29.3 A** (true peak of the waveform)
- Extra (if asked like A6.3 g–j): current zero crossing 0.27 ms **after** each voltage edge (lagging by 4.9° effective, although the fundamental alone leads by 1.2°: the strongly lagging 3rd harmonic shifts the zero crossing), so transistors 9.73 ms, diodes 0.27 ms per half-cycle.

### 2022 Q4c (R = 5 Ω, Vs = 48 V, square wave)

> [!warning] Assumption to write on the paper
> The text is Assignment 6.1 (half-bridge) with R changed, but the figure is the full bridge with Q1&Q2 / Q3&Q4 driven as pairs, which gives $\pm V_s$. **Main answer: full bridge.** Give the half-bridge numbers as the alternative if you think the examiner copied A6.1. (A second reading of "complementary gate signals to Q1&Q2" as Q1 complementary to Q2 makes no sense for this figure: Q1 and Q2 are not in the same leg.)

| Part | Full bridge (assumed) | Half-bridge (alternative) |
|---|---|---|
| (1) $V_{o1}$ | 0.9 · 48 = **43.22 V** | 0.45 · 48 = 21.61 V |
| (2) $P_o$ | $48^2/5$ = **460.8 W** (fundamental only 373.5 W) | $24^2/5$ = 115.2 W (93.4 W) |
| (3) transistor average / peak | **4.8 A / 9.6 A** | 2.4 A / 4.8 A |
| (4) $V_{BR}$ | **48 V** | 48 V |
| (5) $I_s$ | **9.6 A** | 2.4 A |
| (6) THD | **48.34 %** | 48.34 % |
| (7) DF | **3.80 %** | 3.80 % |
| (8) LOH, $HF_3$ ($DF_3$) | **3rd, 33.33 % (3.70 %)** | same |

> [!tip] Exam habits for this topic
> - Write the Fourier series first, then fill in numbers: the examiner awards the method.
> - Always say which harmonics exist (odd only; no triplen in three-phase line voltages) and which one is the LOH.
> - For RLC loads compute $\omega L$ and $1/(\omega C)$ separately before $Z_n$: a near-resonance (2023) changes the whole picture.
> - $P_0 = I_o^2R$ with the **total** rms current; $I_s = P_0/V_s$. Don't use $V_oI_o\cos\theta_1$ with harmonics present.
> - The MATLAB toolkit template for inverters (`5. Semester/Power Electronics/Exam/toolkit/`) does the harmonic sums; check the truncation (n ≤ 99 is plenty for current THD, the voltage THD needs the closed form).
