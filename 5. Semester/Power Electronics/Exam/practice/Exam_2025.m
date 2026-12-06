%% 62755 Power Electronics - exam 8 Dec 2025 (practice)
% Paper: |Obsidian/Courses/62755 Power Electronics/_Learn/Exam samples/62755
% Exam 2025.pdf|. Keep it open next to this for the figures.
%
% Rules as on the day: 4 hours, all aids, no internet.
%
% *The workflow for every calculation:* open the formula sheet page named under
% the question, type the givens into the Givens box, tick what the question asks
% for (plus the plot) in Results, press *Copy ticked as MATLAB*, paste it under
% "Paste here", then *Copy answer line* below it. When everything is pasted:
% save, run |tidy_mlx('Exam_2025.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* write short bullets with the keywords in bold (**like
% this**). Your notes: |Exam Prep/Sample Exam 2023 - Worked.md| answers the same
% explain questions, but try yourself first.
clear; close all; clc

%% Question 1a - ideal vs practical switch
% *Q1a* Briefly explain the differences between an ideal and a practical switch.
%
% Answer 1a:
%

%% Question 1b - protecting a switch
% *Q1b* In power electronics, many semiconductor devices can be used as a switch.
% Explain how a switch can be protected against 1) high current, 2) high voltage,
% 3) high temperature.
%
% Answer 1b:
%

%% Question 1c - choosing a switch for a DC/DC converter (new)
% *Q1c* You are asked to select a switch to be used in a DC/DC converter. What
% are the specifications that are important so that the switch will perform the
% required functions?
%
% Hint: think of what the switch must survive (voltage, current, heat) and what
% it must do (how fast, how lossy, how it is driven). Topic 1 in Obsidian.
%
% Answer 1c:
%

%% Question 1d - the drive circuit (new)
% *Q1d* What are the main functions of the drive circuit?
%
% Hint: Topic 1, gate/base drive and isolation. Search the formula sheet or
% Omnisearch for "drive".
%
% Answer 1d:
%

%% Question 1e - diode reverse recovery
% *Q1e* trr = 8 us, di/dt = 70 A/us, softness factor SF = 0.5. Determine (i)
% the peak reverse current I_RR, (ii) the storage charge Q_RR, (iii) plot the
% diode recovery characteristic, (iv) what is the impact of the reverse recovery
% time?
%
% Formula sheet page: *Power diodes and diode circuits* (Reverse recovery group).

% Paste here:


%%
% *(iv)* Impact of the reverse recovery time:
%

%% Question 2a - diode rectifier, R load
% *Q2a* The rectifier in Figure Q2.a has a purely resistive load of R = 20 Ohm,
% Vm = 100 V. Determine (1) the efficiency, (2) FF, (3) RF, (4) TUF, (5) the
% PIV of D1, (6) the CF of the input current, (7) the input power factor PF.
%
% Formula sheet page: *Single-phase rectifier, R load*. Check the figure: is
% Vm a peak or an rms value?

% Paste here:


%% Question 2b - waveforms
% *Q2b* Explain and plot the diode currents, the output voltage and current
% waveforms.
%
% Answer 2b:
%

% Plot (from the same formula sheet page, or Plot functions):


%% Question 2c - smoothing capacitor (+ new: power factor)
% *Q2c* Plot the output voltage waveform when a smoothing capacitor is connected
% across the load. How does the capacitor affect the input power factor?
%
% Formula sheet page: *Rectifier output filters*. C is not given: write your
% assumption.

% Paste here:


%%
% Effect on the power factor:
%

%% Question 2d - inductor in series with the load (new)
% *Q2d* Plot the output voltage waveform when an inductor is connected in series
% with the load.
%
% Formula sheet page: *Single-phase bridge, RL + E load* (E = 0). L is not
% given: write your assumption. Think about what the inductor does to i_o and
% whether v_o itself changes.

% Paste here:


%%
% Answer 2d:
%

%% Question 2e - three-phase rectifier
% *Q2e* Explain the operation of the three-phase rectifier in Figure Q2.e by
% plotting the diode currents and the output voltage waveform.
%
% Formula sheet page: *Three-phase and multiphase rectifiers*. No numbers given:
% write your assumption.
%
% Answer 2e:
%

% Plot:


%% Question 3a - four-quadrant converter
% *Q3a* Explain how the four-quadrant converter can drive a DC machine and explain
% the operation of the machine in each quadrant.
%
% Answer 3a:
%

%% Question 3b - chopper with R-L-E load
% *Q3b* Vs = 220 V, R = 15 Ohm, L = 15 mH, f = 5 kHz, k = 0.4, E = 20 V. Calculate
% (i) I1, (ii) I2, (iii) the maximum peak-to-peak ripple, (iv) Ia, (v) Io rms,
% (vi) Ri, (vii) continuous or discontinuous? Prove it with the condition.
%
% Formula sheet page: *DC chopper (step-down, step-up)*.

% Paste here:


%%
% *(vii)*
%

%% Question 3c - 5-level cascaded inverter
% *Q3c* Explain how you can produce a 5-level inverter using cascaded inverters
% and plot the output voltage waveform.
%
% Formula sheet page: *Multilevel inverters*. Cell voltage not given: write your
% assumption.
%
% Answer 3c:
%

% Paste here:


%% Question 3d - controlled rectifier
% *Q3d* (i) For the controlled rectifier in Figure Q3.d, explain how different
% DC voltage levels can be produced. (ii) Plot the output voltage waveform for
% alpha = 30 deg, Vs = 220 V, L = 0, R = 10 Ohm, E = 0.
%
% Answer 3d (i):
%
% Formula sheet page for (ii): *Controlled rectifier, single-phase*. Is 220 V
% rms or peak?

% Paste here:


%% Question 4a - square-wave bridge
% *Q4a* Describe the waveforms of the output current when complementary gate signals
% are provided to Q1&Q2 and Q3&Q4, 50 Hz and 50 % duty cycle (Figure Q4.a).
%
% Note: Figure Q4.a is a *half bridge* with a split dc link this time (C1, C2,
% midpoint 0).
%
% Answer 4a:
%

%% Question 4b - modulation
% *Q4b* Explain three modulation techniques that can improve the power quality
% of the inverter in Q4a.
%
% Answer 4b:
%

%% Question 4c - half-bridge inverter, R load (new numbers, new quantities)
% *Q4c* Half-bridge inverter, R = 5 Ohm, Vs = 96 V. Determine (a) Vo1, (b) Po,
% (c) the average and peak current of each transistor, (d) the peak reverse blocking
% voltage V_BR of each transistor, (e) the average supply current Is, (f) the
% THD, (g) the DF, (h) the HF and the LOH.
%
% Formula sheet page: *Single-phase square-wave inverter*. Half bridge means
% n_b = 1. LOH, HF_3 and DF_3 appear on their own (no n to type).

% Paste here:


%% Question 4d - thyristors
% *Q4d* Explain the basic operation of thyristors and how they differ from normal
% diodes and transistors.
%
% Answer 4d:
%
