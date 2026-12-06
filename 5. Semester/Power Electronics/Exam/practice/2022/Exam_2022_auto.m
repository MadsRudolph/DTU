%% 62755 Power Electronics - exam 9th Dec 2022
% exam2mlx: generated from |Exam62755-9-912-2022.pdf|.
% The figures are copied in below each question (also saved in
% |Exam_2022_auto_figures/|). Check every question against the paper itself.
%
% Rules: 4 hours, all aids, no internet.
%
% *The workflow for every calculation:* open the formula sheet page named under
% the question, type the givens into the Givens box, tick what the question asks
% for (plus the plot) in Results, press *Copy ticked as MATLAB*, paste it under
% "Paste here", then *Copy answer line* below it. When everything is pasted:
% save, run |tidy_mlx('Exam_2022_auto.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* write short bullets with the keywords in bold (**like
% this**). The bank |Exam Prep/Explain Answers - 62755.md| has the section named
% under each question, but try yourself first.
clear; close all; clc

%% Question 1a - ideal vs practical switch
% *Q1a* Explain the differences between ideal and practical switch?
%
% Explain bank: *A1 Ideal vs practical switch*.
%
% Answer 1a:
%

%% Question 1b - protection against high current, high voltage, high temperature
% *Q1b* In power electronics many semiconductor devices can be used as a switch.
% Explain how a switch can be protected against 1) high current, 2) high voltage,
% 3) high temperature.
%
% Explain bank: *A2 Protection against high current, high voltage, high
% temperature*.
%
% Answer 1b:
%

%% Question 1c - si vs SiC (vs GaN)
% *Q1c* Explain the main differences between Silicon and Silicon Carbide
% Semiconductor devices.
%
% Explain bank: *A5 Si vs SiC (vs GaN)*.
%
% Answer 1c:
%

%% Question 1d - power diodes and diode circuits
% *Q1d* The current voltage characteristics of a diode is described by the
% well-known exponential equation:
%
% [[FIGURE:Exam_2022_auto_figures/p2_graphic1.png]]
%
% Assume n = 1, Is = 10^-15 A and VT = 25 mV. Plot the current voltage
% characteristics and determine Von and Ron.
%
% [[FIGURE:Exam_2022_auto_figures/p2_graphic2.png]]
%
% Givens to type: n = 1, Is = 1e-15 A, VT = 25 mV.
%
% Formula sheet page: *Power diodes and diode circuits*.

% Paste here:



%% Question 1e - reverse recovery: what it is and its impact
% *Q1e* Explain what is meant by diode recovery time and why it is important.
%
% Explain bank: *B1 Reverse recovery: what it is and its impact*.
%
% Answer 1e:
%

%% Question 2 - Diode Rectifier
% *Q2* A single-phase full bridge diode is shown in Figure Q2.
%
% [[FIGURE:Exam_2022_auto_figures/Q2.png]]
%

%% Question 2a - single-phase bridge, RL + E load
% *Q2a* The input voltage is Vs = 230 V at 50 Hz. Describe the output current and
% output voltage waveforms if L = 0 and Vx = 0.
%
% Givens to type: Vs = 230 V, L = 0, Vx = 0, f = 50 Hz.
%
% Formula sheet page: *Single-phase bridge, RL + E load*. Use E = 0 if there is no
% back-emf. Not in the text: R. Read it off the figure, or write your assumption.
%
% Explain bank: *C1 Single-phase bridge: operation and waveforms*.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_rectifier_rle(sqrt(2)*Vs, R, L, E)

%%
% Answer 2a (explain part):
%

%% Question 2b - single-phase bridge, RL + E load
% *Q2b* Plot the current waveforms in D1, D2, D3, and D4.
%
% Givens from earlier in Q2: Vs = 230 V, L = 0, Vx = 0, f = 50 Hz.
%
% Formula sheet page: *Single-phase bridge, RL + E load*. Use E = 0 if there is no
% back-emf. Not in the text: R. Read it off the figure, or write your assumption.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_rectifier_rle(sqrt(2)*Vs, R, L, E)


%% Question 2c - single-phase bridge, RL + E load
% *Q2c* Determine the steady-state load current I0 at wt = 0.
%
% Givens from earlier in Q2: Vs = 230 V, L = 0, Vx = 0, f = 50 Hz.
%
% Formula sheet page: *Single-phase bridge, RL + E load*. Use E = 0 if there is no
% back-emf.

% Paste here:



%% Question 2d - single-phase rectifier, R load
% *Q2d* Determine the PIV of the diodes.
%
% Givens from earlier in Q2: Vs = 230 V, L = 0, Vx = 0, f = 50 Hz.
%
% Formula sheet page: *Single-phase rectifier, R load*. Check the figure: is Vm a
% peak or an rms value, bridge or centre tap?

% Paste here:



%% Question 2e - inductor in series / highly inductive load
% *Q2e* Explain the output voltage and current waveforms when R, L and Vx are
% replaced by highly inductive load, for example a motor.
%
% Explain bank: *C3 Inductor in series / highly inductive load*.
%
% Answer 2e:
%

%% Question 2f - impact of load inductance, back-emf E, source inductance
% *Q2f* Explain the impact of the following on the rectifier performance: a) load
% inductance, b) Vx, c) Source inductance.
%
% Explain bank: *C5 Impact of load inductance, back-emf E, source inductance*.
%
% Answer 2f:
%

%% Question 3a - DC chopper: basic principle
% *Q3a* Explain the basic principle of DC-DC converters with the aid of circuit
% diagram and waveform.
%
% Explain bank: *D1 DC chopper: basic principle*.
%
% Answer 3a:
%

%% Question 3 - set-up for 3b onwards
% *Q3 (given)* A converter is feeding an RL load as shown in Figure Q3, with Vs =
% 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k = 0.5, and E = 0 V.
%
% [[FIGURE:Exam_2022_auto_figures/Q3.png]]
%
% Givens from the set-up: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k = 0.5,
% E = 0 V.

%% Question 3b - DC chopper (step-down, step-up)
% *Q3b* Calculate the minimum instantaneous load current I1,
%
% Givens from earlier in Q3: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k =
% 0.5, E = 0 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*.

% Paste here:



%% Question 3c - DC chopper (step-down, step-up)
% *Q3c* Calculate the peak instantaneous load current I2,
%
% Givens from earlier in Q3: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k =
% 0.5, E = 0 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*.

% Paste here:



%% Question 3d - DC chopper (step-down, step-up)
% *Q3d* Calculate the maximum peak-to-peak load ripple current,
%
% Givens from earlier in Q3: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k =
% 0.5, E = 0 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*.

% Paste here:



%% Question 3e - DC chopper (step-down, step-up)
% *Q3e* Calculate the average value of load current Ia,
%
% Givens from earlier in Q3: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k =
% 0.5, E = 0 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*.

% Paste here:



%% Question 3f - DC chopper (step-down, step-up)
% *Q3f* Calculate the effective input resistance Ri seen by the source,
%
% Givens from earlier in Q3: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k =
% 0.5, E = 0 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*.

% Paste here:



%% Question 3g - DC chopper (step-down, step-up)
% *Q3g* Calculate the value of the load inductance where the current starts to be
% discontinuous.
%
% Givens from earlier in Q3: Vs = 230 V, R = 10 Ohm, L = 10 mH, f = 10 kHz, k =
% 0.5, E = 0 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*. Continuous if I1 > 0
% (prove it with the condition).

% Paste here:



%% Question 3h - four-quadrant converter driving a DC machine
% *Q3h* The power converters can be operated into different quadrants, explain the
% physical meaning of this concept.
%
% Explain bank: *D2 Four-quadrant converter driving a DC machine*.
%
% Answer 3h:
%

%% Question 4 - DC/AC Inverters
% *Q4* A DC/AC single-phase inverter is shown in Figure Q4.
%
% [[FIGURE:Exam_2022_auto_figures/Q4.png]]
%

%% Question 4a - square-wave bridge: output current with R, RL, RLC
% *Q4a* Describe the waveform of the output current when a complemetary gate
% signals are provided to Q1&Q2 and Q3&Q4 resepectively with 50 Hz and 50% duty
% cycle.
%
% Explain bank: *E1 Square-wave bridge: output current with R, RL, RLC*.
%
% Answer 4a:
%

%% Question 4b - three modulation techniques to improve power quality
% *Q4b* Explain the available techniques that can be used to improve the power
% quality of this inverter.
%
% Explain bank: *E2 Three modulation techniques to improve power quality*.
%
% Answer 4b:
%

%% Question 4c - single-phase square-wave inverter
% *Q4c* If R = 5 Ohm and the dc input voltage is Vs = 48 V. Calculate (1) the rms
% output voltage at the fundamental frequency Vo1, (2) the output power Po, (3)
% the average and peak currents of each transistor, (4) the peak reverse blocking
% voltage of each transistor, (5) the average supply current Is, (6) the THD, (7)
% the DF, and (8) the HF and LOH.
%
% Givens to type: R = 5 Ohm, Vs = 48 V.
%
% Formula sheet page: *Single-phase square-wave inverter*. For HF type n = 3 (the
% LOH).

% Paste here:



%% Question 5a - thyristor: basic operation, vs diode, vs transistor
% *Q5a* Explain the basic operation of the thyristors and how are they different
% from normal diodes.
%
% Explain bank: *F1 Thyristor: basic operation, vs diode, vs transistor*.
%
% Answer 5a:
%

%% Question 5b - thyristor turn-on mechanisms
% *Q5b* What are the main mechanisms to turn on a thyristor.
%
% Explain bank: *F2 Thyristor turn-on mechanisms*.
%
% Answer 5b:
%

%% Question 5c - SCR, TRIAC, DIAC, GTO
% *Q5c* Explain the differences between the operation of SCR, TRIAC, DIAC, GTO.
%
% Explain bank: *F3 SCR, TRIAC, DIAC, GTO*.
%
% Answer 5c:
%

%% Question 5d - thyristor protection circuit (L_s, D_m, RC)
% *Q5d* What is the function of the circuit shown in Figure Q5.d, explain its
% operation.
%
% [[FIGURE:Exam_2022_auto_figures/Q5d.png]]
%
% Explain bank: *F4 Thyristor protection circuit (L_s, D_m, RC)*.
%
% Answer 5d:
%

%% Question 5e - controlled rectifier: how different DC levels are produced
% *Q5e* A controlled rectifier is shown in Figure Q5.e, explain how different DC
% voltage levels can be produced.
%
% [[FIGURE:Exam_2022_auto_figures/Q5e.png]]
%
% Explain bank: *F5 Controlled rectifier: how different DC levels are produced*.
%
% Answer 5e:
%

%% Question 5f - controlled rectifier, single-phase
% *Q5f* Plot the output voltage waveform if the firing angle is 30 deg, Vs = 220
% V, L = 0, R = 10 Ohm and E = 0.
%
% Givens to type: Vs = 220 V, L = 0, R = 10 Ohm, E = 0, alpha = 30 deg.
%
% Formula sheet page: *Controlled rectifier, single-phase*. Is Vs rms or peak? (Vm
% = sqrt(2)*Vs.)

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_converter(Vm, R, alpha)


%% Question 6a - cascaded multilevel inverter (5-level, 7-level)
% *Q6a* Explain how you can produce 5-Level inverter using cascaded inverters.
%
% Explain bank: *E3 Cascaded multilevel inverter (5-level, 7-level)*.
%
% Answer 6a:
%

%% Question 6b - multilevel inverters
% *Q6b* For the multi-level inverter shown in Figure Q6.b, Sa1, Sa2, Sa3 and Sa4
% and their complements are switches, plot the gating sequence to achieve 5-Level
% output voltage.
%
% [[FIGURE:Exam_2022_auto_figures/Q6b.png]]
%
% Formula sheet page: *Multilevel inverters*. Not in the text: Vcell. Read it off
% the figure, or write your assumption.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_multilevel(Vcell, levels)


%% Question 6c - controlled rectifier, single-phase
% *Q6c* The controlled rectifier shown in Figure Q6.c is connected to a 220-V,
% 50-Hz supply. The load current Ia is assumed to be continuous with a negligible
% ripple and the turns ratio of the transformer is 2:1. If the delay angle is
% alpha = pi/4, calculate: (1) Vdc, (2) Vrms, (3) HF, (4) DF, and (5) PF
%
% [[FIGURE:Exam_2022_auto_figures/Q6e.png]]
%
% Givens to type: alpha = pi/4, Vs = 220 V, f = 50 Hz, turns ratio = 2:1.
%
% Formula sheet page: *Controlled rectifier, single-phase*. Is Vs rms or peak? (Vm
% = sqrt(2)*Vs.)

% Paste here:



