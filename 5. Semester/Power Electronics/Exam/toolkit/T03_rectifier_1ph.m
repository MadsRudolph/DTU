%% T03 - Single-phase diode rectifier: R load, RL+E load (continuous / discontinuous), highly inductive load
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches: exam 2023 Q2a (block A: bridge, Vm = 230 V, R = 10 Ohm: Vdc 146.42 V,
%   eta 81.06 %, FF 1.1107, RF 48.34 %, TUF 0.8106, PIV 230 V, CF 1.414, PF 1);
%   exam 2022 Q2c (block B: Vs = 230 V, R 2.5, L 6.5 mH, E 10 V -> I0 = 62.53 A,
%   PIV 325.3 V); Assignment 2.1 / A.3.1 at 50 Hz (Vs = 120 V: I0 30.71 A,
%   ID(av) 19.61 A, ID(rms) 28.74 A, Io(rms) 40.65 A, PF 0.927 - the group
%   report's numbers); revision slide 13 beta table (block C: x = 0.5,
%   theta = 30 deg -> beta = 175 deg); A.3.2 (block D: HF 48.34 %, PF 0.9003).
% Notes: [[Topic 3 - Diode Rectifiers]]

%% A - Bridge (or centre-tap) with a resistive load
Vm = 230;  R = 10;                     % GIVEN: PEAK secondary voltage [V], load [Ohm]
% $$V_{dc} = \frac{2V_m}{\pi},\quad V_{rms} = \frac{V_m}{\sqrt2}$$
Vdc = 2*Vm/pi                          % 146.42 V
Vrms = Vm/sqrt(2)                      % 162.63 V
Idc = Vdc/R
Irms = Vrms/R
Pdc = Vdc*Idc
Pac = Vrms*Irms
% $$\eta = P_{dc}/P_{ac},\quad FF = V_{rms}/V_{dc},\quad RF = \sqrt{FF^2 - 1}$$
eta = Pdc/Pac                          % 0.8106
FF = Vrms/Vdc                          % 1.1107
RF = sqrt(FF^2 - 1)                    % 0.4834
% Bridge: the secondary carries the load current -> Is = Irms, Vs = Vm/sqrt(2)
Vs_A = Vm/sqrt(2)
Is_A = Irms
% $$TUF = \frac{P_{dc}}{V_sI_s},\quad PF = \frac{P_{ac}}{V_sI_s},\quad CF = \frac{I_{s,pk}}{I_s}$$
TUF = Pdc/(Vs_A*Is_A)                  % 0.8106 bridge
PIV = Vm                               % bridge: Vm; centre-tap: 2 Vm
CF = (Vm/R)/Is_A                       % 1.414
PF = Pac/(Vs_A*Is_A)                   % 1.0
% Centre-tap: each half winding carries Irms/sqrt(2)
TUF_ct = Pdc/(2*Vs_A*Irms/sqrt(2))     % 0.5732
PIV_ct = 2*Vm
% Output Fourier series: v0 = 2Vm/pi - 4Vm/(3pi) cos2wt - 4Vm/(15pi) cos4wt - ...
n_even = [2 4 6];
Vn_peak = 4*Vm./(pi*(n_even - 1).*(n_even + 1))   % 97.6, 19.5, 8.37 V
% Half-wave instead: Vdc = Vm/pi, Vrms = Vm/2, eta 40.5 %, FF 1.57, RF 1.21, TUF 0.2866

%% B - Bridge with R-L-E load, continuous current (2022 Q2, A.3.1)
Vs = 230;  f = 50;  Rl = 2.5;  L = 6.5e-3;  E = 10;   % GIVEN: Vs RMS [V]
w = 2*pi*f;
% $$Z = \sqrt{R^2 + (\omega L)^2},\quad \theta = \tan^{-1}(\omega L/R)$$
Z = sqrt(Rl^2 + (w*L)^2)
theta = atand(w*L/Rl)                  % [deg]
% $$I_0 = \frac{\sqrt2V_s}{Z}\,\frac{1 + e^{-(R/L)(\pi/\omega)}}{1 - e^{-(R/L)(\pi/\omega)}}\sin\theta - \frac ER$$
I0 = sqrt(2)*Vs/Z*(1 + exp(-Rl/L*pi/w))/(1 - exp(-Rl/L*pi/w))*sind(theta) - E/Rl   % 62.53 A (continuous if > 0)
% $$i_0(\omega t) = \frac{\sqrt2V_s}{Z}\sin(\omega t - \theta) + \left(I_0 + \frac ER + \frac{\sqrt2V_s}{Z}\sin\theta\right)e^{-\frac{R}{\omega L}\omega t} - \frac ER,\ 0\le\omega t\le\pi$$
io = @(x) sqrt(2)*Vs/Z*sin(x - theta*pi/180) + (I0 + E/Rl + sqrt(2)*Vs/Z*sind(theta))*exp(-Rl/(w*L)*x) - E/Rl;
io_min_max = [min(io(linspace(0,pi,2001))) max(io(linspace(0,pi,2001)))]
% Averages over a half cycle (x = wt in rad):
Idc_B = integral(io, 0, pi)/pi         % average load current
Io_rms = sqrt(integral(@(x) io(x).^2, 0, pi)/pi)
ID_av = Idc_B/2                        % each diode pair conducts every other half cycle
ID_rms = Io_rms/sqrt(2)
% $$PF = \frac{P}{V_sI_s} = \frac{I_{o,rms}^2R + EI_{dc}}{V_s I_{o,rms}}$$
PF_B = (Io_rms^2*Rl + E*Idc_B)/(Vs*Io_rms)
PIV_B = sqrt(2)*Vs                     % 325.3 V
% Boundary: continuous if x = E/Vm < x_b
x = E/(sqrt(2)*Vs)
x_b = (1 + exp(-pi/tand(theta)))/(1 - exp(-pi/tand(theta)))*sind(theta)*cosd(theta)

%% C - Discontinuous current: conduction from alpha to beta (fzero)
Vs_c = 120;  f_c = 50;  R_c = 2.5;  theta_c = 30;   % GIVEN (here: L chosen so theta = 30 deg)
x_c = 0.5;                                          % GIVEN E/Vm
L_c = R_c*tand(theta_c)/(2*pi*f_c)
E_c = x_c*sqrt(2)*Vs_c
alpha_c = asind(x_c)                                % conduction starts [deg]
% $$\sin(\beta - \theta) + \left(\frac{x}{\cos\theta} - \sin(\alpha - \theta)\right)e^{(\alpha - \beta)/\tan\theta} - \frac{x}{\cos\theta} = 0$$
beta_c = fzero(@(b) sind(b - theta_c) + (x_c/cosd(theta_c) - sind(alpha_c - theta_c))*exp((alpha_c - b)*pi/180/tand(theta_c)) - x_c/cosd(theta_c), [alpha_c + 1, 359])   % 175 deg
Z_c = R_c/cosd(theta_c);
io_c = @(x) sqrt(2)*Vs_c/Z_c*sin(x - theta_c*pi/180) + (E_c/R_c - sqrt(2)*Vs_c/Z_c*sind(alpha_c - theta_c))*exp((alpha_c*pi/180 - x)/tand(theta_c)) - E_c/R_c;
ID_av_c = integral(io_c, alpha_c*pi/180, beta_c*pi/180)/(2*pi)
ID_rms_c = sqrt(integral(@(x) io_c(x).^2, alpha_c*pi/180, beta_c*pi/180)/(2*pi))

%% D - Highly inductive load (ripple-free Ia): square-wave input current
Ia = 1;                                % GIVEN (results are ratios)
% $$I_{s1} = \frac{4I_a}{\pi\sqrt2},\quad HF = \sqrt{(I_s/I_{s1})^2 - 1},\quad PF = \frac{I_{s1}}{I_s}\cos 0$$
Is1 = 4*Ia/(pi*sqrt(2))                % 0.9003 Ia
HF_D = sqrt((Ia/Is1)^2 - 1)            % 48.34 %
DF_D = cosd(0)                         % diodes: displacement angle 0
PF_D = Is1/Ia*DF_D                     % 0.9003
