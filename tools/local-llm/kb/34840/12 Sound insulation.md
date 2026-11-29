# Sound insulation (34840 Lecture 12)

## Airborne and structure-borne transmission between rooms
type: concept
keywords: sound insulation, airborne sound, structure-borne sound, impact sound, neighbour noise, flanking, transmission paths, partition
source: Lecture 12 §1

- **Airborne sound:** a voice or TV makes the air in the source room push on the wall; the wall vibrates and radiates into the next room.
- **Structure-borne sound:** footsteps, slammed doors or machines hit the building directly; the vibration runs through the structure and radiates elsewhere, maybe several rooms away. In insulation this appears as **impact sound** (tapping machine).
- In a building, sound also goes around the partition through floors, ceilings and façades: **flanking**. A measurement that includes flanking is marked with a prime (R′, R′_w, L′_n,w).
- People differ in how annoyed they are by the same neighbour noise, so requirements are set as classes by "percentage satisfied".
- Whatever is built, the **weakest element** (door, crack, flanking floor) sets the result.

## Transmission coefficient τ and sound reduction index R
type: formula
keywords: transmission coefficient, tau, sound reduction index, transmission loss, TL, R, sound insulation definition, transmitted power, incident power
source: Lecture 12 §2

**Formula:** $\tau=\dfrac{P_2}{P_1}$ (transmitted/incident power), $R=10\log_{10}\dfrac1\tau=-10\log_{10}\tau$ dB
(plain: R = -10*log10(tau); tau = 10^(-R/10))

**Symbols:** "sound transmission loss" and "sound reduction index" are the same quantity R.

**Rules of thumb:** R = 40 dB → 1 part in 10⁴ of the power gets through. A good wall between flats, 55 dB → about 1 part in 300 000.

**Traps:** τ (power) adds between elements; R in dB does not. Every combination problem goes through τ. High R is good.

**Example:** R = 35 dB → τ = 10^(−3.5) = 3.16·10⁻⁴.

## R from two rooms: L1 − L2 + 10 log(S/A2)
type: formula
keywords: two-room method, sound reduction index measurement, receiving room, source room, absorption area, A2, partition area, L1 L2, apparent sound reduction index, R prime, Sabine
source: Lecture 12 §3; toolkit T15 block B

**Use when:** levels in a source and a receiving room are known (or one is wanted) and the partition R is given or wanted.

**Formula:** $R=L_1-L_2+10\log_{10}\dfrac{S}{A_2}$, $A_2=\dfrac{55.3\,V_2}{c\,T_2}\approx\dfrac{0.161V_2}{T_2}$
(plain: R = L1 - L2 + 10*log10(S/A2); A2 = 55.3*V2/(c*T2))

**Symbols:** L₁, L₂ average levels (rms, diffuse fields) in the source and receiving rooms (dB); **S = area of the partition** (m²); **A₂ = absorption area of the receiving room** (m² Sabine), from its volume V₂ and reverberation time T₂.

**Derivation:** diffuse incident intensity p₁²/(4ρc) → P₁ = p₁²S/(4ρc); receiving-room balance P₂ = p₂²A₂/(4ρc); divide.

**Rules of thumb:** S > A₂ (small, dead room) makes the correction positive: the receiving room is louder than L₁ − R. Lab measurement: two reverberation rooms on separate foundations (ISO 10140); field ISO 16283. In buildings the result is the apparent index R′ (flanking included).

**Traps:** S is the wall, not the room surface; A₂ is the receiving room's absorption, not the source room's.

**Example:** L₁ = 90 dB, L₂ = 48 dB, wall 12 m², receiving room 75 m³ with T₂ = 0.8 s: A₂ = 55.3·75/(343·0.8) = 15.1 m², R = 90 − 48 + 10 log10(12/15.1) = 41.0 dB.

## How to solve: level in the receiving room behind a wall
type: recipe
keywords: level in neighbouring room, receiving room level, L2, sound through a wall, next door level, transmitted level, two-room formula rearranged
source: Lecture 12 §3; toolkit T15 block B

**Recognise it by:** "L₁ in the source room, wall area S with R, receiving room volume V and reverberation time T: what is L₂?"

**Steps:**
1. A₂ = 55.3·V₂/(c·T₂) (or 0.161·V₂/T₂), c = 343.
2. S = partition area (e.g. width × height of the wall).
3. L₂ = L₁ − R + 10 log10(S/A₂).
4. If an apparent R′ is given, use it the same way (flanking included).

**Check:** L₂ ≈ L₁ − R within a few dB; positive correction if the wall area exceeds A₂.

**Example:** L₁ = 85 dB, R = 45 dB, wall 10 m², receiving room 40 m³ with T₂ = 0.6 s: A₂ = 55.3·40/(343·0.6) = 10.75 m², L₂ = 85 − 45 + 10 log10(10/10.75) = 39.7 dB.

**MATLAB:** `A2 = 55.3*V2/(343*T2); L2 = L1 - R + 10*log10(S/A2)`

## How to solve: neighbour level band by band, then A-weighted total
type: recipe
keywords: octave bands, A-weighted level, dB(A), party wall, radio next door, band by band, receiving room per band, A-weighting correction, energy sum
source: Week 12 sheet P1; toolkit T18 block A

**Recognise it by:** a table of L₁, R′ and T₂ per octave band, wall area and room volume: "A-weighted level in the neighbour's room?"

**Steps:**
1. Per band: A₂ = 0.16·V/T₂ (or 55.3V/(cT₂)).
2. Per band: L₂ = L₁ − R′ + 10 log10(S/A₂).
3. Add the A-weighting per band: 125 Hz −16.1, 250 −8.6, 500 −3.2, 1k 0, 2k +1.2, 4k +1.0 dB.
4. Energy sum: L_A = 10 log10 Σ 10^((L₂ + K_A)/10).

**Check:** the total is a little above the largest weighted band. Never add dB arithmetically.

**Example:** two bands only: 250 Hz with L₁ = 80, R′ = 45, T₂ = 0.8 s; 1 kHz with L₁ = 78, R′ = 55, T₂ = 0.6 s; wall 12 m², room 40 m³. A₂ = 8.0 and 10.67 m²; L₂ = 80 − 45 + 1.76 = 36.8 dB and 78 − 55 + 0.51 = 23.5 dB; weighted 28.2 and 23.5 dB(A); L_A = 10 log10(10^2.82 + 10^2.35) = 29.4 dB(A).

## How to solve: full chain from a machine's sound power to the room next door
type: recipe
keywords: sound power level to receiving room, L_W, reverberant level, chain, source room, wall, receiving room, diffuse field, machine noise next door
source: Lecture 12 §15; toolkit T18 block H

**Recognise it by:** "a machine with sound power level L_W in room 1 (V₁, T₁); wall S, R; room 2 (V₂, T₂): level in room 2?"

**Steps:**
1. A₁ = 55.3·V₁/(c·T₁).
2. Reverberant level in room 1: L₁ = L_W + 10 log10(4/A₁) (diffuse field, far from the source).
3. A₂ = 55.3·V₂/(c·T₂).
4. L₂ = L₁ − R + 10 log10(S/A₂).

**Check:** L₁ is usually a few dB below L_W in an ordinary room.

**Example:** L_W = 95 dB, room 1: 150 m³, T₁ = 1.0 s → A₁ = 24.2 m², L₁ = 95 + 10 log10(4/24.2) = 87.2 dB. Wall 10 m², R = 42 dB; room 2: 45 m³, T₂ = 0.5 s → A₂ = 14.5 m², L₂ = 87.2 − 42 + 10 log10(10/14.5) = 43.6 dB.

## Composite wall: door, window or other weak element (resulting R)
type: formula
keywords: composite wall, multi-element partition, resulting sound reduction index, R_res, wall with door, wall with window, area-weighted tau, weakest element
source: Lecture 12 §5; toolkit T15 block C

**Use when:** a partition made of several elements (wall + door, wall + window) with areas S_i and R_i.

**Formula:** $\tau_{\rm res}=\dfrac1S\sum_iS_i\tau_i$, $R_{\rm res}=-10\log_{10}\Big(\dfrac1S\sum_iS_i\,10^{-R_i/10}\Big)$, $S=\sum S_i$
(plain: Rres = -10*log10(sum(S.*10.^(-R/10))/sum(S)))

**Rules of thumb:** the weak element dominates. Improve the weak element, not the strong one.

**Traps:** never area-average the dB values. Subtract the door/window area from the wall area if the total is given.

**Example:** 15 m² partition: 13.5 m² wall at 50 dB plus a 1.5 m² door at 30 dB: τ_res = (13.5·10⁻⁵ + 1.5·10⁻³)/15 = 1.09·10⁻⁴ → R_res = 39.6 dB (area-averaging dB would wrongly give 48 dB). Door improved to 40 dB → 47.2 dB; wall improved to 60 dB instead → only 40.0 dB.

## How to solve: minimum R of a window or door for a target total
type: recipe
keywords: required R of window, minimum sound reduction index, door needed, element R from total, solve for unknown element, target R, window in a wall
source: Week 12 sheet P3; toolkit T15 blocks C2, D; old exam type (window in a wall)

**Recognise it by:** "the total wall must reach R_target (or measured R_res); the wall part has R_wall; a window of area S_w is inserted: minimum R of the window?"

**Steps:**
1. Wall-part area S_wall = S_total − S_w.
2. Allowed total transmitted: S_total·10^(−R_target/10).
3. Subtract the wall part: S_wall·10^(−R_wall/10).
4. Window: τ_w = (step 2 − step 3)/S_w; R_w = −10 log10 τ_w.

**Check:** R_w is below R_target (a small element may be worse than the target) but not by much if the wall already uses a large share of the allowed τ. If step 2 − step 3 ≤ 0, the target is impossible.

**Example:** 30 m² façade must reach 45 dB; the wall construction is 50 dB; a 3 m² window: τ_w = (30·10⁻⁴·⁵ − 27·10⁻⁵)/3 = (9.49 − 2.70)·10⁻⁴/3 = 2.26·10⁻⁴ → R_w = 36.5 dB.

**MATLAB:** `Rw = -10*log10((S*10^(-Rt/10) - (S-Sw)*10^(-Rwall/10))/Sw)`

## Leaks, cracks and apertures
type: formula
keywords: leak, crack, gap, aperture, slit, keyhole, door seal, tau = 1, upper limit, open area, high frequencies leakage
source: Lecture 12 §5; toolkit T15 block C

**Formula:** an aperture has τ ≈ 1: $R_{\rm res}\approx-10\log_{10}\Big(\dfrac{(S-S_{\rm ap})10^{-R/10}+S_{\rm ap}}{S}\Big)\le-10\log_{10}\dfrac{S_{\rm ap}}{S}$
(plain: Rres = -10*log10(((S-Sap)*10^(-R/10) + Sap)/S); cap = -10*log10(Sap/S))

**Rules of thumb:** the open-area fraction alone caps the insulation: S_ap/S = 10⁻⁴ → at most 40 dB, whatever the wall. Leaks hurt the **high frequencies first and most** (the wall's R rises with frequency, the hole stays at 0 dB). Door seals matter more than door mass.

**Traps:** the τ = 1 aperture is the course's approximation (a real narrow slit can resonate).

**Example:** 12 m² wall at 55 dB with a 2 m × 1 mm gap (S_ap = 2·10⁻³ m²): R_res = 37.7 dB; the cap alone is −10 log10(2·10⁻³/12) = 37.8 dB. A 30 dB wall with a 10⁻³ fraction gap keeps 27.0 dB, a 50 dB wall drops to 30.0 dB: the leak costs most where the wall is best.

## Mass law, normal incidence: R0 of a single wall
type: formula
keywords: mass law, transmission loss, sound reduction index, R0, single wall, surface mass, 6 dB per octave, limp wall, normal incidence, 42.4
source: Lecture 12 §6; toolkit T15 block A

**Use when:** a single limp wall below its critical frequency, normal incidence. Between rooms use field incidence (R₀ − 5 dB).

**Formula:** $R_0=10\log_{10}\Big[1+\Big(\dfrac{\omega m}{2\rho c}\Big)^2\Big]\approx20\log_{10}\dfrac{\omega m}{2\rho c}=20\log_{10}(fm)-42.4$ dB
(plain: R0 = 20*log10(2*pi*f*m/(2*rho*c)))

**Symbols:** m = surface mass in **kg/m²** (density × thickness); f in Hz; ρc = 411.6 Pa·s/m (ρ = 1.2, c = 343). The "2" is the air on both sides.

**Rules of thumb:** doubling the mass or the frequency adds 6 dB. The slide rounds the constant to −43; exactly −42.35 with ρc = 411.6.

**Traps:** m is per area, not the density or total mass. Not valid near or above f_c (coincidence).

**Example:** 12 kg/m² board at 500 Hz: R₀ = 20 log10(2π·500·12/823.2) = 33.2 dB; at 1 kHz 39.2 dB; 24 kg/m² at 500 Hz also 39.2 dB.

**MATLAB:** `R0 = 20*log10(2*pi*f*m/(2*1.2*343))`

## Field and random incidence: R_field = R0 − 5 dB
type: formula
keywords: field incidence, random incidence, diffuse incidence, diffuse sound field, Paris formula, R0 minus 5, R0 minus 10, 78 degrees, oblique incidence transmission loss
source: Lecture 12 §9; toolkit T18 block D; old exam type (diffuse vs normal)

**Use when:** the wall sits between two rooms (sound from all directions).

**Formula:** random incidence $R_{\rm random}=R_0-10\log_{10}(0.23R_0)$; field incidence $R_{\rm field}=R_0-5$ dB
(plain: Rfield = R0 - 5; Rrandom = R0 - 10*log10(0.23*R0))

**Rules of thumb:** oblique waves pass more easily, so diffuse incidence is **worse** than normal incidence. Pure random incidence (integrating to 90°) is 8–11 dB under R₀ for R₀ = 30–60 dB but too pessimistic for finite walls (grazing-incidence artefact). Field incidence ≈ integrating to about 78°, matches measurements: **use R₀ − 5 dB** (the exam standard: "about 5 dB lower than normal incidence").

**Traps:** direction: lower, not higher. "15 dB lower" is a distractor.

**Example:** R₀ = 60 dB → field 55 dB, random 60 − 10 log10(13.8) = 48.6 dB. A 20 kg/m² wall at 250 Hz: R₀ = 31.6 dB, field 26.6 dB.

## Critical frequency of a plate (coincidence)
type: formula
keywords: critical frequency, coincidence frequency, f_c, bending stiffness, bending wave equals sound speed, thickness, plate, wall, glass, concrete, gypsum, fc proportional 1/h
source: Lecture 12 §7; toolkit T15 block E

**Use when:** the frequency where bending waves in a wall travel as fast as sound in air; the coincidence dip.

**Formula:** $f_c=\dfrac{c^2}{2\pi}\sqrt{\dfrac{m}{B}}=\dfrac{c^2}{2\pi h}\sqrt{\dfrac{12\rho_M(1-\nu^2)}{E}}\approx\dfrac{c^2}{1.8\,c_Lh}$, $B=\dfrac{Eh^3}{12(1-\nu^2)}$, $m=\rho_Mh$
(plain: fc = c^2/(2*pi)*sqrt(m/B))

**Symbols:** E Young's modulus (Pa); ρ_M material density (kg/m³); ν Poisson's ratio; h thickness (m); c = 343 m/s; bending speed c_B = c·√(f/f_c).

**Rules of thumb:** **f_c ∝ 1/h**: thicker → lower f_c (stiffness grows as h³, mass only as h). f_c·h (Hz·m): steel 12.3, glass 12.6, dense concrete 18.9, gypsum 25.6. Below f_c an infinite plate does not radiate its free bending waves; above f_c it radiates very efficiently.

**Traps:** a loss factor given in the question does not change f_c (distractor).

**Example:** concrete E = 2.6·10¹⁰ Pa, ρ_M = 2300, ν = 0.2: f_c·h = 18.90 Hz·m → 12 cm: 157.5 Hz; 18 cm: 105.0 Hz (thicker by 50 % → f_c down 52.5 Hz). 6 mm glass ≈ 12.6/0.006 = 2.1 kHz.

**MATLAB:** `B = E*h^3/(12*(1-nu^2)); fc = 343^2/(2*pi)*sqrt(rhoM*h/B)`

## How to solve: change of f_c with thickness, and stacked plates
type: recipe
keywords: thicker wall critical frequency, change in fc, stacking plates, two plates stacked, double thickness, laminated, loose layers, gypsum boards stacked
source: Lecture 12 §11; toolkit T15 block E; old exam types (thicker concrete, stacked plates)

**Recognise it by:** "the wall thickness goes from h₁ to h₂: change in f_c?" or "two identical plates with f_c are stacked: new f_c?"

**Steps:**
1. Thickness change of one homogeneous plate: f_c₂ = f_c₁·h₁/h₂ (or compute both with the formula); Δf_c = f_c₂ − f_c₁ (negative when thicker).
2. n **loose stacked layers** (bending independently): B → nB and m → nm, so **f_c unchanged**.
3. One plate of **double thickness** (bonded through): B → 8B, m → 2m, so **f_c halves**.

**Check:** thicker must give lower f_c. For stacking, the "f_c/2" option is the trap.

**Example:** a plate with f_c = 2500 Hz: two loose layers → 2500 Hz; one plate twice as thick → 1250 Hz. Concrete 12 → 18 cm: 157.5 → 105.0 Hz, Δ = −52.5 Hz.

## Thick or stacked: designing single walls with f_c in mind
type: concept
keywords: lightweight wall, heavy wall, gypsum board thickness, stacking boards, coincidence dip in speech range, Rw lightweight, heavy concrete wall, layered boards
source: Lecture 12 §11

- **Heavy wall** (e.g. 300 mm concrete): f_c is already below 100 Hz, so more thickness just adds mass and R rises everywhere. Thicker is better.
- **Lightweight wall** (gypsum): f_c ∝ 1/h, so a thicker board pulls its coincidence dip **down into the middle of the range**, where it does the most harm. 12.5 → 25 → 50 mm boards: the 50 mm board's dip lands near 600 Hz and R_w is only 32 dB.
- **Stacking loose layers** keeps f_c: four 12.5 mm boards keep the dip near 2.5 kHz and give R_w = 39 dB against 32 for one 50 mm board of the same mass.
- Rule: get the mass from several thin layers, not one thick one. Same mass law, but the coincidence dip stays high.
- Rubber (limp, no bending stiffness) follows the mass law best; steel and concrete of the same surface mass dip at their own f_c: "the mass law is not enough".

## Coincidence at oblique incidence and the wall impedance
type: formula
keywords: coincidence, oblique incidence, trace speed, coincidence frequency at angle, sin squared theta, grazing incidence, wall impedance, angle-dependent transmission
source: Lecture 12 §8

**Formula:** trace speed c/sin θ; coincidence when c_B = c/sin θ: $f_{co}=\dfrac{f_c}{\sin^2\theta}\ge f_c$
(plain: fco = fc/sin(theta)^2)

**Wall impedance:** $Z_s=j\omega m\big[1-(f/f_c)^2\sin^4\theta\big]$ + loss (η × stiffness part); $R(\theta)=R_0+20\log\cos\theta+20\log\big|1-(f/f_c)^2\sin^4\theta\big|$.

**Rules of thumb:** at coincidence mass and bending stiffness cancel; only the damping η is left and the wall is almost transparent at that angle. f_c is the **lowest** coincidence frequency, reached at grazing incidence (θ = 90°). Above coincidence R rises 18 dB/octave at a fixed angle (stiffness controlled).

**Traps:** f_c/sin²θ, not f_c·sin²θ: the angle dip is above f_c.

**Example:** f_c = 2000 Hz: at 30° the dip is at 2000/0.25 = 8000 Hz; at 60° at 2000/0.75 = 2667 Hz.

## Single wall above f_c: resonant transmission and the general model
type: formula
keywords: above critical frequency, resonant transmission, forced transmission, loss factor, damping, 9 dB per octave, coincidence dip, single wall model, eta
source: Lecture 12 §10; toolkit T15 block E

**Use when:** R of a single wall at or above f_c (or the whole curve).

| Range | Formula | Set by |
|---|---|---|
| f < f_c, forced | R ≈ R₀ + 20 log|1 − (f/f_c)²| − 5 dB | mass, falling into the dip near f_c |
| f ≥ f_c, resonant | R ≈ R₀ + 10 log10(2ηf/(πf_c)) | mass **and damping** |
| upper limit | R ≤ 20 log10(ρ_M c_L/(2ρc)) − 5 dB | thick-wall limit |

(plain: R = R0 + 10*log10(2*eta*f/(pi*fc)))

**Rules of thumb:** above f_c: R₀ climbs 6 dB/octave plus 10 log f adds 3 → **9 dB/octave**. At f_c the resonant formula sits 10 log10(2η/π) below R₀ (−19 dB for η = 0.02, −22 dB for η = 0.01). Doubling η adds 3 dB above f_c. Below f_c the forced field carries the sound (the resonant field is larger but radiates badly); above f_c the resonant field takes over.

**Example:** 15 cm concrete (m = 345 kg/m², f_c = 126 Hz, η = 0.01) at 1 kHz: R₀ = 68.4 dB; R = 68.4 + 10 log10(2·0.01·1000/(π·126)) = 68.4 − 13.0 = 55.4 dB.

## The four regions of a real single wall
type: concept
keywords: four regions, stiffness controlled, resonance controlled, mass controlled, coincidence region, damping controlled, panel modes, single wall frequency regions
source: Lecture 12 §10 (slide 47)

- **I. Stiffness controlled:** below the first panel mode; R falls with frequency.
- **II. Resonance controlled:** the low panel modes (f₁₁, …) give dips.
- **III. Mass controlled:** the mass law, +6 dB per octave (minus 5 dB for field incidence).
- **IV. Coincidence region:** around and above f_c; damping controlled: more damping makes the dip shallower; above f_c R rises about 9 dB/octave.
- Ignoring coincidence overestimates a concrete wall above f_c by about 10 dB.

## Thick-wall upper limit of R
type: formula
keywords: upper limit, thick wall, characteristic impedance of wall, R maximum, longitudinal waves in wall, 68 80 94 dB, wood concrete steel
source: Lecture 12 §6; toolkit T18 block E

**Formula:** $R_{N,\max}=20\log_{10}\dfrac{\rho_Mc_L}{2\rho c}$ (normal incidence; subtract 5 dB for field incidence); crossover where thickness stops being small: $f_h=c_L/(2\pi h)$
(plain: Rmax = 20*log10(rhoM*cL/(2*411.6)))

**Rules of thumb:** about **68 dB wood, 80 dB concrete, 94 dB steel**. No single homogeneous wall gets past its own characteristic impedance against the air's, whatever the thickness. Below the limit a thick wall's R oscillates (longitudinal waves inside: R_N = 10 log[cos²(k_m h) + ¼(Z₀/Z_m + Z_m/Z₀)² sin²(k_m h)]).

**Example:** concrete ρ_M = 2300, c_L = √(2.6·10¹⁰/2300) = 3362 m/s: 20 log10(2300·3362/823.2) = 79.5 dB; field 74.5 dB. f_h for 20 cm: 3362/(2π·0.2) = 2.68 kHz.

## Double wall: mass-air-mass resonance f0 and the frequency f_d
type: formula
keywords: double wall, double leaf, mass-air-mass resonance, f0, cavity, air gap, f_d, c/(2 pi d), double glazing, two leaves, lightweight wall
source: Lecture 12 §12; toolkit T15 block F

**Formula:** $f_0=\dfrac{c}{2\pi}\sqrt{\dfrac{\rho}{d}\Big(\dfrac1{m_1}+\dfrac1{m_2}\Big)}$, $f_d=\dfrac{c}{2\pi d}$ (kd = 1)
(plain: f0 = c/(2*pi)*sqrt(rho/d*(1/m1+1/m2)); fd = c/(2*pi*d))

**Symbols:** m₁, m₂ surface masses of the leaves (kg/m²); d cavity depth (m); ρ = 1.2, c = 343. The cavity is an air spring of stiffness ρc²/d per area.

**Rules of thumb:** f₀ is the minimum of R (the leaves bounce on the air spring), like a membrane absorber with a second mass instead of a rigid wall. f_d is just where the two high-frequency asymptotes meet (no physical meaning of its own). Cavity resonances at d = nλ/2 also give dips; porous absorber in the cavity damps them.

**Traps:** put f₀ **below** the range of interest; near f₀ the double wall is worse than a single wall of the same total mass.

**Example:** m₁ = 10, m₂ = 20 kg/m², d = 75 mm: f₀ = (343/2π)√(16·0.15) = 84.6 Hz; f_d = 343/(2π·0.075) = 728 Hz.

## How to solve: R of a double wall and its gain over one leaf of the same mass
type: recipe
keywords: double wall insulation, R1 + R2 + 6, R1 + R2 + 20 log 2kd, 18 dB per octave, 12 dB per octave, double vs single wall, boards apart vs together, improvement in dB
source: Lecture 12 §12; toolkit T15 block F, T18 block F; old exam type (double gypsum wall)

**Recognise it by:** "two leaves m₁, m₂ with gap d: R at f? / how much better than the leaves mounted together?"

**Steps:**
1. f₀ and f_d (formula card). Decide the range of f.
2. Single-leaf values (field mass law if the question says so): R₁ = 20 log10(ωm₁/(2ρc)) − 5, R₂ likewise.
3. R of the double wall:
   - f < f₀: one wall of m₁ + m₂: R = 20 log10(ω(m₁+m₂)/(2ρc)) − 5 (6 dB/oct). At f₀ it is even worse.
   - f₀ < f < f_d: R = R₁ + R₂ + 20 log10(2kd), k = 2πf/c (18 dB/oct).
   - f > f_d: R = R₁ + R₂ + 6 dB (12 dB/oct).
4. Gain = R_double − R of one leaf with mass m₁ + m₂.

**Check:** the question's instruction on field incidence decides where −5 goes (the official 2024 route applies it to each leaf and once to the single leaf). Follow it.

**Example:** m₁ = 10, m₂ = 20 kg/m², d = 75 mm, field mass law per leaf (f₀ = 84.6 Hz, f_d = 728 Hz). At 63 Hz: below f₀ → 18.2 dB, same as one 30 kg/m² leaf. At 250 Hz: R₁ = 20.6, R₂ = 26.6, 20 log10(2kd) = 6.8 → 44.0 dB vs 30.2 dB single: gain 13.8 dB. At 1 kHz: 32.7 + 38.7 + 6 = 77.3 dB vs 42.2 dB: gain 35.1 dB.

## Double wall design rules
type: concept
keywords: double wall design, cavity absorber, mineral wool, studs, wall ties, structural bridges, asymmetric leaves, different thickness boards, mass-air-mass below range
source: Lecture 12 §12

- **Ideal symmetric double wall:** 6 dB/octave below f₀, a dip at f₀, 18 dB/octave from f₀ to f_d, 12 dB/octave above f_d. Far better than one leaf of the same mass at mid and high frequencies.
- **Put f₀ below the range you care about** (heavier leaves or a deeper cavity). Otherwise the double wall is worse than a single one at low frequency.
- **Fill the cavity with porous absorber** to damp the cavity modes.
- **Use leaves with different f_c** (different thicknesses, asymmetric): the two coincidence dips do not land on top of each other.
- **Avoid rigid connections** (studs, ties) between the leaves: they are structure-borne short-circuits around the air spring.

## Single-number rating R_w (ISO 717-1)
type: recipe
keywords: weighted sound reduction index, R_w, Rw, single number rating, reference curve, unfavourable deviations, 32 dB rule, ISO 717, third-octave bands 100-3150, 500 Hz
source: Lecture 12 §4; Week 12 extra 12; toolkit T18 block C

**Recognise it by:** "find R_w from measured R in 16 third-octave bands" or "how is R_w defined?"

**Steps:**
1. Bands: 16 third octaves 100–3150 Hz (extendable 50–5000 Hz).
2. Reference curve: +9 dB/oct 100–400 Hz, +3 dB/oct 400–1250 Hz, flat to 3150 Hz. In its "52" position: 33, 36, 39, 42, 45, 48, 51, **52**, 53, 54, 55, 56, 56, 56, 56, 56.
3. Unfavourable deviation per band = how far the measured R falls **below** the shifted curve (bands above count 0).
4. Shift the curve in 1 dB steps; keep the highest position with a deviation sum **≤ 32 dB**.
5. R_w = the shifted curve's value **at 500 Hz**.

**Check:** the curve's shape lets a wall be weak at low frequency (ear less sensitive). A coincidence dip in the mid range usually limits R_w.

**Example:** if the sum is 29.5 dB with the curve 4 dB below its 52 position and 37 dB at 3 dB below, R_w = 52 − 4 = 48 dB.

## Impact sound: L_n, L_n,w and the Danish classes
type: formula
keywords: impact sound, tapping machine, normalised impact sound pressure level, L_n, Ln, L'n,w, A0 = 10 m2, floor, footsteps, carpet, DS 490, sound classes, R'w requirements
source: Lecture 12 §4; toolkit T15 block G

**Formula:** $L_n=L_2+10\log_{10}\dfrac{A_2}{A_0}$, $A_0=10$ m²
(plain: Ln = L2 + 10*log10(A2/10))

**Symbols:** L₂ level in the room below with a standard tapping machine above (five 500 g hammers, 40 mm fall, 10 taps/s); A₂ absorption area of the receiving room.

**Rules of thumb:** **lower is better** (opposite of R). A soft floor covering (carpet) kills the hammers' high frequencies. L_n,w: falling reference curve (flat to 315 Hz, −3 dB/oct to 1 kHz, −9 dB/oct above), unfavourable deviations are where L_n is **above** the curve, same 32 dB rule, read at 500 Hz.

| DS 490 class | Satisfied | R′_w | L′_n,w | Noise |
|---|---|---|---|---|
| A | > 90 % | ≥ 63 dB | ≤ 43 dB | ≤ 20 dB |
| B | 70–85 % | ≥ 58 dB | ≤ 48 dB | ≤ 25 dB |
| C (usual new dwellings) | 50–65 % | ≥ 55 dB | ≤ 53 dB | ≤ 30 dB |
| D | 30–45 % | ≥ 50 dB | ≤ 58 dB | ≤ 35 dB |

**Example:** L₂ = 62 dB in a 40 m³ room with T = 0.7 s: A₂ = 0.161·40/0.7 = 9.2 m², L_n = 62 + 10 log10(0.92) = 61.6 dB.

## Flanking transmission: apparent R′
type: formula
keywords: flanking, flanking transmission, apparent sound reduction index, R prime, flanking paths, floor ceiling facade, building acoustics, twelve paths
source: Lecture 12 §13; toolkit T15 block G

**Formula:** $R'=-10\log_{10}\Big(10^{-R/10}+\sum_i10^{-R_{F,i}/10}\Big)$
(plain: Rp = -10*log10(10^(-R/10) + sum(10.^(-RF/10))))

**Symbols:** R direct path through the partition; R_F,i flanking paths, each referred to the power on the partition. A wall has 12 flanking paths (3 per flanking surface × 4 surfaces).

**Rules of thumb:** same weakest-link logic as composite walls: even flanking paths better than the wall cost a few dB. Building requirements are on R′_w (with flanking).

**Example:** wall R = 58 dB, three flanking paths at 64 dB and one at 60 dB: R′ = −10 log10(10^−5.8 + 3·10^−6.4 + 10^−6.0) = 54.2 dB.

## Machine enclosure: ΔL = R + 10 log α
type: formula
keywords: enclosure, machine enclosure, hood, insertion loss of enclosure, absorption inside, lined enclosure, alpha inside
source: Lecture 12 §13; toolkit T18 block G

**Formula:** $\Delta L=R+10\log_{10}\alpha$ (α = absorption coefficient inside the enclosure, diffuse field inside)
(plain: dL = R + 10*log10(alpha))

**Rules of thumb:** both the panel R **and** the inside absorption matter. An unlined box (α = 0.05) loses 13 dB of its R: line it.

**Example:** panels R = 35 dB: unlined α = 0.1 → ΔL = 25.0 dB; lined α = 0.6 → 32.8 dB.

## How to solve: factory windows radiating outdoors (with background and absorption)
type: recipe
keywords: factory noise, windows to outside, half space, point source on facade, 8 pi r^2, required window R, background noise subtraction, ceiling absorption, noise limit outside
source: Week 12 sheet P2; toolkit T18 block B

**Recognise it by:** "hall with L₁ inside, windows S with R, observation point at r outside measures L, limit L_lim; ceiling absorption is added; which R do the new windows need?"

**Steps:**
1. Window path outside: L₂ = L₁ − R − 10 log10(8πr²/S) (diffuse inside, point source on the façade radiating into a half-space, Q = 2).
2. Background: L_bg = 10 log10(10^(L_meas/10) − 10^(L₂/10)) (it stays after the change).
3. Allowed from the windows: L₂,new = 10 log10(10^(L_lim/10) − 10^(L_bg/10)); needed drop ΔL = L₂ − L₂,new.
4. Ceiling: A_old = 55.3V/(cT); A_new = A_old + S_ceil(α_new − α_old) (add the **change**); inside drop 10 log10(A_new/A_old).
5. R_new = R + (ΔL − ceiling drop).

**Check:** forgetting the background makes the needed drop look tiny. Adding S_ceil·α_new instead of the change overestimates A.

**Example (step 1 only):** L₁ = 92 dB, windows 20 m² with R = 25 dB, r = 50 m: L₂ = 92 − 25 − 10 log10(8π·2500/20) = 67 − 35.0 = 32.0 dB.

## Traps in sound insulation (Lecture 12)
type: trap
keywords: insulation traps, partition area, receiving room absorption, dB averaging, kg/m2, normal vs field incidence, fc thickness, stacked plates, coincidence angle, double wall below f0, Ln lower better, Rw at 500 Hz
source: Lecture 12 §14

- **S in 10 log(S/A₂) is the partition area**, not the room's surface; A₂ is the **receiving** room's absorption.
- **Combine through τ, never by averaging dB** (a 44 dB wall with a 26 dB door, 10 % area: 35.4 dB, not 42 dB).
- **m is mass per area** (kg/m²) = density × thickness (one official solution writes kg/m³: a typo).
- **Normal vs field incidence:** R₀ is normal; between rooms R₀ − 5. Diffuse is lower, not higher.
- **f_c goes down when the wall gets thicker** (∝ 1/h). Stacked loose layers keep f_c; one double-thick plate halves it.
- **Coincidence at angle θ is above f_c**: f_c/sin²θ.
- **Below f₀ a double wall equals one wall of m₁ + m₂**, and near f₀ it is worse.
- **R high is good; L_n high is bad.** Unfavourable deviations: below the curve for R_w, above it for L_n,w.
- **R_w is read at 500 Hz** on the shifted reference curve, not from the measured curve.
- A crack's open-area fraction caps R: 10⁻⁴ → 40 dB, whatever the wall.
- Mass law constant: −42.4 dB exact (slide rounds to −43).
