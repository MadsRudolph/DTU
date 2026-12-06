% exam2mlx 34840
%% 34840 exam - part 1: 34840_Exam_2024_part1 (generated)
% Paper: |/home/mads/DTU/Obsidian/Courses/34840 Fundamentals of Acoustics and
% Noise Control/_Learn/000 - Old exams/34840_Exam_2024_part1.pdf|. Keep it open
% next to this for the figures.
%
% Rules as on the day: 4 hours for parts 1 and 2, all aids, no internet.
%
% *Workflow for every calculation:* open the formula sheet page named under the
% question, type the givens, tick what is asked in Results, *Copy ticked as MATLAB*,
% paste under "Paste here", then *Copy answer line*. When everything is pasted:
% save, run |tidy_mlx('Exam_2024_auto.mlx')| in the Command Window, then Run All.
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
% An acoustic source generates a plane wave that is incident on a porous absorber.
% Two signal frequencies f1=400 Hz and f2=630 Hz are presented one at the time.
% The absorber has an absorption coefficient of 0.9999 at f=f1 0.19 for f=f2. The
% absorber is known to always give a positive reflection coefficient
%
% The source generates plane waves with amplitudes of 0.9Pa at f1 0.4+j0.4 Pa at
% f2
%
%% Q1.1
% *Q1.1* Calculate the sound pressure amplitude at each frequency at a distance to
% the absorber of 0.6 meter.
%
% Formula sheet page: *Plane waves and tubes*.
% Vibrating wall: row "Plane wave from a vibrating wall". Sign of R: hard or
% "water" -> R > 0, soft -> R < 0 (the Not given? line on the page).
% Numbers in the text: 0.6 m, 400 Hz, 630 Hz, 0.9 Pa, 0.4+j0.4 Pa.

% Paste here:

% ac_standing(pi_, R, f, d=d, c=c)

% Answer 1.1:

%% Q1.2
% *Q1.2* Calculate the A weighted sound pressure level in the relevant octave
% bands when the two signal frequencies are played at the same time for a distance
% of 0.6 meter.
%
% Formula sheet page: *Frequency bands and weighting*.
% Different frequencies add as p_rms^2; the same frequency adds as complex
% amplitudes first.
% Numbers in the text: 0.6 m, 400 Hz, 630 Hz, 0.9 Pa, 0.4+j0.4 Pa.

% Paste here:


% Answer 1.2:

%% Problem 2
% (Figure on page 2 of the paper.)
%
% A monopole is driven with a volume velocity of 10^-5 m^3/s at 500 Hz.
%
%% Q2.1
% *Q2.1* Calculate the pressure and particle velocity amplitudes at a radius of
% 0.1m, 0.2m and 0.3m meters.
%
% Formula sheet page: *Point sources*.
% The page uses rms Q_v: give amplitude/sqrt(2) for rms results, or the amplitude
% for amplitudes.
% Numbers in the text: 0.1 m, 0.2 m, 0.3 m, 1e-5 m^3/s, 500 Hz, 0.4 m.

% Paste here:


% Answer 2.1:

%%
% Now a second monopole is placed at a distance of 0.4 meter from the first one
% and driven at the same frequency and volume velocity but in anti-phase.
%
%% Q2.2
% *Q2.2* Calculate the total rms sound pressure, total rms particle velocity and
% the intensity on the line between the two sources at a distance of 0.1m, 0.2m
% and 0.3m from the first monopole.
%
% Formula sheet page: *Two sources*.
% A fully reflecting wall or baffle = in-phase image source at the same distance
% behind it.
% Numbers in the text: 0.1 m, 0.2 m, 0.3 m, 1e-5 m^3/s, 500 Hz, 0.4 m.

% Paste here:

% ac_twosource(L1, L2, dr, f=f, c=c)  % or ac_floor(h, f=f, c=c)

% Answer 2.2:

