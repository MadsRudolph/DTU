---
course: "34870"
type: exam-prep
date: 2026-11-29
tags: [Electroacoustics, exam, oral, derivations]
---
# Board derivations, 34870 oral

Each derivation is a short list of steps that fits on one board panel. Practise them on paper without looking: say the **physics** of every step out loud, write the line, move on. The D-numbers are the ones the topic pages refer to. Convention throughout: $e^{j\omega t}$, impedance analogy unless stated, $\rho = 1.2$ kg/m³, $c = 343$ m/s.

```mermaid
flowchart LR
    D1[D1-D2 resonator] --> D3[D3-D6 acoustic elements]
    D3 --> D7[D7-D8 transducers]
    D7 --> D9[D9-D10 dynamic mic]
    D7 --> D11[D11-D12 condenser mic]
    D11 --> D13[D13-D16 metrology]
    D7 --> D17[D17-D19 loudspeaker]
    D17 --> D20[D20-D22 boxes]
    D20 --> D23[D23-D25 crossovers]
    D6[radiation impedance] --> D26[D26-D29 directivity, room]
```

---

## Topic 1: analogies

### D1. Impedance of a mass-spring-damper, both analogies
1. Newton on the mass: $f = M\dot u + R u + \frac1{C}\int u\,dt$ (spring force $x/C$, damper $Ru$).
2. Phasors, $\dot u \to j\omega u$, $\int u\,dt \to u/(j\omega)$: $Z_M = \dfrac{f}{u} = j\omega M + R + \dfrac{1}{j\omega C}$.
3. **Impedance analogy** ($f \to v$, $u \to i$): the three share one velocity, so they are a **series** L-R-C driven by a voltage source.
4. **Mobility analogy** ($u \to v$, $f \to i$): the force divides between them, so they are in **parallel**, driven by a current source; the mass is a capacitor to ground (its velocity is measured against the inertial frame), the spring an inductor, $R \to 1/R$.
5. Duality: across ↔ through, series ↔ parallel, L ↔ C, Z ↔ Y.

### D2. Resonance, Q and bandwidth
1. $Z_M = R + j(\omega M - 1/(\omega C))$. The reactance vanishes at $\omega_0 = 1/\sqrt{MC}$: $|Z_M|$ **minimum** $= R$, phase 0: **resonance**.
2. Below: $1/(\omega C)$ wins, phase $-90^\circ$, stiffness-controlled. Above: $\omega M$ wins, $+90^\circ$, mass-controlled.
3. Half power where $|X| = R$: $\omega M - 1/(\omega C) = \pm R \Rightarrow \Delta\omega = R/M$.
4. $Q = \omega_0/\Delta\omega = \omega_0 M/R = \frac1R\sqrt{M/C}$, bandwidth $f_0/Q$.
5. Anti-resonance = the dual: a parallel resonance, $|Z|$ **maximum**, phase through 0.

---

## Topic 2: elements

### D3. Acoustic mass of a short open tube
1. Air slug: mass $\rho S l$, driven by the pressure difference $p$ over area $S$.
2. Newton: $pS = \rho S l\cdot j\omega u$.
3. Volume velocity $U = S u$: $p = j\omega\dfrac{\rho l}{S}U \Rightarrow M_A = \rho l/S$ (kg/m⁴).
4. Valid while $kl \ll 1$ (the slug moves as one piece).

### D4. Acoustic compliance of a closed cavity
1. Volume velocity $U$ into a cavity $V$ compresses it by $\Delta V = U/(j\omega)$.
2. Mass conserved: $\Delta\rho/\rho = \Delta V/V$. Adiabatic: $p = c^2\Delta\rho$.
3. $p = \dfrac{\rho c^2}{V}\dfrac{U}{j\omega} \Rightarrow C_A = V/(\rho c^2)$ (m⁵/N), one end to ground (ambient pressure).

### D5. Helmholtz resonator
1. Neck = mass $M_A = \rho l'/S$ with $l' = l + \Delta l$; cavity = compliance $C_A = V/(\rho c^2)$; same $U$ through both → series.
2. $\omega_0 = 1/\sqrt{M_A C_A} = \sqrt{\dfrac{S\rho c^2}{\rho l' V}} \Rightarrow f_0 = \dfrac{c}{2\pi}\sqrt{\dfrac{S}{V l'}}$.

### D6. Radiation impedance and the end correction
1. Baffled piston: $Z_{AR} = \dfrac{\rho c}{\pi a^2}\Big[1 - \dfrac{J_1(2ka)}{ka} + j\dfrac{H_1(2ka)}{ka}\Big]$.
2. Low $ka$: $1 - J_1(2ka)/ka \approx (ka)^2/2$ and $H_1(2ka)/ka \approx 8ka/(3\pi)$.
3. Reactance $= \dfrac{\rho c}{\pi a^2}\dfrac{8ka}{3\pi} = \omega\,\dfrac{8\rho}{3\pi^2 a} \Rightarrow M_{A1} = \dfrac{8\rho}{3\pi^2 a}$.
4. Same as an extra tube length: $M_{A1} = \rho\Delta l/S \Rightarrow \Delta l = \dfrac{8a}{3\pi} \approx 0.85a$. Unflanged $0.61a$; a vent has both ends: $\approx 1.46a$.
5. Resistance $\frac{\rho c}{\pi a^2}\frac{(ka)^2}{2} = \dfrac{\rho\omega^2}{2\pi c}$: radiated power $\propto f^2$ for constant $U$. High $ka$: $Z_{AR} \to \rho c/S$.

---

## Topic 3: coupling

### D7. Area transformer
1. Force from pressure: $f = S p$. Volume velocity from velocity: $U = S u$.
2. $Z_M = \dfrac{f}{u} = \dfrac{S p}{U/S} = S^2 Z_A$: an ideal transformer $1:S$.
3. Two faces: front and back loads act on the same $u$, so both appear (scaled by $S^2$) in **series** in the mechanical loop.

### D8. Electrodynamic coupling, Z_E and electrical damping
1. Lorentz $f = Bl\,i$, Faraday (back EMF) $e_b = Bl\,u$. Force from a current: a **gyrator** in IA.
2. Electrical loop: $e_g = (R_E + j\omega L_E)\,i + Bl\,u$. Mechanical loop: $Bl\,i = Z_M u$.
3. Eliminate $u = Bl\,i/Z_M$: $Z_E = \dfrac{e_g}{i} = R_E + j\omega L_E + \dfrac{(Bl)^2}{Z_M}$. The motional term is the **inverse** of $Z_M$: a mechanical resonance (Z_M min) is an electrical **peak**.
4. Eliminate $i$ instead (voltage drive, $L_E$ ignored): $u = \dfrac{Bl\,e_g/R_E}{Z_M + (Bl)^2/R_E}$. The amplifier adds the mechanical resistance $(Bl)^2/R_E$: **electrical damping**.

---

## Topic 4: dynamic microphone

### D9. Sensitivity of the dynamic microphone
1. Mechanical loop with everything reflected: $S_D p = Z_{MT} u$, $Z_{MT} = j\omega M_{MT} + R_{MT} + \frac{1}{j\omega C_{MT}}$, where $R_{MT}$ includes $S_D^2 R_{AF}$ and $(Bl)^2/(R_E + R_L)$.
2. Output $e = Bl\,u$ (open circuit, or across $R_L$ with a divider).
3. $\dfrac{e}{p} = \dfrac{-Bl\,S_D}{Z_{MT}}$: band-pass; at $f_0$ the level is $Bl S_D/R_{MT}$.
4. Bandwidth $f_0/Q = R_{MT}/(2\pi M_{MT})$, so level × bandwidth $= Bl S_D/(2\pi M_{MT})$: damping trades one for the other.

### D10. Proximity effect
1. Point source: $p = A\,e^{-jkr}/r$.
2. A gradient microphone senses $\partial p/\partial r = -\big(jk + \frac1r\big)p = -jk\,p\big(1 + \frac{1}{jkr}\big)$.
3. In the far field (plane wave) only $-jkp$ remains, so the near-field boost is $|1 + 1/(jkr)| = \sqrt{1 + 1/(kr)^2}$.
4. Rises 6 dB/oct below $kr = 1$, i.e. $f = c/(2\pi r)$; 5 cm → 1.09 kHz, +20.8 dB at 100 Hz.

---

## Topic 5: condenser microphone

### D11. Linearisation and sensitivity
1. Capacitor: $Q + q = C_E(t)\,(E + e)$, $C_E(t) = \dfrac{\varepsilon_0 S}{x_0 + x} = \dfrac{C_{E0}}{1 + x/x_0}$.
2. $E + e = \dfrac{Q + q}{C_{E0}}(1 + x/x_0)$. Drop $qx$ (small × small), use $Q = C_{E0}E$: $e = \dfrac{q}{C_{E0}} + E\dfrac{x}{x_0}$.
3. Open circuit ($q \approx 0$, large $R_L$): $e = E x/x_0$. The bias $E$ makes the output linear in $x$.
4. Below resonance the diaphragm is stiffness-controlled: $x = C_{MT}\,S_D\,p$.
5. $M = \dfrac{e}{p} = \dfrac{E S_D C_{MT}}{x_0}$, flat below $f_0 = 1/(2\pi\sqrt{M_{MT}C_{MT}})$: a 2nd-order **low-pass**.

### D12. Body scattering, plane-reflection model
1. Incident wave on the diaphragm area: $p_i = \frac{\rho c}{S}U$.
2. A condenser diaphragm is acoustically rigid: reflection factor 1, so it re-radiates $U_r = U$.
3. Re-radiated pressure on the face: $p_r = Z_{AR}U_r = Z_{AR}\,\frac{S}{\rho c}\,p_i$.
4. $p_D = p_i + p_r = \Big(1 + \dfrac{Z_{AR}}{\rho c/S}\Big)p_i = T(s)\,p_i$: 1 at low $ka$, 2 (+6 dB) at high $ka$. Ignores the rim, which raises the peak to about +10 dB at $kR \approx 3$.

---

## Topic 6: metrology

### D13. GUM uncertainty of a sensitivity
1. Model $M = e/p$. Sensitivity coefficients $c_e = 1/p$, $c_p = -e/p^2$.
2. $u_c^2(M) = c_e^2 u^2(e) + c_p^2 u^2(p) \Rightarrow \Big(\dfrac{u_c}{M}\Big)^2 = \Big(\dfrac{u(e)}{e}\Big)^2 + \Big(\dfrac{u(p)}{p}\Big)^2$.
3. Type A: $u = s/\sqrt n$ of $n$ readings. Type B: e.g. a certificate's $\pm a$ with rectangular distribution, $u = a/\sqrt3$.
4. Expanded $U = k u_c$, $k = 2$ ≈ 95 % coverage.

### D14. Pistonphone pressure
1. Adiabatic: $p V^\gamma = $ const $\Rightarrow dp/p_s = -\gamma\,dV/V$.
2. Pistons sweep $\Delta V$: $|p| = \gamma p_s\,\Delta V/V$ (= $\rho c^2\Delta V/V$).
3. Only geometry and the static pressure enter, hence the barometer correction. 124 dB (31.7 Pa) needs $\Delta V/V \approx 2.2\cdot10^{-4}$.

### D15. Reading f_s and Q
1. Model $H = \dfrac{G}{1 - x^2 + jx/Q}$, $x = f/f_s$.
2. At $x = 1$: $H = \dfrac{G}{j/Q} = -jGQ$: phase $-90^\circ$, $|H| = GQ$.
3. So $f_s$ = where the phase has fallen 90°, and $Q = |H(f_s)|/|H(f \ll f_s)|$. $Q < 1$ means a **drop**.

### D16. Reciprocity calibration (outline)
1. A reciprocal transducer has the same constant both ways: as a source it delivers $U_1 = M_1 i_1$.
2. In a small coupler $p_2 = Z_{a,12}U_1$ with $Z_{a,12} \approx \dfrac{\gamma p_s}{j\omega V}$, and the receiver gives $e_2 = M_2 p_2$.
3. Measured electrical transfer impedance: $Z_{e,12} = e_2/i_1 = M_1 M_2 Z_{a,12}$.
4. Three pairs give $M_1M_2$, $M_1M_3$, $M_2M_3$ $\Rightarrow M_1 = \sqrt{\dfrac{(M_1M_2)(M_1M_3)}{M_2M_3}}$. Absolute: no reference microphone.

---

## Topic 7: loudspeaker

### D17. Why it is flat, and its efficiency
1. Far field, half space: $p = \dfrac{\rho}{2\pi r}\,j\omega S_D u$ (pressure follows acceleration).
2. From D8, voltage drive: $u = \dfrac{Bl\,e_g/R_E}{j\omega M_{MS} + R_{MT} + 1/(j\omega C_{MS})}$.
3. Above $f_S$ the mass term wins: $u \approx \dfrac{Bl\,e_g}{j\omega M_{MS}R_E}$.
4. $p = \dfrac{\rho}{2\pi r}\dfrac{Bl\,S_D}{R_E M_{MS}}e_g$: no $\omega$ left, flat. Below $f_S$: 2nd-order high-pass.
5. Efficiency: $P_{ac} = \frac12 R_{AR}|U|^2$ with $R_{AR} = \rho\omega^2/(2\pi c)$, $P_e = \frac12 e_g^2/R_E$: $\eta = \dfrac{\rho}{2\pi c R_E}\Big(\dfrac{Bl S_D}{M_{MS}}\Big)^2$. Ours: 0.42 %.

### D18. T-S parameters from the impedance curve
1. Near $f_S$ the motional term $(Bl)^2/Z_M$ is a parallel RLC on the electrical side, with $R_{ES} = (Bl)^2/R_{MS}$.
2. At $f_S$: $Z_{max} = R_E + (Bl)^2/R_{MS}$, $r_0 = Z_{max}/R_E$.
3. $Q_{MS} = \omega_S M_{MS}/R_{MS}$, $Q_{ES} = \omega_S M_{MS}R_E/(Bl)^2 \Rightarrow Q_{ES}/Q_{MS} = R_E R_{MS}/(Bl)^2 = 1/(r_0 - 1)$.
4. Read $f_1$, $f_2$ where $|Z| = \sqrt{R_E Z_{max}}$: $Q_{MS} = f_S\sqrt{r_0}/(f_2 - f_1)$, then $Q_{ES} = Q_{MS}/(r_0 - 1)$, $1/Q_{TS} = 1/Q_{MS} + 1/Q_{ES}$.
5. Ours: $f_S$ 22.7 Hz, $Z_{max}$ 117 Ω, $f_1$ 18.0, $f_2$ 28.3 Hz, $r_0$ 20.5 → 9.9 / 0.51 / 0.49.

### D19. V_AS from an added (closed) box
1. $V_{AS} = \rho c^2 S_D^2 C_{MS}$ is the air volume with the suspension's compliance.
2. Box adds a spring in series with the suspension: $1/C_{MT} = 1/C_{MS} + S_D^2\rho c^2/V_B$.
3. Same moving mass: $(f_C/f_S)^2 = C_{MS}/C_{MT} = 1 + V_{AS}/V_B$.
4. $V_{AS} = V_B[(f_C/f_S)^2 - 1]$. Ours: $88\cdot[(42.0/22.7)^2 - 1] \approx 213$ L.

---

## Topic 8: enclosures

