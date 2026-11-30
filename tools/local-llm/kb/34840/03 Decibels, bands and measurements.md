# 34840 Decibels, adding levels, L_eq, frequency bands and weighting (Lecture 3)

## RMS pressure and crest factor
type: formula
keywords: rms, root mean square, effective value, mean square, p_rms, sinusoid rms, amplitude to rms, crest factor, peak level, L_peak
source: Lecture 3 §2

**Use when:** turning a time signal or an amplitude into the value that goes into a level.

**Formula:** $p_{rms} = \sqrt{\dfrac{1}{T}\int_0^T p^2(t)\,dt}$; for a sinusoid of amplitude $\hat p$: $p_{rms} = \hat p/\sqrt{2} = 0.707\,\hat p$
(plain: p_rms = sqrt(mean(p.^2)); tone: p_rms = p_hat/sqrt(2))

**Rules of thumb:** crest factor (peak/rms) of a pure tone = √2 (3 dB); noise and impulses have much higher crest factors, which is why sound level meters have a separate peak detector L_peak = 20 log10(p_peak/p_ref) (unweighted).

**Traps:** SPL always uses rms. Using the amplitude directly adds 3.01 dB.

## Level definitions and anchor values
type: table
keywords: sound pressure level, SPL, decibel, dB, 94 dB 1 Pa, anchor values, threshold of hearing, 20 log, intensity level, power level, velocity level, reference
source: Lecture 3 §3

| Level | Definition | Reference |
|---|---|---|
| L_p | 20 log10(p_rms/p_ref) = 10 log10(p²_rms/p²_ref) | 20 µPa (air), 1 µPa (water) |
| L_u | 20 log10(u_rms/u_ref) | 1 nm/s |
| L_I | 10 log10(I/I_ref) | 10⁻¹² W/m² |
| L_W | 10 log10(W/W_ref) | 10⁻¹² W |

| p_rms | 20 µPa | 1 mPa | 0.02 Pa | 1 Pa | 1.41 Pa | 2 Pa | 10 Pa |
|---|---|---|---|---|---|---|---|
| L_p (dB) | 0 | 34 | 60 | 94 | 97 | 100 | 114 |

Back: p_rms = 20 µPa·10^{L/20}; p²_rms = (20 µPa)²·10^{L/10}. The ear spans over a factor of a million in pressure; equal dB steps sound evenly spaced; ≈1 dB is a just-noticeable change for broadband sound. 85 dB(A) (8 h L_Aeq) is the occupational limit to remember.

## How to solve: SPL from a pressure amplitude, and back
type: recipe
keywords: SPL from amplitude, pressure amplitude to dB, dB to pressure, convert level to pascal, tone level, rms conversion, sound pressure level calculation
source: Week 3 P1.1; toolkit T03 block A

**Recognise it by:** "a pure tone with pressure amplitude X Pa; find the SPL" or "the SPL is L dB; find the pressure (amplitude)".

**Steps:**
1. Amplitude → rms: p_rms = p̂/√2.
2. L_p = 20 log10(p_rms / 20×10⁻⁶).
3. Backwards: p_rms = 20×10⁻⁶·10^{L/20}; amplitude p̂ = √2·p_rms.

**Check:** 1 Pa rms = 94 dB. If the answer is exactly 3 dB above the expected option, √2 was forgotten.

**Example:** p̂ = 0.5 Pa → p_rms = 0.354 Pa → L_p = 85.0 dB. Backwards: 75 dB → p_rms = 0.112 Pa → p̂ = 0.159 Pa.

**MATLAB:** `Lp = 20*log10(p_hat/sqrt(2)/20e-6); p_rms = 20e-6*10^(L/20)`

## Tones at different frequencies: mean squares add
type: formula
keywords: different frequencies, mean squares add, uncorrelated tones, cross term, Parseval, multi-frequency rms, phase does not matter, beat period
source: Lecture 3 §4.1; Week 3 P1.2

**Use when:** components at distinct frequencies, averaged over a time long compared with the beat period 1/|f₁ − f₂|.

