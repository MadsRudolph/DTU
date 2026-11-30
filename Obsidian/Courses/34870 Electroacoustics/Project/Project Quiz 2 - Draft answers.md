---
tags: [34870, quiz, project, loudspeaker]
---
# Loudspeaker project quiz, part 2/2: draft answers

Deadline **Mon 30-Nov-2026 23:59**. Individual: Mads enters and submits the answers himself.
Questions verbatim: [[Project Quiz 2 - Questions]]. Figures: `Project Quiz 2 - figures/` (made by
`5. Semester/Electroacoustics/Labs/Project/Final design/quiz/part2/q5_figure.py`, `q10_figure.py`, `export_measured.m`; numbers in `q5_numbers.txt`, `q10_numbers.txt` there).

---

## Lessons from the part 1 feedback (read 29-Nov-2026)

Part 1 scored **87.5 %**. Q1–4, 6, 7, 9 and 10 got full marks. Points were lost on Q5 and Q8.

**Q5, woofer box circuit (10 / 15).** The teachers wrote:
> "You have forgotten including Mab, the acoustic mass load of the box."

They also said that all Lab D measurements must be done **without filling**, so that C_AB is
certain (effective volume = physical volume). The filling goes into the circuit and the box only
after the circuit is validated.

- **Checked in the code:** `Woofer_Vented_L160.asc` (`gen_vented_course.py`) loads the front of
  the cone with M_A1 only. `box_model.py` loads the rear with C_AB ‖ R_AL ‖ vent only. Neither has
  **M_AB**, the air mass on the back of the cone inside the box, in series with the cone before
  C_AB. The fit has probably absorbed it into the other fitted values. Even so, part 2 and the
  report have to show it as its own element.
- **Our "filling" sentence went against the course's procedure.** We wrote that the vented runs
  and the near field were measured with filling, so the fitted values "already include the effect
  of the filling". The teachers want: measure without filling, validate, then add the filling. In
  part 2, describe the filled box as a step taken after validation, and don't present
  "fitted with filling" as the method.
- The answer otherwise matched what they asked for: measured T-S parameters from Lab D, near
  field used for validation.

**Q8, passive filters in the crossover simulation (1.25 / 2.5).** We ticked: smooth transition ✔,
digital–passive interaction, component tolerances. We left out the Task 1 check. The score fits
exactly one wrong tick (2 right − 1 wrong = 1 of 2). The guide explicitly asks for a tolerance test.
So the wrong tick is most likely **"interaction between digital and passive filters"**. The MiniDSP
drives the amplifier, and an ideal amplifier keeps the two filters apart. The page does not show
the right answers, so this is an inference.

**Q10, crossover (15 / 15).** The teachers wrote:
> "Good you plotted the phase. Correct analysis."

Keep plotting magnitude **and** phase.

### What this means for part 2
1. Every woofer circuit or figure must show **M_AB** (and say where it enters). Rerun the numbers
   if adding it moves f_B or f_3.
2. Filling: measured without it, validated, then added. Say this plainly.
3. Keep showing phase next to magnitude.
4. The final on-axis spread of 5.5 dB is **measured**: run S_7 on 12-Nov, taken after the MiniDSP
   was fixed (found on the USB stick 30-Nov; it was never copied into the repo). The earlier
   "S_3 with the doubled high-pass divided out" gave the same 5.5 dB.

---

## Answers

### Multiple choice (Q1–4, Q6–9)

*Entered in DTU Learn exactly as below (Q1 break-up tick added by agreement, 29-Nov).*

| Q | Tick | Leave | Why (source) | Sure? |
|---|---|---|---|---|
| 1 Choosing crossover frequencies | **avoid frequencies where Zi varies a lot (resonance, high coil impedance)** · **filter out break-up resonances** | any frequency in the overlap · wl and wh must always be identical | Lecture 9 impedance rule; report "Choosing the two crossover frequencies": tweeter resonance 1.45 kHz → cross at 3.8 kHz, woofer beams above ka = 1 (520 Hz) and breaks up above 1.5 kHz → 325 Hz. "Always identical" is false: our passive corners are not equal (LC corners differ, acoustic crossover 3.76 kHz). | high |
| 2 Passive implementation | **choose available values, use them in the simulation** · **L-pad on the more sensitive unit** | always high order · combine components in series/parallel | Guide, Appendix 1: *"Use the available values and do not combine several components to obtain a non-standard value: you would increase the uncertainty of the combined value and exhaust the available components for other groups."* | high |
| 3 Digital implementation | **digital filters are not affected by the electrical load** · **relative sensitivities can be adjusted digitally** | must use L-pads · Zi influences the digital filters | Guide 3.1 item 6: *"The active filters are not affected by the input impedances because they are channeled through the amplifier … You may just change the gains in the DSP software outputs."* (our Out 1 −5.8 dB) | high |
| 4 LTspice vs anechoic | **tolerances, temperature, positioning give small differences** · **results similar if all conditions are kept as when the units were measured** | woofer Zi determines the mid-woofer crossover · plugging/opening the vents affects the crossover | Woofer crossover is digital, so Zi plays no part (guide 2.2/3.1). Vents act below ~100 Hz, far below 325 Hz, and the guide says *"you may just cover the vents"* for this measurement. Our data: up to 3 kHz the measurement follows the simulation within ~1 dB (Q5 figure). | high (vent option: medium, see note) |
| 6 IEC room | **follows a standard for a regular listening environment** · **the response can be significantly different from the anechoic one** | no effect on the system · very high reverberation | Guide Task 4: IEC 60268-13, *"designed to work as a standardized listening environment"*; the anechoic room is for design, a regular room for listening. | high |
| 7 Using the IEC room | **methodical tests with carefully chosen audio samples** · **responses statistically analysed; better with trained listeners and more of them** | just a complement, should not change the design · listen casually and discuss | Guide: *"Do not just listen casually … The listening test will help you decide if a new iteration … is needed."* | high |
| 8 Using the tasks | **iterative process, tasks revisited in a loop** · **good sound where subjective and objective factors align** | strict sequence · "by ear", no LTspice | Guide p.1: *"you will have to iterate"*; our own loop: model → 10-Nov → Rp change → 12-Nov → listening. | high |
| 9 General | **uncertainties exist; know their impact and factor them in** · **good performance is subjective, engineering gives control** | exact prediction possible · one "ideal" response for everyone | Course message; our tweeter branch landed ~3 dB under the model (tolerances / coil resistance), the listeners split on woofer level. | high |

Note on Q4 "vents": the vent changes only the bass (f_B 24.6 Hz), so the measured *crossover* (325 Hz, 3.8 kHz) does not change. The only risk is the 12-Nov S_3 run, which had one vent open and agreed with 10-Nov (vent plugged) to 0.2 dB from 150 Hz to 1 kHz. That backs leaving it unticked.

---

### Q5 (15 points): one figure + short text

![[Project Quiz 2 - figures/Quiz2_Q5_system.png]]

**Figure title for the quiz:** *System D on axis in the anechoic chamber (vent plugged): LTspice/Python simulation from the Lab D/E data against our measurements, (a) without filters, (b) with filters (first build and final), (c) phase between the two MiniDSP channels at the 325 Hz crossover.*

