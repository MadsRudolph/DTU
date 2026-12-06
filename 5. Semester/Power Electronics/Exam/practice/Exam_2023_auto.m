%% 62755 Power Electronics - exam 8th Dec 2023
% exam2mlx: generated from |62755 Final Exam.pdf|.
% The figures are copied in below each question (also saved in
% |Exam_2023_auto_figures/|). Check every question against the paper itself.
%
% Rules: 4 hours, all aids, no internet.
%
% *The workflow for every calculation:* open the formula sheet page named under
% the question, type the givens into the Givens box, tick what the question asks
% for (plus the plot) in Results, press *Copy ticked as MATLAB*, paste it under
% "Paste here", then *Copy answer line* below it. When everything is pasted:
% save, run |tidy_mlx('Exam_2023_auto.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* write short bullets with the keywords in bold (**like
% this**). The bank |Exam Prep/Explain Answers - 62755.md| has the section named
% under each question, but try yourself first.
clear; close all; clc

%% Question 1a - ideal vs practical switch
% *Q1a* Briefly explain the differences between ideal and practical switch?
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

%% Question 1c - waveforms, losses, heat sink
% *Q1c* The peak value of the current waveform through a power device as shown in
% Figure Q1.c is IP = 100 A. If To = 10 ms and the period T = 20 ms, calculate the
% rms current IRMS and average current IAVG through the device.
%
% [[FIGURE:Exam_2023_auto_figures/Q1c.png]]
%
% Givens to type: IP = 100 A, To = 10 ms, T = 20 ms.
%
% Formula sheet page: *Waveforms, losses, heat sink*.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_pulse(Ip, T0, T)


%% Question 1d - power diodes and diode circuits
% *Q1d* The reverse recovery time of a diode is trr = 6 us, and the rate of fall
% of the diode current is di/dt = 80 A/us. If the softness factor is SF = 0.5,
% determine and (i) the peak reverse current IRR, (ii) and the storage charge QRR.
% (iii) Plot the diode recovery characteristics using the parameters in Q1.d, Q1.d
% (i) and (ii). (iv) What is the effect of reverse recovery time?
%
% Givens to type: trr = 6 us, di/dt = 80 A/us, SF = 0.5.
%
% Formula sheet page: *Power diodes and diode circuits*.
%
% Explain bank: *B1 Reverse recovery: what it is and its impact*.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_recovery(trr, didt, SF)


%%
% *(iv)* What is the effect of reverse recovery time?
%
% Answer:
%

%% Question 2a - single-phase rectifier, R load
% *Q2a* The rectifier in Figure Q2.a has a purely resistive load of R = 10 Ohm, if
% Vm = 230 V, determine (1) the efficiency, (2) the FF, (3) the RF, (4) the TUF,
% (5) the PIV of diode D1, (6) the CF of the input current, and (7) the input
% power factor PF.
%
% [[FIGURE:Exam_2023_auto_figures/Q2a.png]]
%
% Givens to type: R = 10 Ohm, Vm = 230 V.
%
% Formula sheet page: *Single-phase rectifier, R load*. Check the figure: is Vm a
% peak or an rms value, bridge or centre tap?

% Paste here:



%% Question 2b - single-phase bridge: operation and waveforms
% *Q2b* Explain and plot the diode currents, the output voltage, and current
% waveforms.
%
% Givens from earlier in Q2: R = 10 Ohm, Vm = 230 V.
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
% across the load.
%
% Givens from earlier in Q2: R = 10 Ohm, Vm = 230 V.
%
% Formula sheet page: *Rectifier output filters*. Not in the text: C. Read it off
% the figure, or write your assumption.

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_capfilter(Vm, R, C)


%% Question 2d - three-phase bridge rectifier: operation
% *Q2d* Explain the operation of the three-phase rectifier shown in Figure Q2.d by
% plotting the diode currents and the output voltage wave form.
%
% [[FIGURE:Exam_2023_auto_figures/Q2d.png]]
%
% Givens from earlier in Q2: R = 10 Ohm, Vm = 230 V.
%
% Formula sheet page: *Three-phase and multiphase rectifiers*.
%
% Explain bank: *C4 Three-phase bridge rectifier: operation*.
%
% Answer 2d:
%

% Paste here:


% Plot (uncomment once the givens are pasted above):
% pe_rectifier3(Vm, R)


%% Question 3a - four-quadrant converter driving a DC machine
% *Q3a* Explain how the four-quadrant converter can drive an electric machine,
% explain the operation of the machine in each quadrant.
%
% [[FIGURE:Exam_2023_auto_figures/Q3a.png]]
%
% Explain bank: *D2 Four-quadrant converter driving a DC machine*.
%
% Answer 3a:
%

%% Question 3b - DC chopper (step-down, step-up)
% *Q3b* A converter is feeding an RL load as shown in Figure Q3.b with Vs = 220 V,
% R = 10 Ohm, L = 15 mH, f = 50 kHz, k = 0.8, and E = 20 V. Calculate (i) the
% minimum instantaneous load current I1, (ii) the peak instantaneous load current
% I2, (iii) the maximum peak-to-peak ripple current in the load, (iv) the average
% load current Ia, (v) the rms load current Io, (vi) the effective input
% resistance Ri, and (vii) Is the converter operating in the continuous or
% discontinuous mode, prove that by checking the condition for continuous mode
% operation.
%
% [[FIGURE:Exam_2023_auto_figures/Q3b.png]]
%
% Givens to type: Vs = 220 V, R = 10 Ohm, L = 15 mH, f = 50 kHz, k = 0.8, E = 20
% V.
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
% *Q3c* Explain how you can produce 7-Level inverter using cascaded inverters and
% plot the output voltage waveform.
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
% *Q3d* (i) A controlled rectifier is shown in Figure Q3.d, explain how different
% DC voltage levels can be produced. (ii) Plot the output voltage waveform if the
% firing angle is 45 deg, Vs = 220 V, L = 0, R = 10 Ohm and E = 0.
%
% [[FIGURE:Exam_2023_auto_figures/Q3d.png]]
%
% Givens to type: Vs = 220 V, L = 0, R = 10 Ohm, E = 0, alpha = 45 deg.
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
% *Q4a* Describe the waveforms of the output current when a complemetary gate
% signals are provided to Q1&Q2 and Q3&Q4 resepectively with 50 Hz and 50% duty
% cycle as shown in Figure Q4.a.
%
% [[FIGURE:Exam_2023_auto_figures/Q4a.png]]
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
% *Q4c* The bridge inverter in Figure Q4.a has an RLC load with R = 10 Ohm, L = 50
% mH, and C = 200 uF. The inverter frequency is f0 = 50 Hz and dc input voltage is
% Vs = 230 V. (i) Express the instantaneous load current in Fourier series.
% Calculate (ii) the rms load current at the fundamental frequency Io1, (iii) the
% THD of the load current, (iv) the power absorbed by the load P0 and the
% fundamental power P01, (v) the average current of dc supply Is, and (vi) the rms
% and peak current of each transistor.
%
% Givens to type: R = 10 Ohm, L = 50 mH, C = 200 uF, f0 = 50 Hz, Vs = 230 V.
%
% Formula sheet page: *Single-phase square-wave inverter*.

% Paste here:



%% Question 4d - thyristor: basic operation, vs diode, vs transistor
% *Q4d* Explain the basic operation of the thyristors and how are they different
% from normal diodes.
%
% Explain bank: *F1 Thyristor: basic operation, vs diode, vs transistor*.
%
% Answer 4d:
%

