---
course: "34870"
type: exam-prep
date: 2026-11-29
tags: [Electroacoustics, exam, oral, question-bank]
---
# Oral question bank, 34870

How to use it: read the question, answer **out loud** in 30–60 s with a sketch, then compare. The answers are written the way you would say them, not as essays. **E** = the examiners' own example question (from `34870_Oral_Exam_Rules_2026.pdf`), **F** = a likely follow-up. Lessons from the quiz feedback are marked **(feedback)**. The mock tool in `5. Semester/Electroacoustics/Exam/mock/` draws from the same questions.

> [!tip] Five habits that earned the "very good" comments
> 1. Magnitude **and** phase. 2. Plot and name the variable that was asked. 3. Resonance from the impedance, not from a velocity peak. 4. Every claim gets a number and a physical reason. 5. Units with powers of ten, domain units on every element.

---

## Topic 1
**Analogies: impedance and mobility**

**E1. Explain network variables, power, impedance and admittance in the three domains, and the elements in both analogies.**
*Answer:* Each domain has an across variable and a through variable whose product is power: voltage and current, force and velocity, pressure and volume velocity. Power is half the real part of across times the conjugate of through. In the impedance analogy force and pressure play voltage, so a mass is an inductor, a compliance a capacitor, a damper a resistor, and things that share one velocity are in series. In the mobility analogy velocity plays voltage, so the mass becomes a capacitor to ground, the compliance an inductor and the damper a conductance; the circuit then looks like the sketch. Impedance is across over through in the IA; admittance its inverse. Acoustics we always do in the IA, with volume compliances to ground.

**E2. What are the limits of analogies and lumped models?**
*Answer:* Every element must be small against the wavelength, roughly $l < \lambda/10$, so that the pressure or velocity is the same over it. It must be linear, so small amplitudes, and losses must be lumpable into resistors. In Lab A the 100 mm pipe was only lumped below about 344 Hz. Beyond that I use a transmission line or a two-port matrix, or FEM/BEM, as in Lecture 10.

**E3. Draw a simple circuit in both analogies. Which equations do you use for each?**
*Answer:* Mass-spring-damper driven by a force: in the IA a series L-R-C on a voltage source, solved with Kirchhoff's voltage law around the loop (forces add). In the MA the three are in parallel on a current source, solved with the node law (velocities common). Same answer, dual circuits.

**E4. What are resonance and anti-resonance? Impedance there? Plot a resonator and explain.**
*Answer:* Resonance is where the reactances cancel and the impedance seen by the source is a **minimum**, equal to the resistance, phase zero: the system is easy to move. Anti-resonance is the dual, a parallel resonance: impedance **maximum**, the source cannot move it. For the 1-DOF resonator, below $f_0$ the velocity rises 20 dB/dec and lags (stiffness-controlled), at $f_0$ it is $f/R$ (damping-controlled), above it falls (mass-controlled). $Q = \omega_0 M/R$ sets the peak height and the $-3$ dB width $f_0/Q$.

**F1. In Lab A part 1, how many resonances and anti-resonances does the soft link have, and how do the masses move?** (feedback, Q6 lost a point)
*Answer:* Three features: a resonance at 51.2 Hz where both masses move together on the suspension, an anti-resonance at 1.29 kHz where the outer cone and link spring act as a tuned absorber, so the coil is blocked and the cone swings in anti-phase, and a second resonance at 1.79 kHz where the two masses move against each other on the link.

**F2. How do you find a resonance precisely?** (feedback)
*Answer:* From the impedance's phase zero crossing, or better a Nyquist plot, and with a fine frequency grid. Not from the visual peak of a velocity curve, which can also come from something that is not a resonance.

**F3. Why does a mass have one terminal on ground in the mobility analogy?**
*Answer:* Its velocity is always measured against the inertial frame, and Newton's force is $M$ times the acceleration relative to that frame. Ground is the inertial frame.

---

## Topic 2
**Acoustic and mechanical elements and systems**

**E1. Explain the mechanical elements and how to compute them from real objects.**
*Answer:* A rigid body is a mass, $\rho V$. Something that deforms elastically is a compliance, e.g. a rod $L/(ES)$, a spring $1/k$. Something that dissipates is a resistance, e.g. a viscous gap $\mu A/g$. The trick is to ask which part moves as one piece, which part only deforms, and where the energy is lost.

**E2. Explain the acoustic elements and how to compute them from real geometries.**
*Answer:* A short open tube: the air slug is pushed as one piece, acoustic mass $\rho l/S$. A closed cavity: the air is compressed, acoustic compliance $V/(\rho c^2)$, grounded. Narrow slits, screens and felt: viscous losses, acoustic resistance. Together a neck on a cavity is a Helmholtz resonator, $f_0 = \frac{c}{2\pi}\sqrt{S/(Vl')}$.

**E3. What is the radiation impedance and how is it modelled with lumped elements?**
*Answer:* It is the load the outside air puts on a vibrating surface: pressure on the surface over the volume velocity it sends out. For a baffled piston at low $ka$ it is a mass, an air plug of $8\rho/(3\pi^2 a)$, plus a small resistance growing as $(ka)^2$, which is the radiated power. At high $ka$ it goes to $\rho c/S$. The lumped network is $M_{A1}$ in parallel with $R_{A2}$ in series with $R_{A1} \parallel C_{A1}$, which follows the exact curve within about 1 dB.

**E4. When and why do we need a length (end) correction? How does it relate to the radiation impedance?**
*Answer:* The air just outside a tube opening moves with the air inside, so the effective moving mass is longer than the tube. That extra mass is exactly the imaginary part of the radiation impedance at low $ka$: $\Delta l = 8a/(3\pi) \approx 0.85a$ flanged, about $0.61a$ unflanged. A vent has both ends, about $1.46a$. We need it whenever the tube is short compared with its radius.

**F1. In Lab A the last pipe's "effective length" was given. Why was its mass reduced when you added the radiation impedance?** (feedback)
*Answer:* Because the effective length already included the end correction. Adding the radiation network as well would count the outside air twice, so the pipe's mass is the effective mass minus the radiation mass.

**F2. Write 15.71 cm³ as an acoustic compliance.** (feedback units drill)
*Answer:* $C_A = V/(\rho c^2) = 15.71\cdot10^{-6}/(1.2\cdot343^2) = 1.11\cdot10^{-10}$ m⁵/N. Powers of ten, no "p" prefix.

**F3. Why is a closed tube a compliance and an open tube a mass, even if they look the same?**
*Answer:* The boundary decides. If the far end is closed, the air cannot leave, so it is compressed: compliance. If it is open, the air is free to move as a slug: mass. Both are the low-$kl$ limits of the same plane-wave tube impedance with different terminations.

**F4. How much air does our woofer carry?**
*Answer:* $a = 10.55$ cm gives $M_{A1} = 3.1$ kg/m⁴, which is $S_D^2 M_{A1} = 3.8$ g on each face, so about 7.5 g on a 36.7 g cone in a baffle.

---

## Topic 3
**Coupling between electrical, mechanical and acoustic systems**

**E1. Explain transduction and transducers.**
*Answer:* A transducer converts energy between domains, ideally without loss and reversibly. In the circuit it is a two-port: two controlled sources coupled by one constant. Electrodynamic uses $Bl$, electrostatic uses $E/x_0$ with the bias, mechanical-acoustic uses the area $S$. Because it is reversible, the same device can be a microphone or a loudspeaker.

**E2. Give an acoustic–mechanical transducer and how it is modelled.**
*Answer:* Any diaphragm: force $f = Sp$, volume velocity $U = Su$. That is an ideal transformer with ratio $S$, so an acoustic impedance appears in the mechanical domain as $S^2 Z_A$. Front and back act on the same diaphragm velocity, so they are in series in the mechanical loop.

**E3. Give an electro–mechanical transducer and how it is modelled.**
*Answer:* The moving coil: Lorentz $f = Bl\,i$ and back-EMF $e = Bl\,u$. A current makes a force, so in the impedance analogy it is a gyrator: a mechanical impedance appears electrically as $(Bl)^2/Z_M$. In the mobility analogy it becomes a transformer.

**E4. Explain impedance conversion, and how to combine and simplify coupled circuits.**
*Answer:* Move everything into one domain. Through the area transformer multiply acoustic impedances by $S^2$; through the gyrator invert and multiply by $(Bl)^2$. Then add the series elements: $M_{MT}$, $R_{MT}$, $C_{MT}$. The inversion is why a mechanical resonance shows as an electrical impedance **peak**, and why the amplifier's low output impedance adds $(Bl)^2/R_E$ of mechanical damping.

**F1. Why did the 158.5 Hz anti-resonance in Lab A part 4 not show in Z_E?** (feedback, "exact about anti-resonance")
*Answer:* At an anti-resonance $Z_M$ is huge, so the motional term $(Bl)^2/Z_M$ is tiny, 0.3 mΩ, under the coil resistance. The coil is blocked, there is no back-EMF, and the electrical side only sees $R_c + j\omega L_e$.

**F2. Which controlled source is $f = Bl\,i$?** (feedback Q16)
*Answer:* In the IA force is a voltage and current a current: a current-controlled voltage source. In the MA force is a current: a current-controlled current source. Same physics, different element.

**F3. What happens to the woofer when you short its terminals?**
*Answer:* $R_E$ becomes the only resistance in the loop, so the electrical damping $(Bl)^2/R_E$ is at its largest: the cone feels stiff and sluggish to push. Open terminals remove it.

---

## Topic 4
**Dynamic microphones**

**E1. What is the proximity effect, and what makes it more pronounced?**
*Answer:* A gradient microphone senses the pressure difference across the diaphragm. Near a point source the pressure gradient has an extra term because the amplitude falls as $1/r$: $\partial p/\partial r = -jkp(1 + 1/jkr)$. So below $f = c/(2\pi r)$ the bass is boosted 6 dB per octave. It is stronger the closer you are and the more gradient the microphone is: a figure-8 ribbon most, a cardioid about half, an omni pressure mic not at all. At 5 cm and 100 Hz a figure-8 gets about +21 dB.

**E2. Explain the circuit, transduction and sensitivity response.**
*Answer:* Pressure drives the diaphragm through the front air mass, the area transformer turns it into force, the diaphragm mass, suspension and damping set the velocity, and the coil turns velocity into voltage, $e = Bl\,u$. So $e/p = -Bl S_D/Z_{MT}$, a second-order band-pass. To be flat it must be damping-controlled, with $R_{MT}$ dominating the band.

**E3. How are bandwidth, Q and sensitivity related? How do you tune them?**
*Answer:* At resonance the sensitivity is $Bl S_D/R_{MT}$ and the bandwidth is $f_0/Q = R_{MT}/(2\pi M_{MT})$, so their product is fixed by the moving mass. More felt damping gives a wider, lower response. To extend the band without losing level you add resonances: split the back cavity to get a high-frequency resonance with the diaphragm mass, and put a tube or vent on the big cavity to get a Helmholtz resonance that lifts the bass.

**F1. Why is the dynamic microphone not used as a measurement microphone?**
*Answer:* Its response depends on a carefully damped resonance, the coil adds mass, it is bigger and less stable, and its sensitivity is low. A condenser mic is stiffness-controlled, flat over a wide band and very stable.

**F2. Compare the dynamic microphone, condenser microphone and loudspeaker.**
*Answer:* Same kind of circuit, different control region. The dynamic mic outputs velocity, so it must be damping-controlled: band-pass. The condenser outputs displacement, so stiffness-controlled: low-pass. The loudspeaker's far field follows acceleration, so mass-controlled: high-pass.

**F3. Does the preamp affect a dynamic microphone's response?**
*Answer:* Yes, the load closes the electrical loop, so $(Bl)^2/(R_E + R_L)$ is part of $R_{MT}$. A low load damps it more.

---

## Topic 5
**Condenser microphones**

**E1. What do you want from a measurement microphone, and from an audio microphone?**
*Answer:* Measurement: flat response, known and stable sensitivity, small so it barely disturbs the field, high resonance frequency, low noise, insensitive to the environment. Audio: high sensitivity, low self-noise, a chosen directivity, robustness, price; a flat response is less critical.

**E2. Explain the circuit, transduction and sensitivity response.**
*Answer:* The capsule is a capacitor. With the bias the charge is fixed and the voltage follows the gap: $e = Ex/x_0$. Below resonance the diaphragm is stiffness-controlled, $x = C_{MT}S_D p$, so the sensitivity is $ES_DC_{MT}/x_0$, flat. Above $f_0$ it falls: a second-order low-pass. The circuit has the electrical $C_{E0}$ with a controlled source, the diaphragm, then the air gap, the backplate holes and the back volume. The damping, mostly in the thin air film, sets $Q$.

**E3. Why is a polarisation voltage used?**
*Answer:* The electrostatic force goes as voltage squared. Without a bias a sinusoid would give output at twice the frequency and tiny. With a large bias $E$ the small signal is linear in $x$, and $E/x_0$ sets the sensitivity. An electret builds the charge into a foil instead.

**E4. How does the microphone body affect the measured pressure, and how is it compensated?**
*Answer:* Once the body is comparable to the wavelength it reflects and diffracts the wave. At normal incidence the pressure on the diaphragm rises: +6 dB from reflection alone, up to about +10 dB at $kR \approx 3$ with the rim diffraction. A free-field microphone is designed with extra damping so that capsule times body is flat, and is pointed at the source. A pressure microphone is flat in pressure and belongs in couplers, walls and diffuse fields. In Lab B our 0.25 m mock-up gave +8.6 dB at 1155 Hz on axis.

**F1. How did you tell the 4133 from the 4134 in Lab C?** (feedback, "precise and detailed")
*Answer:* From the shapes: one was flat with a small rise before resonance, $Q = 0.84$: the pressure mic 4134. The other was heavily damped, $Q = 0.34$, −8.6 dB at 20 kHz: the free-field 4133, whose roll-off cancels its own body's boost.

**F2. Why does the measured BEM peak shift when the diaphragm averages the pressure?** (feedback Lab B)
*Answer:* The pressure is not uniform over the face at high frequency; a real diaphragm averages it, which smooths and shifts the peak. The BEM can average over the face, and that averaged curve is the right comparison with a data sheet.

**F3. What happens if the preamp input impedance is too low?**
*Answer:* $C_{E0}$ is tens of picofarads, so with the load resistance it forms a high-pass. Too low a resistance and the output droops at low frequency. That is why the polarisation resistor and preamp input are gigaohms.

**F4. Why a free-field microphone must be pointed at the source**
*Answer:* Its correction is made for 0° incidence. At other angles the body boost is different, so the compensation is wrong; for random incidence you use a pressure or diffuse-field microphone or a correction.

---

## Topic 6
**Metrology, uncertainty, acoustic calibration**

**E1. How is a condenser microphone calibrated with an actuator? How do you get f_s and Q?**
*Answer:* An electrostatic actuator is a grid just in front of the diaphragm. An AC voltage on top of a DC voltage gives a known electrostatic force on the diaphragm, uniform and without the body's scattering. That gives the **shape** of the frequency response; the absolute level comes from a calibrator or pistonphone at one frequency. From the response: $f_s$ is where the phase has fallen 90°, and $Q$ is the linear ratio of the response at $f_s$ to the flat low-frequency value.

**E2. How is the primary reference for acoustic measurement realised?**
*Answer:* By reciprocity calibration. Condenser microphones are reciprocal, so three of them are measured in pairs, one sending and one receiving, in a coupler or the free field. Each pair gives the product of two sensitivities from the electrical transfer impedance and the known acoustic transfer impedance. Three pairs give three equations and so each sensitivity absolutely, without a reference microphone. In Denmark DFM does this in building 352.

**E3. Explain uncertainty, traceability, repeatability and reproducibility.**
*Answer:* Uncertainty is the doubt about a result, a range expected to contain the true value with a stated probability; the GUM combines the contributions as $u_c^2 = \sum c_i^2u_i^2$ and expands with $k = 2$. Traceability is the unbroken, documented chain of calibrations back to the SI, each step with its uncertainty. Repeatability is the spread under the same conditions in a short time; reproducibility is the spread when conditions change: operator, instrument, lab.

**F1. Why did both microphones read 0.35 dB low at 250 Hz in Lab C?**
*Answer:* The offset was the same for both microphones and all three calibrators, so it is systematic, not random: most likely the narrow summation window in the analysis script at 250 Hz. Random effects would differ between instruments.

**F2. Sound calibrator or pistonphone for calibration?** (feedback, verbatim from the teachers)
*Answer:* The sound calibrator is a field instrument for verification, 94 dB at 1 kHz. The pistonphone is the lab reference, 124 dB at 250 Hz, with lower uncertainty, because its pressure depends only on the swept volume, the cavity volume and the static pressure.

**F3. Your LTspice model matched the measurement almost perfectly. Is that good?** (feedback Lab C Q10)
*Answer:* Not necessarily. The model has one diaphragm data set for two microphones, so it should show a bias for one of them; the 4133 sits 1.4 dB above it. By aligning both at 1 kHz I hid that. The bias is a real result: it shows the model's limits, here a single lumped damping element for the air film.

**F4. Type A or type B, for Lab C?**
*Answer:* The spread of repeated readings and the averaging are type A. The calibrator's certificate value, the stated tolerance of the card, the model constants are type B.

**F5. Why is the pistonphone corrected for barometric pressure?**
*Answer:* Its pressure is $\gamma p_s\Delta V/V$, proportional to the static pressure.

---

## Topic 7
**The electrodynamic loudspeaker**

**E1. Sketch a moving-coil loudspeaker and explain the parts.**
*Answer:* Magnet and pole pieces make a radial field in a gap; the voice coil sits in the gap on a former glued to the cone; the surround and spider centre it and act as the spring; the dust cap closes the centre; the basket holds it all. Current in the coil gives a force $Bl\,i$, the cone moves and radiates from both sides.

**E2. Explain its circuit, transduction, pressure response and electrical input impedance.**
*Answer:* Electrical $R_E$, $L_E$; gyrator $Bl$; mechanical $M_{MD}$, $C_{MS}$, $R_{MS}$; area transformer; radiation loads front and back. The far-field pressure follows the cone's acceleration. Above $f_S$ the cone is mass-controlled, so constant force gives constant acceleration: flat, at $\frac{\rho}{2\pi r}\frac{BlS_D}{R_EM_{MS}}e_g$. Below $f_S$ it is a second-order high-pass. The impedance is $R_E + j\omega L_E + (Bl)^2/Z_M$: a peak at $f_S$ of height $R_E + (Bl)^2/R_{MS}$, a minimum near $R_E$ above it, then rising with $L_E$.

**E3. What are the Thiele-Small parameters, and how are they measured?**
*Answer:* $f_S$, $Q_{MS}$, $Q_{ES}$, $Q_{TS}$, $V_{AS}$, plus $R_E$, $L_E$, $S_D$. Measure $R_E$ with an ohmmeter, then the impedance curve: $f_S$ at the peak, $r_0 = Z_{max}/R_E$, $f_1$ and $f_2$ where $|Z| = \sqrt{R_EZ_{max}}$, $Q_{MS} = f_S\sqrt{r_0}/(f_2 - f_1)$, $Q_{ES} = Q_{MS}/(r_0 - 1)$. For the mass and $V_{AS}$ a second measurement: added mass, or an added box: $V_{AS} = V_B[(f_C/f_S)^2 - 1]$. Ours: 22.7 Hz, 9.9, 0.51, 0.49, about 210 L.

**E4. What are the main nonlinearities, and why do they occur?**
*Answer:* $Bl(x)$: at large excursion the coil leaves the gap, the force factor drops, mostly at low frequency. $K(x)$ or $C_{MS}(x)$: the suspension stiffens, below and around $f_S$. $L_E(x)$ and $L_E(i)$: the iron path changes with position and current, so high frequencies are modulated by low ones. Thermal: $R_E$ rises 0.39 %/K, giving power compression. Plus Doppler from the moving cone. Symmetric nonlinearities give odd harmonics, asymmetric give even harmonics and a DC offset, two tones give intermodulation. An overhung coil keeps $Bl$ constant over $\pm(h_{coil} - h_{gap})/2$.

**F1. What sets the height of the impedance peak? Compare woofer, mid and tweeter.** (feedback, 2 points lost)
*Answer:* $Z_{max} = R_E + (Bl)^2/R_{MS}$. A large $Bl$ and a low mechanical resistance give a tall peak. Our woofer peaks at 117 Ω, the mid at 19 Ω and the tweeter at only 6.7 Ω, because the tweeter has a small $Bl$ relative to its losses: a low $(Bl)^2/R_{MS}$.

**F2. Why is $Q_{ES}$ so much smaller than $Q_{MS}$?**
*Answer:* The back-EMF drives a current through the low $R_E$ and the amplifier, which brakes the cone: electrical damping $(Bl)^2/R_E$ is much bigger than the suspension's own $R_{MS}$. So $Q_{TS} \approx Q_{ES}$.

**F3. Why is a loudspeaker so inefficient?**
*Answer:* $\eta = \frac{\rho}{2\pi cR_E}(BlS_D/M_{MS})^2$: air is light compared with the cone, so the radiation resistance is tiny. Ours is about 0.4 %.

**F4. Why was V_AS 204–213 L and not the data sheet's 165 L?**
*Answer:* The suspension compliance depends on the sample, temperature, break-in and the drive level; the data sheet is one unit at small signal. Our two methods (fit and the $f_C/f_S$ formula) agree with each other, so it is the driver, not the method.

---

## Topic 8
**Loudspeaker enclosures: closed and vented**

**E1. Which elements does a closed box add, and what do they do? And a vented box?**
*Answer:* Closed box: the box compliance $C_{AB} = V_{AB}/(\rho c^2)$ in series with the back of the cone, a small air mass and losses. The extra spring raises the resonance to $f_C = f_S\sqrt{1 + \alpha}$ and $Q$ by the same factor. Vented box: in addition the vent's air mass $M_{AP}$, with its end corrections and losses, in parallel with $C_{AB}$. That Helmholtz resonator at $f_B$ holds the cone almost still and lets the vent radiate, giving a fourth-order high-pass.

**E2. How do the pressure response functions differ from measured closed- and vented-box responses? How do you tune them?**
*Answer:* The functions assume an infinite baffle, half-space radiation and only lumped losses. A real box radiates into full space at low frequency (baffle step), diffracts at the edges, has leakage, port losses, filling and the room. Tuning: closed box by the volume ($\alpha$, $Q_{TC}$ about 0.7); vented box by the vent length and area for $f_B$, using an alignment from $Q_{TS}$, then check the measured impedance: $f_B$ is the dip between the two peaks.

**E3. How do you get the low-frequency far field of a vented box from near-field measurements?**
*Answer:* Put the microphone very close to the cone centre and in the vent mouth. There $p \propto U/a$, so each near-field pressure times its radius is proportional to its far-field contribution: $p_{far} \propto a_Dp_{cone} + a_Pp_{vent}$, summed as complex numbers with the right sign. Valid while $ka < 1$ and no room needed. The cone shows a deep minimum at $f_B$ and the vent a maximum.

**F1. Can you sum your Lab D near-field curves?** (feedback, lost points)
*Answer:* Not as complex numbers: cone and vent were separate runs, each with its own sound-card delay, so their relative phase is not known. Only a simultaneous two-channel measurement, or a magnitude-only argument, is valid.

**F2. Why did your f_B move only half as much with vent length as the formula says?**
*Answer:* The tube formula assumes an ideal slug with textbook end corrections. Our vent had losses and a filled box, and the end corrections and the air inside the box near the vent add mass that does not scale with length. So we fitted the vent mass per length from the three measurements.

**F3. Which effects does the box have on the response?**
*Answer:* It raises the resonance (stiffer), raises $Q$, and lowers the bass extension for a smaller box. It also adds diffraction and the baffle step. Filling makes the compression more isothermal: the box looks 10–20 % bigger.

**F4. Why does the vented-box impedance have two peaks?**
*Answer:* Two coupled resonators: the cone on its suspension and the Helmholtz resonator. Coupled, they split into one mode below and one above $f_B$. At $f_B$ itself the cone hardly moves, so there is little back-EMF and $|Z|$ falls towards $R_E$.

---

## Topic 9
**Loudspeaker systems: crossover networks**

**E1. Why are crossovers needed in multi-unit systems?**
*Answer:* One driver cannot do it all. For constant SPL the volume displacement goes as $1/f^2$, so the bass needs a big cone with a large excursion. A big cone beams once $ka > 1$, 517 Hz for our woofer, and breaks up. A small tweeter has the right directivity in the treble but cannot move the air for bass. Sending bass to the tweeter would destroy it or distort. So the band is split.

**E2. Active vs passive crossovers: differences and design procedures.**
*Answer:* Passive: one amplifier, LC filters at speaker level. They see the driver's real impedance, rising with $L_E$ and peaking at resonance, so you design with the measured impedance, maybe Zobel or L-pad, and accept component losses. Active: filters before separate amplifiers, as in our MiniDSP, so the slopes are exact, and delay, EQ and level are free. Procedure for both: measure each unit in the box at the listening point with phase, pick crossover frequencies from directivity and resonances, pick the order and polarity from the units' relative phase, then simulate the complex sum and check by measurement.

**E3. What are the challenges of a multi-unit system?**
*Answer:* Matching sensitivities; acoustic centres at different depths, so delays; each driver's own phase and its order; the directivity at the crossover, where the larger unit is already beaming; the tweeter's resonance; the baffle step and diffraction; and the off-axis response and the power response, not just on-axis.

**E4. Why must the measured phase of each unit be corrected, and how?**
*Answer:* The measured phase includes the flight time to the microphone and the sound-card latency, a pure delay $e^{-j\omega\tau}$, which makes the phase wrap many times. You unwrap it and take out one common delay for all units from the same run, ours $d = -1.15$ m. The relative phase between units must be kept, because it decides whether they add or cancel. Only then can complex sums predict the system.

**F1. Why is the tweeter crossed at 2.6 kHz and not where it crosses the mid acoustically?**
*Answer:* It crosses at about 950 Hz, but its resonance is at 1.45 kHz. Crossing there drives it at resonance with large excursion and distortion. An octave above, 2.5–3 kHz, is safe and still below where the mid beams.

**F2. How did you check the lab system was in phase?**
*Answer:* By inverting one unit: if they were in phase, the sum now cancels at the crossover. We got 315 Hz −32 dB and 4161 Hz −28.6 dB, deeper than the model, so the units were well in phase.

**F3. Why does the LR4 sum come out flat?**
*Answer:* LR4 is two Butterworth second-order sections in cascade. The sum is $(1 + s^4)/(s^2 + \sqrt2 s + 1)^2$, and $1 + s^4$ factors into $(s^2 + \sqrt2 s + 1)(s^2 - \sqrt2 s + 1)$, so the sum is an all-pass: magnitude one, only phase.

**F4. Your tweeter was 2.7 dB low on the lab day. What would you change?**
*Answer:* The L-pad. Raising the parallel resistor from 3.3 to 8.2 Ω lowers the attenuation from about 10 to 7.4 dB, so about +2.7 dB, with the load still reasonable.

---

## Topic 10
**Loudspeakers: directivity, box diffraction, room interaction**

**E1. Explain directivity using the piston in a baffle.**
*Answer:* Each part of the piston sends a spherical wave. On axis they all arrive in phase. Off axis their path lengths differ by up to $2a\sin\theta$, so when that is comparable to the wavelength they partly cancel. Summing gives $2J_1(ka\sin\theta)/(ka\sin\theta)$: omnidirectional for $ka < 1$, −6 dB at $ka\sin\theta = 2.2$, a first null at 3.83, then side lobes. For our woofer $ka = 1$ at 517 Hz.

**E2. How does mounting the unit in a box change its response, and how is that dealt with?**
*Answer:* The box is a finite baffle. At low frequency the sound wraps around, so it radiates into full space, while at high frequency the front baffle holds it into half space: a 6 dB baffle step around $c/(\pi W)$. In between, each edge sends back an inverted, delayed copy, giving peaks where the path difference is λ/2 and dips where it is λ. Fixes: offset the driver so the edge distances differ, round the edges, and equalise the baffle step. In Lab E the centred circle gave dips at 1059 and 2115 Hz and 17 dB ripple, the offset IEC screen 10 dB.

**E3. Define the directivity function, the directivity factor and the coverage, and relate them.**
*Answer:* The directivity function $D(\theta,\varphi)$ is the pressure in a direction relative to on-axis: a shape. The directivity factor $Q$ is the on-axis intensity divided by the intensity of an omni source with the same power: $Q = 4\pi/\oint D^2d\Omega$, one number per frequency; DI = $10\log Q$. Coverage is the angle within which $D$ stays above −6 dB. Narrow coverage means high $Q$. For a baffled piston $Q = (ka)^2/(1 - J_1(2ka)/ka)$: 2 at low frequency, $(ka)^2$ at high.

**F1. Why is the power response important?**
*Answer:* In a room most of what you hear beyond the critical distance is the reverberant field, which is fed by the total radiated power, not the on-axis level. A speaker that is flat on axis but beams has a falling power response, so it sounds dull in a live room.

**F2. Why +6 dB against a wall?**
*Answer:* The image source in the wall doubles the radiation resistance at low frequency, so the same volume velocity puts twice the power into half the space: +3 dB power, and the intensity in half the solid angle gives +6 dB on axis.

**F3. What is the link between Lab B and Lab E?** (feedback MC fact)
*Answer:* Reciprocity: the microphone body's free-field effect and the box's diffraction are the same scattering seen from the receiver and from the source. Both show up when the body is comparable to the wavelength.

**F4. Why does a centred driver on a round baffle give the worst ripple?**
*Answer:* All edge points are at the same distance, so all edge waves arrive together and add coherently, giving deep dips and tall peaks. Offset driver or a rectangle spreads the edge distances and smooths them.

**F5. What is the critical distance?**
*Answer:* Where the direct field equals the reverberant field: $r_c = \sqrt{QA/(16\pi)}$. A more directive speaker reaches further before the room takes over.

---

## Cross-topic questions
- **Name three places where the radiation mass shows up.** The end correction of a tube (L3), the moving mass $M_{MS}$ of a loudspeaker (L7), the vent's effective length (L8), and the beaming once its real part is no longer $(ka)^2$ (L11).
- **Dynamic mic, condenser mic, loudspeaker: what controls each?** Damping (band-pass), stiffness (low-pass), mass (high-pass), because each output follows velocity, displacement or acceleration.
- **Where does $ka$ appear?** Lumped validity, the radiation impedance, the piston's directivity, the microphone's scattering, the near-field method's validity, the crossover frequency choice.
- **Which measurements must be phase-coherent?** Anything you want to sum as complex numbers: cone + vent near field, crossover units. Same run, same channel delay.
- **How would you check a lab result you don't trust?** Compare two independent methods (Lab D: fit vs $f_C/f_S$ formula; Lab C: read-off vs least-squares fit) and a closed-form estimate; keep the bias visible.
