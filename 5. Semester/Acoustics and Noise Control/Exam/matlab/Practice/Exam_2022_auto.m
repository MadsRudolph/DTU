% exam2mlx 34840
%% 34840 exam - part 1: 34840_Exam_2022_part1 (generated)
% Paper: |/home/mads/DTU/Obsidian/Courses/34840 Fundamentals of Acoustics and
% Noise Control/_Learn/000 - Old exams/34840_Exam_2022_part1.pdf|. Keep it open
% next to this for the figures.
%
% Rules as on the day: 4 hours for parts 1 and 2, all aids, no internet.
%
% *Workflow for every calculation:* open the formula sheet page named under the
% question, type the givens, tick what is asked in Results, *Copy ticked as MATLAB*,
% paste under "Paste here", then *Copy answer line*. When everything is pasted:
% save, run |tidy_mlx('Exam_2022_auto.mlx')| in the Command Window, then Run All.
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
% A loudspeaker with DC resistance (Re) of 5 ohm, magnetic flux density (B) of 1
% T, length of voice coil wire (l) of 2 m, moving mass (M) of 10 gram, suspension
% stiffness (K) of 1500 N/m, total damping coefficient (Rt) of 2.5 Ns/m and radius
% (a) of 6 cm, is placed on an infinite baffle and driven with a rms voltage of 4
% V at 200 Hz.
%
%% Q1.1
% *Q1.1* Find the volume velocity of the loudspeaker, the sound pressure amplitude
% at a distance of 5 meters and the sound power radiated from the loudspeaker.
%
% Formula sheet page: *Loudspeakers*.
% Infinite baffle -> Om = 2*pi; "total damping" Rt as given (say so).
% Numbers in the text: 5 m, 5 ohm, 1 T, 2 m, 10 gram, 1500 N/m, 2.5 Ns/m, 6 cm, 4
% V, 200 Hz.

% Paste here:

% ac_directivity(ka)

% Answer 1.1:

%% Problem 2
% The frequency content of two acoustic sources and their complex pressure
% amplitude has been measured to the values shown in the table below:
%
%   Source           400 Hz        600 Hz         800 Hz          900 Hz          1200 Hz     1500 Hz
%
%   #1             0.1 Pa                       0.02 Pa                          0.01 Pa
%
%   #2                          j0.05 Pa                       j0.03 Pa         j0.01 Pa     j0.006
%
%% Q2.1
% *Q2.1* Calculate the sound pressure level in the 250 Hz, 500 Hz, 1000 Hz and
% 2000 Hz octave bands when both sources are active.
%
% Formula sheet page: *Frequency bands and weighting*.
% Different frequencies add as p_rms^2; the same frequency adds as complex
% amplitudes first.
% Numbers in the text: 250 Hz, 500 Hz, 1000 Hz, 2000 Hz, 400 Hz, 600 Hz, 800 Hz,
% 900 Hz, 1200 Hz, 1500 Hz, 0.1 Pa, 0.02 Pa, 0.01 Pa, j0.05 Pa, j0.03 Pa, j0.01
% Pa.

% Paste here:


% Answer 2.1:

%% Problem 3
% (Figure on page 2 of the paper.)
%
% Two monopoles in free space are driven at the same frequency. In the following
% only the pressure on a line connecting the two source is considered.
%
%% Q3.1
% *Q3.1* Explain in words under which conditions complete cancellation between the
% two sources can occur at some point between the sources.
%
% Explain: bank E1 (Complete cancellation between two sources).
%
% Answer 3.1 (describe):
%

%%
% In the following it can be assumed that the two sources are driven in phase. The
% monopoles are also known to produce a flat pressure spectrum, ie. pressure does
% not depend on frequency. However at the position x=xc complete destructive
% interference is observed at specific frequencies (i.e. a pressure amplitude of 0
% Pa).
%
%% Q3.2
% *Q3.2* The lowest frequency where the cancellation happens is 500 Hz. Determine
% the other frequencies where the cancellation also happens.
%
% Formula sheet page: *Two sources*.
% A fully reflecting wall or baffle = in-phase image source at the same distance
% behind it.
% Numbers in the text: 500 Hz, 0 Pa, 10 %.

% Paste here:

% ac_twosource(L1, L2, dr, f=f, c=c)  % or ac_floor(h, f=f, c=c)

% Answer 3.2:

%% Q3.3
% *Q3.3* Find the position of the cancellation, xc and the relative difference in
% level from the two sources
%
% Formula sheet page: *Two sources*.
% A fully reflecting wall or baffle = in-phase image source at the same distance
% behind it.
% Numbers in the text: 0 Pa, 10 %.

% Paste here:

% ac_twosource(L1, L2, dr, f=f, c=c)  % or ac_floor(h, f=f, c=c)

% Answer 3.3:

%%
% In the following, if question 3.3 has not been answered you can assume that
% monopole 2 is 10% louder than monopole 1.
%
%% Q3.4
% *Q3.4* Calculate the intensity in the sound field at the midpoint between them,
% when the sound pressure level there can be measured to 80 dB SPL.
%
% Formula sheet page: *Levels and waves*.
% Numbers in the text: 80 dB, 0 Pa, 10 %.

% Paste here:


% Answer 3.4:

