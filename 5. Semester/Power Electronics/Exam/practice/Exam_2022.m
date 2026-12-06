%% 62755 Power Electronics - exam 9 Dec 2022 (practice)
% Paper: |Obsidian/Courses/62755 Power Electronics/_Learn/Exam samples/Exam62755-9-912-2022.pdf|.
% Keep it open next to this for the figures. *Six* questions this year (20 % each).
%
% Rules as on the day: 4 hours, all aids, no internet.
%
% *Calculations:* open the formula sheet page named under the question, type
% the givens into the Givens box, tick what is asked (plus the plot) in Results,
% *Copy ticked as MATLAB*, paste under "Paste here", then *Copy answer line* below
% it.
%
% *Explain questions:* write short bullets with **bold** keywords. The bank
% |Exam Prep/Explain Answers - 62755.md| has a model answer for each (the code
% in brackets, e.g. [A1]); try yourself first, then compare.
%
% When done: save, |tidy_mlx('Exam_2022.mlx')|, Run All.
clear; close all; clc

%% Question 1a - ideal vs practical switch
% *Q1a* Explain the differences between an ideal and a practical switch.
%
% Answer 1a: [bank A1]
%

%% Question 1b - protecting a switch
% *Q1b* In power electronics many semiconductor devices can be used as a switch.
% Explain how a switch can be protected against 1) high current, 2) high voltage,
% 3) high temperature.
%
% Answer 1b: [bank A2]
%

%% Question 1c - silicon vs silicon carbide
% *Q1c* Explain the main differences between silicon and silicon carbide semiconductor
% devices.
%
% Answer 1c: [bank A5]
%

%% Question 1d - diode characteristic, Von and Ron
% *Q1d* The diode current is I = Is (exp(V/(n VT)) - 1). Assume n = 1, Is = 1e-15
% A, VT = 25 mV. Fill the table for V = 0, 0.2, 0.4, 0.6, 0.8, 1 V, plot the current-voltage
% characteristic and determine Von and Ron.
%
% Formula sheet page: *Power diodes and diode circuits* (Shockley group). For
% the table and the plot you need a vector V = 0:0.2:1 and one line of MATLAB.
% Von and Ron: a straight line through two points of the curve; write which two
% you pick.

% Your work:


% Answer 1d: Von = ... V, Ron = ... Ohm

%% Question 1e - diode recovery time
% *Q1e* Explain what is meant by diode recovery time and why it is important.
%
% Answer 1e: [bank B1]
%

%% Question 2a - bridge with R only
% *Q2a* Single-phase full-bridge diode rectifier (Figure Q2). Vs = 230 V at 50
% Hz. Describe the output current and output voltage waveforms if L = 0 and Vx
% = 0.
%
% Formula sheet page: *Single-phase rectifier, R load*. The figure gives R =
% 2.5 Ohm (check). Is 230 V rms or peak? Answer: [bank C1]

% Paste here:


%% Question 2b - diode currents
% *Q2b* Plot the current waveforms in D1, D2, D3 and D4.
%
% Answer 2b:
%

% Plot:


%% Question 2c - steady-state current at wt = 0 (R-L-E load)
% *Q2c* Determine the steady-state load current I0 at wt = 0.
%
% Formula sheet page: *Single-phase bridge, RL + E load*. Values from Figure
% Q2: R = 2.5 Ohm, L = 6.5 mH, Vx = E = 10 V. Check continuity too.

% Paste here:


%% Question 2d - PIV
% *Q2d* Determine the PIV of the diodes.
%
% Answer 2d:
%

%% Question 2e - highly inductive load (motor)
% *Q2e* Explain the output voltage and current waveforms when R, L and Vx are
% replaced by a highly inductive load, for example a motor.
%
% Answer 2e: [bank C3]
%

%% Question 2f - impact of load inductance, Vx, source inductance
% *Q2f* Explain the impact of the following on the rectifier performance: a)
% load inductance, b) Vx, c) source inductance.
%
% Answer 2f: [bank C5]
%

%% Question 3a - DC-DC converter principle
% *Q3a* Explain the basic principle of DC-DC converters with the aid of a circuit
% diagram and waveforms.
%
% Answer 3a: [bank D1]
%

%% Question 3b-g - chopper with RL load
% *Q3* Converter feeding an RL load (Figure Q3): Vs = 230 V, R = 10 Ohm, L =
% 10 mH, f = 10 kHz, k = 0.5, E = 0 V. Calculate (b) the minimum instantaneous
% load current I1, (c) the peak instantaneous load current I2, (d) the maximum
% peak-to-peak ripple, (e) the average load current Ia, (f) the effective input
% resistance Ri, (g) the load inductance where the current starts to be discontinuous.
%
% Formula sheet page: *DC chopper (step-down, step-up)*. Part (g) is a trap
% with E = 0: look at the continuity condition and think about what it gives
% for E = 0 before you type anything.

% Paste here:


%%
% *(g)*
%

%% Question 3h - quadrants
% *Q3h* Power converters can operate in different quadrants; explain the physical
% meaning of this concept.
%
% Answer 3h: [bank D2]
%

%% Question 4a - square-wave bridge
% *Q4a* Describe the output current waveform when complementary gate signals
% are given to Q1&Q2 and Q3&Q4, 50 Hz and 50 % duty cycle (Figure Q4).
%
% Answer 4a: [bank E1]
%

%% Question 4b - power quality
% *Q4b* Explain the available techniques that can be used to improve the power
% quality of this inverter.
%
% Answer 4b: [bank E2]
%

%% Question 4c - square-wave inverter, R load
% *Q4c* R = 5 Ohm, Vs = 48 V. Calculate (1) Vo1, (2) Po, (3) the average and
% peak current of each transistor, (4) the peak reverse blocking voltage of each
% transistor, (5) the average supply current Is, (6) the THD, (7) the DF, (8)
% the HF and LOH.
%
% Formula sheet page: *Single-phase square-wave inverter*. Look at Figure Q4: full
% bridge (n_b = 2) or half bridge (n_b = 1)? Write the assumption. LOH, HF_3 and DF_3
% appear on their own (no n to type).

% Paste here:


%% Question 5a - thyristor basics
% *Q5a* Explain the basic operation of thyristors and how they differ from normal
% diodes.
%
% Answer 5a: [bank F1]
%

%% Question 5b - turn-on mechanisms
% *Q5b* What are the main mechanisms to turn on a thyristor?
%
% Answer 5b: [bank F2]
%

%% Question 5c - SCR, TRIAC, DIAC, GTO
% *Q5c* Explain the differences between the operation of SCR, TRIAC, DIAC, GTO.
%
% Answer 5c: [bank F3]
%

%% Question 5d - the circuit in Figure Q5.d
% *Q5d* What is the function of the circuit in Figure Q5.d? Explain its operation.
%
% Answer 5d: [bank F4]
%

%% Question 5e - DC levels of a controlled rectifier
% *Q5e* For the controlled rectifier in Figure Q5.e, explain how different DC
% voltage levels can be produced.
%
% Answer 5e: [bank F5]
%

%% Question 5f - plot at alpha = 30 deg
% *Q5f* Plot the output voltage waveform if the firing angle is 30 deg, Vs =
% 220 V, L = 0, R = 10 Ohm, E = 0.
%
% Formula sheet page: *Controlled rectifier, single-phase*. Is 220 V rms or
% peak?

% Paste here:


%% Question 6a - 5-level cascaded inverter
% *Q6a* Explain how you can produce a 5-level inverter using cascaded inverters.
%
% Answer 6a: [bank E3]
%

% Plot (optional):


%% Question 6b - gating sequence of the 5-level diode-clamped leg
% *Q6b* For the multilevel inverter in Figure Q6.b (switches Sa1-Sa4 and their
% complements), plot the gating sequence to achieve a 5-level output voltage.
%
% Hint: Topic 6 §8.1 (switching table and the rules: four switches always on,
% complementary pairs). [bank E4]
%
% Answer 6b:
%

%% Question 6c - full converter, ripple-free current
% *Q6c* The controlled rectifier in Figure Q6.c is fed from a 220 V, 50 Hz supply
% through a 2:1 transformer. The load current Ia is continuous with negligible
% ripple, alpha = pi/4. Calculate (1) Vdc, (2) Vrms, (3) HF, (4) DF, (5) PF.
%
% Formula sheet page: *Controlled rectifier, single-phase* (Supply group: primary
% voltage and turns ratio). Write which way round you read 2:1. 
% I_a is not given: type I_a = 1 (HF, DF and PF do not depend on it).

% Paste here:

