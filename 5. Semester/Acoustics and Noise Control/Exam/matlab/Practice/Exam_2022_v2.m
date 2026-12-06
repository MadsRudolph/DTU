%% 34840 exam 12 Dec 2022 - part 1 (practice, v2)
% Paper: |_Learn/000 - Old exams/34840_Exam_2022_part1.pdf|. Solution:
% |Exercises/34840_Exam_2022_part1_solution.pdf| and |Exam Prep/Old Exams
% 2022-2024 - Worked.md|. Try first, check after.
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
% |tidy_mlx('Exam_2022_v2.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* short bullets with the keywords in bold. Bank:
% |Exam Prep/Explain Answers - 34840.md| (codes E1-E8). Try first, then compare.
clear; close all; clc

%% Problem 1 - loudspeaker in an infinite baffle
% *Q1.1* A loudspeaker with Re = 5 ohm, B = 1 T, voice coil wire l = 2 m, moving
% mass M = 10 g, suspension stiffness K = 1500 N/m, total damping Rt = 2.5 Ns/m
% and radius a = 6 cm is placed on an infinite baffle and driven with 4 V rms at
% 200 Hz. Find the volume velocity, the sound pressure amplitude at 5 m and the
% radiated sound power.
%
% Formula sheet page: *Loudspeakers* (rows: mechanical impedance, volume
% velocity from the voltage, pressure from the volume velocity, radiated power,
% size vs wavelength).
% Givens to type: a = 0.06, Bl = 1*2, Re = 5, M = 0.010, K = 1500, Rt = 2.5,
% f = 200, eg = 4*sqrt(2) (the AMPLITUDE: the question asks for amplitudes),
% Om = 2*pi (infinite baffle), r = 5.
% The radiated power row assumes rms: with the amplitude it shows twice the
% power (4.2 mW). Take W from a second pass with eg = 4, or halve it (2.1 mW).
% Check ka < 1 (then the baffled driver is a monopole on a rigid plane).
% "Total damping": use Rt as given, say so in one line (bank E8).

% Paste here:


% Answer 1.1:

%% Problem 2 - two sources in octave bands
% *Q2.1* Two sources have these complex pressure amplitudes:
%   #1: 400 Hz 0.1 Pa, 800 Hz 0.02 Pa, 1200 Hz 0.01 Pa
%   #2: 600 Hz j0.05 Pa, 900 Hz j0.03 Pa, 1200 Hz j0.01 Pa, 1500 Hz j0.006 Pa
% Calculate the SPL in the 250, 500, 1000 and 2000 Hz octave bands with both
% sources on.
%
% Formula sheet page: *Frequency bands and weighting* (band edges: type fc and
% b = 1) and the *Quick tables* page (octave band edges). The sum is plain
% MATLAB: different frequencies add as p_rms^2; the two 1200 Hz components add
% as complex amplitudes first (bank E4). Toolkit if stuck: T04.
f  = [400 800 1200 600 900 1200 1500];            % Hz
pa = [0.1 0.02 0.01 0.05j 0.03j 0.01j 0.006j];    % Pa, complex amplitudes

% Working:


% Answer 2.1:

%% Problem 3 - two in-phase monopoles 4 m apart
% *Q3.1* Explain in words under which conditions complete cancellation between
% the two sources can occur at some point between them.
%
% Bank: E1.
%
% Answer 3.1:
%

%%
% The sources are driven in phase and have a flat pressure spectrum. At x = xc
% the pressure cancels completely at certain frequencies.
%
% *Q3.2* The lowest cancellation frequency is 500 Hz. Which other frequencies
% also cancel?
%
% Formula sheet page: *Two sources* (phase from path difference). Type dr and
% find where dphi = 180, 540, ... Hint: odd multiples.

% Paste here:


% Answer 3.2:

%%
% *Q3.3* Find the position of the cancellation xc and the relative difference
% in level of the two sources. (If not answered: assume monopole 2 is 10 %
% louder, a = 1.1.)
%
% Formula sheet page: *Two sources*. dr = 2*(xc - 2) = lambda/2 at 500 Hz, then
% |Q1|/|Q2| = xc/(4 - xc) from the 1/r law (the *Point sources* distance law
% gives the dB).

% Paste here:


% Answer 3.3:

%%
% *Q3.4* Calculate the intensity at the midpoint when the SPL there is 80 dB.
%
% Formula sheet page: *Levels and waves* (p_rms from 80 dB). At the midpoint
% both waves are in phase (rms pressures add) and travel in opposite directions
% (intensities subtract): I = (p1^2 - p2^2)/(rho*c). Toolkit if stuck: T07.

% Working:


% Answer 3.4:
