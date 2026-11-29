---
course: "34840"
course-name: "Fundamentals of Acoustics and Noise Control"
type: exam-prep
date: 2026-11-29
tags: [Acoustics, exam-prep, multiple-choice, old-exams, practice-questions, hearing, vibration, sound-insulation, room-acoustics, absorbers]
---
# MC Bank — 34840

> [!abstract] How to use this bank
> Part 2 of the exam is 15 multiple-choice questions with four options each (about 60 % of the written exam). This note has every official question from 2022, 2023 and 2024 (Part A, 45 questions, in exam order) and 58 made-up questions in the same style, lecture by lecture (Part B).
> 1. Read the question and the four options. Cover the answer box.
> 2. Pick a letter, and if it is a calculation, do it on paper (or in MATLAB) first.
> 3. Then open the collapsed **Answer** box. It gives the letter, the reasoning with the numbers in, and the tempting wrong option ("Trap").
>
> **Legend:** **[Official 2022 Q4]** = question 4 of the 2022 exam, options exactly as printed. **[Made up, L6]** = written for this bank from Lecture 6, distractors built from the typical mistakes.
>
> Constants used everywhere (as printed on the exam papers): $\rho=1.2$ kg/m³, $c=343$ m/s, $\rho c=411.6$ Pa·s/m, $p_0=20$ µPa, $g=9.81$ m/s². Every number in this note was recomputed in Python.

Related: [[Old Exams 2022-2024 - Worked]] (part 1 problems and the MC table) · [[Cheat Sheet - 34840]] · [[Exam Day Checklist - 34840]].

> [!note] Letters
> The 2023 and 2024 papers print the options as unlettered bullets. Here they get A–D in the printed order. In the 2022 paper option D of Q6 has no letter printed; it is the fourth option.

---

## Part A — Official questions 2022–2024

### 2022

#### 2022 Q1 — Air bubbles in water **[Official 2022 Q1]**
Underwater construction work for offshore wind turbines makes a lot of noise. A plane wave travels in water towards an area where a large number of air bubbles are constantly emitted from the sea floor. What is the effect of the air bubbles on the plane wave?

- **A)** The plane wave is amplified
- **B)** The air bubbles create a reflection in phase (R > 0)
- **C)** The air bubbles create a reflection in antiphase (R < 0)
- **D)** The air bubbles have no observable effect on the plane wave

> [!success]- Answer
> **C.** Air has an impedance about 3600 times lower than water ($411.6$ vs $1.48\times10^6$ Pa·s/m), so even a little air lowers the impedance of the bubbly region a lot. The wave goes from high to low impedance: $R=(Z_2-Z_1)/(Z_2+Z_1)<0$, a pressure-release reflection in antiphase.
> Trap: **B**, the "any change reflects in phase" reflex. In phase is what you get going from low to high impedance (air onto water or a rigid wall). See [[Lecture 2 - Plane Waves Reflection and Spherical Waves|L2 §4]].

#### 2022 Q2 — Two tuning forks **[Official 2022 Q2]**
Two tuning forks, each played alone and measured over 10 s, give stable pressure amplitudes of 0.18 Pa and 0.14 Pa. Their frequencies are 440.00 Hz and 440.10 Hz. Find the rms pressure over a 10 s measurement when they are played together.

- **A)** 0.141 Pa
- **B)** 0.161 Pa
- **C)** 0.181 Pa
- **D)** 0.228 Pa

> [!success]- Answer
> **B.** The frequencies differ by 0.1 Hz, so the beat period is 10 s: the measurement covers exactly one beat and the cross term averages out. Add mean squares: $p_{rms}=\sqrt{0.18^2/2+0.14^2/2}=0.161$ Pa.
> Trap: **D** (0.228 Pa) is $\sqrt{0.18^2+0.14^2}$, which forgets that the given values are amplitudes (divide by $\sqrt2$). Adding them in phase, $(0.18+0.14)/\sqrt2=0.226$, lands near D too.

#### 2022 Q3 — $L_{eq}$ over 24 h **[Official 2022 Q3]**
A factory machine gives an rms pressure of 0.1 Pa when running. In an 8 h working day it runs 50 % of the time, and it is off for the remaining 16 h of the day. What is the equivalent level over 24 h?

- **A)** 58.4 dB re 20 µPa
- **B)** 66.2 dB re 20 µPa
- **C)** 71.0 dB re 20 µPa
- **D)** 74.0 dB re 20 µPa

> [!success]- Answer
> **B.** 0.1 Pa rms is $20\log(0.1/20\cdot10^{-6})=74.0$ dB. It runs 4 h out of 24: $L_{eq}=74.0+10\log(4/24)=66.2$ dB.
> Trap: **D** is the level while running. **C** (71.0) takes the 50 % but forgets the other 16 hours.

#### 2022 Q4 — Room height from two modes **[Official 2022 Q4]**
A room has natural frequencies $f_{0,1,0}=10$ Hz and $f_{0,2,1}=45$ Hz (index order $n_x,n_y,n_z$). What is its height (z-dimension)?

- **A)** 3 m
- **B)** 4 m
- **C)** 5 m
- **D)** 6 m

> [!success]- Answer
> **B.** $f_{010}=c/(2l_y)=10$ Hz gives $l_y=17.15$ m. Then $45=\frac c2\sqrt{(2/l_y)^2+(1/l_z)^2}$, so $(1/l_z)^2=(90/343)^2-(2/17.15)^2$ and $l_z=4.25$ m. Check: with 4 m, $f_{021}=47.3$ Hz; with 5 m, 39.7 Hz. 4 m is nearest.
> Trap: putting the index on the wrong axis, or forgetting the $(2/l_y)^2$ term (then $l_z=c/90=3.8$ m, still B, but only by luck).
> **Disagreement:** the official solution writes `2/ly^2` instead of `(2/ly)^2` and gets exactly 4.01 m. Wrong formula, same letter.

#### 2022 Q5 — Absorption on the ceiling only **[Official 2022 Q5]**
Room $l_x=10$ m, $l_y=13$ m, $l_z=8$ m. All absorption is on the ceiling, $\alpha=0.8$; all other surfaces have $\alpha=0$. What is the reverberation time?

- **A)** 0.5
- **B)** 1.0
- **C)** 1.6
- **D)** 2.2

> [!success]- Answer
> **C.** $V=1040$ m³, $A=0.8\cdot10\cdot13=104$ m², $T=0.161\cdot1040/104=1.61$ s (also $0.16V/A=1.60$, or $0.161h/\alpha$ directly).
> Trap: none of the wrong options is a standard slip; the thing to notice is that "absorption on the ceiling only" is enough data. Eyring gives 1.47 s, still nearest C. Physically the field is not diffuse with all absorption on one surface, so the real $T$ would be longer than Sabine.

#### 2022 Q6 — Which impedance absorbs least **[Official 2022 Q6]**
Which surface impedance gives the smallest absorption coefficient at normal incidence?

- **A)** Z = 1 N·s/m³
- **B)** Z = 100 N·s/m³
- **C)** Z = 1000 N·s/m³
- **D)** Z = 10000 N·s/m³

> [!success]- Answer
> **A.** $\alpha=1-\left|\frac{Z-\rho c}{Z+\rho c}\right|^2$ with $\rho c=411.6$: 0.010, 0.63, 0.83, 0.15. $Z=1$ is almost a pressure-release surface, $|R|\approx1$.
> Trap: **D** feels like "the hardest surface reflects most". But absorption depends on the mismatch to $\rho c$ in both directions, and 1 is 400 times too small while 10000 is only 24 times too big.

#### 2022 Q7 — ISO 354 reverberation room **[Official 2022 Q7]**
Reverberation chamber, $V=150$ m³. $T_{20}$ empty = 5 s, $T_{20}$ with a 9 m² specimen = 2 s. The absorber is 1 cm thick. The absorption of the floor under the specimen can be neglected. What is the measured absorption coefficient of the specimen?

- **A)** 0.5
- **B)** 0.6
- **C)** 0.7
- **D)** 0.8

> [!success]- Answer
> **D.** $\alpha=\frac{0.16V}{S}\left(\frac1{T_2}-\frac1{T_1}\right)=\frac{0.16\cdot150}{9}(0.5-0.2)=0.80$.
> Trap: the 1 cm thickness is there to tempt you into a λ/4 argument. It plays no role.

#### 2022 Q8 — Window in a wall **[Official 2022 Q8]**
A wall of 25 m² (total) must have $R=50$ dB in one third-octave band. The wall construction alone has 55 dB. A 2 m² window goes in. What is the minimum $R$ needed for the window?

- **A)** 30.5 dB
- **B)** 50.0 dB
- **C)** 45.5 dB
- **D)** 40.5 dB

> [!success]- Answer
> **D.** Combine through $\tau$: $25\cdot10^{-5}=23\cdot10^{-5.5}+2\cdot\tau_w$, so $R_w=-10\log\frac{25\cdot10^{-5}-23\cdot10^{-5.5}}{2}=40.5$ dB.
> Trap: **B**, thinking the window must reach the target itself. The 55 dB wall leaves "room" for a weaker window. Never average dB values by area.

#### 2022 Q9 — Two stacked plates **[Official 2022 Q9]**
A thin plate has $f_c=3000$ Hz. Two such plates are stacked on top of each other (loose). The new critical frequency is:

- **A)** 2200 Hz
- **B)** 1500 Hz
- **C)** 3000 Hz
- **D)** 800 Hz

> [!success]- Answer
> **C.** $f_c=\frac{c^2}{2\pi}\sqrt{m/B}$. Loose plates bend separately, so the bending stiffness $B$ doubles and the mass per area $m$ doubles: the ratio is unchanged.
> Trap: **B** (1500 Hz) is what a single, bonded plate of twice the thickness gives ($f_c\propto1/h$). That is the reason to stack gypsum boards instead of using one thick one.

#### 2022 Q10 — Below resonance **[Official 2022 Q10]**
For frequencies below its resonance, a simple mechanical oscillator is said to be:

- **A)** Mass controlled
- **B)** Stiffness controlled
- **C)** Damping controlled
- **D)** Vibration controlled

> [!success]- Answer
> **B.** $Z=r+j(\omega m-s/\omega)$: at low $\omega$ the $s/\omega$ term dominates. Displacement $\approx F/s$.
> Trap: **A** swaps the two ends (mass controlled is above resonance). Damping controls only near resonance.

#### 2022 Q11 — Isolation at 7 Hz **[Official 2022 Q11]**
A 50 kg machine stands on a 50 kg concrete slab. The whole thing is put on four springs and sinks 1 cm (static deflection). Undamped. What is the vibration isolation in dB ($20\log T=-10\log E_{iso}$) at 7 Hz?

- **A)** 0 dB
- **B)** 10 dB
- **C)** 6 dB
- **D)** 3 dB

> [!success]- Answer
> **A.** $f_0\approx0.5/\sqrt{0.01}=5.0$ Hz (exact $\frac1{2\pi}\sqrt{g/\xi_0}=4.98$ Hz). $7/5=1.4\approx\sqrt2$, where $T=1$ for any damping. Undamped: $T=1/|1-1.4^2|=1.04$, i.e. 0.35 dB (0.25 dB with the exact $f_0$): about 0 dB.
> Trap: assuming that anything above $f_0$ already isolates. Isolation only starts at $\sqrt2f_0$. The masses are distractors once you have the deflection.

#### 2022 Q12 — Cochlear map **[Official 2022 Q12]**
How are acoustic signals mapped in the cochlea?

- **A)** The high frequencies are mapped to locations at the base of the cochlea.
- **B)** The low frequencies are mapped to locations at the base of the cochlea.
- **C)** The envelope of an acoustic signal is mapped by the broad auditory filters towards the base of the cochlea.
- **D)** The fine structure of an acoustic signal is detected by the narrow auditory filters towards the base of the cochlea.

> [!success]- Answer
> **A.** The base is narrow and stiff and responds to high frequencies; the apex is wide and floppy and responds to low frequencies.
> Trap: **B**, because the basilar membrane is *narrowest* at the base, which feels like it should be "small = low". C and D invent an envelope / fine-structure split that is not a place map. See [[Lecture 10 - Physiological Acoustics|L10 §3]].

#### 2022 Q13 — Broad filters in sensorineural loss **[Official 2022 Q13]**
What mechanism causes the broader frequency selectivity in people with a sensorineural hearing loss?

- **A)** The auditory filters towards the base are damaged, so people rely on the filters towards the apex, which have a broader response.
- **B)** In a healthy cochlea the stiffness of the basilar membrane falls gradually towards the apex. With a sensorineural loss this gradient is lacking and the stiffness is reduced everywhere, so the filters are broader.
- **C)** Sensorineural hearing loss is characterised by damage to the outer hair cells, which provide frequency-specific amplification and compression. When they are damaged, they lose their frequency selectivity and no longer provide frequency-specific amplification.
- **D)** The auditory nerve fibres are damaged, so the system relies on nerve fibres across a larger area of the basilar membrane, which corresponds to broader selectivity.

> [!success]- Answer
> **C.** The sharp tuning of a living cochlea comes from the outer hair cells' active gain, which works only near the characteristic frequency. Lose the OHCs and only the broad passive tuning is left.
> Trap: **B** sounds mechanical and plausible, but the stiffness gradient is passive and does not change with hearing loss. **D** blames the nerve, which is not the mechanism of broad filters.

#### 2022 Q14 — 850 Hz + 900 Hz **[Official 2022 Q14]**
Two pure tones, 900 Hz and 850 Hz, each at 50 dB SPL, are presented together to a normal-hearing listener. Which statement is true (rectangular auditory filters)?

- **A)** The two tones fall within a single auditory filter and are perceived as a single tone that fluctuates at a rate of 50 Hz.
- **B)** The two tones fall within separate auditory filters and are perceived as two separate tones.
- **C)** The non-linearities of the middle ear produce non-linear distortions.
- **D)** A combination tone of 950 Hz is produced with an approximate level of 25 dB.

> [!success]- Answer
> **A.** ERB at 875 Hz $=24.7(4.37\cdot0.875+1)=119$ Hz, wider than the 50 Hz spacing: one filter, heard as one tone beating at $f_2-f_1=50$ Hz.
> Trap: **D**. 950 Hz is $2f_2-f_1$. The strong cubic difference tone is $2f_1-f_2=800$ Hz, below the lower tone. **C** is wrong too: the nonlinearity is in the cochlea (OHCs), not the middle ear.

#### 2022 Q15 — Designing masking experiments **[Official 2022 Q15]**
Spectral masking experiments are used to measure auditory filter shapes. Which statement is true?

- **A)** With low-pass noise as masker, the measured filter shape does not depend on the masker level.
- **B)** The estimated filter bandwidth does not depend on the target tone's frequency.
- **C)** The masking curves directly give the filter shape, no transformation needed.
- **D)** Notched noise is often preferred as masker, to avoid the target being detected through a neighbouring auditory filter where the SNR is higher.

> [!success]- Answer
> **D.** With noise on one side only, the listener uses a filter shifted away from the noise (off-frequency listening). Noise on both sides (a notch around the tone) punishes any shift.
> Trap: **A** looks harmless, but filter shape depends on level. **B** is false: bandwidth grows with frequency (ERB formula). **C** is false: masking curves must be transformed into a filter shape. See [[Lecture 9 - Hearing - Frequency Selectivity and Masking|L9 §5]].

### 2023

#### 2023 Q1 — Two uncorrelated sources **[Official 2023 Q1]**
Two uncorrelated noise sources each give 10 dB SPL when driven alone. What happens when both run at once?

- **A)** The squared rms pressures are added, total SPL is 13 dB
- **B)** As the sources are uncorrelated, the sound pressure stays the same, total SPL is 10 dB
- **C)** The rms pressures are added, total SPL is 16 dB
- **D)** For uncorrelated sources the SPL values are added, total SPL is 20 dB

> [!success]- Answer
> **A.** Uncorrelated signals add as mean squares: $10+10\log2=13.0$ dB.
> Trap: **C** (+6 dB) is the coherent, in-phase sum. **D** adds dB values, which is never right.

#### 2023 Q2 — Very close to a monopole **[Official 2023 Q2]**
What is the correct description of the sound field very close to a monopole?

- **A)** The sound field is similar to a plane wave
- **B)** The sound pressure is attenuated with distance as 1/r, but the particle velocity decays slower
- **C)** The pressure and particle velocity are in antiphase (180 degrees)
- **D)** The sound pressure is attenuated with distance as 1/r, but the particle velocity decays faster

> [!success]- Answer
> **D.** $|p|\propto1/r$ everywhere, but $u=\frac{p}{\rho c}\left(1+\frac1{jkr}\right)$: close to the source the $1/(jkr)$ term gives $u\propto1/r^2$.
> Trap: **A** describes the *far* field. **C**: in the near field the phase approaches 90°, not 180°. **B** has the direction backwards.

#### 2023 Q3 — Mode in the 50 Hz third octave **[Official 2023 Q3]**
Room 7.2 m (x) × 5.4 m (y) × 3.0 m (z). Source in one corner, microphone in the opposite corner. The 50 Hz third-octave band is 5 dB above its neighbours. Which mode $(n_x,n_y,n_z)$ is responsible?

- **A)** (1,0,0)
- **B)** (0,1,0)
- **C)** (1,1,0)
- **D)** (2,0,0)

> [!success]- Answer
> **D.** Band edges $50/2^{1/6}=44.5$ Hz to $50\cdot2^{1/6}=56.1$ Hz. $f=\frac c2\sqrt{\dots}$: (1,0,0) 23.8, (0,1,0) 31.8, (1,1,0) 39.7, (2,0,0) 47.6 Hz. Only (2,0,0) is inside the band. (Corners see every mode, so the positions do not exclude any.)
> Trap: **C**, the "highest-looking" option, but 39.7 Hz belongs to the 40 Hz band.
> Note: the official solution numbers this question 4 and the dipole question 3; the content is the same.

#### 2023 Q4 — What characterises a dipole **[Official 2023 Q4]**
- **A)** The dipole is a very effective source as it has two internal sources that increase the radiation efficiency.
- **B)** A dipole is a mathematical model for directive sources, but has limited use in practice.
- **C)** A dipole is a very inefficient source as it has two internal sources that cancel out, especially at the higher frequencies.
- **D)** A dipole is a very inefficient source as it has two internal sources that cancel out, especially at the lower frequencies.

> [!success]- Answer
> **D.** Two antiphase monopoles close together cancel when the wavelength is long compared with their spacing ($kh\ll1$). Power $\propto k^4$: +12 dB per octave, very poor at low frequencies (an unbaffled loudspeaker).
> Trap: **C** has the frequency backwards. At high frequency the path difference becomes comparable to λ and the cancellation stops. **B** is false: unbaffled drivers and vibrating thin plates are dipoles.

#### 2023 Q5 — α of floor and walls **[Official 2023 Q5]**
Rectangular room $6\times7\times3$ m (length × width × height). Ceiling $\alpha=0.8$ at 4 kHz. Walls and floor have the same, unknown material. Measured $T=0.44$ s at 4 kHz. What is α of the floor and walls?

- **A)** 0.1
- **B)** 0.3
- **C)** 0.5
- **D)** 0.7

> [!success]- Answer
> **A.** $V=126$ m³, $A=0.161\cdot126/0.44=46.1$ m². Ceiling: $0.8\cdot42=33.6$ m². Left for floor + walls: 12.5 m² over $42+2(18+21)=120$ m², so $\alpha=0.10$.
> Trap: **B**. Forgetting to subtract the ceiling gives $46.1/120=0.38$; dividing by the total surface gives 0.28. Both point at 0.3.

#### 2023 Q6 — Membrane absorber **[Official 2023 Q6]**
A membrane absorber has a membrane of 2.1 kg/m² and a cavity depth of 0.1 m. At what frequency does it resonate?

- **A)** 100 Hz
- **B)** 110 Hz
- **C)** 120 Hz
- **D)** 130 Hz

> [!success]- Answer
> **D.** $f=\frac1{2\pi}\sqrt{\frac{\rho c^2}{md}}=\frac1{2\pi}\sqrt{\frac{1.2\cdot343^2}{2.1\cdot0.1}}=130.5$ Hz (rule of thumb $60/\sqrt{md}=131$ Hz).
> Trap: none of the wrong options is a standard slip; the danger is using a panel *density* instead of mass per area.

#### 2023 Q7 — SPL from sound power in a room **[Official 2023 Q7]**
Room volume 200 m³. A source with $L_W=75$ dB is at (1, 1, 1.7) m; the receiver at (3, 8, 1.2) m, where $T=1$ s. $Q=1$. What is the SPL at the receiver?

- **A)** 56 dB SPL
- **B)** 66 dB SPL
- **C)** 76 dB SPL
- **D)** 86 dB SPL

> [!success]- Answer
> **B.** $A=0.161\cdot200/1=32.2$ m². Reverberant: $L_p=75+10\log(4/32.2)=65.9$ dB. Distance 7.30 m, direct term $1/(4\pi r^2)=0.0015$ vs $4/A=0.124$: adds 0.05 dB. 66 dB.
> Trap: forgetting the factor 4 gives 59.9 dB, between A and B. The coordinates are almost a distractor: far outside the reverberation distance (0.8 m) position does not matter.

#### 2023 Q8 — Level in the receiving room **[Official 2023 Q8]**
A source room has 80 dB in the 1 kHz third octave. The partition wall is 4 m × 3 m with $R=40$ dB. The receiving room has $T=0.5$ s and $V=60$ m³. What is the SPL in the receiving room?

- **A)** 20.4 dB SPL
- **B)** 32.7 dB SPL
- **C)** 45.8 dB SPL
- **D)** 37.9 dB SPL

> [!success]- Answer
> **D.** $A_2=0.16\cdot60/0.5=19.2$ m² (19.3 with 0.161). $L_2=L_1-R+10\log(S/A_2)=80-40+10\log(12/19.2)=37.96$ dB (37.93 with 0.161): 37.9.
> Trap: flipping the sign of the area term gives 42.0 dB; ignoring it gives 40 dB. Neither is printed, so check the sign: a big receiving-room absorption *lowers* $L_2$.

#### 2023 Q9 — Isolator resonance **[Official 2023 Q9]**
A machine on four springs; machine + structure = 80 kg. Static deflection on the springs: 1.5 cm. What is the resonance frequency?

- **A)** 4.1 Hz
- **B)** 5.7 Hz
- **C)** 2.3 Hz
- **D)** 10.2 Hz

> [!success]- Answer
> **A.** $f_0\approx0.5/\sqrt{\xi_0}=0.5/\sqrt{0.015}=4.08$ Hz (exact $\frac1{2\pi}\sqrt{9.81/0.015}=4.07$ Hz). The mass is not needed.
> Trap: **B** (5.7 Hz) is $\sqrt2f_0$, the frequency where isolation *starts*, not the resonance.

#### 2023 Q10 — Field vs normal incidence **[Official 2023 Q10]**
Which statement about the sound transmission loss of a finite wall is correct? In a diffuse sound field the transmission loss is approximately:

- **A)** equal to that of normal incidence
- **B)** 5 dB higher than that of normal incidence
- **C)** 5 dB lower than that of normal incidence
- **D)** 15 dB lower than that of normal incidence

> [!success]- Answer
> **C.** Field-incidence mass law: $R_{field}\approx R_0-5$ dB. Oblique waves get through more easily (the wall's impedance seen by an oblique wave is lower), so diffuse incidence is worse than normal incidence.
> Trap: **B** gets the direction wrong. **D** is closer to the pure random-incidence formula $R_0-10\log(0.23R_0)$, which is too pessimistic for finite walls.

#### 2023 Q11 — Blocked force of a mass-like source **[Official 2023 Q11]**
A vibration source has free velocity 0.01 m/s (amplitude) and mass 0.1 kg. Its source mobility is that of its mass. What is the complex force at 500 Hz if it is connected to a rigid surface?

- **A)** F = −i N
- **B)** F = i 3.14 N
- **C)** F = i 6.28 N
- **D)** F = 4.34 N

> [!success]- Answer
> **B.** $F=\frac{v_{free}}{Y_S+Y_R}$, rigid receiver $Y_R=0$, mass mobility $Y_S=1/(j\omega M)$: $F=j\omega Mv_{free}=j\cdot2\pi\cdot500\cdot0.1\cdot0.01=j\,3.14$ N.
> Trap: **C** is twice the right value (an extra factor 2). **D** drops the $j$: on a mass the force leads the velocity by 90°, so the answer must be imaginary. **A** has the wrong sign (that would be a spring).

#### 2023 Q12 — The basilar membrane **[Official 2023 Q12]**
How can the basilar membrane be characterised?

- **A)** Its role is to segregate frequencies and it can be thought of as a Fourier transformation.
- **B)** It can be modelled as a series of cascading low-pass filters, with the lowest cutoff frequency at the apex and the highest at the base.
- **C)** Its motion can be described by the wave equation with a constant impedance along the membrane.
- **D)** It is a level-dependent system where soft sounds resonate near the apex and loud sounds by the base.

> [!success]- Answer
> **B.** A travelling wave starts at the base, grows towards its characteristic place and dies quickly beyond it: each section passes lower frequencies on and blocks higher ones, like a chain of low-pass filters with falling cutoff towards the apex.
> Trap: **A** is the "textbook simplification" (the BM is not a Fourier transform: filters overlap, are level dependent, and nonlinear). **C** is wrong because the stiffness, and so the impedance, changes along the membrane. **D** confuses place (frequency) with level.

#### 2023 Q13 — Sensorineural hearing impairment **[Official 2023 Q13]**
Which statement about a sensorineural hearing impairment is correct?

- **A)** It is caused by a blockage of the ear canal and reduces sensitivity to all sounds.
- **B)** It selectively decreases the sensitivity to high-frequency sounds.
- **C)** It leads to a decrease in sensitivity and reduces the amount of amplitude compression in the cochlea.
- **D)** It leads to sharper frequency sensitivity.

> [!success]- Answer
> **C.** Damaged outer hair cells remove the gain for soft sounds (raised threshold) and the compression that comes with it (the cochlea becomes more linear).
> Trap: **A** describes a conductive loss. **B** is often true in practice (age-related loss) but is not what defines it. **D** has the direction wrong: filters get broader.

#### 2023 Q14 — 400 Hz + 600 Hz **[Official 2023 Q14]**
Two pure tones, 400 Hz and 600 Hz, both 50 dB SPL, presented together. Which statement is correct (rectangular filters)?

- **A)** The two tones fall within a single auditory filter and are perceived as a single tone that fluctuates at 200 Hz.
- **B)** The two tones fall within separate auditory filters and are perceived as two separate tones.
- **C)** A combination tone of 800 Hz is produced with an approximate SPL of 25 dB.
- **D)** The upward spread of masking caused by the 400 Hz tone makes the 600 Hz tone almost inaudible.

> [!success]- Answer
> **B.** ERB at 500 Hz $=24.7(4.37\cdot0.5+1)=78.7$ Hz; the tones are 200 Hz apart, so they fall in separate filters.
> Trap: **C**. 800 Hz is $2f_2-f_1$; the cubic difference tone is $2f_1-f_2=200$ Hz. **D**: upward masking is real but two equal 50 dB tones a fifth apart are both clearly heard.

#### 2023 Q15 — Hair cells **[Official 2023 Q15]**
Which statement about the hair cells in the cochlea is correct?

- **A)** The outer hair cells provide level-dependent amplification and are more sensitive to soft sound levels relative to loud sound levels.
- **B)** The outer hair cells provide frequency-dependent amplification and are more sensitive to low frequencies relative to high frequencies.
- **C)** The outer hair cells are positioned outside the cochlea and provide compression to attenuate loud sounds before they reach the inner ear.
- **D)** The density of the outer hair cells varies across the basilar membrane, making the filters sharper at low frequencies and broader at high frequencies.

> [!success]- Answer
> **A.** The OHCs are the cochlear amplifier: large gain for soft sounds, little for loud ones (that is the compression).
> Trap: **C** takes the word "outer" literally; they sit inside the cochlea on the basilar membrane. **D** gives the wrong cause: the change of filter bandwidth with frequency comes from the place map along the membrane, not from a varying OHC density. **B** invents a low-frequency preference.

### 2024

#### 2024 Q1 — Phase between p and u **[Official 2024 Q1]**
A monopole is driven at $f=189$ Hz. What is the absolute phase difference between pressure and particle velocity at 50 cm?

- **A)** 0 degrees
- **B)** 30 degrees
- **C)** 60 degrees
- **D)** 90 degrees

> [!success]- Answer
> **B.** $kr=2\pi\cdot189\cdot0.5/343=1.73$. $u=\frac p{\rho c}(1+\frac1{jkr})$, so the phase is $\arctan(1/kr)=30.0°$.
> Trap: **C** (60°) is $\arctan(kr)$. **A** is the far field, **D** the $kr\to0$ limit.
> **Disagreement:** the official solution prints $\arctan(kr)$ but writes 30°. The number is right, the printed formula is a typo.

#### 2024 Q2 — $L_{eq}$ over 8 h **[Official 2024 Q2]**
A machine runs 15 minutes every hour during the working day and gives 0.05 Pa rms while running. What is $L_{eq}$ over an 8 h work period?

- **A)** 56 dB re 20 µPa
- **B)** 62 dB re 20 µPa
- **C)** 65 dB re 20 µPa
- **D)** 68 dB re 20 µPa

> [!success]- Answer
> **B.** $20\log(0.05/20\cdot10^{-6})=68.0$ dB; on a quarter of the time: $68.0+10\log(1/4)=61.9$ dB.
> Trap: **D** is the level while running. **C** (65) takes half the time, i.e. −3 dB instead of −6 dB.

#### 2024 Q3 — Ideal absorber on Venus **[Official 2024 Q3]**
On Venus: static pressure 9 000 000 Pa, temperature 700 K, density 0.1 g/cm³, speed of sound 500 m/s. What specific impedance (pressure/velocity) should an ideal absorber have at normal incidence?

- **A)** 70 kg/(s·m²)
- **B)** 35000 kg/(s·m²)
- **C)** 50000 kg/(s·m²)
- **D)** 9000000 kg/(s·m²)

> [!success]- Answer
> **C.** An ideal absorber matches the medium: $Z=\rho c$. 0.1 g/cm³ = 100 kg/m³, so $\rho c=100\cdot500=50\,000$ kg/(s·m²).
> Trap: **D** uses the static pressure, which plays no role. **B** looks like the density worked out from the ideal-gas law for CO₂ ($9\cdot10^6/(189\cdot700)\approx68$ kg/m³) times 500, ignoring the density you were given; **A** is close to that density alone.

#### 2024 Q4 — Studio, α for walls and ceiling **[Official 2024 Q4]**
Studio 5 m × 8 m × 3 m (height 3 m). Walls and ceiling get absorbers; the floor stays untreated ($\alpha=0.1$). Target $T=0.4$ s at 500 Hz. What α is needed for the walls and ceiling?

- **A)** 0.2
- **B)** 0.4
- **C)** 0.6
- **D)** 0.8

> [!success]- Answer
> **B.** $A=0.16\cdot120/0.4=48$ m². Floor: $0.1\cdot40=4$ m². Walls + ceiling: $40+2(24+15)=118$ m², so $\alpha=44/118=0.37\approx0.4$.
> Trap: **A**. Dividing by the total surface (158 m²) gives 0.30 or 0.28, which pulls you down. Subtract the known surface first, then divide by the remaining area.

#### 2024 Q5 — Office mode at 57 Hz **[Official 2024 Q5]**
Office 6 m (x) × 9 m (y) × 3 m (z) with a strong mode at 57 Hz. Which mode is most likely responsible? ($c=343$ m/s)

- **A)** (1,0,0)
- **B)** (0,1,0)
- **C)** (1,1,0)
- **D)** (2,0,0)

> [!success]- Answer
> **D.** $f_{200}=2\cdot343/(2\cdot6)=57.2$ Hz. The others: (1,0,0) 28.6, (0,1,0) 19.1, (1,1,0) 34.4 Hz.
> Trap: **B** if you put the index on the 9 m axis: (0,2,0) would be 38.1 Hz, and (0,1,0) is just the lowest mode.

#### 2024 Q6 — Helmholtz volume **[Official 2024 Q6]**
A Helmholtz resonator should absorb at 140 Hz. Neck diameter 5 cm, neck length 2 cm. Neglect the end correction. Required cavity volume?

- **A)** 0.001 m³
- **B)** 0.005 m³
- **C)** 0.01 m³
- **D)** 0.015 m³

> [!success]- Answer
> **D.** $V=\frac{c^2S}{4\pi^2lf_0^2}$ with $S=\pi\cdot0.025^2=1.96\cdot10^{-3}$ m²: $V=0.0149$ m³.
> Trap: **B**. If you add the end correction anyway ($l+0.8d=0.06$ m) you get 0.0050 m³. Using the diameter as the radius gives 0.060 m³ (not printed).

#### 2024 Q7 — Membrane cavity depth **[Official 2024 Q7]**
A membrane absorber should resonate at 350 Hz with a membrane of 0.2 kg/m². Required cavity depth?

- **A)** 2.5 cm
- **B)** 5 cm
- **C)** 10 cm
- **D)** 15 cm

> [!success]- Answer
> **D.** $d=\frac{\rho c^2}{(2\pi f)^2m}=\frac{1.2\cdot343^2}{(2\pi\cdot350)^2\cdot0.2}=0.146$ m ≈ 15 cm.
> Trap: forgetting the $2\pi$ (using $f$ instead of $\omega$) gives 5.8 m, which tells you something is off. Watch metres vs centimetres.

#### 2024 Q8 — Thicker concrete wall **[Official 2024 Q8]**
A concrete wall goes from 10 cm to 15 cm. How much does $f_c$ change? $E=2.6\cdot10^{10}$ N/m², density $2.3\cdot10^3$ kg/m³, Poisson's ratio 0.2, loss factor 0.02.

- **A)** 0 Hz
- **B)** +51 Hz
- **C)** −63 Hz
- **D)** −25 Hz

> [!success]- Answer
> **C.** $f_c=\frac{c^2}{2\pi}\sqrt{m/B}$ with $m=\rho_Mh$, $B=\frac{Eh^3}{12(1-\nu^2)}$, so $f_c\propto1/h$: 189.0 Hz → 126.0 Hz, a change of −63.0 Hz.
> Trap: **A** applies the stacking rule (only true for loose layers). A plus sign means you assumed thicker = higher $f_c$. The loss factor is a distractor.

#### 2024 Q9 — Accelerometer output **[Official 2024 Q9]**
Fill in the blank: a piezoelectric accelerometer gives a … signal proportional to the vibration acceleration.

- **A)** voltage
- **B)** charge
- **C)** impedance
- **D)** current

> [!success]- Answer
> **B.** The crystal is loaded by the seismic mass with a force $ma$ and produces a charge proportional to it. A charge amplifier converts it to voltage.
> Trap: **A**, what you see after the amplifier.

#### 2024 Q10 — Where isolation starts **[Official 2024 Q10]**
A machine (with added mass) of 100 kg is mounted on isolators that deflect 1 cm under its static weight. What is the lowest frequency from which there is vibration isolation?

- **A)** 10.1 Hz
- **B)** 4.2 Hz
- **C)** 7.0 Hz
- **D)** 15.4 Hz

> [!success]- Answer
> **C.** $f_0=\frac1{2\pi}\sqrt{g/\xi_0}=4.98$ Hz; isolation starts at $\sqrt2f_0=7.05$ Hz (official 7.04 Hz with $g=9.82$).
> Trap: **B** sits near $f_0$ itself, where the force is *amplified*. The mass is a distractor.

#### 2024 Q11 — Double gypsum wall **[Official 2024 Q11]**
Two gypsum boards, 13 mm thick, density $1.2\cdot10^3$ kg/m³. Assume the field mass law for each board and that we are above $f_d=c/(2\pi d)$ when they are 10 cm apart. At 600 Hz, how much better is the insulation with 10 cm separation than with the boards mounted together?

- **A)** 5 dB
- **B)** 21.1 dB
- **C)** 32.1 dB
- **D)** 38.1 dB

> [!success]- Answer
> **C.** $m=15.6$ kg/m², $f_d=546$ Hz < 600 Hz. One board: $R_1=20\log\frac{2\pi\cdot600\cdot15.6}{2\cdot411.6}-5=32.1$ dB. Separated: $R_1+R_2+6=70.2$ dB. Together (31.2 kg/m²): $R=38.1$ dB. Difference 32.1 dB (it equals $R_1$ here, because doubling $m$ adds the same 6 dB).
> Trap: **D** (38.1 dB) is the level of the boards together, not the improvement.
> **Disagreement:** the official solution writes "15.6 kg/m³"; it means kg/m².

#### 2024 Q12 — Masking by a pure tone **[Official 2024 Q12]**
Which statement about the masking effect of a pure tone is true?

- **A)** The tone will mask higher frequencies more than lower frequencies
- **B)** The tone will mask lower frequencies more than higher frequencies
- **C)** The tone will mask lower and higher frequencies equally
- **D)** The masking of higher frequencies provided by the tone is independent of the tone's level

> [!success]- Answer
> **A.** Upward spread of masking: the excitation pattern has a shallow high-frequency skirt, and it gets shallower as the level goes up.
> Trap: **D**: the upward spread is strongly level dependent. **B** is the reverse.

#### 2024 Q13 — Loudness recruitment **[Official 2024 Q13]**
Sensorineural hearing impairment results in loudness recruitment. Which statement is true?

- **A)** Recruitment is a rate of growth of loudness (vs level) smaller than normal
- **B)** Recruitment is a rate of growth of loudness (vs level) greater than normal
- **C)** Recruitment is primarily caused by a loss of inner hair cells
- **D)** Recruitment can only be seen at high stimulus levels

> [!success]- Answer
> **B.** Without OHC gain the threshold is raised, but at high levels (where the healthy OHCs gave little gain anyway) loudness is nearly normal. So loudness grows faster than normal from threshold to high levels.
> Trap: **A** is the opposite. **C** names the wrong cells (OHC loss). **D**: recruitment is seen across the range above the raised threshold.

#### 2024 Q14 — Selectivity vs level **[Official 2024 Q14]**
Which statement about the change in frequency selectivity with increasing sound level is correct?

- **A)** Selectivity improves: the filters are more sharply tuned at higher levels.
- **B)** A change in level does not affect frequency selectivity, as tuning is a fixed property of the basilar membrane.
- **C)** Selectivity decreases: the basilar membrane's tuning becomes broader at higher levels.
- **D)** Selectivity improves at higher frequencies but remains constant towards lower frequencies as level increases.

> [!success]- Answer
> **C.** The OHC gain sharpens the tuning most for soft sounds; at high levels the broad passive tuning dominates.
> Trap: **B**. Tuning would be fixed in a passive (dead) cochlea, not a living one.

#### 2024 Q15 — IHC vs OHC **[Official 2024 Q15]**
Which statement best describes the primary function of inner (IHC) and outer (OHC) hair cells?

- **A)** IHCs amplify the basilar membrane vibrations, while OHCs mainly convert the vibrations to electrical signals sent to the auditory nerve.
- **B)** IHCs and OHCs both transmit signals to the auditory nerve; IHCs are mainly sensitive to low frequencies and OHCs to high frequencies.
- **C)** IHCs primarily transmit sound to the auditory nerve, while OHCs are responsible for tuning the basilar membrane and level-dependent amplification.
- **D)** IHCs primarily amplify low-intensity sounds, while OHCs provide basilar membrane tuning.

> [!success]- Answer
> **C.** IHC = sensor (most afferent nerve fibres connect to them). OHC = motor: electromotility gives the gain, compression and sharp tuning.
> Trap: **A** swaps the two roles. **B** invents a frequency split.

---

## Part B — Made-up questions, by lecture

The weighting follows the old exams: hearing (L9, L10), vibration (L11), insulation (L12) and rooms/absorbers (L6, L7) get 5–6 questions each, the rest 4.

### L1 — Introduction and plane waves

#### L1-1 — Wavelength **[Made up, L1]**
What is the wavelength of a 1 kHz tone in air at 20 °C?

- **A)** 2.92 m
- **B)** 0.055 m
- **C)** 0.343 m
- **D)** 343 m

> [!success]- Answer
> **C.** $\lambda=c/f=343/1000=0.343$ m.
> Trap: **A** is $f/c$ upside down. **B** is $1/k=c/(2\pi f)$, a length that shows up in near-field formulas but is not the wavelength. See [[Lecture 1 - Introduction and Plane Waves|L1 §3]].

#### L1-2 — Particle velocity of a plane wave **[Made up, L1]**
A plane wave in air has a pressure amplitude of 1 Pa. What is the particle velocity amplitude?

- **A)** 1.72 mm/s
- **B)** 2.43 mm/s
- **C)** 4.86 mm/s
- **D)** 2.92 mm/s

> [!success]- Answer
> **B.** $U=P/(\rho c)=1/411.6=2.43\cdot10^{-3}$ m/s.
> Trap: **A** divides by $\sqrt2$ (that is the rms value; the question asks for the amplitude). **D** forgets $\rho$ ($1/343$). **C** doubles it, as if a reflected wave were added.

#### L1-3 — Speed of sound at 0 °C **[Made up, L1]**
At 20 °C, $c=343$ m/s. What is $c$ at 0 °C?

- **A)** 355 m/s
- **B)** 343 m/s
- **C)** 320 m/s
- **D)** 331 m/s

> [!success]- Answer
> **D.** $c\propto\sqrt T$ with $T$ in kelvin: $343\sqrt{273.15/293.15}=331.1$ m/s.
> Trap: **C** scales with $T$ instead of $\sqrt T$ (319.6 m/s). **A** uses the inverse ratio. All tube and room resonances move with $c$, so a cold organ plays flat.

#### L1-4 — Phase in a plane wave **[Made up, L1]**
In a single plane wave travelling in the +x direction, the sound pressure and the particle velocity are:

- **A)** 90° apart, pressure leading
- **B)** in phase
- **C)** in antiphase
- **D)** in phase only at high frequencies

> [!success]- Answer
> **B.** $U=P/(\rho c)$, a real ratio at every frequency.
> Trap: **A** describes the *displacement* (which lags the velocity by 90°) or the monopole near field. **C** is what you get for a wave travelling in −x ($U=-P/\rho c$), which is why the reflected wave carries a minus sign.

### L2 — Reflection and spherical waves

#### L2-1 — First pressure minimum in front of a rigid wall **[Made up, L2]**
A 343 Hz plane wave hits a rigid wall at normal incidence. How far from the wall is the first pressure minimum?

- **A)** 0 m
- **B)** 0.25 m
- **C)** 0.5 m
- **D)** 1.0 m

> [!success]- Answer
> **B.** $\lambda=1$ m. A rigid wall ($R=+1$) has a pressure maximum at the surface; the first node is $\lambda/4=0.25$ m out, then every $\lambda/2$.
> Trap: **A** is the pressure-release case ($R=-1$). **C** is the spacing between nodes, not the first one. See [[Lecture 2 - Plane Waves Reflection and Spherical Waves|L2 §2]].

#### L2-2 — Closed–open tube **[Made up, L2]**
A 0.5 m tube is closed at one end and open at the other. What is its lowest resonance?

- **A)** 343 Hz
- **B)** 171.5 Hz
- **C)** 514.5 Hz
- **D)** 686 Hz

> [!success]- Answer
> **B.** Closed–open: $f_n=(2n-1)c/(4L)$, so $f_1=343/2=171.5$ Hz.
> Trap: **A** is the open–open (or closed–closed) formula $c/2L$, a resonance this tube does not have. **C** is its *second* resonance (3c/4L): only odd multiples exist.

#### L2-3 — Air to water **[Made up, L2]**
A plane wave in air hits a calm water surface at normal incidence ($\rho c_{water}=1.48\cdot10^6$ Pa·s/m). By how much is the *intensity* reduced in the transmitted wave relative to the incident one?

- **A)** +6.0 dB (the pressure doubles)
- **B)** −59.1 dB
- **C)** −29.5 dB
- **D)** 0 dB

> [!success]- Answer
> **C.** $\tau=\frac{4Z_1Z_2}{(Z_1+Z_2)^2}=1.11\cdot10^{-3}$, and $10\log\tau=-29.5$ dB.
> Trap: **A**: the pressure transmission coefficient is indeed ≈2, but the water's huge impedance means almost no velocity, so almost no power. **B** uses $20\log$ on a power ratio.

#### L2-4 — Halving the distance in the near field **[Made up, L2]**
Very close to a monopole ($kr\ll1$) you halve the distance. How much does the particle velocity amplitude rise?

- **A)** +6 dB
- **B)** +12 dB
- **C)** +3 dB
- **D)** 0 dB

> [!success]- Answer
> **B.** $u\propto\frac1r\left(1+\frac1{jkr}\right)\approx\frac1{jkr^2}$ for $kr\ll1$: halving $r$ multiplies $u$ by 4, $20\log4=12$ dB.
> Trap: **A** is what the pressure does ($1/r$, everywhere). **C** treats it as a power quantity.

### L3 — Decibels, frequency analysis, measurements

#### L3-1 — SPL of a tone **[Made up, L3]**
A pure tone has a pressure amplitude of 2 Pa. What is its SPL?

- **A)** 100.0 dB
- **B)** 94.0 dB
- **C)** 97.0 dB
- **D)** 103.0 dB

> [!success]- Answer
> **C.** $p_{rms}=2/\sqrt2=1.414$ Pa, $L_p=20\log(1.414/20\cdot10^{-6})=97.0$ dB.
> Trap: **A** forgets the $\sqrt2$ (+3 dB). **B** is 1 Pa rms.

#### L3-2 — Background correction **[Made up, L3]**
With a machine running you measure 68 dB. With it off, the background is 64 dB. What is the machine's own level?

- **A)** 4.0 dB
- **B)** 68.0 dB
- **C)** 65.8 dB
- **D)** 65.0 dB

> [!success]- Answer
> **C.** Subtract mean squares: $10\log(10^{6.8}-10^{6.4})=65.8$ dB (a 4 dB difference costs 2.2 dB).
> Trap: **A** subtracts dB values. **D** uses the "−3 dB" correction, which is only right for a 3 dB difference. A difference under about 3 dB makes the correction unreliable.

#### L3-3 — Octave band limits **[Made up, L3]**
What are the edges of the 500 Hz octave band?

- **A)** 250–750 Hz
- **B)** 445–561 Hz
- **C)** 354–707 Hz
- **D)** 450–550 Hz

> [!success]- Answer
> **C.** $f_c/\sqrt2=354$ Hz to $f_c\sqrt2=707$ Hz.
> Trap: **B** is the 500 Hz *third-octave* band ($2^{\pm1/6}$). **A** and **D** are linear guesses; bands are geometric.

#### L3-4 — Same frequency, 90° apart **[Made up, L3]**
Two loudspeakers play the same 500 Hz tone, each giving 70 dB at a point, with a 90° phase difference there. Total level?

- **A)** 76.0 dB
- **B)** 73.0 dB
- **C)** 70.0 dB
- **D)** 140 dB

> [!success]- Answer
> **B.** Same frequency: add complex amplitudes. $\Delta L=10\log(2+2\cos\varphi)=10\log2=+3.0$ dB at 90°.
> Trap: **A** is the in-phase sum (0°). **C** is what you get at 120°. **D** adds dB values. It is a coincidence that 90° gives the same +3 dB as an incoherent sum.

### L4 — Impedance, intensity, sound power

#### L4-1 — Bigger bottle **[Made up, L4]**
You double the cavity volume of a Helmholtz resonator, keeping the neck. What happens to $f_0$?

- **A)** It doubles
- **B)** It rises by $\sqrt2$
- **C)** It halves
- **D)** It falls by $\sqrt2$

> [!success]- Answer
> **D.** $f_0=\frac c{2\pi}\sqrt{S/(Vl)}\propto1/\sqrt V$: a factor $1/\sqrt2$, 0.707.
> Trap: **C** forgets the square root. Bigger volume = softer air spring = lower frequency, so A and B have the direction wrong.

#### L4-2 — Standing-wave ratio **[Made up, L4]**
In a standing-wave tube the maximum and minimum SPL differ by 6 dB. What is the normal-incidence absorption coefficient?

- **A)** 0.89
- **B)** 0.64
- **C)** 0.49
- **D)** 0.67

> [!success]- Answer
> **A.** $s=10^{6/20}=2.0$, $|R|=(s-1)/(s+1)=0.33$, $\alpha=1-|R|^2=0.89$.
> Trap: **B** uses $10^{6/10}$ (a pressure ratio needs /20). **C** uses 6 directly as the ratio. **D** is $1-|R|$, forgetting the square.

#### L4-3 — Intensity of a plane wave **[Made up, L4]**
A plane wave has an SPL of 94 dB (1 Pa rms). What is its intensity?

- **A)** 1.21 mW/m²
- **B)** 0.83 W/m²
- **C)** 2.43 mW/m²
- **D)** 4.86 mW/m²

> [!success]- Answer
> **C.** $I=p_{rms}^2/(\rho c)=1/411.6=2.43$ mW/m² ($L_I=93.9$ dB).
> Trap: **A** puts the factor ½ on an rms value (the ½ belongs only to peak amplitudes). **B** divides by $\rho$ only.

#### L4-4 — Closed tube **[Made up, L4]**
A loud standing wave sits in a tube closed rigidly at both ends (no losses). The net (active) intensity in the tube is:

- **A)** equal to the incident wave's intensity everywhere
- **B)** zero everywhere
- **C)** largest at the pressure antinodes
- **D)** $p_{rms}^2/\rho c$ at the pressure antinodes

> [!success]- Answer
> **B.** Two equal waves travelling in opposite directions carry equal and opposite power. Pressure and velocity are 90° apart at every point, so $\frac12\mathrm{Re}\{PU^*\}=0$.
> Trap: **D**. $p^2/\rho c$ is only the intensity of a single travelling plane wave; in a standing wave it says nothing about net power.

### L5 — Radiation: monopoles, dipoles, pistons

#### L5-1 — Monopole power vs frequency **[Made up, L5]**
A small monopole is driven with a constant volume-velocity amplitude $|Q|$. The frequency is doubled. The radiated power changes by:

- **A)** +3 dB
- **B)** +12 dB
- **C)** +6 dB
- **D)** 0 dB

> [!success]- Answer
> **C.** $W=\rho ck^2|Q|^2/(8\pi)\propto f^2$: ×4, +6 dB per octave.
> Trap: **B** is the dipole ($\propto f^4$). **D** forgets that $p\propto\omega Q$.

#### L5-2 — Source next to a rigid wall **[Made up, L5]**
A small monopole with fixed $Q$ is moved from free space to a point very close to a large rigid wall ($kh\ll1$). How much does the radiated *power* change?

- **A)** +6 dB
- **B)** +3 dB
- **C)** 0 dB
- **D)** −3 dB

> [!success]- Answer
> **B.** The image source is in phase and almost on top of the real one: the far-field pressure doubles (+6 dB SPL) into half the space, so the power doubles: +3 dB.
> Trap: **A** is the SPL change (or the power of two *real* in-phase sources side by side). **C** is the "same power squeezed into half the space" mistake. See [[Lecture 5 - Radiation Monopoles Dipoles and Pistons|L5 §6]].

#### L5-3 — 45° between p and u **[Made up, L5]**
A monopole radiates at 100 Hz. At what distance is the phase between pressure and particle velocity 45°?

- **A)** 3.43 m
- **B)** 0.858 m
- **C)** 1.72 m
- **D)** 0.546 m

> [!success]- Answer
> **D.** $\arctan(1/kr)=45°$ at $kr=1$: $r=c/(2\pi f)=0.546$ m.
> Trap: **A** is λ, **B** λ/4, **C** λ/2. The near-field boundary is set by $kr$, not by a fraction of λ.

#### L5-4 — First null of a piston **[Made up, L5]**
A baffled piston has radius 10 cm. At what frequency does its first directivity null reach 90° (the baffle plane)?

- **A)** 884 Hz
- **B)** 2.09 kHz
- **C)** 1.05 kHz
- **D)** 13.1 kHz

> [!success]- Answer
> **B.** First null at $ka\sin\theta=3.83$; at 90°, $ka=3.83$, so $f=3.83\cdot343/(2\pi\cdot0.1)=2.09$ kHz.
> Trap: **A** uses 1.62 (the −3 dB point). **C** puts the diameter in as the radius. **D** forgets the $2\pi$ in $k$.

### L6 — Room modes and the diffuse field

#### L6-1 — Lowest axial mode **[Made up, L6]**
What is the lowest axial mode along the 8 m length of a room?

- **A)** 42.9 Hz
- **B)** 21.4 Hz
- **C)** 10.7 Hz
- **D)** 64.3 Hz

> [!success]- Answer
> **B.** $f_{100}=c/(2l_x)=343/16=21.4$ Hz (half a wavelength between the walls).
> Trap: **A** is $c/L$, a full wavelength (that is the (2,0,0) mode). **C** is $c/4L$, the closed–open tube formula. **D** is (3,0,0).

#### L6-2 — Hearing a mode in the middle of the room **[Made up, L6]**
Room 5 × 4 × 3 m. You stand exactly in the centre. Which of these modes has a pressure *maximum* there?

- **A)** (1,0,0)
- **B)** (1,1,0)
- **C)** (1,1,1)
- **D)** (2,0,0)

> [!success]- Answer
> **D.** The mode shape is $\cos(n_x\pi x/l_x)\cdots$; at $x=l_x/2$ an odd index gives $\cos(\pi/2)=0$. Only all-even modes are maximal in the centre. (2,0,0) is at 68.6 Hz.
> Trap: **C**, "the oblique mode must reach everywhere". Every odd index puts a nodal plane through the centre. All modes are maximal in the corners.

#### L6-3 — Reverberation distance **[Made up, L6]**
A room has $A=50$ m² and an omnidirectional source ($Q=1$). What is the reverberation distance?

- **A)** 2.0 m
- **B)** 1.0 m
- **C)** 4.0 m
- **D)** 7.0 m

> [!success]- Answer
> **B.** Direct = reverberant when $\frac Q{4\pi r^2}=\frac4A$: $r=\sqrt{QA/(16\pi)}=0.997$ m.
> Trap: **A** forgets the 4 in $4/A$ ($\sqrt{A/4\pi}=2.0$ m). **D** forgets the root in $0.14\sqrt{QA}$.

#### L6-4 — Halving the absorption **[Made up, L6]**
You remove half of the absorption area of a room (source power unchanged). What happens?

- **A)** Reverberant level +6 dB, $T$ doubles
- **B)** Reverberant level +3 dB, $T$ doubles
- **C)** Reverberant level +3 dB, $T$ unchanged
- **D)** Reverberant level unchanged, $T$ doubles

> [!success]- Answer
> **B.** $p^2=4W\rho c/A$: half the $A$ is twice the $p^2$, +3 dB. Sabine $T=0.16V/A$ doubles.
> Trap: **A** uses $20\log2$ on a mean square. **D** forgets that the reverberant energy is set by the balance between input and absorption.

#### L6-5 — Eyring **[Made up, L6]**
A room has $V=100$ m³, $S=130$ m² and a mean absorption coefficient $\bar\alpha=0.5$. What does Eyring's formula give? (Use 0.16.)

- **A)** 0.25 s
- **B)** 0.18 s
- **C)** 0.12 s
- **D)** 0.35 s

> [!success]- Answer
> **B.** $T=\frac{0.16V}{-S\ln(1-\bar\alpha)}=\frac{16}{130\cdot0.693}=0.178$ s.
> Trap: **A** is Sabine ($16/65=0.246$ s). With $\bar\alpha>0.3$ Sabine overestimates $T$; Eyring is always the shorter one.

#### L6-6 — $T_{20}$ **[Made up, L6]**
On a measured decay the level falls from −5 dB to −25 dB in 0.30 s. What is the reported reverberation time $T_{20}$?

- **A)** 0.30 s
- **B)** 0.60 s
- **C)** 0.90 s
- **D)** 1.80 s

> [!success]- Answer
> **C.** $T$ is always the time for a 60 dB decay. 20 dB took 0.30 s, so 60 dB takes $3\cdot0.30=0.90$ s.
> Trap: **A** reports the raw 20 dB time. **B** uses the $T_{30}$ factor of 2. **D** uses the EDT factor of 6.

### L7 — Absorbers and room acoustic design

#### L7-1 — Deeper membrane cavity **[Made up, L7]**
A membrane absorber resonates at 100 Hz. You double the cavity depth, same membrane. New resonance?

- **A)** 50 Hz
- **B)** 70.7 Hz
- **C)** 141 Hz
- **D)** 200 Hz

> [!success]- Answer
> **B.** $f=\frac1{2\pi}\sqrt{\rho c^2/(md)}\propto1/\sqrt d$: $100/\sqrt2=70.7$ Hz.
> Trap: **A** forgets the square root. A deeper cavity is a softer air spring, so the frequency goes down, not up (C, D).

#### L7-2 — Curtain in front of a wall **[Made up, L7]**
A thin porous curtain hangs 20 cm in front of a hard wall. At what frequency does it absorb best first (normal incidence)?

- **A)** 857.5 Hz
- **B)** 428.8 Hz
- **C)** 214.4 Hz
- **D)** 1715 Hz

> [!success]- Answer
> **B.** The particle velocity is largest a quarter wavelength from the wall: $\lambda/4=0.2$ m, $f=c/(4d)=428.8$ Hz.
> Trap: **A** is $c/(2d)$: there the curtain sits at a velocity *node* (λ/2 from the wall) and absorbs least. **C** uses λ/8.

#### L7-3 — α from a surface impedance **[Made up, L7]**
A surface has a real impedance $Z=823.2$ Pa·s/m. What is its normal-incidence absorption coefficient?

- **A)** 0.0048
- **B)** 0.67
- **C)** 0.89
- **D)** 0.50

> [!success]- Answer
> **C.** Normalise first: $\zeta=Z/\rho c=2$. $R=(2-1)/(2+1)=1/3$, $\alpha=1-1/9=0.89$.
> Trap: **A** plugs 823.2 in as if it were already normalised. **B** is $1-|R|$, forgetting the square.

#### L7-4 — Perforated panel **[Made up, L7]**
A perforated panel is 6 mm thick, holes 8 mm in diameter, open area 5 %, mounted 50 mm from the wall. Use the end correction $\delta=0.8d$. Resonance?

- **A)** 705 Hz
- **B)** 490 Hz
- **C)** 4.9 kHz
- **D)** 664 Hz

> [!success]- Answer
> **B.** $f_0=\frac c{2\pi}\sqrt{\frac P{L(l+\delta)}}=\frac{343}{2\pi}\sqrt{\frac{0.05}{0.05\cdot(0.006+0.0064)}}=490$ Hz.
> Trap: **A** leaves out the end correction. **C** puts $P=5$ (a percentage) instead of 0.05. **D** swaps the cavity depth $L$ and the panel thickness $l$.

#### L7-5 — α above 1 **[Made up, L7]**
An ISO 354 reverberation-room measurement of a 10 m² porous sample gives $\alpha_s=1.08$ at 1 kHz. What is the most likely explanation?

- **A)** A measurement error; α can never exceed 1, so the result must be rejected
- **B)** Edge diffraction: the finite sample absorbs energy from a larger area than its own
- **C)** Sabine's formula overestimates absorption in an empty room
- **D)** The sample adds sound energy at its resonance

> [!success]- Answer
> **B.** Sound bends round the sample's edges into it, so the effective absorbing area is bigger than the physical one. $\alpha_s>1$ is a real measured value.
> Trap: **A** applies the energy argument that holds for an infinite surface at a single angle.

### L8 — Loudspeakers

#### L8-1 — Mass-controlled response **[Made up, L8]**
Well above its resonance, a baffled loudspeaker cone is mass controlled. How does its on-axis far-field SPL change with frequency (before beaming and break-up)?

- **A)** +6 dB/octave
- **B)** flat
- **C)** −6 dB/octave
- **D)** −12 dB/octave

> [!success]- Answer
> **B.** The cone velocity falls as $1/\omega$ (mass), so $Q\propto1/\omega$, while $p\propto\omega Q$: constant.
> Trap: **C** forgets the $\omega$ in $p=j\omega\rho Q/(\Omega r)$. **D** is the slope *below* the resonance.

#### L8-2 — Vented box below tuning **[Made up, L8]**
Below the tuning frequency $f_B$, the response of a vented box falls at:

- **A)** 12 dB/octave
- **B)** 6 dB/octave
- **C)** 24 dB/octave
- **D)** 18 dB/octave

> [!success]- Answer
> **C.** A fourth-order high-pass: the port and the cone go into antiphase and cancel.
> Trap: **A** is the closed box (second order).

#### L8-3 — Excursion at low frequency **[Made up, L8]**
In the mass-controlled range, a driver gives the same SPL at 30 Hz and at 300 Hz. How much larger is the cone excursion at 30 Hz?

- **A)** ×10
- **B)** ×1
- **C)** ×1000
- **D)** ×100

> [!success]- Answer
> **D.** Same $p$ means same $\omega Q=\omega\cdot S\cdot\omega x$, so $x\propto1/f^2$: $(300/30)^2=100$.
> Trap: **A** keeps only one factor of $\omega$ (that is the *velocity* ratio).

#### L8-4 — Baffle vs free space **[Made up, L8]**
The same small source with the same volume velocity $Q$ radiates first from a small box in free space, then mounted in an infinite baffle. Change in far-field SPL?

- **A)** 0 dB
- **B)** +3 dB
- **C)** +12 dB
- **D)** +6 dB

> [!success]- Answer
> **D.** $p=\rho\omega Q/(\Omega r)$ with $\Omega=4\pi$ → $2\pi$: the pressure doubles, +6 dB (and the power doubles, +3 dB).
> Trap: **B** is the power, or the "same power in half the space" argument. See [[Lecture 8 - Loudspeakers|L8 §14]].

### L9 — Hearing: frequency selectivity and masking

#### L9-1 — ERB at 2 kHz **[Made up, L9]**
What is the equivalent rectangular bandwidth of the auditory filter at 2 kHz?

- **A)** 463 Hz
- **B)** 132.6 Hz
- **C)** 240.6 Hz
- **D)** 215 900 Hz

> [!success]- Answer
> **C.** $\mathrm{ERB}=24.7(4.37F+1)$ with $F$ in kHz: $24.7(4.37\cdot2+1)=240.6$ Hz.
> Trap: **A** is the third-octave bandwidth at 2 kHz (about twice the ERB). **D** puts $F$ in Hz. **B** is the ERB at 1 kHz.

#### L9-2 — Masked threshold **[Made up, L9]**
A 1 kHz tone is presented in white noise with a spectrum level of 30 dB/Hz. Assume a rectangular filter one ERB wide (132.6 Hz) and a detection SNR $k=0.3$. What is the masked threshold of the tone?

- **A)** 46.0 dB
- **B)** 30.0 dB
- **C)** 51.2 dB
- **D)** 24.8 dB

> [!success]- Answer
> **A.** Power spectrum model: $L_s=N_0+10\log k+10\log\mathrm{ERB}=30-5.2+21.2=46.0$ dB.
> Trap: **B** uses the density as if it were a level. **C** forgets $k$. **D** forgets the bandwidth term.

#### L9-3 — Cubic difference tone **[Made up, L9]**
Two primaries at $f_1=1000$ Hz and $f_2=1200$ Hz. Where is the strongest combination tone heard?

- **A)** 200 Hz
- **B)** 800 Hz
- **C)** 1400 Hz
- **D)** 2200 Hz

> [!success]- Answer
> **B.** $2f_1-f_2=800$ Hz, below the lower primary.
> Trap: **C** is $2f_2-f_1$ (the 2022 and 2023 exams both used this as the wrong option). **A** is the quadratic difference tone, weak at moderate levels.

#### L9-4 — Loudness of noise bands **[Made up, L9]**
Two noise bands centred at 1 kHz have the same total power. One is 50 Hz wide, the other 300 Hz wide. Which sounds louder?

- **A)** The 50 Hz band, because its power is concentrated
- **B)** They are equally loud, because the power is the same
- **C)** The 300 Hz band, because it spreads over more than one auditory filter
- **D)** It cannot be predicted from bandwidth

> [!success]- Answer
> **C.** ERB at 1 kHz is 132.6 Hz. Inside one filter, loudness depends only on power; once the band is wider than the ERB it excites several filters and the loudness sums (Fletcher's critical band idea).
> Trap: **B** is only true while both bands are narrower than one ERB.

#### L9-5 — Level and the shape of the filters **[Made up, L9]**
As the level goes up, how do the auditory filters and the masking pattern change?

- **A)** The filters broaden on their high-frequency side, so masking spreads downwards
- **B)** The filters broaden on their low-frequency side, so the excitation (masking) pattern spreads upwards
- **C)** The filters get sharper, so masking becomes more local
- **D)** The filters broaden symmetrically, so masking spreads equally both ways

> [!success]- Answer
> **B.** A filter's low-frequency skirt gets shallower with level. A high-frequency filter therefore picks up a loud low tone: the masker's excitation reaches far upwards (upward spread of masking).
> Trap: **A** mixes up the filter and the excitation pattern. **C** has the level dependence backwards (2024 Q14).

#### L9-6 — Phon to sone **[Made up, L9]**
A sound has a loudness level of 60 phon. How loud is it in sone?

- **A)** 1.5 sone
- **B)** 4 sone
- **C)** 16 sone
- **D)** 100 sone

> [!success]- Answer
> **B.** $N=2^{(L-40)/10}=2^2=4$ sone: every +10 phon doubles the loudness, and 40 phon is 1 sone.
> Trap: **D** treats it like a power ratio, $10^{(60-40)/10}$. **A** divides the phon values.

### L10 — Physiological acoustics

#### L10-1 — Greenwood map **[Made up, L10]**
Using $F=20682\cdot10^{-61.765x}-140.6$ Hz with $x$ in metres from the base, what is the characteristic frequency 10 mm from the base?

- **A)** 541 Hz
- **B)** 20.5 kHz
- **C)** 4.85 kHz
- **D)** 1.0 kHz

> [!success]- Answer
> **C.** $x=0.010$ m: $20682\cdot10^{-0.618}-140.6=4848$ Hz.
> Trap: **A** measures 10 mm from the apex of a 34 mm cochlea (24 mm from the base). **B** is the base itself ($x=0$). Putting $x=10$ (mm) in gives −140.6 Hz, which should ring an alarm.

#### L10-2 — ABR averaging **[Made up, L10]**
One ABR sweep has an SNR of −20 dB. How many sweeps must be averaged to reach +10 dB?

- **A)** 32
- **B)** 1000
- **C)** 100
- **D)** 1 000 000

> [!success]- Answer
> **B.** The noise amplitude falls as $1/\sqrt n$, so the SNR gains $10\log n$. +30 dB needs $n=10^3$.
> Trap: **A** uses $20\log n$ ($10^{30/20}=31.6$). **C** stops 10 dB short (+20 dB).

#### L10-3 — OAE present, ABR absent **[Made up, L10]**
A newborn passes the otoacoustic-emission screening but shows no ABR. Where is the problem most likely?

- **A)** A blocked ear canal (conductive loss)
- **B)** Damaged outer hair cells
- **C)** The inner hair cells, the synapse or the auditory nerve
- **D)** A stiff middle ear

> [!success]- Answer
> **C.** An OAE needs a working middle ear and working OHCs (they produce the emission). The ABR also needs the IHCs and the nerve. So the fault is neural (auditory neuropathy).
> Trap: **B**. Damaged OHCs would remove the OAE. **A** and **D** would also block the OAE, which travels out through the same path.

#### L10-4 — Middle-ear gain **[Made up, L10]**
The eardrum is about 14 times the area of the stapes footplate, and the ossicles give a lever ratio of about 1.3. Roughly what pressure gain does the middle ear give?

- **A)** 12.6 dB
- **B)** 25.2 dB
- **C)** 29.5 dB
- **D)** 22.9 dB

> [!success]- Answer
> **B.** Pressure ratio $14\cdot1.3=18.2$, $20\log18.2=25.2$ dB.
> Trap: **A** uses $10\log$ on a pressure ratio. **D** leaves out the lever. **C** is the air→water transmission *loss* that the middle ear partly makes up for.

#### L10-5 — Ear-canal resonance **[Made up, L10]**
The ear canal is about 2.5 cm long, closed at the eardrum and open at the outside. Where is its first resonance?

- **A)** 6.86 kHz
- **B)** 13.7 kHz
- **C)** 3.43 kHz
- **D)** 1.72 kHz

> [!success]- Answer
> **C.** Closed–open tube: $c/(4L)=343/0.1=3.43$ kHz. That is why the hearing threshold is lowest around 3–4 kHz.
> Trap: **A** is the open–open formula $c/(2L)$.

### L11 — Structure-borne sound and vibration isolation

#### L11-1 — $f_0$ from the static deflection **[Made up, L11]**
A machine sinks 4 mm into its rubber-free steel springs. What is the natural frequency?

- **A)** 0.25 Hz
- **B)** 7.9 Hz
- **C)** 11.2 Hz
- **D)** 125 Hz

> [!success]- Answer
> **B.** $f_0\approx0.5/\sqrt{\xi_0}=0.5/\sqrt{0.004}=7.9$ Hz (exact $\frac1{2\pi}\sqrt{9.81/0.004}=7.88$ Hz).
> Trap: **A** puts the deflection in mm. **C** is $\sqrt2f_0$, where isolation starts. **D** forgets the square root.

#### L11-2 — Isolation at $3f_0$ **[Made up, L11]**
An undamped isolator runs at three times its natural frequency. How much isolation does it give?

- **A)** 9.0 dB
- **B)** 19.1 dB
- **C)** 0 dB
- **D)** 18.1 dB

> [!success]- Answer
> **D.** $T=1/|1-\Omega^2|=1/8$, $-20\log T=18.1$ dB.
> Trap: **A** uses $10\log$. **B** uses $1/\Omega^2$ and forgets the −1.

#### L11-3 — Adding damping **[Made up, L11]**
An isolator works at $\Omega=f/f_0=10$. You add damping ($\zeta$ from 0 to 0.1). What happens to the isolation?

- **A)** It improves
- **B)** No effect
- **C)** It gets worse
- **D)** Damping only matters below $f_0$

> [!success]- Answer
> **C.** Above $\sqrt2f_0$ the damper carries force straight through: $T$ goes from −39.9 dB to −32.9 dB at $\zeta=0.1$ (−19.9 dB at $\zeta=0.5$). Damping helps only near resonance.
> Trap: **A**, the "damping is always good" reflex.

#### L11-4 — Four springs **[Made up, L11]**
A 100 kg machine stands on four springs, each $s=25$ kN/m, all carrying the load side by side. Natural frequency?

- **A)** 2.52 Hz
- **B)** 5.03 Hz
- **C)** 1.26 Hz
- **D)** 31.6 Hz

> [!success]- Answer
> **B.** Parallel springs add: $s=100$ kN/m. $f_0=\frac1{2\pi}\sqrt{10^5/100}=5.03$ Hz.
> Trap: **A** uses one spring. **C** puts them in series ($s/4$). **D** forgets the $2\pi$ (that is $\omega_0$ in rad/s).

#### L11-5 — Isolator on a flexible floor **[Made up, L11]**
A machine stands on a light, flexible floor. For an isolator to work, its mobility $Y_I$ must be:

- **A)** much larger than the source mobility plus the receiver (floor) mobility
- **B)** much smaller than the floor mobility
- **C)** equal to the floor mobility (matched)
- **D)** independent of the floor, as long as $f>\sqrt2f_0$

> [!success]- Answer
> **A.** $E_{iso}=\left|1+\frac{Y_I}{Y_S+Y_R}\right|^2$: the isolator must be the softest (most mobile) part of the chain.
> Trap: **D** carries over the rigid-floor result. On a floor as mobile as the springs, the $\sqrt2f_0$ rule gives far less isolation than promised. **B** confuses mobility with impedance.

#### L11-6 — At resonance **[Made up, L11]**
An isolator with $\zeta=0.1$ is driven exactly at its natural frequency. What is $20\log T$?

- **A)** −14.1 dB
- **B)** 0 dB
- **C)** +14.1 dB
- **D)** +20 dB

> [!success]- Answer
> **C.** At $\Omega=1$: $T=\sqrt{1+(2\zeta)^2}/(2\zeta)=5.10$, $20\log T=+14.1$ dB. The force on the floor is *amplified* five times.
> Trap: **A** gets the sign wrong (that would be isolation). **D** uses $1/\zeta$ instead of $1/(2\zeta)$.

### L12 — Sound insulation

#### L12-1 — Field-incidence mass law **[Made up, L12]**
A single wall of 12 kg/m². What is its field-incidence transmission loss at 500 Hz in the mass-law range?

- **A)** 33.2 dB
- **B)** 28.2 dB
- **C)** 16.6 dB
- **D)** 38.2 dB

> [!success]- Answer
> **B.** $R_0=20\log\frac{\omega m}{2\rho c}=20\log\frac{2\pi\cdot500\cdot12}{823.2}=33.2$ dB; field incidence $R_0-5=28.2$ dB.
> Trap: **A** is the normal-incidence value. **D** adds the 5 dB instead of subtracting. **C** uses $10\log$.

#### L12-2 — Doubling the mass **[Made up, L12]**
In the mass-controlled range, the mass per area of a wall is doubled. The transmission loss rises by:

- **A)** 6 dB
- **B)** 3 dB
- **C)** 12 dB
- **D)** 0 dB

> [!success]- Answer
> **A.** $R\propto20\log(fm)$: doubling $m$ (or $f$) adds $20\log2=6$ dB.
> Trap: **B** uses $10\log$. Note that doubling the thickness also *halves* $f_c$, which can cost more than the 6 dB gained.

#### L12-3 — $R$ from two rooms **[Made up, L12]**
Source room 85 dB, receiving room 45 dB in the same band. Partition 10 m². Receiving room $V=50$ m³, $T=0.5$ s. What is $R$? (Use 0.16.)

- **A)** 40.0 dB
- **B)** 42.0 dB
- **C)** 38.0 dB
- **D)** 35.0 dB

> [!success]- Answer
> **C.** $A_2=0.16\cdot50/0.5=16$ m². $R=L_1-L_2+10\log(S/A_2)=40+10\log(10/16)=38.0$ dB (37.9 with 0.161).
> Trap: **A** stops at the level difference. **B** flips the area ratio ($10\log(A_2/S)$).

#### L12-4 — A crack **[Made up, L12]**
A 10 m² wall has $R=50$ dB. A gap of 0.01 m² (assume $\tau=1$) opens along its edge. What is left of the insulation?

- **A)** 49.9 dB
- **B)** 40.0 dB
- **C)** 50.0 dB
- **D)** 30.0 dB

> [!success]- Answer
> **D.** $R=-10\log\frac{9.99\cdot10^{-5}+0.01\cdot1}{10}=30.0$ dB. The gap alone caps the wall at $-10\log(10^{-3})=30$ dB.
> Trap: **A** averages dB values by area. **C** ignores a gap "because it is small".

#### L12-5 — Coincidence at an angle **[Made up, L12]**
A plate has $f_c=2000$ Hz. At what frequency does coincidence happen for sound arriving at 30° from the normal?

- **A)** 500 Hz
- **B)** 2000 Hz
- **C)** 4000 Hz
- **D)** 8000 Hz

> [!success]- Answer
> **D.** $f_{co}=f_c/\sin^2\theta=2000/0.25=8000$ Hz. Grazing incidence (90°) gives the lowest one, $f_c$ itself.
> Trap: **A** multiplies by $\sin^2\theta$ (the text version of the slide loses the fraction bar). **C** forgets the square.

#### L12-6 — Double-wall resonance **[Made up, L12]**
Two leaves of 10 kg/m² each, 10 cm apart. Mass–air–mass resonance?

- **A)** 59.8 Hz
- **B)** 84.6 Hz
- **C)** 531 Hz
- **D)** 8.5 Hz

> [!success]- Answer
> **B.** $f_0=\frac c{2\pi}\sqrt{\frac\rho d\left(\frac1{m_1}+\frac1{m_2}\right)}=\frac{343}{2\pi}\sqrt{12\cdot0.2}=84.6$ Hz.
> Trap: **A** keeps only one leaf ($1/m_1$). **C** forgets the $2\pi$. **D** puts $d$ in cm. Close to $f_0$ the double wall is *worse* than a single leaf of the same total mass.

---

## Which tool answers which question

| Question type | MATLAB template | Read |
|---|---|---|
| Reflection sign, R from Z, air↔water, ideal absorber $Z=\rho c$ | `T01_plane_wave_reflection` | [[Lecture 2 - Plane Waves Reflection and Spherical Waves\|L2]] |
| Tube resonances (closed–open, ear canal) | `T02_tube_driven_end` | [[Lecture 2 - Plane Waves Reflection and Spherical Waves\|L2 §3]] |
| SPL from amplitude, adding sources, background, $L_{eq}$ | `T03_levels_adding_Leq` | [[Lecture 3 - Decibels Frequency Analysis and Measurements\|L3]] |
| Band edges, A-weighting | `T04_octave_bands_A_weighting` | [[Lecture 3 - Decibels Frequency Analysis and Measurements\|L3 §7–8]] |
| Intensity, SWR → α, Helmholtz scaling | `T05_intensity_power_SWR` | [[Lecture 4 - Impedance Intensity and Sound Power\|L4]] |
| Monopole near field, phase p–u, power vs f | `T06_monopole_nearfield_power` | [[Lecture 5 - Radiation Monopoles Dipoles and Pistons\|L5]] |
| Wall / image source, dipole | `T07_two_sources_wall_dipole` | [[Lecture 5 - Radiation Monopoles Dipoles and Pistons\|L5 §6–7]] |
| Loudspeaker slopes, excursion, baffle vs free space, piston nulls | `T08_loudspeaker` | [[Lecture 8 - Loudspeakers\|L8]] |
| Mode frequency, mode in a band, dimension from modes | `T09_room_modes` | [[Lecture 6 - Room Modes and the Diffuse Sound Field\|L6 §3]] |
| Sabine/Eyring, α for a target $T$, $L_p$ from $L_W$, $r_{rev}$, ISO 354 | `T10_reverberation_diffuse_field` | [[Lecture 6 - Room Modes and the Diffuse Sound Field\|L6 §9–14]] |
| Membrane, Helmholtz, perforated, λ/4, α from Z | `T11_absorbers` | [[Lecture 7 - Sound Absorption and Room Acoustic Design\|L7]] |
| ERB, masked threshold, combination tones, same filter?, sone | `T12_hearing_ERB_masking` | [[Lecture 9 - Hearing - Frequency Selectivity and Masking\|L9]] |
| Greenwood, ABR averaging, middle ear, ear canal | `T13_physiology_greenwood_ABR` | [[Lecture 10 - Physiological Acoustics\|L10]] |
| $f_0$ from deflection, $\sqrt2f_0$, $T$ in dB, springs, blocked force | `T14_vibration_isolation` | [[Lecture 11 - Structure-borne Sound and Vibration Isolation\|L11]] |
| Mass law, two rooms, window/crack, $f_c$, stacking, double wall | `T15_sound_insulation` | [[Lecture 12 - Sound Insulation\|L12]] |
| Hearing facts (cochlea, hair cells, recruitment, masking direction) | none: pure reading | [[Lecture 9 - Hearing - Frequency Selectivity and Masking\|L9 §13]], [[Lecture 10 - Physiological Acoustics\|L10 §10]] |

The templates live in `5. Semester/Acoustics and Noise Control/Exam/toolkit/` (run `run_all_checks` with Wi-Fi off before the exam).
