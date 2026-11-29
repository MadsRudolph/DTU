---
course: "34840"
course-name: "Fundamentals of Acoustics and Noise Control"
type: exam-prep
date: 2026-11-29
tags: [Acoustics, exam-prep, coverage, audit, toolkit, formula-sheets]
---
# Coverage Audit — 34840 exam tools

> [!abstract] What this is
> Every lecture topic (L1–L12) and every question type from the 2022–2024 exams, checked against the three exam tools: the **formula sheets** (`5. Semester/Acoustics and Noise Control/Exam/formulas/acoustics-formulas.html`), the **MATLAB toolkit** (`Exam/toolkit/`, templates T01–T15 at the start of the audit) and the **cheat sheet** ([[Cheat Sheet - 34840]]). Audit done 29-Nov-2026. The gaps found are listed in §3, and §4 says how each one was closed the same day.

**Legend:** ✔ covered and checked against an official answer · ◐ covered, but only partly or without a numeric check · ✘ missing. "App" = formula sheets, "Tk" = toolkit, "CS" = cheat sheet.

---

## 1. Old-exam question types (2022–2024)

The 45 MC questions and 8 part 1 problems fall into these types. Before the audit, every one of them already had a toolkit block that reproduces the official answer (`run_all_checks`, 116/116).

| Question type | Exams | App | Tk | CS |
|---|---|---|---|---|
| Plane wave on an absorber, $\lvert p\rvert$ at a distance | 2024 P1.1 | ✔ plane | ✔ T01 | ✔ |
| Tube driven by a vibrating end, absorber or water end | 2023 P1 | ◐ (no driven-end formula) | ✔ T02 | ✔ |
| Tones into octave bands, coherent at equal frequencies | 2022 P2, 2023 P2 | ◐ band table only | ✔ T04 | ✔ |
| A-weighted level of tones | 2024 P1.2 | ✔ bands | ✔ T04 | ✔ |
| Monopole $p$, $u$, near field, phase | 2024 P2.1, 2024 MC1, 2023 MC2 | ✔ sources | ✔ T06 | ✔ |
| Two sources, antiphase, line between them, intensity | 2024 P2.2, 2022 P3 | ◐ (levels only) | ✔ T07 | ✔ |
| Monopole near a rigid wall (image) | 2023 P3 | ✔ interference | ✔ T07 | ✔ |
| Loudspeaker in a baffle, $Q$, $p$, $W$ | 2022 P1 | ◐ (mass-controlled only) | ✔ T08 | ✔ |
| Adding levels, beats, $L_{eq}$ | 2022 MC2–3, 2023 MC1, 2024 MC2 | ✔ levels widget | ✔ T03 | ✔ |
| Impedance for zero reflection / smallest α | 2022 MC1, MC6, 2024 MC3 | ✔ plane | ✔ T01, T11 | ✔ |
| Room mode in a band, dimension from modes | 2022 MC4, 2023 MC3, 2024 MC5 | ✔ modes widget | ✔ T09 | ✔ |
| Sabine with one known surface, $L_p$ from $L_W$ | 2022 MC5, 2023 MC5, MC7, 2024 MC4 | ✔ reverb | ✔ T10 | ✔ |
| ISO 354 α | 2022 MC7 | ✔ reverb | ✔ T10 | ✔ |
| Membrane / Helmholtz | 2023 MC6, 2024 MC6–7 | ✔ absorbers | ✔ T11 | ✔ |
| Window / door in a wall, $L_2$ next door | 2022 MC8, 2023 MC8 | ✔ insulation + composite widget | ✔ T15 | ✔ |
| $f_c$ thickness / stacking, double wall | 2022 MC9, 2024 MC8, MC11 | ◐ (no $f_d$, no double-wall gain) | ✔ T15 | ✔ |
| Field vs normal incidence | 2023 MC10 | ✔ | ✔ T15 | ✔ |
| Static deflection → $f_0$, isolation from $\sqrt2f_0$ | 2022 MC11, 2023 MC9, 2024 MC10 | ✔ vibration | ✔ T14 | ✔ |
| Stiffness/mass control, accelerometer, blocked force | 2022 MC10, 2023 MC11, 2024 MC9 | ✘ blocked force | ✔ T14 | ✔ |
| Hearing facts (cochlea, OHC/IHC, masking, recruitment) | 4 MC per year | — (facts) | ◐ T12 G (one paragraph) | ✔ |
| Two tones in one filter? | 2022 MC14, 2023 MC14 | ✔ hearing | ✔ T12 | ✔ |

**Verdict:** the old exams themselves are fully covered. The gaps are in material the exams have not asked *yet* but that the lectures and weekly sheets treat as calculable, mostly lectures 9–12.

---

## 2. Lecture by lecture

### L1–L2 Plane waves, reflection, spherical waves, tubes
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| λ, k, ω; $u=p/\rho c$; displacement $\xi=u/\omega$ | ◐ (no displacement) | ◐ (no Week 1 check) | ✔ | Week 1 P1 (0.385 µm) has no check |
| Coherent sum of two equal tones with a phase lag | ✔ interference | ✔ T03 C | ✔ | |
| Adiabatic cavity $p=\gamma p_0\Delta V/V$ | ✘ | ✘ | ✔ | Week 1 P3 (2.84 Pa) |
| $c(T)=20.05\sqrt{T}$, pipe retuning | ✘ | ✘ | ✔ | Week 1 P4, Week 2 P2 (helium) |
| $R$, α, SWR, two media, tubes | ✔ | ✔ T01, T02 | ✔ | |

### L3 Decibels, bands, weighting
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| $L_p$, adding, background, $L_{eq}$, $L_{AE}$ | ✔ (widget) | ✔ T03 | ✔ | no $L_{eq}$ *formula row* (only the widget) |
| 1/n-octave edges and bandwidth | ✔ bands | ◐ | ✔ | Week 3 P4 (1/12 octave, 57.8 Hz) unchecked |
| A/C weighting | ✔ | ✔ T04 | ◐ C only at octaves | |

### L4 Impedance, intensity, power
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| Acoustic/mechanical/specific impedance, cavity compliance | ✘ | ◐ T08 (Week 4 P5) | ✔ | |
| Plane-wave intensity, power, SWR, absorbed power | ✔ | ✔ T05 | ✔ | |
| Week 4 exam problem A (tube, 10 % absorption), MC2 | — | ✘ | — | |

### L5 Radiation
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| Monopole, near field, power, wall, dipole | ✔ | ✔ T06, T07 | ✔ | |
| Pulsating sphere $Q=4\pi a^2U$ | ✘ | ✔ T06 F | ✔ | |
| Baffled piston directivity (−3 dB, null) | ◐ null only | ✔ T08 | ✔ | |
| Week 5 P2/P4/P5 and the sirens problem | — | ◐ (P1, P3 only) | — | |

### L6–L7 Rooms and absorbers
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| Modes, mode count, Schroeder | ✔ | ✔ T09 | ✔ | |
| Sabine, Eyring, direct + reverberant, $r_c$, ISO 354 | ✔ | ✔ T10 | ✔ | |
| Air absorption $4mV$, $L_W$ from a reverb room (−14 dB), decay rate $60/T$ | ✘ | ✔ T10 G–H | ✔ | |
| Membrane, Helmholtz, perforated, λ/4, α from $Z$ | ✔ | ✔ T11 | ✔ | random-incidence α is in T11 only |
| Reflected level $L_{inc}+10\log(1-\alpha)$ | ✘ | ✔ T11 G | ✔ | |
| Typical α per material (Table 3.4.1), persons, air $m$ | ✘ | ✘ | ✘ | needed as a quick table |

### L8 Loudspeakers
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| $Z_M$, $Q$ from the voltage, $p$, $W$, excursion, $Z_e$ | ◐ (no full $Q$ from $e$, no $Z_M$) | ✔ T08 | ✔ | 2022 P1 needs the full chain |
| Closed box, headphone cavity | ✔ | ✔ T08 | ✔ | |

### L9 Hearing: selectivity and masking — **gaps**
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| ERB, Bark, masked threshold, combination tones, sone | ✔ | ✔ T12 | ✔ | |
| **roex filter, $p=4f_c/\mathrm{ERB}$, roex attenuation at an offset** | ✘ | ✘ | ◐ (one line) | L9 §5.2 |
| **ERB number (Cam) $21.4\log_{10}(4.37F+1)$, 0.89 mm per ERB** | ✘ | ✘ | ✘ | L9 §6 |
| Loudness summation (Week 9 P2) | ✘ | ◐ T12 F comment | ✔ | |
| Masking in time (200 ms / 20 ms), temporal integration 100 ms | — | ◐ | ✔ | facts |

