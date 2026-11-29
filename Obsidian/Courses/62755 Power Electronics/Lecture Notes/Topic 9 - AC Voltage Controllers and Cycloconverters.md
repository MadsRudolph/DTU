---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
topic: "AC-AC converters: AC voltage controllers (on-off and phase-angle control, single-phase full-wave with R and RL loads, three-phase full-wave star and delta), cycloconverters, PWM AC controllers, matrix converter"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, ac-voltage-controller, TRIAC, cycloconverter]
---

# Topic 9 — AC Voltage Controllers and Cycloconverters

> [!info] Sources
> The **AC-AC converters** part at the end of the old Lecture 7 deck, `Slides/Lecture 7 Thyristors andThyristorized Converters.pdf`, slides 67–90 (Spring 2024). The new Lecture 7 decks on Learn and Revision Part 6 stop at the controlled rectifiers, and there is no separate week-12 deck. The plan lists *Week 12: AC voltage controllers*, so this is the material for it. The equations come from the slide pictures, and every number below was computed in Python.

> [!warning] Exam weight: low, but not zero
> Neither sample exam asks about AC voltage controllers, and no revision deck covers them. The deck does carry an **Assignment 7.9** (worked in §3 below), and the TRIAC already shows up in 2022 Q5c. Learn §1–3 (the single-phase controller with an R load is one formula family) and skim the rest.

## The one idea

Put **two thyristors back to back** (or one TRIAC) between the AC supply and the load. Firing them later in each half-cycle cuts away the start of every half-sine, so the **rms voltage** on the load drops. The frequency stays the same. It works like the controlled rectifier of [[Topic 7 - Thyristors and Controlled Rectifiers]], but both half-cycles reach the load with their own sign: nothing is rectified.

```mermaid
flowchart LR
    AC[AC supply<br/>V_s, f] --> SW[T1 ∥ T2 anti-parallel<br/>or one TRIAC]
    SW --> LOAD[Load<br/>lamp, heater, fan motor]
    G[Firing at α and π+α] -.-> SW
```

## 1. Two kinds of control (slides 69–70)

- **On–off (integral-cycle) control:** connect the load for *n* whole cycles, disconnect it for *m* cycles. Used for heaters with a long thermal time constant. With k = n/(n + m):

$$V_o = V_s\sqrt{k},\qquad PF = \sqrt{k}$$

  Example: n = 25, m = 75 → k = 0.25, V_o = 0.5·V_s (115 V from 230 V), PF = 0.5.
- **Phase-angle control:** the thyristors conduct for part of *every* half-cycle, from the delay angle α to the end of the half-cycle (R load) or to the extinction angle β (RL load).

**Types (slide 70):** single-phase or three-phase, each **half-wave (unidirectional:** one thyristor + one diode, which gives a DC component, so avoid it) or **full-wave (bidirectional)**. The ones covered are the single-phase full-wave, the three-phase full-wave (star), the three-phase delta-connected, transformer tap changers, cycloconverters, PWM AC controllers and the matrix converter.

**Performance parameters (slides 72–73):** the same list as for the rectifiers, applied to the input current (P_i, I_s, PF_i, THD_i, CF, HF, FF, TUF, RF) and to the output voltage (P_o, I_o, f_o, THD_v, CF_v, HF_v, FF_v, RF_v).

## 2. Single-phase full-wave controller, R load (slides 74–76)

T1 is fired at α in the positive half-cycle and T2 at π + α in the negative one, so the pulses are 180° apart. Each conducts until its current reaches zero at π (2π), which for an R load is where the voltage crosses zero.

$$V_o = \left[\frac{2}{2\pi}\int_\alpha^\pi 2V_s^2\sin^2\omega t\,d(\omega t)\right]^{1/2} = V_s\left[\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)\right]^{1/2}$$

- V_s = rms supply voltage; α = delay angle (rad). V_o goes from V_s (α = 0) to 0 (α = π).
- $$I_o = \frac{V_o}{R},\qquad PF = \frac{P_o}{V_sI_s} = \frac{I_o^2R}{V_sI_o} = \frac{V_o}{V_s}$$ The supply current is the load current, so the input PF is simply V_o/V_s.
- **Per thyristor** (each conducts one half-cycle in every period):

$$I_A = \frac{\sqrt2V_s}{2\pi R}(1 + \cos\alpha),\qquad I_R = \frac{\sqrt2V_s}{2R}\left[\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)\right]^{1/2} = \frac{I_o}{\sqrt2}$$

**Variant on slide 76:** T1 + D1 conduct in the positive half and T2 + D2 in the negative half. The two thyristors then share a cathode, so a single isolation circuit is enough for both gate signals, but you pay with two extra power diodes.

## 3. Assignment 7.9 (slide 77)

> Single-phase full-wave controller, R = 10 Ω, V_s = 120 V rms, 50 Hz, α₁ = α₂ = π/2. Find (a) V_o, (b) the input PF, (c) I_A, (d) I_R.

| | Formula | Result |
|---|---|---|
| (a) | V_s·√((π − π/2 + 0)/π) = 120·√0.5 | **V_o = 84.85 V** |
| (b) | V_o/V_s | **PF = 0.7071** (lagging, even though the load is a pure R: the current is shifted towards the end of each half) |
| (c) | √2·120/(2π·10)·(1 + 0) | **I_A = 2.70 A** |
| (d) | √2·120/(2·10)·√0.5 | **I_R = 6.00 A** (I_o = 8.49 A = √2·I_R) |

This matches Rashid's Example 11.2 (60 Hz there; the frequency doesn't enter with an R load). With 230 V and α = 60°: V_o = 206.3 V, I_o = 20.63 A, PF = 0.897, I_A = 7.77 A, I_R = 14.59 A.

## 4. Single-phase full-wave controller, RL load (slides 78–81)

With an inductance the current lags the voltage, so T1 keeps conducting *past* π, until the current dies out at the **extinction angle β**. While T1 is on, the load sees the full supply voltage:

$$L\frac{di_1}{dt} + Ri_1 = \sqrt2V_s\sin\omega t,\qquad Z = \sqrt{R^2 + (\omega L)^2},\quad \theta = \tan^{-1}\frac{\omega L}{R}$$

$$i_1 = \frac{\sqrt2V_s}{Z}\left[\sin(\omega t - \theta) - \sin(\alpha - \theta)\,e^{\frac{R}{L}\left(\frac\alpha\omega - t\right)}\right],\qquad \alpha \le \omega t \le \beta$$

β comes from i₁(β) = 0, which has no closed form (solve it numerically, as in T03 C of the toolkit):

$$\sin(\beta - \theta) = \sin(\alpha - \theta)\,e^{\frac{R}{\omega L}(\alpha - \beta)},\qquad \delta = \beta - \alpha\ \text{(conduction angle)}$$

$$V_o = V_s\left[\frac1\pi\left(\beta - \alpha + \frac{\sin2\alpha}{2} - \frac{\sin2\beta}{2}\right)\right]^{1/2},\qquad I_o = \sqrt{I_R^2 + I_R^2} = \sqrt2\,I_R$$

$$I_R = \left[\frac{1}{2\pi}\int_\alpha^\beta i_1^2\,d(\omega t)\right]^{1/2},\qquad I_A = \frac{1}{2\pi}\int_\alpha^\beta i_1\,d(\omega t)$$

**The two rules that matter:**
- **Control range θ ≤ α ≤ π.** If α < θ, the full sine current would still be flowing when the next thyristor is fired, so the controller loses control: the load just sees the full supply voltage (β = π + α, δ = π). With **short gate pulses** and α < θ, T2 isn't yet forward-biased when its pulse arrives (T1 still conducts), so only T1 ever fires: a half-wave current with a DC component. The fix is **continuous gate signals** from α to π, or a **train of pulses** (slide 78 (e)/(f)).
- **δ ≤ π:** at α = θ the current is a continuous sinusoid. Above it, each thyristor conducts for less than 180° and the current has gaps (slide 80).

**Example** (own, Python): 230 V, 50 Hz, R = 10 Ω, L = 30 mH, α = 60°: θ = 43.3°, β = 222.5° (δ = 162.5°), V_o = 216.0 V, I_A = 6.41 A, I_R = 10.55 A, I_o = 14.91 A, P_o = I_o²R = 2224 W, PF = P_o/(V_sI_o) = 0.648.

**Slide 80** shows v_o (a sine piece from α to β, then zero until π + α) and the voltage across the thyristor: zero while it conducts, and the supply voltage while both are off.

## 5. Three-phase full-wave controller, star load (slides 82–83)

Six thyristors, two anti-parallel in each line, with the load star-connected and **no neutral wire**. Current can only flow while at least two lines conduct, so the load phase voltage is a piece of v_AN, of ½v_AB or ½v_AC, or zero, depending on how many thyristors are on. V_s is the **phase** rms voltage, and the firing order is 1-2-3-4-5-6, one every 60°.

$$0 \le \alpha < 60^\circ:\quad V_o = \sqrt6V_s\left[\frac1\pi\left(\frac\pi6 - \frac\alpha4 + \frac{\sin2\alpha}{8}\right)\right]^{1/2}$$

$$60^\circ \le \alpha < 90^\circ:\quad V_o = \sqrt6V_s\left[\frac1\pi\left(\frac{\pi}{12} + \frac{3\sin2\alpha}{16} + \frac{\sqrt3\cos2\alpha}{16}\right)\right]^{1/2}$$

$$90^\circ \le \alpha \le 150^\circ:\quad V_o = \sqrt6V_s\left[\frac1\pi\left(\frac{5\pi}{24} - \frac\alpha4 + \frac{\sin2\alpha}{16} + \frac{\sqrt3\cos2\alpha}{16}\right)\right]^{1/2}$$

V_o/V_s: 1.000 at 0°, 0.978 at 30°, **0.841 at 60°**, **0.542 at 90°**, 0.208 at 120°, 0 at 150°. The three pieces meet at 60° and 90° (checked), and the range ends at **150°**, not 180°.

**Delta-connected controller (slide 84):** each phase load sits in series with its own anti-parallel pair *inside* the delta, so each phase works like a single-phase controller on the line voltage:

$$V_o = V_s\left[\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)\right]^{1/2}\quad(V_s = \text{line rms}),\qquad i_a = i_{ab} - i_{ca}$$

The triplen harmonics (3rd, 9th, …) circulate inside the delta and don't reach the lines:

$$I_{ab} = \sqrt{I_1^2 + I_3^2 + I_5^2 + \dots},\qquad I_a = \sqrt3\sqrt{I_1^2 + I_5^2 + I_7^2 + I_{11}^2 + \dots} < \sqrt3 I_{ab}$$

> [!bug] Slide 84 typo
> The middle expression of V_o is written ∫ 2V_s² **sin ωt** d(ωt). It must be **sin²ωt**; the final result on the slide is right.

## 6. Cycloconverters (slides 85–88)

A **direct frequency changer**: AC at one frequency → AC at a *lower* frequency, with no DC link. It is built from **two controlled rectifiers back to back** (a dual converter), P for the positive half of the output and N for the negative half. Used for large, slow AC drives (up to 15 MW, 0–20 Hz: mills, ship propulsion).

- Delay angles: **α_n = π − α_p**, so the average output of the N converter is equal and opposite to that of P.
- **Gating sequence (single-phase):** during the first half of the output period T_o/2, run P as an ordinary full converter (gate T1, T2 at α and T3, T4 at π + α). During the second half T_o/2, run N with α_n = π − α (gate T1′, T2′ at π − α and T3′, T4′ at 2π − α).
- The output frequency is set by how long each converter runs, and the amplitude by α. Varying α within each half (cosine modulation) makes the output closer to a sine.
- Three-phase cycloconverter (slide 88): three such dual converters, one per output phase.

## 7. PWM AC controller and matrix converter (slides 89–90)

- **PWM AC voltage controller:** replace the thyristors with self-commutated switches (IGBT/MOSFET pairs) and chop each half-cycle many times. The input PF improves (the current is no longer delayed by α) and the harmonics move up to the switching frequency, where they are easy to filter. A freewheeling path for the inductive load current is needed while the series switches are off.
- **Matrix converter:** a 3 × 3 array of **bidirectional switches** connecting every input phase to every output phase. It gives a direct AC-AC conversion to any frequency (up or down, unlike the cycloconverter) with near-sinusoidal input currents and no DC-link capacitor. The costs: 18 switches and an output voltage limited to about 0.866 of the input.

## On the exam

Most likely as an **explain** question, or a short calculation of the A7.9 kind:
1. **Explain:** two anti-parallel thyristors (or a TRIAC); on-off vs phase-angle control; V_o falls as α rises; the frequency is unchanged; PF = V_o/V_s for an R load, so a phase-controlled load always has a poor PF at low output.
2. **R load:** the V_o formula of §2, then I_o, PF, I_A, I_R (A7.9: 84.85 V, 0.707, 2.70 A, 6.00 A).
3. **RL load:** the control range is θ ≤ α ≤ π; below θ you lose control (use a pulse train); β comes from the transcendental equation, and the output waveform is a sine piece from α to β.
4. **Cycloconverter:** dual converter, α_n = π − α_p, output frequency below the input frequency.

Related: [[Topic 7 - Thyristors and Controlled Rectifiers]] (thyristors, TRIAC, full and dual converters), [[Topic 3 - Diode Rectifiers]] (the performance parameters), [[00 Exam Hub - 62755]].
