%% T01 - Average, rms, form factor and crest factor of device currents
% 62755 exam toolkit. Fill in the GIVEN block, run, read the printed lines.
%
% Solves: average and rms of the standard pulses (rectangular, half-sine of
% width T0, triangle, ramp on a pedestal), FF, CF, RF, and the same for ANY
% waveform you can type as a function of t (integral over one period).
%
% Matches: exam 2023 Q1c (pre-filled: Ip = 100 A, T0 = 10 ms, T = 20 ms).
%   Reading A (one half-sine of width T0 per period T): 31.83 A avg, 50.0 A rms.
%   Reading B (the figure as drawn: pulses back to back = full-wave rectified
%   sine): 63.66 A avg, 70.71 A rms. State the assumption on the paper.
% Notes: [[Topic 1 - Introduction, Switches, Protection and Losses#6. Average, RMS and form factor of current waveforms]]

%% GIVEN - edit these
Ip = 100;                  % peak of the pulse [A]
T0 = 10e-3;                % pulse width / conduction time [s]
T = 20e-3;                 % period [s]
I1 = 10;  I2 = 30;         % ramp on a pedestal: start and end current [A] (own example)

%% Step 1 - Duty and frequency
% $$D = T_0/T,\qquad f = 1/T$$
D = T0/T
f = 1/T

%% Step 2 - Rectangular pulse
% $$I_{av} = I_p D,\qquad I_{rms} = I_p\sqrt D$$
Iav_rect = Ip*D
Irms_rect = Ip*sqrt(D)

%% Step 3 - Half-sine pulse of width T0 (i = Ip sin(pi t/T0) for 0 < t < T0)
% $$I_{av} = \frac{2 I_p}{\pi}\frac{T_0}{T},\qquad I_{rms} = I_p\sqrt{\frac{T_0}{2T}}$$
Iav_sine = 2*Ip*T0/(pi*T)              % 31.83 A (2023 Q1c reading A)
Irms_sine = Ip*sqrt(T0/(2*T))          % 50.0 A
FF_sine = Irms_sine/Iav_sine           % 1.571
CF_sine = Ip/Irms_sine

%% Step 4 - Full-wave rectified sine (pulses back to back, T0 = T/2)
% $$I_{av} = \frac{2I_p}{\pi},\qquad I_{rms} = \frac{I_p}{\sqrt2}$$
Iav_fw = 2*Ip/pi                       % 63.66 A (2023 Q1c reading B)
Irms_fw = Ip/sqrt(2)                   % 70.71 A
FF_fw = Irms_fw/Iav_fw                 % 1.111
RF_fw = sqrt(FF_fw^2 - 1)              % 0.4834

%% Step 5 - Triangle / ramp from 0 to Ip during T0
% $$I_{av} = \frac{I_p}{2}\frac{T_0}{T},\qquad I_{rms} = I_p\sqrt{\frac{T_0}{3T}}$$
Iav_tri = Ip*T0/(2*T)
Irms_tri = Ip*sqrt(T0/(3*T))

%% Step 6 - Ramp on a pedestal, I1 -> I2 during T0 (chopper switch/diode current)
% $$I_{av} = \frac{I_1 + I_2}{2}D,\qquad I_{rms} = \sqrt{D\,\frac{I_1^2 + I_1I_2 + I_2^2}{3}}$$
Iav_ped = (I1 + I2)/2*D                % 10 A
Irms_ped = sqrt(D*(I1^2 + I1*I2 + I2^2)/3)   % 14.72 A

%% Step 7 - ANY waveform: type it as a function of t over one period
% $$I_{av} = \frac1T\int_0^T i\,dt,\qquad I_{rms} = \sqrt{\frac1T\int_0^T i^2\,dt}$$
i_fun = @(t) Ip*sin(pi*t/T0).*(t <= T0);       % edit: here reading A of 2023 Q1c
Iav_int = integral(i_fun, 0, T, 'Waypoints', T0)/T
Irms_int = sqrt(integral(@(t) i_fun(t).^2, 0, T, 'Waypoints', T0)/T)
FF_int = Irms_int/Iav_int
CF_int = Ip/Irms_int
% Pieces in series in time: add the averages, add the SQUARES of the rms values.
