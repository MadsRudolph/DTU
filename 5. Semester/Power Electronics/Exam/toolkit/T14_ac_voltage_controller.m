%% T14 - AC voltage controllers: on-off control, single-phase full-wave (R and RL load), three-phase star and delta
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
% Angles in degrees, except inside integral/fzero (radians).
%
% Matches: Assignment 7.9 (old Lecture 7 deck slide 77 = Rashid Ex. 11.2: 120 V, R = 10,
%   alpha = 90: Vo 84.85 V, PF 0.7071, IA 2.70 A, IR 6.00 A); own RL example (230 V, 50 Hz,
%   R 10, L 30 mH, alpha 60: beta 222.49 deg, Vo 216.01 V, Io 14.91 A, PF 0.648);
%   three-phase star Vo/Vs = 0.8407 at 60 deg, 0.5415 at 90 deg.
% Notes: [[Topic 9 - AC Voltage Controllers and Cycloconverters]]

%% A - On-off (integral-cycle) control
Vs_A = 230;  n_on = 25;  m_off = 75;   % GIVEN: rms supply, cycles on, cycles off
k_A = n_on/(n_on + m_off)
% $$V_o = V_s\sqrt k,\quad PF = \sqrt k$$
Vo_A = Vs_A*sqrt(k_A)                  % 115 V
PF_A = sqrt(k_A)                       % 0.5

%% B - Single-phase full-wave, R load (Assignment 7.9)
Vs = 120;  R = 10;  alpha = 90;        % GIVEN: Vs rms [V], R [Ohm], alpha [deg]
a = alpha*pi/180;
% $$V_o = V_s\left[\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}2\right)\right]^{1/2}$$
Vo = Vs*sqrt((pi - a + sin(2*a)/2)/pi)           % 84.85 V
Io = Vo/R                                        % 8.485 A
% $$PF = V_o/V_s$$
PF = Vo/Vs                                       % 0.7071
% $$I_A = \frac{\sqrt2V_s}{2\pi R}(1 + \cos\alpha),\quad I_R = I_o/\sqrt2$$
IA = sqrt(2)*Vs/(2*pi*R)*(1 + cos(a))            % 2.70 A
IR = Io/sqrt(2)                                  % 6.00 A
Po = Io^2*R

%% C - Single-phase full-wave, RL load: extinction angle beta (fzero)
Vs_C = 230;  f_C = 50;  R_C = 10;  L_C = 30e-3;  alpha_C = 60;   % GIVEN
w_C = 2*pi*f_C;  Z_C = sqrt(R_C^2 + (w_C*L_C)^2);
theta_C = atand(w_C*L_C/R_C)           % control range is theta <= alpha <= 180
in_control = alpha_C >= theta_C
aC = alpha_C*pi/180;  th = theta_C*pi/180;
% $$i_1 = \frac{\sqrt2V_s}{Z}\left[\sin(\omega t - \theta) - \sin(\alpha - \theta)e^{\frac{R}{\omega L}(\alpha - \omega t)}\right]$$
i1_C = @(x) sqrt(2)*Vs_C/Z_C*(sin(x - th) - sin(aC - th)*exp(R_C/(w_C*L_C)*(aC - x)));
% $$\sin(\beta - \theta) = \sin(\alpha - \theta)e^{\frac{R}{\omega L}(\alpha - \beta)}$$
beta_C = fzero(i1_C, [pi, aC + pi])*180/pi       % 222.49 deg
delta_C = beta_C - alpha_C                       % conduction angle (< 180 when alpha > theta)
bC = beta_C*pi/180;
% $$V_o = V_s\left[\frac1\pi\left(\beta - \alpha + \frac{\sin2\alpha}2 - \frac{\sin2\beta}2\right)\right]^{1/2}$$
Vo_C = Vs_C*sqrt((bC - aC + (sin(2*aC) - sin(2*bC))/2)/pi)   % 216.01 V
IA_C = integral(i1_C, aC, bC)/(2*pi)             % 6.41 A per thyristor
IR_C = sqrt(integral(@(x) i1_C(x).^2, aC, bC)/(2*pi))   % 10.55 A per thyristor
Io_C = sqrt(2)*IR_C                              % 14.91 A
Po_C = Io_C^2*R_C                                % 2224 W
PF_C = Po_C/(Vs_C*Io_C)                          % 0.648

%% D - Three-phase full-wave, star load without neutral (Vs = PHASE rms)
Vs_D = 230;  alpha_D = [0 30 60 90 120 150];     % GIVEN: alpha in deg, valid 0..150
aD = alpha_D*pi/180;
% piecewise: 0-60, 60-90, 90-150 deg
Vo_D = sqrt(6)*Vs_D*sqrt( (aD < pi/3).*(pi/6 - aD/4 + sin(2*aD)/8)/pi ...
     + (aD >= pi/3 & aD < pi/2).*(pi/12 + 3*sin(2*aD)/16 + sqrt(3)*cos(2*aD)/16)/pi ...
     + (aD >= pi/2).*(5*pi/24 - aD/4 + sin(2*aD)/16 + sqrt(3)*cos(2*aD)/16)/pi )
ratio_D = Vo_D/Vs_D                    % 1, 0.978, 0.841, 0.542, 0.208, 0

%% E - Three-phase delta-connected controller (Vs = LINE rms, per phase like block B)
Vs_E = 400;  R_E = 20;  alpha_E = 90;  % GIVEN
aE = alpha_E*pi/180;
Vo_E = Vs_E*sqrt((pi - aE + sin(2*aE)/2)/pi)     % phase (load) rms voltage
Iab_E = Vo_E/R_E                       % delta-phase current
% line current: triplen harmonics stay inside the delta -> Ia < sqrt(3)*Iab
Ia_E_upper = sqrt(3)*Iab_E
