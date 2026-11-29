%% 62755 sample exam 8-Dec-2023 - worked numbers and figures
% Formula first (comment), then one plain MATLAB line, result printed.
% Run headless:  matlab -batch "Exam2023" < /dev/null   (figures go to the vault Images folder)
% Write-up: Obsidian/Courses/62755 Power Electronics/Exam Prep/Sample Exam 2023 - Worked.md
% Templates used: toolkit T01, T02, T03, T05, T06, T08, T10, T11.

set(groot, 'defaultFigureVisible', 'off');
img = '/home/mads/DTU/Obsidian/Courses/62755 Power Electronics/Images/Sample Exams/';
if ~exist(img, 'dir'), mkdir(img); end

%% Q1c - rms and average of the pulse current (T01)
Ip = 100;  T0 = 10e-3;  T = 20e-3;
% Reading A: one half-sine of width T0 per period T
% $$I_{avg} = \frac{2I_pT_0}{\pi T},\quad I_{rms} = I_p\sqrt{\frac{T_0}{2T}}$$
Q1c_Iavg_A = 2*Ip*T0/(pi*T)            % 31.83 A
Q1c_Irms_A = Ip*sqrt(T0/(2*T))         % 50.00 A
% Reading B: the figure as drawn (pulses back to back = full-wave rectified sine)
Q1c_Iavg_B = 2*Ip/pi                   % 63.66 A
Q1c_Irms_B = Ip/sqrt(2)                % 70.71 A

%% Q1d - reverse recovery with softness factor (T02)
trr = 6e-6;  didt = 80e6;  SF = 0.5;
% $$t_a = \frac{t_{rr}}{1 + SF},\quad I_{RR} = t_a\frac{di}{dt},\quad Q_{RR} = \tfrac12I_{RR}t_{rr}$$
Q1d_ta = trr/(1 + SF)                  % 4 us
Q1d_tb = trr - Q1d_ta                  % 2 us
Q1d_IRR = Q1d_ta*didt                  % 320 A
Q1d_QRR = Q1d_IRR*trr/2                % 960 uC
Q1d_IRR_noSF = trr*didt                % 480 A if SF were ignored
Q1d_QRR_noSF = didt*trr^2/2            % 1440 uC if SF were ignored

%% Q2a - single-phase bridge, R = 10 Ohm, Vm = 230 V (T03)
Vm = 230;  R = 10;
Q2_Vdc = 2*Vm/pi                       % 146.42 V
Q2_Vrms = Vm/sqrt(2)                   % 162.63 V
Q2_Idc = Q2_Vdc/R                      % 14.64 A
Q2_Irms = Q2_Vrms/R                    % 16.26 A
Q2_Pdc = Q2_Vdc*Q2_Idc                 % 2144 W
Q2_Pac = Q2_Vrms*Q2_Irms               % 2645 W
Q2_eta = Q2_Pdc/Q2_Pac                 % (1) 0.8106
Q2_FF = Q2_Vrms/Q2_Vdc                 % (2) 1.1107
Q2_RF = sqrt(Q2_FF^2 - 1)              % (3) 0.4834
Q2_Vs = Vm/sqrt(2);  Q2_Is = Q2_Irms;  % bridge: secondary current = load current
Q2_TUF = Q2_Pdc/(Q2_Vs*Q2_Is)          % (4) 0.8106
Q2_PIV = Vm                            % (5) 230 V
Q2_CF = (Vm/R)/Q2_Is                   % (6) 1.4142
Q2_PF = Q2_Pac/(Q2_Vs*Q2_Is)           % (7) 1.000

%% Q2c - illustration only: a smoothing capacitor (own value C = 10 mF, 50 Hz)
C_ill = 10e-3;  f_ill = 50;
Q2c_Vrpp = Vm/(2*f_ill*R*C_ill)        % 23 V ripple for this C
Q2c_Vdc = Vm - Vm/(4*f_ill*R*C_ill)    % 218.5 V

%% Q3b - chopper into R-L-E (T06)
Vs = 220;  Rl = 10;  L = 15e-3;  f = 50e3;  k = 0.8;  E = 20;
Tp = 1/f;
z = Tp*Rl/L                            % 0.01333
% $$I_1 = \frac{V_s}{R}\frac{e^{kz} - 1}{e^z - 1} - \frac ER,\quad I_2 = \frac{V_s}{R}\frac{e^{-kz} - 1}{e^{-z} - 1} - \frac ER$$
Q3_I1 = Vs/Rl*(exp(k*z) - 1)/(exp(z) - 1) - E/Rl          % (i) 15.577 A
Q3_I2 = Vs/Rl*(exp(-k*z) - 1)/(exp(-z) - 1) - E/Rl        % (ii) 15.623 A
Q3_dI = Q3_I2 - Q3_I1                  % (iii) at k = 0.8: 46.9 mA
Q3_dImax = Vs/Rl*tanh(Rl/(4*f*L))      % (iii) worst case k = 0.5: 73.3 mA
Q3_Ia = (k*Vs - E)/Rl                  % (iv) 15.60 A
i1 = @(t) Q3_I1*exp(-t*Rl/L) + (Vs - E)/Rl*(1 - exp(-t*Rl/L));
i2 = @(t) Q3_I2*exp(-t*Rl/L) - E/Rl*(1 - exp(-t*Rl/L));
Q3_Io = sqrt((integral(@(t) i1(t).^2, 0, k*Tp) + integral(@(t) i2(t).^2, 0, (1 - k)*Tp))/Tp)   % (v) 15.60 A
Q3_Is = integral(i1, 0, k*Tp)/Tp       % average source current 12.48 A
Q3_Ri = Vs/Q3_Is                       % (vi) 17.63 Ohm
Q3_Ri_slide = Vs/Q3_Ia                 % 14.10 Ohm if Ri = Vs/Ia is used
Q3_x = E/Vs                            % (vii) 0.0909
Q3_xc = (exp(k*z) - 1)/(exp(z) - 1)    % (vii) 0.799 -> x < xc: continuous
Q3_Lcrit = fzero(@(LL) Vs/Rl*(exp(k*Tp*Rl/LL) - 1)/(exp(Tp*Rl/LL) - 1) - E/Rl, [1e-6 L])   % 16.7 uH

