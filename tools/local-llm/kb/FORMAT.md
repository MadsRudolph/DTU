# Knowledge cards for the local model: format

The local model (Qwen 3.5 9B, thinking off) answers exam questions with the cards that the search finds
pasted in front of the question. It reads short, self-contained, explicit text well. It reads long
narrative notes badly, and it copies numbers from examples it should not copy. So each card is:

- **one idea**: one formula, one problem recipe, one concept or one table;
- **self-contained**: it makes sense on its own, with no "see above" and no references the model cannot
  follow;
- **explicit**: units, which convention (peak or rms, dB re what, 4π or 2π), and when it does not apply;
- **short**: 600–1500 characters. A recipe may go to ~2000.

## Files

`tools/local-llm/kb/<course>/<NN> <topic>.md`, for example `kb/34840/12 Sound insulation.md`. One file per
lecture or topic. A file has a one-line `# Title` and then only cards. Every card starts with `## `
(a level-2 heading) and runs until the next `## `.

## Card template

```markdown
## Mass law, normal incidence: R0 of a single wall
type: formula
keywords: mass law, transmission loss, sound reduction index, R0, single wall, surface mass, 6 dB per octave, limp wall
source: Lecture 12 §6; Week 12 P1

**Use when:** a single limp wall below its critical frequency, sound at normal incidence. For a diffuse/field-incidence question use the field-incidence card (R0 − 5 dB).

**Formula:** $R_0 = 20\log_{10}\!\left(\dfrac{\omega m''}{2\rho c}\right)$ dB
(plain: R0 = 20*log10(2*pi*f*m/(2*rho*c)))

**Symbols:** m'' surface mass in kg/m² (= density × thickness); f in Hz; ρc = 411.6 Pa·s/m (ρ = 1.2, c = 343).

**Rules of thumb:** doubling the mass or the frequency adds 6 dB.

**Traps:** m'' is per area, not the total mass. Not valid near or above f_c (coincidence).

**Example:** 12 mm gypsum, m'' = 10 kg/m², f = 500 Hz → R0 = 20 log10(2π·500·10/823.2) = 31.6 dB.

**MATLAB:** `R0 = 20*log10(2*pi*f*m/(2*1.2*343))`
```

The fields in order:
- `type:` one of `formula`, `recipe`, `concept`, `table`, `trap`.
- `keywords:` the words a student would use in a question: synonyms, symbols spelled out, Danish/English
  variants where common. The search is keyword-based (BM25), so this line decides whether the card is found.
- `source:` where in the vault notes it comes from.

Leave out any bold field that does not apply.

## Card types

- **formula**: as in the template.
- **recipe**: "How to solve: <problem type>". Covers *Recognise it by* (the question's wording),
  numbered *Steps* (each one line: what to compute, with the formula), *Check* (plausible range, a typical
  slip), and one *Example* with its own numbers worked end to end. Recipes are the most valuable cards.
  Write one for every problem type in the course's sheets, the old exams and the toolkit templates.
- **concept**: a qualitative point the MC questions test (why, which direction, what happens if …),
  written as short claims, each true on its own.
- **table**: a small look-up table (as in the Quick Tables), with units in the header.
- **trap**: the classic wrong answers and why they are wrong (MC distractors).

## Rules for the writers

1. **Truth comes from the vault notes and the official solutions** the notes cite. Do not invent
   formulas. If the notes disagree with a textbook, follow the notes and mention it in *Traps*.
2. **Verify every number** in every example with a quick `python3 -c` (or the MATLAB toolkit, headless).
   A wrong example is worse than none.
3. **Do not copy old exam questions** (the official 2022–2024 MC or part 1 problems) into the cards. Use
   the same *problem types* with different numbers. The MC bank stays separate, and we test the cards on
   the real exam questions.
4. Use the course's conventions: 34840 uses ρ = 1.2 kg/m³, c = 343 m/s, capital letters for peak
   amplitudes, and rms in room acoustics.
5. Write maths in LaTeX `$...$`, and repeat a key formula in a plain-text `(plain: ...)` form.
6. Use plain, direct English.