> **Crossover choices.** The woofer hands over to the midrange in the MiniDSP: a 4th-order Linkwitz–Riley at 325 Hz (two biquads). The woofer starts to beam above about 520 Hz (ka = 1) and breaks up above 1.5 kHz, and the midrange is flat from about 150 Hz, so 300–400 Hz suits both. LR4 keeps the two outputs in phase so they add up flat. The midrange and tweeter are split passively with 2nd-order filters from the component list (mid 0.82 mH / 6.8 µF, tweeter 5.6 µF / 0.22 mH). The acoustic crossover is at 3.8 kHz, well above the tweeter resonance at 1.45 kHz. Each filter was designed with the measured Zi as its load, which is why the midrange coil is larger than the textbook value. The level differences were fixed with a woofer gain in the MiniDSP and an L-pad on the tweeter.
>
> **Iterations.** (1) The design simulated within 4.0 dB from 150 Hz to 15 kHz. (2) The first build (10 Nov) was balanced only after Out 1 was set to −5.8 dB, because this amplifier chain is 1.3 dB hotter on the woofer side than the model. Both crossovers were in phase: flipping one unit gave notches of −32 dB at 315 Hz and −29 dB at 4.2 kHz, and figure (c) shows the measured phase within about 10° of the simulation. The spread was 7.1 dB, though, because the tweeter was 2.7 dB low and the midrange 1.5 dB high. (3) From that run's own units we predicted that changing Rp from 3.3 to 8.2 Ω would raise the tweeter by 2.9 dB. We measured exactly that on 12 Nov: the spread dropped to 5.5 dB. That run had the Out 2 high-pass loaded twice by mistake (a −11 dB hole at 400 Hz), so the final curve has that extra filter divided out of the run's own data.
>
> **Simulated vs measured.** Without filters (a), the units measured on 12 Nov repeat the Lab E data used in the simulation. Only the deep interference notches between the units (1.2 and 4 kHz) move a little, because they are very sensitive to the microphone position. With filters (b), the measurement follows the simulation within about 1 dB up to 3 kHz, including the small ripples, which belong to the drivers and the baffle. Above 4 kHz the measured tweeter branch is about 3 dB below the simulation in **both** builds. The difference is therefore not caused by the pad value but by the real board: component tolerances, the coils' DC resistance (not in the model), and possibly the tweeter's sensitivity on the day. The 8.3 kHz dip is in the tweeter's own Lab E response, and the crossover cannot remove it. Below about 150 Hz the chamber is not valid.

*~390 words. Shorten if the box is small: the "Iterations" paragraph can lose the flip-notch numbers.*

**Sources and checks**
- Every number in the figure is from `q5_numbers.txt`. Measured − simulated per band:
  - without filters: 0.0 / +0.2 / −1.1 dB
  - 10-Nov (Rp 3.3): 0.0 / +1.4 / −2.7 dB
  - 12-Nov S_7 (Rp 8.2, MiniDSP fixed): +0.2 / +1.1 / −3.0 dB
  
  The bands are 150–700 Hz, 0.7–3 kHz and 4–15 kHz.
- Phase woofer − mid/tw, 250–420 Hz: simulated +12°, 10-Nov +4°, 12-Nov S_7 +10°.
- 10-Nov numbers (balance −0.1 dB, flip notches, −2.7/+1.5 dB, Rp prediction): `lab-day/results_2026-11-10/LabDay_Results.pdf`. 12-Nov numbers (+2.9 dB, double high-pass, 5.5 dB): `lab-day/results_2026-11-12/RESULTS.md`.
- Each measured curve is shifted by one constant in the figure (−2.4 / −3.1 / −2.8 dB; S_7 was taken with the mic at 2.26 m), because the lab chain's gain is not Lab E's. The shapes are untouched, and the caption says so.

**⚠ Flags for Mads**
1. **Settled 30-Nov: the final curve is a real measurement.** Run S_7 (12-Nov 14:41, note: "we now resolved the minidsp filter stuff") was on the USB stick but not in the repo; it is now in `lab-day/data/2026-11-12/` with S_6, S_8, S4/S5, A, A_2. S_6 note: vent plugged, Rp 8.2. S_7 spread 5.5 dB, the same as the corrected S_3. The figure now uses S_7; the quiz text still describes the corrected S_3 and has to be updated, and the figure re-uploaded.
2. Note that the simulated *final* curve (Rp 8.2) has a larger spread (6.8 dB) than the measurement (5.5). That is expected: Rp 8.2 corrects a shortfall that only the real board has. If asked, that is the point of the iteration: the second round was based on the measurement, not on the model.
3. No measurement at 30° was ever saved, so the text says nothing about off-axis.

---

### Q10 (15 points): concise text + one figure

![[Project Quiz 2 - figures/Quiz2_Q10_listening.png]]

*Entered in the quiz 29-Nov (typed sentence by sentence, figure added by Mads; not submitted).*

**Figure title for the quiz:** *Listening tests 1–3 in the IEC room (9 listeners, blind): (a, b) ratings of the final design, (c) overall rating against woofer level, (d) preferred tweeter level. Diamonds: mean ± 1 sd over all tests; dots: one test each.*

> **Goal.** We wanted a speaker that sounds natural and balanced. Voices should sound like the person singing, with no part of the range sticking out. The bass should be deep but tight, without boom, the treble clear without being sharp or tiring, and the sound should stay the same from the three seats. In the anechoic chamber that means a flat, smooth on-axis response with the units in phase at the crossovers, which is what we designed for.
>
> **The test.** We ran three blind sessions in the IEC room (18 and 26 Nov) with 9 listeners: 3 per session, seated left, middle and right. Eight were from outside the group and had no listening training. Each session had three parts. Part A rated the final design on four tracks, each chosen to expose one goal: a female vocal for the 1.5–3 kHz range, a vocal with a bass line, electronic bass around the 325 Hz crossover, and a full band for treble and space. The questions matched the goals: bass and treble *amount* on a −2…+2 "too little / just right / too much" scale, then bass quality, midrange naturalness, treble smoothness and clarity (1–5), and overall (0–10). Parts B and C compared woofer levels (MiniDSP gain) and tweeter levels (Rp 8.2 against 3.3 Ω) blind, with the design sample played twice as a hidden repeat. The excerpts were loudness-matched, and the order changed between sessions. To make the sessions repeatable and the same for everyone, we ran them from our own control panel (a small local web app) outside the room. It played the loudness-matched excerpts (−23 LUFS), walked the operator through each part step by step with the blind sample order, and had check tones for verifying the MiniDSP filters before each session; the listeners answered on a phone form that matched their answers to the hidden conditions afterwards.
>
> **Results.** The design scored 7.89/10 (sd 1.39, n = 36). Bass amount (−0.08) and treble amount (+0.22) were both close to "just right", and treble smoothness (3.61/5) was the weakest attribute. The listeners differed more than the sessions did. Turning the woofer down by 5.8 dB was clearly worse (6.33). Levels from −7.8 to 0 dB all scored 8.1–8.5, which is within the order effect we found from the hidden repeat (+1.2 points on the second play), and the design level was chosen best most often (5 of 9). The lower tweeter level (Rp 3.3 Ω) was preferred 6 to 1, with 2 hearing no difference, but the lean comes mainly from tests 1 and 2, and test 3 showed no preference. We still kept Rp 8.2 Ω, because 3.3 Ω also pulls 4–8 kHz down by about 2.5 dB in the chamber (spread 5.5 → 7.4 dB). The treble complaints fit the rise near 12–13 kHz better than the overall tweeter level, so a further iteration would target that band rather than the whole tweeter. **Iterations:** after test 1 we changed the vocal-and-bass track (its bass was too low to judge) and widened the woofer steps from 2 dB to 5.8 dB, because 2 dB was too small to hear. Since no change was clearly better, we kept the design (Out 1 −5.8 dB, Rp 8.2 Ω).

*~430 words: probably too long for the box. If it is: cut the track list down to the four artist names, and drop the last sentence.*

**Sources and checks**
- All numbers come from `quiz/part2/q10_numbers.txt` (recomputed from the three CSV files) and agree with `listening-test/results_all/numbers.txt` and `ListeningTests_Overview.pdf`.
- Part C overall without test 2: Rp 8.2 Ω 7.17, Rp 3.3 Ω 8.00 (n = 6 each).

**⚠ Flags for Mads**
1. **Final woofer level: settled 29-Nov.** Mads confirmed Out 1 = **−5.8 dB** (with Rp 8.2 Ω). The quiz text, figures and the answers PDF all use −5.8 dB.
2. **Test 2, Part C: settled 29-Nov.** Mads confirmed that the group followed the operator sheet (test 2: X = Rp 3.3, Y = Rp 8.2), so the labels are right and test 2 counts as recorded. That session simply rated the design tweeter level low; it also had five track-4 playback failures. The draft no longer calls it provisional. (`listening-test/results_all/ListeningTests_Overview.pdf` still says provisional; that file is outside this agent's paths.)
3. **"Trained listeners" (Q7):** ours were mostly untrained. Q10 doesn't need an apology, but if there is room, one clause ("untrained, so we used simple scales and a hidden repeat to check consistency") shows the point.
