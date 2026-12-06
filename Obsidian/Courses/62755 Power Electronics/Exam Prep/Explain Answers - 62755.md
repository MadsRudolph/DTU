---
course: "62755"
course-name: "Power Electronics"
type: exam-prep
date: 2026-12-06
tags: [PowerElectronics, exam-prep, explain-answers]
aliases: [Explain answers, Explanation bank, Theory answers 62755, Copy-paste answers, Explain questions]
---

# Explain answers: copy-paste bank for 62755

Every "explain / describe / what is" question from the 2022, 2023 and 2025 papers, plus the ones the course topics could produce. Each answer has a *More* line linking the topic-note section that explains it properly (read that if the question is asked in a new way). The answers themselves are written so you can **copy the bullets straight into the live script**: paste them into a text line, and `tidy_mlx` turns `**bold**`, `$…$` and the `- ` bullets into formatted text. Then add one sentence that fits the exact wording of the question.

**Into the live script:** don't copy the rendered text (reading view drops the `$` around the maths). Open the folded *Copy-ready* box under the answer, press the block's copy button, paste into a **code** section of the live script, then `tidy_mlx` turns it into bullets, bold and equations. Regenerate the boxes after editing an answer: `python3 "5. Semester/Power Electronics/Exam/tools/bank_copyblocks.py"`.

**Frequency tags:** 🔴 = in all three papers (will come) · 🟠 = in two papers · 🟡 = in one paper · ⚪ = not asked yet, but the topic is on the slides.

Numbers and derivations: [[Exam Pattern - what repeats 2022-2025]] · [[Sample Exam 2023 - Worked]] · [[Sample Exam 2022 - Worked]].

## Index

| #   | Question                                                       | Tag                      |
| --- | -------------------------------------------------------------- | ------------------------ |
| [[#A1 Ideal vs practical switch 🔴\|A1]]  | Ideal vs practical switch                                      | 🔴                       |
| [[#A2 Protection against high current, high voltage, high temperature 🔴\|A2]]  | Protecting a switch against high current, voltage, temperature | 🔴                       |
| [[#A3 Choosing a switch for a DC/DC converter 🟡 2025\|A3]]  | Choosing a switch for a DC/DC converter (specifications)       | 🟡 2025                  |
| [[#A4 Functions of the drive circuit 🟡 2025\|A4]]  | Functions of the drive circuit                                 | 🟡 2025                  |
| [[#A5 Si vs SiC (vs GaN) 🟡 2022\|A5]]  | Si vs SiC (vs GaN)                                             | 🟡 2022                  |
| [[#A6 Classifying devices by control ⚪\|A6]]  | Classifying devices by control                                 | ⚪                        |
| [[#A7 MOSFET vs BJT vs IGBT ⚪\|A7]]  | MOSFET vs BJT vs IGBT                                          | ⚪                        |
| [[#A8 Snubbers di/dt and dv/dt protection ⚪\|A8]]  | Snubbers: di/dt and dv/dt protection                           | ⚪                        |
| [[#A9 Losses and the heat sink ⚪\|A9]]  | Losses and the heat sink                                       | ⚪                        |
| [[#A10 Series and parallel devices ⚪\|A10]] | Series and parallel devices                                    | ⚪                        |
| [[#B1 Reverse recovery what it is and its impact 🔴\|B1]]  | Reverse recovery: what it is and its impact                    | 🔴                       |
| [[#B2 Diode types ⚪\|B2]]  | Diode types                                                    | ⚪                        |
| [[#B3 Freewheeling diode ⚪\|B3]]  | Freewheeling diode                                             | ⚪                        |
| [[#C1 Single-phase bridge operation and waveforms 🔴\|C1]]  | Single-phase bridge: operation and waveforms                   | 🔴                       |
| [[#C2 Smoothing capacitor (+ effect on PF) 🟠\|C2]]  | Smoothing capacitor (+ effect on PF)                           | 🟠                       |
| [[#C3 Inductor in series / highly inductive load 🟠\|C3]]  | Inductor in series / highly inductive load                     | 🟠                       |
| [[#C4 Three-phase bridge rectifier operation 🟠\|C4]]  | Three-phase bridge rectifier: operation                        | 🟠                       |
| [[#C5 Impact of load inductance, back-emf E, source inductance 🟡 2022\|C5]]  | Impact of load inductance, back-emf E, source inductance       | 🟡 2022                  |
| [[#C6 What the performance parameters mean ⚪\|C6]]  | What η, FF, RF, TUF, PF, CF, HF mean                           | ⚪                        |
| [[#D1 DC chopper basic principle 🟡 2022\|D1]]  | DC chopper: basic principle                                    | 🟡 2022                  |
| [[#D2 Four-quadrant converter driving a DC machine 🔴\|D2]]  | Four-quadrant converter driving a DC machine                   | 🔴                       |
| [[#D3 Continuous vs discontinuous current ⚪\|D3]]  | Continuous vs discontinuous current                            | 🟠 (part of the 3b calc) |
| [[#D4 Step-up chopper and regenerative braking ⚪\|D4]]  | Step-up chopper and regenerative braking                       | ⚪                        |
| [[#D5 Buck, boost, buck-boost regulators ⚪\|D5]]  | Buck, boost, buck-boost regulators                             | ⚪                        |
| [[#D6 PWM vs frequency modulation ⚪\|D6]]  | PWM vs frequency modulation of a chopper                       | ⚪                        |
| [[#E1 Square-wave bridge output current with R, RL, RLC 🔴\|E1]]  | Square-wave bridge: output current with R, RL, RLC             | 🔴                       |
| [[#E2 Three modulation techniques to improve power quality 🔴\|E2]]  | Three modulation techniques to improve power quality           | 🔴                       |
| [[#E3 Cascaded multilevel inverter (5-level, 7-level) 🔴\|E3]]  | Cascaded multilevel inverter (5-level, 7-level)                | 🔴                       |
| [[#E4 Multilevel types compared 🟡 2022\|E4]]  | Multilevel types: diode-clamped, flying-capacitor, cascaded    | 🟡 2022                  |
| [[#E5 Half bridge vs full bridge ⚪\|E5]]  | Half bridge vs full bridge                                     | ⚪                        |
| [[#E6 Three-phase inverter 180° vs 120° conduction ⚪\|E6]]  | Three-phase inverter: 180° vs 120° conduction                  | ⚪                        |
| [[#E7 Space-vector PWM the idea ⚪\|E7]]  | Space-vector PWM: the idea                                     | ⚪                        |
| [[#F1 Thyristor basic operation, vs diode, vs transistor 🔴\|F1]]  | Thyristor: basic operation, vs diode, vs transistor            | 🔴                       |
| [[#F2 Thyristor turn-on mechanisms 🟡 2022\|F2]]  | Thyristor turn-on mechanisms                                   | 🟡 2022                  |
| [[#F3 SCR, TRIAC, DIAC, GTO 🟡 2022\|F3]]  | SCR, TRIAC, DIAC, GTO                                          | 🟡 2022                  |
| [[#F4 Thyristor protection circuit (L_s, D_m, RC) 🟡 2022\|F4]]  | Thyristor protection circuit (L_s, D_m, RC)                    | 🟡 2022                  |
| [[#F5 Controlled rectifier how different DC levels are produced 🔴\|F5]]  | Controlled rectifier: how different DC levels are produced     | 🔴                       |
| [[#F6 Thyristor turn-off commutation and t_q ⚪\|F6]]  | Thyristor turn-off: commutation and t_q                        | ⚪                        |
| [[#F7 Semi, full and dual converter ⚪\|F7]]  | Semi, full and dual converter                                  | ⚪                        |
| [[#F8 Firing circuits ⚪\|F8]]  | Firing circuits                                                | ⚪                        |
| [[#G1 AC voltage controller on-off vs phase control ⚪\|G1]]  | AC voltage controller: on-off vs phase control                 | ⚪                        |
| [[#G2 Cycloconverter and matrix converter ⚪\|G2]]  | Cycloconverter and matrix converter                            | ⚪                        |

---

## A. Switches and devices

### A1 Ideal vs practical switch 🔴
*More, for when the question is worded differently:* [[Topic 1 - Introduction, Switches, Protection and Losses#2. The ideal switch (revision slides 13–16)|Topic 1 · 2. The ideal switch]] · [[Topic 1 - Introduction, Switches, Protection and Losses#3. The practical switch (revision slides 17–18)|Topic 1 · 3. The practical switch]] · [[Topic 1 - Introduction, Switches, Protection and Losses#3.1 Losses (eqs. 1.3–1.4 on slides 17–18)|Topic 1 · 3.1 Losses]] · [[#Index|↑ index]]
- **On state:** an ideal switch has zero voltage drop and carries any current; a practical switch has an on-state drop of about 1–3 V (or a resistance $R_{ON}$), which gives a **conduction loss** $P_{ON} = V_{ON}I$, and a limited current rating.
- **Off state:** an ideal switch blocks any voltage with zero leakage; a practical switch has a finite breakdown voltage and a small leakage current.
- **Switching:** an ideal switch changes state instantly; a practical one needs $t_{on} = t_d + t_r$ and $t_{off} = t_s + t_f$. Voltage and current overlap during each edge, which gives a **switching loss** proportional to the switching frequency $f_s$ and limits how fast it can switch.
- **Control:** an ideal switch needs no drive power; a practical one needs gate or base drive power, and some devices cannot be turned off from the gate (thyristor).
- **Stress limits:** an ideal switch tolerates any dv/dt, di/dt and $I^2t$; a practical one has limited dv/dt and di/dt ratings (snubbers needed), an $I^2t$ limit (fuse needed) and a safe operating area.
- **Heat:** a practical switch has thermal resistance and a maximum junction temperature (150–200 °C), so it needs a heat sink.
- Sketch: during turn-on the current rises while the voltage falls; $p = vi$ forms a triangle at each edge (switching loss) and a small rectangle in between (conduction loss).

<!-- copy:A1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **On state:** an ideal switch has zero voltage drop and carries any current; a practical switch has an on-state drop of about 1–3 V (or a resistance $R_{ON}$), which gives a **conduction loss** $P_{ON} = V_{ON}I$, and a limited current rating.
> %| - **Off state:** an ideal switch blocks any voltage with zero leakage; a practical switch has a finite breakdown voltage and a small leakage current.
> %| - **Switching:** an ideal switch changes state instantly; a practical one needs $t_{on} = t_d + t_r$ and $t_{off} = t_s + t_f$. Voltage and current overlap during each edge, which gives a **switching loss** proportional to the switching frequency $f_s$ and limits how fast it can switch.
> %| - **Control:** an ideal switch needs no drive power; a practical one needs gate or base drive power, and some devices cannot be turned off from the gate (thyristor).
> %| - **Stress limits:** an ideal switch tolerates any dv/dt, di/dt and $I^2t$; a practical one has limited dv/dt and di/dt ratings (snubbers needed), an $I^2t$ limit (fuse needed) and a safe operating area.
> %| - **Heat:** a practical switch has thermal resistance and a maximum junction temperature (150–200 °C), so it needs a heat sink.
> %| - Sketch: during turn-on the current rises while the voltage falls; $p = vi$ forms a triangle at each edge (switching loss) and a small rectangle in between (conduction loss).
> ```
<!-- /copy -->

### A2 Protection against high current, high voltage, high temperature 🔴
*More, for when the question is worded differently:* [[Topic 1 - Introduction, Switches, Protection and Losses#4. Protection high current, high voltage, high temperature|Topic 1 · 4. Protection: high current, high voltage, high temperature]] · [[Topic 1 - Introduction, Switches, Protection and Losses#5. Thermal model (Lecture 4 slide 32)|Topic 1 · 5. Thermal model]] · [[Topic 4 - Power Transistors#8. di/dt and dv/dt limits and snubbers (slides 33–35)|Topic 4 · 8. di/dt and dv/dt limits and snubbers]] · [[#Index|↑ index]]
- **High current:**
  - fast semiconductor **fuse** in series, chosen so $I^2t_{fuse} < I^2t_{device}$ (the fuse clears first);
  - **current sensing** (shunt, Hall sensor, desaturation detection) that turns the gate off within microseconds (transistors, GTO);
  - a **crowbar** thyristor that shorts the supply so the fuse or breaker opens;
  - a small **series inductor** that limits di/dt at turn-on.
- **High voltage:**
  - **RC snubber** across the device to limit dv/dt and the turn-off overshoot;
  - **clamps:** MOV or TVS diode across the supply, RCD clamp across the device;
  - **freewheeling diode** across inductive loads, so $L\,di/dt$ cannot build up a spike;
  - voltage rating 1.5–2 times the working voltage; sharing resistors and capacitors for devices in series.
- **High temperature:**
  - **heat sink** sized with $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$, thermal paste to lower $R_{CS}$, fan or liquid cooling;
  - **temperature sensor** (NTC) with derating or shutdown;
  - lower losses: lower $f_s$, soft switching, snubbers.

<!-- copy:A2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **High current:**
> %|   - fast semiconductor **fuse** in series, chosen so $I^2t_{fuse} < I^2t_{device}$ (the fuse clears first);
> %|   - **current sensing** (shunt, Hall sensor, desaturation detection) that turns the gate off within microseconds (transistors, GTO);
> %|   - a **crowbar** thyristor that shorts the supply so the fuse or breaker opens;
> %|   - a small **series inductor** that limits di/dt at turn-on.
> %| - **High voltage:**
> %|   - **RC snubber** across the device to limit dv/dt and the turn-off overshoot;
> %|   - **clamps:** MOV or TVS diode across the supply, RCD clamp across the device;
> %|   - **freewheeling diode** across inductive loads, so $L\,di/dt$ cannot build up a spike;
> %|   - voltage rating 1.5–2 times the working voltage; sharing resistors and capacitors for devices in series.
> %| - **High temperature:**
> %|   - **heat sink** sized with $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$, thermal paste to lower $R_{CS}$, fan or liquid cooling;
> %|   - **temperature sensor** (NTC) with derating or shutdown;
> %|   - lower losses: lower $f_s$, soft switching, snubbers.
> ```
<!-- /copy -->

### A3 Choosing a switch for a DC/DC converter 🟡 2025
*More, for when the question is worded differently:* [[Topic 1 - Introduction, Switches, Protection and Losses#3.4 Choosing a switch for a converter (2025 Q1c)|Topic 1 · 3.4 Choosing a switch for a converter]] · [[Topic 1 - Introduction, Switches, Protection and Losses#3.2 Switch specifications (revision slides 19–23)|Topic 1 · 3.2 Switch specifications]] · [[Topic 4 - Power Transistors#6. Comparison (slide 31, Rashid table 4.2)|Topic 4 · 6. Comparison]] · [[#Index|↑ index]]
- **Voltage rating:** the blocking voltage must exceed the supply plus overshoot, typically 1.5–2 × $V_s$.
- **Current rating:** average, rms and peak (repetitive and surge) switch current; $I^2t$ for the fuse.
- **Switching speed:** $t_{on}$ and $t_{off}$ must be small compared with the period $1/f_s$, since the converter switches at kHz.
- **Conduction loss:** low $R_{DS(on)}$ (MOSFET) or $V_{CE(sat)}$ (IGBT, BJT).
- **Switching loss:** low gate charge and capacitances, because $P_{sw} \propto f_s$.
- **dv/dt and di/dt ratings** and the **safe operating area** (SOA).
- **Thermal:** maximum junction temperature and thermal resistance $R_{JC}$, which set the heat sink.
- **Drive requirements:** a voltage-driven device (MOSFET, IGBT) needs almost no drive power; gate threshold and charge.
- **Body diode / reverse recovery** of the freewheeling diode (fast recovery, Schottky or SiC at high $f_s$).
- **Typical choice:** MOSFET at low voltage and high frequency, IGBT at high voltage and power, SiC MOSFET for both. Then cost and size.

<!-- copy:A3 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Voltage rating:** the blocking voltage must exceed the supply plus overshoot, typically 1.5–2 × $V_s$.
> %| - **Current rating:** average, rms and peak (repetitive and surge) switch current; $I^2t$ for the fuse.
> %| - **Switching speed:** $t_{on}$ and $t_{off}$ must be small compared with the period $1/f_s$, since the converter switches at kHz.
> %| - **Conduction loss:** low $R_{DS(on)}$ (MOSFET) or $V_{CE(sat)}$ (IGBT, BJT).
> %| - **Switching loss:** low gate charge and capacitances, because $P_{sw} \propto f_s$.
> %| - **dv/dt and di/dt ratings** and the **safe operating area** (SOA).
> %| - **Thermal:** maximum junction temperature and thermal resistance $R_{JC}$, which set the heat sink.
> %| - **Drive requirements:** a voltage-driven device (MOSFET, IGBT) needs almost no drive power; gate threshold and charge.
> %| - **Body diode / reverse recovery** of the freewheeling diode (fast recovery, Schottky or SiC at high $f_s$).
> %| - **Typical choice:** MOSFET at low voltage and high frequency, IGBT at high voltage and power, SiC MOSFET for both. Then cost and size.
> ```
<!-- /copy -->

### A4 Functions of the drive circuit 🟡 2025
*More, for when the question is worded differently:* [[Topic 4 - Power Transistors#12. What the drive circuit does (2025 Q1d)|Topic 4 · 12. What the drive circuit does]] · [[Topic 4 - Power Transistors#9. Gate and base drive (slides 36–38)|Topic 4 · 9. Gate and base drive]] · [[Topic 4 - Power Transistors#10. Isolation of gate drives (slides 39–41)|Topic 4 · 10. Isolation of gate drives]] · [[#Index|↑ index]]
- **Amplify** the low-power control (PWM) signal to the voltage and current the gate or base needs, with low output impedance so it can **source and sink large peak currents** (totem-pole stage). This charges and discharges the gate capacitance quickly and gives short switching times and low switching loss.
- **Isolate** the control electronics from the power circuit: the gate voltage must be applied between gate and source, and the source of a high-side switch floats at the switching node. Use a **pulse transformer**, an **optocoupler**, or a bootstrap or isolated supply.
- **Correct turn-off:** pull the gate low (or negative) fast, so the switch turns off quickly and cannot be turned back on by dv/dt.
- **Dead time** between the two switches of one leg, against shoot-through.
- **Protection:** overcurrent and desaturation detection with soft turn-off, undervoltage lockout of the gate supply.
- For a thyristor: give a gate pulse long and strong enough to reach the latching current (pulse train for inductive loads).

<!-- copy:A4 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Amplify** the low-power control (PWM) signal to the voltage and current the gate or base needs, with low output impedance so it can **source and sink large peak currents** (totem-pole stage). This charges and discharges the gate capacitance quickly and gives short switching times and low switching loss.
> %| - **Isolate** the control electronics from the power circuit: the gate voltage must be applied between gate and source, and the source of a high-side switch floats at the switching node. Use a **pulse transformer**, an **optocoupler**, or a bootstrap or isolated supply.
> %| - **Correct turn-off:** pull the gate low (or negative) fast, so the switch turns off quickly and cannot be turned back on by dv/dt.
> %| - **Dead time** between the two switches of one leg, against shoot-through.
> %| - **Protection:** overcurrent and desaturation detection with soft turn-off, undervoltage lockout of the gate supply.
> %| - For a thyristor: give a gate pulse long and strong enough to reach the latching current (pulse train for inductive loads).
> ```
<!-- /copy -->

### A5 Si vs SiC (vs GaN) 🟡 2022
*More, for when the question is worded differently:* [[Topic 1 - Introduction, Switches, Protection and Losses#7. Si vs SiC vs GaN (2022 Q1c)|Topic 1 · 7. Si vs SiC vs GaN]] · [[Topic 4 - Power Transistors#1. Introduction and SiC (slides 4–6)|Topic 4 · 1. Introduction and SiC]] · [[#Index|↑ index]]
- SiC is a **wide-band-gap** material (≈ 3.3 eV vs 1.1 eV for Si) with about **10 × the critical breakdown field**.
- For the same voltage, a SiC device can be about a tenth as thick, so the **on-state resistance and conduction loss are much lower**.
- It works at **higher temperature** (200 °C+) and conducts heat about **3 × better**, so the heat sink shrinks.
- SiC Schottky diodes and MOSFETs are majority-carrier devices with **practically no reverse recovery**. Switching losses drop, so the switching frequency can rise, which shrinks L and C and reduces EMI.
- GaN is similar (wide band gap) and the fastest (MHz), but mostly for 100–650 V.
- Silicon's advantages: low cost and maturity. It is close to its physical limits.

<!-- copy:A5 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - SiC is a **wide-band-gap** material (≈ 3.3 eV vs 1.1 eV for Si) with about **10 × the critical breakdown field**.
> %| - For the same voltage, a SiC device can be about a tenth as thick, so the **on-state resistance and conduction loss are much lower**.
> %| - It works at **higher temperature** (200 °C+) and conducts heat about **3 × better**, so the heat sink shrinks.
> %| - SiC Schottky diodes and MOSFETs are majority-carrier devices with **practically no reverse recovery**. Switching losses drop, so the switching frequency can rise, which shrinks L and C and reduces EMI.
> %| - GaN is similar (wide band gap) and the fastest (MHz), but mostly for 100–650 V.
> %| - Silicon's advantages: low cost and maturity. It is close to its physical limits.
> ```
<!-- /copy -->

### A6 Classifying devices by control ⚪
*More, for when the question is worded differently:* [[Topic 1 - Introduction, Switches, Protection and Losses#3.3 Classifying devices by their control characteristics (slides 24–26)|Topic 1 · 3.3 Classifying devices by their control characteristics]] · [[#Index|↑ index]]
- **Uncontrolled:** diode, which conducts when forward biased.
- **Controlled on, not off:** thyristor (SCR), which latches on with a gate pulse and turns off only when its current falls below the holding current.
- **Controlled on and off:** BJT, MOSFET, IGBT, GTO.
  - Continuous gate signal needed: BJT, MOSFET, IGBT.
  - A pulse is enough: SCR, GTO.
- **Voltage-driven (MOS gate):** MOSFET, IGBT, with negligible drive power. **Current-driven:** BJT, which needs continuous base current.
- **Unidirectional current:** most devices. **Bidirectional:** TRIAC.

<!-- copy:A6 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Uncontrolled:** diode, which conducts when forward biased.
> %| - **Controlled on, not off:** thyristor (SCR), which latches on with a gate pulse and turns off only when its current falls below the holding current.
> %| - **Controlled on and off:** BJT, MOSFET, IGBT, GTO.
> %|   - Continuous gate signal needed: BJT, MOSFET, IGBT.
> %|   - A pulse is enough: SCR, GTO.
> %| - **Voltage-driven (MOS gate):** MOSFET, IGBT, with negligible drive power. **Current-driven:** BJT, which needs continuous base current.
> %| - **Unidirectional current:** most devices. **Bidirectional:** TRIAC.
> ```
<!-- /copy -->

### A7 MOSFET vs BJT vs IGBT ⚪
*More, for when the question is worded differently:* [[Topic 4 - Power Transistors#6. Comparison (slide 31, Rashid table 4.2)|Topic 4 · 6. Comparison]] · [[Topic 4 - Power Transistors#3. Power MOSFET (slides 12–18)|Topic 4 · 3. Power MOSFET]] · [[Topic 4 - Power Transistors#4. BJT (slides 19–27)|Topic 4 · 4. BJT]] · [[Topic 4 - Power Transistors#5. IGBT (slides 28–30)|Topic 4 · 5. IGBT]] · [[#Index|↑ index]]
- **MOSFET:** voltage-controlled, fastest (hundreds of kHz), tiny gate power, easy to parallel (R_DS rises with temperature). Its on-state drop is high at high voltage, so it is used at low and medium voltage.
- **BJT:** current-controlled (large base current, high drive loss), low on-state drop, slower (≈ 20 kHz), stored-charge delay and second breakdown. Largely replaced.
- **IGBT:** a MOS gate (easy drive) with a bipolar output (low on-state drop at high voltage). Switching speed in between; used for high voltage and power (kV, kA): drives, inverters.

<!-- copy:A7 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **MOSFET:** voltage-controlled, fastest (hundreds of kHz), tiny gate power, easy to parallel (R_DS rises with temperature). Its on-state drop is high at high voltage, so it is used at low and medium voltage.
> %| - **BJT:** current-controlled (large base current, high drive loss), low on-state drop, slower (≈ 20 kHz), stored-charge delay and second breakdown. Largely replaced.
> %| - **IGBT:** a MOS gate (easy drive) with a bipolar output (low on-state drop at high voltage). Switching speed in between; used for high voltage and power (kV, kA): drives, inverters.
> ```
<!-- /copy -->

### A8 Snubbers: di/dt and dv/dt protection ⚪
*More, for when the question is worded differently:* [[Topic 4 - Power Transistors#8. di/dt and dv/dt limits and snubbers (slides 33–35)|Topic 4 · 8. di/dt and dv/dt limits and snubbers]] · [[Topic 7 - Thyristors and Controlled Rectifiers#6. Protection (Rev. slides 21–22)|Topic 7 · 6. Protection]] · [[#Index|↑ index]]
- **di/dt at turn-on:** the conducting area needs time to spread, and too fast a current rise makes a hot spot. A **series inductor** $L_s$ limits it: $di/dt = V_s/L_s$, so $L_s = V_st_r/I_L$.
- **dv/dt at turn-off:** the junction capacitance carries $i = C_J\,dv/dt$, which can damage the device or falsely trigger a thyristor. An **RC(D) snubber across the device** takes over the load current: $dv/dt = I_L/C_s$, so $C_s = I_Lt_f/V_s$.
- $R_s$ damps the $L_s$–$C_s$ ringing ($R_s = 2\sqrt{L_s/C_s}$) and limits the capacitor discharge at the next turn-on. $C_s$ must discharge within the off time ($3R_sC_s \le T_s$).
- Price: the snubber loss $P = \tfrac12C_sV_s^2f_s$ is moved from the device to the resistor, not removed.

<!-- copy:A8 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **di/dt at turn-on:** the conducting area needs time to spread, and too fast a current rise makes a hot spot. A **series inductor** $L_s$ limits it: $di/dt = V_s/L_s$, so $L_s = V_st_r/I_L$.
> %| - **dv/dt at turn-off:** the junction capacitance carries $i = C_J\,dv/dt$, which can damage the device or falsely trigger a thyristor. An **RC(D) snubber across the device** takes over the load current: $dv/dt = I_L/C_s$, so $C_s = I_Lt_f/V_s$.
> %| - $R_s$ damps the $L_s$–$C_s$ ringing ($R_s = 2\sqrt{L_s/C_s}$) and limits the capacitor discharge at the next turn-on. $C_s$ must discharge within the off time ($3R_sC_s \le T_s$).
> %| - Price: the snubber loss $P = \tfrac12C_sV_s^2f_s$ is moved from the device to the resistor, not removed.
> ```
<!-- /copy -->

### A9 Losses and the heat sink ⚪
*More, for when the question is worded differently:* [[Topic 1 - Introduction, Switches, Protection and Losses#3.1 Losses (eqs. 1.3–1.4 on slides 17–18)|Topic 1 · 3.1 Losses]] · [[Topic 1 - Introduction, Switches, Protection and Losses#5. Thermal model (Lecture 4 slide 32)|Topic 1 · 5. Thermal model]] · [[Topic 4 - Power Transistors#7. Power derating and heat sink (slide 32)|Topic 4 · 7. Power derating and heat sink]] · [[#Index|↑ index]]
- **Conduction loss** while on: $V_{ON}I_{avg}$ or $R_{ON}I_{rms}^2$.
- **Switching loss** at every edge: $P_{sw} \approx \tfrac12V_sI(t_{on} + t_{off})f_s$, proportional to $f_s$.
- Also blocking (leakage) loss and gate drive loss, both small.
- **Thermal model:** heat flows junction → case → sink → ambient through thermal resistances in series: $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$. Pick the heat sink so that $T_J$ stays below its maximum.

<!-- copy:A9 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Conduction loss** while on: $V_{ON}I_{avg}$ or $R_{ON}I_{rms}^2$.
> %| - **Switching loss** at every edge: $P_{sw} \approx \tfrac12V_sI(t_{on} + t_{off})f_s$, proportional to $f_s$.
> %| - Also blocking (leakage) loss and gate drive loss, both small.
> %| - **Thermal model:** heat flows junction → case → sink → ambient through thermal resistances in series: $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$. Pick the heat sink so that $T_J$ stays below its maximum.
> ```
<!-- /copy -->

### A10 Series and parallel devices ⚪
*More, for when the question is worded differently:* [[Topic 2 - Power Diodes and Diode Circuits#4. Series-connected diodes (slides 12–15)|Topic 2 · 4. Series-connected diodes]] · [[Topic 2 - Power Diodes and Diode Circuits#5. Parallel-connected diodes (slides 16–17)|Topic 2 · 5. Parallel-connected diodes]] · [[Topic 4 - Power Transistors#11. Series and parallel operation (old slide 44)|Topic 4 · 11. Series and parallel operation]] · [[#Index|↑ index]]
- **Series** (for more voltage): the devices carry the same leakage current, so the one with the lower leakage would take most of the voltage. **Sharing resistors** across each device fix the static sharing, and **capacitors** the dynamic sharing. Gate signals must be synchronous.
- **Parallel** (for more current): the device with the lower forward drop takes more current and, for diodes and BJTs, heats up and takes even more (thermal runaway). Fixes: small **series resistors** (static) and **coupled inductors** (dynamic). MOSFETs share naturally ($R_{DS}$ rises with temperature).

---

## B. Diodes

<!-- copy:A10 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Series** (for more voltage): the devices carry the same leakage current, so the one with the lower leakage would take most of the voltage. **Sharing resistors** across each device fix the static sharing, and **capacitors** the dynamic sharing. Gate signals must be synchronous.
> %| - **Parallel** (for more current): the device with the lower forward drop takes more current and, for diodes and BJTs, heats up and takes even more (thermal runaway). Fixes: small **series resistors** (static) and **coupled inductors** (dynamic). MOSFETs share naturally ($R_{DS}$ rises with temperature).
> %|
> %| ---
> ```
<!-- /copy -->

### B1 Reverse recovery: what it is and its impact 🔴
*More, for when the question is worded differently:* [[Topic 2 - Power Diodes and Diode Circuits#2. Reverse recovery (slides 9–11)|Topic 2 · 2. Reverse recovery]] · [[#Index|↑ index]]
- When a conducting diode is switched off, the stored minority carriers keep it **conducting backwards** for the reverse recovery time $t_{rr} = t_a + t_b$.
- The reverse current peaks at $I_{RR} = t_a\,di/dt$. The stored charge is $Q_{RR} \approx \tfrac12I_{RR}t_{rr}$. Softness factor $SF = t_b/t_a$.
- **Impact:**
  - **recovery loss:** the diode carries reverse current with reverse voltage across it, about $Q_{RR}V_Rf_s$, growing with the switching frequency;
  - $I_{RR}$ flows through the switch that is turning on, giving an **extra current peak** and turn-on loss in that switch;
  - a snappy end of $I_{RR}$ (small SF) gives **$L\,di/dt$ voltage spikes**, ringing and EMI, so a snubber is needed;
  - it **limits the switching frequency**: $t_{rr}$ must be small compared with the period. Fast-recovery, Schottky or SiC diodes go in choppers and inverters; slow diodes are fine at 50 Hz.
- Plot: the forward current falls at di/dt, crosses zero, continues to $-I_{RR}$ at $t_a$, then decays to zero at $t_{rr}$. The shaded triangle is $Q_{RR}$ (`pe_recovery(trr, didt, SF)`).

<!-- copy:B1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - When a conducting diode is switched off, the stored minority carriers keep it **conducting backwards** for the reverse recovery time $t_{rr} = t_a + t_b$.
> %| - The reverse current peaks at $I_{RR} = t_a\,di/dt$. The stored charge is $Q_{RR} \approx \tfrac12I_{RR}t_{rr}$. Softness factor $SF = t_b/t_a$.
> %| - **Impact:**
> %|   - **recovery loss:** the diode carries reverse current with reverse voltage across it, about $Q_{RR}V_Rf_s$, growing with the switching frequency;
> %|   - $I_{RR}$ flows through the switch that is turning on, giving an **extra current peak** and turn-on loss in that switch;
> %|   - a snappy end of $I_{RR}$ (small SF) gives **$L\,di/dt$ voltage spikes**, ringing and EMI, so a snubber is needed;
> %|   - it **limits the switching frequency**: $t_{rr}$ must be small compared with the period. Fast-recovery, Schottky or SiC diodes go in choppers and inverters; slow diodes are fine at 50 Hz.
> %| - Plot: the forward current falls at di/dt, crosses zero, continues to $-I_{RR}$ at $t_a$, then decays to zero at $t_{rr}$. The shaded triangle is $Q_{RR}$ (pe_recovery(trr, didt, SF)).
> ```
<!-- /copy -->

### B2 Diode types ⚪
*More, for when the question is worded differently:* [[Topic 2 - Power Diodes and Diode Circuits#3. Diode types (Lecture 2 slides 13–18)|Topic 2 · 3. Diode types]] · [[#Index|↑ index]]
- **General purpose:** $t_{rr} \approx 25$ µs, up to kV and kA, for 50 Hz rectifiers.
- **Fast recovery:** $t_{rr} < 5$ µs (down to 50 ns), for choppers and inverters.
- **Schottky** (metal–semiconductor): practically no recovery and a low forward drop, but higher leakage and ≤ 100 V, for low-voltage high-current supplies.
- **SiC Schottky:** no reverse recovery at 600 V and above, for high-frequency converters.

<!-- copy:B2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **General purpose:** $t_{rr} \approx 25$ µs, up to kV and kA, for 50 Hz rectifiers.
> %| - **Fast recovery:** $t_{rr} < 5$ µs (down to 50 ns), for choppers and inverters.
> %| - **Schottky** (metal–semiconductor): practically no recovery and a low forward drop, but higher leakage and ≤ 100 V, for low-voltage high-current supplies.
> %| - **SiC Schottky:** no reverse recovery at 600 V and above, for high-frequency converters.
> ```
<!-- /copy -->

### B3 Freewheeling diode ⚪
*More, for when the question is worded differently:* [[Topic 2 - Power Diodes and Diode Circuits#7. Freewheeling diode with a switched RL load (slides 30–33)|Topic 2 · 7. Freewheeling diode with a switched RL load]] · [[#Index|↑ index]]
- An inductive load's current cannot stop instantly. When the switch opens, $L\,di/dt$ would create a huge voltage spike across the switch.
- A diode $D_m$ **across the load** gives the current a path: it keeps flowing and decays as $i = I_1e^{-tR/L}$ while the stored energy is dissipated in R.
- This protects the switch, makes the load current continuous, and clamps the output voltage to about 0 V instead of negative. It is the chopper's off-state path.

---

## C. Rectifiers

<!-- copy:B3 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - An inductive load's current cannot stop instantly. When the switch opens, $L\,di/dt$ would create a huge voltage spike across the switch.
> %| - A diode $D_m$ **across the load** gives the current a path: it keeps flowing and decays as $i = I_1e^{-tR/L}$ while the stored energy is dissipated in R.
> %| - This protects the switch, makes the load current continuous, and clamps the output voltage to about 0 V instead of negative. It is the chopper's off-state path.
> %|
> %| ---
> ```
<!-- /copy -->

### C1 Single-phase bridge: operation and waveforms 🔴
*More, for when the question is worded differently:* [[Topic 3 - Diode Rectifiers#2. Single-phase rectifiers with a resistive load (Rev. slides 6–8)|Topic 3 · 2. Single-phase rectifiers with a resistive load]] · [[Topic 3 - Diode Rectifiers#2.1 The three circuits|Topic 3 · 2.1 The three circuits]] · [[Topic 3 - Diode Rectifiers#1. Performance parameters (Rev. slides 3–5)|Topic 3 · 1. Performance parameters]] · [[#Index|↑ index]]
- **Positive half cycle:** D1 and D2 conduct, D3 and D4 are reverse biased. **Negative half cycle:** D3 and D4 conduct.
- So $v_o = |v_s|$: a full-wave rectified sine with ripple at $2f$ = 100 Hz, $V_{dc} = 2V_m/\pi$.
- **R load:** $i_o = v_o/R$, the same shape. Each diode carries a half-sine of peak $V_m/R$ every other half cycle (average $I_{dc}/2$). The input current $i_s = v_s/R$ is a sine in phase with $v_s$, so PF = 1.
- Each blocking diode sees $PIV = V_m$.
- Plot: `pe_rectifier(Vm, R)`.

<!-- copy:C1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Positive half cycle:** D1 and D2 conduct, D3 and D4 are reverse biased. **Negative half cycle:** D3 and D4 conduct.
> %| - So $v_o = |v_s|$: a full-wave rectified sine with ripple at $2f$ = 100 Hz, $V_{dc} = 2V_m/\pi$.
> %| - **R load:** $i_o = v_o/R$, the same shape. Each diode carries a half-sine of peak $V_m/R$ every other half cycle (average $I_{dc}/2$). The input current $i_s = v_s/R$ is a sine in phase with $v_s$, so PF = 1.
> %| - Each blocking diode sees $PIV = V_m$.
> %| - Plot: pe_rectifier(Vm, R).
> ```
<!-- /copy -->

### C2 Smoothing capacitor (+ effect on PF) 🟠
*More, for when the question is worded differently:* [[Topic 3 - Diode Rectifiers#7.4 The capacitor and the input power factor (2025 Q2c)|Topic 3 · 7.4 The capacitor and the input power factor]] · [[Topic 3 - Diode Rectifiers#7.2 C filter (Problem 2.7, old slides 35–36)|Topic 3 · 7.2 C filter]] · [[Topic 3 - Diode Rectifiers#7.3 LC filter (A.3.4 / A 2.4, old slides 37–41)|Topic 3 · 7.3 LC filter]] · [[#Index|↑ index]]
- The capacitor charges to $V_m$ at each peak. Then the diodes turn off and C discharges through R ($\tau = RC$) until the next half-sine climbs above it.
- Output: a DC level just below $V_m$ with a sawtooth ripple $V_{r(pp)} \approx \frac{V_m}{2fRC}$, average $V_{dc} \approx V_m - \frac{V_m}{4fRC}$. A larger C gives less ripple.
- **Effect on the power factor:** the diodes conduct only in a **short window just before each peak**, so the input current becomes **tall, narrow pulses**. These have a high crest factor and are rich in harmonics, so the distortion factor $I_{s1}/I_s$ falls and the **PF drops well below 1** (typically 0.5–0.7; the pulse also leads the voltage peak a little, displacement factor 0.85–0.95). A bigger C gives narrower pulses and a lower PF (e.g. 100 µF → 0.89, 1 mF → 0.60, 4.7 mF → 0.45 at 20 Ω). Fix: an L in series (LC filter) or a PFC boost stage.
- Plot: `pe_capfilter(Vm, R, C, PF=true)` (draws the narrow input-current pulses and prints the PF).

<!-- copy:C2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - The capacitor charges to $V_m$ at each peak. Then the diodes turn off and C discharges through R ($\tau = RC$) until the next half-sine climbs above it.
> %| - Output: a DC level just below $V_m$ with a sawtooth ripple $V_{r(pp)} \approx \frac{V_m}{2fRC}$, average $V_{dc} \approx V_m - \frac{V_m}{4fRC}$. A larger C gives less ripple.
> %| - **Effect on the power factor:** the diodes conduct only in a **short window just before each peak**, so the input current becomes **tall, narrow pulses**. These have a high crest factor and are rich in harmonics, so the distortion factor $I_{s1}/I_s$ falls and the **PF drops well below 1** (typically 0.5–0.7; the pulse also leads the voltage peak a little, displacement factor 0.85–0.95). A bigger C gives narrower pulses and a lower PF (e.g. 100 µF → 0.89, 1 mF → 0.60, 4.7 mF → 0.45 at 20 Ω). Fix: an L in series (LC filter) or a PFC boost stage.
> %| - Plot: pe_capfilter(Vm, R, C, PF=true) (draws the narrow input-current pulses and prints the PF).
> ```
<!-- /copy -->

### C3 Inductor in series / highly inductive load 🟠
*More, for when the question is worded differently:* [[Topic 3 - Diode Rectifiers#4.1 A series inductor with an R load what changes (2025 Q2d)|Topic 3 · 4.1 A series inductor with an R load: what changes]] · [[Topic 3 - Diode Rectifiers#4. Highly inductive load (Rev. slide 16, A.3.2 / A 2.2)|Topic 3 · 4. Highly inductive load]] · [[Topic 3 - Diode Rectifiers#3. Single-phase bridge with an RL + E load (Rev. slides 10–14)|Topic 3 · 3. Single-phase bridge with an RL + E load]] · [[#Index|↑ index]]
- The inductor opposes changes of current, so it **smooths $i_o$** toward its average $I_{dc} = V_{dc}/R$. The ripple is at $2f$ and shrinks as $\omega L/R$ grows.
- With continuous current the diodes still commutate at the zero crossings, so **$v_o$ is still $|v_s|$** and $V_{dc} = 2V_m/\pi$ does not change. Only the current waveform changes.
- **Highly inductive load** ($\omega L \gg R$): $i_o \approx I_a$ is constant. Each diode carries a 180° rectangular block, and the **input current becomes a square wave** $\pm I_a$ in phase with $v_s$: $I_{s1} = 0.9I_a$, THD 48 %, PF 0.9.
- With a back-emf E the current can become discontinuous if E is large or L small.
- **No L or f given (2025 Q2d):** "f and L are not given; I assume f = 50 Hz and ωL = R (L = R/ω = 64 mH for 20 Ω). As long as $i_o$ is continuous, $v_o = |v_s|$ is unchanged ($V_{dc} = 2V_m/\pi$); the inductor only smooths $i_o$ toward $I_{dc} = V_{dc}/R$, and a larger L makes it flatter (input current → square wave, PF → 0.90)." Formula sheet: *Single-phase bridge, RL + E load*, type ωL/R = 1 instead of L.
- Plot: `pe_rectifier_rle(Vm, R, L, 0)` (first argument is the PEAK voltage).

<!-- copy:C3 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - The inductor opposes changes of current, so it **smooths $i_o$** toward its average $I_{dc} = V_{dc}/R$. The ripple is at $2f$ and shrinks as $\omega L/R$ grows.
> %| - With continuous current the diodes still commutate at the zero crossings, so **$v_o$ is still $|v_s|$** and $V_{dc} = 2V_m/\pi$ does not change. Only the current waveform changes.
> %| - **Highly inductive load** ($\omega L \gg R$): $i_o \approx I_a$ is constant. Each diode carries a 180° rectangular block, and the **input current becomes a square wave** $\pm I_a$ in phase with $v_s$: $I_{s1} = 0.9I_a$, THD 48 %, PF 0.9.
> %| - With a back-emf E the current can become discontinuous if E is large or L small.
> %| - **No L or f given (2025 Q2d):** "f and L are not given; I assume f = 50 Hz and ωL = R (L = R/ω = 64 mH for 20 Ω). As long as $i_o$ is continuous, $v_o = |v_s|$ is unchanged ($V_{dc} = 2V_m/\pi$); the inductor only smooths $i_o$ toward $I_{dc} = V_{dc}/R$, and a larger L makes it flatter (input current → square wave, PF → 0.90)." Formula sheet: *Single-phase bridge, RL + E load*, type ωL/R = 1 instead of L.
> %| - Plot: pe_rectifier_rle(Vm, R, L, 0) (first argument is the PEAK voltage).
> ```
<!-- /copy -->

### C4 Three-phase bridge rectifier: operation 🟠
*More, for when the question is worded differently:* [[Topic 3 - Diode Rectifiers#6. Three-phase bridge rectifier (Rev. slides 22–28)|Topic 3 · 6. Three-phase bridge rectifier]] · [[Topic 3 - Diode Rectifiers#5. Multiphase star rectifiers (Rev. slides 18–21)|Topic 3 · 5. Multiphase star rectifiers]] · [[#Index|↑ index]]
- **Top diodes** D1, D3, D5: the one on the **most positive** phase conducts. **Bottom diodes** D4, D6, D2: the one on the **most negative** phase conducts.
- So $v_o$ = highest phase − lowest phase = **the largest line voltage at every instant**: six 60° caps per cycle (**6-pulse**, ripple at $6f$ = 300 Hz), $V_{dc} = \frac{3\sqrt3}{\pi}V_m = 1.654V_m$ ($V_m$ = peak phase voltage), ripple factor only about 4 %.
- Each diode conducts **120°**. The conducting pair changes every 60°: D1-D6, D1-D2, D3-D2, D3-D4, D5-D4, D5-D6.
- With an R load each line current is two 120° blocks per cycle shaped like the line voltage. PIV = $\sqrt3V_m$ (peak line voltage).
- Plot: `pe_rectifier3(Vm, R)`.

<!-- copy:C4 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Top diodes** D1, D3, D5: the one on the **most positive** phase conducts. **Bottom diodes** D4, D6, D2: the one on the **most negative** phase conducts.
> %| - So $v_o$ = highest phase − lowest phase = **the largest line voltage at every instant**: six 60° caps per cycle (**6-pulse**, ripple at $6f$ = 300 Hz), $V_{dc} = \frac{3\sqrt3}{\pi}V_m = 1.654V_m$ ($V_m$ = peak phase voltage), ripple factor only about 4 %.
> %| - Each diode conducts **120°**. The conducting pair changes every 60°: D1-D6, D1-D2, D3-D2, D3-D4, D5-D4, D5-D6.
> %| - With an R load each line current is two 120° blocks per cycle shaped like the line voltage. PIV = $\sqrt3V_m$ (peak line voltage).
> %| - Plot: pe_rectifier3(Vm, R).
> ```
<!-- /copy -->

### C5 Impact of load inductance, back-emf E, source inductance 🟡 2022
*More, for when the question is worded differently:* [[Topic 3 - Diode Rectifiers#3.3 Case 2 discontinuous current|Topic 3 · 3.3 Case 2: discontinuous current]] · [[Topic 3 - Diode Rectifiers#4. Highly inductive load (Rev. slide 16, A.3.2 / A 2.2)|Topic 3 · 4. Highly inductive load]] · [[Topic 3 - Diode Rectifiers#8. Effect of source inductance commutation overlap (Rev. slides 32–33)|Topic 3 · 8. Effect of source inductance: commutation overlap]] · [[#Index|↑ index]]
- **Load inductance:** smooths the load current (continuous, lower ripple) but makes the input current square-ish, so more input harmonics.
- **Back-emf E:** lowers the average current $I_{dc} = (V_{dc} - E)/R$. The diodes conduct only while $|v_s| > E$, so a large E (or small L) makes the current **discontinuous**.
- **Source inductance $L_c$:** the current cannot jump between diode pairs, so during the **overlap angle μ** two pairs conduct together and the output follows the average of the two phases. The average output drops by $V_x = 4fL_cI_{dc}$ (single-phase) or $6fL_cI_{dc}$ (three-phase), like an internal resistance that does not dissipate. It also softens the input current edges and notches the supply voltage.

<!-- copy:C5 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Load inductance:** smooths the load current (continuous, lower ripple) but makes the input current square-ish, so more input harmonics.
> %| - **Back-emf E:** lowers the average current $I_{dc} = (V_{dc} - E)/R$. The diodes conduct only while $|v_s| > E$, so a large E (or small L) makes the current **discontinuous**.
> %| - **Source inductance $L_c$:** the current cannot jump between diode pairs, so during the **overlap angle μ** two pairs conduct together and the output follows the average of the two phases. The average output drops by $V_x = 4fL_cI_{dc}$ (single-phase) or $6fL_cI_{dc}$ (three-phase), like an internal resistance that does not dissipate. It also softens the input current edges and notches the supply voltage.
> ```
<!-- /copy -->

### C6 What the performance parameters mean ⚪
*More, for when the question is worded differently:* [[Topic 3 - Diode Rectifiers#1. Performance parameters (Rev. slides 3–5)|Topic 3 · 1. Performance parameters]] · [[#Index|↑ index]]
- **Efficiency** $\eta = P_{dc}/P_{ac}$: the share of the load power that is DC. It is not a loss (ideal diodes); ideal = 1.
- **Form factor** $FF = V_{rms}/V_{dc}$ and **ripple factor** $RF = V_{ac}/V_{dc} = \sqrt{FF^2 - 1}$: how far the output is from pure DC (ideal FF = 1, RF = 0).
- **TUF** $= P_{dc}/(V_sI_s)$ with rms values: how much DC power you get per VA of transformer (ideal 1).
- **Power factor** $PF = P/(V_sI_s) = \frac{I_{s1}}{I_s}\cos\phi$ = distortion × displacement. **Crest factor** $CF = I_{s,peak}/I_s$ ($\sqrt2$ for a sine). **Harmonic factor / THD** $= \sqrt{(I_s/I_{s1})^2 - 1}$: distortion of the input current (ideal 0).
- Rule: power, PF and TUF always use **rms × rms**.

---

## D. DC-DC converters

<!-- copy:C6 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Efficiency** $\eta = P_{dc}/P_{ac}$: the share of the load power that is DC. It is not a loss (ideal diodes); ideal = 1.
> %| - **Form factor** $FF = V_{rms}/V_{dc}$ and **ripple factor** $RF = V_{ac}/V_{dc} = \sqrt{FF^2 - 1}$: how far the output is from pure DC (ideal FF = 1, RF = 0).
> %| - **TUF** $= P_{dc}/(V_sI_s)$ with rms values: how much DC power you get per VA of transformer (ideal 1).
> %| - **Power factor** $PF = P/(V_sI_s) = \frac{I_{s1}}{I_s}\cos\phi$ = distortion × displacement. **Crest factor** $CF = I_{s,peak}/I_s$ ($\sqrt2$ for a sine). **Harmonic factor / THD** $= \sqrt{(I_s/I_{s1})^2 - 1}$: distortion of the input current (ideal 0).
> %| - Rule: power, PF and TUF always use **rms × rms**.
> %|
> %| ---
> ```
<!-- /copy -->

### D1 DC chopper: basic principle 🟡 2022
*More, for when the question is worded differently:* [[Topic 5 - DC-DC Converters#1. The basic principle (2022 Q3a)|Topic 5 · 1. The basic principle]] · [[#Index|↑ index]]
- A switch connects the DC source to the load for $t_1 = kT$ and disconnects it for $(1-k)T$. A **freewheeling diode** carries the inductive load current while the switch is off.
- The output is a pulse train between $V_s$ and 0 with average $V_a = kV_s$ (step-down) and rms $\sqrt kV_s$. The load inductance smooths the current into an exponential sawtooth between $I_1$ and $I_2$.
- Control: **PWM** (constant f, vary $t_1$; the usual choice since the harmonics sit at known frequencies) or frequency modulation (vary f).
- k is made by comparing a sawtooth carrier with a DC reference: $k = V_{cr}/V_r$.

<!-- copy:D1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - A switch connects the DC source to the load for $t_1 = kT$ and disconnects it for $(1-k)T$. A **freewheeling diode** carries the inductive load current while the switch is off.
> %| - The output is a pulse train between $V_s$ and 0 with average $V_a = kV_s$ (step-down) and rms $\sqrt kV_s$. The load inductance smooths the current into an exponential sawtooth between $I_1$ and $I_2$.
> %| - Control: **PWM** (constant f, vary $t_1$; the usual choice since the harmonics sit at known frequencies) or frequency modulation (vary f).
> %| - k is made by comparing a sawtooth carrier with a DC reference: $k = V_{cr}/V_r$.
> ```
<!-- /copy -->

### D2 Four-quadrant converter driving a DC machine 🔴
*More, for when the question is worded differently:* [[Topic 5 - DC-DC Converters#6. Quadrants and the four-quadrant DC drive (slides 21–27)|Topic 5 · 6. Quadrants and the four-quadrant DC drive]] · [[#Index|↑ index]]
- An **H-bridge** (S1–S4 with anti-parallel diodes D1–D4) with the DC machine (R, L, back-emf E) between the two leg midpoints. The sign of $v_L$ sets the direction of rotation (E ∝ speed); the sign of $i_L$ sets the torque.
- **Quadrant I** ($v_L > 0$, $i_L > 0$): **forward motoring**; S1 chops, D4 freewheels; power flows to the machine.
- **Quadrant II** ($v_L > 0$, $i_L < 0$): **forward regenerative braking**; the machine acts as a generator; S4 chops, D1 returns the energy to the supply.
- **Quadrant III** ($v_L < 0$, $i_L < 0$): **reverse motoring**; S3 chops, D2 freewheels.
- **Quadrant IV** ($v_L < 0$, $i_L > 0$): **reverse regenerative braking**; S2 chops, D3 returns the energy.
- Physical meaning: the quadrant is the direction of power flow $p = v_Li_L$. Same signs = motoring, opposite signs = braking.
- Never turn on both switches of one leg (shoot-through): use dead time.

<!-- copy:D2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - An **H-bridge** (S1–S4 with anti-parallel diodes D1–D4) with the DC machine (R, L, back-emf E) between the two leg midpoints. The sign of $v_L$ sets the direction of rotation (E ∝ speed); the sign of $i_L$ sets the torque.
> %| - **Quadrant I** ($v_L > 0$, $i_L > 0$): **forward motoring**; S1 chops, D4 freewheels; power flows to the machine.
> %| - **Quadrant II** ($v_L > 0$, $i_L < 0$): **forward regenerative braking**; the machine acts as a generator; S4 chops, D1 returns the energy to the supply.
> %| - **Quadrant III** ($v_L < 0$, $i_L < 0$): **reverse motoring**; S3 chops, D2 freewheels.
> %| - **Quadrant IV** ($v_L < 0$, $i_L > 0$): **reverse regenerative braking**; S2 chops, D3 returns the energy.
> %| - Physical meaning: the quadrant is the direction of power flow $p = v_Li_L$. Same signs = motoring, opposite signs = braking.
> %| - Never turn on both switches of one leg (shoot-through): use dead time.
> ```
<!-- /copy -->

### D3 Continuous vs discontinuous current ⚪
*More, for when the question is worded differently:* [[Topic 5 - DC-DC Converters#4. Step-down chopper with an RL + E load (slides 10–14)|Topic 5 · 4. Step-down chopper with an RL + E load]] · [[#Index|↑ index]]
- **Continuous:** the load current never reaches zero ($I_1 > 0$). The freewheeling diode conducts for the whole off-time and $V_a = kV_s$ holds.
- **Discontinuous:** with a large back-emf E, small L or long off-time, the current decays to zero before the switch turns on again. The output then rises toward E during the dead interval, and the formulas no longer apply.
- **Condition:** continuous if $x = \frac{E}{V_s} < x_c = \frac{e^{kz} - 1}{e^z - 1}$ with $z = TR/L$ (equivalently $I_1 \ge 0$). Prove it by computing both numbers.

<!-- copy:D3 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Continuous:** the load current never reaches zero ($I_1 > 0$). The freewheeling diode conducts for the whole off-time and $V_a = kV_s$ holds.
> %| - **Discontinuous:** with a large back-emf E, small L or long off-time, the current decays to zero before the switch turns on again. The output then rises toward E during the dead interval, and the formulas no longer apply.
> %| - **Condition:** continuous if $x = \frac{E}{V_s} < x_c = \frac{e^{kz} - 1}{e^z - 1}$ with $z = TR/L$ (equivalently $I_1 \ge 0$). Prove it by computing both numbers.
> ```
<!-- /copy -->

### D4 Step-up chopper and regenerative braking ⚪
*More, for when the question is worded differently:* [[Topic 5 - DC-DC Converters#5. Step-up chopper (slides 16–19)|Topic 5 · 5. Step-up chopper]] · [[#Index|↑ index]]
- With the switch on, the source charges the inductor ($\Delta I = V_st_1/L$). With the switch off, the inductor's energy is pushed through a diode into the load **in series with $V_s$**, so the output is above the input: $V_o = V_s/(1-k)$.
- Into a battery E: energy transfer is controllable only for $0 < V_s < E$. This is how a DC motor (low E) brakes regeneratively and pushes energy back into a higher-voltage supply.

<!-- copy:D4 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - With the switch on, the source charges the inductor ($\Delta I = V_st_1/L$). With the switch off, the inductor's energy is pushed through a diode into the load **in series with $V_s$**, so the output is above the input: $V_o = V_s/(1-k)$.
> %| - Into a battery E: energy transfer is controllable only for $0 < V_s < E$. This is how a DC motor (low E) brakes regeneratively and pushes energy back into a higher-voltage supply.
> ```
<!-- /copy -->

### D5 Buck, boost, buck-boost regulators ⚪
*More, for when the question is worded differently:* [[Topic 5 - DC-DC Converters#7. Switching regulators buck, boost, buck-boost (lecture deck slides 25–37)|Topic 5 · 7. Switching regulators: buck, boost, buck-boost]] · [[#Index|↑ index]]
- Chopper + LC filter + feedback = regulator. Volt-seconds on L balance over a period.
- **Buck:** $V_a = kV_s$ (step-down), continuous output current, small output ripple $\Delta V_c = \Delta I/(8fC)$.
- **Boost:** $V_a = V_s/(1-k)$ (step-up), continuous input current. C alone feeds the load while the switch is on, so the output ripple is larger.
- **Buck-boost:** $V_a = -kV_s/(1-k)$: up or down, inverted polarity.
- Below the critical inductance $L_c$ the inductor current reaches zero each period (DCM), and the gain then depends on the load.

<!-- copy:D5 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - Chopper + LC filter + feedback = regulator. Volt-seconds on L balance over a period.
> %| - **Buck:** $V_a = kV_s$ (step-down), continuous output current, small output ripple $\Delta V_c = \Delta I/(8fC)$.
> %| - **Boost:** $V_a = V_s/(1-k)$ (step-up), continuous input current. C alone feeds the load while the switch is on, so the output ripple is larger.
> %| - **Buck-boost:** $V_a = -kV_s/(1-k)$: up or down, inverted polarity.
> %| - Below the critical inductance $L_c$ the inductor current reaches zero each period (DCM), and the gain then depends on the load.
> ```
<!-- /copy -->

### D6 PWM vs frequency modulation ⚪
*More, for when the question is worded differently:* [[Topic 5 - DC-DC Converters#1. The basic principle (2022 Q3a)|Topic 5 · 1. The basic principle]] · [[#Index|↑ index]]
- **PWM:** constant switching frequency, vary the on-time. The harmonics are at known multiples of f, so the filter is easy to design. This is the standard.
- **Frequency modulation:** fixed $t_1$ or $t_2$, vary f. It needs a wide frequency range for the full output range, and the harmonics land at unpredictable frequencies, so filtering is hard.

---

## E. Inverters

<!-- copy:D6 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **PWM:** constant switching frequency, vary the on-time. The harmonics are at known multiples of f, so the filter is easy to design. This is the standard.
> %| - **Frequency modulation:** fixed $t_1$ or $t_2$, vary f. It needs a wide frequency range for the full output range, and the harmonics land at unpredictable frequencies, so filtering is hard.
> %|
> %| ---
> ```
<!-- /copy -->

### E1 Square-wave bridge: output current with R, RL, RLC 🔴
*More, for when the question is worded differently:* [[Topic 6 - Inverters#3. Single-phase full bridge (H-bridge) (slides 10–11)|Topic 6 · 3. Single-phase full bridge]] · [[Topic 6 - Inverters#3.1 RLC load (Assignment 6.3 = 4.3; both exams' Q4c)|Topic 6 · 3.1 RLC load]] · [[Topic 6 - Inverters#2. Single-phase half-bridge (slides 6–9)|Topic 6 · 2. Single-phase half-bridge]] · [[#Index|↑ index]]
- With complementary 50 % gating (Q1&Q2 on for half a period, Q3&Q4 for the other half) the output voltage is a **square wave**: $\pm V_s$ for the full bridge, $\pm V_s/2$ for the half bridge with a split dc link (check the figure).
- **R load:** the current is a square wave in phase with the voltage, $\pm V/R$; only the transistors conduct.
- **RL load:** the current cannot jump. Each half period it rises or falls **exponentially** ($\tau = L/R$) and lags the voltage. Right after each voltage reversal the current still flows in the old direction **through the feedback diodes** (D1–D4), returning energy to the dc source, until it crosses zero and the transistors take over.
- **RLC load near resonance:** the series LC filters the harmonics, so the current is almost a sine at the fundamental.
- Fourier: $v_o = \sum_{n\,odd}\frac{4V_{sq}}{n\pi}\sin n\omega t$ ($V_{sq}$ = height of the square wave); each harmonic drives $I_n = V_n/Z_n$.
- Plot: `pe_inverter(Vs, R, L, C)`, with `Bridge="half"` for a half bridge.

<!-- copy:E1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - With complementary 50 % gating (Q1&Q2 on for half a period, Q3&Q4 for the other half) the output voltage is a **square wave**: $\pm V_s$ for the full bridge, $\pm V_s/2$ for the half bridge with a split dc link (check the figure).
> %| - **R load:** the current is a square wave in phase with the voltage, $\pm V/R$; only the transistors conduct.
> %| - **RL load:** the current cannot jump. Each half period it rises or falls **exponentially** ($\tau = L/R$) and lags the voltage. Right after each voltage reversal the current still flows in the old direction **through the feedback diodes** (D1–D4), returning energy to the dc source, until it crosses zero and the transistors take over.
> %| - **RLC load near resonance:** the series LC filters the harmonics, so the current is almost a sine at the fundamental.
> %| - Fourier: $v_o = \sum_{n\,odd}\frac{4V_{sq}}{n\pi}\sin n\omega t$ ($V_{sq}$ = height of the square wave); each harmonic drives $I_n = V_n/Z_n$.
> %| - Plot: pe_inverter(Vs, R, L, C), with Bridge="half" for a half bridge.
> ```
<!-- /copy -->

### E2 Three modulation techniques to improve power quality 🔴
*More, for when the question is worded differently:* [[Topic 6 - Inverters#5. Voltage control of single-phase inverters (slides 21–25)|Topic 6 · 5. Voltage control of single-phase inverters]] · [[Topic 6 - Inverters#5.3 Sinusoidal PWM (slide 24)|Topic 6 · 5.3 Sinusoidal PWM]] · [[Topic 6 - Inverters#6. Harmonic elimination with notches (Assignment 6.5 = 4.5)|Topic 6 · 6. Harmonic elimination with notches]] · [[Topic 6 - Inverters#7. Space-vector PWM (SVPWM.pdf)|Topic 6 · 7. Space-vector PWM]] · [[#Index|↑ index]]
- **Sinusoidal PWM (SPWM):** a sine reference (amplitude $A_r$, frequency $f_0$) is compared with a triangular carrier ($A_c$, $f_c$). The pulse widths follow the sine. $M = A_r/A_c$ sets the fundamental ($V_{o1} = MV_s/\sqrt2$ for $M \le 1$). The harmonics move up to around $m_f = f_c/f_0$, where a small filter or the load inductance removes them, and the low-order harmonics vanish.
- **Multiple-pulse (uniform) PWM:** p equal pulses per half cycle, width $\delta = M\pi/p$. $V_o = V_s\sqrt{p\delta/\pi}$. The harmonics move to around $2p$, higher than with single-pulse control.
- **Harmonic elimination (notches):** notches at chosen angles in each quarter wave cancel selected harmonics; two notches at 23.6° and 33.3° remove the 3rd and 5th.
- Also acceptable: **single-pulse control** (δ = 120° removes the 3rd), **modified SPWM** (carrier only in the first and last 60° of each half cycle: higher fundamental, fewer switchings), **space-vector PWM** (three-phase, 15 % more output than SPWM), **multilevel output**, an **output LC filter** tuned below the lowest-order harmonic.

<!-- copy:E2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Sinusoidal PWM (SPWM):** a sine reference (amplitude $A_r$, frequency $f_0$) is compared with a triangular carrier ($A_c$, $f_c$). The pulse widths follow the sine. $M = A_r/A_c$ sets the fundamental ($V_{o1} = MV_s/\sqrt2$ for $M \le 1$). The harmonics move up to around $m_f = f_c/f_0$, where a small filter or the load inductance removes them, and the low-order harmonics vanish.
> %| - **Multiple-pulse (uniform) PWM:** p equal pulses per half cycle, width $\delta = M\pi/p$. $V_o = V_s\sqrt{p\delta/\pi}$. The harmonics move to around $2p$, higher than with single-pulse control.
> %| - **Harmonic elimination (notches):** notches at chosen angles in each quarter wave cancel selected harmonics; two notches at 23.6° and 33.3° remove the 3rd and 5th.
> %| - Also acceptable: **single-pulse control** (δ = 120° removes the 3rd), **modified SPWM** (carrier only in the first and last 60° of each half cycle: higher fundamental, fewer switchings), **space-vector PWM** (three-phase, 15 % more output than SPWM), **multilevel output**, an **output LC filter** tuned below the lowest-order harmonic.
> ```
<!-- /copy -->

### E3 Cascaded multilevel inverter (5-level, 7-level) 🔴
*More, for when the question is worded differently:* [[Topic 6 - Inverters#8.3 Cascaded H-bridge (slides 51–55)|Topic 6 · 8.3 Cascaded H-bridge]] · [[Topic 6 - Inverters#8. Multilevel inverters (slides 31–57)|Topic 6 · 8. Multilevel inverters]] · [[#Index|↑ index]]
- Per phase, **s H-bridges**, each with its **own separate dc source** $V_{dc}$ (battery, PV, fuel cell). Their ac outputs are **in series**: $v_{an} = v_1 + v_2 + \dots + v_s$. Levels: $m = 2s + 1$, so **5-level = 2 bridges** ($0, \pm V_{dc}, \pm2V_{dc}$) and **7-level = 3 bridges** (up to $\pm3V_{dc}$).
- Each bridge outputs $+V_{dc}$ (Q1, Q2 on), $0$ (Q1, Q3 or Q2, Q4 on) or $-V_{dc}$ (Q3, Q4 on).
- Bridge k switches in at $\alpha_k$ and out at $180° - \alpha_k$ (negative between $180° + \alpha_k$ and $360° - \alpha_k$). With $\alpha_1 < \alpha_2 < \dots$ the sum is a **staircase** that approximates a sine. The angles set the fundamental and can cancel harmonics:
  $v_{an} = \sum_{n\,odd}\frac{4V_{dc}}{n\pi}(\cos n\alpha_1 + \cos n\alpha_2 + \dots)\sin n\omega t$
- Advantages: each switch blocks only $V_{dc}$, switching at the fundamental frequency (low loss), low THD, modular. Drawback: it needs **separate dc sources** for real power.
- Plot: `pe_multilevel(Vcell, 5)` (or 7); state the cell voltage you assume.

<!-- copy:E3 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - Per phase, **s H-bridges**, each with its **own separate dc source** $V_{dc}$ (battery, PV, fuel cell). Their ac outputs are **in series**: $v_{an} = v_1 + v_2 + \dots + v_s$. Levels: $m = 2s + 1$, so **5-level = 2 bridges** ($0, \pm V_{dc}, \pm2V_{dc}$) and **7-level = 3 bridges** (up to $\pm3V_{dc}$).
> %| - Each bridge outputs $+V_{dc}$ (Q1, Q2 on), $0$ (Q1, Q3 or Q2, Q4 on) or $-V_{dc}$ (Q3, Q4 on).
> %| - Bridge k switches in at $\alpha_k$ and out at $180° - \alpha_k$ (negative between $180° + \alpha_k$ and $360° - \alpha_k$). With $\alpha_1 < \alpha_2 < \dots$ the sum is a **staircase** that approximates a sine. The angles set the fundamental and can cancel harmonics:
> %|   $v_{an} = \sum_{n\,odd}\frac{4V_{dc}}{n\pi}(\cos n\alpha_1 + \cos n\alpha_2 + \dots)\sin n\omega t$
> %| - Advantages: each switch blocks only $V_{dc}$, switching at the fundamental frequency (low loss), low THD, modular. Drawback: it needs **separate dc sources** for real power.
> %| - Plot: pe_multilevel(Vcell, 5) (or 7); state the cell voltage you assume.
> ```
<!-- /copy -->

### E4 Multilevel types compared 🟡 2022
*More, for when the question is worded differently:* [[Topic 6 - Inverters#8.4 Comparison|Topic 6 · 8.4 Comparison]] · [[Topic 6 - Inverters#8.1 Diode-clamped (neutral-point-clamped) (slides 36–41)|Topic 6 · 8.1 Diode-clamped]] · [[Topic 6 - Inverters#8.2 Flying-capacitor (slides 42–50)|Topic 6 · 8.2 Flying-capacitor]] · [[#Index|↑ index]]
- **Diode-clamped (NPC):** m levels need (m − 1) series capacitors on one dc link and (m − 1)(m − 2) clamping diodes per leg. Always m − 1 neighbouring switches are on, in complementary pairs. Problems: the diode count explodes, and the capacitor voltages drift with real power.
- **Flying-capacitor:** the clamping diodes are replaced by capacitors. Redundant switch states allow capacitor balancing and real and reactive power control. Drawbacks: many large capacitors, complex control.
- **Cascaded H-bridge:** identical modular cells, the fewest components for a given number of levels, but separate dc sources (PV, batteries) or reactive-power-only use (STATCOM).
- Common advantage: a staircase close to a sine, each device blocks only part of $V_{dc}$, low switching frequency, smaller filters.

<!-- copy:E4 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Diode-clamped (NPC):** m levels need (m − 1) series capacitors on one dc link and (m − 1)(m − 2) clamping diodes per leg. Always m − 1 neighbouring switches are on, in complementary pairs. Problems: the diode count explodes, and the capacitor voltages drift with real power.
> %| - **Flying-capacitor:** the clamping diodes are replaced by capacitors. Redundant switch states allow capacitor balancing and real and reactive power control. Drawbacks: many large capacitors, complex control.
> %| - **Cascaded H-bridge:** identical modular cells, the fewest components for a given number of levels, but separate dc sources (PV, batteries) or reactive-power-only use (STATCOM).
> %| - Common advantage: a staircase close to a sine, each device blocks only part of $V_{dc}$, low switching frequency, smaller filters.
> ```
<!-- /copy -->

### E5 Half bridge vs full bridge ⚪
*More, for when the question is worded differently:* [[Topic 6 - Inverters#2. Single-phase half-bridge (slides 6–9)|Topic 6 · 2. Single-phase half-bridge]] · [[Topic 6 - Inverters#3. Single-phase full bridge (H-bridge) (slides 10–11)|Topic 6 · 3. Single-phase full bridge]] · [[#Index|↑ index]]
- **Half bridge:** one leg (two switches) and a split dc link (two capacitors, midpoint 0). The output is $\pm V_s/2$, $V_{o1} = 0.45V_s$. Each transistor still blocks $V_s$.
- **Full bridge:** two legs (four switches), output $\pm V_s$ (and 0 if wanted), $V_{o1} = 0.9V_s$: twice the voltage and four times the power for the same dc link, and no split capacitors.
- Both: THD of the square wave 48.3 %, LOH = 3rd.

<!-- copy:E5 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Half bridge:** one leg (two switches) and a split dc link (two capacitors, midpoint 0). The output is $\pm V_s/2$, $V_{o1} = 0.45V_s$. Each transistor still blocks $V_s$.
> %| - **Full bridge:** two legs (four switches), output $\pm V_s$ (and 0 if wanted), $V_{o1} = 0.9V_s$: twice the voltage and four times the power for the same dc link, and no split capacitors.
> %| - Both: THD of the square wave 48.3 %, LOH = 3rd.
> ```
<!-- /copy -->

### E6 Three-phase inverter: 180° vs 120° conduction ⚪
*More, for when the question is worded differently:* [[Topic 6 - Inverters#4.1 180° conduction (slides 13–18)|Topic 6 · 4.1 180° conduction]] · [[Topic 6 - Inverters#4.2 120° conduction (slides 19–20)|Topic 6 · 4.2 120° conduction]] · [[#Index|↑ index]]
- **180°:** each transistor conducts 180°, three are on at any time. The phase voltage is a six-step wave ($\pm V_s/3$, $\pm2V_s/3$); the line voltage is a 120° quasi-square wave with no triplen harmonics. Higher output ($V_L = 0.816V_s$); needs dead time.
- **120°:** each transistor conducts 120°, two are on at a time, and one phase floats. The output is lower ($V_L = 0.707V_s$), but the 60° gap in each leg removes the shoot-through risk.

<!-- copy:E6 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **180°:** each transistor conducts 180°, three are on at any time. The phase voltage is a six-step wave ($\pm V_s/3$, $\pm2V_s/3$); the line voltage is a 120° quasi-square wave with no triplen harmonics. Higher output ($V_L = 0.816V_s$); needs dead time.
> %| - **120°:** each transistor conducts 120°, two are on at a time, and one phase floats. The output is lower ($V_L = 0.707V_s$), but the 60° gap in each leg removes the shoot-through risk.
> ```
<!-- /copy -->

### E7 Space-vector PWM: the idea ⚪
*More, for when the question is worded differently:* [[Topic 6 - Inverters#7. Space-vector PWM (SVPWM.pdf)|Topic 6 · 7. Space-vector PWM]] · [[#Index|↑ index]]
- Three balanced phase voltages add up to **one vector of constant length rotating at ω** (Clarke transform to αβ).
- The inverter has 8 switching states: 6 active vectors (a hexagon) and 2 zero vectors. Each switching period, the reference vector is made as the **time average** of the two neighbouring active vectors and a zero vector (dwell times $T_1$, $T_2$, $T_0$).
- Result: about 15 % more output voltage than SPWM ($V_{ref,max} = V_s/\sqrt3$), lower harmonics and fewer switchings. It is the standard in motor drives.

---

## F. Thyristors and controlled rectifiers

<!-- copy:E7 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - Three balanced phase voltages add up to **one vector of constant length rotating at ω** (Clarke transform to αβ).
> %| - The inverter has 8 switching states: 6 active vectors (a hexagon) and 2 zero vectors. Each switching period, the reference vector is made as the **time average** of the two neighbouring active vectors and a zero vector (dwell times $T_1$, $T_2$, $T_0$).
> %| - Result: about 15 % more output voltage than SPWM ($V_{ref,max} = V_s/\sqrt3$), lower harmonics and fewer switchings. It is the standard in motor drives.
> %|
> %| ---
> ```
<!-- /copy -->

### F1 Thyristor: basic operation, vs diode, vs transistor 🔴
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#1.1 Thyristor vs diode vs transistor (2022 Q5a, 2023 Q4d, 2025 Q4d)|Topic 7 · 1.1 Thyristor vs diode vs transistor]] · [[Topic 7 - Thyristors and Controlled Rectifiers#1. Structure and static characteristic (Rev. slides 2–6)|Topic 7 · 1. Structure and static characteristic]] · [[Topic 7 - Thyristors and Controlled Rectifiers#2. Two-transistor model (lecture slide 10, Rev. slide 7)|Topic 7 · 2. Two-transistor model]] · [[#Index|↑ index]]
- Four layers p-n-p-n, three junctions, terminals anode, cathode and **gate**.
- **Reverse biased:** it blocks, like a diode. **Forward biased:** it **also blocks** (the middle junction is reverse biased) until a **gate pulse** is applied, or the breakover voltage, dv/dt, temperature or light triggers it.
- The gate pulse starts the regenerative action of the two-transistor model ($\alpha_1 + \alpha_2 \to 1$). Once the anode current exceeds the **latching current** $I_L$ it stays on, and the gate can be removed. Forward drop ≈ 1–2 V.
- It turns off only when the anode current falls below the **holding current** $I_H$ (line or forced commutation) for at least the turn-off time $t_q$. **The gate cannot turn it off** (except a GTO).
- **vs diode:** a diode conducts as soon as it is forward biased (uncontrolled); a thyristor conducts only after it is fired, so the **instant** of conduction (firing angle α), and therefore the average output, can be controlled.
- **vs transistor:** a transistor (BJT, MOSFET, IGBT) conducts only while it is driven and **can be turned off from its gate or base** at any time; a thyristor latches with one short pulse and needs the circuit to turn it off. Thyristors handle the highest voltages and currents (kV, kA) but switch slowly, so they suit line-frequency converters.

<!-- copy:F1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - Four layers p-n-p-n, three junctions, terminals anode, cathode and **gate**.
> %| - **Reverse biased:** it blocks, like a diode. **Forward biased:** it **also blocks** (the middle junction is reverse biased) until a **gate pulse** is applied, or the breakover voltage, dv/dt, temperature or light triggers it.
> %| - The gate pulse starts the regenerative action of the two-transistor model ($\alpha_1 + \alpha_2 \to 1$). Once the anode current exceeds the **latching current** $I_L$ it stays on, and the gate can be removed. Forward drop ≈ 1–2 V.
> %| - It turns off only when the anode current falls below the **holding current** $I_H$ (line or forced commutation) for at least the turn-off time $t_q$. **The gate cannot turn it off** (except a GTO).
> %| - **vs diode:** a diode conducts as soon as it is forward biased (uncontrolled); a thyristor conducts only after it is fired, so the **instant** of conduction (firing angle α), and therefore the average output, can be controlled.
> %| - **vs transistor:** a transistor (BJT, MOSFET, IGBT) conducts only while it is driven and **can be turned off from its gate or base** at any time; a thyristor latches with one short pulse and needs the circuit to turn it off. Thyristors handle the highest voltages and currents (kV, kA) but switch slowly, so they suit line-frequency converters.
> ```
<!-- /copy -->

### F2 Thyristor turn-on mechanisms 🟡 2022
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#3. Turn-on mechanisms (Rev. slides 8–9) — 2022 Q5b|Topic 7 · 3. Turn-on mechanisms]] · [[#Index|↑ index]]
- **Gate current:** the normal way, forward biased plus a positive gate pulse.
- **High forward voltage** above the breakover voltage $V_{BO}$: avalanche of the middle junction; can be destructive.
- **dv/dt:** a fast-rising anode voltage drives $i = C_J\,dv/dt$ through the junction capacitance, which acts as gate current (false triggering; an RC snubber prevents it).
- **Temperature:** leakage rises until $\alpha_1 + \alpha_2 \to 1$ (thermal runaway).
- **Light:** photons create carriers; used on purpose in light-activated SCRs.

<!-- copy:F2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Gate current:** the normal way, forward biased plus a positive gate pulse.
> %| - **High forward voltage** above the breakover voltage $V_{BO}$: avalanche of the middle junction; can be destructive.
> %| - **dv/dt:** a fast-rising anode voltage drives $i = C_J\,dv/dt$ through the junction capacitance, which acts as gate current (false triggering; an RC snubber prevents it).
> %| - **Temperature:** leakage rises until $\alpha_1 + \alpha_2 \to 1$ (thermal runaway).
> %| - **Light:** photons create carriers; used on purpose in light-activated SCRs.
> ```
<!-- /copy -->

### F3 SCR, TRIAC, DIAC, GTO 🟡 2022
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#5. The thyristor family (Rev. slides 12–20) — 2022 Q5c|Topic 7 · 5. The thyristor family]] · [[#Index|↑ index]]
- **SCR:** gate turns it on, it turns off only when the current falls below $I_H$, conducts one way. Used in rectifiers and HVDC.
- **TRIAC:** two antiparallel SCRs in one device; conducts **both ways**, fired by a positive or negative gate pulse. Used for AC phase control (dimmers, heaters).
- **DIAC:** **no gate**; conducts both ways once its breakover voltage is exceeded. Used to trigger TRIACs.
- **GTO:** turned on by a positive gate pulse and **off by a negative gate pulse**. Used in forced-commutation converters without commutation circuits.

<!-- copy:F3 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **SCR:** gate turns it on, it turns off only when the current falls below $I_H$, conducts one way. Used in rectifiers and HVDC.
> %| - **TRIAC:** two antiparallel SCRs in one device; conducts **both ways**, fired by a positive or negative gate pulse. Used for AC phase control (dimmers, heaters).
> %| - **DIAC:** **no gate**; conducts both ways once its breakover voltage is exceeded. Used to trigger TRIACs.
> %| - **GTO:** turned on by a positive gate pulse and **off by a negative gate pulse**. Used in forced-commutation converters without commutation circuits.
> ```
<!-- /copy -->

### F4 Thyristor protection circuit (L_s, D_m, RC) 🟡 2022
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#6. Protection (Rev. slides 21–22)|Topic 7 · 6. Protection]] · [[Topic 7 - Thyristors and Controlled Rectifiers#6.3 The 2022 Q5d circuit|Topic 7 · 6.3 The 2022 Q5d circuit]] · [[#Index|↑ index]]
- **Series inductor $L_s$:** limits the rate of rise of the anode current at turn-on, $di/dt = V_s/L_s$, so the conduction spreads over the whole junction (no hot spot).
- **Freewheeling diode $D_m$:** carries the inductive load current when the thyristor turns off, so the stored energy does not force a voltage spike across it.
- **RC snubber across the thyristor:** limits dv/dt (against false triggering) and damps the ringing at turn-off. R limits the capacitor discharge current into the thyristor at the next turn-on.

<!-- copy:F4 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Series inductor $L_s$:** limits the rate of rise of the anode current at turn-on, $di/dt = V_s/L_s$, so the conduction spreads over the whole junction (no hot spot).
> %| - **Freewheeling diode $D_m$:** carries the inductive load current when the thyristor turns off, so the stored energy does not force a voltage spike across it.
> %| - **RC snubber across the thyristor:** limits dv/dt (against false triggering) and damps the ringing at turn-off. R limits the capacitor discharge current into the thyristor at the next turn-on.
> ```
<!-- /copy -->

### F5 Controlled rectifier: how different DC levels are produced 🔴
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#9. Single-phase full converter (Rev. slides 26–31, lecture slides 31–36)|Topic 7 · 9. Single-phase full converter]] · [[Topic 7 - Thyristors and Controlled Rectifiers#9.1 Resistive load (L = 0, E = 0) — 2022 Q5f, 2023 Q3d(ii)|Topic 7 · 9.1 Resistive load]] · [[Topic 7 - Thyristors and Controlled Rectifiers#9.2 Highly inductive load, continuous current (Rev. slides 26–29)|Topic 7 · 9.2 Highly inductive load, continuous current]] · [[#Index|↑ index]]
- In the single-phase full converter, **T1 and T2 are fired at $\omega t = \alpha$** in the positive half cycle and **T3 and T4 at $\pi + \alpha$** in the negative one. Delaying the firing removes the front of each half-sine, so **the average output falls as α grows**.
- **R load** (the current stops at each zero crossing): $V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha)$, from $2V_m/\pi$ at α = 0 to 0 at α = 180°.
- **Highly inductive load** (continuous current; the thyristors keep conducting into the negative half cycle until the next pair fires): $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$. This is positive for α < 90° (rectifier) and **negative for α > 90°** (inverter mode: power goes back to the ac side if a source E on the DC side drives the current), so two-quadrant operation.
- Waveform for the R load: zero from 0 to α, jumps to $V_m\sin\alpha$ at the firing instant, follows the sine to zero at 180°, repeats every half cycle.
- Plot: `pe_converter(Vm, R, alpha)` with $V_m = \sqrt2V_s$.

<!-- copy:F5 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - In the single-phase full converter, **T1 and T2 are fired at $\omega t = \alpha$** in the positive half cycle and **T3 and T4 at $\pi + \alpha$** in the negative one. Delaying the firing removes the front of each half-sine, so **the average output falls as α grows**.
> %| - **R load** (the current stops at each zero crossing): $V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha)$, from $2V_m/\pi$ at α = 0 to 0 at α = 180°.
> %| - **Highly inductive load** (continuous current; the thyristors keep conducting into the negative half cycle until the next pair fires): $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$. This is positive for α < 90° (rectifier) and **negative for α > 90°** (inverter mode: power goes back to the ac side if a source E on the DC side drives the current), so two-quadrant operation.
> %| - Waveform for the R load: zero from 0 to α, jumps to $V_m\sin\alpha$ at the firing instant, follows the sine to zero at 180°, repeats every half cycle.
> %| - Plot: pe_converter(Vm, R, alpha) with $V_m = \sqrt2V_s$.
> ```
<!-- /copy -->

### F6 Thyristor turn-off: commutation and t_q ⚪
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#4. Turn-on and turn-off times (Rev. slides 10–11)|Topic 7 · 4. Turn-on and turn-off times]] · [[#Index|↑ index]]
- The thyristor turns off only when its current is brought below $I_H$ and kept there long enough for the stored carriers to recombine.
- **Turn-off time $t_q = t_{rr} + t_{rc}$**: the minimum time after the current reaches zero before forward voltage may be applied again. The circuit must give $t_c > t_q$.
- **Line (natural) commutation:** the ac supply reverses and reverse-biases the device (rectifiers, AC controllers).
- **Forced commutation:** an auxiliary circuit (e.g. a charged capacitor switched across it) forces the current to zero (DC circuits); GTOs and transistors avoid it.

<!-- copy:F6 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - The thyristor turns off only when its current is brought below $I_H$ and kept there long enough for the stored carriers to recombine.
> %| - **Turn-off time $t_q = t_{rr} + t_{rc}$**: the minimum time after the current reaches zero before forward voltage may be applied again. The circuit must give $t_c > t_q$.
> %| - **Line (natural) commutation:** the ac supply reverses and reverse-biases the device (rectifiers, AC controllers).
> %| - **Forced commutation:** an auxiliary circuit (e.g. a charged capacitor switched across it) forces the current to zero (DC circuits); GTOs and transistors avoid it.
> ```
<!-- /copy -->

### F7 Semi, full and dual converter ⚪
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#8. Controlled rectifiers overview (Rev. slides 24–25)|Topic 7 · 8. Controlled rectifiers: overview]] · [[Topic 7 - Thyristors and Controlled Rectifiers#10. Semiconverter (Rashid §10.3; only named on the slides)|Topic 7 · 10. Semiconverter]] · [[Topic 7 - Thyristors and Controlled Rectifiers#11. Single-phase dual converter (lecture slides 37–38)|Topic 7 · 11. Single-phase dual converter]] · [[Topic 7 - Thyristors and Controlled Rectifiers#12. Three-phase full and dual converters (lecture slides 39–41)|Topic 7 · 12. Three-phase full and dual converters]] · [[#Index|↑ index]]
- **Semiconverter** (2 thyristors + 2 diodes, or a freewheeling diode): $v_o$ is never negative, **one quadrant**, better displacement factor ($\cos(\alpha/2)$).
- **Full converter** (4 thyristors): $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$ with continuous current; **two quadrants** (rectifier for α < 90°, inverter for α > 90°).
- **Dual converter:** two full converters back to back with $\alpha_2 = \pi - \alpha_1$: **four quadrants** for reversible DC drives. The instantaneous voltages differ, so a circulating current flows between them and is limited by a reactor $L_r$.

<!-- copy:F7 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Semiconverter** (2 thyristors + 2 diodes, or a freewheeling diode): $v_o$ is never negative, **one quadrant**, better displacement factor ($\cos(\alpha/2)$).
> %| - **Full converter** (4 thyristors): $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$ with continuous current; **two quadrants** (rectifier for α < 90°, inverter for α > 90°).
> %| - **Dual converter:** two full converters back to back with $\alpha_2 = \pi - \alpha_1$: **four quadrants** for reversible DC drives. The instantaneous voltages differ, so a circulating current flows between them and is limited by a reactor $L_r$.
> ```
<!-- /copy -->

### F8 Firing circuits ⚪
*More, for when the question is worded differently:* [[Topic 7 - Thyristors and Controlled Rectifiers#7. Firing circuits (lecture slide 27)|Topic 7 · 7. Firing circuits]] · [[#Index|↑ index]]
- The gate must be driven **isolated** from the power circuit, because the cathode of an upper thyristor floats at line potential.
- **Pulse transformer:** a transistor switches the primary; a diode resets the core. Use a long pulse or a **pulse train** for inductive loads, so the thyristor keeps being fired until the current passes the latching current.
- **Opto-isolator:** an LED drives a photo-SCR that fires the main thyristor.
- The firing angle α is set by comparing a ramp synchronised to the supply with a control voltage.

---

## G. AC-AC converters

<!-- copy:F8 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - The gate must be driven **isolated** from the power circuit, because the cathode of an upper thyristor floats at line potential.
> %| - **Pulse transformer:** a transistor switches the primary; a diode resets the core. Use a long pulse or a **pulse train** for inductive loads, so the thyristor keeps being fired until the current passes the latching current.
> %| - **Opto-isolator:** an LED drives a photo-SCR that fires the main thyristor.
> %| - The firing angle α is set by comparing a ramp synchronised to the supply with a control voltage.
> %|
> %| ---
> ```
<!-- /copy -->

### G1 AC voltage controller: on-off vs phase control ⚪
*More, for when the question is worded differently:* [[Topic 9 - AC Voltage Controllers and Cycloconverters#1. Two kinds of control (slides 69–70)|Topic 9 · 1. Two kinds of control]] · [[Topic 9 - AC Voltage Controllers and Cycloconverters#2. Single-phase full-wave controller, R load (slides 74–76)|Topic 9 · 2. Single-phase full-wave controller, R load]] · [[#Index|↑ index]]
- **Two antiparallel thyristors (or a TRIAC)** between the supply and the load; the output frequency equals the input frequency.
- **Phase control:** fire at α and π + α. The start of each half-sine is cut away, so the **rms voltage** falls with α. Used for lamps, heaters, fan motors. The current lags (low PF) and has harmonics.
- **On-off (integral-cycle) control:** the load is connected for n whole cycles and off for m. $V_o = V_s\sqrt k$ with $k = n/(n+m)$, $PF = \sqrt k$. Used for heaters with a long thermal time constant (no harmonics at the switching instants).

<!-- copy:G1 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Two antiparallel thyristors (or a TRIAC)** between the supply and the load; the output frequency equals the input frequency.
> %| - **Phase control:** fire at α and π + α. The start of each half-sine is cut away, so the **rms voltage** falls with α. Used for lamps, heaters, fan motors. The current lags (low PF) and has harmonics.
> %| - **On-off (integral-cycle) control:** the load is connected for n whole cycles and off for m. $V_o = V_s\sqrt k$ with $k = n/(n+m)$, $PF = \sqrt k$. Used for heaters with a long thermal time constant (no harmonics at the switching instants).
> ```
<!-- /copy -->

### G2 Cycloconverter and matrix converter ⚪
*More, for when the question is worded differently:* [[Topic 9 - AC Voltage Controllers and Cycloconverters#6. Cycloconverters (slides 85–88)|Topic 9 · 6. Cycloconverters]] · [[Topic 9 - AC Voltage Controllers and Cycloconverters#7. PWM AC controller and matrix converter (slides 89–90)|Topic 9 · 7. PWM AC controller and matrix converter]] · [[#Index|↑ index]]
- **Cycloconverter:** a direct AC → AC frequency changer to a **lower** frequency, without a DC link. Two controlled rectifiers back to back (P for the positive half of the output, N for the negative, $\alpha_N = \pi - \alpha_P$). The output frequency is set by how long each converter runs, the amplitude by α. Used for large slow drives (mills, ship propulsion).
- **Matrix converter:** a 3 × 3 array of bidirectional switches connecting every input phase to every output phase. Any output frequency, near-sinusoidal input current, no DC-link capacitor. Costs: 18 switches, output limited to about 0.866 of the input.

---

Related: [[00 Exam Hub - 62755]] · [[Exam Pattern - what repeats 2022-2025]] · [[Symbols - peak, rms, average and what Vs means]] · topic notes [[Topic 1 - Introduction, Switches, Protection and Losses|1]] [[Topic 2 - Power Diodes and Diode Circuits|2]] [[Topic 3 - Diode Rectifiers|3]] [[Topic 4 - Power Transistors|4]] [[Topic 5 - DC-DC Converters|5]] [[Topic 6 - Inverters|6]] [[Topic 7 - Thyristors and Controlled Rectifiers|7]] [[Topic 9 - AC Voltage Controllers and Cycloconverters|9]]

<!-- copy:G2 -->
> [!example]- Copy-ready for the live script (paste into a code section, then tidy_mlx)
> ```matlab
> %| - **Cycloconverter:** a direct AC → AC frequency changer to a **lower** frequency, without a DC link. Two controlled rectifiers back to back (P for the positive half of the output, N for the negative, $\alpha_N = \pi - \alpha_P$). The output frequency is set by how long each converter runs, the amplitude by α. Used for large slow drives (mills, ship propulsion).
> %| - **Matrix converter:** a 3 × 3 array of bidirectional switches connecting every input phase to every output phase. Any output frequency, near-sinusoidal input current, no DC-link capacitor. Costs: 18 switches, output limited to about 0.866 of the input.
> %|
> %| ---
> %|
> %| Related: 00 Exam Hub - 62755 · Exam Pattern - what repeats 2022-2025 · Symbols - peak, rms, average and what Vs means · topic notes 1 2 3 4 5 6 7 9
> ```
<!-- /copy -->