**Formula:** $p_{rms}^2 = \sum_i \dfrac{|A_i|^2}{2} = \sum_i p_{rms,i}^2$ (all ω_i different)
(plain: p_rms = sqrt(sum(abs(A).^2/2)))

**Rules of thumb:** the cross term (mean of p₁p₂) averages to zero, so phases do not matter at all. Two equal tones at different frequencies: +3.01 dB.

**Traps:** if the averaging time is shorter than the beat period the result fluctuates; a measurement over exactly one or more beat periods is incoherent.

**Example:** tones of amplitude 0.2 Pa (300 Hz) and 0.1 Pa (500 Hz): p_rms = √(0.04/2 + 0.01/2) = 0.158 Pa → 78.0 dB.

## Two tones at the same frequency: coherent sum and the phase table
type: formula
keywords: same frequency, coherent sum, phase difference, two loudspeakers same signal, 10 log(2 + 2 cos phi), +6 dB in phase, 120 degrees no change, antiphase cancellation, interference level
source: Lecture 3 §4.2; Week 3 P2

**Use when:** two contributions with the same frequency and a fixed phase difference φ at the point.

**Formula:** $p_{rms} = \dfrac{|A_1 + A_2|}{\sqrt2}$; equal levels: $\Delta L = 10\log_{10}(2 + 2\cos\varphi)$ relative to one alone
(plain: L = L1 + 20*log10(abs(1 + exp(-1j*phi))))

| φ (°) | 0 | 30 | 45 | 60 | 90 | 120 | 150 | 170 | 180 |
|---|---|---|---|---|---|---|---|---|---|
| ΔL (dB) | +6.02 | +5.72 | +5.33 | +4.77 | +3.01 | 0.00 | −5.72 | −15.2 | −∞ |

**Rules of thumb:** 120° gives no change: two unit phasors 120° apart sum to a unit phasor (equilateral triangle). 90° matches the incoherent +3 dB by coincidence.

**Example:** two 75 dB tones, 60° apart → 75 + 4.77 = 79.8 dB.

## How to solve: total rms of a signal given as a sum of sines and cosines
type: recipe
keywords: sum of sines cosines, multi-frequency signal, rms of signal, phasor of sine, cos and sin same frequency, merge same frequency, total rms, complex amplitudes list
source: Lecture 3 §4.3

**Recognise it by:** p(t) written as a sum like a cos ω₁t + b sin ω₂t + d cos ω₂t …, "find the rms / SPL".

**Steps:**
1. Write each term as a phasor: a cos ωt → a; a sin ωt → −ja (since sin ωt = Re{−j e^{jωt}}).
2. Merge all terms with the SAME ω as complex numbers (they can cancel or add as vectors).
3. For each distinct frequency take |A|²/2.
4. Sum over the distinct frequencies: p²_rms = Σ|A|²/2; p_rms = √(…).
5. L_p = 10 log10(p²_rms/p²_ref).

**Check:** cos and sin of the same ω are 90° apart: |a − jb| = √(a² + b²), not a + b.

**Example:** p = 0.4 cos ω₁t − 0.3 sin ω₁t + 0.2 cos ω₂t: at ω₁ the phasor is 0.4 + 0.3j → |·| = 0.5; p_rms = √(0.5²/2 + 0.2²/2) = 0.381 Pa → 85.6 dB.

## Adding uncorrelated sources (incoherent sum)
type: formula
keywords: add levels, uncorrelated sources, incoherent sum, machines, total level, 10 log sum 10^(L/10), N equal sources, 10 log N, decibel addition, energetic sum
source: Lecture 3 §4.4; Week 3 P2.3

**Use when:** independent sources (machines, traffic, noise) or tones at different frequencies.

**Formula:** $L_{tot} = 10\log_{10}\sum_i 10^{L_i/10}$
(plain: Ltot = 10*log10(sum(10.^(L/10))))

**Rules of thumb:** 2 equal → +3.0 dB; N equal → +10 log10 N (4 → +6, 10 → +10). Levels 6 dB apart → +1 dB on the louder; 10 dB apart → +0.4 dB (the quieter one hardly matters).

**Traps:** never add dB values; never add rms pressures (that is the coherent in-phase sum, +6 dB).

