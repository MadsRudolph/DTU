%% T06 - DC chopper (step-down and step-up): R load, R-L-E load, ripple, rms, Ri, continuity, critical L
% 62755 exam toolkit. Fill in the GIVEN lines, run, read the printed lines.
%
% Block B works on VECTORS: each column is one case, so you can compare
% several k, f or L at once. Pre-filled columns:
%   1 = exam 2023 Q3b (220 V, 10 Ohm, 15 mH, 50 kHz, k 0.8, E 20 V):
%       I1 15.577, I2 15.623, dI 46.9 mA, dImax 73.3 mA, Ia 15.60, Ri 17.63, xc 0.799
%   2 = Assignment 3.2 (220 V, 5 Ohm, 7.5 mH, 1 kHz, k 0.5, E 0):
%       I1 18.37, I2 25.63, dI 7.27, Ia 22, Io 22.10, Ri 19.82, IR 15.77 (Lecture 5 table)
%   3 = exam 2022 Q3 (230 V, 10 Ohm, 10 mH, 10 kHz, k 0.5, E 0):
%       I1 11.213, I2 11.787, dI 0.575, Ia 11.50, Ri 39.99
% Block A: Assignment 3.1 (Va 109 V, Vo 154.1 V, eta 99.09 %, Ri 20.18, RF 1, V1 98.1 V).
% Block D: Assignment 3.3 (L = 27.5 mH).  Block E: Assignment 3.4 step-up (3.64 / 4.41 / 0.769 A).
% Notes: [[Topic 5 - DC-DC Converters#4. Step-down chopper with an RL + E load (slides 10–14)]]

%% A - Step-down chopper, resistive load, switch drop vch (Assignment 3.1)
Vs_A = 220;  R_A = 10;  k_A = 0.5;  vch = 2;     % GIVEN
% $$V_a = k(V_s - v_{ch}),\quad V_o = \sqrt k(V_s - v_{ch})$$
Va_A = k_A*(Vs_A - vch)                % 109 V
Vo_A = sqrt(k_A)*(Vs_A - vch)          % 154.1 V
% $$P_o = \frac{k(V_s - v_{ch})^2}{R},\quad P_i = \frac{kV_s(V_s - v_{ch})}{R},\quad \eta = P_o/P_i$$
Po_A = k_A*(Vs_A - vch)^2/R_A
Pi_A = k_A*Vs_A*(Vs_A - vch)/R_A
eta_A = Po_A/Pi_A                      % 0.9909
% $$R_i = \frac{V_s}{I_a} = \frac{V_s}{k(V_s - v_{ch})/R}$$
Ri_A = Vs_A/(k_A*(Vs_A - vch)/R_A)     % 20.18 Ohm
% $$RF = \sqrt{1/k - 1}$$
RF_A = sqrt(1/k_A - 1)                 % 1.0
% $$V_1 = \frac{\sqrt2(V_s - v_{ch})}{\pi}\sin\pi k\ \text{(rms fundamental)}$$
V1_A = sqrt(2)*(Vs_A - vch)/pi*sin(pi*k_A)   % 98.1 V
% n-th harmonic peak: 2(Vs - vch)/(n pi) |sin(n pi k)|

%% B - Step-down chopper with R-L-E load (continuous current), vectors = cases
Vs = [220 220 230];  R = [10 5 10];  L = [15e-3 7.5e-3 10e-3];   % GIVEN
f = [50e3 1e3 10e3];  k = [0.8 0.5 0.5];  E = [20 0 0];          % GIVEN
T = 1./f;
% $$z = \frac{TR}{L}$$
z = T.*R./L
% $$I_1 = \frac{V_s}{R}\,\frac{e^{kz} - 1}{e^{z} - 1} - \frac ER,\qquad I_2 = \frac{V_s}{R}\,\frac{e^{-kz} - 1}{e^{-z} - 1} - \frac ER$$
I1 = Vs./R.*(exp(k.*z) - 1)./(exp(z) - 1) - E./R
I2 = Vs./R.*(exp(-k.*z) - 1)./(exp(-z) - 1) - E./R
% $$\Delta I = I_2 - I_1,\qquad \Delta I_{max}\ (k = 0.5) = \frac{V_s}{R}\tanh\frac{R}{4fL} \approx \frac{V_s}{4fL}$$
dI = I2 - I1
dImax = Vs./R.*tanh(R./(4*f.*L))
% $$I_a = \frac{kV_s - E}{R}$$
Ia = (k.*Vs - E)./R
% Exact rms: integrate the two exponentials (mode 1: 0..kT, mode 2: 0..(1-k)T)
i1 = @(t) I1.*exp(-t.*R./L) + (Vs - E)./R.*(1 - exp(-t.*R./L));
i2 = @(t) I2.*exp(-t.*R./L) - E./R.*(1 - exp(-t.*R./L));
Io = sqrt((k.*integral(@(u) i1(u.*k.*T).^2, 0, 1, 'ArrayValued', true) + (1 - k).*integral(@(u) i2(u.*(1 - k).*T).^2, 0, 1, 'ArrayValued', true)))
Io_lin = sqrt(I1.^2 + I1.*(I2 - I1) + (I2 - I1).^2/3)     % Rashid's straight-line approximation
% Source current = load current while the switch is on:
% $$I_s = \frac1T\int_0^{kT} i_1\,dt \approx kI_a,\qquad R_i = \frac{V_s}{I_s},\qquad I_R = \sqrt{\frac1T\int_0^{kT}i_1^2dt}$$
Is = k.*integral(@(u) i1(u.*k.*T), 0, 1, 'ArrayValued', true)
Ri = Vs./Is                            % 17.63 / 19.82 / 39.99 Ohm
Ri_approx = Vs./(k.*Ia)                % 17.63 / 20 / 40 (V_s/(k I_a))
IR = sqrt(k.*integral(@(u) i1(u.*k.*T).^2, 0, 1, 'ArrayValued', true))
% Continuity: x = E/Vs must stay below
% $$x_c = \frac{e^{kz} - 1}{e^{z} - 1}$$
x = E./Vs
xc = (exp(k.*z) - 1)./(exp(z) - 1)
continuous = x <= xc
% Critical L for case 1 (I1 = 0 with its E; with E = 0 there is none):
L_crit_1 = fzero(@(LL) Vs(1)/R(1)*(exp(k(1)*T(1)*R(1)/LL) - 1)/(exp(T(1)*R(1)/LL) - 1) - E(1)/R(1), [1e-6 L(1)])   % 16.7 uH
% Linear-ripple (buck-regulator) reading dI = 2 Ia: Lc = (1-k) R/(2f)
Lc_linear = (1 - k).*R./(2*f)          % 2022 Q3g reading 2: 250 uH

%% D - L for a ripple limit (Assignment 3.3: worst case k = 0.5)
Vs_D = 550;  Ia_D = 200;  f_D = 250;  ripple = 0.10;   % GIVEN
% $$\Delta I_{max} \approx \frac{V_s}{4fL} \Rightarrow L = \frac{V_s}{4f\,\Delta I}$$
L_D = Vs_D/(4*f_D*ripple*Ia_D)         % 27.5 mH

%% E - Step-up chopper into R-E (Assignment 3.4)
Vs_E = 10;  f_E = 1e3;  R_E = 5;  L_E = 6.5e-3;  E_E = 0;  k_E = 0.5;   % GIVEN
z_E = R_E/(f_E*L_E)
% $$I_1 = \frac{V_skz}{R}\frac{e^{-(1-k)z}}{1 - e^{-(1-k)z}} + \frac{V_s - E}{R},\qquad I_2 = \frac{V_skz}{R}\frac{1}{1 - e^{-(1-k)z}} + \frac{V_s - E}{R}$$
I1_E = Vs_E*k_E*z_E/R_E*exp(-(1 - k_E)*z_E)/(1 - exp(-(1 - k_E)*z_E)) + (Vs_E - E_E)/R_E   % 3.64 A
I2_E = Vs_E*k_E*z_E/R_E/(1 - exp(-(1 - k_E)*z_E)) + (Vs_E - E_E)/R_E                        % 4.41 A
% $$\Delta I = \frac{V_s}{L}kT$$
dI_E = Vs_E*k_E/(f_E*L_E)              % 0.769 A
Vo_E_ideal = Vs_E/(1 - k_E)            % ideal step-up output
