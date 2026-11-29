# 62755 Topic 7: Thyristors and controlled rectifiers

## Thyristor structure, states, latching and holding current
type: concept
keywords: thyristor, SCR, silicon controlled rectifier, pnpn, four layers, junctions J1 J2 J3, anode cathode gate, forward blocking, reverse blocking, breakover voltage VBO, latching current IL, holding current IH, static characteristic
source: Topic 7 §1; Revision Part 6 slides 2–6

- Four layers p-n-p-n, three junctions J1, J2, J3; terminals anode A, cathode K, gate G (on the inner p layer next to the cathode).
- **Reverse blocking** (VAK < 0): J1 and J3 reverse biased, small leakage; breaks down at the reverse breakdown voltage.
- **Forward blocking** (VAK > 0, no gate): J1, J3 forward, **J2 reverse** → only a small off-state leakage current.
- **Forward breakover** (VAK > VBO): J2 avalanches → device turns on (possibly destructive).
- **On state** (after a gate pulse): drop ≈ 1 V (1–2 V); the current is set by the external circuit.
- **Latching current IL:** minimum anode current needed immediately after turn-on, when the gate pulse is removed, to stay on.
- **Holding current IH:** minimum anode current to stay on once latched (mA range). Always IL > IH.
- More gate current lowers the forward breakover voltage; enough gate current makes it behave like a diode.
- Idea: a thyristor is a diode with a start button. It cannot be turned off from the gate (except the GTO family); the circuit must bring the current below IH (natural/line commutation on AC).

## Two-transistor model of the thyristor (why it latches)
type: formula
keywords: two-transistor model, pnp npn, common-base current gain, alpha1 alpha2, regenerative feedback, latching, ICBO leakage, anode current
source: Topic 7 §2; lecture slide 10, Revision Part 6 slide 7

**Use when:** explaining turn-on/latching, or computing the anode current from the transistor gains.

**Formula:** split the pnpn into pnp Q1 and npn Q2 sharing the middle layers; $I_C = \alpha I_E + I_{CBO}$:
$I_A = \dfrac{\alpha_2I_G + I_{CBO1} + I_{CBO2}}{1 - (\alpha_1 + \alpha_2)}$
(plain: IA = (a2*IG + Icbo1 + Icbo2)/(1 - (a1 + a2)))

**Symbols:** IA anode current, IK = IA + IG cathode current, IG gate current, α1, α2 common-base gains (< 1), ICBO collector-base leakage.

**Rules of thumb:** α rises with emitter current (~0.1 at nA to ~0.9 at mA). Gate current raises IK → α2 → IA → α1 … positive feedback. When α1 + α2 → 1 the denominator → 0 and IA is limited only by the external circuit: **latched**. After that the gate is not needed, which is why it cannot turn the device off.

**Example:** α1 = 0.40, α2 = 0.55, IG = 5 mA, ICBO1 = ICBO2 = 2 µA → IA = (0.55·5 mA + 4 µA)/(1 − 0.95) = 55.1 mA. As α1 + α2 → 1, IA → ∞.

## Thyristor turn-on mechanisms
type: concept
keywords: turn on thyristor, mechanisms to turn on, gate triggering, thermal turn-on, light triggering, high voltage breakover, dv/dt triggering, junction capacitance, 2022 Q5b
source: Topic 7 §3; Revision Part 6 slides 8–9

Anything that raises the leakage enough for α1 + α2 → 1:
1. **Gate current** (the intended way): forward biased + a positive gate-cathode pulse.
2. **Thermal:** high junction temperature → more electron-hole pairs → more leakage → α's rise → may latch. Risk of thermal runaway; avoided.
3. **Light:** photons create electron-hole pairs at the junctions. Used on purpose in light-activated SCRs (LASCR, HVDC).
4. **High voltage:** VAK > VBO → avalanche at J2 → regenerative turn-on. Can be destructive; avoided.
5. **dv/dt:** J2 is a capacitance CJ2; a fast-rising VAK drives $i_{J2} = C_{J2}\frac{dV_{J2}}{dt} + V_{J2}\frac{dC_{J2}}{dt}$, which acts like gate current and can fire the device by mistake. Protect with an RC snubber; datasheets give a maximum dv/dt.

