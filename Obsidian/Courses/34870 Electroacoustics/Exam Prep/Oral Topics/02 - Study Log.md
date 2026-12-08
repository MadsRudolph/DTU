---
course: "34870"
type: exam-prep
topic: 2
date: 2026-12-08
tags: [Electroacoustics, exam, oral, study-log]
---
# Topic 2 study log: acoustic and mechanical elements (finished 8-Dec-2026)

Worked through 8 Dec with Claude, hints-first. Topic page: [[02 - Acoustic and mechanical elements]]. Illustrated explainer with a live Helmholtz bottle and a radiation-impedance slider: `5. Semester/Electroacoustics/Exam/explainers/topic02-elements.html` (artifact https://claude.ai/artifact/AYP8zhsXH33hxs5kPLHHb5). Builds on [[01 - Study Log]].

> [!success] Status: done
> I can explain tube = mass, box = spring, the Helmholtz bottle and its circuit, f₀ vs volume, the end correction and the radiation impedance at low and high ka. Still to do once: the 5-minute talk out loud, and derivations D3–D6 on paper.

## 1. The one rule
Air does two jobs, decided by the **boundary**, not the shape:

| Air that is… | acts as | formula | picture |
|---|---|---|---|
| **open**, can flow through (short tube, neck) | **mass** M_A | ρl/S | a plug of air moving as one lump, like a piston |
| **closed**, gets squeezed (cavity, box) | **spring** C_A | V/(ρc²) | bicycle pump with a finger over the hole |
| forced through felt, screen, narrow gaps | **resistance** R_A | — | friction in boundary layers → heat |

Mechanical counterparts: rigid body M_M = ρV, elastic rod C_M = L/(ES), viscous gap R_M = μA/g.

## 2. Copy-the-picture works directly in acoustics
Acoustics uses the impedance analogy (p = voltage, U = current), and pressure is measured against the outside air, so:
1. A dot for every air region with its own pressure; **outside air = ground**.
2. Tube between regions → **L** between the dots.
3. Cavity → **C** from its dot **to ground**.
4. Screen/felt → **R** between dots.

## 3. Helmholtz resonator (wine bottle)

```mermaid
flowchart LR
  P((p room)) --- MA[M_A neck plug] --- B((belly))
  B --- CA[C_A trapped air] --- G((ground = room pressure))
```

- Neck air = mass (moves as one plug); belly air = spring (squeezed when the plug moves in, pushes it back).
- f₀ = 1/(2π√(M_A C_A)) = (c/2π)·√(S/(V·l′)). 0.75 L wine bottle ≈ **110 Hz**.
- **Half the volume → note goes up** by √2 (≈ 155 Hz): smaller compliance = **stiffer** spring = faster oscillation.

## 4. End correction = radiation mass
The plug drags some air just outside each end along → effective length l′ = l + Δl → more mass → **lower** note.
- Δl ≈ **0.85a** flanged (end in a wall/baffle), ≈ **0.61a** unflanged (free pipe end). Bottle: l′ ≈ l + 1.46a.
- Derivation D6: low-ka radiation mass M_A1 = 8ρ/(3π²a) = ρΔl/S ⇒ Δl = 8a/(3π).

## 5. Radiation impedance of a baffled piston
Z = (ρc/S)·[R₁(2ka) + jX₁(2ka)]

| | low ka (small piston, low f) | high ka |
|---|---|---|
| what the air does | slips sideways round the edge; sloshes with the cone | cannot get away; pushed as a plane wave |
| X (mass) | ≈ 8ka/(3π), the end correction | → 0 |
| R (radiation) | ≈ (ka)²/2, tiny: little sound leaves | → 1, i.e. Z → ρc/S |

- **System D woofer**, a = 10.55 cm: M_A1 = 3.1 kg/m⁴ ⇒ **≈ 3.8 g of air per face**, so about 7.5 g on a 36.7 g cone in a baffle (question bank F4). The same trap as Lecture 7: a data sheet's M_MS includes this air (Problems 7 driver: M_MS 88.2 g, bare cone M_MD 74.6 g).
- Lumped network M_A1 ∥ [R_A2 + (R_A1 ∥ C_A1)] follows the exact curve within ~1 dB.

## 6. Our own result: Lab A silencer
C_A = 1.125, 7.200, 3.037 · 10⁻¹⁰ m⁵/N; M_A = 2.348 … 9.390 · 10³ kg/m⁴; peaks +38.6 / +40.9 / +41.1 dB at 47 / 176 / 191 Hz. The last pipe's effective length already includes the end correction.

## 7. What I got wrong or said loosely

| # | What I said | Better |
|---|---|---|
| 1 | "The mass is the **space** at the mouth" | The mass is the **air plug** in the neck, moving as one lump. It is the air's inertia, not the space. |
| 2 | "The spring gets smaller so the resonance **drops lower**" (while correctly saying the note goes up) | Smaller V → **smaller compliance = stiffer spring** → f₀ **rises**. Never say "smaller spring": it is ambiguous. |
| 3 | High ka: "R increases because it has to move the air" | Right idea; precise version: the air cannot slip away, so the piston launches a plane wave, R → ρc/S, X → 0. |

Got right first time: which bottle part is mass/spring and why; the Helmholtz circuit (L after the source, C to ground); note goes up with less air; end correction adds mass and lowers f₀; low ka = mostly mass, little sound.

## 8. Oral checklist for topic 2
- [ ] Opening line (topic page)
- [ ] Tube = mass, box = spring, decided by the boundary; formulas with units (kg/m⁴, m⁵/N)
- [ ] Derive M_A (D3) and C_A (D4) at the board
- [ ] Bottle → circuit → f₀ (D5); volume and neck effects
- [ ] End correction 0.85a / 0.61a and where it comes from (D6)
- [ ] R/X sketch vs ka; low = mass, high = ρc/S; woofer 3.8 g of air per face
- [ ] Lab A silencer numbers; lumped only while kl ≲ 0.3
- [ ] 5-minute talk out loud, timed
