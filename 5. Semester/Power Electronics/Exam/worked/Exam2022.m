%% 62755 sample exam 9-Dec-2022 - worked numbers and figures
% Formula first (comment), then one plain MATLAB line, result printed.
% Run headless:  matlab -batch "Exam2022" < /dev/null   (figures go to the vault Images folder)
% Write-up: Obsidian/Courses/62755 Power Electronics/Exam Prep/Sample Exam 2022 - Worked.md
% Templates used: toolkit T02, T03, T06, T08, T10, T11.

set(groot, 'defaultFigureVisible', 'off');
img = '/home/mads/DTU/Obsidian/Courses/62755 Power Electronics/Images/Sample Exams/';
if ~exist(img, 'dir'), mkdir(img); end

%% Q1d - Shockley table and linear model (T02)
n_d = 1;  Is_d = 1e-15;  VT = 0.025;
V = 0:0.2:1
% $$I_D = I_S\left(e^{V_D/(nV_T)} - 1\right)$$
Q1_I = Is_d*(exp(V/(n_d*VT)) - 1)      % 0, 2.98e-12, 8.89e-9, 2.65e-5, 0.0790, 235.4 A
% Secant 0.8 -> 1.0 V: $$R_{on} = \frac{\Delta V}{\Delta I},\quad V_{on} = V_1 - R_{on}I_1$$
Q1_Ron = (V(6) - V(5))/(Q1_I(6) - Q1_I(5))   % 0.85 mOhm
Q1_Von = V(5) - Q1_Ron*Q1_I(5)               % 0.80 V
% Tangent at 10 A (alternative reading)
Q1_VQ = n_d*VT*log(10/Is_d + 1)              % 0.921 V
Q1_rd = n_d*VT/10                            % 2.5 mOhm
Q1_Von_t = Q1_VQ - n_d*VT                    % 0.896 V

%% Q2a - bridge, R = 2.5 Ohm only (L = 0, E = 0), Vs = 230 V rms (T03)
Vs = 230;  f = 50;  R = 2.5;  L = 6.5e-3;  E = 10;
Vm = sqrt(2)*Vs                        % 325.27 V
Q2a_Vdc = 2*Vm/pi                      % 207.07 V
Q2a_Idc = Q2a_Vdc/R                    % 82.83 A
Q2a_Vrms = Vs                          % 230 V
Q2a_Irms = Vs/R                        % 92 A
Q2a_Ipk = Vm/R                         % 130.1 A

%% Q2c - RL + E load: steady-state I0 at wt = 0 (T03)
w = 2*pi*f;
Z = sqrt(R^2 + (w*L)^2)                % 3.228 Ohm
theta = atand(w*L/R)                   % 39.24 deg
% $$I_0 = \frac{\sqrt2V_s}{Z}\,\frac{1 + e^{-(R/L)(\pi/\omega)}}{1 - e^{-(R/L)(\pi/\omega)}}\sin\theta - \frac ER$$
Q2c_I0 = sqrt(2)*Vs/Z*(1 + exp(-R/L*pi/w))/(1 - exp(-R/L*pi/w))*sind(theta) - E/R   % 62.53 A
io = @(x) sqrt(2)*Vs/Z*sin(x - theta*pi/180) + (Q2c_I0 + E/R + sqrt(2)*Vs/Z*sind(theta))*exp(-R/(w*L)*x) - E/R;
Q2c_imax = max(io(linspace(0, pi, 2001)))   % 105.58 A
Q2c_Idc = integral(io, 0, pi)/pi            % 78.83 A
Q2c_Iorms = sqrt(integral(@(x) io(x).^2, 0, pi)/pi)   % 81.46 A
Q2c_IDav = Q2c_Idc/2                   % 39.41 A
Q2c_IDrms = Q2c_Iorms/sqrt(2)          % 57.60 A
Q2c_PF = (Q2c_Iorms^2*R + E*Q2c_Idc)/(Vs*Q2c_Iorms)   % 0.9275
Q2c_x = E/Vm                           % 0.031: far below the boundary, so continuous

%% Q2d - PIV
Q2d_PIV = Vm                           % 325.3 V

%% Q2e - highly inductive load: square-wave input current
Q2e_HF = sqrt((pi*sqrt(2)/4)^2 - 1)    % 48.34 %
Q2e_PF = 4/(pi*sqrt(2))                % 0.9003

%% Q3 - chopper into R-L (E = 0) (T06)
Vs3 = 230;  R3 = 10;  L3 = 10e-3;  f3 = 10e3;  k = 0.5;  E3 = 0;
T3 = 1/f3;
z = T3*R3/L3                           % 0.1
Q3_I1 = Vs3/R3*(exp(k*z) - 1)/(exp(z) - 1) - E3/R3       % (b) 11.213 A
Q3_I2 = Vs3/R3*(exp(-k*z) - 1)/(exp(-z) - 1) - E3/R3     % (c) 11.787 A
Q3_dI = Q3_I2 - Q3_I1                  % (d) 0.575 A (k = 0.5 is already the worst case)
Q3_dImax = Vs3/R3*tanh(R3/(4*f3*L3))   % (d) same
Q3_dI_approx = Vs3/(4*f3*L3)           % 0.575 A
Q3_Ia = (k*Vs3 - E3)/R3                % (e) 11.50 A
i1 = @(t) Q3_I1*exp(-t*R3/L3) + (Vs3 - E3)/R3*(1 - exp(-t*R3/L3));
Q3_Is = integral(i1, 0, k*T3)/T3       % 5.751 A
Q3_Ri = Vs3/Q3_Is                      % (f) 39.99 Ohm
Q3_Ri_kIa = Vs3/(k*Q3_Ia)              % 40.0 Ohm
Q3_Ri_slide = Vs3/Q3_Ia                % 20.0 Ohm (Vs/Ia, R-load form)
% (g) reading 1: exact model, E = 0 -> I1 > 0 for every L > 0 (no finite critical L)
Q3_I1_at_100uH = Vs3/R3*(exp(k*T3*R3/100e-6) - 1)/(exp(T3*R3/100e-6) - 1)   % 0.154 A, still > 0
% (g) reading 2: linear ripple, dI = 2 Ia -> $$L_c = \frac{(1-k)R}{2f}$$
Q3_Lc_linear = (1 - k)*R3/(2*f3)       % 250 uH
Q3_I1_at_Lc = Vs3/R3*(exp(k*T3*R3/Q3_Lc_linear) - 1)/(exp(T3*R3/Q3_Lc_linear) - 1)   % 2.74 A: exact model still continuous

%% Q4c - square-wave inverter, R = 5 Ohm, Vs = 48 V (T08); [full bridge, half bridge]
nb = [2 1];  Vs4 = 48;  R4 = 5;
Vsq = nb*Vs4/2                         % 48 / 24 V
Q4_Vo1 = 4*Vsq/(pi*sqrt(2))            % (1) 43.22 / 21.61 V
Q4_Po = Vsq.^2/R4                      % (2) 460.8 / 115.2 W
Q4_Ip = Vsq/R4                         % (3) peak 9.6 / 4.8 A
Q4_IQav = Q4_Ip/2                      % (3) average 4.8 / 2.4 A
Q4_VBR = [Vs4 Vs4]                     % (4) 48 V
Q4_Is = Q4_Po/Vs4                      % (5) 9.6 / 2.4 A
nn = 1:2:1999;
Vn = 4./(nn*pi);                       % per unit of Vsq (peaks)
Q4_THD = sqrt(1 - (4/(pi*sqrt(2)))^2)/(4/(pi*sqrt(2)))   % (6) 48.34 %
Q4_DF = sqrt(sum((Vn(2:end)./nn(2:end).^2).^2))/Vn(1)    % (7) 3.80 %
Q4_HF3 = 1/3                           % (8) LOH = 3rd, HF3 = 33.3 %
Q4_DF3 = (1/3)/9                       % 3.70 %

%% Q5f - full converter, R only, alpha = 30 deg, Vs = 220 V rms (T11)
alpha5 = 30;  Vs5 = 220;  R5 = 10;
Vm5 = sqrt(2)*Vs5;
Q5_Vdc = Vm5/pi*(1 + cosd(alpha5))     % 184.80 V
Q5_Vrms = Vm5/sqrt(2)*sqrt((pi - alpha5*pi/180 + sind(2*alpha5)/2)/pi)   % 216.81 V
Q5_Idc = Q5_Vdc/R5                     % 18.48 A
Q5_vo_jump = Vm5*sind(alpha5)          % 155.6 V at the firing instant

%% Q6b - 5-level diode-clamped leg: switching table (T10)
m = 5;
Q6b_level_V_over_Vdc = ((m - 1):-1:0)'/(m - 1)            % 1, 3/4, 1/2, 1/4, 0
Q6b_Sa = double(repmat(1:(m - 1), m, 1) > (m - 1) - ((m - 1):-1:0)')   % columns Sa1..Sa4
Q6b_Sa_prime = 1 - Q6b_Sa                                 % columns S'a1..S'a4

%% Q6c - full converter, 220 V 50 Hz, transformer 2:1, alpha = 45 deg, ripple-free Ia (T11)
Vp = 220;  ratio = 2;  alpha6 = 45;
Q6_Vs = Vp/ratio                       % 110 V (2:1 = Np:Ns, step-down)
Q6_Vm = sqrt(2)*Q6_Vs
Q6_Vdc = 2*Q6_Vm/pi*cosd(alpha6)       % (1) 70.03 V
Q6_Vrms = Q6_Vs                        % (2) 110 V
Q6_HF = sqrt((pi*sqrt(2)/4)^2 - 1)     % (3) 48.34 %
Q6_DF = cosd(alpha6)                   % (4) 0.7071
Q6_PF = 2*sqrt(2)/pi*cosd(alpha6)      % (5) 0.6366
Q6_Vdc_if_1to2 = 2*sqrt(2)*440/pi*cosd(alpha6)   % 280.1 V if 2:1 meant step-up
Q6_Vdc_if_220 = 2*sqrt(2)*220/pi*cosd(alpha6)    % 140.1 V if 220 V were the secondary

%% Figures (light theme, invisible)
c1 = [0 0.447 0.741];  c2 = [0.85 0.325 0.098];  c3 = [0.466 0.674 0.188];  c4 = [0.494 0.184 0.556];
% Q1d I-V curve
fig = figure('Color', 'w', 'Position', [0 0 760 330]);  theme(fig, 'light');
vv = linspace(0, 1, 1001);  ii = Is_d*(exp(vv/VT) - 1);
subplot(1,2,1); plot(vv, ii, 'Color', c1, 'LineWidth', 1.6); hold on; plot(V, Q1_I, 'o', 'Color', c2); plot([Q1_Von 1], [0 (1 - Q1_Von)/Q1_Ron], '--', 'Color', c3);
xlabel('V_D (V)'); ylabel('I_D (A)'); grid on; title('linear axes'); legend('Shockley', 'table', 'secant 0.8-1.0 V', 'Location', 'northwest');
subplot(1,2,2); semilogy(vv(2:end), ii(2:end), 'Color', c1, 'LineWidth', 1.6); hold on; semilogy(V(2:end), Q1_I(2:end), 'o', 'Color', c2);
xlabel('V_D (V)'); ylabel('I_D (A)'); grid on; title('log axis: 57.6 mV per decade');
exportgraphics(fig, [img 'E22_Q1d.png'], 'Resolution', 130); close(fig);
% Q2a/b R-only bridge
fig = figure('Color', 'w', 'Position', [0 0 760 420]);  theme(fig, 'light');
th = linspace(0, 4*pi, 2001);  vs = Vm*sin(th);
subplot(2,1,1); plot(th/pi, vs, ':', 'Color', [0.5 0.5 0.5]); hold on; plot(th/pi, abs(vs), 'Color', c1, 'LineWidth', 1.6); yline(Q2a_Vdc, '--', 'V_{dc} = 207 V'); ylabel('v (V)'); grid on; legend('v_s', 'v_o', 'Location', 'eastoutside'); title('2022 Q2a/b: bridge with R only (L = 0, V_x = 0)');
subplot(2,1,2); plot(th/pi, (vs > 0).*vs/R, 'Color', c2, 'LineWidth', 1.4); hold on; plot(th/pi, (vs < 0).*(-vs)/R, '--', 'Color', c3, 'LineWidth', 1.4); ylabel('i (A)'); xlabel('\omegat / \pi'); grid on; legend('i_{D1} = i_{D2}', 'i_{D3} = i_{D4}', 'Location', 'eastoutside');
exportgraphics(fig, [img 'E22_Q2ab.png'], 'Resolution', 130); close(fig);
% Q2c R-L-E waveforms
fig = figure('Color', 'w', 'Position', [0 0 760 420]);  theme(fig, 'light');
x = linspace(0, 2*pi, 2001);  iox = io(mod(x, pi));
subplot(2,1,1); plot(x*180/pi, abs(Vm*sin(x)), 'Color', c1, 'LineWidth', 1.5); ylabel('v_o (V)'); grid on; title(sprintf('2022 Q2c: R 2.5 \\Omega, L 6.5 mH, E 10 V, I_0 = %.2f A', Q2c_I0)); xlim([0 360]);
subplot(2,1,2); plot(x*180/pi, iox, 'Color', c2, 'LineWidth', 1.6); hold on; plot(x*180/pi, iox.*(x < pi), '--', 'Color', c3); plot(x*180/pi, iox.*(x >= pi), ':', 'Color', c4, 'LineWidth', 1.4);
ylabel('i (A)'); xlabel('\omegat (deg)'); grid on; xlim([0 360]); legend('i_o', 'i_{D1} = i_{D2}', 'i_{D3} = i_{D4}', 'Location', 'eastoutside');
exportgraphics(fig, [img 'E22_Q2c.png'], 'Resolution', 130); close(fig);
% Q3a chopper principle and Q3 current
fig = figure('Color', 'w', 'Position', [0 0 760 420]);  theme(fig, 'light');
tq = linspace(0, 3*T3, 3001);  tm = mod(tq, T3);  on = tm < k*T3;
iq = on.*(Q3_I1*exp(-tm*R3/L3) + Vs3/R3*(1 - exp(-tm*R3/L3))) + (~on).*(Q3_I2*exp(-(tm - k*T3)*R3/L3));
subplot(2,1,1); plot(tq*1e6, Vs3*on, 'Color', c1, 'LineWidth', 1.6); hold on; yline(k*Vs3, '--', 'V_a = kV_s'); ylabel('v_o (V)'); grid on; ylim([-20 260]); title('2022 Q3a: chopper, k = 0.5, f = 10 kHz');
subplot(2,1,2); plot(tq*1e6, iq, 'Color', c2, 'LineWidth', 1.6); hold on; yline(Q3_I1, ':', 'I_1'); yline(Q3_I2, ':', 'I_2'); ylabel('i_o (A)'); xlabel('t (\mus)'); grid on;
exportgraphics(fig, [img 'E22_Q3.png'], 'Resolution', 130); close(fig);
% Q5f controlled rectifier alpha = 30
fig = figure('Color', 'w', 'Position', [0 0 760 300]);  theme(fig, 'light');
th = linspace(0, 720, 7201);  fired = mod(th, 180) >= alpha5;
plot(th, abs(Vm5*sind(th)), ':', 'Color', [0.5 0.5 0.5]); hold on; plot(th, abs(Vm5*sind(th)).*fired, 'Color', c1, 'LineWidth', 1.8); yline(Q5_Vdc, '--', 'V_{dc} = 185 V');
xlabel('\omegat (deg)'); ylabel('v_o (V)'); grid on; xlim([0 720]); title('2022 Q5f: full converter, R only, \alpha = 30^\circ (T1,T2 at 30^\circ, T3,T4 at 210^\circ)');
exportgraphics(fig, [img 'E22_Q5f.png'], 'Resolution', 130); close(fig);
% Q6b gating sequence for one cycle (switching angles 15, 40 deg as an example)
fig = figure('Color', 'w', 'Position', [0 0 760 560]);  theme(fig, 'light');
th = linspace(0, 360, 7201);  a = [15 40];
q = mod(th, 180);  q(q > 90) = 180 - q(q > 90);  stepn = (q >= a(1)) + (q >= a(2));
lev = 2 + sign(sind(th)).*stepn;                       % 0..4 = number of upper switches on (level from the bottom rail)
subplot(5,1,1); plot(th, (lev - 2)/4, 'Color', c1, 'LineWidth', 1.8); ylabel('v_{an}/V_{dc}'); grid on; xlim([0 360]); title('2022 Q6b: 5-level diode-clamped leg, levels referred to the middle node');
for s = 1:4
    subplot(5,1,s+1); plot(th, lev >= 5 - s, 'Color', c2, 'LineWidth', 1.6); ylim([-0.2 1.2]); xlim([0 360]); grid on; ylabel(sprintf('S_{a%d}', s));
end
xlabel('\omegat (deg);  S''_{ak} = NOT S_{ak}');
exportgraphics(fig, [img 'E22_Q6b.png'], 'Resolution', 130); close(fig);
disp('figures written')
