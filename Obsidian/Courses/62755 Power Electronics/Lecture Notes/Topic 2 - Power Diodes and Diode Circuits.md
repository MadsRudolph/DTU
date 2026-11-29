---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
lecture: 2
topic: "Power diodes: Shockley equation, regions, Von/Ron, reverse recovery with softness factor, diode types (general purpose, fast recovery, Schottky, SiC), series and parallel diodes, diode-switched RC, RL, LC, RLC loads, freewheeling diode"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, diodes, reverse-recovery]
---

# Topic 2 — Power Diodes and Diode Circuits

> [!info] Sources
> Revision deck [[Courses/62755 Power Electronics/_Learn/Revision/Part 2.pdf|Part 2]] (33 slides; its assignments are numbered 2.1–2.5), `Slides/Lecture 2 Power diodes.pdf` (45 slides; the same problems numbered 1.1–1.5, plus diode types and SiC), and the group's Assignment 1 report `Exercises/Assignment 1.pdf` (28-Sep-2026). All problems are Rashid (4th ed.) ch. 2 examples. Every number below was recomputed in Python on 29-Nov.

## The one idea

A diode is a **one-way valve for current** that you cannot command: it turns on by itself when the anode gets more positive than the cathode, and turns off by itself when its current tries to reverse. Two non-idealities matter in power circuits: the **forward drop** (≈ 0.7–1.5 V, causes conduction loss) and **reverse recovery** (stored charge makes it conduct backwards for a moment at turn-off, causing loss, spikes and EMI). The diode-switched RC/RL/LC/RLC circuits are the warm-up for every converter: the diode decides *when* a circuit's natural response stops.

```mermaid
flowchart LR
    A["Shockley equation<br/>I_D = I_S(e^(V_D/nV_T) - 1)"] --> B["Linear model<br/>V_on + R_on"]
    A --> C["Reverse recovery<br/>t_rr, I_RR, Q_RR"]
    C --> D["Diode types<br/>general, fast, Schottky, SiC"]
    B --> E["Series / parallel<br/>sharing R, C, L"]
    E --> F["Switched RC, RL, LC, RLC<br/>diode ends the transient"]
    F --> G["Freewheeling diode<br/>path for inductor current"]
```

## 1. The diode equation (slides 3–8)

$$I_D = I_S\left(e^{V_D/(nV_T)} - 1\right), \qquad V_T = \frac{kT}{q}$$

| Symbol | Meaning | Typical value |
|---|---|---|
| $I_D$ | diode current (anode → cathode) | A |
| $V_D$ | diode voltage, anode positive w.r.t. cathode | V |
| $I_S$ | leakage or reverse saturation current | $10^{-6}$ to $10^{-15}$ A |
| $n$ | emission coefficient (ideality factor) | 1 (Ge) … 2 (Si theory), 1.1–1.8 for real Si |
| $V_T$ | thermal voltage | 25.7 mV at 25 °C |
| $k$ | Boltzmann's constant | $1.3806\cdot10^{-23}$ J/K |
| $q$ | electron charge | $1.6022\cdot10^{-19}$ C |
| $T$ | junction temperature in kelvin ($T = 273 + °C$) | K |

At 25 °C: $V_T = 1.3806\cdot10^{-23} \cdot 298/1.6022\cdot10^{-19} = 25.7$ mV.

**Three regions:**
- **Forward biased** ($V_D > 0$): tiny current below the threshold (cut-in, turn-on) voltage $V_{TD}$ ≈ 0.7 V, then the current shoots up. Already at $V_D = 0.1$ V, $e^{0.1/0.0257} = 48.96$, so $I_D = 47.96\,I_S$ and the "−1" can be dropped: $I_D \approx I_S e^{V_D/nV_T}$.
- **Reverse biased** ($V_D < 0$, from about −0.1 V): $I_D \approx -I_S$, constant and tiny.
- **Breakdown** ($V_D < -V_{BR}$, often > 1000 V for power diodes): the reverse current rises sharply. Not destructive as long as the power stays inside the data-sheet "safe level".

> [!example] Example 2.1 (slide 8): $V_D = 1.2$ V at $I_D = 300$ A, $n = 2$, $V_T = 25.7$ mV
> $I_S = I_D/(e^{V_D/nV_T} - 1) = 300/(e^{23.35} - 1) = $ **2.18 × 10⁻⁸ A** (the book prints about 2.17 × 10⁻⁸ A from rounding the exponent).

### 1.1 From the exponential to a linear model: $V_{on}$ and $R_{on}$ (2022 Q1d)

In converter calculations the diode is replaced by a **voltage source $V_{on}$ in series with a resistance $R_{on}$**:

$$v_D \approx V_{on} + R_{on}\,i_D \qquad (i_D > 0)$$

- $V_{on}$ — the knee (threshold) voltage where the line meets the voltage axis
- $R_{on}$ — the slope of the straight line, $\Delta V/\Delta I$ in the conducting region

The exponential has no single straight part, so **$V_{on}$ and $R_{on}$ depend on which current range you linearise over. State that assumption.** Two standard ways:

1. **Secant through two table points in the conducting region** (what the exam table invites): $R_{on} = \dfrac{V_2 - V_1}{I_2 - I_1}$, $V_{on} = V_1 - R_{on}I_1$.
2. **Tangent at an operating current $I_Q$**: differentiating the equation, $r_d = \dfrac{dV_D}{dI_D} = \dfrac{nV_T}{I_Q}$ and $V_{on} = V_Q - nV_T$.

> [!example] 2022 Q1d: $n = 1$, $I_S = 10^{-15}$ A, $V_T = 25$ mV
>
> | $V$ / V | 0 | 0.2 | 0.4 | 0.6 | 0.8 | 1.0 |
> |---|---|---|---|---|---|---|
> | $I$ / A | 0 | 2.98 × 10⁻¹² | 8.89 × 10⁻⁹ | 2.65 × 10⁻⁵ | 0.0790 | 235.4 |
>
> (Extra points for the plot: 0.7 V → 1.45 mA, 0.75 V → 10.7 mA, 0.9 V → 4.31 A.) Plotted on linear axes, the curve is flat at zero up to about 0.75 V and then almost vertical: the classic knee.
> - **Secant 0.8 → 1.0 V:** $R_{on} = 0.2/(235.4 - 0.079) = $ **0.85 mΩ**, $V_{on} = 0.8 - 0.079 \cdot 0.00085 \approx $ **0.80 V**.
> - Tangent at 1.0 V (235 A): $r_d = 0.025/235.4 = 0.106$ mΩ, $V_{on} = 0.975$ V. Tangent at a more realistic 10 A ($V_Q = 0.921$ V): $r_d = 2.5$ mΩ, $V_{on} = 0.896$ V.
> - **Answer to write:** $V_{on} \approx 0.8$ V (the knee: the current goes from µA to amps between 0.6 and 0.8 V), $R_{on}$ in the sub-milliohm range from the 0.8–1.0 V secant; then remark that a real power diode has a much larger $R_{on}$ (bulk and contact resistance, which the Shockley equation leaves out), and that a smaller $I_S$ or larger $n$ moves the knee up.

## 2. Reverse recovery (slides 9–11)

While a diode conducts, minority carriers are stored in the junction and the bulk. When the current is forced to reverse, those carriers must be swept out or recombine before the diode can block, so **the current overshoots into the negative** before it returns to zero.

```mermaid
xychart-beta
    title "Soft recovery, 2023 Q1d numbers (t in µs, i in A)"
    x-axis "t (µs)" [0, 1, 2, 3, 4, 5, 6, 7]
    y-axis "i_D (A)" -350 --> 100
    line [0, -80, -160, -240, -320, -160, 0, 0]
```

(Time zero is where the forward current crosses zero. Before that, the current falls from $I_F$ at the same $di/dt$.)

$$t_{rr} = t_a + t_b, \qquad I_{RR} = t_a\frac{di}{dt}, \qquad SF = \frac{t_b}{t_a}$$

$$Q_{RR} = Q_1 + Q_2 \approx \tfrac12 I_{RR}t_a + \tfrac12 I_{RR}t_b = \tfrac12 I_{RR}t_{rr}$$

| Symbol | Meaning |
|---|---|
| $t_{rr}$ | reverse recovery time: from the zero crossing of the current until the reverse current has decayed to 25 % of its peak ($0.25 I_{RR}$) |
| $t_a$ | storage time in the junction: zero crossing → reverse peak |
| $t_b$ | storage time in the bulk: reverse peak → 0.25 $I_{RR}$ |
| $di/dt$ | rate of fall of the forward current (set by the circuit, usually $V/L_{stray}$) |
| $I_{RR}$ | peak reverse recovery current |
| $Q_{RR}$ | reverse recovery (stored) charge = area of the negative triangle |
| $SF$ | softness factor; $SF = 1$ is soft recovery ($t_a = t_b$), $SF \ll 1$ is abrupt (snappy) recovery with big $L\,di/dt$ spikes |

**If $t_b$ is negligible** ($t_{rr} \approx t_a$, the slide's simplification):

$$I_{RR} \cong \frac{2Q_{RR}}{t_{rr}}, \qquad t_{rr} \cong \sqrt{\frac{2Q_{RR}}{di/dt}}, \qquad I_{RR} = \sqrt{2Q_{RR}\frac{di}{dt}}, \qquad Q_{RR} = \tfrac12\frac{di}{dt}t_{rr}^2$$

**With a given softness factor** (no simplification): $t_a = \dfrac{t_{rr}}{1 + SF}$, $t_b = \dfrac{SF\,t_{rr}}{1 + SF}$, then $I_{RR} = t_a\,di/dt$ and $Q_{RR} = \tfrac12 I_{RR}t_{rr}$.

> [!example] Example 2.2 (slide 11): $t_{rr} = 3$ µs, $di/dt = 30$ A/µs (simplified formulas)
> $Q_{RR} = \tfrac12 \cdot 30\cdot10^6 \cdot (3\cdot10^{-6})^2 = $ **135 µC**, $I_{RR} = \sqrt{2 \cdot 135\cdot10^{-6} \cdot 30\cdot10^6} = $ **90 A**. Matches Rashid.

> [!example] 2023 Q1d: $t_{rr} = 6$ µs, $di/dt = 80$ A/µs, $SF = 0.5$
> - $t_a = 6/1.5 = 4$ µs, $t_b = 2$ µs
> - (i) $I_{RR} = 4\cdot10^{-6} \cdot 80\cdot10^6 = $ **320 A**
> - (ii) $Q_{RR} = \tfrac12 \cdot 320 \cdot 6\cdot10^{-6} = $ **960 µC** ($Q_1 = 640$ µC in $t_a$, $Q_2 = 320$ µC in $t_b$)
> - (iii) the plot is the chart above: linear fall at 80 A/µs through zero to −320 A at 4 µs, then recovery back to (about) zero by 6 µs
> - For comparison, ignoring SF ($t_a \approx t_{rr}$) would give 480 A and 1440 µC: the question gives SF precisely so you do not do that.
>
> **Assumption to state:** $SF = t_b/t_a$ (Rashid's definition) and $t_b$ ends at zero current (triangle approximation, so $Q_{RR} = \tfrac12 I_{RR}t_{rr}$).

**(iv) / 2022 Q1e — why recovery time matters:**
- During $t_{rr}$ the diode conducts **backwards while it already has reverse voltage across it**: that is recovery loss, $\approx Q_{RR}V_R f_s$, which grows with switching frequency.
- The reverse current flows through the **switch that is turning on** (e.g. the MOSFET in a buck when the freewheeling diode recovers), adding $I_{RR}$ to its turn-on current peak and loss.
- An abrupt end of $I_{RR}$ (low SF) gives $L\,di/dt$ voltage spikes and ringing: overvoltage stress and EMI. Needs a snubber.
- It sets the **maximum switching frequency**: $t_{rr}$ must be small compared with the period. Hence fast-recovery, Schottky or SiC diodes in choppers and inverters, while slow general-purpose diodes are fine for 50 Hz rectifiers.

## 3. Diode types (Lecture 2 slides 13–18)

| Type | $t_{rr}$ | Ratings | Where |
|---|---|---|---|
| General purpose (standard) | ≈ 25 µs | up to 6000 V, 4500 A | line-frequency rectifiers, where recovery does not matter; stud or press-pack (hockey puck) packages |
| Fast recovery | < 5 µs (epitaxial down to 50 ns) | up to 6000 V, 1100 A (slide 13), 50 V–3 kV | DC-DC and DC-AC converters; recovery controlled by platinum/gold diffusion |
| Schottky (metal–semiconductor) | ns, practically none: majority carriers only | ≤ 100 V, 1–400 A | low-voltage high-current supplies; low forward drop but higher leakage (lower drop ↔ more leakage) |
| SiC Schottky | no reverse recovery, $Q_{RR}$ ≈ 21 nC (600 V/6 A), 23 nC (600 V/10 A) | 600 V+ | high-frequency, high-efficiency converters; switching independent of temperature |

(GaN is mentioned on the SiC slide as the next generation: higher breakdown strength, faster, better thermal conductivity. See [[Topic 1 - Introduction, Switches, Protection and Losses]] §7.)

## 4. Series-connected diodes (slides 12–15)

Used when one diode cannot block the voltage (HVDC). Forward: same current, nearly the same drop. **Reverse: the same leakage current must flow through both, so the diode with the softer characteristic takes much more of the voltage.** Fix: a resistor across each diode (steady state) and a capacitor across each (transients, limits the rate of rise).

$$I_{S1} + \frac{V_{D1}}{R_1} = I_{S2} + \frac{V_{D2}}{R_2}, \qquad V_{D1} + V_{D2} = V_D$$

With equal $R_1 = R_2 = R$: $V_{D1} = \dfrac{V_D + R(I_{S2} - I_{S1})}{2}$, $V_{D2} = V_D - V_{D1}$.

- $I_{S1}, I_{S2}$ — each diode's reverse leakage current; $V_{D1}, V_{D2}$ — the reverse voltage each one blocks; $R_1, R_2$ — sharing resistors; $V_D$ — total reverse voltage

> [!example] Assignment 2.1 (= Lecture 2's A1.1): $V_D = 5$ kV, $I_{S1} = 30$ mA, $I_{S2} = 35$ mA
> (a) $R = 100$ kΩ: $V_{D1} = (5000 + 10^5 \cdot 0.005)/2 = $ **2750 V**, $V_{D2} = $ **2250 V**.
> (b) For $V_{D1} = V_{D2} = 2500$ V there is one equation in two unknowns: pick one. With $R_1 = 100$ kΩ (Rashid's choice): $2500/R_2 = 2500/10^5 + 0.030 - 0.035$ → $R_2 = $ **125 kΩ**.

> [!bug] Group report (Assignment 1.1 b) prints $R_2 = 998.004$ kΩ for $R_1 = 1$ kΩ
> With $R_1 = 1$ kΩ the equation gives $2500/R_2 = 2.5 + 0.030 - 0.035 = 2.495$ A, so $R_2 = $ **1.002 kΩ**, not 998 kΩ. (And 1 kΩ is a poor choice: 2.5 A through each sharing resistor burns 6 kW.) The rule: from $V/R_1 - V/R_2 = I_{S2} - I_{S1} > 0$, the diode with the **smaller** leakage ($D_1$) gets the **smaller** resistor, so both diode-plus-resistor branches carry the same total current at the same voltage.

## 5. Parallel-connected diodes (slides 16–17)

For more current. Current shares according to the forward drops, which differ slightly, and the diode that gets hotter drops less voltage and takes even more current (thermal runaway). Fixes:
- **Steady state:** small series resistors (lossy) or simply equal lead inductances/lengths.
- **Dynamic:** coupled inductors: if $i_{D1}$ rises, $L_1\,di/dt$ induces an opposite voltage in $L_2$ that pushes current into $D_2$. Bulky, expensive, can make voltage spikes.

## 6. Diode-switched RC, RL, LC and RLC loads (slides 18–29)

Assume an ideal diode ($t_{rr} = 0$, $V_D = 0$) and a DC source $V_s$. The diode only lets the current flow one way, so it **stops the transient at the first current zero**.

### 6.1 RC

$$i(t) = \frac{V_s}{R}e^{-t/RC}, \qquad v_c(t) = V_s\left(1 - e^{-t/RC}\right), \qquad \tau = RC, \qquad \left.\frac{dv_c}{dt}\right|_{t=0} = \frac{V_s}{RC}$$

The current never reaches zero, so the diode never turns off; after $5\tau$ the capacitor sits at $V_s$, storing $\tfrac12 CV_s^2$ (and the resistor has burnt the same amount).

> [!example] Assignment 2.2: $R = 44$ Ω, $C = 0.1$ µF, capacitor pre-charged to $V_{c0} = 220$ V, discharges through $R$ and $D_1$
> (a) $I_{peak} = V_{c0}/R = $ **5 A**; (b) $W_R = \tfrac12 CV_{c0}^2 = $ **2.42 mJ**; (c) $\tau = 4.4$ µs, $v_c(2\,\mu s) = 220e^{-2/4.4} = $ **139.6 V**. Matches the group report and Rashid.

### 6.2 RL

$$V_s = L\frac{di}{dt} + Ri, \qquad i(t) = \frac{V_s}{R}\left(1 - e^{-tR/L}\right), \qquad \left.\frac{di}{dt}\right|_{t=0} = \frac{V_s}{L}, \qquad v_L = V_s e^{-tR/L}$$

$\tau = L/R$; final current $V_s/R$, stored energy $\tfrac12 LI^2$.

> [!example] Assignment 2.3: $V_s = 220$ V, $R = 4$ Ω, $L = 5$ mH, ideal diode
> (a) $I = 220/4 = $ **55 A**; (b) $W = \tfrac12 \cdot 0.005 \cdot 55^2 = $ **7.56 J**; (c) $di/dt(0) = 220/0.005 = $ **44 000 A/s**.
> The group report assumed a 0.7 V diode drop and got 54.83 A, 7.51 J, 43 860 A/s: correct for that assumption, but the course (and Rashid) take the diode as ideal here.

### 6.3 LC

$$V_s = L\frac{di}{dt} + \frac1C\int i\,dt + v_c(0), \qquad \omega_0 = \frac{1}{\sqrt{LC}}$$

With $v_c(0) = 0$, $i(0) = 0$:

$$i(t) = V_s\sqrt{\frac CL}\sin\omega_0 t, \qquad v_c(t) = V_s(1 - \cos\omega_0 t)$$

The current is a half sine; the diode stops it at $t_1 = \pi\sqrt{LC}$, with $v_c = 2V_s$ left on the capacitor (it **charges to twice the supply**: the principle of resonant charging). Peak current $I_p = V_s\sqrt{C/L}$ at $t_1/2$.

With an initial voltage $v_c(0) = V_{c0}$ the same expressions hold with $V_s$ replaced by $V_s - V_{c0}$ in the current, and $v_c(t_1) = 2V_s - V_{c0}$.

> [!example] Assignment 2.4: $C = 20$ µF, $L = 80$ µH, "$V_c(0) = V_{c0} = 220$ V"
> $\omega_0 = 25\,000$ rad/s, $\sqrt{C/L} = 0.5$ S.
> (a) $I_p = 220 \cdot 0.5 = $ **110 A**; (b) $t_1 = \pi\sqrt{LC} = $ **125.66 µs**; (c) the final capacitor voltage depends on how the circuit is read:
> - Rashid's original example: no source, the pre-charged capacitor rings through L and the diode, so it ends at **−220 V** (charge reversal).
> - The group report's reading ($V_s = 220$ V, $v_c(0) = 0$): ends at **+440 V**.
> Same peak current and conduction time either way. State the reading you use.

> [!bug] Revision slide 27 / Lecture 2 slide: Assignment 2.4's figure has a source $V_s$ but the text gives no value for it, only $V_{c0} = 220$ V
> With both $V_s = 220$ V and $V_{c0} = 220$ V no current would flow at all. The intended problem is Rashid's charge-reversal example ($V_s$ absent). Flag the assumption if it comes up.

### 6.4 RLC

$$L\frac{di}{dt} + Ri + \frac1C\int i\,dt + v_c(0) = V_s \;\Rightarrow\; s^2 + \frac RL s + \frac{1}{LC} = 0, \qquad s_{1,2} = -\alpha \pm\sqrt{\alpha^2 - \omega_0^2}$$

$$\alpha = \frac{R}{2L}\ \text{(damping factor)}, \qquad \omega_0 = \frac{1}{\sqrt{LC}}\ \text{(resonant frequency)}, \qquad \omega_r = \sqrt{\omega_0^2 - \alpha^2}\ \text{(ringing, damped frequency)}, \qquad \delta = \frac{\alpha}{\omega_0}$$

| Case | Condition | Response |
|---|---|---|
| Critically damped | $\alpha = \omega_0$ ($R = 2\sqrt{L/C}$) | $i = (A_1 + A_2 t)e^{s_1 t}$ |
| Overdamped | $\alpha > \omega_0$ | $i = A_1e^{s_1t} + A_2e^{s_2t}$, no zero crossing → diode stays on |
| **Underdamped** | $\alpha < \omega_0$ | $i = e^{-\alpha t}(A_1\cos\omega_r t + A_2\sin\omega_r t)$ → diode turns off at $\omega_r t = \pi$ |

With $i(0) = 0$, $v_c(0) = 0$: $A_1 = 0$, and $di/dt(0) = V_s/L$ gives $A_2 = V_s/(\omega_r L)$:

$$i(t) = \frac{V_s}{\omega_r L}e^{-\alpha t}\sin\omega_r t, \qquad t_c = \frac{\pi}{\omega_r}, \qquad v_c(t_c) = V_s\left(1 + e^{-\alpha\pi/\omega_r}\right)$$

> [!example] Assignment 2.5: $V_s = 220$ V, $L = 2$ mH, $C = 0.05$ µF, $R = 160$ Ω
> $\alpha = 40\,000$ s⁻¹, $\omega_0 = 100\,000$ rad/s → underdamped, $\omega_r = 91\,652$ rad/s.
> (a) $i(t) = $ **1.2 e^(−40 000 t) sin(91 652 t) A**; (b) $t_c = \pi/\omega_r = $ **34.28 µs**; peak 0.663 A at 12.65 µs; capacitor left at 275.8 V.
> (d) For R = 50 / 160 / 320 Ω: $t_c$ = 31.66 / 34.28 / 52.36 µs, peak 0.917 / 0.663 / 0.466 A, $v_c(t_c)$ = 368.1 / 275.8 / 223.3 V. Above $R = 2\sqrt{L/C} = 400$ Ω the circuit is overdamped and the current no longer crosses zero. (All match Rashid and the group report.)

## 7. Freewheeling diode with a switched RL load (slides 30–33)

If the switch in an RL circuit opens, the inductor current has nowhere to go: $L\,di/dt$ becomes enormous, the energy arcs across the switch. A **freewheeling diode $D_m$ across the load** gives the current a path.

- **Mode 1** (switch closed, $0 \le t \le t_1$): $i_1(t) = \dfrac{V_s}{R}\left(1 - e^{-tR/L}\right)$, reaching $I_1 = \dfrac{V_s}{R}\left(1 - e^{-t_1R/L}\right)$ (practically $V_s/R$ if $t_1 \gg L/R$).
- **Mode 2** (switch open, $D_m$ conducts, time reset): $0 = L\dfrac{di_2}{dt} + Ri_2$ → $i_2(t) = I_1 e^{-tR/L}$: the stored energy $\tfrac12 LI_1^2$ dies away in R.

This is exactly the step-down chopper's mode 2 ([[Lecture 5 - DC-DC Converters]] §2) and the reason every inductive load (motor, relay, solenoid) gets a diode across it.

## On the exam

| Question | Section |
|---|---|
| **2023 Q1d** (i) $I_{RR}$, (ii) $Q_{RR}$, (iii) plot, (iv) effect of $t_{rr}$ | §2: 320 A, 960 µC, chart, the four bullets |
| **2022 Q1d** diode I–V table, plot, $V_{on}$ and $R_{on}$ | §1.1 table + both linearisations; say which you use |
| **2022 Q1e** what is recovery time and why it matters | §2 definition + four bullets |
| **2022 Q1c** Si vs SiC (diode side) | §3 SiC row, [[Topic 1 - Introduction, Switches, Protection and Losses]] §7 |
| Diodes in series/parallel, switched RLC (likely calculation) | §4–§6 |

**Model answer outline — "what is reverse recovery and why is it important" (2022 Q1e):**
1. In forward conduction, minority carriers are stored in the pn-junction and bulk. When the current is reversed they must be removed, so the diode keeps conducting in the reverse direction for the reverse recovery time $t_{rr} = t_a + t_b$ (zero crossing → reverse current back down to 25 % of its peak $I_{RR}$). The charge removed is $Q_{RR} \approx \tfrac12 I_{RR}t_{rr}$.
2. Sketch: forward current falling at $di/dt$, through zero, negative peak $-I_{RR}$ at $t_a$, recovery over $t_b$; soft vs abrupt.
3. Importance: extra loss ($\approx Q_{RR}V_Rf_s$) in the diode and in the switch that turns on; current spike in that switch; voltage overshoot and ringing ($L\,di/dt$) → overvoltage stress, EMI, needs snubbers; limits switching frequency → use fast-recovery/Schottky/SiC diodes in high-frequency converters.
