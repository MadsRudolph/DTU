---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
lecture: 1
topic: "Introduction: converter types, ideal vs practical switch, switch specifications, device classification, conduction and switching losses, protection (current, voltage, temperature), thermal model, waveform averages and RMS, Si vs SiC vs GaN"
tags: [PowerElectronics, lecture-note, topic-note, exam-prep, switches, losses, protection, thermal]
---

# Topic 1 — Introduction, Switches, Protection and Losses

> [!info] Sources
> Revision deck [[Courses/62755 Power Electronics/_Learn/Revision/Part 1.pdf|Part 1]] (26 slides, the lecturer's own exam map), `Slides/Lecture 1 Introduction.pdf` (76 slides; `Lecture 1.pdf` and `Lecture 1 62755.pdf` are the same deck minus the lab slide), the thermal and snubber slides of `_Learn/Lecture 4 Power Transistors/Power Transistors.pdf` (slides 32–35), the SiC slides of the Lecture 2 and Lecture 4 decks. The protection section goes beyond the slides: the decks only name di/dt, dv/dt, I²t and heat sinks, so the rest is from Rashid ch. 17 (*Protections of devices and circuits*) and is marked as such.
> Written 29-Nov-2026 for the exam on Mon 7-Dec. Every number below was computed in Python.

## The one idea

Power electronics = **controlling the flow of energy with switches**. A switch that is either fully on (no voltage across it) or fully off (no current through it) dissipates nothing, so a converter built from switches plus L and C (which store but do not burn energy) can in principle be 100 % efficient. Every real loss comes from the switch *not* being ideal: a small voltage while it conducts, a little leakage while it blocks, and above all the short moments during turn-on and turn-off where voltage and current are both large. Protection and heat sinks exist to keep those losses and the resulting stresses inside what the silicon survives.

```mermaid
flowchart LR
    S["Source<br/>AC or DC"] --> IF["Input filter"] --> C["Power converter<br/>(switches)"] --> OF["Output filter"] --> L["Load"]
    SENS["Sensing"] --> CTRL["Control /<br/>switching signal generator"]
    L -.-> SENS
    CTRL --> C
```

This is the block diagram on revision slides 9–11: power devices are the **muscle**, the microcontroller/control circuit is the **brain**.

## 1. The six converter types (revision slides 2–7)

| Converter | Converts | Example in the course | Topic note |
|---|---|---|---|
| Diode rectifier | AC → fixed DC | single-phase bridge, $V_{o(avg)} = 2V_m/\pi$ | [[Topic 3 - Diode Rectifiers]] |
| AC–DC converter (controlled rectifier) | AC → variable DC | thyristor full converter, set by firing angle α | [[Topic 7 - Thyristors and Controlled Rectifiers]] |
| DC–DC converter (chopper) | DC → variable DC | buck, boost, buck-boost | [[Lecture 5 - DC-DC Converters]] |
| DC–AC converter (inverter) | DC → AC of set amplitude and frequency | half/full bridge, three-phase, PWM | [[Topic 6 - Inverters]] |
| AC–AC converter (AC voltage controller) | AC → AC of variable rms | TRIAC/antiparallel thyristors | (week 12, no deck) |
| Static switch | on/off of AC or DC supply | solid-state relay | — |

**Designing power electronics equipment** has four parts (slide 8): (1) power circuit design, (2) **protection of power devices**, (3) control strategy, (4) logic and gating circuits.

## 2. The ideal switch (revision slides 13–16)

The "superpower device" (Lecture 1, slide 44): zero on-state voltage, infinite off-state voltage, infinite current, zero switching time. In detail:

| State | Ideal property | Symbol and limit |
|---|---|---|
| **On** | carries any forward current | $I_F \to \infty$ |
| | no voltage drop | $V_{ON} \to 0$ |
| | no resistance (so no conduction loss) | $R_{ON} \to 0$ |
| **Off** | blocks any forward or reverse voltage | $V_{BR} \to \infty$ |
| | no leakage | $I_{OFF} \to 0$ |
| | infinite resistance (so no off-state loss) | $R_{OFF} \to \infty$ |
| **Switching** | instantaneous | delay $t_d$, rise $t_r$, storage $t_s$, fall $t_f$ all → 0 |
| **Control** | needs no drive power | gate power $P_G$, voltage $V_G$, current $I_G$ → 0 |
| | both turn-on and turn-off controllable, by a short pulse | pulse width $t_w \to 0$ |
| **Robustness** | survives any rate of change | $dv/dt \to \infty$, $di/dt \to \infty$ |
| | gets rid of heat perfectly | thermal impedance junction→ambient $R_{JA} \to 0$ |
| | survives any fault current for a long time | $i^2t \to \infty$ |
| | cheap | — |

## 3. The practical switch (revision slides 17–18)

A real device has a finite **delay time** $t_d$, **rise time** $t_r$, **storage time** $t_s$ and **fall time** $t_f$. During turn-on the current rises while the voltage falls; during turn-off the voltage rises while the current falls. So:

$$t_{on} = t_d + t_r, \qquad t_{off} = t_s + t_f$$

- $t_{on}$ — turn-on time: from the gate command until the device is fully on
- $t_{off}$ — turn-off time: from the gate command until the device is fully off
- $t_d$ — delay before the current starts to rise (charging the input/junction capacitance)
- $t_r$ — time for the current to rise (and the voltage to fall)
- $t_s$ — storage time: stored charge has to be removed before the current can fall (big for BJTs, absent in MOSFETs)
- $t_f$ — time for the current to fall (and the voltage to rise)

A conducting device drops **at least about 1 V**, often several volts.

### 3.1 Losses (eqs. 1.3–1.4 on slides 17–18)

**Conduction loss** (average over the period):

$$P_{ON} = \frac{1}{T_s}\int_0^{t_n} p\,dt \;\approx\; V_{ON}\,I\,\frac{t_n}{T_s}$$

**Switching loss**:

$$P_{SW} = f_s\left(\int_0^{t_d} p\,dt + \int_0^{t_r} p\,dt + \int_0^{t_s} p\,dt + \int_0^{t_f} p\,dt\right)$$

**Total device dissipation**:

$$P_D = P_{ON} + P_{SW} + P_G$$

| Symbol | Meaning | Unit |
|---|---|---|
| $p = v_{sw} i_{sw}$ | instantaneous power in the switch (voltage across × current through) | W |
| $T_s = 1/f_s$ | switching period; $f_s$ switching frequency | s, Hz |
| $t_n$ | conduction (on) time within one period ($t_n = kT_s$ with duty cycle $k$) | s |
| $V_{ON}$, $I$ | on-state voltage drop and the conducted current | V, A |
| $P_G$ | gate-drive power | W |

The four integrals usually have no closed form in the exam, so use the **linear-transition approximations** (from the waveforms on slide 18):

| Transition shape | Energy per transition | Total $P_{SW}$ |
|---|---|---|
| Resistive load: $v$ and $i$ ramp in opposite directions at the same time | $\tfrac16 V I t_x$ | $\tfrac16 V I (t_r + t_f) f_s$ |
| Inductive (clamped) load: current ramps first at full voltage, then voltage ramps at full current | $\tfrac12 V I t_x$ | $\tfrac12 V I (t_r + t_f) f_s$ |

($t_x$ = the rise or fall time of that transition.) The key message: **switching loss is proportional to $f_s$**. That is the price of a high switching frequency, which is otherwise wanted (smaller L and C, lower ripple: see [[Lecture 5 - DC-DC Converters]] §2).

> [!example] Worked example (own numbers, for practice)
> A switch chops $V = 100$ V, $I = 20$ A, duty $k = 0.5$, $f_s = 20$ kHz, $V_{ON} = 1.5$ V, $t_r = 1$ µs, $t_f = 2$ µs.
> - $P_{ON} = V_{ON} I k = 1.5 \cdot 20 \cdot 0.5 = $ **15 W**
> - Resistive transitions: $P_{SW} = \tfrac16 \cdot 100 \cdot 20 \cdot 3\,\mu s \cdot 20\,kHz = $ **20 W**
> - Inductive (clamped) transitions: $P_{SW} = \tfrac12 \cdot 100 \cdot 20 \cdot 3\,\mu s \cdot 20\,kHz = $ **60 W**
> Double $f_s$ and the switching loss doubles; the conduction loss does not change.

### 3.2 Switch specifications (revision slides 19–23)

| Spec | What it means |
|---|---|
| **Voltage ratings** | forward and reverse repetitive peak voltage; on-state drop |
| **Current ratings** | average, rms, repetitive peak, non-repetitive (surge) peak, off-state leakage |
| **Switching speed** | turn-on/turn-off times, limits $f_s = 1/T_s$ |
| **di/dt rating** | the conducting area needs time to spread; too fast a current rise concentrates current in a small spot → hot spot → failure. Limited by a **series inductor** ("series snubber") |
| **dv/dt rating** | the junction capacitance $C_J$ carries $i = C_J\,dv/dt$; too fast a voltage rise gives a damaging (or, for a thyristor, falsely triggering) current. Limited by an **RC across the device** ("shunt snubber", or just "snubber") |
| **Switching losses** | the V·I overlap during transitions (§3.1) |
| **Gate-drive requirements** | drive voltage/current/energy; for big devices the driver can cost more than the device |
| **SOA** (safe operating area) | the V–I region where steady operation is allowed. Heat ∝ $P = vi$; for constant maximum $P$ the allowed current falls as $1/v$ (a hyperbola, a straight line on log axes) |
| **I²t for fusing** | the device's $I^2t$ must be **larger** than the fuse's let-through $I^2t$ so the fuse blows first ("the $I^2t$ of the device must be less than that of the fuse" on the slide is worded the other way round: see the bug box) |
| **Temperatures** | max junction and case 150–200 °C, storage −50 to 175 °C |
| **Thermal resistance** | $R_{JC}$ junction-case, $R_{CS}$ case-sink, $R_{SA}$ sink-ambient (§5) |

> [!bug] Revision slide 22 / Lecture 1 slide 46: the I²t sentence is backwards
> The slide says "The I²t of the device must be less than that of the fuse so that the device is protected". For the fuse to protect the device, the fuse must clear the fault with **less** energy than the device can take: $I^2t_{fuse} < I^2t_{device}$. (Rashid ch. 17: "the I²t rating of the fuse must be less than that of the device".) Write it the right way round in the exam.

### 3.3 Classifying devices by their control characteristics (slides 24–26)

```mermaid
flowchart TD
    A["Power semiconductor devices"] --> U["Uncontrolled on and off<br/>diode"]
    A --> P["Controlled on, uncontrolled off<br/>SCR (thyristor)"]
    A --> F["Controlled on and off<br/>BJT, MOSFET, IGBT, GTO, SIT, SITH, MCT"]
    F --> CG["Continuous gate signal needed<br/>BJT, MOSFET, IGBT, SIT"]
    F --> PG["Pulse gate signal enough<br/>SCR, GTO, MCT"]
```

Further sorting on the same slides:
- **Bipolar voltage-withstanding** (blocks both polarities): SCR, GTO. **Unipolar**: BJT, MOSFET, GTO (asymmetric types), IGBT, MCT.
- **Bidirectional current**: TRIAC, RCT (reverse-conducting thyristor). **Unidirectional current**: SCR, GTO, BJT, MOSFET, MCT, IGBT, SITH, SIT, diode.
- MOS-gated devices (MOSFET, IGBT) are preferred because the gate draws almost no current, so drive power is negligible. A BJT needs a continuous base current; a thyristor only a short gate pulse (about 100 µs).

Power modules put 2 (half bridge), 4 (full bridge) or 6 (three-phase) devices in one package; **intelligent modules** add the gate driver, isolation, and protection against overcurrent, short circuit, open load, overheating and overvoltage (Lecture 1, slides 63–64).

### 3.4 Choosing a switch for a converter (2025 Q1c)

The question "which specifications matter when you select a switch for a DC/DC converter" is really: **what must the switch survive, and what must it do?** Go through the converter's waveforms and the spec list of §3.2 in that order.

**1. What it must survive (ratings)**
- **Voltage:** in a buck/chopper the off switch blocks the whole supply $V_s$, in a boost the output $V_o$. Add the turn-off overshoot from stray inductance ($L_{stray}\,di/dt$) and pick a rating of **1.5–2 ×** that. Example 2025 Q3b: $V_s$ = 220 V → a 400–600 V device.
- **Current:** the switch carries the load current only during $kT$, so its **average** current is $kI_a$ and its **rms** current is $\sqrt k\,I_o$ (roughly). It also needs the **peak** $I_2$ and a **surge** rating for start-up and faults, plus the $I^2t$ for fusing. Example 2025 Q3b: $I_2$ = 4.9 A peak, $I_{rms} \approx \sqrt{0.4}\cdot4.5$ = 2.9 A → a 10 A device leaves margin.
- **Temperature:** the losses heat the junction. $T_{J,max}$ and $R_{JC}$ set how big the heat sink must be (§5).
- **dv/dt, di/dt and the SOA:** a chopper switches hard at every period, so the device must take the edges and stay inside its safe operating area at turn-off, when full voltage and full current meet.

**2. What it must do (performance)**
- **Switch fast:** $t_{on} + t_{off}$ must be a small part of the period $1/f_s$, or the duty cycle range and the efficiency suffer. Choppers run at kHz to hundreds of kHz → MOSFET or IGBT, not a thyristor (that would need a forced-commutation circuit).
- **Low conduction loss:** small $R_{DS(on)}$ (MOSFET) or $V_{CE(sat)}$ (IGBT), because $P_{cond} = R_{on}I_{rms}^2$ or $V_{on}I_{avg}$.
- **Low switching loss:** $P_{sw} \approx \tfrac12V_sI(t_{on} + t_{off})f_s$ grows with $f_s$, so a fast device (small gate charge and capacitances) lets the converter use a higher $f_s$, and that shrinks L and C.
- **Easy to drive:** a voltage-driven MOS gate (MOSFET, IGBT) needs almost no drive power; a BJT needs a continuous base current. Gate threshold, gate charge and whether the switch is high-side (floating drive needed, Topic 4 §12).
- **The diode next to it:** the freewheeling diode's reverse recovery adds a current spike to the switch at every turn-on (Topic 2 §2), so pick a fast-recovery, Schottky or SiC diode, or use the MOSFET's body diode only if it is fast enough.

**3. The typical choice:** MOSFET below about 200–600 V and at high frequency; IGBT at high voltage and power at lower frequency; SiC MOSFET when both high voltage and high frequency are needed (§7). Then cost, package and availability.

## 4. Protection: high current, high voltage, high temperature

Both sample exams ask exactly this (2023 Q1b, 2022 Q1b). The slides give the pieces (snubbers, I²t, heat sinks); Rashid ch. 17 gives the full picture.

```mermaid
flowchart TD
    P["Protecting a switch"] --> I["High current"]
    P --> V["High voltage"]
    P --> T["High temperature"]
    I --> I1["Fast fuse in series<br/>I²t(fuse) < I²t(device)"]
    I --> I2["Current sensing + gate turn-off<br/>(desaturation detection in drivers)"]
    I --> I3["Crowbar: thyristor shorts the supply<br/>so the fuse/breaker clears"]
    I --> I4["Series inductor Ls<br/>limits di/dt"]
    V --> V1["RC snubber across the device<br/>limits dv/dt and overshoot"]
    V --> V2["Clamp: MOV, TVS/zener, RCD clamp<br/>across supply or device"]
    V --> V3["Freewheeling diode across<br/>inductive loads"]
    V --> V4["Voltage margin: rating ~2x working voltage"]
    T --> T1["Heat sink (+ fan / liquid)<br/>low R_CS: thermal paste"]
    T --> T2["Temperature sensor (NTC)<br/>derate or shut down"]
    T --> T3["Reduce losses:<br/>lower f_s, soft switching, snubbers"]
```

**High current**
- **Fuse** in series with the device or supply. Fast semiconductor fuses are chosen by $I^2t$: the fuse must clear the fault (melting + arcing $I^2t$) before the device's own $I^2t$ limit is reached.
- **Active current limiting**: sense the current (shunt, Hall sensor) or detect desaturation (the collector-emitter voltage rises when an IGBT is overloaded) and turn the gate off within microseconds. This only works for gate-turn-off devices (transistors, GTO), not for an SCR.
- **Crowbar**: on a fault, a thyristor across the supply is fired, shorting it so the fuse or circuit breaker opens fast.
- **di/dt limiting** with a small series inductor $L_s$ (Topic 4).

**High voltage**
- **RC snubber** across the device: slows the voltage rise ($dv/dt$) and absorbs the overshoot from stray inductance at turn-off.
- **Clamps**: metal-oxide varistor (MOV) or selenium/TVS diode across the supply for line transients; an RCD clamp across the device for turn-off spikes.
- **Freewheeling diode** across an inductive load so the inductor current always has a path; otherwise $L\,di/dt$ makes a huge voltage spike when the switch opens (see [[Topic 2 - Power Diodes and Diode Circuits]] §7).
- **Margin**: choose the device's voltage rating well above the highest working voltage (typically 1.5–2×), and share voltage with resistors/capacitors when devices are in series.

**High temperature**
- **Heat sink** sized by the thermal model in §5; thermal grease or pads to cut $R_{CS}$; forced air or liquid cooling for high power.
- **Temperature monitoring**: NTC on the heat sink or in the module, with derating or shutdown above a threshold.
- **Lower the losses** in the first place: lower $f_s$, faster devices, snubbers that take the switching loss out of the device, soft switching.

## 5. Thermal model (Lecture 4 slide 32)

Heat flows from the junction through the case and the heat sink to the air. Thermal resistances add in series like electrical resistors, with **power ↔ current** and **temperature ↔ voltage**:

```mermaid
flowchart LR
    J["T_J (junction)"] -- "R_JC" --> C["T_C (case)"] -- "R_CS" --> S["T_S (sink)"] -- "R_SA" --> A["T_A (ambient)"]
    P(["P_T heat source"]) --> J
```

$$T_C = T_J - P_T R_{JC}, \qquad T_S = T_C - P_T R_{CS}, \qquad T_A = T_S - P_T R_{SA}$$

$$\boxed{T_J - T_A = P_T\,(R_{JC} + R_{CS} + R_{SA})}$$

| Symbol | Meaning | Unit |
|---|---|---|
| $T_J, T_C, T_S, T_A$ | junction, case, sink, ambient temperature | °C |
| $P_T$ | total average power loss in the device (conduction + switching + gate) | W |
| $R_{JC}$ | thermal resistance junction → case (from the data sheet) | °C/W |
| $R_{CS}$ | case → sink (interface: grease, insulating pad) | °C/W |
| $R_{SA}$ | sink → ambient (the heat sink itself) | °C/W |

Typical exam use: given $P_T$, $T_{J,max}$, $T_A$, $R_{JC}$, $R_{CS}$, find the **largest allowed $R_{SA}$**:

$$R_{SA,max} = \frac{T_{J,max} - T_A}{P_T} - R_{JC} - R_{CS}$$

> [!example] Worked example (own numbers)
> $P_T = 50$ W, $T_{J,max} = 150$ °C, $T_A = 40$ °C, $R_{JC} = 0.5$, $R_{CS} = 0.2$ °C/W: $R_{SA,max} = 110/50 - 0.7 = $ **1.5 °C/W**; the case then sits at $T_C = 150 - 50 \cdot 0.5 = 125$ °C.
> With the 75 W of the switch in §3.1 (15 + 60 W) on the same 1.5 °C/W sink: $T_J = 40 + 75 \cdot 2.2 = $ **205 °C**, too hot. It needs $R_{SA} \le 110/75 - 0.7 = 0.77$ °C/W, or a lower switching frequency.

## 6. Average, RMS and form factor of current waveforms

Device ratings are given as average and rms currents, so you constantly need these two integrals:

$$I_{avg} = \frac1T\int_0^T i(t)\,dt, \qquad I_{rms} = \sqrt{\frac1T\int_0^T i^2(t)\,dt}, \qquad FF = \frac{I_{rms}}{I_{avg}}, \qquad CF = \frac{I_{peak}}{I_{rms}}$$

- $T$ — period of the waveform; $FF$ — form factor (shape measure, 1 for pure DC); $CF$ — crest factor (peakiness)

Standard pulses (peak $I_p$, pulse width $T_0$ inside a period $T$, duty $D = T_0/T$):

| Waveform | $I_{avg}$ | $I_{rms}$ |
|---|---|---|
| Rectangular pulse | $I_p D$ | $I_p\sqrt{D}$ |
| Half-sine pulse of width $T_0$ ($i = I_p\sin(\pi t/T_0)$) | $\dfrac{2 I_p T_0}{\pi T}$ | $I_p\sqrt{\dfrac{T_0}{2T}}$ |
| Triangle/ramp 0 → $I_p$ over $T_0$ | $\dfrac{I_p T_0}{2T}$ | $I_p\sqrt{\dfrac{T_0}{3T}}$ |
| Full sine | 0 | $I_p/\sqrt2$ |
| Full-wave rectified sine | $2I_p/\pi = 0.6366 I_p$ | $I_p/\sqrt2 = 0.7071 I_p$ |
| Half-wave rectified sine | $I_p/\pi$ | $I_p/2$ |
| Trapezoid from $I_1$ to $I_2$ over $T_0$ | $\dfrac{(I_1+I_2)}{2}D$ | $\sqrt{D\,\dfrac{I_1^2 + I_1 I_2 + I_2^2}{3}}$ |

The trapezoid row is the one you need for chopper switch currents (ramp from $I_1$ to $I_2$ in [[Lecture 5 - DC-DC Converters]] §2). A waveform built from separate pieces: add the **squares** of the pieces' rms values, $I_{rms}^2 = \sum I_{k,rms}^2$, and add the averages.

> [!example] 2023 Q1c, worked: $I_p = 100$ A, $T_0 = 10$ ms, $T = 20$ ms
> The figure and the numbers disagree, so state the assumption:
> - **Reading A (the formula the question is built on, Rashid ch. 1): one half-sine pulse of width $T_0$ per period $T$.** $I_{avg} = 2 \cdot 100 \cdot 10/(\pi \cdot 20) = $ **31.83 A**, $I_{rms} = 100\sqrt{10/40} = $ **50.0 A** (FF = 1.571).
> - **Reading B (the figure as drawn): the pulses follow each other with no gap**, i.e. a full-wave rectified sine, two pulses per T. $I_{avg} = 2 \cdot 100/\pi = $ **63.66 A**, $I_{rms} = 100/\sqrt2 = $ **70.71 A** (FF = 1.111).
> Write both lines in the exam and say which you take as the answer (A matches $T_0$ and $T$ as defined).

## 7. Si vs SiC vs GaN (2022 Q1c)

From Lecture 1 slides 25–26, Lecture 2 (SiC diodes, GaN) and old Lecture 4 slide 6:

| Property | Silicon (Si) | Silicon carbide (SiC) | Gallium nitride (GaN) |
|---|---|---|---|
| Band gap | 1.1 eV (narrow) | ≈ 3.3 eV (wide) | ≈ 3.4 eV (wide) |
| Critical (breakdown) field | ≈ 0.3 MV/cm ("can't withstand fields above about 300 kV/cm") | ≈ 10× Si | ≈ 10× Si |
| Consequence | thick drift layer for a high voltage → high on-resistance | **a tenth of the thickness for the same voltage** → much lower on-resistance and conduction loss | same, in lateral HEMT devices |
| Max junction temperature | ≈ 150–175 °C | higher (200 °C+); slide: "higher maximum temperatures" | high |
| Thermal conductivity | 1.5 W/cm·K | ≈ 3× Si → easier cooling | lower than SiC |
| Switching | bipolar Si devices (diodes, IGBT) have reverse-recovery and tail current | SiC Schottky diodes: **no reverse recovery**, $Q_{RR}$ ≈ 21 nC for a 600 V/6 A diode; switching independent of temperature | fastest (MHz), very low gate charge |
| Typical use | everything up to now, cheap and mature; Si IGBTs 1.2–6.5 kV | EV traction inverters, solar inverters, chargers, kV-class MOSFETs | 100–650 V high-frequency supplies, chargers |
| Cost | lowest | higher | higher |

**Model answer (2022 Q1c):** SiC is a wide-band-gap material: its breakdown field is about ten times that of silicon, so a SiC device can be made about a tenth as thick for the same voltage rating, which gives a much lower on-state resistance and conduction loss. It works at higher temperatures and conducts heat about three times better, so the heat sink shrinks. SiC Schottky diodes and MOSFETs are majority-carrier devices with practically no reverse-recovery charge, so switching losses are far lower and the switching frequency can go up, which shrinks the L and C and reduces EMI. Silicon devices have almost reached their limits; their advantages are low cost and maturity.

## On the exam

| Question | What this note gives you |
|---|---|
| **2023 Q1a, 2022 Q1a** — ideal vs practical switch | §2 table vs §3: finite $V_{ON}$/$R_{ON}$, leakage, finite $V_{BR}$, finite switching times $t_d, t_r, t_s, t_f$ → conduction and switching losses, finite $dv/dt$, $di/dt$, $I^2t$, needs gate power, needs cooling |
| **2023 Q1b, 2022 Q1b** — protection against current, voltage, temperature | §4 mind-map; mention fuse + $I^2t$, crowbar, current sensing + gate turn-off, series L for di/dt; RC snubber, MOV/TVS clamps, freewheeling diode, voltage margin; heat sink sized with §5, temperature sensor, loss reduction |
| **2023 Q1c** — rms and average of a pulse current | §6, both readings |
| **2022 Q1c** — Si vs SiC | §7 model answer |
| Losses / heat-sink sizing (likely calculation) | §3.1 and §5 |

**Model answer outline, ideal vs practical switch (2–3 min of writing):**
1. Ideal: on → zero voltage, infinite current; off → infinite blocking voltage, zero leakage; switches in zero time; zero drive power; infinite $dv/dt$, $di/dt$, $I^2t$; zero thermal resistance; so zero loss.
2. Practical: on-state drop ~1–3 V (conduction loss $P_{ON}$), small leakage when off, limited voltage and current ratings (SOA), finite $t_{on} = t_d + t_r$ and $t_{off} = t_s + t_f$ during which V and I overlap (switching loss ∝ $f_s$), needs gate drive power, limited $dv/dt$/$di/dt$ (snubbers), finite thermal resistance (heat sink), costs money.
3. Sketch the switch waveforms (slide 17): current ramps up as voltage falls, $p = vi$ triangles at each transition, small rectangle of conduction loss in between.
