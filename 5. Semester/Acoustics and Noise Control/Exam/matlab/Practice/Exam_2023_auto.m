% exam2mlx 34840
%% 34840 exam - part 1: 34840_exam_2023_part1 (generated)
% Paper: |/home/mads/DTU/Obsidian/Courses/34840 Fundamentals of Acoustics and
% Noise Control/_Learn/000 - Old exams/34840_exam_2023_part1.pdf|. Keep it open
% next to this for the figures.
%
% Rules as on the day: 4 hours for parts 1 and 2, all aids, no internet.
%
% *Workflow for every calculation:* open the formula sheet page named under the
% question, type the givens, tick what is asked in Results, *Copy ticked as MATLAB*,
% paste under "Paste here", then *Copy answer line*. When everything is pasted:
% save, run |tidy_mlx('Exam_2023_auto.mlx')| in the Command Window, then Run All.
%
% *Explain questions:* bullets with the keywords in bold. Bank: |Exam Prep/Explain
% Answers - 34840.md| (E1-E8).
%
% Hints below come from keyword matching: check them against the paper.
%
% *Constants from the paper:* For the calculations use speed of sound in air of
% 343 m/s and density of air of 1.2 kg/m^3
clear; close all; clc

c = 343;     % m/s, speed of sound (check the cover line above)
rho = 1.2;   % kg/m^3, density of air

%% Problem 1
% (Figure on page 1 of the paper.)
%
% The end wall of a long tunnel is vibrating uniformly with a frequency of 240 Hz
% and a velocity amplitude of 1 mm/s. At the other end of the tunnel (l=20m) a
% large porous absorber is placed. It can be assumed that the porous absorber has
% an absorption coefficient of 1 at 240 Hz.
%
%% Q1.1
% *Q1.1* Describe the characteristics of the sound field that the vibrating wall
% generates in the tunnel and calculate the sound pressure level at 8 m distance
% from the vibrating wall.
%
% Explain: bank E2 (Plane progressive wave in a tube).
% Formula sheet page: *Plane waves and tubes*.
% Vibrating wall: row "Plane wave from a vibrating wall". Sign of R: hard or
% "water" -> R > 0, soft -> R < 0 (the Not given? line on the page).
% Numbers in the text: 8 m, 240 Hz, 1 mm/s, 20 m.
%
% Answer 1.1 (describe):
%

% Paste here:

% ac_standing(pi_, R, f, d=d, c=c)

% Answer 1.1:

%%
% Now due to a water leak the porous absorber is completely soaked in water, and
% in the following it can be assumed to have the acoustic properties of water.
%
%% Q1.2
% *Q1.2* Describe the characteristics of the sound field in the new conditions and
% calculate the sound pressure level at 8 m distance from the vibrating wall.
%
% Explain: bank E3 (Standing wave in a tube with a hard end).
% Formula sheet page: *Plane waves and tubes*.
% Vibrating wall: row "Plane wave from a vibrating wall". Sign of R: hard or
% "water" -> R > 0, soft -> R < 0 (the Not given? line on the page).
% Numbers in the text: 8 m, 240 Hz, 1 mm/s, 20 m.
%
% Answer 1.2 (describe):
%

% Paste here:

% ac_standing(pi_, R, f, d=d, c=c)

% Answer 1.2:

%% Problem 2
% Here we consider two cello strings tuned to two different frequencies, and how
% they radiate at their fundamental frequencies as well as the first 2 harmonics
% (x2, x3).
%
% When analysing the pressure generated from each string the following pressure
% amplitudes have been found:
%
%   f1=334 Hz                         2*f1                               3*f1
%
%   0.1 Pa                            j0.001 Pa                          0.04 Pa
%
%   f2=501 Hz                         2*f2                               3*f2
%
%   0.2 Pa                            0.05 Pa                            j0.02 Pa
%
%% Q2.1
% *Q2.1* Calculate the rms sound pressures in the 125, 250, 500, 1000, and 2000 Hz
% octave bands when the two strings are played simultaneously.
%
% Formula sheet page: *Frequency bands and weighting*.
% Different frequencies add as p_rms^2; the same frequency adds as complex
% amplitudes first.
% Numbers in the text: 2000 Hz, 334 Hz, 0.1 Pa, j0.001 Pa, 0.04 Pa, 501 Hz, 0.2
% Pa, 0.05 Pa, j0.02 Pa.

% Paste here:


% Answer 2.1:

%% Q2.2
% *Q2.2* Now describe what happens to the calculated octave band pressures if one
% of the strings go slightly out of tune, i.e. the fundamental frequency drops by
% 1%, and calculate the corresponding SPL values pr octave band.
%
% Explain: bank E4 (Coherent or incoherent adding in a band).
% Formula sheet page: *Frequency bands and weighting*.
% Different frequencies add as p_rms^2; the same frequency adds as complex
% amplitudes first.
% Numbers in the text: 1 %, 334 Hz, 0.1 Pa, j0.001 Pa, 0.04 Pa, 501 Hz, 0.2 Pa,
% 0.05 Pa, j0.02 Pa.
%
% Answer 2.2 (describe):
%

% Paste here:


% Answer 2.2:

%% Problem 3
% A monopole is placed 2 m from a fully reflecting infinite baffle.
%
%% Q3.1
% *Q3.1* Calculate the radiated sound power at 20 Hz, 200 Hz and 2 kHz when the
% monopole is driven with a volume velocity of 3 x 10^-3 m^3/s, 4 x 10^-4 m^3/s
% and 5 x 10^-5 m^3/s respectively.
%
% Formula sheet page: *Point sources*.
% The page uses rms Q_v: give amplitude/sqrt(2) for rms results, or the amplitude
% for amplitudes.
% Near a wall or baffle: also *Two sources*, row "Monopole above a hard floor" (h
% = distance to it).
% Numbers in the text: 20 Hz, 200 Hz, 2 kHz, 3e-3 m^3/s, 4e-4 m^3/s, 5e-5 m^3/s, 2
% m.

% Paste here:


% Answer 3.1:

%%
% Now the monopole is driven at 200 Hz, again with a volume velocity of 4 x 10^-4
% m^3/s, and we are interested in the sound field on the line from the source to
% the baffle that is perpendicular to the baffle surface as shown in the figure:
%
%% Q3.2
% *Q3.2* Calculate the sound intensity for the positions on the dashed line with a
% distance of 0 m , 0.5 m and 1 m to the baffle.
%
% Formula sheet page: *Two sources*.
% A fully reflecting wall or baffle = in-phase image source at the same distance
% behind it.
% Numbers in the text: 0 m, 0.5 m, 1 m, 2 m, 200 Hz, 4e-4 m^3/s.

% Paste here:

% ac_twosource(L1, L2, dr, f=f, c=c)  % or ac_floor(h, f=f, c=c)

% Answer 3.2:

