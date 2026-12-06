%% 34840 exam 11 Dec 2023 - part 1 (practice, v2)
% Paper: |_Learn/000 - Old exams/34840_exam_2023_part1.pdf|. Solution:
% |Exercises/34840_Exam_2023_part1_Solution.pdf| and |Exam Prep/Old Exams
% 2022-2024 - Worked.md| (the official 2023 numbers have slips: use the worked note).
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
% |tidy_mlx('Exam_2023_v2.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* short bullets with the keywords in bold. Bank:
% |Exam Prep/Explain Answers - 34840.md| (codes E1-E8). Try first, then compare.
clear; close all; clc

%% Problem 1 - vibrating end wall of a tunnel
% The end wall of a long tunnel vibrates uniformly at 240 Hz with a velocity
% amplitude of 1 mm/s. At the other end (l = 20 m) a large porous absorber with
% absorption coefficient 1 at 240 Hz.
%
% *Q1.1* Describe the sound field the wall generates in the tunnel and calculate
% the SPL 8 m from the vibrating wall.
%
% Describe: bank E2.
% Formula sheet page: *Plane waves and tubes*, row "Plane wave from a vibrating
% wall" (type uw = 1e-3), then *Levels and waves* for the level (rms =
% amplitude/sqrt(2)).
%
% Answer 1.1 (describe):
%

% Paste here:


% Answer 1.1:

%% Q1.2 - absorber soaked in water
% The absorber is soaked and can be assumed to have the acoustic properties of
% water.
%
% *Q1.2* Describe the sound field in the new conditions and calculate the SPL 8 m
% from the vibrating wall.
%
% Describe: bank E3 (+ E7: this one sits on a resonance).
% Formula sheet page: *Plane waves and tubes*: type rhoW = 1000, cW = 1480 to get
% Z and R. The standing wave driven by the wall velocity is not one row: with
% x = 0 at the water, p = 2*pi_*cos(k*x), u = 2j*pi_/(rho*c)*sin(-k*x), and
% u(-20) = 1e-3 fixes pi_. Toolkit if stuck: T02_tube_driven_end.

% Paste here:


% Working:


% Answer 1.2:

%% Problem 2 - two cello strings
% String 1: f1 = 334 Hz 0.1 Pa, 2*f1 j0.001 Pa, 3*f1 0.04 Pa.
% String 2: f2 = 501 Hz 0.2 Pa, 2*f2 0.05 Pa, 3*f2 j0.02 Pa.
%
% *Q2.1* Calculate the rms sound pressures in the 125, 250, 500, 1000 and 2000 Hz
% octave bands when both strings play.
%
% Formula sheet page: *Frequency bands and weighting* / *Quick tables* (octave
% edges). Two components are both at 1002 Hz: add those as complex amplitudes
% first (bank E4).
f  = [334 668 1002 501 1002 1503];                % Hz
pa = [0.1 0.001j 0.04 0.2 0.05 0.02j];            % Pa, complex amplitudes

% Working:


% Answer 2.1:

%% Q2.2 - one string out of tune
% *Q2.2* Describe what happens to the octave band pressures if one string's
% fundamental drops by 1 %, and calculate the SPL per octave band.
%
% Describe: bank E4.
%
% Answer 2.2 (describe):
%

% Working:


% Answer 2.2:

%% Problem 3 - monopole 2 m from a fully reflecting baffle
% *Q3.1* Calculate the radiated sound power at 20 Hz, 200 Hz and 2 kHz with
% volume velocities 3e-3, 4e-4 and 5e-5 m^3/s.
%
% Formula sheet page: *Point sources* (power of a monopole; the row uses rms
% Q_v: type Qv = amplitude/sqrt(2)) times the *Two sources* row "Monopole above a
% hard floor" (type h = 2, gives the dB to add). Plot: ac_floor(2, f=200).
% Bank E6 explains the trend. (The official values use rho = 1.18; use 1.2.)

% Paste here:


% Answer 3.1:

%% Q3.2 - intensity on the line to the baffle
% At 200 Hz, again 4e-4 m^3/s: the intensity on the line from the source to the
% baffle, perpendicular to it.
%
% *Q3.2* Calculate the sound intensity at 0 m, 0.5 m and 1 m from the baffle.
%
% Formula sheet page: *Point sources* (pressure of a monopole, once for the
% source at r and once for the image at 4 - r). Then I = (|p1|^2 - |p2|^2)/(2*rho*c)
% with amplitudes (bank E8 for the cross terms).

% Paste here:


% Working:


% Answer 3.2:
