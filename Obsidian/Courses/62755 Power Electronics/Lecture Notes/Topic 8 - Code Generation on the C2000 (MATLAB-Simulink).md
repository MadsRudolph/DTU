---
course: "62755"
course-name: "Power Electronics"
type: lecture-note
date: 2026-11-29
topic: "Microcontroller programming for power-electronics control with MATLAB/Simulink automatic code generation on the TI C2000 Piccolo F28027 LaunchPad: setup, GPIO blink, ePWM, dead band, ADC, voltage-sensing chain, discrete PI with anti-windup"
tags: [PowerElectronics, lecture-note, topic-note, C2000, code-generation, Simulink, ePWM, ADC, PI]
---

# Topic 8 — Code Generation on the C2000 (MATLAB/Simulink)

> [!info] Sources
> The four code-generation decks on Learn, `_Learn/Code Generation using MATLAB - Simulink/`: `2.Codegeneration.pdf` (session 2, setup + LED blink), `3.CodeGeneration (1).pptx` (session 3, ePWM), `4.CodeGeneration (1).pptx` (session 4, ADC and voltage sensing), `5.Codegeneration (1).pptx` (session 5, PI controller). Ashraf + Sam Roozbehani, dated Jan 2025. The five course models `CodeGen1–4.slx` and `PWMAnadcm.slx` were read straight from their XML (no Simulink needed), and the LaunchPad pin map is the scanned leaflet in the same folder.
> Written 29-Nov-2026. The equations on deck 3 slide 4 and deck 4 slide 6 are pictures; they are written out here from the block settings, and every number was computed in Python.

> [!warning] Exam weight: low
> Neither sample exam asks about code generation, and none of the six revision decks covers it. This is the lab/practical side of the course. Read it once so a "how would you implement the controller on a microcontroller?" question doesn't surprise you, then move on. It is ranked with Topic 4 in the study order.

## The one idea

You draw the controller in Simulink exactly as you simulated it, swap the simulated switch and sensor for the **C2000 blocks** (ePWM, ADC, GPIO), and Embedded Coder turns the diagram into C, compiles it with TI's tools and flashes the F28027. The model *is* the firmware.

```mermaid
flowchart LR
    S[Sensor voltage<br/>0..49 V] --> D[Divider<br/>ratio 3.3/49] --> ADC[ADC 12-bit<br/>0..4095]
    ADC --> G1[Gain 49/4096<br/>counts → volts] --> E[Ref − measured]
    E --> PI[Discrete PI<br/>Ts, anti-windup] --> SAT[Saturation<br/>0..1 duty]
    SAT --> G2[Gain = TBPRD<br/>duty → counts] --> DT[int16] --> PWM[ePWM1 CMPA]
    PWM --> SW[Gate driver → converter]
    SW -.-> S
```

## 1. Setup (session 2)

1. MATLAB *Add-Ons* → search **C2000** → install the **C2000 Microcontroller Blockset** (Embedded Coder support package for TI C2000).
2. Type `c2000setup` (the "C2000 Setup" wizard): pick the F2802x family, install the third-party tools: **TI C2000 code-generation tools, Code Composer Studio (CCS), C2000Ware** (and ControlSUITE in older versions). Where the wizard shows a version, that is the one MathWorks tested.
3. Point the wizard at the install paths of ControlSUITE, CCS and C2000Ware; it validates each one.
4. In the model: *Hardware board* = **TI Piccolo F28027/F28027F LaunchPad** (all five course models are set to it).

**First program, LED blink (`CodeGen1.slx`):** a *Pulse Generator* (period 1 ms in the model) → the C2000 **GPIO Digital Output** block → build, deploy and start. The LaunchPad LEDs sit on GPIO0–3.

## 2. ePWM: making the switching signal (session 3, `CodeGen2.slx`)

The ePWM module is a counter (**time base**, TB) that compares itself with a register (**CMPA**) and sets or clears the output pin on the events you choose.

**Time-base period.** In **up-down** counting the counter goes 0 → TBPRD → 0, so one PWM period takes 2·TBPRD clock ticks:

$$f_{PWM} = \frac{f_{TBCLK}}{2\,TBPRD} \quad\Longleftrightarrow\quad TBPRD = \frac{f_{CPU}}{2 f_{PWM}}$$

- f_TBCLK = f_CPU / (HSPCLKDIV · CLKDIV); both prescalers are 1 in the course models, so f_TBCLK = **60 MHz** (F28027 system clock).
- The factor 2 is the up-down mode ("division by 2" on slide 4). Up-down gives a **symmetric (centre-aligned)** PWM, which is what you want for an inverter or for sampling the current in the middle of the pulse.

| Model | TBPRD (clock cycles) | f_PWM (up-down, 60 MHz) |
|---|---|---|
| `CodeGen2–4.slx` | 15000 | **2 kHz** |
| `PWMAnadcm.slx` | 60000 | 500 Hz |
| for 10 kHz you would need | 3000 | 10 kHz |

**Settings from the deck (session 3):**
- *General:* module ePWM1 (the slide text says ePWM2, the models use ePWM1), period in clock cycles, counting mode **Up-Down**.
- *ePWMA:* enable ePWM1A; on **CMPA up-count (CAU): Clear**, on **CMPA down-count (CAD): Set**, nothing on zero or period. So the output is **high while counter < CMPA**, and the duty cycle is D = CMPA / TBPRD.
- *ePWMB:* tick **inverted version of ePWMxB**, so B is the complement of A (the two switches of one leg).
- *Counter compare:* CMPA in clock cycles, **from an input port**, initial value 0, shadow reload at counter = 0 (a new duty value never takes effect in the middle of a period). CMPB from the dialog, 0.
- *Dead band:* use dead band on A and B, polarity **active-high complementary (AHC)**, source ePWMxA for both edges, **RED = FED = 15 clock cycles = 250 ns** at 60 MHz. This is the blanking time that stops both switches in one leg conducting at once (shoot-through).
- *Event trigger:* start an ADC conversion (SOCA) on the **first** event at **counter = period**, i.e. at the carrier peak, the middle of the off/on interval where the switching noise is smallest.

**Duty → CMPA (slide 12):** the controller works with a duty cycle 0…1. A gain block multiplies it by the counter period (TBPRD) and a *Data Type Conversion* to **int16** turns it into the register value.

> [!bug] The course models' duty gain doesn't match their period
> `CodeGen2–4.slx` multiply the duty cycle by **3e3**, but the ePWM block's period is **15000**. With D = 1 the compare value is then only 3000, so the real duty cycle tops out at 3000/15000 = **20 %**. Either the gain should be 15000 (= TBPRD, as slide 12 says) or the period should be 3000 (→ 10 kHz). The models were probably edited between sessions. If this comes up: **gain = TBPRD**.

## 3. ADC and voltage sensing (session 4, `CodeGen3–4.slx`)

**ADC block settings (slide 4):** conversion channel **ADCINA5**, single sampling, SOC2, acquisition window 7, trigger **ePWM1_ADCSOCA** (the course models use CPU timer 0 instead, sample time 1 ms), no ADC interrupt, output **uint16**.

**Why uint16 (slide 5):** the ADC is **12-bit**, so it returns 0…4095. There is no 12-bit data type, and uint16 (0…65535) holds the whole range with no extra casting.

**The conversion chain (slide 6).** The sensed voltage V goes through a resistor divider (R₁ on top, R₂ to ground) so that the largest V lands on the ADC's 3.3 V full scale:

$$N_{ADC} = V\,\frac{R_2}{R_1 + R_2}\,\frac{4096}{3.3} \qquad\Longrightarrow\qquad V = N_{ADC}\cdot\underbrace{\frac{3.3}{4096}\,\frac{R_1 + R_2}{R_2}}_{\text{gain in the model}}$$

- One ADC count = 3.3/4096 = **0.806 mV** at the pin.
- `CodeGen4.slx` uses the gain **49/4096**: full scale (4095) ↔ **49 V**, so the divider ratio is R₂/(R₁+R₂) = 3.3/49 = **0.0673** (about 1 : 14.8). One count is then 49/4096 = **12.0 mV** of sensed voltage.
- `CodeGen3.slx` and `PWMAnadcm.slx` use 1/2¹², i.e. they normalise the reading to 0…1.

**Offset (slide 7):** an added constant calibrates a sensor with an offset, followed by a *Data Type Conversion* (to int16 on the slide; single in the model).

## 4. Closed loop: discrete PI (session 5, `CodeGen4.slx`)

- **Rate Transition** blocks between the ADC rate (1 ms) and the model rate (1/3000 s in the models), so the comparison runs on the sampling time T_s.
- **Discrete PID block, PI, parallel form**, the *same block as in the simulation*: P = **0.0047**, I = **33.35** (from the model), sample time T_s.

$$u[k] = K_p e[k] + K_i T_s \sum e \qquad\text{zero at } \omega_z = \frac{K_i}{K_p} = 7096\ \text{rad/s} \;(1.13\ \text{kHz})$$

- **Output limits 0…1** (a duty cycle) with **back-calculation anti-windup**, gain K_b = K_i/K_p = 33.35/0.0047 = 7096 in the model. Without anti-windup the integrator keeps growing while the output is clamped, and the converter overshoots badly once the error changes sign.
- A second, redundant **saturation** after the PI (the model limits it to **0.98**, so the switch is never on permanently: a boost converter at D = 1 is a short circuit).
- A **delay** of one step at 0.5·T_s, because the ADC samples at the carrier peak: the measurement the controller uses is half a period old (slide 5). The model uses a *Unit Delay*.

## On the exam

Not asked in either mock. If it appears, expect an explain question; three sentences carry it:
1. **The model is the code:** the Simulink controller is compiled to C by Embedded Coder and flashed to the C2000, so the simulated and the real controller are the same blocks.
2. **PWM:** an up-down counter compared with CMPA gives a centre-aligned PWM; f_PWM = f_CPU/(2·TBPRD), duty = CMPA/TBPRD, complementary B output with a dead band against shoot-through, and the ADC is triggered at the carrier peak.
3. **Sensing and control:** divider + 12-bit ADC (gain 3.3/4096 × divider), discrete PI with output limits and anti-windup, one sample of delay.

Related: [[Topic 5 - DC-DC Converters]] (the converter being controlled), [[Topic 6 - Inverters]] (PWM, dead time), [[00 Exam Hub - 62755]].
