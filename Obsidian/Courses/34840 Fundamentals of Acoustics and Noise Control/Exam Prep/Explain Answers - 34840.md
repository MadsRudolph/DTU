# Explain answers (34840): copy-paste bank

Part 1 always has one or two "describe" or "explain in words" questions next to the calculations. These are short
answers in the course's terms, built from the 2022–24 papers and the worked solutions
([[Old Exams 2022-2024 - Worked]]). Copy one, then change it to fit the question's numbers. Keep the **bold** keywords:
they are what the marker looks for. The practice live scripts (`Exam/matlab/Practice/Exam_20xx_v2.mlx`) point to these
codes.

| Code | Question type | Asked in |
|---|---|---|
| [[#E1 Complete cancellation between two sources\|E1]] | When can two sources cancel completely? | 2022 Q3.1 |
| [[#E2 Plane progressive wave in a tube\|E2]] | Sound field in a tube with an absorbing end | 2023 Q1.1 |
| [[#E3 Standing wave in a tube with a hard end\|E3]] | Sound field when the end reflects (water, rigid) | 2023 Q1.2 |
| [[#E4 Coherent or incoherent adding in a band\|E4]] | What changes when a tone shifts a little (string out of tune) | 2023 Q2.2 |
| [[#E5 Monopole near field and far field\|E5]] | Pressure and velocity close to a small source | 2024 P2 (context) |
| [[#E6 Source near a reflecting wall\|E6]] | Why the power changes with frequency near a wall | 2023 P3 (context) |
| [[#E7 Result very sensitive to the constants\|E7]] | One line to add when an answer sits on a resonance | 2023 Q1.2 |
| [[#E8 Which assumption I used\|E8]] | One line when the paper is ambiguous | 2022 P1, 2023 P3.2 |

## E1 Complete cancellation between two sources

- At the point, the two pressures must have **equal amplitude** and be **exactly 180° out of phase** (complex sum = 0).
- With in-phase sources, all the phase comes from the **path difference**: Δx = (2n + 1)·λ/2, so the cancelling
  frequencies are the **odd multiples** of the lowest one.
- With 1/r spreading, equal amplitudes away from the midpoint need **unequal source strengths**: the point lies closer
  to the weaker source.
- Off the line, or with unequal amplitudes, there is only a minimum, not complete cancellation.

## E2 Plane progressive wave in a tube

- A wall vibrating **uniformly** across a tube (tunnel) whose width is small against the wavelength sends a **plane wave**.
- The far end absorbs everything (α = 1, so **R = 0**): there is **no reflected wave**, only a **progressive wave**.
- The **amplitude is the same everywhere** along the tube (no spreading, no losses), p and u are **in phase**,
  p = ρc·u (the air moves with the wall), and the intensity is I = p_rms²/(ρc), carried away from the wall.
- So the level is the same at 8 m as anywhere else in the tube.

## E3 Standing wave in a tube with a hard end

- Water (Z ≈ 1.48·10⁶ Pa·s/m) is **much harder than air** (ρc ≈ 412): R = (Z − ρc)/(Z + ρc) ≈ **+1**, so almost
  everything reflects **in phase**.
- Incident and reflected waves form a **standing wave**: **pressure maximum at the hard surface**, pressure **nodes
  every λ/2**, with velocity maxima where the pressure has nodes.
- p and u are **90° out of phase**: almost **no net intensity** flows; the energy sloshes back and forth.
- The level now **depends strongly on the position** (and on how close the tube length is to a resonance), not the same
  everywhere as in E2.

## E4 Coherent or incoherent adding in a band

- Components at **different frequencies** add as **squared rms pressures** (energy): their phases do not matter.
- Components at **exactly the same frequency** add as **complex amplitudes first** (with their phase), then square.
  In phase: amplitudes add (+6 dB for two equal); 90°: |0.01 + j0.01|.
- When one tone shifts slightly (string 1 % out of tune), check whether anything **leaves its band** (here: no). The two
  components that used to share a frequency now add **incoherently**, so that band's level changes (here −3 dB);
  every other band stays the same.

## E5 Monopole near field and far field

- A small pulsating source radiates a spherical wave: p ∝ 1/r and, far away, p = ρc·u.
- Close to the source (**kr < 1**, the **near field**) the particle velocity is **larger** than p/ρc and **out of
  phase** with the pressure (phase arctan(1/kr)): u = p/(ρc)·√(1 + 1/(kr)²). The extra velocity is reactive and carries
  no net power.
- Far away (**kr ≫ 1**, the **far field**) p and u are **in phase** and I = p_rms²/(ρc).

## E6 Source near a reflecting wall

- A rigid wall acts as an **in-phase image source** at the same distance behind it.
- **Low frequencies** (2kh ≪ 1): source and image are close in wavelengths and add in phase, so the radiated power
  **doubles (+3 dB)**; the wall "loads" the source.
- **High frequencies** (2kh ≫ 1): the interference averages out over directions and the power is the **free-field
  value**; only the pressure pattern shows interference fringes.
- W = W_free·(1 + sin 2kh / 2kh).

## E7 Result very sensitive to the constants

- "The tube is very close to a resonance at this frequency (sin(kL) ≈ 0.04), and the model has no losses, so the level
  is extremely sensitive to c and L: with c = 344 m/s instead of 343 it would be about 19 dB lower. I used the given
  c = 343 m/s."

## E8 Which assumption I used

- "The paper says *total* damping, so I used R_t = 2.5 Ns/m as it stands (adding (Bl)²/R_e would lower Q_v by 2 %)."
- "Intensity taken as (|p₁|² − |p₂|²)/(2ρc) for the two counter-propagating waves, as in the course; this neglects
  the near-field cross terms (kr is only 4–11 here)."
- Pattern: one sentence, what you assumed, and how much it changes the answer.
