---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
topic: "Thyristors (structure, two-transistor model, turn-on/off, types, di/dt and dv/dt protection, firing) and controlled rectifiers (single-phase full converter with R, RLE and highly inductive loads, semi- and dual converters, three-phase full and dual converters)"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, thyristors, SCR, controlled-rectifiers]
---

# Topic 7 — Thyristors and Controlled Rectifiers

> [!info] Sources
> **Built from:** revision deck [[Courses/62755 Power Electronics/_Learn/Revision/Part 6.pdf|Revision Part 6]] (32 slides), lecture deck [[Courses/62755 Power Electronics/_Learn/Lecture 7 Thyristors and Thyristorized Converters/Controlled Rectifiers.pdf|Controlled Rectifiers.pdf]] (41 slides; `Controlled rectifier.pdf` is the same deck minus the ETO slide, 36 slides) and `Slides/Lecture 7 Thyristors andThyristorized Converters.pdf`. Simulink: `elec_thyristor_dynamic.zip` (`thyristor_ch.slx`, `thyristor_Lat.slx` = latching demo, `rectifier_Resistive_load.slx`, `rectifiergjr_rl.slx`, `elec_thyristor_dynamic.slx`). Book: Rashid 4th ed. ch. 9 (thyristors) and ch. 10 (controlled rectifiers).
> **No assignment set** covers this topic (Assignment 4 is inverters); the revision deck has Assignments 7.1 and 7.2, both worked below.
> **AC voltage controllers** (week 12 in the plan) are not on Learn or in the revision decks, but the old `Slides/Lecture 7 …pdf` covers them on slides 67–90 → see [[Topic 9 - AC Voltage Controllers and Cycloconverters]].
> **Numbers:** computed in Python on 29-Nov-2026 (numerical integration for the RLE case). A7.1 and A7.2 reproduce Rashid's printed answers at his 60 Hz exactly, which checks the formulas.

## The one idea

A thyristor is a diode with a **start button**. Forward biased, it still blocks until you give its gate a short current pulse; then it latches on and behaves like a diode until its current falls below a small holding value. You **cannot turn it off from the gate** (except the GTO family) — the circuit has to bring the current to zero, which an AC supply does for free every half cycle (*natural* or *line commutation*).

So a controlled rectifier is a diode rectifier where each diode waits for an angle **α** (the delay or firing angle) after it would naturally have started. Delaying the start cuts the front off each half-sine → lower average output. With an inductive load the current keeps flowing past the zero crossing, the output goes negative for a while, and for α > 90° the average output is negative: the converter **inverts**, pushing power from the DC side back into the grid.

```mermaid
flowchart LR
    A["PNPN structure<br/>J1, J2, J3"] --> B["Two-transistor model<br/>alpha1 + alpha2 -> 1 latches"]
    B --> C["Turn-on: gate, dv/dt,<br/>temperature, light, VBO"]
    C --> D["Turn-off: I < IH for tq"]
    D --> E["Protection<br/>di/dt: series L<br/>dv/dt: RC snubber"]
    E --> F["Family: SCR, TRIAC, DIAC,<br/>GTO, RCT, LASCR, MTO, ETO"]
    F --> G["Controlled rectifiers<br/>full, semi, dual; 1- and 3-phase"]
```

## 1. Structure and static characteristic (Rev. slides 2–6)

Four layers **p-n-p-n**, three junctions **J1, J2, J3**, terminals anode A, cathode K, gate G (on the inner p layer next to the cathode).

| State | Condition | What happens |
|---|---|---|
| **Reverse blocking** | $V_{AK} < 0$ | J1 and J3 reverse biased, small leakage; breaks down at the reverse breakdown voltage |
| **Forward blocking (off)** | $V_{AK} > 0$, no gate | J1, J3 forward, **J2 reverse** → only the off-state leakage current $I_D$ |
| **Forward breakover** | $V_{AK} > V_{BO}$ | J2 avalanches; since J1, J3 are already forward, carriers flood all three junctions → on (possibly destructive) |
| **On** | after a gate pulse | ohmic drop of the four layers, ≈ 1 V; the current is set by the external circuit |

Two currents define latching:
- **Latching current $I_L$** — minimum anode current needed *immediately after turn-on, once the gate pulse is removed*, for the device to stay on. If the anode current has not reached $I_L$ when the gate pulse ends, it drops back to blocking.
- **Holding current $I_H$** — minimum anode current to *stay* on once latched (mA range). Below it a depletion layer re-forms at J2 and the device blocks. Always $I_L > I_H$.

On the $i_T$–$v_{AK}$ characteristic (lecture slide 12): the forward breakover voltage drops as gate current rises ($I_{G3} > I_{G2} > I_{G1}$ → $V_3 < V_2 < V_1 < V_{BO}$). Enough gate current makes it behave like a diode.

### 1.1 Thyristor vs diode vs transistor (2022 Q5a, 2023 Q4d, 2025 Q4d)

| | Diode | Thyristor (SCR) | Transistor (BJT, MOSFET, IGBT) |
|---|---|---|---|
| Layers / terminals | p-n, A and K | p-n-p-n, A, K and **gate** | 3 layers (BJT/MOSFET) or 4 (IGBT), with a base or gate |
| Turns on when | forward biased (no control) | forward biased **and** a gate pulse (or breakover, dv/dt, heat, light) | the gate/base signal is applied |
| Stays on | while forward current flows | by itself after **latching** ($I_A > I_L$); the gate can be removed | **only while** the gate/base signal is kept on |
| Turns off when | the current reverses (after $t_{rr}$) | the current falls below $I_H$ for $t_q$: **line or forced commutation**; the gate cannot turn it off | the gate/base signal is removed: **turn-off on command** |
| Blocks reverse voltage | yes | yes (and forward, until fired) | usually not (anti-parallel diode) |
| Control needs | none | short pulse, little energy | continuous drive (tiny for MOS gates) |
| Ratings / speed | up to kV, kA | highest: several kV and kA, but slow ($t_q$ 5–100 µs) | MOSFET fast, IGBT medium, up to a few kV |
| Typical use | uncontrolled rectifiers, freewheeling | controlled rectifiers, AC controllers, HVDC (line frequency) | choppers, inverters, SMPS (kHz–MHz) |

In one sentence each: **a diode** conducts whenever it is forward biased; **a thyristor** waits for a gate pulse but then cannot be stopped from the gate (so it controls *when* conduction starts: the firing angle α); **a transistor** is on exactly as long as it is driven, so it can be switched on and off at will at high frequency.

## 2. Two-transistor model (lecture slide 10, Rev. slide 7)

Split the pnpn into a **pnp** transistor Q1 (p-n-p = layers 1-2-3) and an **npn** Q2 (n-p-n = layers 2-3-4) sharing the two middle layers: Q1's collector feeds Q2's base and Q2's collector feeds Q1's base — positive feedback.

For any BJT $I_C = \alpha I_E + I_{CBO}$, with $\alpha \approx I_C/I_E$ the **common-base current gain** (< 1) and $I_{CBO}$ the collector–base leakage. Then

$$I_{C1} = \alpha_1I_A + I_{CBO1}, \qquad I_{C2} = \alpha_2I_K + I_{CBO2}, \qquad I_K = I_A + I_G$$

$$I_A = I_{C1} + I_{C2} \;\Rightarrow\; \boxed{I_A = \frac{\alpha_2I_G + I_{CBO1} + I_{CBO2}}{1 - (\alpha_1 + \alpha_2)}}$$

- $I_A$ anode current, $I_K$ cathode current, $I_G$ gate current, $\alpha_1, \alpha_2$ the common-base gains of Q1 and Q2.
- α of a silicon transistor **rises with emitter current** (slide 10's curve, from ~0.1 at nA to ~0.9 at mA). A gate current raises $I_K$ → raises $\alpha_2$ → raises $I_A$ → raises $\alpha_1$ … When $\alpha_1 + \alpha_2 \to 1$ the denominator goes to zero, $I_A \to$ "infinity" (limited only by the external circuit): **the thyristor has latched.** After that the gate is no longer needed, which is exactly why it cannot turn the device off.

## 3. Turn-on mechanisms (Rev. slides 8–9) — 2022 Q5b

Anything that raises the leakage enough for $\alpha_1 + \alpha_2 \to 1$:

1. **Gate current** (the intended way): forward biased + positive gate–cathode pulse.
2. **Thermal**: high junction temperature → more electron–hole pairs → more leakage → α's rise → may latch. Risk of thermal runaway; avoided.
3. **Light**: photons create electron–hole pairs at the junctions. Used on purpose in light-activated SCRs (LASCRs).
4. **High voltage**: $V_{AK} > V_{BO}$ → avalanche → regenerative turn-on. Can be destructive; avoided.
5. **dv/dt**: J2 is a capacitance $C_{J2}$. A fast-rising $V_{AK}$ drives a charging current through it,
$$i_{J2} = \frac{d(q_{J2})}{dt} = \frac{d}{dt}(C_{J2}V_{J2}) = V_{J2}\frac{dC_{J2}}{dt} + C_{J2}\frac{dV_{J2}}{dt}$$
which acts like a gate current and can fire the device unintentionally. Datasheets give a maximum dv/dt → protect with a snubber (§6).

## 4. Turn-on and turn-off times (Rev. slides 10–11)

**Turn-on time** $t_{on} = t_d + t_r$, measured from the gate signal:
- **delay time $t_d$**: from $0.1I_G$ (10 % of gate current) to $0.1I_T$ (10 % of the on-state current)
- **rise time $t_r$**: anode current from $0.1I_T$ to $0.9I_T$

**Gate pulse rules:**
- The pulse width $t_G$ must outlast the time for the anode current to reach $I_L$; in practice $t_G > t_{on}$.
- Remove the gate signal once the device is on (a continuous gate current only adds gate-junction loss).
- **No gate signal while reverse biased**: it raises the leakage and can destroy the device.

**Turn-off:** bring the anode current below $I_H$ and keep it there long enough for the excess carriers in the four layers to be swept out or recombine.
- **Turn-off time** $t_q = t_{rr} + t_{rc}$ (reverse recovery time + recombination time): the minimum interval between the on-state current reaching zero and the instant the thyristor can block **forward** voltage again without turning on. The circuit must keep the device reverse-biased (or at least not forward-biased) for longer than $t_q$ (the "circuit turn-off time" $t_c > t_q$).
- **Reverse recovered charge $Q_{RR}$**: the charge removed during turn-off (same idea as a diode, Topic 2).
- Typical $t_q$: 50–100 µs for phase-control SCRs, 5–50 µs for fast (inverter) thyristors, 3–5 µs for asymmetric ones.
- Two ways to get the current to zero (lecture slide 14): **line (natural) commutation** — the AC supply reverses; **forced commutation** — an auxiliary circuit (e.g. a charged capacitor switched across the device by T2) forces it.

## 5. The thyristor family (Rev. slides 12–20) — 2022 Q5c

| Device | Terminals / symbol idea | Turn on | Turn off | Conducts | Typical use |
|---|---|---|---|---|---|
| **SCR** (phase-control thyristor) | A, K, G | positive gate pulse | only when $i < I_H$ (line commutation), $t_q$ 50–100 µs | one direction, blocks both | line-frequency rectifiers, HVDC; $V_T$ ≈ 1.15 V (600 V) – 2.5 V (4 kV) |
| **TRIAC** | MT1, MT2, G | **positive or negative** gate pulse (G vs MT1), either polarity of $V_{MT2-MT1}$ | at current zero | **both directions** (two antiparallel SCRs, one gate) | AC phase control: dimmers, heaters, small motors |
| **DIAC** | MT1, MT2, **no gate** | when $|V|$ exceeds the avalanche **breakover** voltage, either polarity | when current falls | both directions | trigger device for TRIAC gates (sharp turn-on pulse) |
| **GTO** | A, K, G | positive gate pulse | **negative gate pulse** (non-latching in that sense); needs a large turn-off gate current | one direction | forced-commutation converters without commutation circuits; high-power inverters |
| BCT | two gates | either gate for its direction | line commutation | both | static VAR compensators, soft starters (6.5 kV / 1.8 kA) |
| ASCR (fast/asymmetric) | A, K, G | gate | fast $t_q$ 3–50 µs | one, little reverse blocking (≈10 V) | inverters, choppers with forced commutation |
| LASCR | light-triggered | light on the wafer (< 100 mW) | line commutation | one | HVDC valves (galvanic isolation of the trigger) |
| RCT | SCR + antiparallel diode | gate | line/forced | forward controlled, reverse always conducts | inverters with inductive loads; reverse blocking only 30–40 V |
| MTO / ETO | GTO + MOSFET(s) | gate | MOSFET diverts the cathode current → fast, low storage loss | one | 1–20 MVA, up to 10 kV / 4 kA |

GTO advantages listed on the slide: no commutation components (cost, weight, volume), less acoustic/EMI noise (no commutation chokes), faster turn-off → higher switching frequency, better efficiency; vs. BJTs: higher blocking voltage, high surge-to-average current ratio (≈10:1), high on-state gain (≈600), short pulsed gate signal.

## 6. Protection (Rev. slides 21–22)

### 6.1 di/dt protection: series inductor

At turn-on the conduction starts near the gate and needs time to spread over the whole junction. If the anode current rises faster than the conducting area spreads, the current density at the first spot is huge → local **hot spot** → failure. A series inductance $L_s$ limits the rate of rise:

$$\frac{di}{dt} = \frac{V_s}{L_s}$$

($V_s$ = the voltage across $L_s$ right after turn-on, i.e. the supply voltage.) Pick $L_s \ge V_s/(di/dt)_{max}$ from the datasheet.

### 6.2 dv/dt protection: RC snubber across the thyristor

A capacitor $C_s$ across the thyristor slows the voltage rise; a series resistor $R_s$ limits the capacitor's **discharge** current into the thyristor when it next turns on. For a step $V_s$ applied through the snubber (time constant $\tau = R_sC_s$; with the load R in the charging path it is $(R_s + R)C_s$):

$$v_{AK}(t) = V_s\left(1 - e^{-t/\tau}\right),\qquad \frac{dv}{dt} \approx \frac{0.632\,V_s}{\tau} = \frac{0.632\,V_s}{R_sC_s},\qquad R_s = \frac{V_s}{I_{TD}}$$

- $I_{TD}$ = allowed discharge current of $C_s$ into the thyristor at turn-on. With a split resistor ($R_1$ in parallel with a diode $D_s$ for fast charging, $R_2$ for discharge, slide 22 circuit d): $I_{TD} = V_s/(R_1 + R_2)$.
- With load or stray inductance L the snubber forms a series RLC; choose the damping
$$\delta = \frac{\alpha}{\omega_0} = \frac{R_s + R}{2}\sqrt{\frac{C_s}{L_s + L}}$$
(α = damping factor, $\omega_0$ = resonant frequency), usually δ ≈ 0.5–1 so the voltage does not ring above $V_s$.
- Snubber loss: $C_s$ is charged and discharged every cycle → $P_s \approx \frac12C_sV_s^2f_s$ in $R_s$.

**Example (own numbers):** $V_s$ = 200 V, max dv/dt = 100 V/µs, discharge current ≤ 100 A → $R_s$ = 200/100 = **2 Ω**, $\tau = 0.632\cdot200/100$ V/µs = 1.264 µs → $C_s = \tau/R_s$ = **0.632 µF**; at $f_s$ = 2 kHz, $P_s = \frac12\cdot0.632\,\mu\text{F}\cdot200^2\cdot2000$ = **25.3 W**.

### 6.3 The 2022 Q5d circuit

Supply $V_s$ → series **$L_s$** → thyristor **$T_1$** → load, with **$R_2$–$C_2$** in series across the load side and a freewheeling diode **$D_m$** across the load (this is the di/dt-protection figure, Rev. slide 22).

Function, part by part:
- **$L_s$** limits the rate of rise of the anode current when $T_1$ fires: di/dt = $V_s/L_s$ (hot-spot protection, §6.1).
- **$D_m$** gives the (inductive) load current a path when $T_1$ turns off, so the load and $L_s$ energy does not force a large voltage across $T_1$, and the load current keeps flowing (freewheeling).
- **$R_2$–$C_2$** is an RC snubber: it limits dv/dt at the load node / across $D_m$ and $T_1$ when $T_1$ turns off or $D_m$ recovers, and damps the ringing of $L_s$ with the device capacitances ($R_2$ sets the damping, §6.2).
- Operation: $T_1$ fires → current ramps at $V_s/L_s$ into the load and $C_2$; $T_1$ turns off (current < $I_H$) → load current freewheels through $D_m$, the snubber absorbs the voltage transient.

> [!note] Assumption
> The figure is drawn as in Rashid's di/dt-protection figure without explanation on the slide; the $R_2$–$C_2$ role above (snubber/damping) is the standard reading. If the examiner expects only "di/dt protection", the $L_s$ and $D_m$ points are the core.

## 7. Firing circuits (lecture slide 27)

The gate must be driven **isolated** from the power circuit (the cathode of an upper thyristor floats at line potential). Four circuits on the slide:
- **(a) short pulse**: transistor Q1 switches a **pulse transformer** (N1:N2), $D_m$ across the primary resets the core; the secondary gives a short gate pulse.
- **(b) long pulse**: same, with an RC on the base so the pulse lasts longer (for inductive loads where the current rises slowly to $I_L$).
- **(c) opto-isolated**: an LED drives a **photo-SCR** $T_1$, which fires the main thyristor through $R_g$.
- **(d) pulse train**: an oscillator ANDed with the firing command gives a train of short pulses through the pulse transformer — keeps re-firing until the device latches, without saturating the transformer.

## 8. Controlled rectifiers: overview (Rev. slides 24–25)

| Type | Built from | Quadrants | Notes |
|---|---|---|---|
| **Semiconverter** | 2 thyristors + 2 diodes (or thyristors + freewheel diode) | 1 ($V_{dc} \ge 0$, $I_{dc} \ge 0$) | cannot invert; better PF |
| **Full converter** | 4 thyristors (1-ph) / 6 (3-ph) | 2 ($V_{dc}$ ±, $I_{dc}$ +) | rectifier for α < 90°, inverter for α > 90° (with a source E on the DC side) |
| **Dual converter** | two full converters back to back | 4 | for reversible DC drives |

All are **line commutated**: the thyristors turn off because the AC supply reverses (or because the next thyristor fires and reverse-biases them).

## 9. Single-phase full converter (Rev. slides 26–31, lecture slides 31–36)

Bridge of four thyristors: **T1, T2** fired together at ωt = α; **T3, T4** at ωt = π + α. Supply $v_s = V_m\sin\omega t$, $V_m = \sqrt2V_s$.

### 9.1 Resistive load (L = 0, E = 0) — 2022 Q5f, 2023 Q3d(ii)

With R only, the current is $v_0/R$ and stops at every zero crossing, so each pair conducts from its firing angle until the voltage zero:
- 0 → α: nothing conducts, $v_0 = 0$
- α → π: T1, T2 on, $v_0 = v_s$
- π → π + α: nothing, $v_0 = 0$
- π + α → 2π: T3, T4 on, $v_0 = -v_s$

So $v_0$ = full-wave rectified sine with the first α of each half chopped off. (Rev. slide 30 derives it step by step.)

$$V_{dc} = \frac{1}{2\pi}\left(\int_\alpha^\pi V_m\sin\theta\,d\theta + \int_{\pi+\alpha}^{2\pi}-V_m\sin\theta\,d\theta\right) = \frac{V_m}{\pi}(1 + \cos\alpha)$$

$$V_{rms} = V_s\sqrt{\frac{1}{\pi}\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)}$$

| | **2022 Q5f: α = 30°** | **2023 Q3d(ii): α = 45°** |
|---|---|---|
| $V_m$ | 311.13 V | 311.13 V |
| $V_{dc}$ | **184.80 V** | **169.06 V** |
| $I_{dc} = V_{dc}/R$ | 18.48 A | 16.91 A |
| $V_{rms}$ | 216.81 V | 209.77 V |
| $I_{rms}$ | 21.68 A | 20.98 A |
| $P = V_{rms}^2/R$ | 4700 W | 4400 W |
| PF = $P/(V_sI_{rms})$ | 0.985 | 0.953 |
| per thyristor: $I_{T(av)}$, $I_{T(rms)}$ | 9.24 A, 15.33 A | 8.45 A, 14.83 A |

Assumptions: $V_s$ = 220 V is the **rms secondary** voltage (transformer ratio not given → 1:1), ideal thyristors.

**Sketch for the exam:** two cycles of $v_s$ (peak 311 V); $v_0$ zero from 0 to α, then follows $v_s$ down to 0 at π, zero again to π + α, then follows $-v_s$; at α = 45° the jump at the firing instant is $V_m\sin45°$ = 220 V (at 30°: 155.6 V). $i_0 = v_0/R$, same shape, peak 31.1 A.

### 9.2 Highly inductive load, continuous current (Rev. slides 26–29)

With a large L the load current $I_a$ is continuous. T1/T2 keep conducting **past π** (L drives them) until T3/T4 are fired at π + α and reverse-bias them (line commutation). So $v_0 = v_s$ from α to π + α — including a negative stretch from π to π + α:

$$V_{dc} = \frac{2}{2\pi}\int_\alpha^{\pi+\alpha}V_m\sin\omega t\,d(\omega t) = \frac{2V_m}{\pi}\cos\alpha,\qquad V_n = \frac{V_{dc}}{V_{dm}} = \cos\alpha \;\;(V_{dm} = 2V_m/\pi)$$

$$V_{rms} = \sqrt{\frac{2}{2\pi}\int_\alpha^{\pi+\alpha}V_m^2\sin^2\omega t\,d(\omega t)} = \frac{V_m}{\sqrt2} = V_s$$

**Rectification and inversion:** from α to π, $v_s$ and $i_s$ are both positive → power flows supply → load (**rectification**). From π to π + α, $v_s < 0$ while $i_s > 0$ → power flows load → supply (**inversion**). Average: α < 90° → $V_{dc} > 0$ (rectifier), α > 90° → $V_{dc} < 0$ (inverter, needs an active source E on the DC side to keep the current going). Current direction never changes → **two-quadrant** operation (+V/+I and −V/+I).

**Input current**: a square wave $\pm I_a$, shifted by α behind $v_s$:

$$i_s(t) = \sum_{n=1,3,5}\frac{4I_a}{n\pi}\sin(n\omega t - n\alpha),\qquad I_{sn} = \frac{4I_a}{\sqrt2\,n\pi} = \frac{0.9003\,I_a}{n},\qquad I_s = I_a$$

$$HF = \sqrt{(I_s/I_{s1})^2 - 1} = 48.34\,\%,\qquad DF = \cos\phi_1 = \cos(-\alpha) = \cos\alpha,\qquad PF = \frac{I_{s1}}{I_s}\cos\alpha = \frac{2\sqrt2}{\pi}\cos\alpha = 0.9003\cos\alpha$$

The displacement angle is **−α** (current lags by α): the PF falls as you phase back. That is the big drawback of phase control.

**Assignment 7.1** (120 V, 50 Hz, unity ratio, α = π/3): $V_{dc}$ = **54.02 V**, $V_n$ = **0.5**, $V_{rms}$ = **120 V**, HF = **48.34 %**, DF = **0.5**, PF = **0.45 (lagging)**. (Rashid's 60 Hz version gives the same numbers: the frequency does not enter.) Input current Fourier series: $i_s = \frac{4I_a}{\pi}\left[\sin(\omega t - \tfrac\pi3) + \tfrac13\sin3(\omega t - \tfrac\pi3) + \dots\right]$.

**2022 Q6c** (single-phase full converter, 220 V 50 Hz supply, **transformer 2:1**, α = π/4, ripple-free $I_a$):

| | $V_s$ = 110 V (2:1 step-down, **assumed**) | if read as 1:2 (440 V) | if the 220 V is already the secondary |
|---|---|---|---|
| (1) $V_{dc} = \frac{2\sqrt2V_s}{\pi}\cos\alpha$ | **70.03 V** | 280.11 V | 140.06 V |
| (2) $V_{rms} = V_s$ | **110 V** | 440 V | 220 V |
| (3) HF | **48.34 %** | same | same |
| (4) DF = cos α | **0.7071** | same | same |
| (5) PF = 0.9003 cos α | **0.6366** (lagging) | same | same |

> [!warning] State the transformer assumption
> "Turns ratio 2:1" = primary:secondary, so the secondary is 220/2 = 110 V rms. HF, DF and PF do not depend on it (they are shape factors), only $V_{dc}$ and $V_{rms}$ do. If the question meant the factors at the **primary**, they are the same too (an ideal transformer only scales the square wave).

### 9.3 RL + E load (lecture slides 35–36, Rev. A7.2)

Mode 1 ($\alpha \le \omega t \le \pi + \alpha$), T1/T2 on:

$$L\frac{di_L}{dt} + Ri_L + E = |\sqrt2V_s\sin\omega t|,\qquad Z = \sqrt{R^2 + (\omega L)^2},\quad \theta = \tan^{-1}\frac{\omega L}{R}$$

$$i_L = \frac{\sqrt2V_s}{Z}\sin(\omega t - \theta) - \frac ER + \left[I_{Lo} + \frac ER - \frac{\sqrt2V_s}{Z}\sin(\alpha - \theta)\right]e^{(R/L)(\alpha/\omega - t)}$$

($I_{Lo}$ = current at ωt = α.) **Continuous**, steady state $i_L(\pi + \alpha) = I_{Lo}$:

$$\boxed{I_{Lo} = \frac{\sqrt2V_s}{Z}\;\frac{-\sin(\alpha - \theta) - \sin(\alpha - \theta)e^{-(R/L)(\pi/\omega)}}{1 - e^{-(R/L)(\pi/\omega)}} - \frac ER}\qquad (I_{Lo} \ge 0)$$

$$I_A = \frac{1}{2\pi}\int_\alpha^{\pi+\alpha}i_L\,d(\omega t),\quad I_R = \sqrt{\frac{1}{2\pi}\int_\alpha^{\pi+\alpha}i_L^2\,d(\omega t)},\quad I_{rms} = \sqrt2\,I_R,\quad I_{dc} = 2I_A$$

($I_A$, $I_R$ = average and rms **thyristor** current.) Short-cut while continuous: $I_{dc} = \left(\frac{2\sqrt2V_s}{\pi}\cos\alpha - E\right)/R$.

**Critical delay angle** (boundary, $I_{Lo} = 0$), with $x = E/(\sqrt2V_s)$:

$$\alpha_c = \theta - \sin^{-1}\left[\frac{1 - e^{-\pi/\tan\theta}}{1 + e^{-\pi/\tan\theta}}\;\frac{x}{\cos\theta}\right]$$

For α > $\alpha_c$ the current becomes discontinuous (zero for part of each half cycle), the formulas above no longer hold, and the conduction end β must be found numerically.

**Assignment 7.2** (L = 6.5 mH, R = 0.5 Ω, E = 10 V, $V_s$ = 120 V, α = 60°):

| | **50 Hz (the assignment)** | 60 Hz (Rashid's example, check) |
|---|---|---|
| Z, θ | 2.102 Ω, 76.24° | 2.501 Ω, 78.47° |
| (a) $I_{Lo}$ | **41.57 A** | 49.34 A ✓ |
| (b) $I_A$ | **44.02 A** | 44.02 A ✓ |
| (c) $I_R$ | **64.32 A** | 63.70 A ✓ |
| (d) $I_{rms}$ | **90.96 A** | 90.08 A ✓ |
| (e) $I_{dc}$ | **88.04 A** | 88.04 A ✓ |
| (f) $\alpha_c$ | **71.03°** | 73.23° ✓ |

α = 60° < $\alpha_c$, so the continuous formulas are valid. The 60 Hz column matches the book's printed answers.

## 10. Semiconverter (Rashid §10.3; only named on the slides)

Replace T3/T4 (or the lower pair) by diodes, or add a freewheeling diode across the load. During π → π + α the load current freewheels through the diodes instead of being pushed back into the supply, so $v_0$ is never negative:

$$V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha),\qquad V_{rms} = \frac{V_m}{\sqrt2}\sqrt{\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)}$$

(the same formulas as the full converter with R load, §9.1). One quadrant only (no inversion), but a better displacement factor ($\cos(\alpha/2)$ instead of $\cos\alpha$).

## 11. Single-phase dual converter (lecture slides 37–38)

Two full converters back to back across the load: converter 1 gives $V_{dc1} = \frac{2V_m}{\pi}\cos\alpha_1$, converter 2 $V_{dc2} = \frac{2V_m}{\pi}\cos\alpha_2$. One rectifies, the other inverts, with equal and opposite averages:

$$V_{dc1} = -V_{dc2}\;\Rightarrow\;\cos\alpha_2 = -\cos\alpha_1 = \cos(\pi - \alpha_1)\;\Rightarrow\;\alpha_2 = \pi - \alpha_1$$

The averages match but the **instantaneous** voltages do not, so a **circulating current** flows between the converters (not through the load). It is limited by a circulating-current reactor $L_r$:

$$i_r = \frac{1}{\omega L_r}\int_{2\pi - \alpha_1}^{\omega t}(v_{o1} + v_{o2})\,d(\omega t) = \frac{2V_m}{\omega L_r}(\cos\alpha_1 - \cos\omega t)$$

peak (at ωt = π) $\frac{2V_m}{\omega L_r}(1 + \cos\alpha_1)$. Result: **four-quadrant** operation (reversible DC motor drives).

> [!bug] Slide 38's integration limits change between lines
> The first line integrates from $\pi - \alpha_1$, the second from $2\pi - \alpha_1$. Only the second is consistent with the final result: $\int_{2\pi-\alpha_1}^{\omega t}\sin\theta\,d\theta = \cos\alpha_1 - \cos\omega t$, doubled → $\frac{2V_m}{\omega L_r}(\cos\alpha_1 - \cos\omega t)$. Use the final line.