### D20. Closed box
1. Box compliance $C_{AB} = V_{AB}/(\rho c^2)$ in series with the suspension (D19 step 2), $\alpha = V_{AS}/V_{AB}$.
2. $C_{MT} = C_{MS}/(1 + \alpha) \Rightarrow f_C = f_S\sqrt{1 + \alpha}$.
3. $Q = \frac1R\sqrt{M/C}$, $M$ and $R$ unchanged $\Rightarrow Q_{TC} = Q_{TS}\sqrt{1 + \alpha}$; $Q_{TC}/f_C$ is fixed by the driver.
4. Lowest $f_3$ for a given box at $Q_{TC} \approx 0.707$.

### D21. Vented box: the cone stops at f_B
1. Acoustic side: the cone volume velocity $U_D$ splits into box compression $U_B$ and vent flow $U_P$: $U_D = U_B + U_P$.
2. Box and vent are in **parallel** (same box pressure): $Z = \Big(j\omega C_{AB} + \dfrac{1}{j\omega M_{AP}}\Big)^{-1}$, infinite at $\omega_B = 1/\sqrt{M_{AP}C_{AB}}$.
3. At $f_B$ the cone faces an (ideally) infinite load: $U_D \approx 0$, while air sloshes between box and vent; the vent radiates.
4. Below $f_B$ the vent's output is in antiphase with the cone's: the 2nd-order driver roll-off and this cancellation give 24 dB/oct.
5. Impedance: two peaks (the two coupled resonances), $f_B$ at the dip between them.

### D22. Near field to far field (Keele)
1. On the face of a small piston ($ka < 1$): $p_N \approx j\omega\rho a u$.
2. Far field, half space: $p_F = \dfrac{j\omega\rho S u}{2\pi r} = \dfrac{j\omega\rho a^2 u}{2r}$.
3. $p_F/p_N = a/(2r)$: scale each near-field pressure by its own radius.
4. $p_{far} \propto a_D\,p_{cone} + a_P\,p_{vent}$, a **complex** sum: only valid if both were measured phase-coherently.

---

## Topic 9: crossovers

### D23. Why BW2 notches and LR4 is flat
1. $s = j f/f_c$. BW2: $LP = \dfrac{1}{s^2 + \sqrt2 s + 1}$, $HP = \dfrac{s^2}{s^2 + \sqrt2 s + 1}$.
2. Same polarity: $LP + HP = \dfrac{1 + s^2}{s^2 + \sqrt2 s + 1}$, zero at $s = j$: a null at $f_c$ (the two are 180° apart).
3. One inverted: $\dfrac{1 - s^2}{\dots}$, at $s = j$: $\dfrac{2}{j\sqrt2}$, $|{\cdot}| = \sqrt2$: +3 dB.
4. LR4 = BW2 squared: $LP + HP = \dfrac{1 + s^4}{(s^2 + \sqrt2 s + 1)^2}$. Since $1 + s^4 = (s^2 + \sqrt2 s + 1)(s^2 - \sqrt2 s + 1)$, the sum is $\dfrac{s^2 - \sqrt2 s + 1}{s^2 + \sqrt2 s + 1}$: an **all-pass**, $|{\cdot}| = 1$.
5. BW1: $\dfrac{1}{s+1} + \dfrac{s}{s+1} = 1$, flat, but the outputs are 90° apart and overlap widely.

### D24. L-pad
1. Driver ≈ resistance $R$. Want attenuation $A$ and the amplifier/filter to still see $R$.
2. $R_p \parallel R = R_{par}$, $A = R_{par}/(R_s + R_{par})$, constant load $R_s + R_{par} = R$.
3. $R_s = R(1 - A)$, $R_p = \dfrac{A R}{1 - A}$.
4. Ours (6 Ω nominal tweeter): 4.7/3.3 Ω gives −10.1 dB; raising $R_p$ to 8.2 Ω gives −7.4 dB, i.e. +2.7 dB, about what the tweeter was measured low (2.7 dB).

### D25. Phase and distance compensation
1. A measured transfer function carries the flight time and the sound-card latency: $H_m = H\,e^{-j\omega\tau}$.
2. Unwrap the phase; a pure delay is a straight line $-\omega\tau$ on a linear frequency axis.
3. Remove **one common** $\tau = d/c$ from all units measured in the same run: $H_c = H_m e^{+j\omega\tau}$. Their relative phase (acoustic centre offsets) is kept.
4. Ours: $d = -1.15$ m. Check: invert one unit, the sum should show a deep notch at the crossover.

---

## Topic 10: directivity and diffraction

### D26. Directivity of the baffled piston
1. Rayleigh integral: $p = \dfrac{j\omega\rho u}{2\pi}\displaystyle\int_S \frac{e^{-jkr'}}{r'}\,dS$.
2. Far field: $r' \approx r - \sigma\sin\theta\cos\varphi$ in the phase, $r' \approx r$ in the amplitude ($\sigma$ = radius on the piston).
3. $\varphi$ integral: $\int_0^{2\pi} e^{jk\sigma\sin\theta\cos\varphi}d\varphi = 2\pi J_0(k\sigma\sin\theta)$.
4. $\sigma$ integral: $\int_0^a J_0(k\sigma\sin\theta)\,\sigma\,d\sigma = \dfrac{a\,J_1(ka\sin\theta)}{k\sin\theta}$.
5. $p = \dfrac{j\omega\rho u a^2}{2r}e^{-jkr}\,\dfrac{2J_1(v)}{v}$, $v = ka\sin\theta$. −6 dB at $v = 2.215$, null at 3.832.

### D27. Directivity factor from the radiation resistance
1. On axis: $|p| = \omega\rho|U|/(2\pi r)$, intensity $I_{ax} = |p|^2/(2\rho c)$.
2. Radiated power $P = \frac12 R_{AR}|U|^2$, $R_{AR} = \frac{\rho c}{\pi a^2}R_n$, $R_n = 1 - J_1(2ka)/ka$.
3. $Q = \dfrac{4\pi r^2 I_{ax}}{P} = \dfrac{(ka)^2}{R_n}$: 2 at low $ka$ ($R_n \to (ka)^2/2$), $\approx (ka)^2$ at high $ka$. DI $= 10\log Q$.

### D28. Edge diffraction dips
1. Driver at the centre of a round baffle of radius $a$, listener on axis at $r$.
2. Edge path: $a + \sqrt{r^2 + a^2}$; direct path $r$: $\Delta = a + \sqrt{r^2 + a^2} - r$ ($\approx a$ for large $r$).
3. The edge wave is **inverted**: dips at $\Delta = n\lambda \Rightarrow f_n = nc/\Delta$, peaks at $\Delta = (n - \frac12)\lambda$.
4. Lab E: $a = 0.30$ m, $r = 2.44$ m: $\Delta = 0.318$ m → 1078 / 2156 Hz; measured 1059 / 2115 Hz.
5. Baffle step: below about $c/(\pi W)$ the baffle no longer holds the sound in front: −6 dB from $2\pi$ to $4\pi$.

### D29. Critical distance
1. Direct field: $I_d = \dfrac{Q P}{4\pi r^2}$.
2. Diffuse field: $p_{rev}^2 = 4\rho c P/A$, i.e. $I_{rev} = 4P/A$.
3. Equal at $r_c$: $\dfrac{Q}{4\pi r_c^2} = \dfrac{4}{A} \Rightarrow r_c = \sqrt{\dfrac{QA}{16\pi}}$. Higher $Q$, longer reach.
4. Room modes (rigid box): $f = \frac{c}{2}\big[(n_x/l_x)^2 + (n_y/l_y)^2 + (n_z/l_z)^2\big]^{1/2}$; a corner excites them all.

---

See also: [[Oral Question Bank]] · the topic pages in `Oral Topics/` · [[Oral Exam - Topic Map]] · [[Oral Cheat Sheet - 34870.pdf|cheat sheet]]
