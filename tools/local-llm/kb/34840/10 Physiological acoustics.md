# Physiological acoustics (34840 Lecture 10)

## Anatomy of the ear: outer, middle and inner ear
type: concept
keywords: ear anatomy, outer ear, pinna, ear canal, ear drum, tympanic membrane, middle ear, ossicles, malleus, incus, stapes, oval window, round window, cochlea, scala vestibuli, scala media, scala tympani, helicotrema, organ of Corti, tectorial membrane, hair cells
source: Lecture 10 §2–3

- **Outer ear:** pinna (direction-dependent filtering: front/back, up/down) and ear canal (≈ 25 mm long, 7 mm wide, ≈ 1 cm²), closed by the ear drum.
- **Middle ear:** ear drum → malleus → incus → stapes. The stapes footplate pushes the **oval window** of the cochlea. The Eustachian tube connects the middle ear to the throat.
- **Inner ear, cochlea:** snail shell, 2.75 turns, about 32–35 mm uncoiled. Three fluid channels: **scala vestibuli** (starts at the oval window), **scala media** (holds the organ of Corti), **scala tympani** (ends at the **round window**, which bulges out because the fluid is incompressible). Vestibuli and tympani join at the apex through the **helicotrema**.
- The **basilar membrane** separates scala media from scala tympani and carries the **organ of Corti**: **one row of inner hair cells** (≈ 3000) and **three rows of outer hair cells** (≈ 12 000), under the tectorial membrane.
- BM width: ≈ 0.1 mm at the base (stiff), ≈ 0.5 mm at the apex (floppy): the opposite of the shell, which is widest at the base.
- Signal chain: sound → BM motion at one place → IHC receptor potential → auditory-nerve spikes → brainstem → inferior colliculus → auditory cortex.
- Where devices act: hearing aid (outer ear), middle-ear implants and tubes, cochlear implant (cochlea), brainstem implant.

## Ear canal as a quarter-wave resonator
type: formula
keywords: ear canal resonance, quarter wave, closed-open tube, 3.4 kHz, ear most sensitive, 4 kHz notch, noise-induced hearing loss, c/4L
source: Lecture 10 §2.1 (course text §2.2.1); toolkit T13 block D

**Use when:** "why is the ear most sensitive around 3–4 kHz?" or the canal resonance for a given length.

**Formula:** $f_{\rm res}=\dfrac{c}{4L}$ (closed at the drum, open at the entrance)
(plain: f = c/(4*L))

**Symbols:** L canal length in m (typically 0.025 m); c speed of sound (the course text uses 340 m/s here; the exam convention is 343).

**Rules of thumb:** 25 mm → 3.4 kHz (c = 340) or 3.43 kHz (c = 343). This boost is why the ear is most sensitive at 3–4 kHz and why noise-induced hearing loss shows a notch near 4 kHz. Real canals bend and taper, so it is a rough number.

**Traps:** closed–open tube = quarter wave, not half wave (c/2L would be 6.9 kHz).

**Example:** a 28 mm canal: f = 343/(4·0.028) = 3.06 kHz (3.04 kHz with c = 340).

## Middle ear as an impedance transformer
type: formula
keywords: middle ear, impedance matching, impedance transformer, area ratio, lever ratio, 14, 1.3, 25 dB, pressure gain, ossicles, oval window, air to fluid, air-water mismatch
source: Lecture 10 §2.2; toolkit T13 block D

**Use when:** "how much does the middle ear gain?", "what would be lost from air to cochlear fluid without it?"

**Formula:** pressure gain = (area ratio) × (lever ratio) ≈ 14 × 1.3 ≈ 18; in dB $20\log_{10}(14\cdot1.3)\approx25$ dB
(plain: gain_dB = 20*log10(area_ratio*lever_ratio))

**Why it is needed:** air ρc ≈ 412 Pa·s/m, cochlear fluid ≈ water 1.48·10⁶ Pa·s/m. Straight from air into water a plane wave transmits τ = 4Z₁Z₂/(Z₁ + Z₂)² ≈ 4Z_air/Z_water = 1.1·10⁻³, a loss of ≈ 29.5 dB (only 0.1 % of the power gets in). The middle ear wins back about 25 dB of it.

**Mechanism:** the force collected on the large ear drum is concentrated on the 14× smaller stapes footplate (14× the pressure); the malleus arm is longer than the incus arm (lever 1.3: force up, velocity down). Drum side: low pressure, high velocity; oval window: high pressure, low velocity, matching the fluid.

**Traps:** 18 is a **pressure** ratio → 20 log. τ is a **power** ratio → 10 log.

**Example:** with an area ratio of 17 and lever 1.3: 20 log10(22.1) = 26.9 dB.

## Air-to-water transmission (why the ear needs a middle ear)
type: formula
keywords: transmission coefficient, air to water, impedance mismatch, tau, normal incidence, 29.5 dB, 0.1 percent, characteristic impedance
source: Lecture 10 §2.2 (uses Lecture 2 plane-wave transmission)

**Formula:** $\tau=\dfrac{4Z_1Z_2}{(Z_1+Z_2)^2}$, loss $=-10\log_{10}\tau$ dB
(plain: tau = 4*Z1*Z2/(Z1+Z2)^2; loss = -10*log10(tau))

**Symbols:** Z₁ = ρc of air ≈ 411.6 Pa·s/m (ρ = 1.2, c = 343); Z₂ = ρc of water ≈ 1.48·10⁶ Pa·s/m.

**Example:** τ = 4·411.6·1.48·10⁶/(1.48·10⁶)² ≈ 1.11·10⁻³ → 29.5 dB lost.

**Traps:** same τ whichever side the wave comes from. 10 log for τ (power).

## Middle-ear reflex and the Eustachian tube
type: concept
keywords: stapedius reflex, acoustic reflex, middle-ear reflex, 70 dB, impulse protection, gunshot, Eustachian tube, pressure equalisation, cold, blocked ear
source: Lecture 10 §2.2 (course text)

- The **middle-ear (stapedius) reflex** acts above about **70 dB SPL** and reduces transmission by about 20 dB at 125 Hz, 10 dB at 1 kHz, under 5 dB above 2 kHz (mainly low frequencies).
- It takes **25–150 ms** to act, so it **does not protect against impulses** (gunshots, bangs).
- The **Eustachian tube** connects the middle ear to the throat and equalises static pressure when you swallow. Blocked (a cold) → under-pressure in the middle ear → drum pulled in → reduced sensitivity.

## The travelling wave and place coding in the cochlea
type: concept
keywords: travelling wave, place coding, basilar membrane, stiffness gradient, base high frequency, apex low frequency, characteristic frequency, cascade of low-pass filters, wave slows down, steep apical cliff, cochlear dispersion
source: Lecture 10 §3.1, §4; Week 10 P1

- The stapes pushes the oval window; a wave travels along the BM from **base to apex**. Each place has a characteristic frequency (CF).
- BM stiffness falls by orders of magnitude from base to apex: **base = high CF (≈ 20 kHz), apex = low CF (≈ 20 Hz)**, middle ≈ 1–4 kHz.
- As the wave moves apically: its **speed decreases** (it slows down approaching its CF place), its **amplitude grows** (resonance), and **beyond the peak it drops very fast**: the wave cannot travel past its own CF place.
- The phase lag piles up over many cycles before the peak.
- Envelopes for different frequencies have the same shape (slow rise from the base, steep cliff on the apical side), just shifted: higher frequency → peak nearer the base.
- Filter picture: a cascade of low-pass filters, lowest cut-off at the apex, highest at the base. A tone passes every section until the one whose cut-off equals its frequency.
- This asymmetry (shallow on the base/high-frequency side) is why a low tone masks high tones more than the reverse (upward spread of masking).
- The cochlea analyses sound by intensity, frequency content and timing.

## Greenwood place-frequency map
type: formula
keywords: Greenwood, place-frequency map, characteristic frequency, cochlear map, frequency at a place, place of a frequency, basilar membrane position, x from base, 20682, 61.765, 140.6, highest lowest frequency, mm per octave
source: Lecture 10 §3.2; Week 10 P1; toolkit T13 block A

**Use when:** frequency at a BM place, place of a frequency, highest/lowest audible frequency.

**Formula:** $F_c(x)=A\cdot10^{-Gx}-B$, inverse $x=-\dfrac1G\log_{10}\dfrac{F_c+B}{A}$
(plain: F = 20682*10^(-61.765*x) - 140.6; x = -log10((F+140.6)/20682)/61.765)

**Symbols:** A = 20682 Hz, G = 61.765 m⁻¹, B = 140.6 Hz; **x from the base, in metres**; cochlea length 34 mm in the exercise.

**Rules of thumb:** base (x = 0) 20 541 Hz; apex (34 mm) 23.7 Hz; 1 kHz at 20.4 mm; 2 kHz at 15.9 mm; 4 kHz at 11.3 mm; about log10(2)/G = 4.9 mm per octave where B is negligible (high-frequency half).

**Traps:** G is per metre: put x = 0.034, not 34. The −B term is negligible at the base but decides the answer at the apex (without it 164 Hz instead of 24 Hz). The textbook form 165.4(10^(0.06x) − 0.88) uses x in mm from the **apex**: same curve, other direction; use the form the problem gives.

**Example:** x = 12 mm: F = 20682·10^(−0.7412) − 140.6 = 3613 Hz. A 500 Hz tone peaks at x = −log10(640.6/20682)/61.765 = 24.4 mm from the base.

**MATLAB:** `F = 20682*10.^(-61.765*x) - 140.6;  x = -log10((F+140.6)/20682)/61.765`

## How to solve: Greenwood map problems
type: recipe
keywords: Greenwood recipe, highest frequency, lowest frequency, where does a tone peak, place on basilar membrane, cochlear length, frequency range of hearing, distance between two frequencies
source: Week 10 P1; toolkit T13 block A

**Recognise it by:** "cochlea modelled as cascaded low-pass filters with cut-off F = A·10^(−Gx) − B, x from the base, length L … lowest and highest frequency and where?" or "where does f peak?"

**Steps:**
1. Convert all places to metres from the base.
2. Highest frequency: x = 0 (base): F = A − B.
3. Lowest frequency: x = L (apex): F = A·10^(−GL) − B.
4. Place of a frequency: x = −(1/G)·log10((F + B)/A); convert to mm.
5. Distance between two tones: difference of their x values.

**Check:** result between about 20 Hz and 20.5 kHz; higher frequency must give smaller x.

**Example:** with A = 20682, G = 61.765, B = 140.6 and a 32 mm cochlea: highest 20682 − 140.6 = 20 541 Hz at the base; lowest 20682·10^(−1.9765) − 140.6 = 77.7 Hz at the apex. 8 kHz sits at 6.56 mm and 2 kHz at 15.95 mm: 9.4 mm apart for two octaves.

## The 1-D cochlea model: BM impedance and the exponential map
type: concept
keywords: 1-D cochlea model, basilar membrane impedance, mass stiffness damping, fluid coupling, exponential stiffness, characteristic frequency formula, Helmholtz, Bekesy, mass-spring-damper array
source: Lecture 10 §4

- The BM is modelled as a row of coupled **mass–spring–damper** elements, CF varying along x (Helmholtz 1863, von Békésy 1947).
- The travelling wave comes from **fluid coupling** (the fluid carries pressure along the duct) plus the **local BM impedance** Z(x, ω). Pressure difference p across the membrane: ∂²p/∂x² − (2iωρ/h)/Z(x, ω)·p = 0 (h = channel height, ρ = fluid density). Not for calculation, only understanding.
- Impedance terms: mass Z_M = iωm₀ (roughly constant along x); damping ≈ e^(−αx/2) (decreases with x); stiffness Z_K = k₀e^(−αx)/(iω): falls **exponentially** with x.
- Each place resonates where mass and stiffness cancel: CF(x) = (1/2π)·√(k₀/m₀)·e^(−αx/2). An exponential stiffness gives an exponential (log-spaced) frequency map, the shape of the Greenwood formula.
- The BM impedance is **not constant** along the membrane (an exam distractor claims it is).
- A passive model gives broad tuning; the sharp tuning of a living cochlea needs the active outer hair cells.

## Outer hair cells: the cochlear amplifier (electromotility)
type: concept
keywords: outer hair cells, OHC, cochlear amplifier, electromotility, active mechanism, live vs post-mortem, sharp tuning, level-dependent gain, compression, Ashmore, dancing hair cell
source: Lecture 10 §5; Lecture 9 §10

- Live vs post-mortem BM (Robles and Ruggero 2001): alive, a tall sharp peak at CF; dead, a low broad bump shifted down in frequency. A passive cochlea cannot explain the sharp tuning.
- **Inner hair cells are sensors** (transducers to the nerve). **Outer hair cells are actuators and sensors**: they sense the motion and push back.
- An isolated OHC **changes its length** when a voltage is applied (electromotility, Ashmore 1987): mechanical feedback = the **cochlear amplifier**.
- What the amplifier does at one place (course text): (1) sharp tuning at **low** levels, broad at high levels; (2) the peak frequency moves **down** with level; (3) compressive growth: 60 dB more input gives only about 25 dB more BM motion.
- The amplifier matters at low levels and hardly at all at high levels: level-dependent gain, larger for soft sounds.
- Destroy the OHCs (noise, age, ototoxic drugs): loss of sensitivity and sharp tuning (cochlear hearing loss), and loudness recruitment.
- OAEs exist only with working OHCs.

## Hair-cell transduction and nerve coding
type: concept
keywords: inner hair cell, transduction, receptor potential, half-wave rectification, low-pass filter, phase locking, spontaneous rate, auditory nerve, afferent fibres, 90-95 percent, envelope, fine structure
source: Lecture 10 §6

- Mechanical motion → biochemical dynamics in the hair cell → electrical spikes to the central nervous system.
- About **90–95 % of the afferent nerve fibres connect to the inner hair cells**.
- The IHC input–output function (receptor potential vs bundle deflection) is a saturating, **asymmetric** S-curve: deflection one way opens many more channels than the other way closes. That acts like a **half-wave rectifier with compression**.
- The cell membrane is a **low-pass filter** (cut-off around 1 kHz): at low frequencies the potential follows each cycle (AC); at high frequencies only the DC shift remains, so fine timing is lost and only the envelope survives.
- IHC and OHC tuning curves are almost the same as the BM tuning at that place: the sharp tuning is already mechanical.
- Nerve fibres fire mostly in one half of each cycle (**phase locking**) and rest at their spontaneous rate without sound. There is a delay between stapes and BM response (travel time to the place).

## Objective hearing measures: ABR versus OAE
type: concept
keywords: objective measures, auditory evoked potentials, AEP, ABR, otoacoustic emissions, OAE, newborn hearing screening, behavioural test, auditory neuropathy, OHC function, neural function
source: Lecture 10 §1, §9; self-check Q5

- Behavioural tests (press a button) fail for newborns and non-cooperative subjects, and do not show where in the chain a problem sits. Objective measures need no response.
- **Auditory evoked potentials (AEP, ABR):** voltage on the scalp after a sound. They show neural function along the pathway (nerve, brainstem) and give an objective **threshold estimate**. Generated as dipole potentials of the neural pathway.
- **Otoacoustic emissions (OAE):** sound recorded in the ear canal coming back out of the cochlea. They test **cochlear, especially outer-hair-cell, function** (mechanical). Used for **newborn hearing screening** (probe, click, about 30 s, pass/refer).
- OAE present but ABR absent → cochlear mechanics and OHCs work; the problem is at the inner hair cells, synapse or auditory nerve (neural, e.g. auditory neuropathy).
- An OAE does **not** test the nerve; an ABR does not isolate the OHCs.
- Invasive measurements (electrodes on the nerve, laser on the BM) are done in animals.

## Auditory brainstem response (ABR): waves, latency and threshold
type: concept
keywords: ABR, auditory brainstem response, wave V, wave I, latency, amplitude, click level, threshold estimation, vertex, mastoid, forehead electrodes, ACAP, far-field, cortical potentials, P1 N1 P2
source: Lecture 10 §7

- Scalp electrodes pick up peaks at different latencies. **Early peaks I–VI (first ≈ 10 ms)** come from the auditory nerve and brainstem = ABR. Later peaks (P1, N1, P2, up to hundreds of ms) come from the cortex.
- Recording: three surface electrodes, **vertex** (top of head), **mastoid** (behind the ear) and **forehead** (reference); insert earphone; shielded booth. A click gives waves I–VI within about 8 ms.
- The ABR is about **4 times smaller** than the ACAP (compound action potential near the cochlea). **Wave I = ACAP N1**: surface electrodes see the nerve itself.
- **Lower click level → smaller amplitude and longer latency.** Wave V latency ≈ 5.5 ms at 115 dB peSPL, ≈ 9 ms at 35 dB peSPL; it runs about 4 ms after the ACAP (nerve to upper brainstem).
- **Wave V is the most robust** component and can be followed down to near the behavioural threshold: that is how the hearing threshold is estimated objectively.
- A cochlear loss of 45 dB HL gave an ABR threshold around 75 dB SPL. Things can fail at the OHC (amplifier), IHC (transducer) or auditory nerve fibres.
- The ABR is the sum of many nerve fibres firing in sync, so a click gives a much clearer ABR than a slow tone.

## Signal averaging: SNR improves by 10 log10(n)
type: formula
keywords: signal averaging, ABR averaging, sweeps, epochs, SNR improvement, square root of n, 3 dB per doubling, evoked potential, EEG noise, time-locked
source: Lecture 10 §8; Week 10 P2a; toolkit T13 block C

**Use when:** evoked-potential averaging: SNR after n sweeps, sweeps needed, effect of doubling n.

**Formula:** $\mathrm{SNR}_1=20\log_{10}\dfrac{EP}{N}$, $\bar N=\dfrac{N}{\sqrt n}$, $\mathrm{SNR}_n=\mathrm{SNR}_1+10\log_{10}n$ dB
(plain: SNRn_dB = 20*log10(EP/N) + 10*log10(n))

**Symbols:** EP evoked-potential amplitude (identical every sweep); N noise rms per sweep; n number of averaged sweeps.

**Why:** n identical EPs sum to n·EP; n independent noises sum in **power** to nN², amplitude √n·N. Divide by n: EP stays, noise becomes N/√n. Amplitude SNR grows as √n, i.e. 20 log √n = 10 log n dB.

**Rules of thumb:** doubling n → +3.01 dB; ×10 → +10 dB; ×100 → +20 dB.

**Assumptions:** EP identical and time-locked; noise independent of the stimulus and from sweep to sweep. Noise synchronised with the stimulus (mains hum at a sub-multiple of 50 Hz, stimulus artefact) does not average out; clinics use odd rates such as 19.1/s.

**Traps:** 10 log n, not 20 log n. Two independent half-averages that agree = signal; if they disagree it is noise.

**Example:** EP = 0.2 µV, N = 4 µV: SNR₁ = 20 log10(0.05) = −26.0 dB. After 400 sweeps: −26.0 + 26.0 = 0 dB.

## How to solve: number of ABR sweeps and recording time for a target SNR
type: recipe
keywords: ABR sweeps needed, recording time, sweep rate, target SNR, averaging, number of averages, evoked potential, how long
source: Week 10 P2a–b; toolkit T13 block C

**Recognise it by:** "EP of a µV in noise of b µV per sweep, x sweeps per second; how many sweeps / how long for an SNR of y dB?"

**Steps:**
1. Single-sweep SNR: SNR₁ = 20 log10(EP/N).
2. Needed improvement: ΔSNR = SNR_target − SNR₁ (dB).
3. Sweeps: n = 10^(ΔSNR/10). Equivalent: n = (N/N_target)² with N_target = EP/10^(SNR_target/20). Round up.
4. Time: t = n / (sweep rate).

