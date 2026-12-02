%% 62755 Power Electronics - exam 8 Dec 2023 (practice)
% Paper: |Obsidian/Courses/62755 Power Electronics/_Learn/Exam samples/62755 
% Final Exam.pdf|. Keep it open next to this for the figures.
%
% Rules as on the day: 4 hours, all aids, no internet. Tools: the formula sheet 
% |Exam/formulas/power-formulas.html|, the cheat sheet, and the toolkit |Exam/toolkit/|.
%
% Every calculation question has its given numbers typed in below and an empty 
% working block. Explain and plot questions have an answer block for text; sketch 
% the waveforms on paper, or use |T13_waveform_plots| if you want a MATLAB figure.
%
% *Note:* the toolkit templates are pre-filled with the 2023 numbers, and their 
% header comments print the answers. Use them as a check only after your own try.
% The worked solution |Exam Prep/Sample Exam 2023 - Worked.md| comes last.
clear; close all; clc

%% Question 1a - ideal vs practical switch
% *Q1a* Briefly explain the differences between an ideal and a practical switch.
%
% Answer 1a:
%

%% Question 1b - protecting a switch
% *Q1b* Explain how a switch can be protected against 1) high current, 2) high 
% voltage, 3) high temperature.
%
% Answer 1b:
%

%% Question 1c - rms and average of a pulse current
% *Q1c* Peak current Ip = 100 A, pulse width T0 = 10 ms, period T = 20 ms (Figure 
% Q1.c). Calculate I_RMS and I_AVG through the device.
%
% If stuck: formula sheet, waveforms topic; toolkit T01.
Ip = 100;          % A
T0 = 10e-3;        % s
T  = 20e-3;        % s

% Working:


% Answer 1c: I_RMS = ... A, I_AVG = ... A

%% Question 1d - diode reverse recovery
% *Q1d* trr = 6 us, di/dt = 80 A/us, softness factor SF = 0.5. Determine (i) 
% the peak reverse current I_RR, (ii) the storage charge Q_RR, (iii) plot the 
% recovery characteristic, (iv) what is the effect of the reverse recovery time?
%
% If stuck: toolkit T02 block B.
trr   = 6e-6;      % s
didt  = 80e6;      % A/s
SF    = 0.5;       % softness factor tb/ta

% Working:


% Answer 1d: I_RR = ... A, Q_RR = ... C
% (iii) sketch:
% (iv)
%

%% Question 2a - diode rectifier, R load
% *Q2a* The rectifier in Figure Q2.a feeds R = 10 Ohm, Vm = 230 V. Determine 
% (1) efficiency, (2) FF, (3) RF, (4) TUF, (5) PIV of D1, (6) CF of the input 
% current, (7) input PF.
%
% If stuck: formula sheet, single-phase rectifier; toolkit T03.
Vm = 230;          % V, peak
R  = 10;           % Ohm

% Working:


% Answer 2a: eta = ..., FF = ..., RF = ..., TUF = ..., PIV = ... V, CF = ..., PF = ...

%% Question 2b - waveforms
% *Q2b* Explain and plot the diode currents, the output voltage and current waveforms.
%
% Answer 2b:
%

%% Question 2c - smoothing capacitor
% *Q2c* Plot the output voltage waveform when a smoothing capacitor is connected 
% across the load.
%
% Answer 2c:
%

%% Question 2d - three-phase rectifier
% *Q2d* Explain the operation of the three-phase rectifier in Figure Q2.d by plotting 
% the diode currents and the output voltage waveform.
%
% Answer 2d:
%

%% Question 3a - four-quadrant converter
% *Q3a* Explain how the four-quadrant converter can drive an electric machine, 
% and the operation of the machine in each quadrant.
%
% Answer 3a:
%

%% Question 3b - chopper with R-L-E load
% *Q3b* Converter feeding an RL load with back emf (Figure Q3.b). Calculate (i) 
% I1, (ii) I2, (iii) the maximum peak-to-peak ripple, (iv) Ia, (v) Io rms, (vi) 
% Ri, (vii) continuous or discontinuous? Prove it with the condition.
%
% If stuck: formula sheet, DC-DC converters; toolkit T06.
Vs = 220;          % V
R3 = 10;           % Ohm
L3 = 15e-3;        % H
f3 = 50e3;         % Hz
k  = 0.8;          % duty cycle
E  = 20;           % V

% Working:


% Answer 3b: I1 = ... A, I2 = ... A, dI = ... A, Ia = ... A, Io = ... A, Ri = ... Ohm, mode: ...

%% Question 3c - 7-level cascaded inverter
% *Q3c* Explain how you can produce a 7-level inverter using cascaded inverters, 
% and plot the output voltage waveform.
%
% Answer 3c:
%

%% Question 3d - controlled rectifier
% *Q3d* (i) For the controlled rectifier in Figure Q3.d, explain how different 
% DC voltage levels can be produced. (ii) Plot the output voltage for alpha = 
% 45 deg, Vs = 220 V, L = 0, R = 10 Ohm, E = 0.
%
% If stuck: toolkit T11.
alpha = 45;        % deg
Vs3d  = 220;       % V (check on the paper: rms or peak?)
R3d   = 10;        % Ohm

% Working:


% Answer 3d (i):
%
% (ii) sketch, with Vdc = ... V marked:

%% Question 4a - square-wave full bridge
% *Q4a* Describe the output current waveforms when complementary gate signals 
% are given to Q1&Q2 and Q3&Q4, 50 Hz and 50 % duty cycle (Figure Q4.a).
%
% Answer 4a:
%

%% Question 4b - modulation
% *Q4b* Explain three modulation techniques that can improve the power quality 
% of the inverter in Q4a.
%
% Answer 4b:
%

%% Question 4c - full bridge into an RLC load
% *Q4c* R = 10 Ohm, L = 50 mH, C = 200 uF, f0 = 50 Hz, Vs = 230 V. (i) Fourier 
% series of the load current; (ii) Io1 rms; (iii) THD of the load current; (iv) 
% P0 and P01; (v) average supply current Is; (vi) rms and peak current of each transistor.
%
% If stuck: formula sheet, inverters; toolkit T08 block A.
R4 = 10;           % Ohm
L4 = 50e-3;        % H
C4 = 200e-6;       % F
f0 = 50;           % Hz
Vs4 = 230;         % V

% Working:


% Answer 4c: i_o(t) = ..., Io1 = ... A, THD = ... %, P0 = ... W, P01 = ... W, Is = ... A, IQ_rms = ... A, IQ_peak = ... A

%% Question 4d - thyristors
% *Q4d* Explain the basic operation of thyristors and how they differ from normal diodes.
%
% Answer 4d:
%
