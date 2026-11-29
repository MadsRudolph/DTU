---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
topic: "DC-DC converters for the exam: chopper principle, R and RL+E loads, ripple and continuity, step-up, quadrants and four-quadrant drives, buck/boost/buck-boost regulators, input filter"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, dc-dc, chopper, buck, boost, buck-boost, quadrants]
---

# Topic 5 — DC-DC Converters (exam note)

> [!info] What this note is
> The exam-oriented version of the DC-DC topic, built from the revision deck [[Courses/62755 Power Electronics/_Learn/Revision/Part 4.pdf|Revision Part 4]] (27 slides, the lecturer's map of what is examinable), the lecture deck `_Learn/Lecture 5 DC-DC Converters/DCConverters.pdf`, [[Courses/62755 Power Electronics/Exercises/Assignment 3.pdf|Assignment 3]] and the worked script `5. Semester/Power Electronics/Matlab/Assignment3_DCDC.m`.
> For every derivation and the slide-by-slide detail, see [[Lecture 5 - DC-DC Converters]]. This note keeps that note's corrected formulas and adds what the two sample exams ask.
> **Revision Part 4 covers sections 1–5 below** (choppers, RL load, step-up, quadrants). The regulators (§6), state space (§7) and input filter (§8) are only in the lecture deck: lower exam weight, but Assignment 3 used them.

## The one idea

A DC-DC converter (a **chopper**) switches a DC source on and off very fast and lets the load (or an L/C filter) average the pulses. The fraction of time the switch is on, the **duty cycle** k, sets the average output. With ideal parts nothing burns power, so it is **lossless**: what goes in comes out, and a lower voltage means a higher current.

Every calculation in this topic is the same three steps:
1. write the circuit equation for **mode 1** (switch on) and **mode 2** (switch off);
2. solve each (a straight line for an L alone, an exponential for R + L);
3. close the loop with **steady state**: every current ends the period where it started.

```mermaid
flowchart LR
    Vs["DC source Vs"] --> SW["Switch<br/>(MOSFET, IGBT, BJT, GTO)<br/>on for kT, off for (1-k)T"]
    SW --> F["Load or filter<br/>R, RL+E, or LC"]
    F --> O["Average output<br/>Va = k Vs (buck)"]
    PWM["PWM: compare Vr with<br/>sawtooth carrier"] -.-> SW
    D["Freewheeling diode Dm<br/>carries i when SW is off"] -.-> F
```

## 1. The basic principle (2022 Q3a)

**Circuit:** source $V_s$, switch SW in series, load across the output, and (for an inductive load) a freewheeling diode $D_m$ across the load.

**Operation in words**
- **Mode 1, $0 \le t \le t_1 = kT$:** SW closed, the load sees $v_0 = V_s$.
- **Mode 2, $t_1 \le t \le T$:** SW open, the load sees $v_0 = 0$ (with an inductive load the current keeps flowing through $D_m$, which clamps $v_0$ to about 0 V).
- The output is a pulse train between $V_s$ and 0. Its average is $kV_s$, so the output is controlled by the duty cycle, from 0 to $V_s$.

Symbols: $T$ = chopping (switching) period [s], $f = 1/T$ = chopping frequency [Hz], $t_1$ = on-time, $t_2 = T - t_1$ = off-time, $k = t_1/T$ = duty cycle (0 to 1).

**Waveforms** (k = 0.4, one-and-a-half periods; R load: the current has the same shape as the voltage, scaled by 1/R):

```mermaid
xychart-beta
    title "Chopper output voltage v0 (R load), k = 0.4"
    x-axis "t / T" [0, 0.1, 0.2, 0.3, 0.39, 0.41, 0.5, 0.6, 0.7, 0.8, 0.9, 0.99, 1.01, 1.1, 1.2, 1.3, 1.39, 1.41, 1.5]
    y-axis "v0 / Vs" 0 --> 1.2
    line [1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 0]
```

With an **RL load** the voltage is the same pulse train, but the current is an exponential sawtooth between $I_1$ and $I_2$: rising while SW is on, decaying through $D_m$ while it is off.

```mermaid
xychart-beta
    title "Load current i with RL load (continuous): rises in mode 1, decays in mode 2"
    x-axis "t / T" [0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4, 1.5]
    y-axis "i (A, illustrative)" 0 --> 12
    line [8, 8.9, 9.7, 10.4, 11, 10.3, 9.7, 9.2, 8.7, 8.3, 8, 8.9, 9.7, 10.4, 11, 10.3]
```

**Two ways to control k** (Part 4 slide 6):
- **Constant frequency, PWM:** keep $f$ fixed, vary $t_1$. The usual choice: the harmonics sit at known multiples of $f$, so the filter is easy to design.
- **Variable frequency (frequency modulation):** fix $t_1$ or $t_2$, vary $f$. Needs a wide frequency range for full output range and puts harmonics at unpredictable frequencies, so filtering is hard.

**Making k: PWM generation** (slide 9). A sawtooth carrier $v_r = \frac{V_r}{T}t$ (peak $V_r$) is compared with a DC reference $V_{cr}$. The switch is on while the carrier is below the reference, and the crossing happens at $t = kT$:

$$V_{cr} = \frac{V_r}{T}kT \quad\Rightarrow\quad k = \frac{V_{cr}}{V_r} = M$$

$V_r$ = carrier (sawtooth) peak, $V_{cr}$ = reference level, $M$ = **modulation index**. (Careful: Rashid names the carrier $v_r$ and the reference $V_{cr}$ here, the opposite of the inverter chapter.)

## 2. Performance parameters (slide 3)

| Quantity | Formula | Meaning |
|---|---|---|
| DC output power | $P_{dc} = I_a V_a$ | $V_a$, $I_a$ = average output voltage and current |
| AC output power | $P_{ac} = I_o V_o$ | $V_o$, $I_o$ = rms output voltage and current |
| Efficiency (rectification) | $\eta_c = P_{dc}/P_{ac}$ | how much of the output power is DC |
| RMS ripple of output voltage | $V_r = \sqrt{V_o^2 - V_a^2}$ | the AC part left on top of the DC |
| RMS ripple of input current | $I_r = \sqrt{I_i^2 - I_s^2}$ | $I_i$ = rms input current, $I_s$ = average input current |
| Ripple factor, output | $RF_o = V_r/V_a$ | |
| Ripple factor, input | $RF_s = I_r/I_s$ | |

> [!note] Two different "efficiencies"
> Slide 3's $\eta_c = P_{dc}/P_{ac}$ is a *waveform* measure (like the rectifier's). The **converter efficiency** in Assignment 3.1 is $\eta = P_o/P_i$, output power over input power, which is below 100 % only because of the switch drop. Say which one you compute.

## 3. Step-down chopper with a resistive load (slides 4–7)

$$V_a = \frac1T\int_0^{t_1} v_0\,dt = \frac{t_1}{T}V_s = kV_s, \qquad I_a = \frac{V_a}{R} = \frac{kV_s}{R}$$

$$V_o = \left(\frac1T\int_0^{kT} v_0^2\,dt\right)^{1/2} = \sqrt{k}\,V_s, \qquad P_i = \frac1T\int_0^{kT} v_0 i\,dt = k\frac{V_s^2}{R}$$

$$R_i = \frac{V_s}{I_a} = \frac{V_s}{kV_s/R} = \frac{R}{k}$$

- $V_a$ average output voltage, $I_a$ average load current, $V_o$ rms output voltage, $P_i$ input power (= output power when lossless), $R$ load resistance.
- $R_i$ = **effective input resistance** the source sees. With an R load the source current *is* the load current (no freewheeling path), so the average source current equals $I_a$. As k → 0, $R_i$ → ∞ (the curve on slide 4): the chopper behaves like a **variable resistor**.

**With a switch voltage drop $v_{ch}$** (Assignment 3.1): the load sees $V_s - v_{ch}$ while on, so $V_a = k(V_s - v_{ch})$, $V_o = \sqrt{k}(V_s - v_{ch})$, $P_o = k(V_s - v_{ch})^2/R$, $P_i = kV_s(V_s - v_{ch})/R$ and

$$\eta = \frac{P_o}{P_i} = \frac{V_s - v_{ch}}{V_s}$$

**Ripple factor** of the pulse train: $RF = \sqrt{(V_o/V_a)^2 - 1} = \sqrt{1/k - 1}$ (100 % at k = 0.5).

**Fourier series of the output** (pulse train of height $V_s$, width $kT$; the same series as the input current in §8):

$$v_0(t) = kV_s + \sum_{n=1}^{\infty}\frac{V_s}{n\pi}\Big[\sin(2n\pi k)\cos(2n\pi ft) + \big(1 - \cos 2n\pi k\big)\sin(2n\pi ft)\Big]$$

The n-th harmonic has peak $\frac{2V_s}{n\pi}|\sin n\pi k|$, so the rms fundamental is

$$V_{1} = \frac{\sqrt2\,V_s}{\pi}\sin(\pi k)$$

(Assignment 3.1: $V_s - v_{ch}$ = 218 V, k = 0.5 → 98.1 V.)

## 4. Step-down chopper with an RL + E load (slides 10–14)

The realistic load is a **DC motor**: armature resistance R, inductance L, back-emf E. The freewheeling diode $D_m$ carries the current during mode 2.

**Mode 1** (SW on, $0 \le t \le kT$): $V_s = Ri_1 + L\frac{di_1}{dt} + E$

$$i_1(t) = I_1 e^{-tR/L} + \frac{V_s - E}{R}\left(1 - e^{-tR/L}\right), \qquad i_1(kT) = I_2$$

**Mode 2** (SW off, $D_m$ on, time restarted at 0, $0 \le t \le (1-k)T$): $0 = Ri_2 + L\frac{di_2}{dt} + E$

$$i_2(t) = I_2 e^{-tR/L} - \frac{E}{R}\left(1 - e^{-tR/L}\right), \qquad i_2\big((1-k)T\big) = I_3 = I_1 \text{ in steady state}$$

**Solved together**, with $z = \dfrac{TR}{L}$ (period over the load time constant $L/R$):

$$I_1 = \frac{V_s}{R}\left(\frac{e^{kz} - 1}{e^{z} - 1}\right) - \frac{E}{R}, \qquad I_2 = \frac{V_s}{R}\left(\frac{e^{-kz} - 1}{e^{-z} - 1}\right) - \frac{E}{R}$$

- $I_1$ = minimum (valley) current, at the start of mode 1; $I_2$ = maximum (peak) current, at the end of mode 1.

**Peak-to-peak ripple:**

$$\Delta I = I_2 - I_1 = \frac{V_s}{R}\,\frac{1 - e^{-kz} + e^{-z} - e^{-(1-k)z}}{1 - e^{-z}}$$

**Largest over k**: $\frac{d(\Delta I)}{dk} = 0 \Rightarrow e^{-kz} = e^{-(1-k)z} \Rightarrow k = 0.5$, giving

$$\Delta I_{max} = \frac{V_s}{R}\tanh\frac{R}{4fL} \;\approx\; \frac{V_s}{4fL} \quad (4fL \gg R,\ \tanh\theta \approx \theta)$$

Notice: $\Delta I$ does not depend on E, and it falls with f and L. Doubling $f$ halves the ripple.

**Averages and rms**
- **Average load current**: $I_a = \dfrac{kV_s - E}{R}$ (the inductor has zero average voltage, so R sees $V_a - E$).
- **RMS load current**, exact: $I_o = \sqrt{\frac1T\left[\int_0^{kT} i_1^2dt + \int_0^{(1-k)T} i_2^2dt\right]}$ (numerical integral in MATLAB). For a small ripple the current is nearly a triangle on top of $I_a$:

$$I_o \approx \sqrt{I_a^2 + \frac{\Delta I^2}{12}}$$

  (also often written $\sqrt{I_1^2 + I_1\Delta I + \Delta I^2/3}$). In every exam case below the two agree to 4 digits.
- **Average source (chopper) current**: $I_s = \frac1T\int_0^{kT}i_1\,dt \approx kI_a$ (the source only delivers current while SW is on).
- **RMS chopper current**: $I_R = \sqrt{\frac1T\int_0^{kT}i_1^2\,dt} \approx \sqrt{k}\,I_o$.

> [!warning] Which $R_i$? The deck only defines it for the R load
> Slide 5 defines $R_i = V_s/I_a = R/k$, where $I_a$ is the *source* current, which equals the load current only for an R load. With an RL load and a freewheeling diode, the source delivers current only during $kT$, so the effective input resistance is
> $$R_i = \frac{V_s}{I_s} \approx \frac{V_s}{kI_a}$$
> This is Rashid's definition in the RL-load example and what `Assignment3_DCDC.m` uses (3.2: 19.82 Ω). On the exam: **use $V_s/I_s$, say so, and note that $V_s/I_a$ would be the slide's R-load form.**

**Continuous or discontinuous** (slide 13). The current stays continuous as long as $I_1 \ge 0$:

$$\frac{e^{kz}-1}{e^z-1} - \frac{E}{V_s} \ge 0 \quad\Longleftrightarrow\quad x = \frac{E}{V_s} \le \frac{e^{kz} - 1}{e^{z} - 1}$$

$x$ = back-emf ratio. Rule of thumb on the slide: continuous if $L/R \gg T$, i.e. $Lf \gg R$.

If it is discontinuous, $I_1 = 0$; mode 1 starts from zero, $I_2 = \frac{V_s - E}{R}(1 - e^{-kz})$, and the current decays to zero after

$$t_2 = \frac{L}{R}\ln\left(1 + \frac{RI_2}{E}\right) = \frac{L}{R}\ln\left[1 + \frac{V_s - E}{E}\left(1 - e^{-kz}\right)\right]$$

(this $t_2$ is the time the diode conducts, less than $(1-k)T$).

**Critical inductance** = the L at which $I_1$ just reaches 0: solve $\frac{e^{kz}-1}{e^z-1} = \frac{E}{V_s}$ for $z$, then $L_c = TR/z$.

> [!danger] With E = 0 there is no critical inductance in this model
> With E = 0 the condition is $0 \le (e^{kz}-1)/(e^z-1)$, true for every finite L. The exponential current decays towards 0 but never reaches it, so the load current is **continuous for any L > 0** (it only tends to discontinuous as L → 0). That is what makes 2022 Q3g and Assignment 3.2(h) awkward; see "On the exam".

> [!bug] Small slide glitches in Part 4
> - Slide 13 labels the discontinuous mode-1 current with "$0 \le t \le t_2$"; it is valid for $0 \le t \le kT$ (mode 1). $t_2$ belongs to the decay in mode 2.
> - Slide 12 writes $I_2 = I_1e^{-kTR/L} + \dots$ and $I_3 = I_1 = I_2 e^{-(1-k)TR/L} - \dots$ correctly; the boxed $I_1$, $I_2$ are the same as above.

## 5. Step-up chopper (slides 16–19)

**Idea:** SW on for $t_1$: the source charges L ($\Delta I$ builds up). SW off: L's stored energy is pushed through diode $D_1$ into the load, *in series with* $V_s$, so the output is higher than the input.

$$v_L = L\frac{di}{dt}, \qquad \Delta I = \frac{V_s}{L}t_1, \qquad v_0 = V_s + L\frac{\Delta I}{t_2} = V_s\left(1 + \frac{t_1}{t_2}\right) = \frac{V_s}{1-k}$$

- $v_L$ inductor voltage, $\Delta I$ peak-to-peak inductor ripple, $t_1 = kT$, $t_2 = (1-k)T$, $v_0$ output voltage. As $k \to 1$, $v_0 \to \infty$ in theory; losses cap it in practice.

**Into a battery E (slide 17):**
- Mode 1: $V_s = L\frac{di_1}{dt}$, $i_1(t) = \frac{V_s}{L}t + I_1$: rises if $V_s > 0$.
- Mode 2: $V_s = L\frac{di_2}{dt} + E$, $i_2(t) = \frac{V_s - E}{L}t + I_2$: falls only if $V_s < E$.
- **Condition for controllable power transfer: $0 < V_s < E$.** Otherwise the current keeps rising: unstable.

This is how a DC motor in **regenerative braking** (low E) pushes energy back into a higher-voltage supply.

**With a resistive load (slides 18–19)**, mode 2 has R in the loop: $V_s = L\frac{di_2}{dt} + Ri_2 + E$. With $z = TR/L$:

$$I_1 = \frac{V_s kz}{R}\,\frac{e^{-(1-k)z}}{1 - e^{-(1-k)z}} + \frac{V_s - E}{R}, \qquad I_2 = \frac{V_s kz}{R}\,\frac{1}{1 - e^{-(1-k)z}} + \frac{V_s - E}{R}$$

$$\Delta I = I_2 - I_1 = \frac{V_s}{R}kz = \frac{V_s}{L}kT$$

Valid for $E \le V_s$. If $E \ge V_s$ and SW opens, the inductor dumps its energy through R into the source and the current becomes discontinuous. (Assignment 3.4: $I_1$ = 3.64 A, $I_2$ = 4.41 A, $\Delta I$ = 0.769 A.)

> [!bug] Part 4 slide 19 (= lecture deck slide 17) prints $\Delta I = \frac{V_s}{R}kT$
> Not even in amperes (V·s/Ω). Correct: $\frac{V_s}{R}kz = \frac{V_s}{L}kT$, the same as slide 16's $\Delta I = V_s t_1/L$.

**Frequency-limiting parameters (slide 20):** k can only vary between $k_{min}$ and $k_{max}$ because the switch needs a minimum time to turn on and off, so the output range is limited. The ripple goes as $1/f$, so f should be as high as the devices allow (smaller ripple, smaller extra series inductor). Design checks: inductor ripple, maximum switching frequency $f_{max}$, continuous vs discontinuous current, minimum L for continuous current, THD.

## 6. Quadrants and the four-quadrant DC drive (slides 21–27)

The **quadrant** says which signs the load voltage $v_L$ and load current $i_L$ can take. Power $p = v_L i_L$: positive = energy flows **source → load**, negative = energy flows **load → source**. That is the physical meaning.

| Quadrant | $v_L$ | $i_L$ | Power flow | Converter mode (slide 27) | DC machine (speed ∝ $v$/E, torque ∝ $i$) |
|---|---|---|---|---|---|
| **I** | + | + | source → load | rectifying | **forward motoring** |
| **II** | + | − | load → source | inverting | **forward (regenerative) braking** |
| **III** | − | − | source → load | rectifying | **reverse motoring** |
| **IV** | − | + | load → source | inverting | **reverse (regenerative) braking** |

**Which devices do the work** (H-bridge of slide 27: S1/D1 top-left, S4/D4 bottom-left, S3/D3 top-right, S2/D2 bottom-right, load L–R–E between the two mid-points):

| Quadrant | Chopping switch | Freewheel / return diode | Fixed state |
|---|---|---|---|
| I ($v+$, $i+$) | S1 | D4 | S2 on |
| II ($v+$, $i-$) | S4 (lets E build current in L) | D1 returns energy to $V_s$ | D2 conducts |
| III ($v-$, $i-$) | S3 | D2 | S4 on |
| IV ($v-$, $i+$) | S2 | D3 returns energy to $V_s$ | D4 conducts |

(Slides 25–26 build it up: S1/D4 = first quadrant, S4/D1 = second; S3/D2 give negative voltage with negative current, S2/D3 negative voltage with positive current.)

```mermaid
flowchart TB
    II["II: v+, i- : forward braking<br/>S4 chops, D1 returns energy"]
    I["I: v+, i+ : forward motoring<br/>S1 chops, D4 freewheels"]
    III["III: v-, i- : reverse motoring<br/>S3 chops, D2 freewheels"]
    IV["IV: v-, i+ : reverse braking<br/>S2 chops, D3 returns energy"]
    I -- "reverse the current<br/>(brake)" --> II
    II -- "reverse the voltage<br/>(speed through 0)" --> III
    III -- "brake" --> IV
    IV -- "speed through 0" --> I
```

**Second quadrant in equations** (slides 22–23). S4 on: E drives current through L and R, $0 = L\frac{di_L}{dt} + Ri_L - E$ → $i_L = I_1e^{-tR/L} + \frac ER(1 - e^{-tR/L})$ rises. S4 off: D1 conducts, $-V_s = L\frac{di_L}{dt} + Ri_L - E$ → $i_L = I_2e^{-tR/L} + \frac{-V_s + E}{R}(1 - e^{-tR/L})$ falls; the energy goes back into $V_s$. Steady state with $z = TR/L$:

$$I_1 = \frac{-V_s}{R}\left[\frac{1 - e^{-(1-k)z}}{1 - e^{-z}}\right] + \frac ER, \qquad I_2 = \frac{-V_s}{R}\left[\frac{e^{-kz} - e^{-z}}{1 - e^{-z}}\right] + \frac ER$$

> [!danger] Shoot-through
> S1 and S4 sit in the same leg across $V_s$. Both on = short-circuit of the supply (slide 25). The gate drive must include **dead time**.

**Model answer for "explain how the four-quadrant converter drives a machine" (2023 Q3a):** draw the H-bridge and the v–i plane; in Q1 the machine runs forward as a motor (both v and i positive, power to the machine); to brake, reverse the current (Q2): the machine acts as a generator and its kinetic energy returns to the source through the diodes (regenerative braking); Q3 and Q4 are the same in reverse rotation. State which switch chops and which diode freewheels in each.

## 7. Switching regulators: buck, boost, buck-boost (lecture deck slides 25–37)

Chopper + LC filter + feedback = regulator. Assumptions: lossless, **continuous conduction mode (CCM)**, L large enough that the current ramps are straight lines. Symbols: $V_s$ input, $V_a$ average output, $I_a$ average load current, $I_s$ average input current, $I_L$ average inductor current, $\Delta I$ peak-to-peak inductor ripple, $\Delta V_c$ peak-to-peak capacitor (output) ripple, $f$ switching frequency, $L_c$, $C_c$ critical (boundary) values, $R$ load.

| | Buck | Boost | Buck-boost |
|---|---|---|---|
| Gain $V_a/V_s$ | $k$ | $\dfrac{1}{1-k}$ | $-\dfrac{k}{1-k}$ (inverted) |
| Input current $I_s$ | $kI_a$ | $\dfrac{I_a}{1-k}$ | $\dfrac{kI_a}{1-k}$ |
| Inductor current $I_L$ | $I_a$ | $I_s = \dfrac{I_a}{1-k}$ | $I_s + I_a = \dfrac{I_a}{1-k}$ |
| $\Delta I$ | $\dfrac{V_s k(1-k)}{fL}$ | $\dfrac{V_s k}{fL}$ | $\dfrac{V_s k}{fL}$ |
| $\Delta V_c$ | $\dfrac{V_s k(1-k)}{8LCf^2} = \dfrac{\Delta I}{8fC}$ | $\dfrac{I_a k}{fC}$ | $\dfrac{I_a k}{fC}$ |
| $L_c$ ($\Delta I = 2I_L$) | $\dfrac{(1-k)R}{2f}$ | $\dfrac{k(1-k)^2R}{2f}$ | $\dfrac{(1-k)^2R}{2f}$ |
| $C_c$ ($\Delta V_c = 2V_a$) | $\dfrac{1-k}{16Lf^2}$ | $\dfrac{k}{2fR}$ | $\dfrac{k}{2fR}$ |
| Currents | continuous output current | continuous input current, pulsed output | both pulsed |

Where they come from: volt-seconds on L balance over a period ($V_L t_1 = -V_L t_2$). Buck: $(V_s - V_a)t_1 = V_a t_2$. Boost: $V_s t_1 = (V_a - V_s)t_2$. Buck-boost: $V_s t_1 = -V_a t_2$. The capacitor: in the buck it takes only the inductor's triangle ripple (average $\Delta I/4$ over half a period → $\Delta I/(8fC)$); in the boost and buck-boost the diode is off during $t_1$ and **C alone feeds the load** → $\Delta V_c = I_a t_1/C$.

> [!bug] Lecture deck slides 32 and 36: critical L one factor (1−k) short
> The deck prints $L_c = k(1-k)R/(2f)$ for the boost and $(1-k)R/(2f)$ for the buck-boost. From its own line above ($2I_L = 2V_s/((1-k)^2R)$ for the boost, $I_L = I_a/(1-k)$ with $I_a = kV_s/((1-k)R)$ for the buck-boost) the result has $(1-k)^2$, as in the table. Assignment 3.6: **44.4 µH** (correct) vs 133 µH (slide); 3.7: **36 µH** vs 48 µH. Rashid's printed answers follow the slide. On the exam: give the corrected value and mention the slide value.

**DCM:** the deck does not derive the discontinuous-mode gains of the regulators. Just know: below $L_c$ the inductor current hits zero each period, the output then depends on the load as well as k, and the boost PFC stage in three-phase rectifiers runs in DCM on purpose (the average inductor current then follows the input voltage by itself).

**Practical limits:** with inductor resistance and capacitor ESR the boost and buck-boost gains no longer go to infinity; they peak and fall as $k \to 1$, so real boosts stop around k ≈ 0.8–0.9.