%% Q3c - 7-level cascaded inverter: 3 H-bridges (T10), example angles
s = 3;  Vcell = 100;                   % example cell voltage
Q3c_levels = 2*s + 1                   % 7
Q3c_alpha = asind(((1:s) - 0.5)/s)     % 9.59, 30, 56.44 deg (equal-area choice)
nn = 1:2:1999;
Vn = 4*Vcell./(nn*pi).*sum(cosd(Q3c_alpha.'*nn), 1);
Q3c_V1 = Vn(1)                         % 306.2 V peak fundamental
Q3c_Vrms = Vcell*sqrt(2/pi*sum((2*(1:s) - 1).*(pi/2 - Q3c_alpha*pi/180)))
Q3c_THD = sqrt(Q3c_Vrms^2 - (Q3c_V1/sqrt(2))^2)/(Q3c_V1/sqrt(2))   % 12.2 %

%% Q3d(ii) - full converter, R only, alpha = 45 deg, Vs = 220 V rms (T11)
alpha = 45;  Vs_d = 220;  R_d = 10;
Vm_d = sqrt(2)*Vs_d;
% $$V_{dc} = \frac{V_m}{\pi}(1 + \cos\alpha),\quad V_{rms} = \frac{V_m}{\sqrt2}\sqrt{\frac1\pi\left(\pi - \alpha + \frac{\sin2\alpha}{2}\right)}$$
Q3d_Vdc = Vm_d/pi*(1 + cosd(alpha))    % 169.06 V
Q3d_Vrms = Vm_d/sqrt(2)*sqrt((pi - alpha*pi/180 + sind(2*alpha)/2)/pi)   % 209.77 V
Q3d_Idc = Q3d_Vdc/R_d                  % 16.91 A
Q3d_vo_at_alpha = Vm_d*sind(alpha)     % jump to 220 V at the firing instant
Q3d_Vdc_continuous = 2*Vm_d/pi*cosd(alpha)   % 140.0 V if the load were highly inductive

%% Q4c - full bridge, RLC load, 50 Hz, Vs = 230 V (T08)
Vs4 = 230;  R4 = 10;  L4 = 50e-3;  C4 = 200e-6;  f4 = 50;
w4 = 2*pi*f4;
n = 1:2:1999;
Vn_pk = 4*Vs4./(n*pi);
Zn = sqrt(R4^2 + (n*w4*L4 - 1./(n*w4*C4)).^2);
thn = atand((n*w4*L4 - 1./(n*w4*C4))/R4);
In_pk = Vn_pk./Zn;
Q4_table = [n(1:5); Vn_pk(1:5); Zn(1:5); thn(1:5); In_pk(1:5)].'   % (i) n, Vn, Zn, theta_n, In (peaks)
Q4_Io1 = In_pk(1)/sqrt(2)              % (ii) 20.70 A
Q4_Io = sqrt(sum(In_pk.^2/2))          % 20.78 A
Q4_THD = sqrt(Q4_Io^2 - Q4_Io1^2)/Q4_Io1   % (iii) 8.37 %
Q4_P0 = Q4_Io^2*R4                     % (iv) 4316 W
Q4_P01 = Q4_Io1^2*R4                   % (iv) 4286 W
Q4_Is = Q4_P0/Vs4                      % (v) 18.77 A
Q4_IQrms = Q4_Io/sqrt(2)               % (vi) 14.69 A
Q4_Ip_sum9 = sum(In_pk(n <= 9))        % (vi) 32.94 A (Rashid's sum of peaks)
tt = linspace(0, 1/f4, 20001);
io_t = sum(In_pk.'.*sin(n.'*w4.*tt - thn.'*pi/180), 1);
Q4_Ip_true = max(abs(io_t))            % (vi) 29.27 A
Q4_t_diode_ms = sum(io_t(tt < 1/(2*f4)) < 0)*(tt(2) - tt(1))*1e3   % 0.27 ms per half cycle

%% Figures (light theme, invisible)
c1 = [0 0.447 0.741];  c2 = [0.85 0.325 0.098];  c3 = [0.466 0.674 0.188];  c4 = [0.494 0.184 0.556];
% Q1c both readings
fig = figure('Color', 'w', 'Position', [0 0 760 330]);  theme(fig, 'light');
t = linspace(0, 0.06, 3001);
plot(t*1e3, Ip*sin(pi*t/T0).*(mod(t, T) < T0), 'Color', c1, 'LineWidth', 1.5); hold on
plot(t*1e3, Ip*abs(sin(pi*t/T0)) + 2, '--', 'Color', c2, 'LineWidth', 1.2);
xlabel('t (ms)'); ylabel('i (A)'); grid on; legend('Reading A: one pulse per T = 20 ms', 'Reading B: figure as drawn', 'Location', 'southoutside', 'Orientation', 'horizontal');
title('2023 Q1c: the two readings'); exportgraphics(fig, [img 'E23_Q1c.png'], 'Resolution', 130); close(fig);
% Q1d recovery
fig = figure('Color', 'w', 'Position', [0 0 600 320]);  theme(fig, 'light');
plot([-2 0 4 6 8], [160 0 -320 0 0], 'Color', c1, 'LineWidth', 1.8); hold on; yline(0, 'k');
xline(0, ':'); xline(4, ':'); xline(6, ':'); text(1.6, -40, 't_a = 4 \mus'); text(4.3, -40, 't_b = 2 \mus'); text(4.2, -300, 'I_{RR} = 320 A');
xlabel('t (\mus, 0 = current zero crossing)'); ylabel('i_D (A)'); grid on; title('2023 Q1d: t_{rr} = 6 \mus, SF = 0.5, Q_{RR} = 960 \muC (shaded)');
fill([0 4 6], [0 -320 0], c1, 'FaceAlpha', 0.15, 'EdgeColor', 'none');
exportgraphics(fig, [img 'E23_Q1d.png'], 'Resolution', 130); close(fig);
% Q2b bridge waveforms
fig = figure('Color', 'w', 'Position', [0 0 760 520]);  theme(fig, 'light');
th = linspace(0, 4*pi, 2001);  vs = Vm*sin(th);
subplot(3,1,1); plot(th/pi, vs, 'Color', [0.6 0.6 0.6]); hold on; plot(th/pi, abs(vs), 'Color', c1, 'LineWidth', 1.6); yline(Q2_Vdc, '--', 'V_{dc} = 146 V'); ylabel('v (V)'); legend('v_s', 'v_o', 'Location', 'eastoutside'); grid on; title('2023 Q2b: bridge, R = 10 \Omega');
subplot(3,1,2); plot(th/pi, (vs > 0).*vs/R, 'Color', c2, 'LineWidth', 1.4); hold on; plot(th/pi, (vs < 0).*(-vs)/R, '--', 'Color', c3, 'LineWidth', 1.4); ylabel('i (A)'); legend('i_{D1} = i_{D2}', 'i_{D3} = i_{D4}', 'Location', 'eastoutside'); grid on;
subplot(3,1,3); plot(th/pi, vs/R, 'Color', c4, 'LineWidth', 1.4); hold on; plot(th/pi, abs(vs)/R, '--', 'Color', c1); ylabel('i (A)'); legend('i_s (input)', 'i_o (load)', 'Location', 'eastoutside'); xlabel('\omegat / \pi'); grid on;
exportgraphics(fig, [img 'E23_Q2b.png'], 'Resolution', 130); close(fig);
% Q2c with a capacitor (numerical: capacitor follows |vs| while charging, decays as RC otherwise)
fig = figure('Color', 'w', 'Position', [0 0 760 300]);  theme(fig, 'light');
tc = linspace(0, 0.06, 6001);  vc = zeros(size(tc));  vc(1) = 0;
for j = 2:numel(tc), vc(j) = max(abs(Vm*sin(2*pi*50*tc(j))), vc(j-1)*exp(-(tc(j) - tc(j-1))/(R*C_ill))); end
plot(tc*1e3, abs(Vm*sin(2*pi*50*tc)), ':', 'Color', [0.5 0.5 0.5]); hold on; plot(tc*1e3, vc, 'Color', c1, 'LineWidth', 1.6);
xlabel('t (ms)'); ylabel('v_o (V)'); grid on; legend('|v_s| (no capacitor)', 'v_o with C (example 10 mF)', 'Location', 'southoutside', 'Orientation', 'horizontal'); title('2023 Q2c: smoothing capacitor across R');
exportgraphics(fig, [img 'E23_Q2c.png'], 'Resolution', 130); close(fig);
% Q2d three-phase bridge
fig = figure('Color', 'w', 'Position', [0 0 760 460]);  theme(fig, 'light');
th = linspace(0, 2*pi, 3601);  van = sin(th);  vbn = sin(th - 2*pi/3);  vcn = sin(th + 2*pi/3);
vmax = max([van; vbn; vcn]);  vmin = min([van; vbn; vcn]);
subplot(2,1,1); plot(th*180/pi, [van; vbn; vcn], ':', 'Color', [0.55 0.55 0.55]); hold on; plot(th*180/pi, vmax - vmin, 'Color', c1, 'LineWidth', 1.8); plot(th*180/pi, vmax, '--', 'Color', c2); plot(th*180/pi, vmin, '--', 'Color', c3);
ylabel('v / V_m'); grid on; title('2023 Q2d: three-phase bridge, v_o = max - min of the phases (6 pulses, V_{dc} = 1.654 V_m)'); xlim([0 360]);
subplot(2,1,2); plot(th*180/pi, double(van == vmax), 'Color', c2, 'LineWidth', 1.4); hold on; plot(th*180/pi, double(van == vmin)*-1, 'Color', c3, 'LineWidth', 1.4);
ylim([-1.4 1.4]); ylabel('diode on'); xlabel('\omegat (deg)'); legend('D1 (top, phase a)', 'D4 (bottom, phase a), drawn negative', 'Location', 'southoutside', 'Orientation', 'horizontal'); grid on; xlim([0 360]);
exportgraphics(fig, [img 'E23_Q2d.png'], 'Resolution', 130); close(fig);
% Q3c 7-level staircase
fig = figure('Color', 'w', 'Position', [0 0 760 300]);  theme(fig, 'light');
th = linspace(0, 360, 7201);  q = mod(th, 180);  q(q > 90) = 180 - q(q > 90);
vst = sum(q(:) >= Q3c_alpha, 2).'.*sign(sind(th))*Vcell;
plot(th, vst, 'Color', c1, 'LineWidth', 1.8); hold on; plot(th, Q3c_V1*sind(th), '--', 'Color', c2);
xlabel('\omegat (deg)'); ylabel('v_{an} (V)'); grid on; xlim([0 360]); legend('3 cascaded H-bridges (7 levels)', 'fundamental', 'Location', 'southoutside', 'Orientation', 'horizontal'); title('2023 Q3c: 7-level cascaded output');
exportgraphics(fig, [img 'E23_Q3c.png'], 'Resolution', 130); close(fig);
% Q3d(ii) controlled rectifier, alpha = 45
fig = figure('Color', 'w', 'Position', [0 0 760 300]);  theme(fig, 'light');
th = linspace(0, 720, 7201);  vsd = Vm_d*sind(th);  fired = mod(th, 180) >= alpha;
plot(th, abs(vsd), ':', 'Color', [0.55 0.55 0.55]); hold on; plot(th, abs(vsd).*fired, 'Color', c1, 'LineWidth', 1.8); yline(Q3d_Vdc, '--', 'V_{dc} = 169 V');
xlabel('\omegat (deg)'); ylabel('v_o (V)'); grid on; xlim([0 720]); title('2023 Q3d(ii): full converter, R only, \alpha = 45^\circ'); legend('|v_s|', 'v_o', 'Location', 'southoutside', 'Orientation', 'horizontal');
exportgraphics(fig, [img 'E23_Q3d.png'], 'Resolution', 130); close(fig);
% Q4a/Q4c output voltage and current
fig = figure('Color', 'w', 'Position', [0 0 760 360]);  theme(fig, 'light');
yyaxis left; plot(tt*1e3, Vs4*sign(sin(w4*tt)), 'LineWidth', 1.2); ylabel('v_o (V)'); ylim([-300 300]);
yyaxis right; plot(tt*1e3, io_t, 'LineWidth', 1.8); ylabel('i_o (A)'); ylim([-40 40]);
xlabel('t (ms)'); grid on; title('2023 Q4c: square wave into R = 10 \Omega, L = 50 mH, C = 200 \muF (near resonance)');
exportgraphics(fig, [img 'E23_Q4c.png'], 'Resolution', 130); close(fig);
% Q4a: R, RL load currents for the square wave (shape)
fig = figure('Color', 'w', 'Position', [0 0 760 300]);  theme(fig, 'light');
tq = linspace(0, 0.04, 4001);  tau = 5e-3;  Iss = 1;
ia = sign(sin(2*pi*50*tq));
Ipk = Iss*(1 - exp(-0.01/tau))/(1 + exp(-0.01/tau));
iRL = zeros(size(tq)); tm = mod(tq, 0.01); half = floor(tq/0.01); sg = (-1).^half;
iRL = sg.*(Iss - (Iss + Ipk)*exp(-tm/tau));
plot(tq*1e3, ia, 'Color', [0.6 0.6 0.6]); hold on; plot(tq*1e3, iRL, 'Color', c1, 'LineWidth', 1.8);
xlabel('t (ms)'); ylabel('i_o (per unit of V_s/R)'); grid on; legend('R load: square wave', 'RL load (\tau = L/R = 5 ms): exponential segments', 'Location', 'southoutside', 'Orientation', 'horizontal'); title('2023 Q4a / 2022 Q4a: output current with 50 Hz, 50 % gating');
exportgraphics(fig, [img 'E23_Q4a.png'], 'Resolution', 130); close(fig);
disp('figures written')
