%% T02 - Power diode: Shockley table, Von/Ron, reverse recovery, series sharing, switched RC/RL/LC/RLC
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches: exam 2022 Q1d (block A: I(1 V) = 235.4 A, I(0.8 V) = 0.0790 A,
%   Von ~ 0.80 V, Ron ~ 0.85 mOhm by the 0.8-1.0 V secant), exam 2023 Q1d
%   (block B: IRR = 320 A, QRR = 960 uC with SF = tb/ta = 0.5), Rashid ex.
%   2.2 (block B2: 135 uC, 90 A), Assignment 2.1 (block C: 2750/2250 V,
%   R2 = 125 kOhm), 2.2 (block D: 5 A, 2.42 mJ, 139.7 V), 2.3 (block E: 55 A,
%   7.56 J, 44 000 A/s), 2.4 (block F: 110 A, 125.7 us, -220 V), 2.5 (block G:
%   alpha 40 000, wr 91 652, tc 34.28 us).
% Notes: [[Topic 2 - Power Diodes and Diode Circuits]]

%% A - Shockley table and linear model (2022 Q1d)
n = 1;  Is = 1e-15;  VT = 0.025;       % GIVEN (VT = kT/q = 25.7 mV at 25 C if not given)
V = 0:0.2:1                            % GIVEN table voltages [V]
% $$I_D = I_S\left(e^{V_D/(nV_T)} - 1\right)$$
I = Is*(exp(V/(n*VT)) - 1)             % 0, 2.98e-12, 8.89e-9, 2.65e-5, 0.0790, 235.4 A
I_08 = I(5)
I_10 = I(6)
% Secant through two points in the conducting region (state it!):
% $$R_{on} = \frac{V_2 - V_1}{I_2 - I_1},\qquad V_{on} = V_1 - R_{on}I_1$$
Ron = (V(6) - V(5))/(I(6) - I(5))      % 0.85 mOhm
Von = V(5) - Ron*I(5)                  % 0.80 V
% Alternative: tangent at an operating point IQ: r_d = n VT/IQ, Von = VQ - n VT
IQ = 10;                               % GIVEN operating current [A]
VQ = n*VT*log(IQ/Is + 1)               % 0.921 V
r_d = n*VT/IQ                          % 2.5 mOhm
Von_tangent = VQ - n*VT                % 0.896 V
% Reverse saturation current from one measured point (Rashid ex. 2.1):
% $$I_S = I_D/(e^{V_D/(nV_T)} - 1)$$
Is_from_point = 300/(exp(1.2/(2*0.0257)) - 1)    % ex. 2.1: VD = 1.2 V at 300 A, n = 2 -> 2.17e-8 A

%% B - Reverse recovery with a softness factor (2023 Q1d)
trr = 6e-6;  didt = 80e6;  SF = 0.5;   % GIVEN: trr [s], di/dt [A/s] (80 A/us = 80e6), SF = tb/ta
% $$t_{rr} = t_a + t_b,\quad SF = t_b/t_a \Rightarrow t_a = \frac{t_{rr}}{1 + SF}$$
ta = trr/(1 + SF)                      % 4 us
tb = trr - ta                          % 2 us
% $$I_{RR} = t_a\,\frac{di}{dt}$$
IRR = ta*didt                          % 320 A
% $$Q_{RR} = \tfrac12 I_{RR}t_{rr}$$
QRR = IRR*trr/2                        % 960 uC
% Plot points: (0, 0) -> (ta, -IRR) -> (trr, 0), slope di/dt before the peak
t_pts_us = [0 ta trr]*1e6
i_pts = [0 -IRR 0]

%% B2 - Recovery when tb is negligible (slide 11, Rashid ex. 2.2)
trr2 = 3e-6;  didt2 = 30e6;            % GIVEN
% $$Q_{RR} = \tfrac12\frac{di}{dt}t_{rr}^2,\qquad I_{RR} = \sqrt{2Q_{RR}\,di/dt}$$
QRR2 = didt2*trr2^2/2                  % 135 uC
IRR2 = sqrt(2*QRR2*didt2)              % 90 A

%% C - Two diodes in series with sharing resistors (Assignment 2.1)
VDt = 5000;  IS1 = 30e-3;  IS2 = 35e-3;  R = 100e3;   % GIVEN
% $$I_{S1} + V_{D1}/R = I_{S2} + V_{D2}/R,\quad V_{D1} + V_{D2} = V_D$$
VD1 = (VDt + R*(IS2 - IS1))/2          % 2750 V
VD2 = VDt - VD1                        % 2250 V
% Equal sharing VD1 = VD2 = VD/2: pick R1, solve R2
R1 = 100e3;                            % GIVEN
R2 = (VDt/2)/(IS1 + VDt/(2*R1) - IS2)  % 125 kOhm

%% D - Diode + RC: precharged capacitor discharging (Assignment 2.2)
Rrc = 44;  C = 0.1e-6;  Vc0 = 220;  t = 2e-6;        % GIVEN
% $$I_p = V_{c0}/R,\quad W_R = \tfrac12 CV_{c0}^2,\quad v_c = V_{c0}e^{-t/RC}$$
Ip_rc = Vc0/Rrc                        % 5 A
W_R = C*Vc0^2/2                        % 2.42 mJ
vc_t = Vc0*exp(-t/(Rrc*C))             % 139.7 V

%% E - Diode + RL (Assignment 2.3)
Vs = 220;  Rrl = 4;  L = 5e-3;         % GIVEN
% $$I = V_s/R,\quad W = \tfrac12 LI^2,\quad di/dt|_0 = V_s/L$$
I_ss = Vs/Rrl                          % 55 A
W_L = L*I_ss^2/2                       % 7.56 J
didt0 = Vs/L                           % 44 000 A/s
% Freewheeling diode: after opening at t1 the current decays i = I1 exp(-t R/L)

%% F - Diode + LC (Assignment 2.4; charge reversal, no source)
Vs_lc = 0;  Vc0_lc = 220;  C_lc = 20e-6;  L_lc = 80e-6;   % GIVEN (Rashid reading: no source)
% $$I_p = (V_s - V_{c0})\sqrt{C/L},\quad t_1 = \pi\sqrt{LC},\quad v_c(t_1) = 2V_s - V_{c0}$$
Ip_lc = abs(Vs_lc - Vc0_lc)*sqrt(C_lc/L_lc)   % 110 A
t1_lc = pi*sqrt(L_lc*C_lc)                    % 125.66 us
Vc_end = 2*Vs_lc - Vc0_lc                     % -220 V (group reading Vs = 220, Vc0 = 0: +440 V)

%% G - Diode + RLC (Assignment 2.5)
Vs_r = 220;  L_r = 2e-3;  C_r = 0.05e-6;  R_r = 160;   % GIVEN, vc(0) = 0, i(0) = 0
% $$\alpha = \frac{R}{2L},\quad \omega_0 = \frac{1}{\sqrt{LC}},\quad \omega_r = \sqrt{\omega_0^2 - \alpha^2}$$
alpha_d = R_r/(2*L_r)                  % 40 000 1/s
w0 = 1/sqrt(L_r*C_r)                   % 100 000 rad/s
wr = sqrt(w0^2 - alpha_d^2)            % 91 652 rad/s (underdamped since alpha < w0)
% $$i(t) = \frac{V_s}{\omega_r L}e^{-\alpha t}\sin\omega_r t,\quad t_c = \pi/\omega_r$$
A2 = Vs_r/(wr*L_r)                     % 1.2 A
tc = pi/wr                             % 34.28 us
t_pk = atan(wr/alpha_d)/wr             % time of the peak
i_pk = A2*exp(-alpha_d*t_pk)*sin(wr*t_pk)     % 0.663 A
vc_end = Vs_r*(1 + exp(-alpha_d*pi/wr))       % 275.8 V
R_crit = 2*sqrt(L_r/C_r)               % 400 Ohm: above this, overdamped
