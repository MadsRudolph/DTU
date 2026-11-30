---
tags: [34870, quiz, project, loudspeaker]
---
# Loudspeaker project quiz, part 2/2: questions (verbatim)

Copied from DTU Learn on 29-Nov-2026. **Due 30 November 2026 23:59** (available until 3-Dec).
Time limit: unlimited. One attempt, currently in progress. Draft answers: [[Project Quiz 2 - Submitted answers]].

> This quiz covers the loudspeaker project final results after all design iterations, practical implementation of crossover filters, and subjective test results (tasks 3 and 4 in the project guide).
>
> Multi-selection questions: mark the answers that you think are correct, which can be more than one.
> Written responses: limit answers to approximately the size of the text box. When a plot is requested, insert images in the text ("+" symbol -> "Insert Image").
> TIPS: Multi-selection: Read each question/answer carefully! See if the proposed options make sense. Written questions: No need to present all results. We value understanding, not amount of data. Select what you consider relevant. Make sure to submit the quiz once completed, before the deadline!

---

## Question 1 (2.5 points)
How do you choose the crossover frequencies?
- [ ] Any frequency in the range of overlap of two units is suitable.
- [ ] We want to avoid the frequencies where the input impedance of the unit varies a lot, e.g. unit's resonance and high coil impedance.
- [ ] We try to filter out frequencies where the unit's diaphragm presents significant break-up resonances.
- [ ] The cut-off frequencies of the low pass and high pass filters (wl and wh) must always be identical.

## Question 2 (2.5 points)
Important aspects of the physical implementation of the passive crossover filters.
- [ ] We must choose the available component values, and those should also be in the simulation.
- [ ] If the two units to be combined with the crossover filter have different sensitivities, we may use an L-pad divider on the one with higher sensitivity.
- [ ] We must always try to use high order filters with many components.
- [ ] It is a good idea combining several components of the same kind in series and/or parallel to obtain a component value that is not available in the project component baskets and we need for our filter.

## Question 3 (2.5 points)
Important aspects of the implementation of active digital crossover filters.
- [ ] The digital crossover filters are not affected by the electrical load of the project boxes.
- [ ] We must use L-pad dividers to adjust different driver sensitivities.
- [ ] The input electrical impedance of the woofer and mid-tweeter boxes influences the performance of the digital crossover filters.
- [ ] The relative sensitivities of the two units can be adjusted digitally.

## Question 4 (2.5 points)
What can be expected when comparing LTspice crossover simulation and measurement in the anechoic chamber?
- [ ] Component tolerances, temperature variation and positioning errors can produce small differences between simulated and measured responses of the system.
- [ ] The input impedance of the woofer determines the performance of the mid-to-woofer crossover.
- [ ] Plugging or opening the vent(s) should have an effect on the measured crossover performance.
- [ ] The results should be similar if all conditions are kept the same as those when the individual responses were measured.

## Question 5 (15 points)
Explain in a short text your choices for the crossover filters and the iterative process leading to the final version. Explain the differences between simulated and measured responses of the combined loudspeaker system, if any. Include **ONE figure** (e.g. PNG, JPG) where you compare simulated and measured responses of the loudspeaker system, with and without filters.

Add a descriptive title, legend and proper ranges, to make the figure easy to understand. For example, a very wide dB range makes any response look flat. Try to make the figure with a self-contained meaning, do not just copy results. The quality of the figures and their message will influence your mark.

Remember: "+" symbol -> "Insert Image" for including your figure.

---

*Section: Listening tests and final design. This section covers task 4 as described in the project guide, plus overall project result.*

## Question 6 (2.5 points)
Properties of the IEC loudspeaker listening room.
- [ ] This room is designed to have no effect on the performance of the loudspeaker system.
- [x] The room follows a standard aiming at creating a regular listening environment.
- [ ] The room is designed to have very high reverberation.
- [ ] The response of the loudspeaker system can be significantly different from the one in the anechoic chamber.

## Question 7 (2.5 points)
How do you use the IEC loudspeaker listening room?
- [x] Methodical listening tests with carefully chosen audio samples must be run.
- [ ] The listening tests are just a complement to the design in the anechoic chamber. They should not lead to changes in the design.
- [ ] We may just listen to the loudspeaker system casually and then discuss our opinions among group members.
- [x] The responses from the listeners must be statistically analyzed. The results are better with trained listeners, and in larger numbers.

## Question 8 (2.5 points)
How do you use the different tasks in the project to arrive to a final loudspeaker system design?
- [ ] It is a sequence where each task must be completed and finalized before starting the next one.
- [ ] It is an iterative process where typically the tasks are revisited in a loop until satisfactory results are achieved.
- [ ] The final design is better achieved "by ear", using a trial and error approach, e.g. by varying the vent length. The LTspice circuits are not needed.
- [ ] The final goal is obtaining a good sound, where subjective and objective factors must align.

## Question 9 (2.5 points)
Mark the statements you consider correct.
- [ ] With proper engineering analysis, any desired performance can be predicted exactly and implemented.
- [x] There are relevant sources of uncertainty in the design, but the engineer must know their impact and learn how to factor them into the design.
- [ ] There is an "ideal" response of a loudspeaker system, good for everyone and for any audio sample, that one must try to get to as closely as possible.
- [x] In the end, a good performance of a loudspeaker system is a subjective matter, but a proper engineering design gives better control of the design process.

## Question 10 (15 points)
Include the following in a concise text:
- How do you want your loudspeaker system to perform? Describe the ideal performance of the system you are aiming for in subjective terms.
- Describe your listening test: choice of questions, listening subjects and audio samples. Justify your choices with respect to your performance goals.
- Summarize the listening test results. If you made several iterations, comment how he results evolved.

You may include **ONE figure** (e.g. PNG, JPG) showing the statistical results of your subjective listening test. Try to make the figure with a self-contained meaning. The quality of the figures and their message will influence your mark.

Remember: "+" symbol -> "Insert Image" for including your figure.
