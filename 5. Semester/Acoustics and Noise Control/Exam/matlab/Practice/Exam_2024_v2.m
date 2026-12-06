%% 34840 exam 12 Dec 2024 - part 1 (practice, v2)
% Paper: |_Learn/000 - Old exams/34840_Exam_2024_part1.pdf|. Solution:
% |Exercises/34840_Exam_2024_part1_solution.pdf| and |Exam Prep/Old Exams
% 2022-2024 - Worked.md|.
%
% Rules as on the day: 4 hours for parts 1 and 2, all aids, no internet. Part 1 is
% about 2 hours.
%
% *The workflow for every calculation:* open the formula sheet page named under
% the question (acoustics-formulas.html), type the givens into the Givens box,
% tick what the question asks for (plus a plot if you want one) in Results, press
% *Copy ticked as MATLAB*, paste it under "Paste here", then *Copy answer line*
% under it. Constants: c = 343 m/s, rho = 1.2 kg/m^3 from the cover page (the
% sidebar of the sheet). When everything is pasted: save, run
% |tidy_mlx('Exam_2024_v2.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* short bullets with the keywords in bold. Bank:
% |Exam Prep/Explain Answers - 34840.md| (codes E1-E8). Try first, then compare.
clear; close all; clc

%% Problem 1 - plane wave on a porous absorber
% Two frequencies are presented one at a time: f1 = 400 Hz (alpha = 0.9999,
% incident amplitude 0.9 Pa) and f2 = 630 Hz (alpha = 0.19, incident 0.4 + j0.4
% Pa). The absorber always gives a positive reflection coefficient.
%
% *Q1.1* Calculate the sound pressure amplitude at each frequency 0.6 m from the
% absorber.
%
% Formula sheet page: *Plane waves and tubes*: type alpha, f, d = 0.6 and
% pi_ = |p_i| (0.9, then sqrt(0.4^2 + 0.4^2)); pick R > 0 (the paper says so;
% the other sign shows as "Other solution"). Tick |p(d)|. Plot: tick
% ac_standing (it takes the complex 0.4+0.4j directly). Do the page once per
% frequency.

% Paste here (400 Hz):


% Paste here (630 Hz):


% Answer 1.1:

%% Q1.2 - A-weighted octave band levels
% *Q1.2* Calculate the A-weighted SPL in the relevant octave bands when both
% frequencies play at once, 0.6 m from the absorber.
%
% Formula sheet page: *Frequency bands and weighting* (400 Hz and 630 Hz are both
% in the 500 Hz octave: check the edges) and the A weights from *Quick tables*
% (400 Hz -4.8 dB, 630 Hz -1.9 dB). Different frequencies: add the A-weighted
% p_rms^2.

% Working:


% Answer 1.2:

%% Problem 2 - monopole near field
% A monopole is driven with a volume velocity of 1e-5 m^3/s at 500 Hz.
%
% *Q2.1* Calculate the pressure and particle velocity amplitudes at r = 0.1, 0.2
% and 0.3 m.
%
% Formula sheet page: *Point sources* (pressure of a monopole with the amplitude
% Qv = 1e-5 gives the amplitude; specific impedance magnitude zr gives
% u = p/(rho*c*zr)). The fields take one r at a time: Copy as MATLAB and change
% r to [0.1 0.2 0.3] in the pasted code (the lines are element-wise). Bank E5.

% Paste here:


% Answer 2.1:

%% Q2.2 - two monopoles in anti-phase
% A second monopole 0.4 m from the first, same frequency and volume velocity,
% in anti-phase.
%
% *Q2.2* Calculate the total rms sound pressure, total rms particle velocity and
% the intensity on the line between them at 0.1, 0.2 and 0.3 m from the first
% monopole.
%
% No single row: complex p and u of each source (u along the line, opposite
% signs for the two), add, then I = 0.5*real(p*conj(u)). Toolkit if stuck: T07.
% The worked note has the numbers.

% Working:


% Answer 2.2:
