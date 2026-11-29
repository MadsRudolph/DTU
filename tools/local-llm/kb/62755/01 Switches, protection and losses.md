# 62755 Power Electronics: switches, protection, losses and heat sinks (Topic 1)

## The six converter types
type: table
keywords: converter types, rectifier, controlled rectifier, AC-DC, DC-DC chopper, DC-AC inverter, AC-AC voltage controller, static switch, classification of converters
source: Topic 1 §1 (revision slides 2–7)

| Converter | Converts | Example |
|---|---|---|
| Diode rectifier | AC → fixed DC | single-phase bridge, $V_{dc} = 2V_m/\pi$ |
| Controlled rectifier (AC–DC converter) | AC → variable DC | thyristor full converter, set by firing angle α |
| DC–DC converter (chopper) | DC → variable DC | buck, boost, buck-boost |
| Inverter (DC–AC) | DC → AC of set amplitude and frequency | half/full bridge, three-phase, PWM |
| AC voltage controller (AC–AC) | AC → AC of variable rms | TRIAC / antiparallel thyristors |
| Static switch | on/off of an AC or DC supply | solid-state relay |

Block diagram of a converter system: source → input filter → power converter (switches) → output filter → load, with sensing → control/gate signal generator → switches. Power devices are the "muscle", the controller the "brain".

Designing power electronics equipment has four parts: power circuit design, protection of the power devices, control strategy, logic and gating circuits.

## The ideal switch: properties
type: concept
keywords: ideal switch, superpower device, zero on-state voltage, infinite blocking voltage, zero leakage, zero switching time, no drive power, ideal vs practical switch
source: Topic 1 §2 (revision slides 13–16)

An ideal switch:
- **On:** carries any current, zero voltage drop, $R_{ON} = 0$ → no conduction loss.
- **Off:** blocks any forward and reverse voltage, zero leakage current, $R_{OFF} = \infty$ → no off-state loss.
- **Switching:** instantaneous: delay $t_d$, rise $t_r$, storage $t_s$, fall $t_f$ all zero → no switching loss.
- **Control:** needs no gate/drive power, voltage or current; both turn-on and turn-off controllable by a short pulse.
- **Robustness:** survives infinite $dv/dt$ and $di/dt$, infinite $I^2t$ (any fault current), zero thermal resistance junction–ambient.
- Costs nothing.
Result: zero loss, so a converter of ideal switches plus L and C would be 100 % efficient.

## The practical switch: what is different
type: concept
keywords: practical switch, real switch, on-state voltage drop, leakage current, turn-on time, turn-off time, delay time, rise time, storage time, fall time, ton, toff, switching loss, conduction loss
source: Topic 1 §3; Sample Exam 2023 Q1a

A practical switch:
- **On:** finite forward drop $V_{ON}$ ≈ 1–3 V (or an on-resistance $R_{ON}$) → conduction loss; limited current rating.
- **Off:** finite breakdown voltage $V_{BR}$, small leakage current.
- **Switching:** finite times. $t_{on} = t_d + t_r$, $t_{off} = t_s + t_f$. During each transition voltage and current overlap → switching loss ∝ $f_s$; this limits the switching frequency.
  - $t_d$: delay before current rises (charging input/junction capacitance); $t_r$: current rises, voltage falls; $t_s$: storage time, stored charge must be removed (large in BJTs, absent in MOSFETs); $t_f$: current falls, voltage rises.
- **Control:** needs gate/base drive power; some devices (SCR) cannot be turned off from the gate.
- **Stress limits:** finite $dv/dt$, $di/dt$ (→ snubbers), $I^2t$ (→ fuse), safe operating area (SOA).
- **Heat:** finite thermal resistance → needs a heat sink; $T_J \le$ 150–200 °C.
- Costs money.

**Sketch for the exam:** at turn-on the current ramps up while the voltage falls; $p = vi$ forms a triangle at each edge; a small rectangle of conduction loss in between.

## Conduction loss of a switch
type: formula
keywords: conduction loss, on-state loss, Pon, on-state voltage, VON, RDS(on), duty cycle, I2R loss, MOSFET conduction loss, diode conduction loss
source: Topic 1 §3.1; toolkit T12 block A

**Formula:** $P_{ON} = \dfrac1{T_s}\int_0^{t_n}v\,i\,dt \approx V_{ON}\,I\,\dfrac{t_n}{T_s} = V_{ON}I\,k$; with a resistive model add $R_{on}I_{rms}^2$:
$P_{ON} = V_{ON}I_{avg} + R_{on}I_{rms}^2$
(plain: Pon = VON*Iavg + Ron*Irms^2)