**PFC boost (slides 38–39):** diode rectifier → boost → capacitor. Control the boost's inductor current to follow a rectified sine in phase with the line voltage → sinusoidal input current, PF ≈ 1. Outer loop: voltage controller ($V_o$ vs $V_{ref}$); its output times the rectified input voltage = current reference; inner loop drives the switch.

## 8. Averaging, state space and input filter (slides 40–47, light exam weight)

**State-space averaging** (buck, states $x_1 = i_L$, $x_2 = v_C$, input $u_1 = V_s$): mode 1 $A_1 = \begin{pmatrix}0 & -1/L\\ 1/C & -1/(RC)\end{pmatrix}$, $B_1 = \begin{pmatrix}1/L\\0\end{pmatrix}$; mode 2 $A_2 = A_1$, $B_2 = 0$. Average weighted by time share:

$$A = kA_1 + (1-k)A_2, \qquad B = kB_1 + (1-k)B_2 \;\Rightarrow\; x_1' = -\frac1L x_2 + \frac kL u_1,\quad x_2' = \frac1C x_1 - \frac{1}{RC}x_2$$

i.e. a source $kV_s$ driving an LC low-pass into R. Setting $x' = 0$ gives back $V_a = kV_s$. (The deck has sign typos in $x_2'$ on slides 42/44/45; slide 43's $A_1$ is right. Details in [[Lecture 5 - DC-DC Converters#7. Averaging and state-space models (slides 40–45)|Lecture 5 §7]].)

**Input filter:** the source current of a chopper is a pulse train of height $I_a$, width $kT$; its n-th harmonic peak is $\frac{2I_a}{n\pi}|\sin n\pi k|$ (largest fundamental at k = 0.5: $\frac{2I_a}{\pi}$). An $L_e$–$C_e$ filter passes only

$$I_{ns} = \frac{I_{nh}}{1 + (2n\pi f)^2L_eC_e} = \frac{I_{nh}}{1 + (nf/f_0)^2}, \qquad f_0 = \frac{1}{2\pi\sqrt{L_eC_e}}$$

of the n-th harmonic $I_{nh}$ to the supply (40 dB/decade above $f_0$; put $f_0$ well below $f$).

## Assignment 3 cross-check

All numbers re-run 29-Nov (python, same formulas) and identical to the table in [[Lecture 5 - DC-DC Converters#Assignment 3 at a glance|Lecture 5]]: 3.2 $I_1$ = 18.37 A, $I_2$ = 25.63 A, $\Delta I$ = 7.27 A, $I_a$ = 22 A, $I_o$ = 22.10 A, $I_s$ = 11.10 A, $R_i = V_s/I_s$ = 19.82 Ω, $I_R$ = 15.77 A. The others (3.1, 3.4–3.8) are in that table.

## On the exam

Both sample exams have one DC-DC question built on **Rashid example 5.2** (chopper with RL + E load). The numbers below were computed with python3 (exact exponential formulas, rms by numerical integration) on 29-Nov-2026.

### 2023 Q3 (8-Dec-2023)

**(a) Four-quadrant converter driving a machine** → §6: H-bridge drawing, quadrant table (forward motoring / forward braking / reverse motoring / reverse braking), which switch chops and which diode returns energy, power-flow meaning, shoot-through warning.

**(b)** $V_s$ = 220 V, R = 10 Ω, L = 15 mH, f = 50 kHz, k = 0.8, E = 20 V → §4. Here $T$ = 20 µs, $L/R$ = 1.5 ms, $z = TR/L$ = 0.01333.

| Part | Formula | Result |
|---|---|---|
| (i) $I_1$ | $\frac{V_s}{R}\frac{e^{kz}-1}{e^z-1} - \frac ER$ | **15.577 A** |
| (ii) $I_2$ | $\frac{V_s}{R}\frac{e^{-kz}-1}{e^{-z}-1} - \frac ER$ | **15.623 A** |
| (iii) ripple at k = 0.8 | $\Delta I = I_2 - I_1$ | **46.9 mA** |
| (iii) maximum over k (k = 0.5) | $\frac{V_s}{R}\tanh\frac{R}{4fL}$ ≈ $\frac{V_s}{4fL}$ | **73.3 mA** |
| (iv) $I_a$ | $\frac{kV_s - E}{R}$ | **15.60 A** |
| (v) $I_o$ | exact integral ≈ $\sqrt{I_a^2 + \Delta I^2/12}$ | **15.60 A** (ripple far too small to matter) |
| (vi) $R_i$ | $V_s/I_s$, $I_s = kI_a$ = 12.48 A | **17.63 Ω** (slide's $V_s/I_a$ would give 14.10 Ω) |
| (vii) continuity | $x = E/V_s$ = 0.0909 ≤ $\frac{e^{kz}-1}{e^z-1}$ = 0.799 | **continuous** ✓ (critical L for $I_1 = 0$ is only 16.7 µH; L = 15 mH is ~900× larger) |

> [!warning] Assumptions to write on the paper
> - "Maximum peak-to-peak ripple" is read two ways in Rashid: the ripple at this operating point (46.9 mA) or the worst case over k at k = 0.5 (73.3 mA). Give both and say which is which.
> - $R_i = V_s/I_s$ with $I_s$ = average source current (freewheeling diode present).
> - Ideal switch and diode (no drops).

### 2022 Q3 (9-Dec-2022)

**(a) Basic principle** → §1: circuit (source, switch, freewheeling diode, load), the two modes, pulse-train waveform with $V_a = kV_s$, PWM vs frequency modulation, the duty-cycle comparator.

$V_s$ = 230 V, R = 10 Ω, L = 10 mH, f = 10 kHz, k = 0.5, E = 0 V → §4. $T$ = 100 µs, $L/R$ = 1 ms, $z$ = 0.1.

| Part | Formula | Result |
|---|---|---|
| (b) $I_1$ | as above | **11.213 A** |
| (c) $I_2$ | as above | **11.787 A** |
| (d) max ripple | $\Delta I = I_2 - I_1$, and k = 0.5 *is* the worst case: $\frac{V_s}{R}\tanh\frac{R}{4fL}$ | **0.575 A** (approx. $V_s/4fL$ = 0.575 A) |
| (e) $I_a$ | $kV_s/R$ | **11.50 A** |
| (f) $R_i$ | $V_s/I_s$, $I_s$ = 5.751 A ≈ $kI_a$ | **39.99 Ω ≈ 40 Ω** (slide's $V_s/I_a$: 20 Ω) |
| (g) L where the current becomes discontinuous | see below | — |

Bonus (not asked): $I_o$ = 11.501 A, rms switch current $I_R$ = 8.134 A.

**(g) three readings, give the first and mention the others:**
1. **Exact model (slides 13):** discontinuity starts when $I_1 = 0$, i.e. $E/V_s = \frac{e^{kz}-1}{e^z-1}$. With **E = 0** the left side is 0 and the right side is positive for every finite L: **the current is continuous for any L > 0; there is no finite critical inductance** (it only tends to zero as L → 0: $I_1$ = 8.68 A at 1 mH, 0.154 A at 100 µH, ≈ 0 at 10 µH).
2. **Linear-ripple (regulator) approximation:** current touches zero when $\Delta I = 2I_a$: $\frac{V_s k(1-k)}{fL} = \frac{2kV_s}{R}$ → $L_c = \frac{(1-k)R}{2f}$ = **250 µH**. (Check with the exact model at 250 µH: $z$ = 4, $I_1$ = 2.74 A, so the approximation is rough here because the straight-line assumption fails when $L/R$ is not ≫ T.)
3. **If the examiner intended E > 0** (as in Rashid's example 5.2 with E = 5 V): solve $\frac{e^{kz}-1}{e^z-1} = E/V_s$ for z, then $L_c = TR/z$. Show the method.

**(h) Quadrants, physical meaning** → §6: the quadrant is the sign pair (v, i) at the load; Q1/Q3 = power from source to load (motoring), Q2/Q4 = power back from load to source (regenerative braking); a converter's quadrant capability decides whether it can only drive, or also brake and reverse.

### Typical exam traps
- Forgetting the $-E/R$ in $I_1$, $I_2$ and $I_a$.
- Using $\Delta I_{max}$ at the actual k when the question says "at this duty cycle", or vice versa: give both.
- Quoting the slide's boost/buck-boost $L_c$ without the $(1-k)^2$ correction.
- Boost into a battery: the transfer works only for $0 < V_s < E$.
