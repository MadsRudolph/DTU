# 62755 exam toolkit (MATLAB)

Fill-in templates for every calculation type in the 62755 Power Electronics written
exam (Mon 7 Dec 2026, 4 h, all aids, **no internet**). Each template is a plain script:

1. Open it, read the header (what it solves, which assignment / sample-exam question it matches).
2. Edit the `GIVEN` lines of the block you need.
3. Run it (F5 or `run T06_chopper`). Every line without a semicolon prints its result.
4. Copy the numbers you need. The comment next to a line says what the pre-filled answer should be.

Every template is pre-filled with a real assignment or sample-exam problem, so running it
unchanged reproduces a known answer. That is your test that nothing is broken.

`run_all_checks` runs all 14 templates and compares 196 pre-filled results with reference
answers: Rashid's printed answers for the assignments (Rashid's 60 Hz versions where the
course moved to 50 Hz), the sample-exam numbers worked in the topic notes, and own examples
recomputed independently in Python (labelled `own:`).
Last run (29-Nov-2026, R2026a, headless): **196 of 196 checks passed** (14 templates).

```
cd "5. Semester/Power Electronics/Exam/toolkit"
matlab -batch run_all_checks        # or just type run_all_checks in MATLAB
```

> **Plain MATLAB only** (checked with `matlab.codetools.requiredFilesAndProducts`: no toolbox, no Simulink/Simscape). Simulink does **not** load offline on the exam laptop, so every waveform is drawn with `plot` (T13), never simulated.
>
> **Works offline**: nothing here touches the internet. But MATLAB itself uses **online
> licensing** on the Desktop PC: run `run_all_checks` once **with Wi-Fi off** before the exam
> to prove MATLAB starts. The Optimization Toolbox is **not installed**, so the harmonic-
> elimination solvers use `fminsearch` on a sum of squares (base MATLAB) instead of `fsolve`.

## Which template for which question

| Question looks like … | Template | Pre-filled with |
|---|---|---|
| rms / average of a pulse current, FF, CF, RF; any waveform by `integral` | `T01_waveforms_rms_avg` | 2023 Q1c (both readings: 31.83/50.0 A and 63.66/70.71 A) |
| Shockley table, V_on/R_on, reverse recovery (with SF), series diodes, diode + RC/RL/LC/RLC | `T02_diode_and_recovery` | 2022 Q1d, 2023 Q1d (320 A, 960 µC), A2.1–A2.5 |
| Single-phase bridge: R load (η, FF, RF, TUF, PIV, CF, PF), RL+E continuous (I0, averages, PF), discontinuous β, highly inductive load | `T03_rectifier_1ph` | 2023 Q2a, 2022 Q2c–d (62.53 A, 325.3 V), A3.1, slide β table |
| Three-phase bridge and q-phase star, R load and RL+E | `T04_rectifier_3ph` | Problems 3.3, 3.4, A3.3 |
| L, C, LC output filters, critical L, commutation overlap, recovery voltage loss | `T05_rectifier_filters` | Problems 2.6, 2.7, 2.9, 2.10, A3.4 |
| DC chopper: R load with switch drop; R-L-E: I1, I2, ΔI, ΔI_max, Ia, exact rms, Is, Ri, IR, continuity, critical L; step-up | `T06_chopper` | 2023 Q3b, 2022 Q3b–g, A3.1–A3.4 |
| Buck / boost / buck-boost regulators: k, L, C, ripple, critical L and C (corrected and slide forms), DCM gain | `T07_buck_boost_buckboost` | A3.5–A3.7 |
| Single-phase square-wave inverter (half/full bridge): harmonic table, THD/DF/HF/LOH, RLC load current, P0, P01, Is, transistor rms and peak, diode conduction time | `T08_inverter_1ph` | 2023 Q4c, 2022 Q4c, A6.1–A6.3 |
| Three-phase 180°/120° inverter with Y load; single/multiple-pulse and sinusoidal PWM; SVPWM dwell times; two-notch harmonic elimination | `T09_inverter_3ph_pwm` | A6.4, A6.5, A6.6 |
| Multilevel: counts, diode-clamped switching table, cascaded staircase spectrum, harmonic-elimination angles | `T10_multilevel` | 2022 Q6a–b, 2023 Q3c, A6.7 |
| Thyristor: two-transistor model, di/dt and dv/dt protection; full converter (continuous, R load), semiconverter, RLE + critical α, three-phase converter, overlap | `T11_thyristor_controlled` | A7.1, A7.2, 2022 Q5f, Q6c, 2023 Q3d |
| Conduction/switching loss, junction temperature, heat-sink R_SA, transistor snubbers | `T12_losses_heatsink` | Topic 1/4 worked examples |
| "Sketch / plot the waveforms": bridge R and R-L-E, C filter, chopper, square-wave inverter, SPWM, multilevel staircase, full converter at α, reverse recovery. Saves PNGs to `plots/` | `T13_waveform_plots` | 2023 Q1d, Q2b–c, Q3b–d, Q4c; 2022 Q2, Q5e–f, Q6 |
| AC voltage controller: on-off control, single-phase R load (V_o, PF, I_A, I_R), RL load (β by `fzero`), three-phase star and delta | `T14_ac_voltage_controller` | A7.9 (old Lecture 7 deck slide 77), own RL example |

## Conventions and known differences

- **Angles in degrees** everywhere (`sind`, `cosd`, `atand`), except inside `integral` over ωt in radians.
- **Critical L of boost and buck-boost**: the templates use the corrected k(1−k)²R/(2f) and (1−k)²R/(2f); the slide forms (one (1−k) short, which reproduce Rashid's printed 133 µH / 48 µH) are printed next to them as `Lc_*_slide`.
- **Chopper R_i**: `Ri = Vs/Is` with Is the exact average source current (A3.2: 19.82 Ω); `Ri_approx = Vs/(k·Ia)` gives 20 Ω. With a pure R load (A3.1) R_i = V_s/I_a = R/k, which is the slide's form.
- **A6.5 notch angles**: exact 23.64° / 33.33°, the book prints 23.62° / 33.3°. B1 = 0.839·(4V_s/π).
- **A7.2** is Rashid's example at 60 Hz; the course uses 50 Hz. T11 computes both (columns 1 and 2).
- **Inverter peak current**: Rashid sums the harmonic peaks up to n = 9 (conservative); T08 also gives the true peak of the summed waveform.

## Style

Equation first as a comment (`% $$ … $$`), then one plain MATLAB line, result printed.
No helper functions, no loops, no printf in the templates (only `run_all_checks` uses them).
Vectors are used where several cases are compared at once (T06 block B, T08 block B, T11 blocks D and F).