**Symbols:** $V_{ON}$ = on-state drop (V); I = conducted current (A); $t_n = kT_s$ = on-time; k = duty cycle; $T_s = 1/f_s$; $I_{avg} = Ik$, $I_{rms} = I\sqrt k$ for a flat current pulse.

**Use:** BJT/IGBT/diode → $V_{ON}$ form; MOSFET → $R_{DS(on)}I_{rms}^2$ form (set $V_{ON}$ = 0).

**Rules:** conduction loss does not depend on $f_s$.

**Example:** IGBT, $V_{ON}$ = 2 V, I = 10 A, k = 0.4 → $P_{ON}$ = 2·10·0.4 = **8 W**. MOSFET, $R_{DS(on)}$ = 0.1 Ω, same pulse: $I_{rms} = 10\sqrt{0.4}$ = 6.32 A → $P_{ON}$ = 0.1·40 = **4 W**.

## Switching loss: linear transitions (resistive and inductive)
type: formula
keywords: switching loss, Psw, turn-on loss, turn-off loss, rise time, fall time, inductive load, clamped, resistive load, 1/6, 1/2, switching frequency, energy per transition
source: Topic 1 §3.1 (slides 17–18); toolkit T12 block A

**Formula (general):** $P_{SW} = f_s\left(\int_{t_d} p\,dt + \int_{t_r} p\,dt + \int_{t_s} p\,dt + \int_{t_f} p\,dt\right)$

Linear-transition approximations, V = blocked voltage, I = conducted current:
- **Resistive load** (v and i ramp at the same time in opposite directions): energy per transition $\tfrac16VIt_x$ → $P_{SW} = \tfrac16VI(t_r + t_f)f_s$
- **Inductive (clamped) load** (current ramps at full voltage, then voltage ramps at full current): $\tfrac12VIt_x$ → $P_{SW} = \tfrac12VI(t_r + t_f)f_s$
(plain: Psw = V*I*(tr+tf)*fs/6 resistive; V*I*(tr+tf)*fs/2 inductive)

**Total device loss:** $P_D = P_{ON} + P_{SW} + P_G$ ($P_G$ = gate drive power).

**Rules:** switching loss ∝ $f_s$ (double $f_s$ → double $P_{SW}$). Inductive transitions cost 3× the resistive ones. Converters with an inductive load and a freewheeling diode use the inductive (1/2) form.

**Example:** V = 300 V, I = 10 A, $t_r$ = 100 ns, $t_f$ = 200 ns, $f_s$ = 50 kHz → inductive $P_{SW} = 0.5\cdot300\cdot10\cdot300\,\text{ns}\cdot50\,\text{kHz}$ = **22.5 W**; resistive **7.5 W**.

## How to solve: total loss of a switching device
type: recipe
keywords: total loss, device dissipation, conduction plus switching loss, PT, chopper switch loss, IGBT loss, MOSFET loss, efficiency of switch, losses calculation
source: Topic 1 §3.1; toolkit T12 block A

**Recognise it by:** "a switch chops V volts and I amps at $f_s$, duty k, on-state drop $V_{ON}$ (or $R_{DS(on)}$), rise and fall times given: find the losses (and the junction temperature)".

**Steps:**
1. Conduction: $P_{ON} = V_{ON}Ik$ (or $R_{on}I^2k$ for a MOSFET with flat current I).
2. Switching: decide the load type. Inductive/clamped (chopper, inverter with L load): $P_{SW} = \tfrac12VI(t_r + t_f)f_s$. Resistive: $\tfrac16VI(t_r + t_f)f_s$.
3. Optional: gate loss $P_G$; diode recovery loss into the switch $\approx Q_{RR}Vf_s$.
4. Total $P_T = P_{ON} + P_{SW} + P_G$.
5. If asked for temperature: $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$.

**Check:** switching loss should scale with $f_s$; at tens of kHz with µs-range times it usually dominates.

**Example:** IGBT, V = 300 V, I = 10 A, k = 0.4, $f_s$ = 50 kHz, $V_{ON}$ = 2 V, $t_r$ = 100 ns, $t_f$ = 200 ns, inductive load → $P_{ON}$ = 8 W, $P_{SW}$ = 22.5 W, $P_T$ = **30.5 W**.

**MATLAB:** `PT = VON*I*k + V*I*(tr+tf)*fs/2`

## Switch specifications (ratings) and what each means
type: table
keywords: switch specifications, ratings, voltage rating, current rating, di/dt rating, dv/dt rating, SOA, safe operating area, I2t, fusing, junction temperature, thermal resistance, gate drive requirements, switching speed
source: Topic 1 §3.2 (revision slides 19–23)

| Spec | Meaning |
|---|---|
| Voltage ratings | forward and reverse repetitive peak voltage; on-state drop |
| Current ratings | average, rms, repetitive peak, non-repetitive (surge) peak, off-state leakage |
| Switching speed | $t_{on}$, $t_{off}$; limit $f_s$ |
| di/dt rating | conducting area needs time to spread; too fast a current rise → hot spot. Limit with a **series inductor** |
| dv/dt rating | junction capacitance carries $i = C_J\,dv/dt$; too fast → damage or false triggering (thyristor). Limit with an **RC snubber across** the device |
| Switching losses | V·I overlap during transitions |
| Gate-drive requirements | drive voltage, current, energy; for big devices the driver can cost more than the device |
| SOA | allowed V–I region; constant max power $P = vi$ → hyperbola (straight line on log axes) |
| I²t for fusing | $I^2t_{fuse} < I^2t_{device}$ so the fuse clears first |
| Temperatures | max junction/case 150–200 °C, storage −50 to 175 °C |
| Thermal resistance | $R_{JC}$, $R_{CS}$, $R_{SA}$ in °C/W |

## Classifying power devices by control
type: concept
keywords: device classification, uncontrolled, semi-controlled, fully controlled, diode, SCR, thyristor, BJT, MOSFET, IGBT, GTO, MCT, SIT, continuous gate signal, pulse gate, unipolar, bipolar voltage, bidirectional current
source: Topic 1 §3.3 (slides 24–26)

- **Uncontrolled on and off:** diode.
- **Controlled on, uncontrolled off:** SCR (thyristor).
- **Controlled on and off:** BJT, MOSFET, IGBT, GTO, SIT, SITH, MCT.
- **Continuous gate signal needed:** BJT, MOSFET, IGBT, SIT. **Pulse gate enough:** SCR, GTO, MCT (thyristor needs only ~100 µs pulse).
- **Bipolar voltage-withstanding** (blocks both polarities): SCR, GTO. **Unipolar:** BJT, MOSFET, IGBT, MCT.
- **Bidirectional current:** TRIAC, RCT. **Unidirectional:** SCR, GTO, BJT, MOSFET, MCT, IGBT, SITH, SIT, diode.
- MOS-gated devices (MOSFET, IGBT) are preferred: almost no gate current, negligible drive power. A BJT needs continuous base current.
- Power modules hold 2 (half bridge), 4 (full bridge) or 6 (three-phase) devices; intelligent modules add driver, isolation and protection (overcurrent, short circuit, overtemperature, overvoltage).

## Protection against high current
type: concept
keywords: overcurrent protection, fuse, I2t, fast semiconductor fuse, crowbar, current sensing, desaturation detection, short circuit protection, series inductor, di/dt limiting
source: Topic 1 §4; Sample Exam 2023 Q1b / 2022 Q1b

- **Fast semiconductor fuse** in series with the device or supply, chosen by $I^2t$: the fuse's let-through $I^2t$ (melting + arcing) must be **less** than the device's $I^2t$, so the fuse clears first.
- **Active current limiting:** sense the current (shunt resistor, Hall sensor) or detect desaturation (an overloaded IGBT's $V_{CE}$ rises) and turn the gate off within microseconds. Works only for gate-turn-off devices (transistors, GTO), not an SCR.
- **Crowbar:** on a fault a thyristor across the supply is fired, shorting it so the fuse or circuit breaker opens quickly.
- **di/dt limiting:** a small series inductor $L_s$ slows the current rise at turn-on.
- Current-sharing resistors/inductors when devices are in parallel.

## Protection against high voltage
type: concept
keywords: overvoltage protection, RC snubber, dv/dt, clamp, MOV, varistor, TVS, zener, RCD clamp, freewheeling diode, voltage margin, voltage sharing, transient
source: Topic 1 §4; Sample Exam 2023 Q1b / 2022 Q1b

- **RC snubber across the device:** slows the voltage rise (dv/dt) and absorbs the overshoot from stray inductance at turn-off.
- **Clamps:** metal-oxide varistor (MOV) or TVS/selenium diode across the supply for line transients; RCD clamp across the device for turn-off spikes.
- **Freewheeling diode** across an inductive load: the inductor current always has a path; otherwise $L\,di/dt$ gives a huge spike when the switch opens.
- **Voltage margin:** device voltage rating ≈ 1.5–2× the highest working voltage.
- **Series devices:** sharing resistors (static) and capacitors (dynamic) across each device.

## Protection against high temperature
type: concept
keywords: thermal protection, overtemperature, heat sink, thermal paste, fan, liquid cooling, NTC sensor, derating, shutdown, reduce losses, soft switching
source: Topic 1 §4

- **Heat sink** sized with the thermal model $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$; thermal grease/pad to cut $R_{CS}$; forced air or liquid cooling for high power.
- **Temperature monitoring:** NTC thermistor on the heat sink or in the module, with derating or shutdown above a threshold.
- **Reduce the losses:** lower $f_s$, faster devices, snubbers that move switching loss out of the device, soft switching, wide-band-gap (SiC/GaN) devices.
- Keep $T_J$ below its maximum (150–200 °C); losses rise with temperature in many devices.

## How to answer: "how are power switches protected against high current, voltage and temperature?"
type: recipe
keywords: protection question, model answer, protect switch, overcurrent overvoltage overtemperature, exam question protection, high current high voltage high temperature
source: Topic 1 §4; Sample Exam 2023 Q1b, 2022 Q1b (same question both years)

**Recognise it by:** "Explain how the power switches can be protected against high current, high voltage and high temperature."

**Steps (write three headed lists):**
1. **High current:** fast fuse in series with $I^2t_{fuse} < I^2t_{device}$; current sensing (shunt/Hall/desaturation) + gate turn-off in µs (transistors, GTO only); crowbar thyristor that shorts the supply so the fuse/breaker opens; series inductor $L_s$ to limit di/dt ($L_s = V_st_r/I_L$).
2. **High voltage:** RC snubber across the device limits dv/dt and overshoot ($C_s = I_Lt_f/V_s$); MOV/TVS clamp across the supply, RCD clamp across the device; freewheeling diode across inductive loads; voltage rating 1.5–2× working voltage; sharing R and C for series devices.
3. **High temperature:** heat sink sized by $T_J = T_A + P_T(R_{JC} + R_{CS} + R_{SA})$; thermal paste, fan or liquid cooling; NTC sensor with derating/shutdown; reduce losses (lower $f_s$, snubbers, soft switching).
4. Add a small sketch: series $L_s$ in the supply line, RC (with diode) across the switch, freewheeling diode across the load, fuse in series.

**Check:** each heading has at least one passive measure and one active/design measure.

## Thermal model: junction, case, sink, ambient
type: formula
keywords: thermal model, thermal resistance, junction temperature, case temperature, heat sink temperature, RJC, RCS, RSA, RJA, power derating, thermal circuit, degrees per watt
source: Topic 1 §5; Topic 4 §7 (Lecture 4 slide 32); toolkit T12 block B

**Formula:** $T_J - T_A = P_T(R_{JC} + R_{CS} + R_{SA})$
$T_C = T_J - P_TR_{JC}$, $T_S = T_C - P_TR_{CS}$, $T_A = T_S - P_TR_{SA}$
(plain: TJ = TA + PT*(RJC + RCS + RSA))

**Symbols:** $T_J, T_C, T_S, T_A$ = junction, case, sink, ambient temperature (°C); $P_T$ = total average loss in the device (W); $R_{JC}$ junction→case (data sheet), $R_{CS}$ case→sink (interface: grease, pad), $R_{SA}$ sink→ambient (the heat sink), all in °C/W.

**Analogy:** heat flow = current, temperature = voltage, thermal resistances in series add like resistors.

**Example:** $P_T$ = 30 W, $T_A$ = 45 °C, $R_{JC}$ = 1.0, $R_{CS}$ = 0.5, $R_{SA}$ = 2.0 °C/W → $T_J$ = 45 + 30·3.5 = **150 °C**.

## How to solve: size the heat sink (largest allowed R_SA)
type: recipe
keywords: heat sink sizing, maximum RSA, sink to ambient thermal resistance, junction temperature limit, maximum power dissipation, cooling design
source: Topic 1 §5; toolkit T12 block B

**Recognise it by:** "device loses $P_T$ W, $T_{J,max}$, $T_A$, $R_{JC}$, $R_{CS}$ given: find the heat sink / check the junction temperature / find the maximum power".

**Steps:**
1. Get $P_T$ (conduction + switching + gate) if not given.
2. Allowed total: $R_{total} = (T_{J,max} - T_A)/P_T$.
3. $R_{SA,max} = \dfrac{T_{J,max} - T_A}{P_T} - R_{JC} - R_{CS}$. Choose a sink with $R_{SA}$ at or below this.
4. Temperatures along the chain: $T_C = T_J - P_TR_{JC}$, $T_S = T_C - P_TR_{CS}$.
5. Reverse question (sink given): $P_{max} = (T_{J,max} - T_A)/(R_{JC} + R_{CS} + R_{SA})$.

**Check:** $R_{SA,max} \le 0$ means no sink can do it: reduce losses or improve cooling.

**Example:** $P_T$ = 30 W, $T_{J,max}$ = 125 °C, $T_A$ = 45 °C, $R_{JC}$ = 1.0, $R_{CS}$ = 0.5 °C/W → $R_{SA,max}$ = 80/30 − 1.5 = **1.17 °C/W**; at that point $T_C$ = 95 °C, $T_S$ = 80 °C. With a 2.0 °C/W sink instead: $P_{max}$ = 80/3.5 = 22.9 W.

**MATLAB:** `RSA_max = (TJmax - TA)/PT - RJC - RCS`

## Si vs SiC vs GaN
type: table
keywords: silicon carbide, SiC, gallium nitride, GaN, wide band gap, WBG, silicon, band gap, breakdown field, critical field, thermal conductivity, Si vs SiC, reverse recovery, high temperature
source: Topic 1 §7; Sample Exam 2022 Q1c

| Property | Si | SiC | GaN |
|---|---|---|---|
| Band gap | 1.1 eV | ≈ 3.3 eV (wide) | ≈ 3.4 eV (wide) |
| Critical (breakdown) field | ≈ 0.3 MV/cm | ≈ 10× Si | ≈ 10× Si |
| Consequence | thick drift layer → high $R_{on}$ at high V | ~1/10 the thickness for the same voltage → much lower $R_{on}$ | same, lateral HEMT devices |
| Max junction temp. | 150–175 °C | 200 °C+ | high |
| Thermal conductivity | 1.5 W/(cm·K) | ≈ 3× Si | lower than SiC |
| Switching | bipolar Si devices have reverse recovery / tail current | SiC Schottky: no reverse recovery ($Q_{RR}$ ≈ 21 nC for 600 V/6 A) | fastest (MHz), tiny gate charge |
| Use | everything, cheap, mature; Si IGBT 1.2–6.5 kV | EV traction, solar inverters, chargers | 100–650 V high-frequency supplies |
| Cost | lowest | higher | higher |

**Model answer:** SiC's ten-times-higher critical field allows devices a tenth as thick, so much lower on-resistance and conduction loss; it runs hotter and conducts heat about 3× better (smaller heat sink); SiC Schottky diodes and MOSFETs are majority-carrier devices with practically no recovery charge, so switching loss is low and $f_s$ can rise (smaller L and C, less EMI). Silicon's advantages: low cost, maturity; it has almost reached its limits.

## Traps: switches, losses and protection
type: trap
keywords: I2t backwards, fuse rating, switching loss frequency, conduction loss frequency, snubber loss, resistive vs inductive switching, thermal resistance add
source: Topic 1 §3.2 bug box, §3.1, §5; Topic 4 §8

- **I²t direction:** the revision slide says "the I²t of the device must be less than that of the fuse": that is backwards. Correct: $I^2t_{fuse} < I^2t_{device}$, so the fuse blows first. Write it the right way round.
- **Frequency dependence:** switching loss ∝ $f_s$; conduction loss does not depend on $f_s$.
- **1/6 vs 1/2:** resistive transitions $\tfrac16VIt$, inductive (clamped) $\tfrac12VIt$. A chopper/inverter with an inductive load uses 1/2.
- **Thermal resistances add in series**, they are not paralleled; the temperature rise is $P_T$ times the sum.
- **Snubbers do not remove loss:** an RC snubber moves the turn-off loss into its resistor ($\tfrac12C_sV_s^2f_s$).
- **Current limiting by gate turn-off** does not work for an SCR (it cannot be turned off by the gate).
- **MOSFET has no storage time** ($t_s$ ≈ 0); BJT storage time is large.
