---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
lecture: 4
topic: "Power transistors: SiC devices, JFET, power MOSFET (and COOLMOS), BJT, IGBT, comparison, power derating and heat sink, di/dt and dv/dt limits, RC snubber and series inductor design, gate/base drive, isolation (pulse transformer, optocoupler), series/parallel operation, SOA"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, MOSFET, IGBT, BJT, snubber]
---

# Topic 4 — Power Transistors

> [!info] Sources
> Newest deck [[Courses/62755 Power Electronics/_Learn/Lecture 4 Power Transistors/Power Transistors.pdf|Power Transistors.pdf]] (41 slides, Autumn 2026) and the older `Slides/Lecture 4 Power Transistors.pdf` (51 slides: also COOLMOS, BJT saturation/ODF, SITs, series/parallel, Matlab models). Course files `switches.zip`: Simulink models `MOSFET_Characteristics.slx`, `BJT_Characteristics.slx`, `IGBT_Characteristics.slx`, `JFET_Characteristics*.slx`, `*_SCH.slx` switch circuits, `Driver_Circuit.slx`, `Driver_Circuit_Hbridge.slx` plus tiny `*_1.m` launch scripts. **The revision decks have no transistor part**: this topic shows up in the exam through switches, losses, protection and SiC (see [[Topic 1 - Introduction, Switches, Protection and Losses]]) and as "the switch" inside choppers and inverters.
> Every number below was computed in Python on 29-Nov.

## The one idea

A power transistor is a switch you can turn **on and off** from a small control terminal. It is used only in two states: fully off (cutoff) and fully on (the BJT's *saturation* region, the MOSFET's *linear/ohmic* region), never in between except during the short switching transitions. The families differ in how they are controlled and what they cost in losses:

```mermaid
flowchart LR
    BJT["BJT<br/>current-controlled<br/>needs base current<br/>low V_CE(sat), slow (storage time)"] --> IGBT
    MOS["MOSFET<br/>voltage-controlled<br/>~no gate current<br/>very fast, R_DS(on) grows with V rating"] --> IGBT["IGBT<br/>MOS gate + bipolar conduction<br/>low on-drop at high V<br/>medium speed (≤ ~20 kHz)"]
    MOS --> SIC["SiC MOSFET / JFET<br/>wide band gap<br/>high V, fast, hot"]
```

## 1. Introduction and SiC (slides 4–6)

- Transistors have **controlled turn-on and turn-off**, are operated in saturation (low on-state drop), switch much faster than thyristors and dominate DC-DC and DC-AC converters at low-to-medium power. Their ratings are lower than thyristors', but IGBTs keep moving into high power.
- Silicon IGBTs cover 1.2–6.5 kV. **Silicon devices have almost reached their limits**; the next step is a better material: SiC.
- SiC device types: JFETs, MOSFETs, BJTs, IGBTs. Why SiC (old slide 6): Si cannot withstand fields above about 300 kV/cm; SiC withstands about **10×** the voltage for the same dimensions, so it can be **a tenth as thick** for the same rating, is faster, has less resistance (less heat), works at higher temperature and conducts heat better. Comparison table: [[Topic 1 - Introduction, Switches, Protection and Losses]] §7.

## 2. JFET (slides 7–11)

A **normally-on** device: the channel conducts at $v_{GS} = 0$, and a negative gate voltage (n-channel) pinches it off. Gate current is nanoamperes.

| Region | Condition (n-channel) | Drain current |
|---|---|---|
| Ohmic | $0 < v_{DS} \le v_{GS} - V_p$ | $i_D = K_p[2(v_{GS} - V_p)v_{DS} - v_{DS}^2] \approx 2K_p(v_{GS} - V_p)v_{DS}$ for small $v_{DS}$ |
| Saturation | $v_{DS} \ge v_{GS} - V_p$, $V_p \le v_{GS} \le 0$ | $i_D = K_p(v_{GS} - V_p)^2$ |
| Cutoff | $v_{GS} < V_p$ | $i_D = 0$ |

- $V_p$ — pinch-down voltage (negative for n-channel); $K_p = I_{DSS}/V_p^2$ — device constant; $I_{DSS}$ — drain current at $v_{GS} = 0$ in saturation
- Boundary ohmic/saturation: $v_{DS} = v_{GS} - V_p$, i.e. $i_D = K_p v_{DS}^2$. Beyond the breakdown voltage $V_{BD}$ the device avalanches: avoid.

(SiC JFETs are normally-on, which is why they are awkward as power switches: a dead driver means a short circuit.)

## 3. Power MOSFET (slides 12–18)

**Depletion** MOSFETs conduct at $V_{GS} = 0$; **enhancement** MOSFETs are off at $V_{GS} = 0$ and are therefore the ones used as power switches. The power MOSFET is a vertical (V-type) structure for a large conducting area. It is **voltage-controlled** with a very high input impedance ($10^9$–$10^{11}$ Ω), very fast, low gate energy; its drawback is a high on-state resistance at high voltage ratings.

**Transfer characteristic** (saturation):

$$i_D = K_n(v_{GS} - V_T)^2 \qquad \text{for } v_{GS} > V_T,\ v_{DS} \ge v_{GS} - V_T$$

**Linear (ohmic) region** — where the switch sits when it is on:

$$i_D = K_n\left[2(v_{GS} - V_T)v_{DS} - v_{DS}^2\right] \approx 2K_n(v_{GS} - V_T)v_{DS} \qquad (0 < v_{DS} \ll v_{GS} - V_T)$$

$$R_{DS} = \frac{v_{DS}}{i_D} = \frac{1}{2K_n(v_{GS} - V_T)}$$

**Transconductance and output resistance:**

$$g_m = \left.\frac{di_D}{dv_{GS}}\right|_{V_{DS}} = \begin{cases} 2K_n V_{DS} & \text{linear region} \\ 2K_n(V_{GS} - V_T) & \text{saturation region}\end{cases}, \qquad r_o = R_{DS} = \frac{\Delta V_{DS}}{\Delta I_D}$$

**Load line** with drain resistor $R_D$: $i_D = (V_{DD} - v_{DS})/R_D$.

| Symbol | Meaning |
|---|---|
| $i_D$, $v_{DS}$, $v_{GS}$ | drain current, drain-source voltage, gate-source voltage |
| $V_T$ | threshold voltage (below it the device is off: cutoff) |
| $K_n$ | MOS constant, A/V² |
| $R_{DS}$ | drain-source (on-) resistance; $g_m$ — transconductance, A/V |

Three regions: **cutoff** $V_{GS} \le V_T$; **saturation (pinch-off)** $V_{DS} \ge V_{GS} - V_T$ (current almost independent of $V_{DS}$: amplifier region); **linear** $V_{DS} \le V_{GS} - V_T$ (switch region). Note the naming trap: a BJT switch sits in *saturation*, a MOSFET switch in the *linear* region.

> [!example] Own numbers: $K_n = 2$ A/V², $V_T = 3$ V, $V_{GS} = 8$ V
> Saturation current $i_D = 2 \cdot 5^2 = 50$ A, $g_m = 2 \cdot 2 \cdot 5 = 20$ A/V; as a switch $R_{DS(on)} = 1/(2 \cdot 2 \cdot 5) = 50$ mΩ.

**Switching** (slide 18): $t_{d(on)}$ charges the input capacitance to $V_T$; $t_r$ charges it from $V_T$ to the full gate voltage $V_{GSP}$; $t_{d(off)}$ discharges it from the overdrive voltage $V_1$ to the pinch-off region; $t_f$ discharges it to $V_T$, where the device turns off. **No storage time**: a MOSFET is a majority-carrier device, which is why it is fast.

**COOLMOS** (old slide 22): a superjunction MOSFET with a much lower on-resistance for the same package (conduction losses at least 5× lower; $R_{on}A$ grows linearly with breakdown voltage instead of as $V^{2.4\text{–}2.6}$); used up to about 2 kVA (server supplies, UPS, induction ovens, welding).

## 4. BJT (slides 19–27)

Three regions: **cutoff** (both junctions reverse biased), **active** (amplifier: collector-base junction reverse, base-emitter forward), **saturation** (switch: both junctions forward biased, $V_{CE}$ small).

$$I_E = I_C + I_B, \qquad \beta_F = h_{FE} = \frac{I_C}{I_B}, \qquad I_C = \beta_F I_B + I_{CEO}, \qquad \alpha_F = \frac{\beta_F}{\beta_F + 1}, \qquad I_C \approx \alpha_F I_E$$

With a base resistor $R_B$ from $V_B$ and collector resistor $R_C$ to $V_{CC}$:

$$I_B = \frac{V_B - V_{BE}}{R_B}, \qquad V_{CE} = V_{CC} - I_C R_C, \qquad I_{CM} = \frac{V_{CC} - V_{CE}}{R_C} = \frac{V_{CC} - V_{BE}}{R_C}, \qquad I_{BM} = \frac{I_{CM}}{\beta_F}$$

($I_{CM}$ is the largest collector current still in the active region, at $V_{CB} = 0$.)

**Saturation design** (old slides 28–31):

$$I_{CS} = \frac{V_{CC} - V_{CE(sat)}}{R_C}, \qquad I_{BS} = \frac{I_{CS}}{\beta_F}, \qquad ODF = \frac{I_B}{I_{BS}}, \qquad \beta_{forced} = \frac{I_{CS}}{I_B}, \qquad P_T = V_{BE}I_B + V_{CE}I_C$$

| Symbol | Meaning |
|---|---|
| $\beta_F$ ($h_{FE}$) | forward current gain; $\alpha_F$ common-base gain |
| $I_{CEO}$ | collector-emitter leakage with the base open (negligible) |
| $I_{CS}$, $I_{BS}$ | collector current in saturation, base current just needed to reach it |
| $ODF$ | overdrive factor: how much more base current than the minimum is given |
| $\beta_{forced}$ | the actual $I_C/I_B$ ratio in saturation, $< \beta_F$ |
| $P_T$ | total loss in the two junctions |

Overdriving the base guarantees saturation but stores extra charge in the base: the **saturating charge** $Q_s = \tau_s I_e = \tau_s I_{BS}(ODF - 1)$ ($\tau_s$ = storage time constant, $I_e = I_B - I_{BS}$ the excess base current). That charge is what makes the **storage time $t_s$** at turn-off: the bigger the ODF, the slower the turn-off.

