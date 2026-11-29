# 62755 Power Electronics: power transistors, snubbers, gate drive (Topic 4)

## Power transistor families: the big picture
type: concept
keywords: power transistor, BJT, MOSFET, IGBT, JFET, SiC MOSFET, voltage controlled, current controlled, switch states, cutoff, saturation, linear region, transistor overview
source: Topic 4 intro and §1

- A power transistor is a switch with **controlled turn-on and turn-off**, used only fully off (cutoff) or fully on, never in between except during the short transitions.
- **BJT:** current-controlled, needs continuous base current (amperes for power devices), low $V_{CE(sat)}$, slow (storage time), second breakdown.
- **MOSFET:** voltage-controlled, practically no gate current, very fast (no storage time, majority carriers), but $R_{DS(on)}$ grows steeply with voltage rating.
- **IGBT:** MOS gate + bipolar conduction: easy drive like a MOSFET, low on-drop at high voltage like a BJT, medium speed (≤ ~20 kHz), tail current at turn-off.
- **SiC MOSFET/JFET:** wide band gap: high voltage, fast and hot at once.
- Transistors switch much faster than thyristors and dominate DC-DC and DC-AC converters at low-to-medium power; IGBTs keep moving into high power (Si IGBTs 1.2–6.5 kV). Silicon has almost reached its limits; next step is SiC.
- Naming trap: a BJT switch sits in **saturation**; a MOSFET switch sits in the **linear (ohmic)** region.

## JFET: regions and equations
type: formula
keywords: JFET, junction FET, normally on, pinch-off voltage, Vp, IDSS, Kp, ohmic region, saturation region, cutoff, SiC JFET
source: Topic 4 §2 (slides 7–11)

**Formula (n-channel):**
- Ohmic: $0 < v_{DS} \le v_{GS} - V_p$: $i_D = K_p[2(v_{GS} - V_p)v_{DS} - v_{DS}^2]$
- Saturation: $v_{DS} \ge v_{GS} - V_p$, $V_p \le v_{GS} \le 0$: $i_D = K_p(v_{GS} - V_p)^2$
- Cutoff: $v_{GS} < V_p$: $i_D = 0$
$K_p = I_{DSS}/V_p^2$
(plain: iD = Kp*(vGS - Vp)^2 in saturation; Kp = IDSS/Vp^2)

**Symbols:** $V_p$ = pinch-down voltage (negative for n-channel); $I_{DSS}$ = drain current at $v_{GS}$ = 0 in saturation; gate current nanoamperes.

**Rules:** the JFET is **normally on**: it conducts at $v_{GS}$ = 0 and a negative gate voltage turns it off. That makes SiC JFETs awkward as power switches (a dead driver means a short circuit).

**Example:** $I_{DSS}$ = 8 A, $V_p$ = −4 V → $K_p$ = 0.5 A/V²; at $v_{GS}$ = −1 V in saturation $i_D$ = 0.5·3² = **4.5 A**.

## Power MOSFET: regions, R_DS(on), transconductance
type: formula
keywords: MOSFET, power MOSFET, enhancement, depletion, threshold voltage, VT, Kn, saturation region, linear region, ohmic region, RDS(on), on-resistance, transconductance gm, output resistance, load line
source: Topic 4 §3 (slides 12–18)

**Formula:**
- Cutoff: $v_{GS} \le V_T$, $i_D = 0$.
- Saturation (pinch-off, amplifier): $v_{DS} \ge v_{GS} - V_T$: $i_D = K_n(v_{GS} - V_T)^2$.
- Linear (ohmic, switch): $v_{DS} \le v_{GS} - V_T$: $i_D = K_n[2(v_{GS} - V_T)v_{DS} - v_{DS}^2] \approx 2K_n(v_{GS} - V_T)v_{DS}$.
- $R_{DS} = \dfrac{1}{2K_n(v_{GS} - V_T)}$ (switch on-resistance).
- $g_m = 2K_nV_{DS}$ (linear), $g_m = 2K_n(V_{GS} - V_T)$ (saturation).
- Load line: $i_D = (V_{DD} - v_{DS})/R_D$.
(plain: RDS = 1/(2*Kn*(VGS - VT)); gm_sat = 2*Kn*(VGS - VT))

**Symbols:** $K_n$ = MOS constant (A/V²); $V_T$ = threshold voltage; input impedance 10⁹–10¹¹ Ω.

**Rules:** enhancement MOSFETs (off at $V_{GS}$ = 0) are used as power switches. Higher $V_{GS}$ overdrive → lower $R_{DS}$.

**Example:** $K_n$ = 1.5 A/V², $V_T$ = 4 V, $V_{GS}$ = 10 V → saturation $i_D$ = 1.5·6² = **54 A**, $g_m$ = **18 A/V**, $R_{DS(on)}$ = 1/(2·1.5·6) = **55.6 mΩ**; at 10 A rms conduction loss = 55.6 mΩ·100 = 5.56 W.

## MOSFET switching and COOLMOS
type: concept
keywords: MOSFET switching times, input capacitance, gate charge, td(on), tr, td(off), tf, no storage time, majority carrier, COOLMOS, superjunction MOSFET
source: Topic 4 §3 (slide 18, old slide 22)

- Turn-on delay $t_{d(on)}$: charge the input capacitance up to $V_T$. Rise $t_r$: charge from $V_T$ to the full gate voltage $V_{GSP}$.
- Turn-off delay $t_{d(off)}$: discharge from the overdrive voltage to the pinch-off region. Fall $t_f$: discharge down to $V_T$, device off.
- **No storage time**: a MOSFET is a majority-carrier device; that is why it is fast. Switching speed is set by how fast the driver can charge/discharge the gate capacitance.
- Drawback: high on-state resistance at high voltage ratings ($R_{on}A$ grows roughly as $V_{BR}^{2.4–2.6}$).
- **COOLMOS (superjunction):** $R_{on}A$ grows only linearly with breakdown voltage → conduction loss at least 5× lower in the same package; low gate drive; used up to about 2 kVA (server supplies, UPS, induction ovens, welding).
- MOSFETs parallel easily: $R_{DS(on)}$ rises with temperature, so the hotter device takes less current (positive temperature coefficient).

## BJT: current relations
type: formula
keywords: BJT, bipolar junction transistor, beta, hFE, current gain, alpha, IC, IB, IE, collector current, base current, ICEO, active region, saturation region, cutoff
source: Topic 4 §4 (slides 19–27)

**Formula:** $I_E = I_C + I_B$, $\beta_F = h_{FE} = I_C/I_B$, $I_C = \beta_FI_B + I_{CEO}$, $\alpha_F = \dfrac{\beta_F}{\beta_F + 1}$, $I_C \approx \alpha_FI_E$
With base resistor $R_B$ from $V_B$ and collector resistor $R_C$ to $V_{CC}$: $I_B = \dfrac{V_B - V_{BE}}{R_B}$, $V_{CE} = V_{CC} - I_CR_C$, $I_{CM} = \dfrac{V_{CC} - V_{BE}}{R_C}$ (largest active-region current, $V_{CB}$ = 0), $I_{BM} = I_{CM}/\beta_F$.
(plain: IB = (VB - VBE)/RB; IC = beta*IB; alpha = beta/(beta+1))

**Regions:** cutoff (both junctions reverse biased); active (amplifier: B-E forward, C-B reverse); saturation (switch: both forward, $V_{CE}$ small).

**Example:** $\beta_F$ = 50 → $\alpha_F$ = 0.980.

## How to solve: BJT switch in saturation (R_B, ODF, forced beta, losses)
type: recipe
keywords: BJT saturation design, base resistor, overdrive factor, ODF, forced beta, ICS, IBS, VCE(sat), VBE(sat), transistor loss, worst-case beta
source: Topic 4 §4 (old slides 28–31, Rashid example); toolkit (no template, hand formulas)

**Recognise it by:** "BJT switch, $\beta_F$ range, $R_C$, $V_{CC}$, base drive $V_B$, $V_{CE(sat)}$, $V_{BE(sat)}$, overdrive factor: find $R_B$, forced β, power loss".

**Steps:**
1. Collector current in saturation: $I_{CS} = (V_{CC} - V_{CE(sat)})/R_C$.
2. Use the **minimum** β (worst case): $I_{BS} = I_{CS}/\beta_{min}$.
3. Base current with overdrive: $I_B = ODF\cdot I_{BS}$.
4. Base resistor: $R_B = (V_B - V_{BE(sat)})/I_B$.
5. Forced beta: $\beta_{forced} = I_{CS}/I_B$ (< $\beta_F$).
6. Loss: $P_T = V_{BE}I_B + V_{CE}I_C$.

**Check:** $\beta_{forced}$ must be well below $\beta_{min}$; more ODF → surer saturation but more stored charge → longer storage time $t_s$ (saturating charge $Q_s = \tau_sI_{BS}(ODF - 1)$).

**Example:** $\beta$ = 10–50, $R_C$ = 5 Ω, $V_{CC}$ = 100 V, $V_B$ = 12 V, $V_{CE(sat)}$ = 1.2 V, $V_{BE(sat)}$ = 1.6 V, ODF = 4 → $I_{CS}$ = 98.8/5 = **19.76 A**, $I_{BS}$ = 1.976 A, $I_B$ = **7.90 A**, $R_B$ = 10.4/7.904 = **1.32 Ω**, $\beta_{forced}$ = **2.5**, $P_T$ = 1.6·7.904 + 1.2·19.76 = **36.4 W**.

**Lesson:** a power BJT needs amperes of base current: the main reason MOSFETs and IGBTs replaced it.

## BJT switching, storage time and switching limits (SB, FBSOA, RBSOA)
type: concept
keywords: BJT switching, storage time, ts, base charge, overdrive, negative base current, IB2, second breakdown, SB, FBSOA, RBSOA, safe operating area, breakdown voltages VCEO VCEV VEBO
source: Topic 4 §4 (slides 24–27)

- Turn-on: junction capacitances charge first (delay $t_d$, up to $V_{BE}$ ≈ 0.7 V), then the current rises ($t_r$).
- Turn-off: the stored base charge gives the **storage time $t_s$** before the fall $t_f$; bigger ODF → longer $t_s$.
- Speed-up: base current peaking at turn-on (low forced β at first) and a **negative base current $I_{B2}$** at turn-off to remove the stored charge.
- **Second breakdown (SB):** local hot spot (current crowding) at high voltage and current, destructive; specific to BJTs (IGBTs do not have it).
- **FBSOA** (forward-biased SOA): allowed $I_C$–$V_{CE}$ region during turn-on and conduction, bounded by max current, max power (hyperbola), second breakdown and max voltage.
- **RBSOA** (reverse-biased SOA): allowed region during turn-off with the base reverse biased (inductive turn-off: full current at rising voltage).
- Breakdown voltages: $V_{EBO}$ (emitter-base, collector open), $V_{CEV}$/$V_{CEX}$ (with negative base-emitter voltage), $V_{CEO(SUS)}$ (sustaining voltage with base open).

## IGBT: what it is and why it is used
type: concept
keywords: IGBT, insulated gate bipolar transistor, MOS gate, bipolar conduction, tail current, no second breakdown, IGBT ratings, IGBT switching frequency, IGBT vs MOSFET
source: Topic 4 §5 (slides 28–30)

- IGBT = **MOSFET input + BJT output**: high input impedance (voltage drive, simple driver), low on-state conduction loss like a BJT, **no second breakdown**.
- A positive gate-emitter voltage opens the MOS channel; electrons flow into the base of the internal pnp transistor, which turns on. Removing the gate voltage closes the channel and turns it off.
- Faster than a BJT, slower than a MOSFET: the bipolar part gives a **tail current** at turn-off (extra turn-off loss).
- Ratings up to about 6.5 kV / 2.4 kA per device; switching up to about 20 kHz.
- Replacing BJTs and high-voltage MOSFETs almost everywhere (motor drives, inverters, traction).
- Unidirectional current: in a bridge it needs an antiparallel diode.

## Transistor comparison table (MOSFET, COOLMOS, BJT, IGBT, SIT)
type: table
keywords: transistor comparison, MOSFET vs IGBT vs BJT, switching frequency, on-state drop, ratings, strengths, weaknesses, which transistor to choose
source: Topic 4 §6 (slide 31, Rashid table 4.2)

| Device | Control | $f_s$ | On-drop | Max (slide) | Strengths | Weaknesses |
|---|---|---|---|---|---|---|
| MOSFET | voltage, continuous | very high | high | 1 kV, 150 A | fastest, low switching loss, tiny gate power, easy to parallel | high on-drop at high voltage, low off-state voltage |
| COOLMOS | voltage | very high | low | 1 kV, 100 A | low drive, low on-loss | low-power device |
| BJT | current, continuous | medium (≈ 20 kHz) | low | 1.5 kV, 1 kA | simple, low on-drop, high off-voltage | big base drive loss, storage time, slower, second breakdown, high switching loss |
| IGBT | voltage, continuous | high | medium | 3.5 kV, 2 kA | low on-drop, little gate power | lower off-voltage than BJT, unipolar |
| SIT | voltage | very high | high | — | high-voltage rating | high on-drop, low current |

**Which to choose:** MOSFET for low voltage / high frequency; IGBT for high voltage / high power at ≤ 20 kHz; SiC MOSFET for high voltage **and** high frequency.

## di/dt and dv/dt limits of a transistor switch
type: formula
keywords: di/dt limit, dv/dt limit, rate of rise of current, rate of rise of voltage, rise time, fall time, transistor protection, turn-on, turn-off
source: Topic 4 §8 (slides 33–35)

**Formula:** during turn-on the current rises over $t_r$, during turn-off the voltage rises over $t_f$:
$\dfrac{di}{dt} = \dfrac{I_L}{t_r}$, $\dfrac{dv}{dt} = \dfrac{V_s}{t_f}$
(plain: didt = IL/tr; dvdt = Vs/tf)

**Symbols:** $I_L$ = load current (constant during the transition, inductive load with freewheeling diode); $V_s$ = DC supply voltage; $t_r$, $t_f$ = the device's allowed rise and fall times.

**Rules:** if the circuit forces faster changes than the device allows, add a **series inductor $L_s$** (limits di/dt at turn-on) and a **shunt RC(D) snubber** (limits dv/dt at turn-off).

**Example:** $I_L$ = 20 A, $t_r$ = 0.5 µs → di/dt = 40 A/µs; $V_s$ = 400 V, $t_f$ = 1 µs → dv/dt = 400 V/µs.

## How to solve: snubber design for a transistor (L_s, C_s, R_s, loss)
type: recipe
keywords: snubber design, RC snubber, RCD snubber, series inductor, Ls, Cs, Rs, critical damping, snubber discharge, snubber loss, turn-off snubber, turn-on snubber
source: Topic 4 §8; toolkit T12 block C

**Recognise it by:** "transistor switches $V_s$ and $I_L$ at $f_s$, rise time $t_r$, fall time $t_f$: find the series inductance, snubber capacitance and resistance, and the snubber loss".

**Steps:**
1. Series inductor (turn-on di/dt): $di/dt = V_s/L_s$ → $L_s = V_st_r/I_L$.
2. Snubber capacitor (turn-off dv/dt): load current diverted into $C_s$ via $D_s$, $dv/dt = I_L/C_s$ → $C_s = I_Lt_f/V_s$.
3. Snubber resistor, pick the criterion asked:
   - critical damping of the $L_sC_s$ ring: $R_s = 2\sqrt{L_s/C_s}$;
   - discharge of $C_s$ within one period ($3R_sC_s = T_s$): $R_s = 1/(3f_sC_s)$; within a third of the period: $R_s = 1/(9f_sC_s)$;
   - peak discharge current limited to a fraction of $I_L$: $R_s = V_s/(\text{fraction}\cdot I_L)$.
4. Snubber loss (all energy in $C_s$ burnt each period): $P_s = \tfrac12C_sV_s^2f_s$.

**Check:** the two R criteria give different values; check the chosen $R_s$ is ≥ the damping value and $3R_sC_s$ ≤ the on-time. Pick the smallest $C_s$ the dv/dt rating allows (loss ∝ $C_s$).

**Example:** $V_s$ = 400 V, $I_L$ = 20 A, $t_r$ = 0.5 µs, $t_f$ = 1 µs, $f_s$ = 20 kHz → $L_s$ = **10 µH**, $C_s$ = **50 nF**, $R_s$ (damping) = 2√(10 µH/50 nF) = **28.3 Ω**, $R_s$ (discharge in a period) = **333 Ω**, $P_s$ = ½·50 nF·400²·20 kHz = **80 W**.

**MATLAB:** `Ls = Vs*tr/IL; Cs = IL*tf/Vs; Rs = 2*sqrt(Ls/Cs); Ps = Cs*Vs^2*fs/2`

## MOSFET gate drive and BJT base drive circuits
type: formula
keywords: gate drive, gate driver, MOSFET gate charging current, totem pole, push-pull driver, speed-up capacitor, base drive, BJT turn-on peaking, negative base current
source: Topic 4 §9 (slides 36–38)

**MOSFET gate drive** (series $R_s$, speed-up $R_1 \parallel C_1$, gate-source $R_G$):
$I_G = V_G/R_s$ (initial charging current), $V_{GS} = \dfrac{R_GV_G}{R_s + R_1 + R_G}$ (steady state).
For switching ≤ 100 ns the driver needs low output impedance and large source/sink peak currents → NPN/PNP **totem-pole (push-pull)** stage.

**BJT base drive** ($R_1$, $R_2 \parallel C_1$, drive voltage $V_1$):
$I_B = \dfrac{V_1 - V_{BE}}{R_1}$ (initial, peaked), $I_{BS} = \dfrac{V_1 - V_{BE}}{R_1 + R_2}$ (steady), $V_c \cong V_1\dfrac{R_2}{R_1 + R_2}$, $\tau_1 = \dfrac{R_1R_2C_1}{R_1 + R_2}$.
Turn-off: a negative drive $-V_2$ and the charge on $C_1$ give a negative $I_{B2}$ to clear stored charge.

**Example:** MOSFET: $V_G$ = 15 V, $R_s$ = 10 Ω, $R_1$ = 50 Ω, $R_G$ = 10 kΩ → $I_G$ = 1.5 A, $V_{GS}$ = 14.91 V. BJT: $V_1$ = 10 V, $V_{BE}$ = 0.8 V, $R_1$ = 2 Ω, $R_2$ = 10 Ω, $C_1$ = 1 µF → initial $I_B$ = 4.6 A, steady 0.767 A, $V_c$ = 8.33 V, $\tau_1$ = 1.67 µs.

## Isolation of gate drives: pulse transformer and optocoupler
type: concept
keywords: gate drive isolation, pulse transformer, optocoupler, opto-isolator, floating gate, high-side driver, bootstrap, IR2110, isolated supply
source: Topic 4 §10 (slides 39–41)

- The gate signal must be applied **between gate and source (base and emitter)**. In a bridge the upper switch's source floats at the switching node, so the logic needs isolation from the power circuit.
- **Pulse transformer:** one primary, one or more secondaries (gate several switches at once, e.g. series/parallel devices); needs very small leakage inductance and fast rise time; cannot pass DC (long on-times need modulation).
- **Optocoupler:** infrared LED + phototransistor; turn-on 2–5 µs, turn-off ≈ 300 ns, which limits the switching frequency; needs an isolated supply on the output side.
- Integrated alternative: bootstrap high/low-side driver (IR2110 in the lab).

## Series and parallel operation of transistors
type: concept
keywords: parallel transistors, series transistors, current sharing, emitter resistor, source resistor, coupled inductor, voltage sharing, thermal runaway, positive temperature coefficient
source: Topic 4 §11 (old slide 44)

- **Parallel (more current):** devices share current by their on-state characteristics. Emitter/source resistors force static sharing; coupled inductors force dynamic sharing.
- MOSFETs parallel easily: $R_{DS(on)}$ rises with temperature, the hotter device takes less current. BJTs do the opposite (on-drop falls with temperature) and risk thermal runaway.
- **Series (more voltage):** devices must switch at exactly the same time, or one takes the whole voltage; use sharing resistors and capacitors (as for diodes) plus synchronised gate signals (multi-secondary pulse transformer).

## Why transistors in an inverter have antiparallel diodes
type: concept
keywords: antiparallel diode, freewheeling diode, feedback diode, inverter diodes, inductive load current, reverse current, D1 D2 D3 D4, H-bridge diodes
source: Topic 4 On the exam (2023 Q4a / 2022 Q4a)

- With an inductive load the current lags the voltage. After a transistor turns off, the load current must keep flowing.
- The antiparallel (freewheeling/feedback) diode of the opposite transistor carries it back to the DC link, returning stored energy to the source.
- The transistors (IGBT/MOSFET) conduct current in one direction only and must not see a large reverse voltage; the diodes give the reverse current path and clamp the voltage.
- Same idea as the freewheeling diode across an RL load in a chopper.

## Traps: power transistors
type: trap
keywords: transistor mistakes, saturation vs linear region, beta min worst case, ODF storage time, snubber R two criteria, snubber loss, MOSFET parallel, IGBT second breakdown, JFET normally on
source: Topic 4 bug box (slide 35); §3, §4, §6

- **Region names:** BJT switch = saturation; MOSFET switch = linear (ohmic). MOSFET "saturation" is the amplifier region.
- **BJT design uses $\beta_{min}$**, not the typical or max β.
- **Higher ODF** guarantees saturation but lengthens the storage time (slower turn-off).
- **Snubber resistor:** slide 35 shows $R_s = 2\sqrt{L_s/C_s}$ and $3R_sC_s = T_s$ as if they gave one value; they are two different criteria (damping vs discharge time). Use the one asked, or check both.
- **Snubber loss** $\tfrac12C_sV_s^2f_s$ is moved into $R_s$, not removed.
- **IGBT has no second breakdown**; the BJT does.
- **JFET is normally on**: a negative gate voltage turns it off.
- **MOSFET has no storage time**; its switching speed is set by gate capacitance charging.
- **Parallel MOSFETs share well** (positive temperature coefficient of $R_{DS(on)}$); parallel BJTs can run away thermally.
