%% T11 - Thyristor device and controlled rectifiers (single-phase full converter, R load, semiconverter, RLE, three-phase, overlap)
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
% All angles in degrees.
%
% Matches: Assignment 7.1b (block C: 120 V, alpha 60: Vdc 54.02 V, Vn 0.5,
%   Vrms 120 V, HF 48.34 %, DF 0.5, PF 0.4502); exam 2022 Q6c (block C2:
%   220 V, 2:1 -> Vs 110 V, alpha 45: Vdc 70.03 V, Vrms 110 V, PF 0.6366);
%   exam 2022 Q5f / 2023 Q3d(ii) (block D, R load, 220 V, 10 Ohm: alpha 30 ->
%   Vdc 184.80 V, Vrms 216.81 V; alpha 45 -> 169.06 V, 209.77 V);
%   Assignment 7.2 (block F, vectors f = [60 50] Hz: Rashid 60 Hz ILo 49.34 A,
%   IA 44.02 A, IR 63.70 A, alpha_c 73.23 deg; 50 Hz ILo 41.57 A, Idc 88.04 A,
%   Irms 90.96 A, alpha_c 71.03 deg).
% Notes: [[Topic 7 - Thyristors and Controlled Rectifiers]]

%% A - Two-transistor model and times
a1 = 0.45;  a2 = 0.5;  IG = 10e-3;  Icbo1 = 1e-6;  Icbo2 = 1e-6;   % GIVEN (own example)
% $$I_A = \frac{\alpha_2I_G + I_{CBO1} + I_{CBO2}}{1 - (\alpha_1 + \alpha_2)}$$
IA_model = (a2*IG + Icbo1 + Icbo2)/(1 - (a1 + a2))   % blows up as a1 + a2 -> 1 (latching)
td = 1e-6;  tr = 2e-6;  trr = 20e-6;  trc = 40e-6;   % GIVEN
ton = td + tr                          % gate pulse must last longer than ton
tq = trr + trc                         % circuit must hold reverse bias longer than tq

%% B - di/dt and dv/dt protection
Vs_p = 300;  didt_max = 50e6;  dvdt_max = 200e6;  ITD = 5;   % GIVEN: [A/s], [V/s], allowed discharge current
% $$L_s = \frac{V_s}{(di/dt)_{max}}$$
Ls = Vs_p/didt_max                     % series inductor
% RC snubber: v rises as Vs(1 - e^{-t/tau}); $$\frac{dv}{dt} = \frac{0.632V_s}{\tau},\quad R_s = \frac{V_s}{I_{TD}},\quad C_s = \frac{\tau}{R_s}$$
tau = 0.632*Vs_p/dvdt_max
Rs = Vs_p/ITD
Cs = tau/Rs

%% C - Single-phase full converter, ripple-free load current (A7.1b)
Vs = 120;  alpha = 60;  Ia = 1;        % GIVEN: Vs rms secondary
Vm = sqrt(2)*Vs;
% $$V_{dc} = \frac{2V_m}{\pi}\cos\alpha,\quad V_n = \cos\alpha,\quad V_{rms} = V_s$$
Vdc = 2*Vm/pi*cosd(alpha)              % 54.02 V
Vn = Vdc/(2*Vm/pi)                     % 0.5
Vrms = Vm/sqrt(2)                      % 120 V
% $$I_{s1} = \frac{4I_a}{\pi\sqrt2},\quad HF = \sqrt{(I_a/I_{s1})^2 - 1},\quad DF = \cos\alpha,\quad PF = \frac{2\sqrt2}{\pi}\cos\alpha$$
Is1 = 4*Ia/(pi*sqrt(2))
HF = sqrt((Ia/Is1)^2 - 1)              % 48.34 %
DF = cosd(alpha)                       % 0.5
PF = Is1/Ia*DF                         % 0.4502
% Input current Fourier: i_s = sum_{n odd} 4Ia/(n pi) sin(n wt - n alpha)

%% C2 - Same with a transformer (exam 2022 Q6c)
Vp2 = 220;  ratio = 2;  alpha2 = 45;   % GIVEN: turns ratio Np:Ns
Vs2 = Vp2/ratio                        % 110 V (assumption: 2:1 = primary:secondary)
Vdc2 = 2*sqrt(2)*Vs2/pi*cosd(alpha2)   % 70.03 V
Vrms2 = Vs2                            % 110 V
HF2 = HF                               % 48.34 % for every alpha
DF2 = cosd(alpha2)                     % 0.7071
PF2 = 2*sqrt(2)/pi*cosd(alpha2)        % 0.6366

%% D - Full converter with R only (L = 0, E = 0): current stops at pi (vector of alphas)
Vs_R = 220;  R_R = 10;  alphaR = [30 45];    % GIVEN
Vm_R = sqrt(2)*Vs_R;
% $$V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha),\quad V_{rms} = \frac{V_m}{\sqrt2}\sqrt{\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)}$$
VdcR = Vm_R/pi*(1 + cosd(alphaR))      % 184.80 / 169.06 V
VrmsR = Vm_R/sqrt(2)*sqrt((pi - alphaR*pi/180 + sind(2*alphaR)/2)/pi)   % 216.81 / 209.77 V
IdcR = VdcR/R_R
IrmsR = VrmsR/R_R

%% E - Semiconverter, highly inductive load
alpha_s = 60;                          % GIVEN
% $$V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha),\quad DF = \cos\frac\alpha2,\quad PF = \frac{\sqrt2(1 + \cos\alpha)}{\sqrt{\pi(\pi - \alpha)}}$$
Vdc_semi = Vm/pi*(1 + cosd(alpha_s))
DF_semi = cosd(alpha_s/2)
PF_semi = sqrt(2)*(1 + cosd(alpha_s))/sqrt(pi*(pi - alpha_s*pi/180))

%% F - Full converter with R-L-E load, continuous current (A7.2); vectors = [60 Hz, 50 Hz]
VsF = 120;  RF_ = 0.5;  LF = 6.5e-3;  EF = 10;  alphaF = 60;  fF = [60 50];   % GIVEN
wF = 2*pi*fF;
ZF = sqrt(RF_^2 + (wF*LF).^2);
thF = atand(wF*LF/RF_);
% $$I_{Lo} = \frac{\sqrt2V_s}{Z}\,\frac{-\sin(\alpha - \theta)\left(1 + e^{-(R/L)(\pi/\omega)}\right)}{1 - e^{-(R/L)(\pi/\omega)}} - \frac ER$$
ILo = sqrt(2)*VsF./ZF.*(-sind(alphaF - thF).*(1 + exp(-RF_/LF*pi./wF)))./(1 - exp(-RF_/LF*pi./wF)) - EF/RF_   % 49.34 / 41.57 A
% $$i = \frac{\sqrt2V_s}{Z}\sin(\omega t - \theta) + \left(I_{Lo} + \frac ER - \frac{\sqrt2V_s}{Z}\sin(\alpha - \theta)\right)e^{-\frac{R}{\omega L}(\omega t - \alpha)} - \frac ER,\ \alpha\le\omega t\le\pi + \alpha$$
iF = @(x) sqrt(2)*VsF./ZF.*sin(x - thF*pi/180) + (ILo + EF/RF_ - sqrt(2)*VsF./ZF.*sind(alphaF - thF)).*exp(-RF_./(wF*LF).*(x - alphaF*pi/180)) - EF/RF_;
IA = integral(iF, alphaF*pi/180, pi + alphaF*pi/180, 'ArrayValued', true)/(2*pi)          % thyristor average: 44.02 A at 60 Hz
IR = sqrt(integral(@(x) iF(x).^2, alphaF*pi/180, pi + alphaF*pi/180, 'ArrayValued', true)/(2*pi))   % thyristor rms: 63.70 A at 60 Hz
Irms_F = sqrt(2)*IR                    % output rms
Idc_F = 2*IA                           % output average
% Critical delay angle: ILo = 0
alpha_c60 = fzero(@(a) sqrt(2)*VsF/ZF(1)*(-sind(a - thF(1))*(1 + exp(-RF_/LF*pi/wF(1))))/(1 - exp(-RF_/LF*pi/wF(1))) - EF/RF_, [0 thF(1)])   % 73.23 deg
alpha_c50 = fzero(@(a) sqrt(2)*VsF/ZF(2)*(-sind(a - thF(2))*(1 + exp(-RF_/LF*pi/wF(2))))/(1 - exp(-RF_/LF*pi/wF(2))) - EF/RF_, [0 thF(2)])   % 71.03 deg

%% G - Three-phase full converter, ripple-free Ia
VLL = 208;  alpha3 = 30;  Ia3 = 50;    % GIVEN: rms line voltage
Vm3 = sqrt(2)*VLL/sqrt(3);             % peak phase voltage
% $$V_{dc} = \frac{3\sqrt3V_m}{\pi}\cos\alpha,\quad V_{rms} = \sqrt3V_m\sqrt{\tfrac12 + \tfrac{3\sqrt3}{4\pi}\cos2\alpha}$$
Vdc3 = 3*sqrt(3)*Vm3/pi*cosd(alpha3)   % = 1.35 VLL cos(alpha)
Vrms3 = sqrt(3)*Vm3*sqrt(1/2 + 3*sqrt(3)/(4*pi)*cosd(2*alpha3))
% $$I_s = \sqrt{2/3}I_a,\quad I_{s1} = \frac{\sqrt6}{\pi}I_a,\quad PF = \frac3\pi\cos\alpha$$
Is3 = sqrt(2/3)*Ia3
Is13 = sqrt(6)/pi*Ia3
HF3 = sqrt((Is3/Is13)^2 - 1)           % 31.08 %
PF3 = 3/pi*cosd(alpha3)

%% H - Commutation overlap with source inductance Lc
Lc = 0.5e-3;  f_o = 50;  Ia_o = 20;  Vs_o = 120;  alpha_o = 30;   % GIVEN (single-phase bridge)
Vm_o = sqrt(2)*Vs_o;
w_o = 2*pi*f_o;
% $$\cos(\alpha + \mu) = \cos\alpha - \frac{2\omega L_cI_a}{V_m}\ \text{(1-ph)},\quad \cos(\alpha + \mu) = \cos\alpha - \frac{2\omega L_cI_a}{\sqrt3V_m}\ \text{(3-ph)}$$
mu_1ph = acosd(cosd(alpha_o) - 2*w_o*Lc*Ia_o/Vm_o) - alpha_o
% $$V_x = 4fL_cI_a\ \text{(1-ph)},\qquad V_x = 6fL_cI_a\ \text{(3-ph)}$$
Vx_1ph = 4*f_o*Lc*Ia_o
Vdc_o = 2*Vm_o/pi*cosd(alpha_o) - Vx_1ph
mu_3ph = acosd(cosd(alpha3) - 2*w_o*Lc*Ia3/(sqrt(3)*Vm3)) - alpha3
Vx_3ph = 6*f_o*Lc*Ia3
