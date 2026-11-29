---
course: "34840"
course-name: "Fundamentals of Acoustics and Noise Control"
type: exam-prep
date: 2026-11-29
tags: [Acoustics, exam-prep, tables, reference]
---
# Quick Tables — 34840

> [!info] Same data in three places
> This note, the printable [[Quick Tables - 34840.pdf|PDF]] (A4 landscape, 2 pages) and the **Quick tables** page of the offline formula sheets (`5. Semester/Acoustics and Noise Control/Exam/formulas/acoustics-formulas.html`). All three are generated from one file, `formulas/src/tables.js`; rerun `node gen_tables.js` after editing it. Computed rows use the exam constants ρ = 1.2 kg/m³, c = 343 m/s. Do not edit this note by hand.

Related: [[Cheat Sheet - 34840]] · [[Old Exams 2022-2024 - Worked]] · [[Exam Day Checklist - 34840]]

## Adding two incoherent levels

> Add this to the higher level. Two equal: +3.0. N equal sources: +10 log N.

| L₁ − L₂ (dB) | add (dB) |
|---|---:|
| 0 | 3.0 |
| 1 | 2.5 |
| 2 | 2.1 |
| 3 | 1.8 |
| 4 | 1.5 |
| 5 | 1.2 |
| 6 | 1.0 |
| 7 | 0.8 |
| 8 | 0.6 |
| 9 | 0.5 |
| 10 | 0.4 |
| 11 | 0.3 |
| 12 | 0.3 |
| 13 | 0.2 |
| 14 | 0.2 |
| 15 | 0.1 |
| 16 | 0.1 |
| 17 | 0.1 |
| 18 | 0.1 |
| 19 | 0.1 |
| 20 | 0.0 |

## Subtracting background noise

> Total − background = ΔL; subtract this from the total. Below 3 dB the measurement is unreliable.

| L_tot − L_bg (dB) | subtract (dB) |
|---|---:|
| 1 | 6.9 |
| 2 | 4.3 |
| 3 | 3.0 |
| 4 | 2.2 |
| 5 | 1.7 |
| 6 | 1.3 |
| 7 | 1.0 |
| 8 | 0.7 |
| 9 | 0.6 |
| 10 | 0.5 |
| 11 | 0.4 |
| 12 | 0.3 |
| 13 | 0.2 |
| 14 | 0.2 |
| 15 | 0.1 |

## Two equal coherent tones

> Same frequency, phase difference φ, relative to one tone alone: 10 log(2 + 2 cos φ).

| φ (°) | change (dB) |
|---|---:|
| 0 | 6.0 |
| 30 | 5.7 |
| 60 | 4.8 |
| 90 | 3.0 |
| 120 | 0.0 |
| 150 | -5.7 |
| 170 | -15.2 |
| 180 | −∞ |

## L_eq of an on/off source

> L_eq = L_on + 10 log(fraction of the time on).

| fraction on | correction (dB) |
|---|---:|
| 1/2 | -3.0 |
| 1/3 | -4.8 |
| 1/4 | -6.0 |
| 1/6 (4 h of 24) | -7.8 |
| 1/8 | -9.0 |
| 1/10 | -10.0 |
| 1/24 (1 h of 24) | -13.8 |

## A and C weighting, third-octave bands, with band edges

> Weights: course text Table 1.3.2. Edges = nominal centre × 2^(∓1/6) (what the exams use); octave rows in bold in print.

| f_c (Hz) | A (dB) | C (dB) | lower (Hz) | upper (Hz) |
|---|---:|---:|---:|---:|
| 20 | -50.5 | -6.2 | 17.8 | 22.4 |
| 25 | -44.7 | -4.4 | 22.3 | 28.1 |
| **31.5** | **-39.4** | **-3.0** | **28.1** | **35.4** |
| 40 | -34.6 | -2.0 | 35.6 | 44.9 |
| 50 | -30.2 | -1.3 | 44.5 | 56.1 |
| **63** | **-26.2** | **-0.8** | **56.1** | **70.7** |
| 80 | -22.5 | -0.5 | 71.3 | 89.8 |
| 100 | -19.1 | -0.3 | 89.1 | 112.2 |
| **125** | **-16.1** | **-0.2** | **111.4** | **140.3** |
| 160 | -13.4 | -0.1 | 142.5 | 179.6 |
| 200 | -10.9 | 0.0 | 178.2 | 224.5 |
| **250** | **-8.6** | **0.0** | **222.7** | **280.6** |
| 315 | -6.6 | 0.0 | 280.6 | 353.6 |
| 400 | -4.8 | 0.0 | 356.4 | 449 |
| **500** | **-3.2** | **0.0** | **445.4** | **561.2** |
| 630 | -1.9 | 0.0 | 561.3 | 707.2 |
| 800 | -0.8 | 0.0 | 712.7 | 898 |
| **1k** | **0.0** | **0.0** | **890.9** | **1122.5** |
| 1.25k | 0.6 | 0.0 | 1113.6 | 1403.1 |
| 1.6k | 1.0 | -0.1 | 1425.4 | 1795.9 |
| **2k** | **1.2** | **-0.2** | **1781.8** | **2244.9** |
| 2.5k | 1.3 | -0.3 | 2227.2 | 2806.2 |
| 3.15k | 1.2 | -0.5 | 2806.3 | 3535.8 |
| **4k** | **1.0** | **-0.8** | **3563.6** | **4489.8** |
| 5k | 0.5 | -1.3 | 4454.5 | 5612.3 |
| 6.3k | -0.1 | -2.0 | 5612.7 | 7071.5 |
| **8k** | **-1.1** | **-3.0** | **7127.2** | **8979.7** |
| 10k | -2.5 | -4.4 | 8909 | 11224.6 |
| 12.5k | -4.3 | -6.2 | 11136.2 | 14030.8 |
| **16k** | **-6.6** | **-8.5** | **14254.4** | **17959.4** |
| 20k | -9.3 | -11.2 | 17818 | 22449.2 |

## Octave bands

> Edges = f_c/√2 … f_c·√2. Bandwidth 0.707 f_c (third octave 0.232 f_c). A and C at the octave centre.

| f_c (Hz) | lower (Hz) | upper (Hz) | A (dB) | C (dB) |
|---|---:|---:|---:|---:|
| 31.5 | 22 | 45 | -39.4 | -3.0 |
| 63 | 45 | 89 | -26.2 | -0.8 |
| 125 | 88 | 177 | -16.1 | -0.2 |
| 250 | 177 | 354 | -8.6 | 0.0 |
| 500 | 354 | 707 | -3.2 | 0.0 |
| 1k | 707 | 1414 | 0.0 | 0.0 |
| 2k | 1414 | 2828 | 1.2 | -0.2 |
| 4k | 2828 | 5657 | 1.0 | -0.8 |
| 8k | 5657 | 11314 | -1.1 | -3.0 |
| 16k | 11314 | 22627 | -6.6 | -8.5 |

## Mass law R₀ (normal incidence)

> R₀ = 20 log(ωm/2ρc) = 20 log(f·m) − 42.4 dB. Field incidence: subtract 5 dB. Valid below f_c.

| m (kg/m²) | 125 | 250 | 500 | 1k | 2k | 4k |
|---|---:|---:|---:|---:|---:|---:|
| 5 | 13.6 | 19.6 | 25.6 | 31.6 | 37.7 | 43.7 |
| 10 | 19.6 | 25.6 | 31.6 | 37.7 | 43.7 | 49.7 |
| 20 | 25.6 | 31.6 | 37.7 | 43.7 | 49.7 | 55.7 |
| 50 | 33.6 | 39.6 | 45.6 | 51.6 | 57.7 | 63.7 |
| 100 | 39.6 | 45.6 | 51.6 | 57.7 | 63.7 | 69.7 |
| 200 | 45.6 | 51.6 | 57.7 | 63.7 | 69.7 | 75.7 |
| 400 | 51.6 | 57.7 | 63.7 | 69.7 | 75.7 | 81.7 |

## Materials: wave speed, mass and critical frequency

> From course text Table 6.3.1. f_c·h = (c²/2π)√(12ρ_M(1−ν²)/E), so f_c = (this)/h. * ν = 0.3 assumed (not in the table); concrete 0.2 as in the exams.

| material | ρ_M (kg/m³) | c_L plate (m/s) | m per mm (kg/m²) | f_c·h (Hz·m) | f_c at 10 mm | f_c at 100 mm |
|---|---:|---:|---:|---:|---:|---:|
| Steel | 7800 | 5275 | 7.80 | 12.3 | 1230 | 123 |
| Aluminium | 2700 | 5432 | 2.70 | 11.9 | 1194 | 119 |
| Glass | 2400 | 5151 | 2.40 | 12.6 | 1259 | 126 |
| Concrete, dense * | 2300 | 3432 | 2.30 | 18.9 | 1890 | 189 |
| Concrete, light * | 1300 | 1792 | 1.30 | 36.2 | 3619 | 362 |
| Brick * | 2000 | 2965 | 2.00 | 21.9 | 2188 | 219 |
| Plaster (gypsum) * | 1200 | 2532 | 1.20 | 25.6 | 2562 | 256 |
| Plywood * | 600 | 3145 | 0.60 | 20.6 | 2063 | 206 |
| Chipboard * | 650 | 2789 | 0.65 | 23.3 | 2326 | 233 |
| Perspex | 1200 | 2357 | 1.20 | 27.5 | 2752 | 275 |

## Typical absorption coefficients α

> Course text Table 3.4.1 (diffuse field, octave bands).

| material | 125 | 250 | 500 | 1k | 2k | 4k |
|---|---:|---:|---:|---:|---:|---:|
| Brick, bare concrete | 0.01 | 0.02 | 0.02 | 0.02 | 0.03 | 0.04 |
| Parquet on studs | 0.16 | 0.14 | 0.11 | 0.08 | 0.08 | 0.07 |
| Needle-punch carpet | 0.03 | 0.04 | 0.06 | 0.10 | 0.20 | 0.35 |
| Window glass | 0.35 | 0.25 | 0.18 | 0.12 | 0.07 | 0.04 |
| Curtain, half area, 100 mm gap | 0.10 | 0.25 | 0.55 | 0.65 | 0.70 | 0.70 |

## Absorption area of persons (m² each)

> Course text Table 3.4.2. Week 7 uses 0.42 m² per seated student.

| person | 125 | 250 | 500 | 1k | 2k | 4k |
|---|---:|---:|---:|---:|---:|---:|
| Standing, normal clothing | 0.12 | 0.24 | 0.59 | 0.98 | 1.13 | 1.12 |
| Standing, overcoat | 0.17 | 0.41 | 0.91 | 1.30 | 1.43 | 1.47 |
| Seated musician + instrument | 0.60 | 0.95 | 1.06 | 1.08 | 1.08 | 1.08 |

## Air attenuation m (1/m) at 20 °C

> Course text Table 3.4.3. Air absorption area = 4mV.

| RH (%) | 1k | 2k | 4k | 8k |
|---|---:|---:|---:|---:|
| 40 | 0.0011 | 0.0026 | 0.0072 | 0.0237 |
| 50 | 0.0010 | 0.0024 | 0.0061 | 0.0192 |
| 60 | 0.0009 | 0.0023 | 0.0056 | 0.0162 |
| 70 | 0.0009 | 0.0021 | 0.0053 | 0.0143 |
| 80 | 0.0008 | 0.0020 | 0.0051 | 0.0133 |

## Absorber rules of thumb

> Porous layer works from c/4D up; membrane f_r ≈ 60/√(mL).

| porous D (mm) | f = c/4D (Hz) | membrane m·L (kg/m) | f_r (Hz) |
|---|---:|---:|---:|
| 25 | 3430 | 0.05 | 267 |
| 50 | 1715 | 0.1 | 189 |
| 100 | 858 | 0.2 | 134 |
| 200 | 429 | 0.5 | 85 |
| 300 | 286 | 1 | 60 |

## Which ρ and c each sheet and exam used

> The exam papers print ρ = 1.2, c = 343: use those. The weekly solutions vary; this explains last-digit differences.

| source | ρ (kg/m³) | c (m/s) | ρc (Pa·s/m) | remark |
|---|---:|---:|---:|---:|
| Exams 2022, 2023, 2024 (paper) | 1.2 | 343 | 411.6 | 2023 P3 official numbers fit ρ ≈ 1.18; 2023 P1.2 sits on a resonance (c = 344 changes it 19 dB) |
| Week 1–2 (plane waves) | 1.204 | 343 | 413 | air at 20 °C, 101.3 kPa, γ = 1.401 |
| Week 3 (levels) | — | — | — | no constants needed |
| Week 4 (impedance, power) | 1.2 | 343 | 413 (rounded) | ρc = 413 in the plane-wave problems |
| Week 5 (radiation) | 1.2 | 344 | 412.8 | official solutions use 344 |
| Week 6 (rooms) | 1.2 | 343 | 411.6 | Solution 6 prints 34.4 Hz for (1,0,0): a 344 slip |
| Week 7 (absorbers) | 1.2 | 344 | 412.8 | slide 36 uses ρc = 414 |
| Week 8 (loudspeakers) | 1.2 | 343 | 411.6 | P1 uses 344 in L_I only |
| Week 9–10 (hearing) | — | 343 / 340 | — | ear canal uses 340 |
| Week 11 (vibration) | — | — | — | g = 9.81 (P2) and 9.82 (P4) |
| Week 12 (insulation) | 1.2 | 343 | 411.6 | sheet uses 0.16V/T or 55.3V/cT |

## Reference values and handy numbers

| quantity | value |
|---|---:|
| p₀ (air), p₀ (water) | 20 µPa, 1 µPa |
| 1 Pa rms | 94.0 dB |
| I₀, W₀ | 10⁻¹² W/m², 10⁻¹² W |
| u₀ (velocity level) | 1 nm/s (some texts 50 nm/s) |
| ρc air (1.2 × 343) | 411.6 Pa·s/m |
| ρc² air | 1.41·10⁵ Pa |
| ρc water | 1.48·10⁶ Pa·s/m |
| Sabine 55.3/c | 0.161 (c = 343), 0.161 (344) |
| c(T) | 20.05 √(T in K); 331.3 m/s at 0 °C |
| ERB at 1 kHz | 132.6 Hz |
| Greenwood base / apex | 20.5 kHz / 24 Hz (34 mm) |
| g | 9.81 m/s² |
