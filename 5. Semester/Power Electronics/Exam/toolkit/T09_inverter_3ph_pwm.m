%% T09 - Three-phase six-step inverter, PWM voltage control, SVPWM dwell times, notch harmonic elimination
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches: Assignment 6.4 at 50 Hz (block A: Vs 220 V, Y load R 5, L 23 mH:
%   VL 179.63, Vp 103.71, VL1 171.53, Vp1 99.03 V, THD 31.08 %, IL 11.29 A,
%   Po 1911 W, Is 8.69 A, IQ(av) 2.90 A, IQ(rms) 7.98 A); block B 120 deg;
%   Assignment 6.6 (block C: Vs 100, M 0.6, p 5: delta 21.6 deg, Vo 77.46 V);
%   block D SPWM; block E SVPWM (own example); Assignment 6.5 (block F: two
%   notches killing the 3rd and 5th: alpha1 23.64, alpha2 33.33 deg (book 23.62/33.3),
%   B1 = 0.839*4Vs/pi; output C filter 68.9 uF by X_C(7th) = Z7/10).
% Notes: [[Topic 6 - Inverters#4.1 180° conduction (slides 13–18)]], [[Topic 6 - Inverters#7. Space-vector PWM (SVPWM.pdf)]]

%% A - 180-degree conduction, Y-connected R-L load
Vs = 220;  R = 5;  L = 23e-3;  f = 50;  nmax = 1999;   % GIVEN
w = 2*pi*f;
% $$V_L = \sqrt{2/3}\,V_s,\qquad V_{L1} = \frac{4V_s\cos30^\circ}{\sqrt2\,\pi}$$
VL = sqrt(2/3)*Vs                      % 179.63 V
VL1 = 4*Vs*cosd(30)/(sqrt(2)*pi)       % 171.53 V
Vp = VL/sqrt(3)                        % 103.71 V
Vp1 = VL1/sqrt(3)                      % 99.03 V
THD_L = sqrt(VL^2 - VL1^2)/VL1         % 31.08 %
n = 1:2:nmax;
% $$V_{Ln} = \frac{4V_s|\cos(n\pi/6)|}{\sqrt2\,n\pi}\ \text{(rms; triplens vanish)}$$
VLn = 4*Vs*abs(cos(n*pi/6))./(sqrt(2)*n*pi);
DF_L = sqrt(sum((VLn(2:end)./n(2:end).^2).^2))/VLn(1)    % 0.856 %
HF5 = VLn(3)/VLn(1)                    % 20 %, LOH = 5th
% $$Z_n = \sqrt{R^2 + (n\omega L)^2},\qquad I_{an} = \frac{V_{Ln}/\sqrt3}{Z_n}$$
Zn = sqrt(R^2 + (n*w*L).^2);
Ian = VLn./(sqrt(3)*Zn);
IL = sqrt(sum(Ian.^2))                 % 11.29 A
Po = 3*IL^2*R                          % 1911 W
Is = Po/Vs                             % 8.69 A
IQ_av = Is/3                           % 2.90 A
IQ_rms = IL/sqrt(2)                    % 7.98 A
% Fourier: v_ab = sum 4Vs/(n pi) cos(n pi/6) sin n(wt + pi/6)

%% B - 120-degree conduction
% $$V_p = V_s/\sqrt6,\qquad V_L = V_s/\sqrt2$$
Vp_120 = Vs/sqrt(6)                    % 0.4082 Vs
VL_120 = Vs/sqrt(2)                    % 0.7071 Vs

%% C - Single-pulse and multiple-pulse (uniform) PWM, single-phase full bridge
Vs_c = 100;  M = 0.6;  p = 5;          % GIVEN: modulation index Ar/Ac, pulses per half cycle
% $$\delta = M\,\frac{\pi}{p},\qquad V_o = V_s\sqrt{\frac{p\delta}{\pi}}$$
delta_deg = M*180/p                    % 21.6 deg
Vo_mp = Vs_c*sqrt(p*delta_deg/180)     % 77.46 V
mf = 2*p                               % fc/fo
% Single pulse of width delta_s: Vo = Vs sqrt(delta/pi), Vn = 4Vs/(sqrt2 n pi) sin(n delta/2)
delta_s = 120;                         % GIVEN [deg]
Vo_sp = Vs_c*sqrt(delta_s/180)
Vn_sp = 4*Vs_c./(sqrt(2)*(1:2:9)*pi).*sind((1:2:9)*delta_s/2)   % delta = 120 kills the 3rd

%% D - Sinusoidal PWM (linear range M <= 1)
fc = 2.55e3;  fo = 50;                 % GIVEN carrier and output frequency
mf_s = fc/fo                           % harmonics sit around mf, 2mf, ...
% $$V_{o1} = \frac{MV_s}{\sqrt2}\ \text{(1-ph full bridge)},\qquad V_{L1} = \frac{\sqrt3}{2}\frac{MV_s}{\sqrt2}\ \text{(3-ph)}$$
Vo1_spwm = M*Vs_c/sqrt(2)
VL1_spwm = sqrt(3)*M*Vs_c/(2*sqrt(2))  % 0.612 M Vs

%% E - Space-vector PWM dwell times (own example)
Vdc = 400;  Vref = 200;  theta = 20;  Ts = 1e-4;   % GIVEN: |Vref| = peak phase voltage, theta in the sector [deg]
% $$M = \frac{\sqrt3\,V_{ref}}{V_{dc}},\quad T_1 = MT_s\sin(60^\circ - \theta),\quad T_2 = MT_s\sin\theta,\quad T_0 = T_s - T_1 - T_2$$
M_sv = sqrt(3)*Vref/Vdc                % 0.866 (linear up to 1)
T1 = M_sv*Ts*sind(60 - theta)          % 55.67 us
T2 = M_sv*Ts*sind(theta)               % 29.62 us
T0 = Ts - T1 - T2                      % 14.71 us, split between V0 (000) and V7 (111)
Vref_max_sv = Vdc/sqrt(3)              % SVPWM linear limit (peak phase)
Vref_max_spwm = Vdc/2                  % SPWM limit
gain_sv = Vref_max_sv/Vref_max_spwm    % 1.155 = 15.5 % more
angle_ref = 80;                        % GIVEN: angle of Vref from vector V1 (100) [deg]
sector = floor(mod(angle_ref, 360)/60) + 1   % sector 1..6 (here 2: between V2 110 and V3 010)
theta_in_sector = mod(angle_ref, 60)   % the theta to use above

%% F - Two notches per quarter wave: eliminate the 3rd and 5th (Assignment 6.5)
Vs_f = 220;                            % GIVEN
% (fminsearch on the sum of squares: works without the Optimization Toolbox)
% $$B_n = \frac{4V_s}{n\pi}\left(1 - 2\cos n\alpha_1 + 2\cos n\alpha_2\right) = 0\ \text{for } n = 3, 5$$
alphas = fminsearch(@(a) (1 - 2*cosd(3*a(1)) + 2*cosd(3*a(2)))^2 + (1 - 2*cosd(5*a(1)) + 2*cosd(5*a(2)))^2, [20 30], optimset('TolX', 1e-12, 'TolFun', 1e-20, 'MaxFunEvals', 1e5, 'MaxIter', 1e5))   % 23.64 / 33.33 deg
nn = 1:2:13;
Bn = 4*Vs_f./(nn*pi).*(1 - 2*cosd(nn*alphas(1)) + 2*cosd(nn*alphas(2)))   % B3 = B5 = 0
B1_ratio = Bn(1)/(4*Vs_f/pi)           % 0.839
% Output C filter so that X_C(7th) = |Z_load(7th)|/10 (load of A6.3: R 10, L 31.5 mH, 50 Hz)
Z7 = sqrt(10^2 + (7*2*pi*50*31.5e-3 - 1/(7*2*pi*50*112e-6))^2);
Ce = 10/(7*2*pi*50*Z7)                 % 68.9 uF
