%% T16 - Vibration: spring arrangements, payload, damping, isolator design for a target
% 34840 exam toolkit. Fill in the GIVEN blocks, run, read the printed lines.
%
% Solves: equivalent stiffness of springs in parallel / series and of a
% mass held between two springs, the natural frequency before and after a
% payload is added, damping ratio / loss factor / transmissibility at
% resonance, damped forced response and force into the floor, and the
% design question "which spring (f0, static deflection) gives X dB of
% isolation at frequency f?".
%
% Matches: Week 11 P1 (block A: (a), (d) one octave above (b), (c)),
% Week 11 P2 (block B: 53.05 Hz, 0.981 mm, 15.24 Hz), Week 11 P4 (block D:
% 20 dB at 25 Hz -> f0 = 7.54 Hz, deflection 4.4 mm). Blocks C and E are
% own examples (numbers computed independently in Python).
% Companion: T14 (f0 from deflection, T at a frequency, base excitation,
% blocked force), T17 (mobile floors, waves in solids).

%% Constants
g = 9.81;                  % [m/s^2] (Week 11 P4's official solution uses 9.82)

%% A - Two springs and two masses: which arrangement has which f0? (Week 11 P1)
% Parallel (same deflection): stiffnesses add. Series (same force): compliances add.
% A mass between a spring to the ceiling and one to the floor: PARALLEL (both push back).
% $$s_{par} = s_1 + s_2,\qquad \frac{1}{s_{ser}} = \frac{1}{s_1}+\frac{1}{s_2},\qquad f_0 = \frac{1}{2\pi}\sqrt{\frac{s_{eq}}{m_{eq}}}$$
s = 1000;  m = 1;                      % GIVEN one spring [N/m], one mass [kg] (any numbers: only ratios matter)
f_a = sqrt((s + s)/m)/(2*pi)           % (a) two springs side by side, one mass
f_b = sqrt(s/(2*m))/(2*pi)             % (b) one spring, two masses stacked
f_c = sqrt((s*s/(s + s))/m)/(2*pi)     % (c) two springs in a chain, one mass
f_d = sqrt((s + s)/m)/(2*pi)           % (d) mass between two springs = parallel
ratio_ad_bc = f_a/f_b                  % 2: (a) and (d) sit one octave above (b) and (c) (official)

%% B - Payload on a suspension (Week 11 P2: vibration exciter on 4 leaf springs)
n_spr = 4;  s_each = 0.5e3;            % GIVEN number of springs, each [N/m] (0.5 N/mm)
m_B = 0.018;  M_B = 0.200;             % GIVEN moving mass, payload [kg]
s_B = n_spr*s_each                     % parallel: 2000 N/m
f0_B = sqrt(s_B/m_B)/(2*pi)            % 53.05 Hz (official 53 Hz)
xi_stat_B = M_B*g/s_B                  % 0.981 mm extra sag from the payload (official ~1 mm)
f0_B_loaded = sqrt(s_B/(m_B + M_B))/(2*pi)   % 15.24 Hz (official 15.2 Hz)
% The payload is 11x the moving mass, so f0 falls by sqrt(12.1) = 3.5.

%% C - Damping: ratio, loss factor, Q, transmissibility at resonance (own example)
% $$\zeta = \frac{r}{2\sqrt{ms}} = \frac{r}{r_{crit}},\quad \eta = 2\zeta,\quad Q = \frac{1}{2\zeta},\quad T(\Omega{=}1) = \frac{\sqrt{1+(2\zeta)^2}}{2\zeta}\approx\frac{1}{2\zeta}$$
m_C = 100;  s_C = 98.1e3;  r_C = 313.2; % GIVEN [kg], [N/m], [N s/m]
f0_C = sqrt(s_C/m_C)/(2*pi)            % 4.98 Hz
zeta_C = r_C/(2*sqrt(m_C*s_C))         % 0.050
eta_C = 2*zeta_C
Q_C = 1/(2*zeta_C)
T_res_C = sqrt(1 + (2*zeta_C)^2)/(2*zeta_C)   % 10.05 -> +20.0 dB at resonance
T_res_dB_C = 20*log10(T_res_C)
% Far above resonance damping HURTS: at Omega = 5
Om_C = 5;
T_damped_dB_C = 20*log10(sqrt((1 + (2*zeta_C*Om_C)^2)/((1 - Om_C^2)^2 + (2*zeta_C*Om_C)^2)))   % -26.6 dB
T_undamped_dB_C = 20*log10(1/abs(1 - Om_C^2))                                                  % -27.6 dB

%% D - Design: which mount gives a target isolation at frequency f? (Week 11 P4)
% Undamped, above sqrt2 f0: T = 1/(Omega^2 - 1)  =>  Omega^2 = 1 + 1/T
% $$T = 10^{-\Delta L/20},\qquad f_0 = \frac{f}{\sqrt{1+1/T}},\qquad s = m(2\pi f_0)^2,\qquad \xi_0 = \frac{g}{(2\pi f_0)^2}$$
dL_D = 20;  f_D = 25;  m_D = 1.5;      % GIVEN isolation wanted [dB], at [Hz], mass [kg]
T_D = 10^(-dL_D/20)                    % 0.1 (Week 11 P4: |u/u_f| = 0.1)
f0_D = f_D/sqrt(1 + 1/T_D)             % 7.54 Hz (official 7.54 Hz)
s_D = m_D*(2*pi*f0_D)^2                % 3365 N/m (official 3.37e3)
xi0_D = g/(2*pi*f0_D)^2                % 4.37 mm static deflection (official 4.4 mm with g = 9.82)
% Rule of thumb check: f0 ~ 0.5/sqrt(xi0)
f0_rule_D = 0.5/sqrt(xi0_D)
% Several mounts share the load: each gets s_D/n, all deflect xi0_D.

%% E - Damped forced response and the force into a rigid floor (own example)
% $$x = \frac{F}{s-\omega^2 m+j\omega r},\qquad F_T = (s+j\omega r)\,x$$
F_E = 100;  f_E = 10;                  % GIVEN force amplitude [N], frequency [Hz]; uses m_C, s_C, r_C
w_E = 2*pi*f_E;
x_E = F_E/(s_C - w_E^2*m_C + 1j*w_E*r_C);
x_E_amp = abs(x_E)                     % 0.336 mm
v_E_amp = w_E*x_E_amp
a_E_amp = w_E^2*x_E_amp
FT_E_amp = abs((s_C + 1j*w_E*r_C)*x_E) % 33.7 N into the floor (T = 0.34)