**Check:** every 10 dB of improvement costs a factor 10 in sweeps and time.

**Example:** EP = 0.2 µV, N = 4 µV, target +6 dB, 25 sweeps/s: SNR₁ = −26.0 dB, ΔSNR = 32.0 dB, n = 10^3.20 = 1593 sweeps, t = 1593/25 = 63.7 s.

**MATLAB:** `SNR1 = 20*log10(EP/N); n = 10^((SNRt - SNR1)/10); t = n/rate`

## How to solve: averaging with artifact sweeps, with and without rejection
type: recipe
keywords: artifact rejection, artefact sweeps, mixed noise, effective noise, noise power average, swallowing, movement artefacts, ABR, rejected sweeps, recording time saved
source: Week 10 P2c; toolkit T13 block C

**Recognise it by:** "a fraction w of the sweeps has noise N₂ (artefacts), the rest N₁ … sweeps and time for y dB with and without artefact rejection?"

**Steps:**
1. Mean noise **power** per sweep: P = (1 − w)·N₁² + w·N₂²; N_eff = √P.
2. Target residual noise: N_target = EP / 10^(SNR_target/20).
3. No rejection: n = P / N_target² sweeps; t = n/rate.
4. With rejection: only clean sweeps are averaged: n_clean = (N₁/N_target)²; presented n_total = n_clean/(1 − w); t = n_total/rate.
5. Time ratio = t_noRej / t_rej.

**Check:** never average the amplitudes ((1−w)N₁ + wN₂): that underestimates the noise. The rejected sweeps still cost time.

**Example:** EP = 0.2 µV, 95 % sweeps at 4 µV, 5 % at 40 µV, target +6 dB, 25 sweeps/s. P = 0.95·16 + 0.05·1600 = 95.2 µV², N_eff = 9.76 µV. N_target = 0.2/10^0.3 = 0.1002 µV. No rejection: n = 95.2/0.1002² = 9475 sweeps, 379 s. With rejection: n_clean = (4/0.1002)² = 1593, presented 1593/0.95 = 1677, 67.1 s. Rejection is 5.65× faster. (Wrong amplitude average: 5.8 µV.)

## How to solve: OAE latency to place to frequency (cochlear dispersion)
type: recipe
keywords: OAE latency, click-evoked otoacoustic emission, roundtrip time, travelling wave speed, place, frequency, cochlear dispersion, CEOAE, TEOAE, delayed ringing
source: Week 10 P3; Lecture 10 §9; toolkit T13 block B

**Recognise it by:** "a click-evoked emission has components at t₁, t₂ … ms; wave speed in the cochlea c m/s; which frequencies?" (or the reverse: expected latency of a frequency).

**Steps:**
1. Halve the roundtrip: one-way time t/2 (the wave goes in to its CF place and comes back).
2. Place: x = c_BM · t/2 (metres from the base).
3. Frequency from the Greenwood map: F = A·10^(−Gx) − B (A = 20682, G = 61.765 m⁻¹, B = 140.6).
4. Reverse: x = −(1/G) log10((F + B)/A), t_roundtrip = 2x/c_BM.

**Check:** later components = lower frequencies (further to travel). High frequencies return first.

**Example:** c_BM = 3 m/s. Roundtrip 8 ms → x = 3·0.004 = 12 mm → F = 3613 Hz. Roundtrip 4 ms → x = 6 mm → F = 8670 Hz. Reverse: 2 kHz sits at 15.95 mm → roundtrip 2·0.01595/3 = 10.6 ms.

**Traps:** forgetting to halve the roundtrip; x in mm in the formula. The model puts all delay in the cochlea at constant speed (real waves slow down near CF).

## Otoacoustic emissions: types by stimulus (SOAE, SFOAE, DPOAE, TEOAE)
type: table
keywords: otoacoustic emissions, OAE types, SOAE, spontaneous, SFOAE, stimulus frequency, DPOAE, distortion product, 2f1-f2, TEOAE, CEOAE, transient evoked, click evoked, probe, ear canal microphone
source: Lecture 10 §9, §9.1

OAEs are low-level sounds generated by the cochlea and recorded with a sensitive microphone in the sealed ear canal; a **consequence of active cochlear mechanics** (no working OHCs, no OAE). Probe = two small speakers (f₁, f₂) + microphone.

| Type | Stimulus | Where the emission is found |
|---|---|---|
| SOAE, spontaneous | **none** | narrow spectral peaks (e.g. 0.5–3 kHz); only in some normal ears |
| SFOAE, stimulus-frequency | one pure tone | at the **same** frequency as the tone (overlaps in time and frequency: the hardest to separate) |
| DPOAE, distortion-product | two tones f₁ < f₂, ratio f₂/f₁ ≈ 1.2 | at **2f₁ − f₂**, not in the stimulus: separated in frequency |
| TEOAE / CEOAE, transient/click-evoked | clicks, tone bursts | delayed tail 5–40 ms after the click: separated in time |

- Click into the ear: 0–2 ms = direct response (transducer, canal ringing); 5–40 ms at about 100× smaller scale = the OAE, late because it travelled to the CF place and back.
- Example: primaries 3000 and 3600 Hz → DPOAE at 2·3000 − 3600 = 2400 Hz.

## Reflection-source versus distortion-source OAEs (phase behaviour)
type: concept
keywords: reflection source, distortion source, place-fixed, wave-fixed, OAE phase, phase gradient, irregularities, nonlinearity, reverse travelling wave, DPOAE phase flat, SFOAE CEOAE phase rotates
source: Lecture 10 §9.2

- All evoked OAEs travel out as **reverse travelling waves** through the middle ear; the ear drum acts as a loudspeaker.
- **Reflection source (place-fixed):** needs **irregularities** in the cochlea (random variations in the OHC rows), not nonlinearity. Fixed to a **place** on the BM. Phase **rotates rapidly** with frequency (many cycles). Examples: **SFOAE** (low level) and **CEOAE/TEOAE**.
- **Distortion source (wave-fixed):** needs **nonlinearity** (the OHC's saturating transfer), not irregularity. Moves with the wave. Phase **almost flat** with frequency (with f₂/f₁ fixed the whole pattern scales along the cochlea). Example: **DPOAE** at 2f₁ − f₂.
- Why phase differs: raising frequency moves the travelling wave towards the base; a fixed irregularity sits deeper in the wave's phase pattern, so its phase changes a lot; a distortion made by the wave moves with it.
- Data: SFOAE phase falls through about 30 cycles from 1 to 7 kHz; DPOAE phase stays near 0; CEOAE phase falls about 13 cycles over 1–2.4 kHz, so CEOAEs are reflection-source emissions.

## Traps in physiological acoustics (Lecture 10)
type: trap
keywords: physiology traps, Greenwood units, roundtrip, averaging 10 log n, noise power, OHC IHC, DPOAE frequency, stapedius reflex impulse, middle ear 20 log, base apex
source: Lecture 10 §10

- Greenwood x is in **metres from the base**; G = 61.765 is per metre.
- Base = high frequency, apex = low frequency, although the BM is narrowest at the base.
- OAE roundtrip ≠ one way: halve the latency before converting to distance.
- Averaging gains **10 log10 n** (amplitude SNR ∝ √n), 3 dB per doubling, not 6.
- Mixed sweeps: average the noise **powers**, then take the square root.
- Artifact rejection: count the thrown-away sweeps in the time (n_clean/(1 − w)).
- IHC = sensor, OHC = amplifier. An OAE tests the OHCs, not the nerve.
- Middle ear ≈ 25 dB (pressure ratio 18 → 20 log); air–water τ ≈ 1.1·10⁻³ → ≈ 30 dB (power → 10 log).
- The stapedius reflex is too slow (25–150 ms) to protect against impulses.
- DPOAE frequency is **2f₁ − f₂**, below both primaries; not f₂ − f₁ and not 2f₂ − f₁.
- Post-mortem BM: broad, insensitive and shifted down: the passive cochlea is not sharp enough.
- Lower stimulus level: ABR wave V gets **later and smaller**, not earlier.
