%% T07 - Switching regulators: buck, boost, buck-boost (CCM, DCM, critical L and C, ripple)
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Lossless, linear ramps. Matches: Assignment 3.5 (block A buck: k 0.4167,
%   L 145.8 uH, C 200 uF, Lc 5.83 mH, Cc 0.40 uF), 3.6 (block B boost: k 0.667,
%   dI 0.889 A, I2 1.944 A, dVc 60.6 mV, Lc 44.4 uH, Cc 0.444 uF), 3.7 (block C
%   buck-boost: Va -4 V, dVc 56.8 mV, dI 0.8 A, Ip 2.067 A, Lc 36 uH, Cc 1.56 uF).
%   The critical L of boost and buck-boost use the CORRECTED forms; slides
%   32/36 print one (1-k) less (133 uH / 48 uH), shown as Lc_slide.
%   Block D: DCM gains with K = 2Lf/R.
% Notes: [[Topic 5 - DC-DC Converters#7. Switching regulators: buck, boost, buck-boost (lecture deck slides 25–37)]]

%% A - Buck (Assignment 3.5)
Vs = 12;  Va = 5;  R = 500;  f = 25e3;  dVc = 20e-3;  dI = 0.8;   % GIVEN
% $$k = V_a/V_s$$
k = Va/Vs                              % 0.4167
% $$\Delta I = \frac{V_sk(1-k)}{fL} \Rightarrow L = \frac{V_sk(1-k)}{f\Delta I}$$
L = Vs*k*(1 - k)/(f*dI)                % 145.8 uH
% $$\Delta V_c = \frac{\Delta I}{8fC} \Rightarrow C = \frac{\Delta I}{8f\Delta V_c}$$
C = dI/(8*f*dVc)                       % 200 uF
% $$L_c = \frac{(1-k)R}{2f},\qquad C_c = \frac{1-k}{16Lf^2}$$
Lc = (1 - k)*R/(2*f)                   % 5.83 mH
Cc = (1 - k)/(16*L*f^2)                % 0.40 uF
Ia = Va/R
Is = k*Ia
I2 = Ia + dI/2                         % peak inductor/switch current
I1 = Ia - dI/2                         % negative here: L < Lc, so the real converter runs in DCM

%% B - Boost (Assignment 3.6)
Vs_b = 5;  Va_b = 15;  Ia_b = 0.5;  f_b = 25e3;  L_b = 150e-6;  C_b = 220e-6;   % GIVEN
% $$V_a = \frac{V_s}{1-k} \Rightarrow k = 1 - V_s/V_a$$
k_b = 1 - Vs_b/Va_b                    % 0.667
% $$\Delta I = \frac{V_sk}{fL}$$
dI_b = Vs_b*k_b/(f_b*L_b)              % 0.889 A
% $$I_s = I_L = \frac{I_a}{1-k},\quad I_2 = I_L + \Delta I/2$$
Is_b = Ia_b/(1 - k_b)                  % 1.5 A
I2_b = Is_b + dI_b/2                   % 1.944 A
% $$\Delta V_c = \frac{I_ak}{fC}$$
dVc_b = Ia_b*k_b/(f_b*C_b)             % 60.6 mV
R_b = Va_b/Ia_b
% $$L_c = \frac{k(1-k)^2R}{2f},\qquad C_c = \frac{k}{2fR}$$
Lc_b = k_b*(1 - k_b)^2*R_b/(2*f_b)     % 44.4 uH
Lc_b_slide = k_b*(1 - k_b)*R_b/(2*f_b) % 133 uH (slide 32, one (1-k) short)
Cc_b = k_b/(2*f_b*R_b)                 % 0.444 uF

%% C - Buck-boost (Assignment 3.7), output inverted
Vs_c = 12;  k_c = 0.25;  f_c = 25e3;  L_c = 150e-6;  C_c = 220e-6;  Ia_c = 1.25;   % GIVEN
% $$V_a = -\frac{V_sk}{1-k}$$
Va_c = -Vs_c*k_c/(1 - k_c)             % -4 V
% $$\Delta V_c = \frac{I_ak}{fC},\quad \Delta I = \frac{V_sk}{fL}$$
dVc_c = Ia_c*k_c/(f_c*C_c)             % 56.8 mV
dI_c = Vs_c*k_c/(f_c*L_c)              % 0.8 A
% $$I_L = \frac{I_a}{1-k},\quad I_p = I_L + \Delta I/2$$
IL_c = Ia_c/(1 - k_c)
Ip_c = IL_c + dI_c/2                   % 2.067 A
R_c = abs(Va_c)/Ia_c
% $$L_c = \frac{(1-k)^2R}{2f},\qquad C_c = \frac{k}{2fR}$$
Lc_c = (1 - k_c)^2*R_c/(2*f_c)         % 36 uH
Lc_c_slide = (1 - k_c)*R_c/(2*f_c)     % 48 uH (slide 36)
Cc_c = k_c/(2*f_c*R_c)                 % 1.56 uF

%% D - Discontinuous conduction (L below Lc): gains with K = 2Lf/R
k_d = 0.4;  L_d = 20e-6;  f_d = 50e3;  R_d = 10;   % GIVEN (own example)
% $$K = \frac{2Lf}{R}$$
K = 2*L_d*f_d/R_d                      % 0.2
% Boundaries: buck K < 1-k, boost K < k(1-k)^2, buck-boost K < (1-k)^2 means DCM
K_crit = [1 - k_d, k_d*(1 - k_d)^2, (1 - k_d)^2]
% $$M_{buck} = \frac{2}{1 + \sqrt{1 + 4K/k^2}},\quad M_{boost} = \frac{1 + \sqrt{1 + 4k^2/K}}{2},\quad |M_{bb}| = \frac{k}{\sqrt K}$$
M_buck = 2/(1 + sqrt(1 + 4*K/k_d^2))   % 0.580 (K < 1-k: DCM; CCM would give 0.4)
M_boost = (1 + sqrt(1 + 4*k_d^2/K))/2  % 1.525, NOT valid here: K = 0.2 > 0.144 so the boost is in CCM, M = 1/(1-k) = 1.667
M_bb = k_d/sqrt(K)                     % 0.894 (K < 0.36: DCM; CCM would give 0.667)