## 12. Three-phase full and dual converters (lecture slides 39–41)

Six thyristors in a bridge, fired at 60° intervals in the order T1…T6, each conducting 120°; output = the line voltages, each delayed by α (fired α after its natural commutation point at ωt = π/6 for $v_{ab}$). With $V_m$ = peak **phase** voltage:

$$V_{dc} = \frac3\pi\int_{\pi/6+\alpha}^{\pi/2+\alpha}\sqrt3V_m\sin\left(\omega t + \frac\pi6\right)d(\omega t) = \frac{3\sqrt3V_m}{\pi}\cos\alpha,\qquad V_n = \frac{V_{dc}}{V_{dm}} = \cos\alpha,\; V_{dm} = \frac{3\sqrt3V_m}{\pi}$$

$$V_{rms} = \sqrt3V_m\sqrt{\frac12 + \frac{3\sqrt3}{4\pi}\cos2\alpha}$$

(α = 0: 1.654 $V_m$ / 1.655 $V_m$ = the diode bridge; α = 60°: 0.827 $V_m$ / 0.938 $V_m$.) Ripple at 6f, input line current = 120° blocks of $\pm I_a$ (highly inductive load), PF = $\frac3\pi\cos\alpha$ = 0.955 cos α. Up to ~120 kW, two-quadrant.

**Three-phase dual converter**: two such bridges back to back with $\alpha_2 = \pi - \alpha_1$ and circulating-current inductors $L_r/2$; four-quadrant drives up to ~2000 kW.

## On the exam

| Exam question | Section |
|---|---|
| **2023 Q3d(i)** how a controlled rectifier gives different DC levels | §9.1–9.2 (model answer below) |
| **2023 Q3d(ii)** waveform, α = 45°, 220 V, R = 10 Ω | §9.1: $V_{dc}$ 169.1 V, $V_{rms}$ 209.8 V, $I_{dc}$ 16.9 A |
| **2023 Q4d** / **2022 Q5a** thyristor operation vs diode | §1–2, §4 |
| **2022 Q5b** turn-on mechanisms | §3 |
| **2022 Q5c** SCR / TRIAC / DIAC / GTO | §5 table |
| **2022 Q5d** circuit with $L_s$, $T_1$, $R_2C_2$, $D_m$ | §6.3 |
| **2022 Q5e** = 2023 Q3d(i) | §9 |
| **2022 Q5f** α = 30° waveform | §9.1: $V_{dc}$ 184.8 V, $V_{rms}$ 216.8 V, $I_{dc}$ 18.5 A |
| **2022 Q6c** $V_{dc}$, $V_{rms}$, HF, DF, PF at α = π/4, 2:1 | §9.2: 70.03 V, 110 V, 48.34 %, 0.707, 0.637 |

**Model answer outlines:**
- *Thyristor vs diode (2022 Q5a, 2023 Q4d):* both pnp(n) devices that conduct anode→cathode and block reverse voltage. A diode (pn, one junction) turns on as soon as it is forward biased. A thyristor (pnpn, three junctions, J2 blocking) also blocks **forward** voltage until a gate pulse injects current; the two-transistor feedback ($\alpha_1 + \alpha_2 \to 1$) then latches it on (anode current must exceed $I_L$). It stays on without gate current and turns off only when the current falls below $I_H$ for longer than $t_q$ (line/forced commutation). So the thyristor adds **controlled turn-on** (the firing angle) but has **no controlled turn-off**; on-state drop ≈ 1–2 V, like a diode.
- *Different DC levels (2023 Q3d(i), 2022 Q5e):* each thyristor pair is fired α after its natural conduction point. Larger α → less of each half-sine reaches the load → lower average. R load: $V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha)$, from $2V_m/\pi$ (α = 0) down to 0 (α = π). Highly inductive load: $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$, from $+2V_m/\pi$ to $-2V_m/\pi$; α > 90° gives inversion (energy from E back to the AC grid), two-quadrant operation. Changing α needs only the timing of the gate pulses (synchronised to the supply zero crossings).
- *Mechanisms to turn on (2022 Q5b):* gate current (normal), thermal, light, forward voltage above $V_{BO}$, dv/dt. Only gate and (in LASCRs) light are intended.
