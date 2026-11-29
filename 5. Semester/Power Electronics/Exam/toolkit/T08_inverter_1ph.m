%% T08 - Single-phase square-wave inverter (half or full bridge): Fourier, THD/DF/HF/LOH, RLC load current
% 62755 exam toolkit. Fill in the GIVEN lines, run, read the printed lines.
%
% Block A = any R/RL/RLC load, harmonic table to nmax. Pre-filled: exam 2023 Q4c
%   (full bridge, R 10, L 50 mH, C 200 uF, 50 Hz, Vs 230 V): Io1 20.70 A,
%   THD_i 8.37 %, P0 4316 W, P01 4286 W, Is 18.77 A, IQ_rms 14.69 A,
%   peak 32.94 A (Rashid: sum of harmonic peaks to n = 9) / 29.27 A (true peak).
%   Set A6.3 values (R 10, L 31.5 mH, C 112 uF, 220 V) for Assignment 6.3:
%   Io1 9.41 A, THD 33.0 %, P0 982 W, diode time 4.16 ms per half cycle.
% Block B = resistive load, vectors = cases: A6.1 half bridge (2.4 Ohm, 48 V:
%   Vo1 21.61, Po 240, IQ 5/10 A, Is 5), A6.2 full bridge, exam 2022 Q4c full
%   bridge R 5, 48 V (Vo1 43.22, Po 460.8, IQ 4.8/9.6 A, Is 9.6).
%   Square wave: THD 48.34 %, DF 3.80 %, LOH = 3rd, HF3 33.3 %, DF3 3.70 %.
% Notes: [[Topic 6 - Inverters#3.1 RLC load (Assignment 6.3 = 4.3; both exams' Q4c)]]

%% A - Square wave into an R-L-C load
nb = 2;                                % GIVEN: 1 = half bridge (+-Vs/2), 2 = full bridge (+-Vs)
Vs = 230;  R = 10;  L = 50e-3;  C = 200e-6;  f = 50;   % GIVEN (no capacitor: C = Inf; no L: L = 0)
nmax = 1999;                           % harmonics used for sums
w = 2*pi*f;
Vsq = nb*Vs/2                          % height of the output square wave
n = 1:2:nmax;
% $$v_o = \sum_{n\,odd}\frac{4V_{sq}}{n\pi}\sin n\omega t$$
Vn_pk = 4*Vsq./(n*pi);
% $$Z_n = \sqrt{R^2 + (n\omega L - 1/(n\omega C))^2},\qquad \theta_n = \tan^{-1}\frac{n\omega L - 1/(n\omega C)}{R}$$
Zn = sqrt(R^2 + (n*w*L - 1./(n*w*C)).^2);
thn = atand((n*w*L - 1./(n*w*C))/R);
In_pk = Vn_pk./Zn;
% (i) i_o = sum In_pk sin(n w t - theta_n): first five terms
table_n_Vpk_Z_theta_Ipk = [n(1:5); Vn_pk(1:5); Zn(1:5); thn(1:5); In_pk(1:5)].'
% (ii) $$I_{o1} = \frac{I_{1,pk}}{\sqrt2}$$
Io1 = In_pk(1)/sqrt(2)                 % 20.70 A
% (iii) $$I_o = \sqrt{\sum I_{n,pk}^2/2},\qquad THD_i = \frac{\sqrt{I_o^2 - I_{o1}^2}}{I_{o1}}$$
Io = sqrt(sum(In_pk.^2/2))
THD_i = sqrt(Io^2 - Io1^2)/Io1         % 8.37 %
% (iv) $$P_0 = I_o^2R,\quad P_{01} = I_{o1}^2R$$
P0 = Io^2*R                            % 4316 W
P01 = Io1^2*R                          % 4286 W
% (v) $$I_s = P_0/V_s$$
Is = P0/Vs                             % 18.77 A
% (vi) each transistor conducts every other half cycle
IQ_rms = Io/sqrt(2)                    % 14.69 A
Ip_sum9 = sum(In_pk(n <= 9))           % Rashid's conservative peak: 32.94 A
t = linspace(0, 1/f, 20001);
io_t = sum(In_pk.'.*sin(n.'*w.*t - thn.'*pi/180), 1);
Ip_true = max(abs(io_t))               % 29.27 A
% Conduction in the positive half cycle (v_o > 0): diodes while i_o < 0, transistors while i_o > 0
t_diode = sum(io_t(t < 1/(2*f)) < 0)*(t(2) - t(1))
t_transistor = 1/(2*f) - t_diode
% Voltage quality of the square wave:
Vo = Vsq                               % rms of a square wave = its height
Vo1 = Vn_pk(1)/sqrt(2)
THD_v = sqrt(Vo^2 - Vo1^2)/Vo1         % 48.34 %
% $$DF = \frac{\sqrt{\sum_{n\ge3}(V_n/n^2)^2}}{V_1}$$
DF_v = sqrt(sum((Vn_pk(2:end)./n(2:end).^2).^2))/Vn_pk(1)   % 3.80 %
HF3 = Vn_pk(2)/Vn_pk(1)                % 33.3 %, LOH = 3rd harmonic
DF3 = (Vn_pk(2)/3^2)/Vn_pk(1)          % 3.70 %

%% B - Resistive load (vectors = cases: A6.1 half, A6.2 full, 2022 Q4c full)
nbR = [1 2 2];  VsR = [48 48 48];  RR = [2.4 2.4 5];   % GIVEN
VsqR = nbR.*VsR/2
% $$V_{o1} = \frac{4V_{sq}}{\pi\sqrt2} = 0.9V_{sq}$$
Vo1R = 4*VsqR/(pi*sqrt(2))             % 21.61 / 43.22 / 43.22 V
% $$P_o = V_{sq}^2/R$$
PoR = VsqR.^2./RR                      % 240 / 960 / 460.8 W
% Transistor: conducts Ip = Vsq/R for half the period
IpR = VsqR./RR                         % 10 / 20 / 9.6 A
IQavgR = IpR/2                         % 5 / 10 / 4.8 A
IQrmsR = IpR/sqrt(2)
VBR = VsR                              % peak blocking voltage = Vs (both bridges)
IsR = PoR./VsR                         % 5 / 20 / 9.6 A
P01R = Vo1R.^2./RR                     % fundamental power
