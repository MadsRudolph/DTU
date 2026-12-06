%% 62755 Power Electronics - exam 8th Dec 2025
% exam2mlx: generated from |62755 Exam 2025.pdf|.
% The figures are copied in below each question (also saved in
% |Exam_2025_auto_figures/|). Check every question against the paper itself.
%
% Rules: 4 hours, all aids, no internet.
%
% *The workflow for every calculation:* open the formula sheet page named under
% the question, type the givens into the Givens box, tick what the question asks
% for (plus the plot) in Results, press *Copy ticked as MATLAB*, paste it under
% "Paste here", then *Copy answer line* below it. When everything is pasted:
% save, run |tidy_mlx('Exam_2025_auto.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* write short bullets with the keywords in bold (**like
% this**). The bank |Exam Prep/Explain Answers - 62755.md| has the section named
% under each question, but try yourself first.
clear; close all; clc

%% Question 1a - ideal vs practical switch
% *Q1a* Briefly explain the differences between an ideal and a practical switch.
%
% Explain bank: *A1 Ideal vs practical switch*.
%
% Answer 1a:
%

%% Question 1b - protection against high current, high voltage, high temperature
% *Q1b* In power electronics, many semiconductor devices can be used as a switch.
% Explain how a switch can be protected against 1) high current, 2) high voltage,
% 3) high temperature.
%
% Explain bank: *A2 Protection against high current, high voltage, high
% temperature*.
%
% Answer 1b:
%

%% Question 1c - choosing a switch for a DC/DC converter
% *Q1c* You are asked to select a switch to be used in a DC/DC converter. What are
% the specifications that are important so that the switch will perform the
% required functions?
%
% Explain bank: *A3 Choosing a switch for a DC/DC converter*.
%
% Answer 1c:
%

%% Question 1d - functions of the drive circuit
% *Q1d* What are the main functions of the drive circuit?
%
% Explain bank: *A4 Functions of the drive circuit*.
%
% Answer 1d:
%

%% Question 1e - power diodes and diode circuits
% *Q1e* The reverse recovery time of a diode is trr = 8 us, and the rate of fall
% of the diode current is di/dt = 70 A/us. If the softness factor is SF = 0.5,
% determine and (i) the peak reverse current IRR, (ii) and the storage charge QRR.
% (iii) Plot the diode recovery characteristics using the parameters in Q1.d, Q1.d
% (i) and (ii). (iv) What is the impact of reverse recovery time?
%
% Givens to type: trr = 8 us, di/dt = 70 A/us, SF = 0.5.
%
% Formula sheet page: *Power diodes and diode circuits*.
%
% Explain bank: *B1 Reverse recovery: what it is and its impact*.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_recovery(trr, didt, SF)


%%
% *(iv)* What is the impact of reverse recovery time?
%
% Answer:
%

%% Question 2a - single-phase rectifier, R load
% *Q2a* The rectifier in Figure Q2.a has a purely resistive load of R = 20 Ohm, if
% Vm = 100 V, determine (1) the efficiency, (2) the FF, (3) the RF, (4) the TUF,
% (5) the PIV of diode D1, (6) the CF of the input current, and (7) the input
% power factor PF.
%
% [[FIGURE:Exam_2025_auto_figures/Q2a.png]]
%
% Givens to type: R = 20 Ohm, Vm = 100 V.
%
% Formula sheet page: *Single-phase rectifier, R load*. Check the figure: is Vm a
% peak or an rms value, bridge or centre tap?

% Paste here:



%% Question 2b - single-phase bridge: operation and waveforms
% *Q2b* Explain and plot the diode currents, the output voltage, and current
% waveforms.
%
% Givens from earlier in Q2: R = 20 Ohm, Vm = 100 V.
%
% Formula sheet page: *Single-phase rectifier, R load*. Check the figure: is Vm a
% peak or an rms value, bridge or centre tap?
%
% Explain bank: *C1 Single-phase bridge: operation and waveforms*.
%
% Answer 2b:
%

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_rectifier(Vm, R)


%% Question 2c - rectifier output filters
% *Q2c* Plot the output voltage waveform when a smoothing capacitor is connected
% across the load. How does the capacitor affect the input power factor?
%
% Givens from earlier in Q2: R = 20 Ohm, Vm = 100 V.
%
% Formula sheet page: *Rectifier output filters*. Not in the text: C. Read it off
% the figure, or write your assumption.
%
% Explain bank: *C2 Smoothing capacitor (+ effect on PF)*.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_capfilter(Vm, R, C)

%%
% Answer 2c (explain part):
%

%% Question 2d - single-phase bridge, RL + E load
% *Q2d* Plot the output voltage waveform when an inductor is connected in series
% with the load.
%
% Givens from earlier in Q2: R = 20 Ohm, Vm = 100 V.
%
% Formula sheet page: *Single-phase bridge, RL + E load*. Use E = 0 if there is no
% back-emf. Not in the text: L. Read it off the figure, or write your assumption.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_rectifier_rle(sqrt(2)*Vs, R, L, E)


%% Question 2e - three-phase bridge rectifier: operation
% *Q2e* Explain the operation of the three-phase rectifier shown in Figure Q2.e by
% plotting the diode currents and the output voltage waveform.
%
% [[FIGURE:Exam_2025_auto_figures/Q2e.png]]
%
% Givens from earlier in Q2: R = 20 Ohm, Vm = 100 V.
%
% Formula sheet page: *Three-phase and multiphase rectifiers*.
%
% Explain bank: *C4 Three-phase bridge rectifier: operation*.
%
% Answer 2e:
%

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_rectifier3(Vm, R)


%% Question 3a - four-quadrant converter driving a DC machine
% *Q3a* Explain how the four-quadrant converter can drive a DC machine and explain
% the operation of the machine in each quadrant.
%
% [[FIGURE:Exam_2025_auto_figures/Q3a.png]]
%
% Explain bank: *D2 Four-quadrant converter driving a DC machine*.
%
% Answer 3a:
%

%% Question 3b - DC chopper (step-down, step-up)
% *Q3b* A converter is feeding an RL load as shown in Figure Q3.b with Vs = 220 V,
% R = 15 Ohm, L = 15 mH, f = 5 kHz, k = 0.4, and E = 20 V. Calculate (i) the
% minimum instantaneous load current I1, (ii) the peak instantaneous load current
% I2, (iii) the maximum peak-to-peak ripple current in the load, (iv) the average
% load current Ia, (v) the rms load current Io, (vi) the effective input
% resistance Ri, and (vii) Is the converter operating in the continuous or
% discontinuous mode, prove that by checking the condition for continuous mode
% operation.
%
% [[FIGURE:Exam_2025_auto_figures/Q3b.png]]
%
% Givens to type: Vs = 220 V, R = 15 Ohm, L = 15 mH, f = 5 kHz, k = 0.4, E = 20 V.
%
% Formula sheet page: *DC chopper (step-down, step-up)*. Continuous if I1 > 0
% (prove it with the condition).
%
% Explain bank: *D3 Continuous vs discontinuous current*.

% Paste here:



%%
% *(vii)* Is the converter operating in the continuous or discontinuous mode,
% prove that by checking the condition for continuous mode operation.
%
% Answer:
%

%% Question 3c - cascaded multilevel inverter (5-level, 7-level)
% *Q3c* Explain how you can produce a 5-Level inverter using cascaded inverters
% and plot the output voltage waveform.
%
% Formula sheet page: *Multilevel inverters*. Not in the text: Vcell. Read it off
% the figure, or write your assumption.
%
% Explain bank: *E3 Cascaded multilevel inverter (5-level, 7-level)*.
%
% Answer 3c:
%

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_multilevel(Vcell, levels)


%% Question 3d - controlled rectifier, single-phase
% *Q3d* (i) A controlled rectifier is shown in Figure Q3.d. Explain how different
% DC voltage levels can be produced. (ii) Plot the output voltage waveform if the
% firing angle is 30 deg, Vs = 220 V, L = 0, R = 10 Ohm and E = 0.
%
% [[FIGURE:Exam_2025_auto_figures/Q3d.png]]
%
% Givens to type: Vs = 220 V, L = 0, R = 10 Ohm, E = 0, alpha = 30 deg.
%
% Formula sheet page: *Controlled rectifier, single-phase*. Is Vs rms or peak? (Vm
% = sqrt(2)*Vs.)
%
% Explain bank: *F5 Controlled rectifier: how different DC levels are produced*.
%
% Answer 3d (i):
%

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_converter(Vm, R, alpha)


%% Question 4a - square-wave bridge: output current with R, RL, RLC
% *Q4a* Describe the waveforms of the output current when complementary gate
% signals are provided to Q1&Q2 and Q3&Q4, respectively, with 50 Hz and 50% duty
% cycle as shown in Figure Q4.a.
%
% [[FIGURE:Exam_2025_auto_figures/Q4a.png]]
%
% Explain bank: *E1 Square-wave bridge: output current with R, RL, RLC*.
%
% Answer 4a:
%

%% Question 4b - three modulation techniques to improve power quality
% *Q4b* Explain three of the available modulation techniques that can be used to
% improve the power quality of the inverter in Q4.a.
%
% Explain bank: *E2 Three modulation techniques to improve power quality*.
%
% Answer 4b:
%

%% Question 4c - single-phase square-wave inverter
% *Q4c* The single-phase half-bridge inverter in Figure Q4.a has a resistive load
% of R = 5 Ohm, and the dc input voltage is Vs = 96 V. Determine (a) the rms
% output voltage at the fundamental frequency Vo1, (b) the output power Po, (c)
% the average and peak currents of each transistor, (d) the peak reverse blocking
% voltage VBR of each transistor, (e) the average supply current Is, (f) the THD,
% (g) the DF, and (h) the HF and LOH.
%
% Givens to type: R = 5 Ohm, Vs = 96 V.
%
% Formula sheet page: *Single-phase square-wave inverter*. Half bridge means n_b =
% 1. For HF type n = 3 (the LOH).

% Paste here:



%% Question 4d - thyristor: basic operation, vs diode, vs transistor
% *Q4d* Explain the basic operation of the thyristors and how they are different
% from normal diodes and transistors.
%
% Explain bank: *F1 Thyristor: basic operation, vs diode, vs transistor*.
%
% Answer 4d:
%

