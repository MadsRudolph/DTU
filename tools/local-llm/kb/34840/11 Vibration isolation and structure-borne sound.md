# Vibration isolation and structure-borne sound (34840 Lecture 11)

## Structure-borne sound: what it is and what you measure
type: concept
keywords: structure-borne sound, vibro-acoustics, vibration, displacement, velocity, acceleration, whole-body vibration, sources, impacts, tonal, roughness, six degrees of freedom
source: Lecture 11 §1–2

- Sound is often **made** by vibrating solids (instruments, pumps, walls) or **carried** through them and radiated elsewhere: vibro-acoustics.
- Low frequencies: the vibration itself is felt (whole-body vibration; equal-sensation curves are most sensitive at a few hertz). High frequencies: the vibration radiates audible sound.
- A point on a solid moves in 3 translations and 3 rotations (6 directions), unlike the scalar pressure in air.
- Sources: transient (impact, footfall, door slam, punch press), tonal (unbalanced rotating mass, motors, fans), surface roughness (wheel on rail, bow on string), distributed (turbulent boundary layer). Periodic impacts give a line spectrum, a single impact a broad one.
- Mirror images: in air you measure the force variable (pressure, a scalar, easy); in solids you measure the motion (displacement, velocity, acceleration; vectors, easy), while force and stress are hard to measure.
- Harmonic motion e^(jωt): v = jωξ, a = jωv = −ω²ξ. Typical ranges: displacement 10⁻¹¹–10⁻³ m, velocity 10⁻⁷–1 m/s, acceleration 10⁻³–10⁴ m/s².

## Piezoelectric accelerometer
type: concept
keywords: accelerometer, piezoelectric, charge, charge amplifier, seismic mass, acceleration measurement, mass loading, accelerometer output
source: Lecture 11 §2; old exam type (accelerometer output)

- A seismic mass sits on a piezoelectric element. Well below the accelerometer's own resonance the element feels F = m_seismic·a.
- The output is a **charge** proportional to the **acceleration**. It needs a **charge amplifier**, which turns it into a voltage (the voltage is what you see after the amplifier; "voltage" is the trap answer).
- Weights from a few grams to about 500 g. A heavy accelerometer on a light structure loads it (changes its motion): pick a light one.
- Velocity and displacement follow by integration: v = a/(jω), ξ = −a/ω².

## Mechanical elements: spring, damper, mass (mobility and impedance)
type: table
keywords: mechanical impedance, mobility, admittance, spring, damper, mass, Z = F/v, Y = v/F, lumped elements, impedance analogy, linear system
source: Lecture 11 §3

| Element | Force law | Mobility Y = v/F | Impedance Z = F/v |
|---|---|---|---|
| Spring s (N/m) | F = s(ξ₂ − ξ₁) | jω/s | s/(jω) |
| Damper r (kg/s = N·s/m) | F = r(v₂ − v₁) | 1/r | r |
| Mass m (kg) | F = m·a | 1/(jωm) | jωm |

- Mobility Y = v/F; impedance Z = F/v = 1/Y. "Soft" = high mobility.
- A massless spring transmits the **same force at both ends**.
- Linear system → superposition holds. Lumped models use these three elements; structures larger than about a wavelength need waves.
- Electrical impedance analogy (34870): mass ↔ inductor L = m, spring ↔ capacitor C = 1/s, damper ↔ resistor.

## Single-degree-of-freedom oscillator: equation of motion and parameters
type: formula
keywords: SDOF, single degree of freedom, mass-spring-damper, equation of motion, natural frequency, resonance frequency, omega0, damping ratio, zeta, critical damping, loss factor, eta, quality factor
source: Lecture 11 §4–5; toolkit T14, T16 block C

**Formula:** $m\ddot x+r\dot x+sx=F(t)$, $\omega_0=2\pi f_0=\sqrt{s/m}$, $\zeta=\dfrac{r}{2\sqrt{ms}}=\dfrac{r}{2m\omega_0}$, $r_c=2\sqrt{ms}$, $\eta=2\zeta$, $Q=1/(2\zeta)$
(plain: f0 = sqrt(s/m)/(2*pi); zeta = r/(2*sqrt(m*s)); eta = 2*zeta)

**Symbols:** m mass (kg); s stiffness (N/m); r viscous damping (N·s/m); ζ damping ratio (ζ = 1 critical); η loss factor; force on the floor F_f = s·x + r·ẋ.

**Rules of thumb:** structural damping: complex stiffness s(1 + jη); measured from the −3 dB bandwidth η = Δω₋₃dB/ω₀. A real block on springs has 6 resonances (3 translations + 3 rotations). A loudspeaker cone is an SDOF (cone = mass, suspensions in parallel = spring).

**Example:** m = 50 kg, s = 2·10⁵ N/m, r = 500 N·s/m: f₀ = (1/2π)√4000 = 10.07 Hz, ζ = 500/(2√10⁷) = 0.079, η = 0.158, Q = 6.3.

## Forced response of a mass-spring-damper and the three regions
type: formula
keywords: forced response, receptance, displacement amplitude, stiffness controlled, damping controlled, mass controlled, below resonance, above resonance, frequency response function, mobility, accelerance, phase
source: Lecture 11 §5; toolkit T14 block C

**Formula:** $\hat x=\dfrac{F}{s-\omega^2m+j\omega r}$, $\left|\dfrac{\hat x}{x_{\rm stat}}\right|=\dfrac{1}{\sqrt{(1-\Omega^2)^2+4\zeta^2\Omega^2}}$, $\Omega=\omega/\omega_0$, $x_{\rm stat}=F/s$
(plain: x = F/(s - w^2*m + 1j*w*r))

| Region | Displacement | Controlled by |
|---|---|---|
| Ω ≪ 1 (below resonance) | ≈ F/s | **stiffness** |
| Ω ≈ 1 | ≈ F/(ω₀r) | **damping** |
| Ω ≫ 1 (above resonance) | ≈ F/(ω²m) | **mass** |

- Undamped: x = x_stat/(1 − Ω²): infinite at Ω = 1, in phase below, 180° out of phase above. Phase −90° at ω₀.
- Displacement peaks at Ω = √(1 − 2ζ²), slightly below ω₀; velocity peaks exactly at ω₀. Peak height ≈ x_stat/(2ζ).
- FRFs: receptance (x/F), **mobility** (v/F = jωH), accelerance (a/F); inverses dynamic stiffness, **impedance**, apparent mass. SDOF mobility Y = jω/(m(ω₀² − ω²) + jωr).

**Traps:** below resonance = **stiffness controlled**, not mass controlled.

## How to solve: equivalent stiffness of spring arrangements
type: recipe
keywords: springs in parallel, springs in series, equivalent stiffness, mass between two springs, four springs, leaf springs, natural frequency of arrangement, combine springs
source: Week 11 P1–P2; toolkit T16 block A

**Recognise it by:** sketches of springs and masses, "n springs of stiffness s each support…", "which arrangement has the highest f₀?"

**Steps:**
1. **Parallel** (springs share the same deflection; side by side under one mass): s_eq = s₁ + s₂ + … (n equal springs: n·s).
2. **Series** (springs share the same force; stacked in a chain): 1/s_eq = 1/s₁ + 1/s₂ (two equal: s/2).
3. A **mass between a spring to the ceiling and a spring to the floor**: both push it back for the same displacement → **parallel**, 2s. (Looks like series: trap.)
4. Masses rigidly stacked add: m_eq = m₁ + m₂.
5. f₀ = (1/2π)√(s_eq/m_eq).

**Check:** two springs in parallel vs series differ by a factor 4 in stiffness = a factor 2 (one octave) in f₀.

**Example:** two springs of 1000 N/m, mass 1 kg: parallel f₀ = (1/2π)√2000 = 7.12 Hz; series f₀ = (1/2π)√500 = 3.56 Hz (one octave lower). Four springs of 2 kN/m under 5 kg: s_eq = 8000 N/m, f₀ = 6.37 Hz.

## Static deflection gives the natural frequency
type: formula
keywords: static deflection, natural frequency from deflection, sag, f0 = 0.5/sqrt(xi), mounts, isolators, spring stiffness from weight, s = mg/xi
source: Lecture 11 §7; toolkit T14 block A

**Use when:** a machine "sinks ξ₀ into its mounts" or "the isolators deflect ξ₀ under the static weight".

**Formula:** $s=\dfrac{mg}{\xi_0}$, $f_0=\dfrac{1}{2\pi}\sqrt{\dfrac{g}{\xi_0}}\approx\dfrac{0.5}{\sqrt{\xi_0}}$ ($\xi_0$ in m)
(plain: f0 = sqrt(9.81/xi0)/(2*pi) ≈ 0.5/sqrt(xi0))

**Symbols:** ξ₀ static deflection in **metres** under the full supported load; g = 9.81 m/s² (some official solutions use 9.82).

**Rules of thumb:** the mass cancels: only the deflection matters. 4 mm → 7.9 Hz, 10 mm → 5.0 Hz, 25 mm → 3.2 Hz. Common practice 4–10 mm (8–5 Hz). Softer isolates better but makes the machine wobbly sideways.

**Traps:** ξ₀ in m, not mm. Use the **total** deflection under all the mass (machine + slab + payload). For rubber the dynamic stiffness is higher than the static one, so the real f₀ is higher than this estimate.

**Example:** ξ₀ = 8 mm: f₀ = (1/2π)√(9.81/0.008) = 5.57 Hz (rule 0.5/√0.008 = 5.59 Hz).

**MATLAB:** `f0 = sqrt(9.81/xi0)/(2*pi)`

## Force transmissibility T of a vibration isolator
type: formula
keywords: transmissibility, force transmissibility, vibration isolation, isolation in dB, T, sqrt 2, isolation effectiveness, E_iso, damping ratio, frequency ratio, force on floor
source: Lecture 11 §7; toolkit T14 block A

**Use when:** machine on mounts on a rigid floor: how much force reaches the floor, or how many dB of isolation.

**Formula:** $T=\dfrac{|F_f|}{|F|}=\sqrt{\dfrac{1+(2\zeta\Omega)^2}{(1-\Omega^2)^2+(2\zeta\Omega)^2}}$, $\Omega=f/f_0$; undamped $T=\dfrac{1}{|1-\Omega^2|}$
(plain: T = sqrt((1+(2*z*O)^2)/((1-O^2)^2+(2*z*O)^2)))

**In dB:** transmissibility 20 log10 T; isolation = −20 log10 T = 10 log10 E_iso, with E_iso = 1/T² (same number, opposite sign).

**Rules of thumb:** T = 1 at Ω = √2 for any damping. Undamped: Ω = 3 → T = 1/8 (−18 dB), Ω = 10 → 1/99 (−40 dB); slope −12 dB/octave. At resonance T ≈ 1/(2ζ). Structural damping, rigid floor: E_iso ≈ |1 − Ω² + jηΩ²|².

**Traps:** isolation only starts at √2·f₀, not at f₀. Damping makes T **bigger** above √2 f₀.

**Example:** ζ = 0.05, Ω = 4: T = √((1 + 0.16)/(225 + 0.16)) = 0.0718 → −22.9 dB (undamped −23.5 dB).

**MATLAB:** `T = sqrt((1+(2*z*O).^2)./((1-O.^2).^2+(2*z*O).^2)); TdB = 20*log10(T)`

## Reading the transmissibility curve: the four facts
type: concept
keywords: transmissibility curve, below resonance no isolation, amplification at resonance, sqrt 2 crossing, damping trade-off, 12 dB per octave, 6 dB per octave, isolation design rule
source: Lecture 11 §7

- **Ω ≪ 1:** T → 1. The spring is effectively rigid; the full force goes into the floor. No isolation.
- **Ω ≈ 1:** T ≫ 1, about 1/(2ζ): **+20 dB for ζ = 0.05**. The mounting makes things worse.
- **Ω = √2:** every curve crosses T = 1, whatever the damping ((1 − 2)² = 1, so numerator = denominator).
- **Ω > √2:** T < 1, isolation. Undamped T = 1/(Ω² − 1), falling 12 dB per octave (40 dB per decade).
- **Damping cuts both ways:** it lowers the resonance peak but spoils the isolation above √2 f₀ (the damper is a stiff path at high frequency). At Ω = 10: −39.9 dB (ζ = 0), −32.9 dB (ζ = 0.1), −19.9 dB (ζ = 0.5). Far above resonance T ≈ 2ζΩ/Ω² = 2ζ/Ω: the slope drops from 12 to 6 dB per octave.
- **Design rule:** choose f₀ < f/√2, in practice f₀ ≤ f/3, soft springs and little damping. Damping is only needed to pass through the resonance at start-up and run-down.
- Motion excitation (instrument on a shaking floor) gives the **same** function: ξ/ξ_f = (s + jωr)/(s − ω²m + jωr).

## How to solve: f0 from static deflection, where isolation starts, isolation at a frequency
type: recipe
keywords: isolation at frequency, static deflection problem, where does isolation start, machine on springs, mounts deflect, transmissibility in dB, vibration isolation exam
source: Lecture 11 §7; toolkit T14 block A; old exam types (isolation start, isolation at 7 Hz, resonance from deflection)

**Recognise it by:** "a machine of M kg on n springs sinks ξ₀ … resonance frequency? / from which frequency is there isolation? / isolation in dB at f?"

**Steps:**
1. f₀ = (1/2π)√(g/ξ₀) ≈ 0.5/√ξ₀ (ξ₀ in m). The mass and the number of springs are distractors.
2. Isolation starts at f = √2·f₀.
3. At the excitation frequency: Ω = f/f₀.
4. T from the formula (undamped: 1/|1 − Ω²|); transmissibility 20 log10 T; isolation −20 log10 T.

**Check:** Ω < √2 → T ≥ 1 (no isolation or amplification). Ω close to √2 → about 0 dB. An option equal to √2·f₀ is the trap answer when the question asks for the resonance itself.

**Example:** 150 kg on mounts that deflect 5 mm, excitation 25 Hz, undamped: f₀ = (1/2π)√(9.81/0.005) = 7.05 Hz; isolation starts at 9.97 Hz; Ω = 3.546, T = 1/(12.58 − 1) = 0.0864 → transmissibility −21.3 dB, isolation 21.3 dB. With 12 mm deflection: f₀ = 4.55 Hz, isolation from 6.44 Hz.

**MATLAB:** `f0 = sqrt(9.81/xi0)/(2*pi); O = f/f0; T = 1/abs(1-O^2); iso = -20*log10(T)`

## How to solve: undamped mass-spring driven by a harmonic force (x, v, a, floor force)
type: recipe
keywords: forced vibration, harmonic force, displacement amplitude, velocity amplitude, acceleration amplitude, force on foundation, undamped, rad/s, mass spring problem
source: Week 11 P3; toolkit T14 block C

**Recognise it by:** "s = … N/m, m = … kg, force amplitude F₀ at ω (rad/s) or f: find natural frequency, displacement, velocity, acceleration, force on the foundation."

**Steps:**
1. ω₀ = √(s/m), f₀ = ω₀/2π. Convert f to ω = 2πf if needed.
2. |ξ| = F₀ / (s·|1 − (ω/ω₀)²|).
3. |v| = ω|ξ|, |a| = ω²|ξ|.
4. Force on the floor (undamped): |F_f| = s|ξ|; T = |F_f|/F₀ = 1/|1 − Ω²|.

**Check:** below resonance |ξ| ≈ F₀/s (static); far above, |a| ≈ F₀/m (mass controlled).

**Example:** s = 40 kN/m, m = 4 kg, F₀ = 10 N: ω₀ = 100 rad/s, f₀ = 15.9 Hz. At 5 Hz (Ω = 0.314): |ξ| = 10/(40000·0.901) = 0.277 mm, |v| = 8.71 mm/s, |a| = 0.274 m/s², F_f = 11.1 N (T = 1.11, +0.9 dB). At 40 Hz (Ω = 2.51): |ξ| = 47.0 µm, |v| = 11.8 mm/s, |a| = 2.97 m/s², F_f = 1.88 N (T = 0.188, −14.5 dB).

**MATLAB:** `w0=sqrt(s/m); x=F./(s*abs(1-(w/w0).^2)); v=w.*x; a=w.^2.*x; Ff=s*x`

## How to solve: design an isolator for a target isolation at a frequency
type: recipe
keywords: isolator design, required stiffness, target isolation dB, required natural frequency, static deflection needed, spring selection, mounts per spring
source: Week 11 P4; toolkit T16 block D

**Recognise it by:** "which spring stiffness / static deflection gives X dB of isolation at f?"

**Steps:**
1. Target T = 10^(−X/20).
2. Undamped, above √2 f₀: T = 1/(Ω² − 1) → Ω² = 1 + 1/T → f₀ = f/√(1 + 1/T).
3. Total stiffness s = m(2πf₀)²; with n mounts sharing the load, each s/n.
4. Static deflection ξ₀ = g/(2πf₀)² (same for every mount).
5. Name the frequency to avoid: f₀ (resonance).

**Check:** ξ₀ in the practical 4–10 mm window? f₀ ≈ 0.5/√ξ₀ must agree.

**Example:** 25 dB at 30 Hz for a 200 kg machine on 4 mounts: T = 0.0562, f₀ = 30/√(1 + 17.78) = 6.92 Hz, s = 200·(2π·6.92)² = 3.78·10⁵ N/m (9.46·10⁴ N/m per mount), ξ₀ = 9.81/(2π·6.92)² = 5.19 mm.

**MATLAB:** `T=10^(-X/20); f0=f/sqrt(1+1/T); s=m*(2*pi*f0)^2; xi0=9.81/(2*pi*f0)^2`

## How to solve: instrument on a vibrating floor (base excitation)
type: recipe
keywords: base excitation, motion excitation, instrument on vibrating floor, train floor, u/uf, displacement ratio, negative ratio, antiphase, protect sensitive equipment
source: Week 11 P4; toolkit T14 block D

**Recognise it by:** "the floor moves u_f; the instrument (mass m) sits on a spring s; we want u/u_f = … at f".

**Steps:**
1. Equation of motion: m·ü = s(u_f − u) → (s − ω²m)u = s·u_f.
2. Ratio: u/u_f = 1/(1 − (ω/ω₀)²) (undamped; same function as force transmissibility).
3. Above resonance the ratio is **negative** (antiphase). For a reduction to a fraction r use u/u_f = −r.
4. Stiffness: s = −(u/u_f)·ω²m / (1 − u/u_f).
5. Static deflection mg/s; frequency to avoid f₀ = (1/2π)√(s/m).

**Check:** using +r instead of −r gives Ω² negative (a negative stiffness): impossible.

**Example:** reduce floor motion to 5 % at 40 Hz, m = 2 kg: u/u_f = −0.05, ω = 251.3 rad/s: s = 0.05·251.3²·2/1.05 = 6016 N/m; f₀ = 8.73 Hz (avoid it); ξ₀ = 2·9.81/6016 = 3.26 mm.

## How to solve: natural frequency before and after adding a payload
type: recipe
keywords: payload, added mass, shaker, vibration exciter, natural frequency shift, suspension, extra static deflection, loaded resonance
source: Week 11 P2; toolkit T16 block B

**Recognise it by:** "n springs of s each hold a moving mass m; a payload M is attached: new f₀, how far does it sink?"

**Steps:**
1. s_eq = n·s (parallel: all deflect equally). Convert N/mm to N/m (×1000).
2. Unloaded f₀ = (1/2π)√(s_eq/m).
3. Extra sag from the payload: ξ = Mg/s_eq.
4. Loaded f₀ = (1/2π)√(s_eq/(m + M)); it falls by √((m + M)/m).

**Check:** total sag (m + M)g/s_eq should match f₀ ≈ 0.5/√ξ_total.

**Example:** 4 springs of 2 N/mm (2000 N/m each) hold 5 kg: s_eq = 8000 N/m, f₀ = 6.37 Hz. Add 15 kg: sag 15·9.81/8000 = 18.4 mm, f₀ = (1/2π)√(8000/20) = 3.18 Hz (halved, since the mass is 4×).

## Damping at resonance: T ≈ 1/(2ζ) and the high-frequency penalty
type: formula
keywords: transmissibility at resonance, damping ratio, amplification at resonance, 1/(2 zeta), damping worsens isolation, critical damping, loss factor
source: Lecture 11 §7; toolkit T16 block C

**Formula:** $T(\Omega=1)=\dfrac{\sqrt{1+(2\zeta)^2}}{2\zeta}\approx\dfrac{1}{2\zeta}$; far above resonance $T\approx2\zeta/\Omega$
(plain: Tres = sqrt(1+(2*z)^2)/(2*z))

**Example:** m = 50 kg, s = 2·10⁵ N/m, r = 500 N·s/m: ζ = 0.079, T at resonance = 6.40 (+16.1 dB). At Ω = 6: damped T → −28.1 dB, undamped −30.9 dB. Damping helped at resonance and cost 2.8 dB at Ω = 6.

**Traps:** "more damping = better isolation" is false above √2 f₀.

## Isolator types and practical hardware
type: table
keywords: isolator materials, coil spring, rubber, cork, felt, surge resonance, dynamic stiffness, shape factor, flexible connections, common bed, inertia block
source: Lecture 11 §8

| | Coil steel spring | Rubber | Cork | Felt |
|---|---|---|---|---|
| Static deflection limit | design free | up to 10 % of thickness | up to 6 % | — |
| Effective from | 5 Hz or less | 5 Hz or more | 40 Hz or more | 100 Hz or more |

- **Coil springs:** large deflection (low f₀) but almost no damping; at high frequency the spring's own longitudinal waves give **surge resonances** f_n = (n/2)√(s/m_spring) where isolation collapses. A rubber pad under the spring fixes it.
- **Rubber:** dynamic stiffness > static stiffness, by 1.2 (40 °Shore A) to 2.2 (70 °Shore A). Use s_dyn in f₀; f₀ from static deflection is optimistic. A short fat block is stiffer than a slender one (shape factor).
- **Every connection must be flexible** (canvas duct, flexible cable/pipe), or it short-circuits the isolator.
- Examples: fan + motor on a heavy concrete common bed on steel springs; gearbox in a wind turbine; a hearing-aid receiver isolated from the shell to avoid feedback to the microphone.
- Counter-example (course text): a building on rubber pads gets almost no isolation from underground trains because the pads are far too stiff.

## Source on a receiver: blocked force, free velocity and mobilities
type: formula
keywords: free velocity, source mobility, receiver mobility, blocked force, rigid coupling, power transmission, force on rigid surface, structure-borne power, source-receiver
source: Lecture 11 §10; toolkit T14 block E, T17 block E

**Use when:** a vibrating source with free velocity v_free and mobility Y_S is bolted to a receiver of mobility Y_R.

**Formula:** $F=\dfrac{v_{\rm free}}{Y_S+Y_R}$, $v_R=\dfrac{Y_R}{Y_S+Y_R}v_{\rm free}$, $P=\tfrac12|F|^2\,\mathrm{Re}\{Y_R\}$
(plain: F = vfree/(YS+YR); P = 0.5*abs(F)^2*real(YR))

**Symbols:** v_free = velocity of the source hanging freely (amplitude); Y_S source mobility (a mass: 1/(jωm)); Y_R receiver mobility (rigid: 0). Electrical analogy: v_free = open-circuit voltage, Y_S = internal impedance.

**Rules of thumb:** rigid receiver: F = v_free/Y_S = jωm·v_free for a mass-like source: the force is imaginary (leads the velocity by 90°).

**Traps:** a mass source gives +j (a spring would give −j); do not drop the j. Peak amplitudes carry the ½ in power.

**Example:** source mass 0.25 kg, v_free = 5 mm/s, 200 Hz, rigid floor: F = j·2π·200·0.25·0.005 = j·1.57 N.

**MATLAB:** `F = vfree/(1/(1j*2*pi*f*m) + YR)`

## Isolator effectiveness on a non-rigid (mobile) floor
type: formula
keywords: isolation effectiveness, E_iso, mobile floor, flexible foundation, isolator mobility, Y_I, source mobility, receiver mobility, ship deck, timber floor, insertion loss
source: Lecture 11 §10; toolkit T17 block D

**Use when:** the floor is not rigid (beams, timber, ship deck) and you need the isolation.

**Formula:** $E_{\rm iso}=\dfrac{|v_R|^2}{|v_R'|^2}=\left|1+\dfrac{Y_I}{Y_S+Y_R}\right|^2$, $Y_I=j\omega/s$; isolation $10\log_{10}E_{\rm iso}$ dB
(plain: Eiso_dB = 10*log10(abs(1 + YI/(YS+YR))^2))

**Rule:** good isolation needs $|Y_I|\gg|Y_S+Y_R|$: the isolator must be far more mobile (softer) than source and receiver together. Rigid floor + mass source gives back |1 − ω²m/s|² = 1/T².

**Traps:** the floor's resonances raise Y_R and that is where isolation breaks down. Effectiveness drops when the floor becomes light.

**Example:** 50 kg machine on s = 50 kN/m (f₀ = 5.0 Hz) at 80 Hz: Y_I = j·0.01005, Y_S = −j·3.98·10⁻⁵. Rigid floor: 48.0 dB. On a 200 mm concrete slab (Y_R = 1.37·10⁻⁶ m/(N·s)): 48.0 dB (no loss). On a light floor with Y_R = 1·10⁻⁴ (assumed): 39.4 dB.

## Input mobility of beams, rods and plates
type: table
keywords: input mobility, point mobility, infinite plate, plate edge, semi-infinite beam, rod, bending stiffness, B', m'', concrete slab mobility, driving point
source: Lecture 11 §9; toolkit T17 block C

| Structure, point force | Input mobility Y (m/(N·s)) |
|---|---|
| Rod, longitudinal, semi-infinite (end) | 1/(m′c_L) |
| Beam, bending, semi-infinite (end) | (1 − j)/(m′c_B) |
| Beam, bending, infinite (middle) | (1 − j)/(4m′c_B) |
| Plate, bending, edge | 1/(3.5√(B′m″)) |
| Plate, bending, infinite (middle) | 1/(8√(B′m″)) |

- m′ mass per length (kg/m), m″ mass per area (kg/m²), B′ = Eh³/(12(1 − ν²)) bending stiffness per width (N·m).
- The infinite plate's mobility is **real and frequency independent**: it acts like a damper (power leaves as bending waves and never comes back).
- Example: 200 mm concrete (E = 2.6·10¹⁰ Pa, ρ = 2300 kg/m³, ν = 0.2): B′ = 1.81·10⁷ N·m, m″ = 460 kg/m², Y_∞ = 1/(8√(1.81·10⁷·460)) = 1.37·10⁻⁶ m/(N·s); edge 3.14·10⁻⁶.
- Measuring mobility: shaker + force transducer + accelerometer, two-channel FFT, H₁ = G_AB/G_AA; coherence γ² = |G_AB|²/(G_AA G_BB) shows whether the output is caused by the input.

## Wave speeds in solids: longitudinal, shear, bending
type: formula
keywords: longitudinal wave speed, c_L, shear wave, c_S, bending wave, rod, plate, Young's modulus, Poisson ratio, shear modulus, wave types in solids, dispersive
source: Lecture 11 §6; toolkit T17 block A

**Formula:** rod $c_L=\sqrt{E/\rho_M}$; plate $c_L=\sqrt{E/(\rho_M(1-\nu^2))}$ (≈ 5 % faster); shear $c_S=\sqrt{G/\rho_M}$, $G=E/(2(1+\nu))$; bending $c_B=\sqrt{\omega}\,\sqrt[4]{B'/m''}$
(plain: cL = sqrt(E/rho); cLp = sqrt(E/(rho*(1-nu^2))); cS = sqrt(E/(2*rho*(1+nu))))

**Wave types:** longitudinal (like sound in air, very stiff, radiates almost nothing); shear/torsion (matters in sandwich panels); **bending** (dispersive, c_B ∝ √f, low impedance, motion normal to the surface: the one that radiates noise). Longitudinal and shear are non-dispersive.

**Rules of thumb (course text Table 6.3.1):** steel 5100–5300 m/s, aluminium ≈ 5100, glass ≈ 5000–5150, dense concrete ≈ 3360, soft rubber ≈ 70 m/s. ρc_L of steel is about 10⁵ times ρc of air.

**Example:** aluminium E = 7·10¹⁰ Pa, ρ = 2700 kg/m³, ν = 0.33: c_L,rod = 5092 m/s, c_L,plate = 5394 m/s, c_S = 3122 m/s.

## Bending waves in plates and the critical frequency (link to insulation)
type: formula
keywords: bending wave speed, dispersion, bending stiffness, B', thin plate, critical frequency, coincidence, c_B = c, 1.8 cL h f, bending wavelength, radiation
source: Lecture 11 §6; toolkit T17 block B

**Formula:** $B'=\dfrac{Eh^3}{12(1-\nu^2)}$, $m''=\rho_Mh$, $c_B=\sqrt{\omega}\,\sqrt[4]{B'/m''}\approx\sqrt{1.8\,c_Lhf}$; critical frequency (c_B = c): $f_c=\dfrac{c^2}{2\pi}\sqrt{\dfrac{m''}{B'}}\approx\dfrac{c^2}{1.8\,c_Lh}$
(plain: cB = sqrt(2*pi*f)*(B/m)^0.25; fc = c^2/(2*pi)*sqrt(m/B))

**Symbols:** h thickness (m); c_L the plate longitudinal speed; c = 343 m/s.

**Rules of thumb:** f_c ∝ 1/h: thick plates have a low f_c (concrete 100 mm ≈ 190 Hz), thin glass a high one (4 mm ≈ 3.2 kHz). Above f_c a plate radiates efficiently and sound passes through it (coincidence). Thin-plate formulas hold while the bending wavelength λ_B > 6h.

**Example:** 6 mm aluminium (E = 7·10¹⁰, ρ = 2700, ν = 0.33) at 1 kHz: c_B = 242 m/s (rule 241 m/s), λ_B = 0.24 m; f_c = 2.00 kHz.

## Traps in vibration isolation (Lecture 11)
type: trap
keywords: vibration traps, isolation starts sqrt2, damping worse, static deflection metres, springs parallel series, 20 log T, negative ratio, rubber dynamic stiffness, accelerometer charge, mobility vs impedance, mass controlled
source: Lecture 11 §11

- Isolation starts at **√2·f₀**, not at f₀. Between f₀ and √2 f₀ the force is still amplified. An answer equal to √2·f₀ is wrong when the resonance itself is asked.
- More damping is **not** better isolation: above √2 f₀ it makes T bigger. It only helps at resonance.
- f₀ ≈ 0.5/√ξ₀ needs ξ₀ in **metres** and the total static deflection under the full load. The mass is then a distractor.
- Parallel springs add stiffness; series springs add compliance. A mass between two springs (one above, one below) sees them in **parallel**.
- Transmissibility in dB = 20 log T (negative = isolation); isolation/effectiveness = 10 log E_iso = −20 log T.
- Base excitation above resonance: the ratio is **negative** (antiphase); use −0.1, not +0.1.
- Rubber's dynamic stiffness > static: f₀ from static deflection is too low for rubber mounts.
- A piezoelectric accelerometer outputs a **charge** (needs a charge amplifier), proportional to acceleration.
- Mobility Y = v/F, impedance Z = F/v. The isolator must be the **most mobile** part.
- Below resonance = **stiffness** controlled; above = **mass** controlled; at resonance = damping controlled.
