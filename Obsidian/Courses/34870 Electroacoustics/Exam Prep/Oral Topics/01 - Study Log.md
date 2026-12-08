---
course: "34870"
type: exam-prep
topic: 1
date: 2026-12-08
tags: [Electroacoustics, exam, oral, study-log]
---
# Topic 1 study log: analogies (finished 8-Dec-2026)

Worked through 7–8 Dec with Claude, hints-first, on paper. Topic page: [[01 - Analogies - impedance and mobility]]. Illustrated explainer: `5. Semester/Electroacoustics/Exam/explainers/topic01-analogies.html` (artifact https://claude.ai/artifact/6uQzyfPPpeqiZ2D3VpzrSR).

> [!success] Status: done
> I can go sketch → mobility circuit → impedance circuit, and explain the three regions and resonance. Still to do once: the 5-minute talk out loud, timed.

## 1. Why the analogy works
Kirchhoff on a series RLC and Newton on a mass-spring-damper are **the same equation**:

- v = L·di/dt + R·i + (1/C)∫i dt
- f = M·du/dt + R_M·u + (1/C_M)∫u dt

So the circuit tools can be borrowed. Two ways to match the letters:

| | Impedance analogy (IA) | Mobility analogy (MA) |
|---|---|---|
| force f ↔ | voltage | current |
| velocity u ↔ | current | voltage |
| mass M ↔ | inductor L | capacitor C **to ground** |
| compliance C_M = 1/k ↔ | capacitor C | inductor L |
| damper R_M ↔ | resistor R | resistor 1/R |
| force source ↔ | voltage source | current source |

Why MA is "natural": velocity is measured between two points (across, like voltage); force passes unchanged through a chain (through, like current). The mass's capacitor goes to ground because Newton's law needs the inertial frame as reference.

## 2. My method: copy the picture (mobility analogy)
The abstract "shared force / shared velocity" rules did not click. This did:

1. A **dot** on every moving point. The wall (anything still) = **ground**.
2. **Spring** between two dots → **L** between the same dots.
3. **Damper** between two dots → **R** between the same dots.
4. **Mass** on a dot → **C** from that dot to ground.
5. **Force** on a dot → **current source into that dot**. First ask: *what does the force touch?*

Then the **impedance analogy = flip the mobility circuit**: series ↔ parallel, L ↔ C, current source ↔ voltage source.

```mermaid
flowchart LR
  S[Sketch] -->|copy the picture| MA[Mobility circuit]
  MA -->|flip: series↔parallel, L↔C, I-source↔V-source| IA[Impedance circuit]
```

The rule behind it, for checking: elements that share **velocity** → series in IA, parallel in MA; elements that share **force** → parallel in IA, series in MA.

## 3. Exercises done

### a) Two springs end to end
Same force through both, stretches add → velocities add. IA: **parallel**, so C₁ + C₂ (softer spring ✓). MA: series, looks like the sketch. ✅ Got "parallel" right, needed the why.

### b) Mass + spring + damper against a wall
All three have one end on the wall (velocity 0) and one on the mass (u) → share velocity. IA: **series** L–R–C with a voltage source. MA: **parallel**, every branch to ground. ✅

### c) Two masses with a spring between (Lab A dual diaphragm)
Push M₁; spring + M₂ share the force; the spring stretches at u₁ − u₂.
IA: **L₁ in series with (C ∥ L₂)**. At ω = 1/√(M₂C) the parallel C–L₂ blocks → u₁ = 0: M₁ stands still while M₂ swings = **anti-resonance** (Lab A: coil still at 1.29 kHz, outer cone in anti-phase).

### d) Wall – spring 1 – spring 2 – mass ← f (done on paper)
Mobility: current source ∥ C (mass) on the mass dot, then L₂ along the top, then L₁ to ground.
Impedance: voltage source – L (mass) in series with **(C₂ ∥ C₁)**.
Resonance (both): **ω₀ = 1/√(M·(C₁+C₂))**.

Regions read from the mobility circuit:
- **Low f:** inductors ≈ short → mass dot pulled to ground → u → 0, springs hold it (stiffness-controlled).
- **High f:** capacitor ≈ short → u → 0, the mass is too slow to follow, inertia (mass-controlled).
- **In between:** C and L cancel, parallel L–C blocks, u becomes large (only damping limits it) → Z_M = f/u **minimum** = resonance.

## 4. What I got wrong (and the fix)

| # | Mistake | Fix |
|---|---|---|
| 1 | Two masses + spring in IA: said "L₁ ∥ L₂, R_M and C_M in series" (and added a damper that isn't there) | Spring and M₂ share force → C ∥ L₂; M₁ carries all of u₁ into that pair → series. **L₁ + (C ∥ L₂)**. Only draw the elements in the sketch. |
| 2 | Said "velocity is the current" in the mobility analogy | In MA **velocity = voltage**, force = current. In IA it is the other way round. Decide from the physical system, not from a circuit already drawn. |
| 3 | Spring–spring–mass, first mobility drawing: right shape and the mass (C) and spring 1 (L) right, but **spring 2 drawn as a capacitor** | Spring → **L**, mass → **C** in MA. Count: 2 springs + 1 mass → 2 L + 1 C. |
| 4 | Second mobility drawing: **source on the wrong dot** (next to spring 1's L, i.e. pushing the joint between the springs) | The source sits on the dot the force touches: **the mass's dot, beside the capacitor**. |
| 5 | Impedance flip: put **C₂ and C₁ in series** | Series in MA → **parallel** in IA. Physics check: series capacitors = smaller C = stiffer, but two springs end to end are softer. |
| 6 | Resonance: knew "something about resonance", not what happens | Velocity → very large, **Z_M minimum**. Trap: the mobility circuit's own impedance (u/f) is **maximum** there. Mobility max = mechanical impedance min. Always say which quantity. |

Got right first time: mass → L (IA) and → C to ground (MA); spring + mass share force; spring's velocity ≠ M₁'s; the overall shape of the spring–spring–mass circuit; low-frequency limit (springs hold it); high-frequency limit (all current through the capacitor).

## 5. Bonus: Louis's question (why only one boundary flips)
The flip comes from the **coupling law**, not the analogy each domain uses.
- **Voice coil:** f = Bl·i, e = Bl·u → through ↔ across → **gyrator**, Z_E = (Bl)²/Z_M; a mass shows up as a capacitor on the electrical side.
- **Diaphragm:** f = S·p, U = S·u → across→across, through→through → **transformer** (scales by S², no inversion).
- You can move the flip but not remove it: mechanical in MA makes the voice coil a transformer and the diaphragm the gyrator. A condenser mic (force ↔ voltage) is a transformer in IA.

## 6. Oral checklist for topic 1
- [ ] Opening line (from the topic page)
- [ ] Sketch → MA by copying → IA by flipping, at the board
- [ ] Three regions + phase (−90° → 0° → +90°), ω₀ = 1/√(MC), Q = ω₀M/R, bandwidth f₀/Q
- [ ] Resonance = Z_M **minimum** (not "velocity peak"); anti-resonance = maximum (Lab A 51.2 Hz / 1.29 kHz / 1.79 kHz)
- [ ] Limits: l < λ/10, linear, lumped losses
- [ ] Magnitude **and** phase; units with powers of ten; no H/F on mechanical elements
- [ ] 5-minute talk out loud, timed