### L10 Physiological acoustics
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| Greenwood, OAE latency, ABR averaging | ✔ | ✔ T13 | ✔ | |
| **Middle-ear gain (area × lever), air→fluid τ, ear-canal resonance** | ✘ | ✔ T13 D | ✔ | not in the app |
| **Greenwood with $x$ in metres vs mm**, inverse $x(F)$ | ✔ (mm) | ✔ | ✔ | the app's mm and the sheet's metres: note it |

### L11 Structure-borne sound and vibration isolation — **biggest gap**
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| $f_0$, static deflection, $T$, forced response | ✔ | ✔ T14 | ✔ | |
| **Springs in series/parallel, mass between two springs (Week 11 P1)** | ✘ | ◐ comment only | ✔ | no numeric check |
| **Payload on an exciter (Week 11 P2: 53.05 Hz, 0.981 mm, 15.24 Hz)** | ✘ | ✘ | — | |
| **Damping: $\zeta=r/2\sqrt{ms}$, $\eta=2\zeta$, $T$ at resonance $\approx1/2\zeta$** | ◐ ($T$ with ζ) | ◐ | ✔ | |
| **Isolator design: $f_0$ and $\xi_0$ needed for a target isolation** | ✘ | ✘ | — | the "inverse" exam question |
| **Waves in solids: $c_L$ (rod/plate), $c_S$, $c_B$, $\lambda_B$, $f_c$ from $c_L$** | ✘ | ✘ (only $f_c$ rule in T15) | ◐ | L11 §6, Table 6.3.1 |
| **Input mobilities (rod, beam, plate), $Y_\infty=1/8\sqrt{B'm''}$** | ✘ | ◐ T14 E (mass source, rigid floor) | ✔ | |
| **Isolator on a mobile floor, $E_{\rm iso}=\lvert1+Y_I/(Y_S+Y_R)\rvert^2$** | ✘ | ◐ | ✔ | L11 §10 example 52.1/51.9 dB |
| Base excitation (Week 11 P4) | ✘ | ✔ T14 D | ✔ | |

### L12 Sound insulation — **gaps**
| Topic | App | Tk | CS | Note |
|---|---|---|---|---|
| Mass law, field, $f_c$, above $f_c$, two rooms, composite | ✔ | ✔ T15 | ✔ | |
| **Random incidence $R_0-10\log(0.23R_0)$** | ✘ | ✔ T15 A | ✔ | |
| **Double wall $f_d$, the three ranges, $R_1+R_2+6$** | ◐ ($f_0$ only) | ✔ T15 F | ✔ | |
| **Flanking $R'$, impact $L_n$, enclosure $\Delta L=R+10\log\alpha$** | ✘ | ✔ T15 G | ✔ | |
| **Factory → outside $L_2=L_1-R-10\log(8\pi r^2/S)$ (sheet P2: 21 dB)** | ✘ | ✘ | ✔ | the sheet's part 1-style problem |
| **Band-by-band $L_2$ → dB(A) through a wall (sheet P1: 33.7 dB(A))** | ✘ | ✘ | — | |
| **$R_w$ by ISO 717 (shift the curve, ≤ 32 dB)** | ✘ | ✘ | ✔ (rule only) | Week 12 E12: 48 dB |
| **Thick-wall upper limit $20\log(\rho_Mc_L/2\rho c)$** | ✘ | ✘ | ✔ | Week 12 E10 |
| Coincidence angle $f_c/\sin^2\theta$ | ✘ | ◐ comment | ✔ | |

---

## 3. Gap list (what phase 1 builds)

Ranked by exam value: lectures 9–12 first (they give 8 of 15 MC every year), then the part 1-style chains from the weekly sheets.

1. **Vibration design and springs (L11):** spring arrangements, payload, damping ratio, isolator design for a target, damped resonance. → toolkit **T16**, app topic "Vibration isolation" extended.
2. **Waves in solids and mobilities (L11):** $c_L$, $c_S$, $c_B$, $\lambda_B$, $f_c$ from $c_L$, input mobility table, $E_{\rm iso}$ on a mobile floor. → toolkit **T17**, new app topic "Structure-borne sound".
3. **Insulation chains (L12):** sheet P1 (bands → dB(A)), sheet P2 (factory → outside, background, ceiling absorption), $R_w$, thick-wall limit, enclosure, flanking, random incidence, double-wall ranges. → toolkit **T18**, app topic "Sound insulation" extended.
4. **Hearing extras (L9–L10):** roex filter and attenuation, ERB number, loudness summation, middle-ear gain, ear canal. → toolkit **T19**, app topic "Hearing" extended.
5. **Basics without a check (L1–L5):** displacement, cavity compression, $c(T)$, helium, 1/12 octave, Week 4 exam problem A, Week 5 sirens/P2/P4/P5. → toolkit **T20**, app topic "Levels and waves" extended.
6. **Reference data with no home:** dB addition/subtraction, A/C per third octave, band edges, mass law / $f_c$ per material, typical α, persons, air absorption, the ρ/c each week uses. → **Quick tables** (deliverable 4), in the app and as a printable PDF.

---

## 4. Status after phase 1 (29-Nov-2026)

| Gap | Closed by | Check |
|---|---|---|
| 1 Vibration design | toolkit `T16_vibration_springs_design` (spring arrangements, payload, damping/Q/$T_{res}$, **mount for X dB at f**, damped forced response); app *Vibration isolation* +6 rows (parallel, series, ζ, η, $T_{res}$, target isolation) | Week 11 P1 ratio 2, P2 53.05 Hz / 0.981 mm / 15.24 Hz, P4 7.54 Hz / 3365 N/m / 4.4 mm (official) |
| 2 Solids and mobilities | toolkit `T17_solids_waves_mobility`; new app topic **Structure-borne sound** (11 rows: $c_L$ rod/plate, $c_S$, $B'$, $m''$, $c_B$, $\lambda_B$, $f_c$ exact + rule, $Y_\infty$, $Y_{edge}$) | Table 6.3.1 steel 5060/5270/3160 m/s; L11 example $Y_\infty=2.8	imes10^{-6}$, $E_{iso}$ 52.1 / 51.9 dB |
| 3 Insulation chains | toolkit `T18_insulation_chains_rating`; app *Sound insulation* +12 rows (random incidence, leaf field mass law, $f_d$, $R$ mid/high range, inside → outside, $L_n$, enclosure, thick-wall limit, coincidence angle) | Sheet 11 P1 33.7 dB(A), P2 21 dB (official); slide 26 limits 68/80/94; $R_w$ 48 dB (own) |
| 4 Hearing extras | toolkit `T19_hearing_roex_erbnumber`; app *Hearing* +6 rows (roex $p$, offset $g$, roex gain, ERB number, middle-ear gain, ear-canal resonance) | roex $p$ 30.2, 3 dB width 0.84 ERB, 41.6 ERBs to 20 kHz, Week 9 P2 (official) |
| 5 Basics | toolkit `T20_basics_sheet_problems`; app rows: displacement, $L_{eq}$ on/off (levels); $R_{12}$, $T_p$, $c(T)$, cavity (plane); pulsating sphere (sources); air absorption, decay rate, $L_W$ from a reverberation room (reverb); reflected level (absorbers); $\omega$, $\lvert Z_Mvert$, $Q$ from the voltage, $p$ from $Q$, radiated power, −3 dB angle (loudspeakers) | 19 official sheet answers, Weeks 1–5 |
| 6 Quick tables | app page **Quick tables** (14 tables, Print button) + [[Quick Tables - 34840]] + [[Quick Tables - 34840.pdf\|PDF]], one data source `formulas/src/tables.js` | A/C table within 0.16 dB of IEC 61672; band edges and dB steps checked in `node test.js` |

**Gates after phase 1:** `run_all_checks` **174 of 174** (20 templates), `node test.js` **1083 passed, 0 failed**, MATLAB line check **462 of 462**.

**Still not covered (on purpose):** Eyring with air absorption combined, the general forced/resonant single-wall curve over frequency (only point values), flanking with 12 paths as a calculator (T15 G does the sum), the 1-D cochlea model, and anything computed from Fig. charts (e.g. the 31 dB chart reading of the composite-wall graph). None of these has appeared in an exam.
