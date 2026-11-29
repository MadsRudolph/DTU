# Simscape check models (62755 exam prep)

Four small Simscape models of the circuits the sample exams keep asking about. They check the
hand/toolkit answers, and their waveform plots show what to sketch in a "plot the waveform" question.

| Model | Circuit | Checks |
|---|---|---|
| `pe_rect1_rle.slx` | single-phase diode bridge, R-L-E load | exam 2022 Q2: 230 V 50 Hz, 2.5 Ω, 6.5 mH, E = 10 V → I0 at ωt = 0, Vdc, Idc, PIV |
| `pe_chopper_rle.slx` | step-down chopper + freewheeling diode, R-L-E | 2023 Q3b (220 V, 10 Ω, 15 mH, 50 kHz, k = 0.8, E = 20 V) and 2022 Q3 (230 V, 10 Ω, 10 mH, 10 kHz, k = 0.5, E = 0): I1, I2, Ia, ripple, Ri = Vs/Is |
| `pe_fullbridge_inverter.slx` | full bridge, 180° square wave, series RLC | 2023 Q4c (230 V, 10 Ω, 50 mH, 200 µF, 50 Hz): Io1, Io, THD, P0, Is, transistor rms, peak |
| `pe_ctrl1_full.slx` | single-phase thyristor full converter | 2023 Q3d (220 V, α = 45°, R = 10 Ω, L = 0) and the same with L = 0.5 H (continuous current) |

Only parts from the Simscape foundation library (`fl_lib`) are used:
- **Diodes:** piecewise linear, Vf = 1 mV, Ron = 0.1 mΩ.
- **Switches:** controlled by a physical signal. A switch is closed when its control signal is above 0.5.
- **Thyristors:** each one is a gated switch in series with a diode. The gate window is 180° wide, starting at α. The diode turns the thyristor off on its own when the current tries to reverse, which is natural commutation.
- **Inverter:** the switches conduct in both directions, so each switch stands for a transistor together with its antiparallel diode.

All values are workspace variables, and `check_all.m` sets them through `Simulink.SimulationInput`.

## Run (headless)

    cd "5. Semester/Power Electronics/Exam/simulink"
    matlab -batch build_all     # rebuilds the 4 .slx files (~1 min)
    matlab -batch check_all     # simulates, prints the table, writes results.csv + figures/*.png (~1.5 min)

Averages and rms values are taken over whole periods, after the solver output has been resampled onto a
uniform time grid. A plain mean over the variable solver steps is biased, because the steps crowd around
the switching edges (the same lesson as Lab 2).

## Results (29-Nov-2026: 27 checks, 0 failed)

| Case | Quantity | Simulated | Reference |
|---|---|---|---|
| rect 2022 Q2 | I0 at ωt = 0 | 62.52 A | 62.53 A |
| | Vdc / Idc / PIV | 207.05 V / 78.82 A / 325.2 V | 207.07 V / 78.83 A / 325.3 V |
| | Irms (information only) | 81.45 A | – |
| chopper 2023 Q3b | I1 / I2 / Ia | 15.571 / 15.618 / 15.594 A | 15.577 / 15.623 / 15.60 A |
| | ripple / Ri | 47.3 mA / 17.65 Ω | 46.9 mA / 17.63 Ω |
| chopper 2022 Q3 | I1 / I2 / Ia | 11.206 / 11.783 / 11.495 A | 11.213 / 11.787 / 11.50 A |
| | ripple / Ri | 0.577 A / 40.04 Ω | 0.575 A / 40.0 Ω |
| inverter 2023 Q4c | Io1 / Io / THD | 20.70 A / 20.77 A / 8.37 % | 20.70 A / 20.78 A / 8.37 % |
| | P0 / Is / IQ,rms / io peak | 4316 W / 18.76 A / 14.69 A / 29.27 A | 4316 W / 18.77 A / 14.69 A / 29.3 A |
| ctrl1, R load, α = 45° | Vdc / Vrms / Idc | 169.10 V / 209.78 V / 16.90 A | 169.06 V / 209.77 V / 16.91 A |
| ctrl1, R + 0.5 H, α = 45° | Vdc / Vrms / Ia | 140.14 V / 220.0 V / 14.00 A | 140.06 V / 220 V / 14.01 A |

Every difference is below 0.1 %, except the chopper ripple at 50 kHz. There the reference was
printed as 15.623 − 15.577 = 0.046 A, which is rounded. The exact value is 46.9 mA, and the
simulation gives 47.3 mA.

## Figures (`figures/`)

`rect1_rle_2022Q2.png`, `chopper_rle_1.png` (2023 Q3b), `chopper_rle_2.png` (2022 Q3),
`fullbridge_inverter_2023Q4c.png`, `ctrl1_full_1.png` (R load: the output is the sine from α to π,
then zero), `ctrl1_full_2.png` (large L: the output goes negative after π, and i_s is a square
wave delayed by α). Each figure shows v_o, i_o and i_s over the last few periods, on a light theme.

> Simscape Electrical / Simscape, MATLAB R2026a. **MATLAB on this PC uses online licensing: test
> `matlab -batch check_all` with Wi-Fi off before the exam on 7-Dec.**
