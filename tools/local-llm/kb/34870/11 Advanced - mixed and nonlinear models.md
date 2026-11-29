# 34870 Advanced topics: mixed models, metamaterials, micro-speakers, nonlinear models (Lectures 10–11)

## Explain: when the lumped element model stops being valid, and what to do
type: concept
keywords: limits of lumped elements, LEM validity, dimensions much smaller than wavelength, homogeneous, idealised, surface impedance, distributed model, transfer matrix, FEM, BEM, mixed model, when lumped fails
source: Lecture 10 §1, §8

- Lumped elements assume: **dimensions ≪ λ** in every domain (electrical, mechanical, acoustic); **homogeneous** element properties; **idealised** behaviour (no parasitics, rigid bodies, sound-hard walls).
- Check each part's **own first resonance**, not only its size: a stiff layer can stay lumped even at 0.28 λ thick if its thickness resonance c/(2l) is far above the band.
- **Real boundaries** (absorber, skin, ear drum) are not sound-hard: terminate the circuit with a frequency-dependent **surface impedance**.
- If a part fails, replace **only that part** by a distributed model (transmission line / transfer matrix) or a numerical model (FEM/BEM).
- Motto: **as complex as necessary, as simple as possible.**
- Examples of breakdown already in the course: radiation impedance above ka ≈ 1, cone break-up, Lab A's tube above l ≈ λ/10, the near-field method above ka ≈ 1.

## Transfer matrix (two-port) of a uniform layer or tube
type: formula
keywords: transfer matrix method, TMM, two-port, ABCD matrix, transmission line, distributed element, cos kl, j Z0 sin kl, LTspice T element, small kl limit mass plus compliance
source: Lecture 10 §3

**Use when:** a layer, tube or string is not small against λ (1-D, plane waves).

**Formula:** $\begin{pmatrix}p_{in}\\u_{in}\end{pmatrix} = \begin{pmatrix}\cos kl & jZ_0\sin kl\\ \dfrac{j\sin kl}{Z_0} & \cos kl\end{pmatrix}\begin{pmatrix}p_{out}\\u_{out}\end{pmatrix}$, $Z_0 = \rho c$, $k = \omega/c$
(plain: [p_in; u_in] = [cos(kl), 1j*Z0*sin(kl); 1j*sin(kl)/Z0, cos(kl)] * [p_out; u_out])

**Meaning:** exact lossless line (the infinitesimal limit of a chain of L–C cells). In LTspice: the `T` element with $T_d = l/c$ and $Z_0 = \rho c$.

**Small kl:** cos kl ≈ 1, sin kl ≈ kl → a **series mass ρl** plus a **shunt compliance l/(ρc²)** (per unit area): the lumped model is the first-order approximation of the line.

**Chain rule:** multiply the matrices of all sections; series impedance Z = [[1, Z],[0, 1]], shunt admittance Y = [[1, 0],[Y, 1]].

**Rules of thumb:** a layer has thickness resonances at $f_n = nc/(2l)$ that a lumped model cannot show.

## How to solve: sound transmission through a layered wall with a two-port chain
type: recipe
keywords: layered wall, five-layer wall, two-leaf wall, transmission p_out/p_in = 1/(A + B/R_out), mass law, mass-spring-mass resonance, lumped vs TMM vs mixed, Lecture 10 example
source: Lecture 10 §4

**Recognise it by:** "plane wave through a stack of layers: find p_out/p_in" (normal incidence, per unit area, impedance analogy: pressure across, particle velocity through).

**Steps:**
1. Lump each **stiff/heavy** layer as a mass $m'' = \rho l$ (kg/m²) in series; each **soft** layer (insulation, air gap) as a shunt compliance $C = l/(\rho c^2)$ (m/Pa) — or as a line (TMM) if it is thick.
2. Terminate with air: $R_{out} = \rho_0c_0$ = 411.6 Pa·s/m.
3. Multiply the two-ports → total ABCD; $\dfrac{p_{out}}{p_{in}} = \dfrac{1}{A + B/R_{out}}$.
4. Low-frequency check (mass law): $p_{out}/p_{in} \approx \rho_0c_0/(j\omega m''_{tot})$, −20 dB/decade.
5. Mass–spring–mass resonance (spring C between masses m₁, m₂): $f = \dfrac{1}{2\pi}\sqrt{\dfrac{1}{C}\left(\dfrac{1}{m_1} + \dfrac{1}{m_2}\right)}$.

**Example (ρ = 1.2, c = 343):** two 10 kg/m² leaves with a 5 cm air gap: C = 0.05/(1.2·343²) = 3.54·10⁻⁷ m/Pa → resonance 120 Hz; mass law at 100 Hz with m'' = 20 kg/m²: 20 log(411.6/(2π·100·20)) = −29.7 dB.

**Traps:** here p_in is the pressure driving the chain; the 34840 field/normal-incidence mass law (with 2ρc, relative to the incident wave) differs by 6 dB — don't mix the conventions.

## Explain: what the five-layer wall example teaches about mixed models
type: concept
keywords: five-layer wall, LEM vs TMM vs mixed, drywall insulation brick air wood, lumped good to 1 kHz, soft layer fails first, thickness resonance, mixed model as good as TMM, FEM cost 1D 2D 3D
source: Lecture 10 §4

- Wall: drywall 1 cm | insulation 3 cm | brick 5 cm | air 1 cm | wood 2 cm; masses 6, 100, 11 kg/m², insulation and air as springs.
- Low frequency: mass law with m'' = 123 kg/m² → −31.5 dB at 20 Hz (all models agree).
- 1st peak 189 Hz: the air gap as a spring between (drywall + brick) and wood — all three models.
- 2nd peak: lumped gives 2731 Hz, TMM/mixed ≈ 2393 Hz. Adding a third of the insulation's own mass (6 kg/m², as heavy as the drywall) to the drywall corrects the lumped value to 2378 Hz.
- Above that: **thickness resonances** of the insulation (c/2l = 8.3, 16.7 kHz, shifted to ≈ 9.1/17.1 kHz by the neighbours) and of the air gap (17.15 kHz) — **absent in the lumped model**.
- The lumped model is good to ≈ 1 kHz (within 1.3 dB); it fails on the **soft layer first**. Stiff layers can stay lumped (their c/2l: drywall 300 kHz, brick 36 kHz, wood 100 kHz).
- **Mixed model** (masses lumped, soft layers as lines) = full TMM within 0.08 dB below 2 kHz. 1-D/2-D/3-D FEM (9 s to 21 min) only reproduce the TMM for this plane-wave problem; FEM pays off for non-layered geometry.

## Explain: numerical models (FEM, BEM, FDM) and mixing them with lumped models
type: concept
keywords: FEM, finite element method, BEM, boundary element method, FDM, finite differences, (K - omega^2 M) p = 0, stiffness matrix, mass matrix, mixed models loudspeaker, in-ear device, COMSOL, OpenBEM, Lab B BEM
source: Lecture 10 §3, §5

- **FEM:** volume mesh, solves the full PDE; acoustic domain ends in $(\mathbf K - \omega^2\mathbf M)\mathbf p = \mathbf 0$ (global stiffness and mass matrices: the mass-spring idea with thousands of DOFs). Needs > ~8 elements per wavelength-scale feature.
- **BEM:** surface mesh only, natural for radiation into open space (Lab B's `CylinderPlaneWave`, OpenBEM).
- **FDM:** finite differences on a grid.
- Methods couple through coupling equations, like the transduction equations couple electrical and mechanical domains.

| Device | Lumped | Distributed | Numerical |
|---|---|---|---|
| Loudspeaker | voice coil, magnet circuit | — | FEM for cone/suspension (break-up), maybe enclosure; BEM for outer radiation (baffle diffraction) |
| In-ear device | mics, receivers, ear drum | ear canal as a tube (TMM) | FEM ear canal if not a plain tube |

- Project link: the LTspice driver model is lumped; measured Lab E responses already contain the box diffraction a lumped model cannot give.

## Lumped ear-drum impedance (surface-impedance example)
type: formula
keywords: ear drum impedance, lumped ear drum, two R-L-C branches in parallel, surface impedance termination, equivalent volume 0.56 cm3, acoustic impedance Pa s/m^3
source: Lecture 10 §2

**Formula:** $Z_i = R_i + j\omega L_i + \dfrac{1}{j\omega C_i}$, $Z_{ED} = \dfrac{Z_1Z_2}{Z_1 + Z_2}$, low-f equivalent volume $V = (C_1 + C_2)\rho c^2$

**Values (slide 2):** branch 1: 50.6 MΩ, 1.9 pF, 9400 H; branch 2: 31.1 MΩ, 2.1 pF, 983.8 H (acoustic units: Pa·s/m³, m³/Pa, kg/m⁴ — the "Ω, F, H" are LTspice labels).

**Results:** resonances $1/(2\pi\sqrt{L_iC_i})$ = 1191 Hz and 3502 Hz (dips in |Z|); $Q_1$ = 1.39, $Q_2$ = 0.70; |Z| at 20 Hz ≈ 1/(ω(C₁ + C₂)) = 1.99·10⁹ Pa·s/m³; V = 4·10⁻¹² × 1.2 × 343² = 0.56 cm³.

**Meaning:** at low frequency the drum is a stiffness (−90°, falling 20 dB/decade) equal to about half a cm³ of air; masses and damping appear at 1–4 kHz; above the second resonance it is mass-controlled.

## Explain: acoustic metamaterials and Bragg band gaps
type: concept
keywords: metamaterials, phononic crystal, sonic crystal, band gap, Bragg scattering, dispersion relation, omega = 2 omega_0 |sin(kl/2)|, Brillouin zone, group velocity, negative effective density, negative bulk modulus
source: Lecture 10 §6.1, §6.3

- **Metamaterials:** (semi-)periodic composites whose structure tunes the effective dynamic density ρ and bulk modulus κ. New physics: **band gaps** (no propagation), **negative** effective properties (one negative → waves decay; both negative → negative refraction, lensing, cloaking).
- **Bragg mechanism:** masses m spaced l on a string with tension T: $\ddot y_n = \omega_0^2(y_{n+1} - 2y_n + y_{n-1})$, $\omega_0^2 = T/(ml)$.
- Dispersion: $\omega(k) = 2\omega_0|\sin(kl/2)|$, phase velocity $c = \omega/k$, group velocity $c_g = \omega_0l\cos(kl/2)$.
- Long waves: $\omega \approx \omega_0lk$, non-dispersive. At $kl = \pi$ (wavelength = 2 cells, edge of the Brillouin zone) ω tops out at $2\omega_0$, $c_g = 0$: standing wave, every cell reflects in phase.
- Above $2\omega_0$ no real k → **stop band**. The gap sits where λ ≈ the period → low-frequency Bragg gaps need big structures.
- 2-D/3-D: plot along the irreducible Brillouin-zone edge Γ → X → M → Γ; printed lattices reach very wide relative gaps (166 % reported, Lucklum 2018).

## Explain: local-resonance band gaps (sub-wavelength)
type: concept
keywords: local resonance, internal resonator, effective mass negative, sub-wavelength band gap, m_eff = m(1 + mu/(1 - omega^2/omega_R^2)), mass ratio mu, Helmholtz resonator metamaterial, low-frequency insulation
source: Lecture 10 §6.2

- Each main mass m (springs k, period d) carries a resonator m_R on a spring k_R: $\omega_0^2 = k/m$, $\omega_R^2 = k_R/m_R$, $\mu = m_R/m$.
- Dispersion: $0 = 2(1 - \cos kd) - (\omega/\omega_0)^2\left(1 + \dfrac{\mu}{1 - \omega^2/\omega_R^2}\right)$.
- The bracket is an **effective mass** $m_{eff}/m = 1 + \dfrac{\mu}{1 - \omega^2/\omega_R^2}$: just above ω_R it is **negative** → no propagation.
- The gap opens **around ω_R**, far below the Bragg limit 2ω₀: a **sub-wavelength** gap set by the resonator, not the period → low-frequency insulation from a thin structure. A heavier resonator (larger μ) widens it.
- **Example:** μ = 1, Ω_R = ω_R/ω₀ = 0.5 → gap from **0.484 ω₀** (top of the lower branch at kd = π) to $\Omega_R\sqrt{1+\mu}$ = **0.707 ω₀** (start of the upper branch at k = 0).

## Explain: micro-speakers (phones, earbuds) and why they have no bass
type: concept
keywords: micro-speaker, microspeaker, phone speaker, receiver, back volume, acoustic suspension, front cavity Helmholtz low-pass, sound hole, leak tolerant, volume displacement 1/f^2, excursion limited, smart amplifier
source: Lecture 11 §3 (Beranek ch. 8, background; the lecture itself covered headphones and BA receivers)

- Same moving-coil physics in ≈ 1 cm³. Circuit = closed box + a **front chamber**.
- **Acoustic suspension:** the back volume (≈ 1 cm³) is stiffer than the suspension: f_s 800 Hz with V_AS 0.74 cm³ in V_B 1 cm³ → f_c = 800√1.74 = 1.06 kHz. A back-volume leak removes the air cushion (bass changes, diaphragm can be damaged).
- **Front cavity + sound hole** = Helmholtz **low-pass** $\omega_0^2 = 1/(M_{AH}C_{AF})$, dust screen sets its Q; placed at the top of the band (≈ 4 kHz illustrative).
- **Unknown load** (ear pressure): a **controlled leak** larger than any accidental one makes the response user-independent (leak-tolerant receiver).
- **No bass:** far-field $p = \rho\omega^2V_d/(\Omega r)$ → for fixed SPL the volume displacement grows as 1/f². Example: 85 dB at 0.5 m (2π), S_D = 2 cm²: 0.17 mm peak at 1 kHz, 1.85 mm at 300 Hz (micro-speakers move ±0.3–0.5 mm).
- Excursion-limited below ≈ 500 Hz, thermally limited above → **smart amplifiers** predict x(t) and coil temperature from V and I (a nonlinear model) and limit the signal.

## Nonlinear loudspeaker model: equations and LTspice implementation
type: formula
keywords: nonlinear model, large signal, Bl(x), K_MS(x), Le(x), reluctance force, polynomial in x, time domain .tran, behavioural source, B-source, flux linkage psi, LTspice nonlinear, Klippel, Beranek 6.18
source: Lecture 11 §4.1–4.2

**Use when:** excursion is large enough that parameters depend on x (or i, T).

**Formula:**
$u_g = R_Ei + \dfrac{d}{dt}\big(L_e(x)\,i\big) + Bl(x)\,\dot x$
$Bl(x)\,i + \tfrac12i^2\dfrac{dL_e}{dx} = M_{MS}\ddot x + R_{MS}\dot x + K_{MS}(x)\,x$
(plain: ug = RE*i + d(Le(x)*i)/dt + Bl(x)*dx/dt; Bl(x)*i + 0.5*i^2*dLe/dx = MMS*x'' + RMS*x' + Kms(x)*x)

**Parameters:** usually polynomials, e.g. $Bl(x) = b_0 + b_1x + b_2x^2 + \dots$. Even-order (symmetric) terms → mainly odd harmonics; odd-order (asymmetric) terms → even harmonics and a DC offset.

**LTspice:** an .AC analysis cannot do it: use **.TRAN**. Each x-dependent element becomes a **behavioural (B) source** reading the node that holds x (x = ∫u dt on a 1 F capacitor). Using the flux linkage ψ = L_e(x)·i as a state keeps d(L_e i)/dt correct when L_e changes. Bl·i and Bl·u become the two coupled sources of the gyrator.

**Traps:** the reluctance term ½i²dL_e/dx was left out of the course note's script (p11.py).

## Explain: what the nonlinear model predicts (harmonics, DC offset, intermodulation)
type: concept
keywords: THD, harmonic distortion low frequency, H2 H3, DC offset, intermodulation, two-tone, sidebands, X_max reached at low voltage, high-pass protection, two-way argument, nonlinear woofer simulation
source: Lecture 11 §4.3

- **Distortion is a low-frequency, large-excursion problem.** Our woofer moves Bl·C_MS/R_E = 1.71 mm/V below f_S → X_max (6 mm) at only 3.5 V peak.
- Simulated (assumed Bl, K, Le shapes; THD of cone acceleration = far-field pressure):

| f | V peak | x peak | H2 | H3 | THD |
|---|---|---|---|---|---|
| 20 Hz | 1 | 0.9 mm | 0.7 % | 0.3 % | 0.8 % |
| 20 Hz | 10 | 9.0 mm | 5.7 % | 37 % | 37 % |
| 40 Hz | 10 | 4.1 mm | 2.8 % | 2.4 % | 3.7 % |
| 100 Hz | 10 | 0.8 mm | 0.7 % | 0.1 % | 0.7 % |

- Symmetric nonlinearity → **H3** dominates; asymmetries (Bl offset, K asymmetry, Le(x)) → **H2**.
- **DC offset:** asymmetric terms rectify part of the signal; the coil's mean position moves (−0.2 to −0.6 mm here) and can feed itself.
- **Intermodulation:** 10 V at 40 Hz + 2 V at 1 kHz → sidebands at 1 kHz ± 40 Hz of 14 % (±80 Hz 4 %): the excursion modulates Bl and Le. Argument for a **two-way system** and a high-pass/vent to limit LF excursion.
- Pressure THD > displacement THD: harmonic n is weighted by n².

## Thermal effects: power compression
type: formula
keywords: thermal compression, power compression, voice coil temperature, R_E temperature coefficient 0.39 %/K, copper, sensitivity loss, ferrofluid, heat
source: Lecture 11 §4.4; Lecture 7 §9

**Formula:** $R_E(T) = R_E(1 + 0.0039\,\Delta T)$; level change on voltage drive $= 20\log\dfrac{1}{1 + 0.0039\,\Delta T}$ dB
(plain: dL = 20*log10(1/(1+0.0039*dT)))

**Meaning:** ~99 % of the electrical power heats the coil; the hotter coil draws less current → **compression** (level does not grow with input). At very low frequency the temperature can follow each half cycle (odd harmonics), normally it is too slow.

**Example:** ΔT = +60 K → R_E × 1.234 → −1.8 dB. ΔT = +100 K → × 1.39 → −2.9 dB.

**Rules of thumb:** ferrofluid in the gap carries heat away at the price of extra damping (lower Q_MS). At high frequency the thermal limit, not excursion, sets the maximum SPL.

## Traps: advanced topics
type: trap
keywords: advanced traps, lumped validity size only, nonlinear AC analysis, odd even harmonics, local resonance vs Bragg, chamfer, micro-speaker deck, mass law convention, ear drum units
source: Lecture 10 §4, §6; Lecture 11 §4, §8.7

- **"Lumped is valid as long as each part is < λ/10"** — check each part's own resonance too: the soft insulation failed first although the brick was thicker in wavelengths.
- **"Simulate distortion with .AC"** — no: .AC is linear; use .TRAN with B-sources.
- **"Symmetric Bl(x) gives even harmonics"** — no: symmetric → odd (H3); asymmetric → even (H2) + DC offset.
- **"A band gap needs a period comparable to λ"** — true for Bragg, not for local resonance (sub-wavelength gap near ω_R).
- **"The lumped ear drum has electrical units"** — the Ω/F/H are LTspice labels for Pa·s/m³, m³/Pa, kg/m⁴.
- **"Micro-speakers (Beranek phones) were the lecture's content"** — the deck covered headphones, earphones and BA receivers; nonlinearity got one slide ("covered in 34871").
- **Mass law conventions:** p_out/p_in with p_in driving the chain vs the 34840 R₀ with 2ρc (incident wave) differ by 6 dB.