**Example:** 72 + 68 + 65 dB → 10 log10(10^{7.2} + 10^{6.8} + 10^{6.5}) = 74.0 dB.

## Table: adding two incoherent levels
type: table
keywords: level addition table, add to higher level, difference between levels, incoherent addition table, dB addition chart
source: Quick Tables "Adding two incoherent levels"

Add this to the HIGHER of the two levels.

| L₁ − L₂ (dB) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 15 | 20 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| add (dB) | 3.0 | 2.5 | 2.1 | 1.8 | 1.5 | 1.2 | 1.0 | 0.8 | 0.6 | 0.5 | 0.4 | 0.1 | 0.0 |

Formula: add = 10 log10(1 + 10^{−ΔL/10}).

## Background-noise correction (subtracting levels)
type: formula
keywords: background noise correction, subtract levels, source level from total, background subtraction, machine alone, L_tot minus L_bg, correction table, reliable measurement 3 dB
source: Lecture 3 §5; Week 3 P5

**Use when:** total level measured with the source on, background (or another source) measured alone; the two are uncorrelated.

**Formula:** $L_{src} = 10\log_{10}\left(10^{L_{tot}/10} - 10^{L_{bg}/10}\right)$; correction to subtract from L_tot: $-10\log_{10}(1 - 10^{-\Delta L/10})$, ΔL = L_tot − L_bg
(plain: Lsrc = 10*log10(10^(Ltot/10) - 10^(Lbg/10)))

| ΔL (dB) | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 10 | 15 |
|---|---|---|---|---|---|---|---|---|---|---|
| subtract (dB) | 6.9 | 4.3 | 3.0 | 2.2 | 1.7 | 1.3 | 1.0 | 0.7 | 0.5 | 0.1 |

**Rules of thumb:** reliable only when ΔL ≥ about 3 dB; above 10 dB the correction (< 0.5 dB) is usually ignored.

**Traps:** subtracting dB values directly (71 − 66 = 5 dB) is nonsense. "−3 dB" is right only for ΔL = 3 dB.

## How to solve: level of one source from a combined measurement
type: recipe
keywords: find machine level, second machine, A plus B, background measurement, unknown source level, subtract mean squares, combined measurement
source: Week 3 P5; toolkit T03 block E

**Recognise it by:** "A alone gives L_A; A and B together give L_tot; find B" or "with the machine off the background is …".

**Steps:**
1. ΔL = L_tot − L_other. If ΔL < 3 dB, say the result is unreliable.
2. L_B = 10 log10(10^{L_tot/10} − 10^{L_other/10}).
3. Check by adding back: 10 log10(10^{L_other/10} + 10^{L_B/10}) must equal L_tot.

**Example:** total 71 dB, background 66 dB (ΔL = 5): source = 10 log10(10^{7.1} − 10^{6.6}) = 69.3 dB (correction 1.65 dB).

## Equivalent continuous level L_eq
type: formula
keywords: equivalent level, Leq, L_eq, time average level, energy average, duty cycle, working day, 8 hours, 24 hours, on off source, time-weighted average
source: Lecture 3 §6.1

**Use when:** a level varies with time; one number for an interval T (15 min, 8 h working day, 24 h traffic).

**Formula:** $L_{eq,T} = 10\log_{10}\left(\dfrac{1}{T}\int_0^T \dfrac{p^2(t)}{p_{ref}^2}dt\right)$; for steady parts: $L_{eq,T} = 10\log_{10}\sum_i \dfrac{t_i}{T}10^{L_i/10}$
(plain: Leq = 10*log10(sum(t_i/T .* 10.^(L_i/10))))

**On/off source:** L_eq = L_on + 10 log10(fraction of time on): ½ → −3.0, ⅓ → −4.8, ¼ → −6.0, ⅙ → −7.8, ⅛ → −9.0, 1/10 → −10.0, 1/24 → −13.8 dB.

**Rules of thumb:** L_eq is dominated by the loudest periods; a short loud spell outweighs a long quiet one.

**Traps:** T is the whole reference period (e.g. 24 h), including the time the source is off. Averaging dB values arithmetically is wrong.

## How to solve: L_eq of a machine or a day with several periods
type: recipe
keywords: Leq problem, machine runs part of the time, minutes every hour, hours per day, equivalent level over 8 h, 24 h period, festival, several periods, duty cycle level
source: Lecture 3 §6.1; toolkit T03 blocks F, G

**Recognise it by:** "a machine gives X Pa rms (or L dB) while running; it runs t of T; find L_eq over T".

**Steps:**
1. Level while running: L_on = 20 log10(p_rms/20 µPa) (convert an amplitude to rms first).
2. Fraction on = t_on/T, with T the period asked for (8 h, 24 h …).
3. One source: L_eq = L_on + 10 log10(t_on/T).
4. Several periods: L_eq = 10 log10 Σ (t_i/T)·10^{L_i/10}.
5. Several uncorrelated sources: compute each L_eq, then add incoherently.

**Check:** L_eq ≤ the highest level; a period 10 dB below the loudest barely matters.

**Example (its own numbers: recompute L_on from YOUR pressure):** 0.3 Pa rms → L_on = 20 log10(0.3/20e-6) = 83.5 dB, on 2 h of an 8 h day → 83.5 + 10 log10(2/8) = 77.5 dB. Day of 8 h with 78 dB for 3 h, 85 dB for 1 h, 60 dB for 4 h → 10 log10[(3·10^{7.8} + 10^{8.5} + 4·10^{6.0})/8] = 78.0 dB.

## Sound exposure level of single events (SEL, L_AE)
type: formula
keywords: sound exposure level, SEL, L_AE, single event, aircraft flyover, hammer blow, number of events, normalised to 1 s, event level, Leq from events
source: Lecture 3 §6.3

**Use when:** discrete events (flyovers, impacts) counted over a period.

**Formula:** $L_{AE} = 10\log_{10}\left(\dfrac{1}{t_0}\int \dfrac{p_A^2(t)}{p_{ref}^2}dt\right)$, t₀ = 1 s; n identical events in T: $L_{Aeq,T} = L_{AE} + 10\log_{10} n - 10\log_{10}(T/t_0)$
(plain: Leq = LAE + 10*log10(n) - 10*log10(T_seconds))

**Traps:** T must be in seconds (1 h = 3600 s, 8 h = 28 800 s).

**Example:** 40 events of L_AE = 95 dB in 1 h → L_Aeq,1h = 95 + 16.0 − 35.6 = 75.5 dB.

## Time weighting: Fast, Slow and linear averaging
type: concept
keywords: time weighting, fast, slow, F, S, 125 ms, 1 s, exponential averaging, running average, leaky integrator, decay rate, sound level meter, L_AF, L_AS
source: Lecture 3 §6.2

- A sound level meter's exponential (running) average weights recent sound most: time constant τ_F = 0.125 s (Fast), τ_S = 1 s (Slow).
- It gives a level versus time, L_F(t) or L_S(t); L_eq (linear averaging) gives one number for a whole interval.
- After a source stops, the reading falls linearly in dB at 10 log10(e)/τ: 34.7 dB/s for F, 4.3 dB/s for S.
- A slower detector smooths on/off cycles more (smaller ripple around the mean).
- An exponential detector with τ has the same statistical uncertainty as linear averaging over 2τ (250 ms for F).
- Digital form: mean square y(n) = α y(n−1) + (1 − α) p²(n), α = e^{−1/(τ f_s)}.

**Example:** 0.2 s after a steady source stops (no background), the F reading has dropped 0.2·34.7 = 6.9 dB.

## A- and C-weighting values
type: table
keywords: A-weighting, C-weighting, dB(A), dBA, frequency weighting, weighting table, octave A weights, third octave A weights, K_A, LA, LC, low frequency content, loudness weighting
source: Lecture 3 §7; Quick Tables (course text Table 1.3.2)

| f (Hz) | 31.5 | 63 | 125 | 250 | 500 | 1000 | 2000 | 4000 | 8000 | 16000 |
|---|---|---|---|---|---|---|---|---|---|---|
| A (dB) | −39.4 | −26.2 | −16.1 | −8.6 | −3.2 | 0 | +1.2 | +1.0 | −1.1 | −6.6 |
| C (dB) | −3.0 | −0.8 | −0.2 | 0 | 0 | 0 | −0.2 | −0.8 | −3.0 | −8.5 |

A at third-octave centres: 20 −50.5 · 25 −44.7 · 40 −34.6 · 50 −30.2 · 80 −22.5 · 100 −19.1 · 160 −13.4 · 200 −10.9 · 315 −6.6 · 400 −4.8 · 630 −1.9 · 800 −0.8 · 1250 +0.6 · 1600 +1.0 · 2500 +1.3 · 3150 +1.2 · 5000 +0.5 · 6300 −0.1 · 10k −2.5 · 12.5k −4.3 · 20k −9.3.

**Facts:** A mimics the ear at moderate levels (insensitive at low frequency, most sensitive 2–4 kHz). C is nearly flat; a large L_C − L_A means strong low-frequency content. B and D are obsolete. A 440 Hz tone gets ≈ −4.1 dB. Analytic filter: H_A = 7.4×10⁹(jω)⁴/((jω+129.4)²(jω+676.7)(jω+4636)(jω+76655)²).

## How to solve: A-weighted level from band levels or tones
type: recipe
keywords: A-weighted level, dB(A) calculation, LA from octave bands, weight each band, weighted sum, LZ unweighted total, tones A-weighting, apply weighting per component
source: Lecture 3 §7–8; toolkit T04 blocks B, C

**Recognise it by:** band levels or tones given; "find the A-weighted (total) level" or "level in dB(A)".

**Steps:**
1. For each band/tone, find K_A at its (centre) frequency from the table.
2. Bands: weighted band level L_i + K_i. Tones: p_A,rms = (|P|/√2)·10^{K/20}.
3. Add the weighted mean squares: L_A = 10 log10 Σ 10^{(L_i + K_i)/10}.
4. Unweighted total for comparison: L_Z = 10 log10 Σ 10^{L_i/10}.

**Check:** L_A < L_Z when low frequencies dominate. Weight each component before adding; one correction on the total is wrong.

**Example:** octave bands 63/125/250/500/1000 Hz at 80/78/74/70/68 dB: L_Z = 83.1 dB; weighted 53.8/61.9/65.4/66.8/68.0 → L_A = 72.1 dB(A). Tones 0.2 Pa amplitude at 250 Hz and 0.1 Pa at 1 kHz: 0.0525 and 0.0707 Pa → L_A = 72.9 dB(A) (unweighted 78.0 dB).

## Octave and 1/n-octave bands: edges and bandwidth
type: formula
keywords: octave band, third octave, one-third octave, 1/n octave, band edges, lower frequency, upper frequency, centre frequency, geometric mean, bandwidth, constant percentage bandwidth, semitone, 1/12 octave
source: Lecture 3 §8.2; Week 3 P4

**Use when:** which band a frequency belongs to, or how wide a band is.

**Formula:** $f_l = f_c\,2^{-1/(2n)},\quad f_u = f_c\,2^{1/(2n)},\quad f_c = \sqrt{f_lf_u},\quad \Delta f = f_c\left(2^{1/(2n)} - 2^{-1/(2n)}\right)$
(plain: fl = fc*2^(-1/(2*n)); fu = fc*2^(1/(2*n)); df = fc*(2^(1/(2*n)) - 2^(-1/(2*n))))

| Band | f_u/f_l | Δf/f_c | at 1 kHz |
|---|---|---|---|
| octave (n = 1) | 2 | 70.7 % | 707–1414 Hz |
| 1/3 octave | 1.26 | 23.2 % | 891–1122 Hz |
| 1/12 octave (one semitone) | 1.059 | 5.78 % | 57.8 Hz wide |

**Rules:** bands are equally wide on a log axis (constant percentage bandwidth), because pitch is logarithmic. A third octave ≈ a tenth of a decade = 4 semitones.

**Traps:** for a 1/n octave the edges use 2^{±1/(2n)}, not 2^{±1/n} (that gives twice the width). Edges are not f_c ± a fixed number of Hz.

**Example:** 2000 Hz third octave: 1782–2245 Hz. 1/6 octave at 500 Hz: Δf = 500(2^{1/12} − 2^{−1/12}) = 57.8 Hz.

## Octave band edges and nominal centre frequencies
type: table
keywords: octave band limits, octave edges table, nominal frequencies, preferred frequencies, 63 125 250 500 1000 2000 4000 8000, third octave centres, band membership
source: Lecture 3 §8.2; Quick Tables

| Octave f_c (Hz) | 31.5 | 63 | 125 | 250 | 500 | 1000 | 2000 | 4000 | 8000 | 16000 |
|---|---|---|---|---|---|---|---|---|---|---|
| lower (Hz) | 22 | 45 | 88 | 177 | 354 | 707 | 1414 | 2828 | 5657 | 11314 |
| upper (Hz) | 45 | 89 | 177 | 354 | 707 | 1414 | 2828 | 5657 | 11314 | 22627 |

Third-octave nominal centres: 20, 25, 31.5, 40, 50, 63, 80, 100, 125, 160, 200, 250, 315, 400, 500, 630, 800, 1000, 1250, 1600, 2000, 2500, 3150, 4000, 5000, 6300, 8000, 10k, 12.5k, 16k, 20k Hz. Each octave holds three third octaves (e.g. the 500 Hz octave = 400 + 500 + 630). The audible range is 10 octaves = 30 third octaves.

## How to solve: tones from one or more sources into octave bands
type: recipe
keywords: tones into octave bands, band levels from tones, two sources complex amplitudes, harmonics in bands, same frequency components, octave band SPL problem, empty band minus infinity, detuned
source: Cheat Sheet §2 recipe; toolkit T04

**Recognise it by:** a table of frequencies and complex amplitudes for one or two sources; "find the SPL in the octave (or third-octave) bands".

**Steps:**
1. List every component with frequency and complex amplitude.
2. Components at exactly the SAME frequency: add as complex numbers (coherent).
3. Band edges f_c/√2 … f_c√2 (third octave f_c·2^{∓1/6}); place each distinct frequency in its band.
4. Per band: p²_rms = Σ |P|²/2 over the distinct frequencies in it.
5. L_band = 10 log10(p²_rms/p²_ref). An empty band is −∞ dB (say so).
6. "Detuned / out of tune" variant: the former same-frequency components now add as mean squares.

**Check:** the j on a lone component changes nothing (only its modulus counts). Total over bands = all components added.

**Example:** source 1: 300 Hz 0.1, 650 Hz 0.05, 1300 Hz 0.02 Pa; source 2: 450 Hz 0.08j, 1300 Hz −0.01 Pa. 250 band: 0.0707 Pa → 71.0 dB. 500 band (450 + 650): √(0.08²/2 + 0.05²/2) = 0.0667 Pa → 70.5 dB. 1000 band: 1300 Hz merged |0.02 − 0.01| = 0.01 → 0.00707 Pa → 51.0 dB (detuned instead: 58.0 dB). 125 and 2000 bands: −∞ dB.

## How to solve: harmonics of a periodic source in bands; third octaves into octaves
type: recipe
keywords: harmonics, fundamental, overtones, period to frequency, engine, rotating machine, harmonics per band, third octaves to octave, combine bands, first overtone
source: Week 3 P3; Week 4 MC1; toolkit T04 blocks D, E

**Recognise it by:** "period T, fundamental and N overtones each L dB; levels per octave band", or "third-octave levels given; find the octave levels".

**Steps (harmonics):**
1. f₀ = 1/T. Fundamental = 1st harmonic; the k-th overtone is harmonic k+1 at (k+1)f₀.
2. Place each harmonic in its band (edges f_c/√2, f_c√2).
3. Harmonics are at different frequencies → incoherent: L_band = L_one + 10 log10(N in band).

**Steps (third octaves → octave):** the octave at f_c contains the third octaves at f_c·2^{−1/3}, f_c, f_c·2^{1/3}; L_oct = 10 log10 Σ 10^{L_i/10} over the three. Missing third octaves contribute zero (not 0 dB).

**Example:** f₀ = 600 Hz, harmonics 1–6 each 55 dB: 600 → 500 band (55 dB); 1200 → 1 k band (55 dB); 1800, 2400 → 2 k band (58.0 dB); 3000, 3600 → 4 k band (58.0 dB). Third octaves 400/500/630 Hz at 62/65/60 dB → 500 Hz octave = 67.6 dB.

## White noise, pink noise and power spectral density
type: concept
keywords: white noise, pink noise, power spectral density, PSD, Pa^2/Hz, flat spectrum, 3 dB per octave, 1 dB per third octave, noise in bands, tone in noise, bandwidth
source: Lecture 3 §9

- White noise: equal power per Hz (flat PSD). In octave bands it rises +3 dB per band; in third octaves +1 dB per band.
- Pink noise: equal power per octave (PSD ∝ 1/f). Flat in octave and third-octave bands; falls 3 dB/octave in 1 Hz bands.
- Band mean square from a PSD S(f) in Pa²/Hz: p² = ∫ S(f) df; for a flat S: p² = S·Δf.
- At equal unweighted level, pink noise reads lower in dB(A) than white, because pink puts more energy at low frequencies that A-weighting cuts.
- Pink noise has 3× the mean square in an octave compared with one of its third octaves (+4.8 dB).
- A tone always emerges from noise with a narrow enough analysis band: noise power shrinks with bandwidth, the tone's does not.

**Example:** white noise with S = 1×10⁻⁴ Pa²/Hz in the 1 kHz octave (707–1414 Hz, Δf = 707 Hz): p² = 0.0707 Pa² → 82.5 dB.

## The sound level meter and measurement microphones
type: concept
keywords: sound level meter, SLM, condenser microphone, free-field microphone, random incidence, pressure microphone, calibrator, 94 dB, half inch microphone, measurement chain, peak detector, frequency weighting, time weighting
source: Lecture 3 §10

- Chain: microphone → preamplifier → frequency weighting (A/C/Z or band filters) → squaring → time weighting (F, S, or linear for L_eq) → 10 log10(·/p²_ref) → display. A separate unweighted peak detector gives L_peak.
- Measurement microphones are condenser microphones (diaphragm close to a back plate, polarised or electret); ½ inch (≈13 mm) is standard.
- Free-field microphone: flat for sound arriving along its axis (point it at the source). Random-incidence: flat in a diffuse field. Pressure microphone: small cavities and couplers.
- From a few kHz up the microphone itself disturbs (diffracts) the field.
- Calibration: 94 dB (1 Pa rms) at 1 kHz.
- Statistical error of random-noise measurements falls with bandwidth × averaging time: narrow bands need long averaging.

## Traps in levels, bands and weighting
type: trap
keywords: decibel traps, level addition mistakes, background correction mistake, band edges mistake, A weighting mistake, Leq mistake, empty band, overtone numbering, distractor
source: Lecture 3 §12; MC Bank L3 and 2022–2024 types

- Amplitude given → divide by √2 before L_p (forgetting = +3 dB distractor).
- Two uncorrelated equal sources: +3 dB. In-phase coherent: +6 dB. Adding dB (2L) is always wrong.
- Two tones a fraction of a Hz apart averaged over the beat period: add mean squares (not amplitudes).
- Background correction: subtract mean squares; "subtract 3 dB" only when ΔL = 3 dB; unreliable when ΔL < 3 dB.
- L_eq: the reference time includes off periods (e.g. 4 h running in 24 h → −7.8 dB, not −3 dB).
- 500 Hz octave = 354–707 Hz; 445–561 Hz is the 500 Hz third octave.
- 1/12 octave width uses 2^{±1/24}; using 2^{±1/12} doubles the answer.
- An empty band is −∞ dB, not 0 dB.
- The "first overtone" is the 2nd harmonic (2f₀).
- A-weight each component at its own frequency, then add.
- Converting band levels back to mean square uses 10^{L/10}, not 10^{L/20}.
- White noise is not flat in third octaves (+1 dB per band); pink noise is.
