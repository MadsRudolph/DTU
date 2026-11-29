# Hearing: frequency selectivity and masking (34840 Lecture 9)

## The cochlea as a filter bank: place coding on the basilar membrane
type: concept
keywords: basilar membrane, BM, place coding, frequency-to-place, tonotopic, base, apex, travelling wave, characteristic frequency, CF, filter bank, von Bekesy, cochlear map, frequency selectivity
source: Lecture 9 §2, §3; Lecture 10 §3

- The inner ear works as a bank of overlapping band-pass filters. Each place on the basilar membrane (BM) responds best to one frequency, its characteristic frequency (CF).
- The BM is narrow and stiff at the **base** (next to the stapes, 0 mm) and wide and floppy at the **apex** (about 35 mm).
- **High frequencies peak near the base, low frequencies near the apex.** It feels backwards (narrow end = high frequency), but stiff means high resonance frequency.
- A sound sets up a travelling wave that always runs from base to apex. It grows until it reaches the place tuned to its frequency, then dies quickly.
- A complex sound excites many places at once, one per component: "frequency selectivity begins with a mechanical frequency-to-place transformation".
- Equivalent picture (2023 exam wording): the BM is a series of cascading low-pass filters, lowest cut-off at the apex, highest at the base.
- Each nerve fibre inherits the tuning of its place. Frequency selectivity is what lets you follow one voice at a party (cocktail party effect).
- Two components in the same filter are unresolved; in different filters they are heard as separate tones.
- Von Békésy saw the travelling wave in cadaver cochleae (Nobel prize 1961).

## Masking: definitions and why it measures the auditory filters
type: concept
keywords: masking, masked threshold, threshold of audibility, masker, signal, amount of masking, psychophysics, masked audiogram, absolute threshold
source: Lecture 9 §1, §3

- **Masking (process):** the threshold of audibility of one sound is raised by the presence of another (masking) sound.
- **Masking (amount):** the number of dB by which that threshold is raised.
- Psychophysics links physical quantities (pressure, frequency, intensity) to perceived ones (loudness, pitch, timbre, just-noticeable differences). You cannot probe a living person's BM, so the auditory filters are inferred from what the listener can and cannot hear in masking experiments.
- Key rule: a tone is masked only by the noise that gets **into its own auditory filter** (the filter centred on the tone).
- The masked threshold of a narrow noise band at 500 Hz is a peak around the masker: steep on the low-frequency side, spreading far up in frequency on the high side, more so the louder the masker (upward spread of masking).
- Partial masking: the masker does not make a sound inaudible but makes it quieter.
- Applications: perceptual audio coding (MP3/AAC put quantisation noise where it is masked), hearing-aid compression, auditory models for speech recognition, sound quality measures, clinical diagnostics.

## ERB: equivalent rectangular bandwidth of the auditory filter (Glasberg and Moore)
type: formula
keywords: ERB, equivalent rectangular bandwidth, auditory filter bandwidth, Glasberg Moore, 24.7, 4.37, critical bandwidth, Cambridge, filter width
source: Lecture 9 §6; Week 9 P1.1; toolkit T12 block A

**Use when:** the question asks for the auditory filter width, or for a masked threshold / "same filter?" decision, and says ERB or "auditory filter".

**Formula:** $\mathrm{ERB}=24.7\,(4.37F+1)$ Hz, with $F$ in **kHz**
(plain: ERB = 24.7*(4.37*F + 1), F in kHz)

**Definition:** the width of a rectangular filter with the same peak gain and the same area (same white-noise power passed) as the real filter.

**Rules of thumb:** at low frequency the ERB tends to 24.7 Hz; at high frequency it is about 11 % of the centre frequency (constant-Q). Each ERB covers about 0.89 mm of BM. The ERB is narrower than a third octave above about 200 Hz (the ear is sharper than a third-octave analyser).

**Traps:** F is in kHz: 1 kHz → F = 1, not 1000. ERB ≠ Zwicker critical band ≠ third octave (at 1 kHz: 132.6, 162.2, 231.6 Hz).

**Example:** at 3 kHz: ERB = 24.7·(4.37·3 + 1) = 24.7·14.11 = 348.5 Hz (11.6 % of 3 kHz).

**MATLAB:** `ERB = 24.7*(4.37*F + 1)  % F in kHz`

## Bandwidth scales: ERB, Bark critical band and third octave
type: table
keywords: ERB, critical band, Bark, Zwicker, Munich, Cambridge, third octave, one-third octave, bandwidth comparison, 24 critical bands
source: Lecture 9 §6, §7

Formulas ($F$ in kHz): ERB = 24.7(4.37F + 1); critical band (Zwicker, Bark) = 25 + 75(1 + 1.4F²)^0.69; third octave = (2^(1/6) − 2^(−1/6))·f = 0.232·f.

| Centre frequency | ERB (Hz) | Critical band, Bark (Hz) | Third octave (Hz) |
|---|---|---|---|
| 100 Hz | 35.5 | 100.7 | 23.2 |
| 250 Hz | 51.7 | — | 57.9 |
| 500 Hz | 78.7 | — | 115.8 |
| 1 kHz | 132.6 | 162.2 | 231.6 |
| 2 kHz | 240.6 | 300.8 | 463.2 |
| 4 kHz | 456.5 | — | 926 |
| 10 kHz | 1104 | 2306 | 2316 |

- The two schools disagree at **low frequencies**: Zwicker's critical band levels off at about 100 Hz below 500 Hz; the ERB keeps shrinking towards 25 Hz. Notched-noise data follow the ERB.
- Above about 500 Hz the critical band is close to a third octave.
- Bark scale: 24 critical bands stacked edge to edge cover the audible range (band 1 = 0–100 Hz, band 8 = 920–1080 Hz).
- If the exam says ERB, use the ERB formula.

## Power spectrum model of masking
type: formula
keywords: power spectrum model, masked threshold, P_s, k, signal-to-noise ratio at filter output, W(f), N(f), auditory filter, noise spectrum level, dB/Hz, rectangular filter
source: Lecture 9 §5; Week 9 P1, P3; toolkit T12 block B

**Use when:** threshold of a tone in noise, or the noise needed to mask a tone.

**Formula:** $P_s=k\int_0^\infty W(f)\,N(f)\,df$. Rectangular filter of width ERB, noise of flat density $N_0$:
$$L_s=N_{0,\mathrm{dB}}+10\log_{10}k+10\log_{10}\min(\Delta f_{\rm noise},\ \mathrm{ERB})$$
(plain: Ls = N0dB + 10*log10(k) + 10*log10(min(df_noise, ERB)))

**Symbols:** $P_s$ signal power at threshold; $W(f)$ filter power response centred on the signal; $N(f)$ masker power spectral density (W/m²/Hz); $N_{0,\rm dB}$ noise spectrum level in dB/Hz re 10⁻¹² W/m²; $k$ the signal-to-noise power ratio needed at the filter output (e.g. 0.3 → −5.23 dB).

**Assumptions:** the listener uses one filter, centred on the signal; only noise inside that filter counts; detection = fixed SNR at its output.

**Traps:** dB/Hz is a density: add 10 log10(bandwidth). Noise narrower than the ERB: use the noise bandwidth, and the threshold no longer depends on frequency.

**Example:** tone at 2 kHz, white noise 30 dB/Hz, k = 0.3: L_s = 30 − 5.23 + 10 log10(240.6) = 30 − 5.23 + 23.81 = 48.6 dB SPL.

## How to solve: masked threshold of a tone in noise
type: recipe
keywords: masked threshold, threshold of a tone in noise, broadband noise, white noise, narrowband noise, spectrum level, dB/Hz, ERB, k, which tone is easiest to detect, power spectrum model
source: Week 9 P1.2–1.3; Lecture 9 §5–6; toolkit T12 block B

**Recognise it by:** "tone at f in noise of X dB/Hz", "detection requires an SNR k at the filter output", "rectangular auditory filters", "at what level is the tone just audible?"

**Steps:**
1. ERB at the tone frequency: ERB = 24.7(4.37F + 1), F in kHz.
2. Effective noise bandwidth in the filter: Δf = min(noise bandwidth, ERB). Broadband (white) noise → Δf = ERB.
3. Threshold: L_s = N0_dB + 10 log10(k) + 10 log10(Δf).
4. Optional linear form: N0 = 10⁻¹²·10^(N0_dB/10) W/(m²Hz), P_s = k·N0·Δf, L_s = 10 log10(P_s/10⁻¹²).

**Check:** in white noise the threshold rises with frequency (wider ERB lets in more noise): about flat at low f, then +3 dB per octave. So a low tone is the easiest to detect. A noise narrower than every ERB gives the same threshold at all frequencies.

**Example:** N0 = 30 dB/Hz, k = 0.3. (a) Broadband noise, tone at 2 kHz: ERB = 240.6 Hz → L_s = 30 − 5.23 + 23.81 = 48.6 dB. (b) Noise only 50 Hz wide centred on a 4 kHz tone (ERB 456.5 Hz > 50 Hz): L_s = 30 − 5.23 + 10 log10(50) = 30 − 5.23 + 16.99 = 41.8 dB; the same 41.8 dB at any frequency where the ERB exceeds 50 Hz.

**MATLAB:** `Ls = N0dB + 10*log10(k) + 10*log10(min(dfn, 24.7*(4.37*F+1)))`

## How to solve: noise spectrum level needed to mask a tone (or several tones)
type: recipe
keywords: noise level needed to mask, required noise density, spectrum level, mask a tone, mask combination tones, N0 required, W/(m2 Hz), power spectrum model reversed
source: Week 9 P3.3; toolkit T12 block D

**Recognise it by:** "which noise spectrum level (dB/Hz or W/m²/Hz) just masks the tone(s)?"

**Steps:**
1. For each tone: ERB at its frequency.
2. Required density for that tone: N0_dB = L_tone − 10 log10(k) − 10 log10(ERB).
3. With several tones in separate filters, each is detected in its own filter: the tone needing the **highest** N0 sets the answer (usually the loudest).
4. Check the others: masked threshold L_s = N0_dB + 10 log10(k·ERB) at their frequency must be ≥ their level.
5. Linear: N0 = 10⁻¹² · 10^(N0_dB/10) W/(m²·Hz).

**Check:** the prefix. 21.9 dB/Hz is 1.54·10⁻¹⁰ W/(m²Hz) = 154 pW, not mW (the official Week 9 solution prints "mW", a slip).

**Example:** tone 50 dB SPL at 4 kHz, k = 0.3: ERB = 456.5 Hz, N0_dB = 50 + 5.23 − 26.59 = 28.6 dB/Hz = 10⁻¹²·10^2.863 = 7.3·10⁻¹⁰ W/(m²Hz). Several tones: 950 Hz at 53.75 dB, 900 Hz at 47.5 dB, 850 Hz at 41.25 dB, k = 0.3: the 950 Hz tone needs 53.75 − 10 log10(0.3·127.2) = 37.9 dB/Hz; that noise gives thresholds 53.6 dB at 900 Hz and 53.4 dB at 850 Hz, above both tones, so 37.9 dB/Hz masks all three.

## Fletcher's band-widening experiment and the critical band
type: concept
keywords: Fletcher, band-widening, critical band, critical bandwidth, noise bandwidth, threshold vs bandwidth, 3 dB per doubling, knee, constant spectrum level
source: Lecture 9 §4

- Setup (Fletcher 1940): threshold of a tone in band-pass noise centred on the tone. The noise **spectrum level** (power per Hz) is fixed; the bandwidth is widened.
- While the noise band is narrower than the auditory filter, every extra hertz of noise gets in: the threshold rises **3 dB per doubling** of bandwidth.
- Once the band is wider than the filter, extra noise falls outside it: the threshold **stops rising**.
- The bandwidth at the knee is the **critical bandwidth**. Fletcher's data at 2 kHz put it near 400 Hz, wider than both the ERB (241 Hz) and Zwicker's critical band (301 Hz); the data are noisy. Use the ERB formula in calculations.
- The same knee appears in loudness: loudness versus bandwidth (fixed total power) is flat up to the critical bandwidth and rises beyond it (loudness summation).

## Measuring the filter shape: low-pass noise, off-frequency listening, notched noise
type: concept
keywords: notched noise, Patterson, off-frequency listening, low-pass noise masker, filter shape, auditory filter measurement, masking experiment design
source: Lecture 9 §5.1–5.2; toolkit T12 block G

- Low-pass noise method: fix the tone at f0, put the noise edge Δf below it. The derivative of the threshold vs edge frequency gives the filter shape: W(f0 − Δf) ∝ dP_s/d(f0 − Δf). Masking curves must be transformed (differentiated) to give the filter shape; they are not the shape directly.
- **Off-frequency listening:** with noise on one side only, the listener uses a filter shifted **away** from the noise (up, for low-pass noise). It loses a little signal but much more noise, so the measured filter comes out **too sharp**.
- **Notched noise** (Patterson): noise on **both** sides of the tone with a notch of width 2Δf. Shifting the filter now lets in more noise from the other side, so off-frequency listening no longer pays. This is the standard method.
- The measured filter shape depends on the masker level (filters are level dependent), and the bandwidth depends on frequency (ERB formula).
- Masking-experiment question (2022 type): the true statement is that notched noise is preferred to avoid detection through a neighbouring filter with better SNR.

## Rounded-exponential (roex) auditory filter shape
type: formula
keywords: roex, rounded exponential, filter shape, p parameter, g normalised frequency, auditory filter attenuation, 3 dB bandwidth, ERB = 4fc/p
source: Lecture 9 §5.2; toolkit T19 block A

**Use when:** the filter's attenuation at an offset from its centre is needed, or a masker sits off the tone's frequency.

**Formula:** $W(g)=(1+pg)\,e^{-pg}$, $g=|f-f_c|/f_c$; area gives $\mathrm{ERB}=4f_c/p$, so $p=4f_c/\mathrm{ERB}$
(plain: W = (1+p*g)*exp(-p*g); p = 4*fc/ERB)

**Symbols:** $W$ power gain (1 at centre); $g$ normalised distance from the centre; $p$ sharpness (larger p = sharper, steeper skirts).

**Rules of thumb:** at 1 kHz p = 30.2. The −3 dB points sit at pg = 1.678, so the 3 dB bandwidth = 0.84·ERB. With a floor for large dynamic range: W = (1 − r)(1 + pg)e^(−pg) + r.

**Traps:** the roex is symmetric; real filters at high level broaden on the **low**-frequency side. "ERB = 4fc/p" is the note's own derivation (not on the slides).

**Example:** filter at 2 kHz: ERB = 240.6 Hz, p = 8000/240.6 = 33.25. At 2.2 kHz, g = 0.1, pg = 3.325: W = 4.325·e^(−3.325) = 0.156 = −8.1 dB.

**MATLAB:** `p = 4*fc/(24.7*(4.37*fc/1000+1)); g = abs(f-fc)/fc; WdB = 10*log10((1+p*g).*exp(-p*g))`

## How to solve: tone masked by a narrow masker at another frequency (roex filter)
type: recipe
keywords: off-frequency masker, narrowband masker, masked threshold, roex, filter attenuation, tone masked by tone, power spectrum model
source: toolkit T19 block B; Lecture 9 §5

**Recognise it by:** "a narrowband masker at f_m and L_m dB; threshold of a tone at f_c?" with a roex filter or a given p.

**Steps:**
1. ERB at the **tone** frequency (the filter is centred on the signal), p = 4f_c/ERB.
2. g = |f_m − f_c|/f_c.
3. Filter gain at the masker: W = (1 + pg)e^(−pg); in dB 10 log10 W.
4. Threshold: L_s = L_m + 10 log10 W + 10 log10 k.

**Check:** with a symmetric roex a masker above or below at the same offset gives the same threshold. Reality: at high levels a masker **below** the tone masks more (upward spread of masking).

**Example:** tone at 2 kHz, narrowband masker at 2.2 kHz, 75 dB SPL, k = 0.3: p = 33.25, g = 0.1, W = −8.08 dB → L_s = 75 − 8.08 − 5.23 = 61.7 dB SPL.

**MATLAB:** `Ls = Lm + 10*log10((1+p*g)*exp(-p*g)) + 10*log10(k)`

## How to solve: do two tones fall in the same auditory filter?
type: recipe
keywords: two tones, same auditory filter, separate filters, beats, beating, fluctuation, resolved, unresolved, rectangular filters, roughness, two pure tones perceived
source: Lecture 9 §3; toolkit T12 block E; old exam type (two pure tones)

**Recognise it by:** "two pure tones f_a and f_b presented together … perceived as one tone fluctuating at … or as two separate tones?"

**Steps:**
1. Mid frequency f_m = (f_a + f_b)/2, ERB = 24.7(4.37 f_m + 1) with f_m in kHz.
2. Compare the spacing |f_b − f_a| with the ERB.
3. Spacing < ERB: same filter → heard as **one tone that fluctuates (beats) at |f_b − f_a| Hz**.
4. Spacing > ERB: separate filters → heard as **two separate tones**.

**Check:** the distractor options usually name a combination tone. The strong cubic difference tone is 2f₁ − f₂ (below the lower tone); an option at 2f₂ − f₁ (above the upper tone) is a trap. Nonlinear distortion arises in the cochlea, not the middle ear.

**Example:** 1200 + 1300 Hz: ERB(1.25 kHz) = 159.6 Hz > 100 Hz → one tone beating at 100 Hz. 2000 + 2500 Hz: ERB(2.25 kHz) = 267.6 Hz < 500 Hz → two separate tones. Cubic difference tone of 2000/2500 Hz: 2·2000 − 2500 = 1500 Hz.

## How to solve: combination tone frequencies and levels
type: recipe
keywords: combination tones, cubic difference tone, 2f1-f2, 3f1-2f2, distortion product, difference tone, f2-f1, combination tone level, nonlinear cochlea
source: Week 9 P3.2; toolkit T12 block C; Lecture 9 §9

**Recognise it by:** "two tones f₁ < f₂ … the three combination tones closest to f₁ … their levels by the rule …"

**Steps:**
1. Spacing Δ = f₂ − f₁.
2. Combination tones below f₁: f_CT = f₁ − n·Δ, n = 1, 2, 3 → 2f₁ − f₂, 3f₁ − 2f₂, 4f₁ − 3f₂. The n = 1 tone (cubic difference tone) is the strongest.
3. Levels: use the rule the problem gives. The Week 9 sheet rule (f₁ = 1 kHz, f in kHz): L_CT = L₁ + 125(f_CT − 1).
4. The simple difference tone f₂ − f₁ is far away in frequency and is not one of the "closest".
5. If asked about masking them: each tone is detected in its own ERB (see the noise-density recipe).

**Check:** all three lie **below** f₁; when f₂ rises they fall (move opposite to f₂).

**Example:** f₁ = 1 kHz, f₂ = 1.05 kHz, L₁ = 60 dB: Δ = 0.05 kHz → 950, 900, 850 Hz; levels 60 + 125(−0.05) = 53.75, 60 + 125(−0.10) = 47.5, 60 + 125(−0.15) = 41.25 dB SPL.

**MATLAB:** `fCT = f1 - (1:3)*(f2-f1); LCT = L1 + 125*(fCT - 1)  % f in kHz`

## Combination tones: where they come from and what hearing loss does to them
type: concept
keywords: combination tones, cubic difference tone, nonlinearity, cochlear nonlinearity, distortion product, DPOAE, otoacoustic emission, hearing loss, two loudspeakers demo
source: Lecture 9 §9, §10; Week 9 P3.1, P3.4

- Combination tones are produced by the **nonlinear basilar-membrane response** (the compressive, active outer-hair-cell mechanism). A linear system cannot create frequencies that are not in its input.
- They are made **in the cochlea, not in the air**: they are heard even when f₁ and f₂ come from two separate loudspeakers (lecture demo: f₂ rises, the combination tone falls).
- The strongest is the cubic difference tone 2f₁ − f₂, below f₁. Others: 3f₁ − 2f₂, …, and the difference tone f₂ − f₁.
- The same distortion leaks back out of the ear as a distortion-product otoacoustic emission (DPOAE) at 2f₁ − f₂.
- **Sensorineural (OHC) hearing loss makes the cochlea more linear**: less compression, so combination tones get **weaker** or vanish.
- Not the middle ear: middle-ear nonlinearity is not the source.

## Level dependence: auditory filters broaden with level, on the low-frequency side
type: concept
keywords: level dependence, auditory filter broadening, asymmetric filter, frequency selectivity vs level, nonlinear auditory filter, high level, low-frequency side
source: Lecture 9 §8; old exam type (selectivity vs level)

- If the auditory filters were linear their shape would not depend on the level used to measure them. It does.
- At 1 kHz and a medium level (about 50 dB SPL) the filter is roughly symmetric on a linear frequency axis.
- At high levels it becomes strongly asymmetric: the **low-frequency side broadens**, the high side stays steep.
- So **frequency selectivity decreases with level**: tuning is sharp for soft sounds, broad for loud ones.
- Reason: the outer-hair-cell gain sharpens the tip only at low levels; at high levels the gain saturates and the broad passive tuning dominates. In a dead (passive) cochlea tuning would be fixed and broad.
- The peak frequency of a BM place also shifts down with level (course text, almost an octave at 80 dB).
- Wrong statements to reject: "filters sharpen with level", "tuning is a fixed property of the BM", "selectivity improves only at high frequency".

## Excitation pattern, masking pattern and the upward spread of masking
type: concept
keywords: excitation pattern, masking pattern, masked audiogram, upward spread of masking, asymmetric masking, low tone masks high, filters vs excitation patterns, mirror image
source: Lecture 9 §8, §9

- **Auditory filter:** fix the signal, vary the masker → the filter at one place.
- **Masking pattern** (masked audiogram): fix the masker, vary the signal frequency.
- **Excitation pattern:** the masker's output from every filter plotted against each filter's centre frequency: how strongly the masker excites each BM place. Masking patterns look like excitation patterns.
- Filters and excitation patterns are **mirror images**. Even with symmetric filters the excitation pattern falls steeply below the masker and slowly above it (filters above the masker are wider and their low skirts pick it up).
- At high level the filters broaden on their **low** side, so the excitation pattern broadens on the **high** side: the **upward spread of masking**. A loud low sound masks higher sounds much more than a loud high sound masks lower ones.
- The upward spread is strongly **level dependent** (grows with masker level). Course text: narrow-band masking slopes about 100 dB/octave on the low side (almost level independent) and about 60 dB/octave on the high side (shallower at higher level). "Masking increases non-linearly with level."
- Same asymmetry from the BM mechanics: the travelling wave rises slowly from the base and drops steeply past its CF place.
- Do not swap them: filters broaden low, excitation/masking patterns broaden high.

## Basilar-membrane input-output function: cochlear compression and the active mechanism
type: concept
keywords: input-output function, compression, cochlear amplifier, active mechanism, outer hair cells, OHC, post-mortem, Ruggero, compression ratio, 0.18 dB/dB, dynamic range compression, gain
source: Lecture 9 §10; Lecture 10 §5

- BM velocity versus input level for a tone at CF (Ruggero 1997, CF 11 kHz): slope about **0.96 dB/dB** at low levels (linear, large gain), **0.18 dB/dB** at mid levels (30–80 dB: compression ≈ 5.6:1), about **0.52 dB/dB** above 90 dB (≈ 2:1).
- **Post-mortem** the response is linear (slope 1) and much lower at low levels. The difference is the **active mechanism**: the outer hair cells push on the BM and amplify soft sounds.
- Gain is large for soft sounds and small for loud ones: that is the compression. A wide input range (about 0–100 dB) is squeezed into a smaller range of BM motion.
- Amplification and compression act **only near CF**. Well below CF the response is linear.
- Consequence: the cochlear filter is sharp and tall at low levels (gain at the tip) and broader at high levels.
- Normal cochlea: high sensitivity near CF, sharp tuning at low/moderate levels, compressive growth. Reduced amplification (OHC loss): raised thresholds, broad tuning, less compression, abnormally fast loudness growth.

## Sensorineural (cochlear) hearing loss: what changes
type: concept
keywords: sensorineural hearing loss, cochlear hearing loss, outer hair cell damage, OHC loss, broad auditory filters, reduced frequency selectivity, loss of compression, recruitment, hearing impairment, conductive loss
source: Lecture 9 §10, §11; old exam types (sensorineural impairment, broad filters)

- Cause in this course: damage to the **outer hair cells** (noise, age, ototoxic drugs), which provide frequency-specific amplification and compression.
- Effects: **raised thresholds** (reduced sensitivity), **broader auditory filters** (reduced frequency selectivity), **less cochlear compression** (more linear), **loudness recruitment**, more masking, **weaker combination tones**.
- Why broader filters: the sharp tip came from the OHC active gain near CF; without it only the broad passive tuning is left. It is **not** a changed stiffness gradient and **not** a shift to apical filters or to broader nerve fibre areas.
- Result in practice: speech in noise and music sound muddier even when everything is loud enough (Baer and Moore's simulation smears the spectrum by broadening the filters by about 3).
- A **conductive** loss (blocked canal, middle ear) just attenuates sound; that is not sensorineural.
- "Selectively decreases high-frequency sensitivity" is often true for age-related loss but is not what defines a sensorineural loss.

## Loudness recruitment
type: concept
keywords: loudness recruitment, abnormal loudness growth, loudness growth rate, hearing loss, OHC, compression loss, raised threshold
source: Lecture 9 §10; Lecture 10 §5; old exam type

- Definition: in a sensorineural (OHC) hearing loss the threshold is raised, but above threshold loudness **grows faster than normal** with level, and at high levels it catches up with normal loudness.
- Cause: loss of the outer-hair-cell gain. Soft sounds lose their amplification; loud sounds never got much gain anyway. A missing compressor = faster growth.
- It is a **greater** rate of growth of loudness vs level, not smaller.
- It is caused primarily by **outer** hair cell loss, not inner hair cells.
- It shows across the whole range above the raised threshold, not only at high levels.
- Course text addition: impaired listeners may have a loudness at threshold clearly above zero ("softness imperception").

## Loudness level (phon) and loudness (sone)
type: formula
keywords: loudness, sone, phon, loudness level, Stevens power law, twice as loud, 10 phon, 40 phon, equal loudness
source: Lecture 9 §12; toolkit T12 block F, T19 block E

**Use when:** converting loudness level (phon) to loudness (sone) or back, or "how much louder".

**Formula:** $N=2^{(L_N-40)/10}$ sone; inverse $L_N=40+10\log_2 N$ phon
(plain: N = 2^((LN-40)/10); LN = 40 + 10*log2(N))

**Symbols:** $L_N$ loudness level in phon (for a 1 kHz tone, phon = dB SPL); $N$ loudness in sone.

**Rules of thumb:** 1 sone = 40 phon. +10 phon = twice as loud; −10 phon = half as loud.

**Traps:** phon equals dB SPL only at 1 kHz. A sound level meter with A- or C-weighting does not measure loudness (no masking, no summation across filters); loudness needs ISO 532 software.

**Example:** 65 phon → 2^2.5 = 5.66 sone. A sound of 6 sone → 40 + 10 log2(6) = 65.8 phon.

**MATLAB:** `N = 2.^((LN-40)/10); LN = 40 + 10*log2(N)`

## How to solve: which of two equal-power noise bands sounds louder? (loudness summation)
type: recipe
keywords: loudness summation, noise bands, same intensity, same power, bandwidth vs loudness, louder, equally loud, ERB, critical band
source: Week 9 P2; toolkit T19 block D

**Recognise it by:** "two noise bands with the same intensity and centre frequency, bandwidths B₁ and B₂: which is louder?"

**Steps:**
1. ERB at the centre frequency.
2. Compare each bandwidth with the ERB.
3. Both inside one filter (both ≤ ERB): only total power counts → **equally loud**.
4. One wider than the ERB: its power spreads over several filters → that one is **louder** (loudness summation across filters).

**Why:** each channel compresses its input; splitting the same power over two channels gives two less-compressed outputs whose loudness adds. Inside one filter the bandwidth is invisible.

**Check:** loudness vs bandwidth at fixed power is flat up to the critical bandwidth, then rises.

**Example:** centre 500 Hz, ERB = 78.7 Hz; bands of 60 Hz and 120 Hz with equal power → the 120 Hz band is louder. Centre 2 kHz, ERB = 240.6 Hz; same two bands → both inside one filter, equally loud.

## Temporal masking, temporal integration and other masking facts
type: concept
keywords: forward masking, backward masking, post-masking, pre-masking, temporal masking, 200 ms, 20 ms, temporal integration, 100 ms, partial masking, sound level meter loudness
source: Lecture 9 §12 (course text §2.4.2–2.5)

- **Forward masking (post-masking):** a strong sound masks a weak one that comes **after** it, for about **200 ms**.
- **Backward masking (pre-masking):** a weak sound just **before** a strong one is masked, only about **20 ms**.
- **Partial masking:** the masker leaves the sound audible but quieter (car radio too loud at a red light).
- **Temporal integration:** loudness builds up with a time constant of about **100 ms**; short bangs sound weaker than their peak level suggests.
- **White-noise masking** (course text): the masked threshold is nearly flat up to about 500 Hz, then rises about 10 dB per decade, and moves dB for dB with the noise level.
- A sound level meter (A or C weighting) does not measure loudness.

## ERB number (Cam scale) and distance on the basilar membrane
type: formula
keywords: ERB number, Cam, ERB scale, number of auditory filters, ERBs between two frequencies, basilar membrane distance, 0.89 mm per ERB, 21.4
source: Lecture 9 §6; toolkit T19 block C

**Use when:** "how many auditory filters lie below f?", "how far apart on the BM are two tones?", or a same-filter check in ERB units.

**Formula:** $E(F)=21.4\log_{10}(4.37F+1)$ ERBs, F in kHz; distance ≈ 0.89 mm per ERB
(plain: E = 21.4*log10(4.37*F + 1); dx_mm = 0.89*dE)

**Rules of thumb:** 0 → 20 kHz spans 41.6 ERBs ≈ 37 mm, close to the 35 mm BM. Tones less than about 1 ERB apart share a filter.

**Traps:** F in kHz. The 0.89 mm/ERB figure is from the lecture slide; the place-frequency map in Lecture 10 (Greenwood) is a separate formula.

**Example:** 4 kHz: E = 21.4 log10(18.48) = 27.1 ERBs ≈ 24.1 mm from the low-frequency end. 500 Hz vs 600 Hz: ΔE = 1.19 ERB apart.

**MATLAB:** `E = 21.4*log10(4.37*F + 1)`

## Traps in hearing (Lecture 9) multiple-choice questions
type: trap
keywords: hearing traps, distractors, multiple choice hearing, upward spread wrong, OHC IHC swap, recruitment direction, base apex swap, combination tone 2f2-f1, filters sharpen with level
source: Lecture 9 §13–14; MC types 2022–2024

- "Low frequencies map to the base": **false**. High frequencies are at the base (stiff, narrow), low at the apex.
- "A tone masks lower frequencies more than higher": **false**. Masking spreads **upward**, and the upward spread grows with level ("independent of level" is false).
- "Filters get sharper at high level" / "tuning is a fixed property of the BM": **false**. Selectivity decreases with level.
- "Inner hair cells amplify, outer hair cells send signals to the nerve": **false**, swapped. IHC = sensor (most afferent fibres), OHC = amplifier and tuning.
- "Outer hair cells sit outside the cochlea": **false**; they are on the BM inside the cochlea.
- "Recruitment = slower loudness growth" or "caused by IHC loss": **false**. Faster growth, OHC loss.
- "Hearing loss gives sharper filters" or "more combination tones": **false**. Broader filters, weaker combination tones, more linear cochlea.
- Combination tone options at 2f₂ − f₁ (above both tones): trap. The cubic difference tone is 2f₁ − f₂, below f₁.
- "The BM is a Fourier transform": a simplification; filters overlap, are level dependent and nonlinear. The BM impedance is **not** constant along its length.
- ERB formula with F in Hz instead of kHz gives nonsense.
- dB/Hz spectrum level is not a band level: add 10 log10(bandwidth).
