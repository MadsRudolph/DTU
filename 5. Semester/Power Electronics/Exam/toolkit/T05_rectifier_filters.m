%% T05 - Rectifier output filters (L, C, LC), critical inductance, commutation overlap, recovery loss
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches (all single-phase full-wave unless said): Problem 2.6 (block A: L = 7.46 H),
%   Problem 2.7 (block B: C = 151.4 uF, Vdc 290.6 V), A.3.4 / A 2.4 (block C:
%   Ce 393 uF, Le 36.8 mH, slide Lcr 35.3 mH vs rule-of-thumb R/(3w) 42.4 mH),
%   Problem 2.9 (block D: 3-phase bridge 208 V, 60 A, Lc 0.5 mH: Vx 9.0 V,
%   mu 20.6 deg), Problem 2.10 (block E: trr 50 us at 2 kHz: 10.32 V = 9.55 %).
%   2023 Q2c: the C-filter waveform (block B gives the ripple numbers).
% Notes: [[Topic 3 - Diode Rectifiers#7. Rectifier design and filters (Rev. slide 30; old deck slides 33–41)]]

%% A - Series L filter: ripple CURRENT from the 2nd harmonic
Vs = 220;  f = 50;  R = 500;  ratio = 0.05;    % GIVEN: Iac/Idc wanted
w = 2*pi*f;
% $$\frac{I_{ac}}{I_{dc}} = \frac{\sqrt2}{3}\frac{R}{\sqrt{R^2 + (2\omega L)^2}}$$
L_filter = sqrt((sqrt(2)/(3*ratio)*R)^2 - R^2)/(2*w)    % 7.46 H

%% B - Shunt C filter (capacitor across the load)
RF_target = 0.05;                      % GIVEN
Vm = sqrt(2)*Vs;
% $$RF = \frac{1}{\sqrt2(4fRC - 1)} \Rightarrow C = \frac{1 + 1/(\sqrt2 RF)}{4fR}$$
C = (1 + 1/(sqrt(2)*RF_target))/(4*f*R)          % 151.4 uF
% $$V_{r(pp)} = \frac{V_m}{2fRC},\quad V_{dc} = V_m - \frac{V_m}{4fRC}$$
Vr_pp = Vm/(2*f*R*C)
Vdc_C = Vm - Vm/(4*f*R*C)              % 290.6 V
RF_check = 1/(sqrt(2)*(4*f*R*C - 1))
% Diodes conduct only near each peak: from asin(Vmin/Vm) to 90 deg
conduction_start_deg = asind((Vm - Vr_pp)/Vm)

%% C - LC filter for a given ripple factor (A.3.4 / A 2.4)
R_lc = 40;  L_load = 10e-3;  f_lc = 50;  RF_lc = 0.10;   % GIVEN
w_lc = 2*pi*f_lc;
% Rule: X_Ce = |Z_load(2w)|/10
% $$C_e = \frac{10}{2\omega\sqrt{R^2 + (2\omega L)^2}}$$
Ce = 10/(2*w_lc*sqrt(R_lc^2 + (2*w_lc*L_load)^2))     % 393 uF
% $$RF = \frac{\sqrt2/3}{(2\omega)^2L_eC_e - 1} \Rightarrow L_e = \frac{1 + \sqrt2/(3RF)}{(2\omega)^2C_e}$$
Le = (1 + sqrt(2)/(3*RF_lc))/((2*w_lc)^2*Ce)          % 36.8 mH
% Critical Le for continuous current (slide form, x = Vdc/Vm = 2/pi):
% $$L_{cr} = \frac{\pi R}{2\omega}\left[\sqrt{1 - x^2} + x\left(\frac2\pi - \frac\pi2\right)\right]$$
x = 2/pi;
L_cr = pi*R_lc/(2*w_lc)*(sqrt(1 - x^2) + x*(2/pi - pi/2))   % 35.3 mH
L_cr_rule = R_lc/(3*w_lc)              % 42.4 mH (rule of thumb used in the group report)

%% D - Commutation overlap (source inductance Lc per line)
VLL = 208;  f_d = 50;  Idc_d = 60;  Lc = 0.5e-3;   % GIVEN: 3-phase bridge, rms line voltage
w_d = 2*pi*f_d;
Vm_ph = sqrt(2)*VLL/sqrt(3);           % peak PHASE voltage
Vdc0 = 3*sqrt(3)/pi*Vm_ph              % 280.9 V without overlap
% $$V_x = 6fL_cI_{dc}\ \text{(3-ph bridge)},\qquad V_x = 4fL_cI_{dc}\ \text{(1-ph bridge)}$$
Vx = 6*f_d*Lc*Idc_d                    % 9.0 V
Vx_percent = Vx/Vdc0*100               % 3.20 %
% $$\cos\mu = 1 - \frac{2\omega L_cI_{dc}}{\sqrt3V_m}\ \text{(3-ph)},\qquad \cos\mu = 1 - \frac{2\omega L_cI_{dc}}{V_m}\ \text{(1-ph)}$$
mu = acosd(1 - 2*w_d*Lc*Idc_d/(sqrt(3)*Vm_ph))   % 20.6 deg
Vdc_with_overlap = Vdc0 - Vx

%% E - Voltage lost to reverse recovery (Problem 2.10)
Vs_e = 120;  trr = 50e-6;  f_e = 2000;     % GIVEN
Vm_e = sqrt(2)*Vs_e;
% $$V_{rr} = \frac{V_m}{\pi}\left(1 - \cos 2\pi f t_{rr}\right)$$
Vrr = Vm_e/pi*(1 - cos(2*pi*f_e*trr))      % 10.32 V
Vrr_percent = Vrr/(2*Vm_e/pi)*100          % 9.55 %
