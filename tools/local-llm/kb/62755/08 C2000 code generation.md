# 62755 Topic 8: Code generation on the C2000 (MATLAB/Simulink, F28027 LaunchPad)

## Simulink code generation on the C2000: the idea and the setup
type: concept
keywords: code generation, Embedded Coder, C2000, TI Piccolo F28027, LaunchPad, Simulink to microcontroller, C2000 Microcontroller Blockset, c2000setup, Code Composer Studio, C2000Ware, implement controller on microcontroller, LED blink
source: Topic 8 intro and §1; code-generation decks session 2

- **The model is the code:** the controller is drawn in Simulink exactly as it was simulated; the simulated switch and sensor are swapped for C2000 blocks (ePWM, ADC, GPIO); Embedded Coder turns the diagram into C, TI's compiler builds it, and it is flashed to the F28027.
- Setup: MATLAB Add-Ons → C2000 Microcontroller Blockset; run `c2000setup`, pick the F2802x family, install TI C2000 code-generation tools, Code Composer Studio (CCS) and C2000Ware, point the wizard at their paths.
- In the model: Hardware board = TI Piccolo F28027/F28027F LaunchPad. Build, deploy and start from Simulink.
- First program (`CodeGen1.slx`): Pulse Generator → C2000 GPIO Digital Output block → LED (LEDs on GPIO0–3).
- Signal chain of the closed loop: sensor voltage → resistor divider → 12-bit ADC → gain (counts → volts) → reference − measured → discrete PI with anti-windup → saturation (0 … 1 duty) → gain = TBPRD → int16 → ePWM CMPA → gate driver → converter.
- Exam weight is low: neither sample exam asks about it. Expect at most an explain question.

## ePWM time base: PWM frequency and TBPRD in up-down mode
type: formula
keywords: ePWM, TBPRD, time base period, PWM frequency, up-down count, centre-aligned PWM, symmetric PWM, TBCLK, 60 MHz, switching frequency C2000
source: Topic 8 §2; code-generation deck session 3

**Use when:** setting the PWM frequency of the C2000 ePWM module (F28027, system clock 60 MHz, prescalers HSPCLKDIV = CLKDIV = 1).

**Formula:** up-down counting goes 0 → TBPRD → 0, so one period = 2·TBPRD ticks:
$f_{PWM} = \dfrac{f_{TBCLK}}{2\,TBPRD}$ ⇔ $TBPRD = \dfrac{f_{CPU}}{2f_{PWM}}$, $f_{TBCLK} = f_{CPU}/(HSPCLKDIV\cdot CLKDIV)$
(plain: TBPRD = fCPU/(2*fPWM))

**Rules of thumb:** up-down mode gives a symmetric (centre-aligned) PWM: good for inverters and for sampling the current in the middle of the pulse. The factor 2 exists only because of the up-down mode.

**Table:** TBPRD 15000 → 2 kHz (course models CodeGen2–4); 60000 → 500 Hz; 3000 → 10 kHz.

**Example:** 20 kHz switching at 60 MHz → TBPRD = 60·10⁶/(2·20·10³) = 1500; duty 0.4 → CMPA = 0.4·1500 = 600.

## ePWM settings: compare actions, duty cycle, complementary output, dead band, ADC trigger
type: concept
keywords: CMPA, compare action, duty cycle CMPA/TBPRD, ePWMxA, ePWMxB inverted, complementary PWM, dead band, rising edge delay RED, falling edge delay FED, shoot-through, active high complementary, SOCA, ADC start of conversion, shadow register
source: Topic 8 §2; code-generation deck session 3

- Module ePWM1, counting mode Up-Down, period in clock cycles.
- ePWMA actions: on CMPA up-count (CAU) **Clear**, on CMPA down-count (CAD) **Set** → output high while counter < CMPA → **duty D = CMPA/TBPRD**.
- ePWMB: inverted version of A → the complementary gate signal for the other switch of the leg.
- CMPA comes from an input port, initial 0, **shadow reload at counter = 0**: a new duty value never takes effect in the middle of a period.
- **Dead band:** polarity active-high complementary (AHC), source ePWMxA for both edges, RED = FED = 15 clock cycles = 250 ns at 60 MHz. It is the blanking time that stops both switches of one leg conducting at once (shoot-through).
- **Event trigger:** start an ADC conversion (SOCA) on the first event at counter = period (the carrier peak), the middle of the on/off interval where switching noise is smallest.
- Duty → register: a Gain block multiplies the duty (0 … 1) by TBPRD, then Data Type Conversion to int16 gives CMPA.

## Trap: the course models' duty gain does not match their PWM period
type: trap
keywords: CodeGen2 bug, duty gain 3e3, TBPRD 15000, duty limited to 20 percent, gain must equal TBPRD, C2000 model error
source: Topic 8 §2 bug box; Exam Hub discrepancy table

- `CodeGen2–4.slx` multiply the duty cycle by 3e3, but the ePWM period is TBPRD = 15000.
- With D = 1 the compare value is only 3000, so the real duty cycle tops out at 3000/15000 = **20 %**.
- Correct rule (deck 3 slide 12): **duty gain = TBPRD**. Alternatively the period should be 3000 (→ 10 kHz in up-down mode).
- Also: the slide text says ePWM2, the models use ePWM1. Not important for the exam.

## ADC scaling: from sensed voltage to counts and back
type: formula
keywords: ADC, 12-bit ADC, 4096 counts, 3.3 V full scale, voltage divider, sensing chain, ADC gain, counts to volts, uint16, ADCINA5, offset calibration, voltage sensing C2000
source: Topic 8 §3; code-generation deck session 4

**Use when:** converting a measured converter voltage through a resistor divider into F28027 ADC counts (12 bit, 0 … 3.3 V), and back in the model.

**Formula:** divider R1 (top), R2 (bottom):
$N_{ADC} = V\,\dfrac{R_2}{R_1 + R_2}\,\dfrac{4096}{3.3}$ ⇔ $V = N_{ADC}\cdot\dfrac{3.3}{4096}\,\dfrac{R_1 + R_2}{R_2}$ (the second factor product is the Gain block)
(plain: V = N*3.3/4096*(R1+R2)/R2)

**Rules of thumb:** one count = 3.3/4096 = 0.806 mV at the pin. Choose the divider so the largest V lands at 3.3 V. Output data type **uint16**: there is no 12-bit type, and uint16 (0 … 65535) holds 0 … 4095 without casting. A gain of 1/2¹² normalises the reading to 0 … 1. An added constant calibrates a sensor offset.

**Course numbers:** CodeGen4 gain 49/4096 → full scale 49 V, divider ratio 3.3/49 = 0.0673, one count = 12.0 mV.

**Example:** full scale 30 V → divider ratio R2/(R1 + R2) = 3.3/30 = 0.11, gain 30/4096 = 7.32 mV per count; a reading of 2000 counts = 14.65 V (1.61 V at the pin).

## Discrete PI controller with anti-windup on the C2000
type: concept
keywords: discrete PI controller, PID block, anti-windup, back-calculation, integrator windup, output saturation, duty limit 0.98, rate transition, sample time, unit delay, closed loop control C2000
source: Topic 8 §4; code-generation deck session 5

- Discrete PID block, PI, parallel form, **the same block as in the simulation**: $u[k] = K_pe[k] + K_iT_s\sum e$. Course model: P = 0.0047, I = 33.35 → zero at Ki/Kp = 7096 rad/s (1.13 kHz).
- **Output limits 0 … 1** (a duty cycle) with **back-calculation anti-windup** (gain Kb = Ki/Kp = 7096). Without anti-windup the integrator keeps growing while the output is clamped, and the converter overshoots badly once the error changes sign.
- A second saturation after the PI limits the duty to **0.98**, so the switch is never on permanently (a boost at D = 1 is a short circuit).
- **Rate Transition** blocks between the ADC rate (1 ms) and the model rate, so the comparison runs at the sample time Ts.
- A one-step delay models that the ADC samples at the carrier peak: the measurement used is half a period old.

## Explain: how would you implement the converter controller on a microcontroller?
type: concept
keywords: implement controller on microcontroller, C2000 explain, three points, model based design, digital control power converter, PWM generation explain, sensing and control explain
source: Topic 8 "On the exam"

Three sentences carry the answer:
1. **The model is the code:** the Simulink controller is compiled to C by Embedded Coder and flashed to the C2000, so the simulated and the real controller are the same blocks; the simulated switch/sensor are replaced by ePWM, ADC and GPIO blocks.
2. **PWM:** an up-down counter compared with CMPA gives a centre-aligned PWM; f_PWM = f_CPU/(2·TBPRD), duty = CMPA/TBPRD, complementary B output with a dead band against shoot-through, and the ADC is triggered at the carrier peak.
3. **Sensing and control:** resistor divider + 12-bit ADC (gain 3.3/4096 × divider ratio), discrete PI with output limits (0 … 0.98) and anti-windup, and one sample of delay.