Only gate current and (in LASCRs) light are intended.

## Thyristor turn-on time, turn-off time tq and gate pulse rules
type: concept
keywords: turn-on time, delay time td, rise time tr, turn-off time tq, reverse recovery trr, recombination time, circuit turn-off time, gate pulse width, line commutation, natural commutation, forced commutation
source: Topic 7 §4; Revision Part 6 slides 10–11; toolkit T11 block A

- **Turn-on time** ton = td + tr: delay td from 10 % gate current to 10 % on-state current; rise tr from 10 % to 90 % of the on-state current.
- Gate pulse width tG must outlast the time for the anode current to reach IL: in practice tG > ton.
- Remove the gate signal once the device is on (continuous gate current only adds loss). **No gate signal while reverse biased** (raises leakage, can destroy it).
- **Turn-off:** bring the anode current below IH and keep it there until the excess carriers are swept out or recombine.
- **Turn-off time** tq = trr + trc (reverse recovery + recombination): minimum interval from current zero until the device can block forward voltage again. The circuit must hold the device reverse biased for the circuit turn-off time tc > tq.
- Typical tq: 50–100 µs phase-control SCRs, 5–50 µs fast (inverter) thyristors, 3–5 µs asymmetric.
- Two ways to get the current to zero: **line (natural) commutation** (the AC supply reverses) or **forced commutation** (an auxiliary circuit, e.g. a charged capacitor switched across the device).
- Example: td = 1 µs, tr = 2 µs → ton = 3 µs; trr = 20 µs, trc = 40 µs → tq = 60 µs.

## Thyristor family: SCR, TRIAC, DIAC, GTO and others
type: table
keywords: thyristor types, SCR, TRIAC, DIAC, GTO, gate turn-off thyristor, BCT, ASCR, LASCR, RCT, MTO, ETO, compare thyristors, 2022 Q5c
source: Topic 7 §5; Revision Part 6 slides 12–20

| Device | Terminals | Turn on | Turn off | Conducts | Use |
|---|---|---|---|---|---|
| SCR | A, K, G | positive gate pulse | only when i < IH (line commutation), tq 50–100 µs | one direction, blocks both | line-frequency rectifiers, HVDC |
| TRIAC | MT1, MT2, G | positive or negative gate pulse, either polarity of V(MT2−MT1) | at current zero | both directions (two antiparallel SCRs, one gate) | AC phase control: dimmers, heaters, small motors |
| DIAC | MT1, MT2, no gate | when |V| exceeds the breakover voltage, either polarity | when current falls | both directions | trigger device for TRIAC gates |
| GTO | A, K, G | positive gate pulse | **negative gate pulse** (large turn-off gate current) | one direction | forced-commutation converters, high-power inverters |

GTO advantages: no commutation components (cost, weight, volume), less acoustic/EMI noise, faster turn-off → higher switching frequency, better efficiency; vs BJT: higher blocking voltage, high surge-to-average current ratio (≈10:1), high on-state gain (≈600), short pulsed gate signal.

## Other thyristor types: BCT, ASCR, LASCR, RCT, MTO, ETO
type: table
keywords: BCT bidirectional control thyristor, ASCR asymmetric thyristor, fast thyristor, LASCR light activated, RCT reverse conducting thyristor, MTO, ETO emitter turn-off, thyristor types
source: Topic 7 §5; Revision Part 6 slides 12–20

| Device | Turn on | Turn off | Conducts | Use |
|---|---|---|---|---|
| BCT (two gates) | either gate for its direction | line commutation | both directions | static VAR compensators, soft starters (6.5 kV / 1.8 kA) |
| ASCR (fast/asymmetric) | gate | fast, tq 3–50 µs | one, little reverse blocking (≈10 V) | inverters, choppers with forced commutation |
| LASCR | light on the wafer (< 100 mW) | line commutation | one | HVDC valves (galvanic isolation of the trigger) |
| RCT (SCR + antiparallel diode) | gate | line/forced | forward controlled, reverse always conducts | inverters with inductive loads; reverse blocking only 30–40 V |
| MTO / ETO (GTO + MOSFETs) | gate | MOSFET diverts the cathode current → fast, low storage loss | one | 1–20 MVA, up to 10 kV / 4 kA |

SCR on-state drop: about 1.15 V (600 V device) to 2.5 V (4 kV device).

## di/dt protection: series inductor
type: formula
keywords: di/dt protection, series inductor, Ls, hot spot, rate of rise of anode current, thyristor protection, current density
source: Topic 7 §6.1; Revision Part 6 slides 21–22; toolkit T11 block B

**Use when:** limiting the rate of rise of anode current at thyristor turn-on.

**Why:** at turn-on conduction starts near the gate and needs time to spread over the junction. If the current rises faster than the conducting area spreads, the current density at the first spot is huge → local **hot spot** → failure.

**Formula:** $\dfrac{di}{dt} = \dfrac{V_s}{L_s}$ ⇒ $L_s \ge \dfrac{V_s}{(di/dt)_{max}}$
(plain: Ls = Vs/didt_max)

**Symbols:** Vs = voltage across Ls right after turn-on (supply voltage); (di/dt)max from the datasheet [A/s].

**Example:** Vs = 400 V, (di/dt)max = 20 A/µs → Ls ≥ 400/(20·10⁶) = 20 µH.

## How to solve: dv/dt protection with an RC snubber
type: recipe
keywords: dv/dt protection, RC snubber, snubber design, Rs, Cs, discharge current ITD, time constant, damping factor, snubber loss, thyristor snubber
source: Topic 7 §6.2; toolkit T11 block B

**Recognise it by:** "design an RC snubber across a thyristor so dv/dt stays below X V/µs and the capacitor discharge current below ITD".

**Steps:**
1. Voltage across the thyristor rises as $v = V_s(1 - e^{-t/\tau})$, τ = RsCs (with the load R in the charging path: (Rs + R)Cs).
2. $\frac{dv}{dt} \approx \frac{0.632\,V_s}{\tau}$ → $\tau = \frac{0.632V_s}{(dv/dt)_{max}}$.
3. Rs limits the capacitor's discharge into the thyristor at turn-on: $R_s = V_s/I_{TD}$.
4. $C_s = \tau/R_s$.
5. Snubber loss: $P_s \approx \frac12C_sV_s^2f_s$.
6. With a stray/load inductance: damping $\delta = \frac{R_s + R}{2}\sqrt{\frac{C_s}{L_s + L}}$, usually 0.5–1 so the voltage does not ring above Vs.

**Check:** Cs in the 0.1–1 µF range for hundreds of volts; split resistor (R1 ‖ diode for fast charging, R2 for discharge) gives ITD = Vs/(R1 + R2).

**Example:** Vs = 400 V, (dv/dt)max = 50 V/µs, ITD = 40 A, fs = 1 kHz → Rs = 10 Ω, τ = 0.632·400/50 V/µs = 5.056 µs, Cs = 0.506 µF, Ps = ½·0.506 µF·400²·1000 = 40.4 W.

## Explain: thyristor circuit with series L, RC snubber and freewheeling diode
type: concept
keywords: function of circuit, Ls T1 R2 C2 Dm, di/dt protection circuit, freewheeling diode, snubber, thyristor protection circuit, 2022 Q5d
source: Topic 7 §6.3

Circuit: supply Vs → series Ls → thyristor T1 → load, R2–C2 in series across the load side, freewheeling diode Dm across the load (Rashid's di/dt-protection figure).
- **Ls** limits the rate of rise of the anode current when T1 fires: di/dt = Vs/Ls (hot-spot protection).
- **Dm** gives the inductive load current a path when T1 turns off, so the load and Ls energy does not force a large voltage across T1; the load current keeps flowing (freewheeling).
- **R2–C2** is an RC snubber: it limits dv/dt across T1/Dm when T1 turns off or Dm recovers, and damps the ringing of Ls with the device capacitances (R2 sets the damping).
- Operation: T1 fires → current ramps at Vs/Ls into the load and C2; T1 turns off (i < IH) → load current freewheels through Dm, the snubber absorbs the voltage transient.
- Assumption to state: the R2–C2 role (snubber/damping) is the standard reading; Ls and Dm are the core of a "di/dt protection" answer.

## Thyristor firing (gate drive) circuits
type: concept
keywords: firing circuit, gate drive, pulse transformer, opto-isolator, photo-SCR, pulse train, isolation, long pulse, short pulse
source: Topic 7 §7; lecture slide 27

- The gate must be driven **isolated** from the power circuit (the cathode of an upper thyristor floats at line potential).
- (a) **Short pulse:** transistor Q1 switches a pulse transformer N1:N2; a diode across the primary resets the core.
- (b) **Long pulse:** same with an RC on the base so the pulse lasts longer (for inductive loads where the current rises slowly to IL).
- (c) **Opto-isolated:** an LED drives a photo-SCR, which fires the main thyristor through Rg.
- (d) **Pulse train:** an oscillator ANDed with the firing command; keeps re-firing until the device latches without saturating the transformer.
- The pulses are synchronised to the supply zero crossings and delayed by α.

## Controlled rectifiers overview: semiconverter, full converter, dual converter
type: table
keywords: controlled rectifier types, semiconverter, full converter, dual converter, quadrants, line commutated, phase-controlled rectifier
source: Topic 7 §8; Revision Part 6 slides 24–25

| Type | Built from | Quadrants | Notes |
|---|---|---|---|
| Semiconverter | 2 thyristors + 2 diodes (or thyristors + freewheel diode) | 1 (Vdc ≥ 0, Idc ≥ 0) | cannot invert; better PF |
| Full converter | 4 thyristors (1-ph) / 6 (3-ph) | 2 (Vdc ±, Idc +) | rectifier for α < 90°, inverter for α > 90° (needs a source E on the DC side) |
| Dual converter | two full converters back to back | 4 | reversible DC drives |

All are **line commutated**: thyristors turn off because the AC supply reverses or the next thyristor fires and reverse-biases them. α = delay (firing) angle measured from the natural conduction point (the voltage zero crossing for single-phase).

## Single-phase full converter with a resistive load (L = 0): Vdc and Vrms
type: formula
keywords: full converter resistive load, controlled rectifier R load, firing angle alpha, Vdc = Vm/pi (1 + cos alpha), Vrms, discontinuous current, thyristor bridge R load
source: Topic 7 §9.1; toolkit T11 block D

**Use when:** single-phase thyristor bridge (T1, T2 fired at α; T3, T4 at π + α), pure R load (L = 0, E = 0): the current stops at every voltage zero.

**Formula:** Vs = rms secondary voltage, $V_m = \sqrt2V_s$:
$V_{dc} = \dfrac{V_m}{\pi}(1 + \cos\alpha)$ (average), $V_{rms} = V_s\sqrt{\dfrac1\pi\left(\pi - \alpha + \dfrac{\sin2\alpha}{2}\right)}$
$I_{dc} = V_{dc}/R$, $I_{rms} = V_{rms}/R$, $P = V_{rms}^2/R$, $PF = P/(V_sI_{rms})$; per thyristor $I_{T,av} = I_{dc}/2$, $I_{T,rms} = I_{rms}/\sqrt2$.
(plain: Vdc = Vm/pi*(1+cos(a)); Vrms = Vs*sqrt((pi - a + sin(2*a)/2)/pi))

**Waveform:** v0 = 0 from 0 to α, jumps to Vm sin α at firing, follows |vs| down to 0 at π; repeats every half cycle. i0 = v0/R.

**Rules of thumb:** Vdc goes from 2Vm/π (α = 0) to 0 (α = π). Same formulas as the semiconverter.

**Example:** Vs = 230 V, α = 60° → Vm = 325.3 V, Vdc = 155.3 V, Vrms = 206.3 V.

## How to solve: full converter with R load at a given firing angle (numbers + waveform)
type: recipe
keywords: controlled rectifier waveform, firing angle example, Vdc Vrms Idc, R load full converter, plot output voltage at alpha, 2023 Q3d, 2022 Q5f
source: Topic 7 §9.1; toolkit T11 block D, T13

**Recognise it by:** "single-phase full converter, Vs, R, L = 0, E = 0, firing angle α: draw the output waveform, find Vdc (and Vrms, currents)".

**Steps:**
1. Assume Vs is the rms secondary voltage (1:1 if no ratio given); Vm = √2Vs.
2. Vdc = (Vm/π)(1 + cos α); Idc = Vdc/R.
3. Vrms = Vs√((π − α + sin2α/2)/π); Irms = Vrms/R.
4. P = Vrms²/R; PF = P/(Vs·Irms) (= Vrms/Vs).
5. Per thyristor: average Idc/2, rms Irms/√2.
6. Sketch: vs (peak Vm); v0 zero 0 → α, jump to Vm sin α, follow vs to 0 at π; zero π → π + α, then follow −vs. i0 same shape, peak Vm/R. T1/T2 conduct α → π, T3/T4 π + α → 2π.

**Check:** Vdc < 2Vm/π = 0.9Vs; at α = 90° Vdc = Vm/π.

**Example:** Vs = 230 V, R = 20 Ω, α = 60° → Vm = 325.3 V, Vdc = 155.3 V, Idc = 7.77 A, Vrms = 206.3 V, Irms = 10.31 A, P = 2128 W, PF = 0.897, IT,av = 3.88 A, IT,rms = 7.29 A; jump at firing Vm sin 60° = 281.7 V, current peak 16.26 A.

## Single-phase full converter, highly inductive load: Vdc = (2Vm/π) cos α, rectification and inversion
type: formula
keywords: full converter highly inductive load, continuous current, ripple-free, Vdc = 2Vm/pi cos alpha, inversion, alpha > 90, rectifier mode, inverter mode, two-quadrant, normalised voltage Vn
source: Topic 7 §9.2; Revision Part 6 slides 26–29

**Use when:** single-phase thyristor bridge, large L: load current Ia continuous and ripple-free. T1/T2 keep conducting past π until T3/T4 fire at π + α.

**Formula:**
$V_{dc} = \dfrac{2V_m}{\pi}\cos\alpha$ (average), $V_n = V_{dc}/V_{dm} = \cos\alpha$ ($V_{dm} = 2V_m/\pi$), $V_{rms} = V_m/\sqrt2 = V_s$
(plain: Vdc = 2*Vm/pi*cos(a); Vrms = Vs)

**Rectification/inversion:** α → π: vs and is both positive → power supply → load. π → π + α: vs < 0, is > 0 → power load → supply. Average: α < 90° → Vdc > 0 (rectifier); α > 90° → Vdc < 0 (inverter; needs an active source E on the DC side). Current direction never changes → two-quadrant (+V/+I, −V/+I).

**Example:** Vs = 100 V, α = 120°, ripple-free current, E driving → Vdc = 0.9003·100·cos 120° = −45.0 V (inverting).

## How to solve: full converter with ripple-free current: Vdc, Vrms, HF, DF, PF (with transformer)
type: recipe
keywords: harmonic factor, displacement factor, input power factor, controlled rectifier power factor, input current square wave, transformer turns ratio, ripple-free load current, 2022 Q6c, Assignment 7.1
source: Topic 7 §9.2; toolkit T11 blocks C, C2

**Recognise it by:** "single-phase full converter fed from V (rms) via a transformer with ratio a:1, firing angle α, ripple-free load current Ia: find Vdc, Vrms, HF, DF, PF of the input current".

**Steps:**
1. Secondary rms Vs = Vprimary/ratio ("2:1" = primary:secondary → divide by 2). State the assumption.
2. Vdc = (2√2Vs/π) cos α; Vn = cos α; Vrms = Vs.
3. Input current = square wave ±Ia lagging vs by α: $i_s = \sum_{n\,odd}\frac{4I_a}{n\pi}\sin(n\omega t - n\alpha)$; rms Is = Ia; fundamental rms Is1 = 4Ia/(√2π) = 0.9003Ia.
4. HF = √((Is/Is1)² − 1) = 48.34 % (for any α).
5. DF = cos φ1 = cos α (displacement angle −α, current lags).
6. PF = (Is1/Is) cos α = 0.9003 cos α (lagging).

**Check:** HF, DF, PF are shape factors: independent of the transformer ratio and of Ia; only Vdc and Vrms scale with Vs.

**Example:** 600 V primary, 4:1 → Vs = 150 V; α = 30° → Vdc = 0.9003·150·cos 30° = 116.95 V, Vn = 0.866, Vrms = 150 V, HF = 48.34 %, DF = 0.866, PF = 0.780 lagging.

## Explain: how a controlled rectifier produces different DC levels
type: concept
keywords: different DC levels, controlled rectifier explain, phase control, firing angle effect, how alpha sets Vdc, 2023 Q3d(i), 2022 Q5e
source: Topic 7 "On the exam" model answers

- Each thyristor pair is fired α after its natural conduction point (T1, T2 at α; T3, T4 at π + α). Before firing it blocks forward voltage.
- Larger α → less of each half-sine reaches the load → lower average output.
- **R load** (current stops at each zero): $V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha)$, from 2Vm/π (α = 0) down to 0 (α = π). Output never negative.
- **Highly inductive load** (continuous current, thyristors conduct into the negative half until the next pair fires): $V_{dc} = \frac{2V_m}{\pi}\cos\alpha$, from +2Vm/π to −2Vm/π; α > 90° gives inversion (energy from E back to the AC grid): two-quadrant operation.
- Changing α needs only the timing of the gate pulses, synchronised to the supply zero crossings.
- Drawback: the input current lags by α, so the power factor falls as you phase back (PF = 0.9 cos α with a ripple-free current).

## Explain: thyristor operation and the difference from a diode
type: concept
keywords: thyristor versus diode, difference diode thyristor, thyristor operation explain, controlled turn-on, no controlled turn-off, 2023 Q4d, 2022 Q5a
source: Topic 7 "On the exam" model answers

- Both conduct anode → cathode and block reverse voltage; both are turned off by the circuit (current to zero), not by a control signal; on-state drop ≈ 1–2 V.
- A **diode** (pn, one junction) conducts as soon as it is forward biased: uncontrolled.
- A **thyristor** (pnpn, three junctions, J2 blocking) also **blocks forward voltage** until a gate pulse injects current (or VBO, dv/dt, temperature, light). The two-transistor feedback (α1 + α2 → 1) then latches it on once the anode current exceeds IL; the gate can be removed.
- It stays on until the current falls below IH for longer than tq (line or forced commutation); the gate cannot turn it off (except GTO).
- So the thyristor adds **controlled turn-on** (the firing angle α → controllable average output) but has **no controlled turn-off**.

## Single-phase full converter with R-L-E load: ILo, thyristor currents, critical α
type: formula
keywords: full converter RLE load, ILo, current at firing, thyristor average current IA, thyristor rms current IR, critical delay angle alpha c, continuous discontinuous controlled rectifier, DC motor converter, Assignment 7.2
source: Topic 7 §9.3; toolkit T11 block F

**Use when:** single-phase full converter into R + L + E, continuous current (ILo ≥ 0), steady state. Vs rms, Z = √(R² + (ωL)²), θ = atan(ωL/R).

**Formula:**
$I_{Lo} = \dfrac{\sqrt2V_s}{Z}\,\dfrac{-\sin(\alpha - \theta)\left(1 + e^{-(R/L)(\pi/\omega)}\right)}{1 - e^{-(R/L)(\pi/\omega)}} - \dfrac ER$ (current at ωt = α, must be ≥ 0)
$i_L = \frac{\sqrt2V_s}{Z}\sin(\omega t - \theta) - \frac ER + \left[I_{Lo} + \frac ER - \frac{\sqrt2V_s}{Z}\sin(\alpha - \theta)\right]e^{-\frac{R}{\omega L}(\omega t - \alpha)}$, α ≤ ωt ≤ π + α
Thyristor average $I_A = \frac{1}{2\pi}\int_\alpha^{\pi+\alpha}i_L\,d\omega t$, thyristor rms $I_R = \sqrt{\frac{1}{2\pi}\int i_L^2}$; output $I_{rms} = \sqrt2I_R$, $I_{dc} = 2I_A$ = shortcut $\left(\frac{2\sqrt2V_s}{\pi}\cos\alpha - E\right)/R$.
**Critical delay angle** (ILo = 0), $x = E/(\sqrt2V_s)$: $\alpha_c = \theta - \sin^{-1}\left[\dfrac{1 - e^{-\pi/\tan\theta}}{1 + e^{-\pi/\tan\theta}}\,\dfrac{x}{\cos\theta}\right]$

**Traps:** for α > αc the current is discontinuous; the formulas fail and the conduction end must be found numerically. Rashid's example is at 60 Hz; the course uses 50 Hz (Idc and IA do not change, ILo, IR and αc do).

## How to solve: full converter with R-L-E load (worked, own numbers)
type: recipe
keywords: RLE controlled rectifier example, ILo calculation, IA IR Irms Idc, critical alpha example, continuous current check, full converter DC motor
source: Topic 7 §9.3; toolkit T11 block F (numbers checked in Python)

**Recognise it by:** "single-phase full converter, Vs, f, R, L, E, α: find (a) the load current at ωt = α (b) average thyristor current (c) rms thyristor current (d) rms output current (e) average output current (f) critical delay angle".

**Steps:**
1. ω = 2πf, Z, θ.
2. ILo from the boxed formula; check ILo ≥ 0.
3. IA, IR by numerical integration of iL over α … π + α (MATLAB `integral`).
4. Irms = √2·IR, Idc = 2IA (check with (0.9Vs cos α − E)/R).
5. αc from the formula; α < αc confirms continuous.

**Example:** Vs = 230 V, 50 Hz, R = 1 Ω, L = 10 mH, E = 50 V, α = 45° → Z = 3.297 Ω, θ = 72.34°; ILo = 48.06 A; IA = 48.21 A; IR = 70.40 A; Irms = 99.56 A; Idc = 96.42 A (shortcut (0.9003·230·cos 45° − 50)/1 = 96.42 A ✓); x = 0.1537, αc = 58.80° > 45° → continuous ✓.

## Semiconverter (single-phase): Vdc, displacement and power factor
type: formula
keywords: semiconverter, half-controlled bridge, freewheeling diode, one quadrant, displacement factor cos(alpha/2), semiconverter power factor, no inversion
source: Topic 7 §10; toolkit T11 block E

**Use when:** thyristor bridge with the lower pair replaced by diodes (or a freewheeling diode across the load), highly inductive load.

**Formula:**
$V_{dc} = \dfrac{V_m}{\pi}(1 + \cos\alpha)$, $V_{rms} = \dfrac{V_m}{\sqrt2}\sqrt{\dfrac1\pi\left(\pi - \alpha + \dfrac{\sin2\alpha}{2}\right)}$
$DF = \cos(\alpha/2)$, $PF = \dfrac{\sqrt2(1 + \cos\alpha)}{\sqrt{\pi(\pi - \alpha)}}$
(plain: Vdc = Vm/pi*(1+cos(a)); DF = cos(a/2); PF = sqrt(2)*(1+cos(a))/sqrt(pi*(pi-a)))

**Rules of thumb:** during π → π + α the load current freewheels through the diodes instead of being pushed back into the supply, so v0 is never negative: one quadrant only, but a better displacement factor than the full converter (cos α/2 instead of cos α).

**Example:** Vs = 230 V, α = 60° → Vdc = 155.3 V, DF = 0.866, PF = 0.827 (full converter at 60°: PF = 0.450).

## Dual converter: α2 = π − α1 and the circulating current
type: formula
keywords: dual converter, four-quadrant converter, two full converters back to back, circulating current, circulating current reactor Lr, alpha2 = pi - alpha1, reversible DC drive
source: Topic 7 §11–12; lecture slides 37–38

**Use when:** two full converters back to back across the load: one rectifies, the other inverts.

**Formula:** $V_{dc1} = \frac{2V_m}{\pi}\cos\alpha_1 = -V_{dc2}$ ⇒ $\alpha_2 = \pi - \alpha_1$.
The instantaneous voltages differ, so a circulating current flows between the converters (not through the load), limited by Lr:
$i_r = \dfrac{2V_m}{\omega L_r}(\cos\alpha_1 - \cos\omega t)$, peak (ωt = π) $\dfrac{2V_m}{\omega L_r}(1 + \cos\alpha_1)$

**Rules of thumb:** four-quadrant operation; single-phase for reversible drives, three-phase dual converters (with Lr/2 reactors) up to ~2000 kW.

**Traps:** slide 38 integrates from π − α1 in one line and 2π − α1 in the next; only 2π − α1 matches the final result.

**Example:** Vm = 325.3 V, 50 Hz, α1 = 60°, Lr = 50 mH → α2 = 120°, peak circulating current 2·325.3/(314.16·0.05)·1.5 = 62.1 A.

## How to solve: three-phase full converter (ripple-free current)
type: recipe
keywords: three-phase full converter, six-pulse controlled rectifier, three-phase thyristor bridge, Vdc = 3 sqrt3 Vm/pi cos alpha, 1.35 VLL cos alpha, power factor 0.955 cos alpha, three-phase dual converter
source: Topic 7 §12; toolkit T11 block G

**Recognise it by:** "three-phase full converter, line voltage VLL (rms), firing angle α, ripple-free Ia: find Vdc, Vrms, input current, PF".

**Steps:**
1. Vm = peak **phase** voltage = √2·VLL/√3.
2. $V_{dc} = \frac{3\sqrt3V_m}{\pi}\cos\alpha$ (= 1.35·VLL cos α); Vn = cos α.
3. $V_{rms} = \sqrt3V_m\sqrt{\frac12 + \frac{3\sqrt3}{4\pi}\cos2\alpha}$.
4. Line current: 120° blocks ±Ia: rms Is = √(2/3)Ia, fundamental rms Is1 = (√6/π)Ia; HF = 31.08 %.
5. PF = (3/π) cos α = 0.955 cos α.

**Check:** α = 0 gives the diode bridge (1.654Vm). Thyristors fired every 60° (T1 … T6), each conducts 120°, ripple at 6f. Two-quadrant (α > 90° inverts).

**Example:** VLL = 400 V, α = 45°, Ia = 30 A → Vm = 326.6 V, Vdc = 382.0 V (max 540.2 V), Vrms = 400.0 V, Is = 24.49 A, Is1 = 23.39 A, PF = 0.675.

## Commutation overlap with source inductance (controlled rectifier)
type: formula
keywords: commutation overlap, overlap angle mu, source inductance, voltage drop due to overlap, reactance drop, 4fLcIa, 6fLcIa
source: toolkit T11 block H (overlap is treated in Topic 3 §8 for diode rectifiers)

**Use when:** the AC source has inductance Lc, so the current transfer between thyristor pairs takes an overlap angle μ; ripple-free Ia.

**Formula:**
- Single-phase bridge: $\cos(\alpha + \mu) = \cos\alpha - \dfrac{2\omega L_cI_a}{V_m}$, average voltage loss $V_x = 4fL_cI_a$.
- Three-phase bridge: $\cos(\alpha + \mu) = \cos\alpha - \dfrac{2\omega L_cI_a}{\sqrt3V_m}$ (Vm = peak phase), $V_x = 6fL_cI_a$.
- $V_{dc} = \frac{2V_m}{\pi}\cos\alpha - V_x$ (single-phase).

**Example:** single-phase, Vs = 230 V, 50 Hz, Lc = 1 mH, Ia = 15 A, α = 30° → μ = 3.17°, Vx = 4·50·0.001·15 = 3.0 V, Vdc = 179.3 − 3.0 = 176.3 V.

## Trap: controlled rectifier and thyristor traps
type: trap
keywords: controlled rectifier traps, R load versus inductive load formula, transformer ratio assumption, Vs rms or peak, displacement factor, 50 Hz versus 60 Hz, slide errors thyristor
source: Topic 7 warnings; Exam Hub discrepancy table

- **Which Vdc formula:** R load (L = 0, current stops at zero) → (Vm/π)(1 + cos α). Highly inductive / continuous → (2Vm/π) cos α. Mixing them up is the classic error.
- **Vs** is the rms secondary voltage; Vm = √2Vs. Say so if the text is unclear. "Turns ratio 2:1" = primary:secondary.
- HF (48.34 %), DF (cos α), PF (0.9003 cos α) of the ripple-free full converter do not depend on Vs, Ia or the transformer.
- With a ripple-free current Vrms = Vs for every α (full converter); with R load Vrms falls with α.
- The displacement angle is −α (current lags), so the PF is **lagging** even though no inductor is on the AC side.
- Inversion (α > 90°) needs an active DC source E; a passive RL load cannot invert on average.
- The frequency does not enter the R-load or ripple-free formulas; it does enter ILo, IR and αc of the RLE case (Rashid's 60 Hz vs the course's 50 Hz).
- The gate cannot turn off an SCR; only the GTO (negative gate pulse) and MTO/ETO can.
- Never apply gate current while the thyristor is reverse biased.
- Slide 38 (dual converter) limit: use 2π − α1.