> [!example] BJT switch (old deck, Rashid's example): $\beta_F$ = 8 to 40, $R_C = 11$ Ω, $V_{CC} = 200$ V, $V_B = 10$ V, $V_{CE(sat)} = 1.0$ V, $V_{BE(sat)} = 1.5$ V, ODF = 5
> $I_{CS} = (200 - 1)/11 = $ **18.09 A**; worst case $\beta_{min} = 8$: $I_{BS} = 2.26$ A; $I_B = 5 \cdot 2.26 = $ **11.31 A**; $R_B = (10 - 1.5)/11.31 = $ **0.75 Ω**; $\beta_{forced} = 18.09/11.31 = $ **1.6**; $P_T = 1.5 \cdot 11.31 + 1.0 \cdot 18.09 = $ **35.05 W**.
> The lesson: a power BJT needs **amperes of base current** — the main reason MOSFETs and IGBTs replaced it.

**Switching** (slides 24–25): junction capacitances must charge first (delay $t_d$, up to $V_{BE}$ ≈ 0.7 V), then the current rises ($t_r$); at turn-off the stored base charge gives the storage time $t_s$ before the fall $t_f$. Speed it up with **base current peaking at turn-on** (low forced β at first) and a **negative base current $I_{B2}$ at turn-off** (removes the stored charge faster).

**Switching limits** (slides 26–27):
- **Second breakdown (SB)**: local hot spot (current crowding) at high voltage and current, destructive; specific to BJTs.
- **FBSOA** (forward-biased SOA): allowed $I_C$–$V_{CE}$ region during turn-on and conduction, limited by max current, max power ($P = VI$ hyperbola), second breakdown and max voltage.
- **RBSOA** (reverse-biased SOA): allowed region during turn-off with the base reverse biased (inductive turn-off: full current at rising voltage).
- **Breakdown voltages**: $V_{EBO}$ (emitter-base, collector open), $V_{CEV}$/$V_{CEX}$ (collector-emitter with a negative base-emitter voltage), $V_{CEO(SUS)}$ (sustaining voltage with base open, at max current with a specified load inductance).

## 5. IGBT (slides 28–30)

An IGBT = **MOSFET input + BJT output**: high input impedance (voltage-driven, simple driver) like a MOSFET, low on-state conduction loss like a BJT, and **no second breakdown**. A positive gate-emitter voltage opens the channel, electrons flow into the base of the internal pnp, which turns on; removing the gate voltage closes the channel and turns it off.

Faster than a BJT, slower than a MOSFET (the bipolar part has a **tail current** at turn-off). Ratings up to about 6.5 kV / 2.4 kA in one device, switching up to about 20 kHz. Replacing BJTs and high-voltage MOSFETs almost everywhere.

## 6. Comparison (slide 31, Rashid table 4.2)

| Device | Control | Switching frequency | On-state drop | Max ratings (slide) | Strengths | Weaknesses |
|---|---|---|---|---|---|---|
| **MOSFET** | voltage, continuous | very high | high | 1 kV, 150 A | fastest, low switching loss, tiny gate power, easy to parallel (positive temperature coefficient of $R_{DS}$) | high on-state drop at high voltage, low off-state voltage, unipolar |
| **COOLMOS** | voltage | very high | low | 1 kV, 100 A | low gate drive, low on-state loss | low-power device, low voltage/current ratings |
| **BJT** | current, continuous | medium (≈ 20 kHz) | low | 1.5 kV, 1 kA | simple, low on-state drop, high off-state voltage | current-driven (big base drive loss), charge-recovery time, slower, second breakdown, high switching loss |
| **IGBT** | voltage, continuous | high | medium | 3.5 kV, 2 kA | low on-state drop, little gate power | lower off-state voltage than BJT, unipolar |
| **SIT** | voltage | very high | high | — | high-voltage rating | high on-state drop, low current ratings |

## 7. Power derating and heat sink (slide 32)

$$T_C = T_J - P_T R_{JC}, \qquad T_S = T_C - P_T R_{CS}, \qquad T_A = T_S - P_T R_{SA} \quad\Rightarrow\quad T_J - T_A = P_T(R_{JC} + R_{CS} + R_{SA})$$

$P_T$ = total average loss; $R_{JC}$, $R_{CS}$, $R_{SA}$ = thermal resistances junction-case, case-sink, sink-ambient in °C/W. Thermal circuit, worked example and $R_{SA,max}$ formula: [[Topic 1 - Introduction, Switches, Protection and Losses]] §5.

## 8. di/dt and dv/dt limits and snubbers (slides 33–35)

During turn-on the current rises over $t_r$, during turn-off the voltage rises over $t_f$:

$$\frac{di}{dt} = \frac{I_L}{t_r} = \frac{I_{cs}}{t_r}, \qquad \frac{dv}{dt} = \frac{V_s}{t_f} = \frac{V_{cs}}{t_f}$$

If the circuit would force faster changes than the device allows, add protection:

```mermaid
flowchart LR
    VS["V_s"] --> LS["L_s<br/>series snubber<br/>limits di/dt at turn-on"] --> LOAD["Load + freewheel D_m"] --> Q["Transistor Q1"]
    Q --- SN["R_s ‖ D_s in series with C_s<br/>across Q1<br/>limits dv/dt at turn-off"]
```

**Series inductor (turn-on):**

$$\frac{di}{dt} = \frac{V_s}{L_s} \quad\Rightarrow\quad L_s = \frac{V_s t_r}{I_L}$$

**Snubber capacitor (turn-off):** the load current is diverted into $C_s$ through $D_s$, so the transistor voltage ramps at

$$\frac{dv}{dt} = \frac{I_L}{C_s} \quad\Rightarrow\quad C_s = \frac{I_L t_f}{V_s}$$

**Snubber resistor:** $L_s$ and $C_s$ form a resonant circuit. For critical damping ($\delta = 0.5$ in Rashid's notation):

$$R_s = 2\sqrt{\frac{L_s}{C_s}}$$

and $C_s$ must discharge through $R_s$ before the next turn-off. A capacitor is practically empty after three time constants; the slide lets that take one whole period:

$$3R_sC_s = T_s = \frac{1}{f_s} \quad\Rightarrow\quad R_s = \frac{1}{3f_sC_s}$$

(If a question says "discharge time limited to one third of the switching period", use $3R_sC_s = T_s/3$, i.e. $R_s = 1/(9f_sC_s)$.)

**Snubber loss** (all the energy in $C_s$ is burnt in $R_s$ every period): $P_s = \tfrac12 C_s V_s^2 f_s$.

| Symbol | Meaning |
|---|---|
| $V_s$ | DC supply voltage; $I_L$ — load current (constant during the transition) |
| $t_r$, $t_f$ | transistor rise and fall times (the allowed rates) |
| $L_s$ | series (di/dt) snubber inductance |
| $C_s$, $R_s$, $D_s$ | shunt (dv/dt) snubber capacitor, discharge resistor, bypass diode |
| $f_s$, $T_s$ | switching frequency and period; $\tau_s = R_sC_s$ |

> [!example] Own numbers in the style of Rashid's snubber example: $V_s = 220$ V, $I_L = 100$ A, $t_r = 1$ µs, $t_f = 3$ µs, $f_s = 10$ kHz
> $L_s = 220 \cdot 1\,\mu s/100 = $ **2.2 µH**; $C_s = 100 \cdot 3\,\mu s/220 = $ **1.36 µF**; critical damping $R_s = 2\sqrt{2.2/1.36} = $ **2.54 Ω**; full discharge within a period $R_s = 1/(3 \cdot 10^4 \cdot 1.36\cdot10^{-6}) = $ **24.4 Ω**; peak discharge current limited to 10 % of $I_L$ would need $R_s = V_s/(0.1 I_L) = 22$ Ω; snubber loss $P_s = \tfrac12 \cdot 1.36\,\mu F \cdot 220^2 \cdot 10^4 = $ **330 W**.
> The loss is the catch: an RC snubber moves the turn-off loss out of the transistor into a resistor, it does not remove it. Pick the smallest $C_s$ the device's dv/dt rating allows.

> [!bug] Slide 35 writes both $R_s = 2\sqrt{L_s/C_s}$ and $3R_sC_s = T_s$ as if they gave the same $R_s$
> They are two different design criteria (damping of the $L_s C_s$ ring vs. discharging $C_s$ within one period) and give different values (2.54 Ω vs 24.4 Ω above). Choose the one the question asks for, or check that the chosen $R_s$ satisfies both ($R_s \ge$ the damping value and $3R_sC_s \le$ the on-time).

## 9. Gate and base drive (slides 36–38)

**MOSFET gate drive.** The turn-on time is the time to charge the gate capacitance. A series $R_s$ with an RC speed-up network ($R_1 \parallel C_1$) and gate-source resistor $R_G$:

$$I_G = \frac{V_G}{R_s} \ \text{(initial charging current)}, \qquad V_{GS} = \frac{R_G V_G}{R_s + R_1 + R_G} \ \text{(steady state)}$$

For switching times ≤ 100 ns the driver needs a **low output impedance** and must **source and sink large peak currents**: hence the NPN/PNP totem-pole (push-pull) stage on the slide.

**BJT base drive** (turn-on control with $R_1$, $R_2 \parallel C_1$):

$$I_B = \frac{V_1 - V_{BE}}{R_1} \ \text{(initial, peaked)}, \qquad I_{BS} = \frac{V_1 - V_{BE}}{R_1 + R_2} \ \text{(steady)}, \qquad V_c \cong V_1\frac{R_2}{R_1 + R_2}, \qquad \tau_1 = \frac{R_1R_2C_1}{R_1 + R_2}$$

$V_1$ = drive voltage, $V_c$ = final voltage on the speed-up capacitor $C_1$, $\tau_1$ its charging time constant. Turn-off: a negative drive $-V_2$ and the charge on $C_1$ pull the base negative (negative $I_{B2}$) to clear the stored charge quickly.

## 10. Isolation of gate drives (slides 39–41)

The gate voltage must be applied **between gate and source (or base and emitter)**, and in a bridge the upper switch's source floats at the switching node. So the low-voltage logic needs isolation from the power circuit:
- **Pulse transformers**: one primary, one or more secondaries (several switches gated at once, e.g. series/parallel devices); need very small leakage inductance and fast rise time; cannot pass DC (long on-times need modulation).
- **Optocouplers**: infrared LED + phototransistor; turn-on 2–5 µs, turn-off ≈ 300 ns, which limits the frequency; need an isolated supply on the output side. (Lab parts: IL300, ILD74 optocouplers, IR2110 bootstrap high/low-side driver, IRF540N MOSFET.)

## 11. Series and parallel operation (old slide 44)

- **Parallel** (more current): devices share current according to their on-state characteristics. **Emitter (source) resistors $R_{e1}$, $R_{e2}$** force static sharing; **coupled inductors** force dynamic sharing (the same trick as for diodes in [[Topic 2 - Power Diodes and Diode Circuits]] §5). MOSFETs parallel easily because $R_{DS(on)}$ rises with temperature (the hotter device takes less current); BJTs do the opposite and risk thermal runaway.
- **Series** (more voltage): devices must turn on and off at exactly the same time, or one takes the whole voltage; sharing resistors and capacitors as for diodes, plus synchronised gate signals (multi-secondary pulse transformer).

## 12. What the drive circuit does (2025 Q1d)

The drive circuit sits between the controller (a microcontroller or PWM chip giving a 3.3–5 V logic signal at mA) and the power switch. Each function comes from a property of the switch:

| Function | Why it is needed | How (from §9–10) |
|---|---|---|
| **Level shifting and amplification** | a MOSFET/IGBT needs 10–15 V between gate and source; a BJT needs a base current of $I_C/\beta$ | a gate-driver IC or a totem-pole (NPN/PNP push-pull) stage |
| **Fast switching** | the gate is a capacitor ($C_{iss}$, gate charge $Q_g$); the switching time is $t \approx Q_g/I_G$, so a slow drive means long $t_{on}$/$t_{off}$ and high switching loss | low output impedance, **source and sink** amps of peak current; speed-up RC network for a BJT |
| **Isolation** | the source of a high-side switch floats at the switching node (it jumps between 0 and $V_s$), and the control side must be safe from the power side | **pulse transformer**, **optocoupler**, bootstrap supply (IR2110) or an isolated DC/DC for the gate supply |
| **Clean turn-off** | the gate must be pulled down hard; a slow or floating gate can be turned back on by $dv/dt$ through the Miller capacitance | low-impedance pull-down, sometimes a **negative** gate voltage ($-5$ to $-15$ V) for IGBTs; base: negative $I_{B2}$ to remove the stored charge |
| **Dead time** | two switches in one leg must never conduct together (shoot-through short-circuits $V_s$) | a short delay between turning one off and the other on |
| **Protection** | an overloaded IGBT desaturates ($V_{CE}$ rises) within µs | desaturation / overcurrent detection with a **soft turn-off**, undervoltage lock-out of the gate supply |
| **Thyristor firing** (Topic 7 §7) | the gate pulse must last until the anode current passes $I_L$ | pulse transformer, long pulse or pulse train |

Short answer for the exam: **amplify, switch fast, isolate, turn off cleanly, insert dead time, protect.** Name one or two circuits (totem pole, pulse transformer, optocoupler, bootstrap) to show you know how.

## On the exam

| Likely question | Section |
|---|---|
| Ideal vs practical switch, protection against current/voltage/temperature (2023 Q1a–b, 2022 Q1a–b) | §8 snubbers and §7 heat sink here, full answers in [[Topic 1 - Introduction, Switches, Protection and Losses]] §2–§5 |
| Si vs SiC (2022 Q1c) | §1 + Topic 1 §7 |
| Snubber design: $L_s$, $C_s$, $R_s$, $P_s$ | §8 |
| BJT saturation: $R_B$, $\beta_{forced}$, $P_T$ | §4 |
| MOSFET $R_{DS(on)}$, $g_m$, region | §3 |
| Heat sink $R_{SA}$ | §7 |
| "Which transistor would you choose and why" | §6 table: MOSFET for low voltage / high frequency, IGBT for high voltage / high power at ≤ 20 kHz, SiC MOSFET for high voltage *and* high frequency |
| The switch inside the chopper (2023 Q3b, 2022 Q3) and the inverter (2023 Q4, 2022 Q4: Q1–Q4 with antiparallel diodes D1–D4) | [[Lecture 5 - DC-DC Converters]], [[Topic 6 - Inverters]] |

**Model answer outline — why the inverter in 2023 Q4a / 2022 Q4a has diodes across the transistors:** with an inductive load the current lags the voltage; after a transistor turns off, the load current must keep flowing, and the antiparallel (freewheeling/feedback) diode of the opposite transistor carries it back to the DC link. The transistors (IGBT/MOSFET) themselves only conduct in one direction and must not see reverse voltage.
