%% T13 - Waveform plots for "sketch / plot the waveforms" questions (plain MATLAB, no Simulink)
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need and run only that
% block (Ctrl+Enter), or run the whole file. Each block draws one figure and saves it
% as a PNG in ./plots/ so it can go straight into the answer document.
% Every block also computes the average / rms FROM THE PLOTTED SAMPLES, so the picture
% is checked against the closed-form answer of the matching template.
%
% Pure base MATLAB (plot, subplot, exportgraphics): works with the offline licence even
% where Simulink/Simscape do not load.
%
% A  single-phase bridge, R load: vs, vo, diode and input currents     (2023 Q2b; T03 A)
% B  single-phase bridge, R-L-E load, continuous current               (2022 Q2;  T03 B)
% C  bridge + shunt capacitor filter: ripple, diode conduction window  (2023 Q2c; T05 B)
% D  step-down chopper, R-L-E load: vo, io (I1, I2), is                (2023 Q3b; T06 B)
% E  square-wave full-bridge inverter into R-L-C: vo, io, fundamental  (2023 Q4c; T08 A)
% F  sinusoidal PWM (bipolar): carrier, reference, gate, vo            ("explain the modulation")
% G  cascaded multilevel staircase with its fundamental                (2022 Q6, 2023 Q3c; T10 C)
% H  single-phase full converter at alpha: R load and ripple-free Ia   (2022 Q5e,f, 2023 Q3d; T11)
% I  diode reverse recovery: ta, tb, IRR                               (2023 Q1d; T02)
% Notes: [[00 Exam Hub - 62755]]

outdir = fullfile(pwd, 'plots');
if ~exist(outdir, 'dir'), mkdir(outdir); end
c1 = [0 0.447 0.741];  c2 = [0.85 0.325 0.098];  c3 = [0.466 0.674 0.188];  cg = [0.6 0.6 0.6];

%% A - Single-phase bridge, R load (2023 Q2b)
Vm_A = 230;  R_A = 10;  f_A = 50;      % GIVEN: Vm = PEAK source voltage
x_A = linspace(0, 4*pi, 4001);         % two cycles, x = wt [rad]
vs_A = Vm_A*sin(x_A);
vo_A = abs(vs_A);
iD12_A = (vs_A > 0).*vs_A/R_A;         % D1, D2 conduct in the positive half
iD34_A = (vs_A < 0).*(-vs_A)/R_A;      % D3, D4 in the negative half
is_A = vs_A/R_A;                       % source current is a sine for an R load
Vdc_A_plot = trapz(x_A, vo_A)/(4*pi)   % 146.42 V = 2Vm/pi
Vrms_A_plot = sqrt(trapz(x_A, vo_A.^2)/(4*pi))   % 162.63 V = Vm/sqrt2
fig = figure('Color', 'w', 'Position', [0 0 760 560]);  theme(fig, 'light');
subplot(3,1,1); plot(x_A/pi, vs_A, 'Color', cg); hold on; plot(x_A/pi, vo_A, 'Color', c1, 'LineWidth', 1.6);
yline(Vdc_A_plot, '--', sprintf('V_{dc} = %.1f V', Vdc_A_plot)); ylabel('v (V)'); legend('v_s', 'v_o', 'Location', 'eastoutside'); grid on;
title(sprintf('Single-phase bridge, R = %g \\Omega', R_A));
subplot(3,1,2); plot(x_A/pi, iD12_A, 'Color', c2, 'LineWidth', 1.4); hold on; plot(x_A/pi, iD34_A, '--', 'Color', c3, 'LineWidth', 1.4);
ylabel('i (A)'); legend('i_{D1} = i_{D2}', 'i_{D3} = i_{D4}', 'Location', 'eastoutside'); grid on;
subplot(3,1,3); plot(x_A/pi, is_A, 'Color', c1, 'LineWidth', 1.4); hold on; plot(x_A/pi, vo_A/R_A, '--', 'Color', c2);
ylabel('i (A)'); xlabel('\omegat / \pi'); legend('i_s', 'i_o', 'Location', 'eastoutside'); grid on;
exportgraphics(fig, fullfile(outdir, 'T13_A_bridge_R.png'), 'Resolution', 130);

%% B - Single-phase bridge, R-L-E load, continuous current (2022 Q2)
Vs_B = 230;  f_B = 50;  R_B = 2.5;  L_B = 6.5e-3;  E_B = 10;   % GIVEN: Vs RMS
w_B = 2*pi*f_B;  Z_B = sqrt(R_B^2 + (w_B*L_B)^2);  th_B = atan(w_B*L_B/R_B);
I0_B = sqrt(2)*Vs_B/Z_B*(1 + exp(-R_B/L_B*pi/w_B))/(1 - exp(-R_B/L_B*pi/w_B))*sin(th_B) - E_B/R_B   % 62.53 A
x_B = linspace(0, 4*pi, 4001);
xh_B = mod(x_B, pi);                   % the load current repeats every half cycle
io_B = sqrt(2)*Vs_B/Z_B*sin(xh_B - th_B) + (I0_B + E_B/R_B + sqrt(2)*Vs_B/Z_B*sin(th_B))*exp(-R_B/(w_B*L_B)*xh_B) - E_B/R_B;
vs_B = sqrt(2)*Vs_B*sin(x_B);
is_B = sign(vs_B).*io_B;               % io flows from the source with the sign of vs
Idc_B_plot = trapz(x_B, io_B)/(4*pi)   % = T03 Idc_B
Irms_B_plot = sqrt(trapz(x_B, io_B.^2)/(4*pi))
fig = figure('Color', 'w', 'Position', [0 0 760 480]);  theme(fig, 'light');
subplot(2,1,1); plot(x_B/pi, vs_B, 'Color', cg); hold on; plot(x_B/pi, abs(vs_B), 'Color', c1, 'LineWidth', 1.6); yline(E_B, ':', 'E');
ylabel('v (V)'); legend('v_s', 'v_o', 'Location', 'eastoutside'); grid on; title(sprintf('Bridge, R-L-E load: I_0 = %.2f A (continuous)', I0_B));
subplot(2,1,2); plot(x_B/pi, io_B, 'Color', c2, 'LineWidth', 1.6); hold on; plot(x_B/pi, is_B, '--', 'Color', c3);
yline(Idc_B_plot, '--', sprintf('I_{dc} = %.1f A', Idc_B_plot)); ylabel('i (A)'); xlabel('\omegat / \pi'); legend('i_o', 'i_s', 'Location', 'eastoutside'); grid on;
exportgraphics(fig, fullfile(outdir, 'T13_B_bridge_RLE.png'), 'Resolution', 130);

%% C - Bridge with a shunt capacitor filter (2023 Q2c)
Vs_C = 220;  f_C = 50;  R_C = 500;  C_C = 151.4e-6;   % GIVEN: Vs RMS
Vm_C = sqrt(2)*Vs_C;  T_C = 1/f_C;
t_C = linspace(0, 2*T_C, 8001);
vrect_C = abs(Vm_C*sin(2*pi*f_C*t_C));
tp_C = mod(t_C - T_C/4, T_C/2);        % time since the last peak
vdecay_C = Vm_C*exp(-tp_C/(R_C*C_C));  % capacitor discharges into R after each peak
vo_C = max(vrect_C, vdecay_C);         % diodes conduct only where |vs| catches up again
vo_C(t_C < T_C/4) = vrect_C(t_C < T_C/4);   % start-up: first quarter follows the source
Vdc_C_plot = mean(vo_C(t_C >= T_C/4))  % exact exponential discharge (T05 linear: 290.6 V)
Vrpp_C_plot = max(vo_C(t_C >= T_C/4)) - min(vo_C(t_C >= T_C/4))   % T05 linear: Vm/(2fRC)
fig = figure('Color', 'w', 'Position', [0 0 760 320]);  theme(fig, 'light');
plot(t_C*1e3, vrect_C, ':', 'Color', cg); hold on; plot(t_C*1e3, vo_C, 'Color', c1, 'LineWidth', 1.6);
yline(Vdc_C_plot, '--', sprintf('V_{dc} \\approx %.1f V', Vdc_C_plot)); xlabel('t (ms)'); ylabel('v (V)'); grid on;
legend('|v_s|', 'v_o', 'Location', 'southoutside', 'Orientation', 'horizontal');
title(sprintf('C filter: R = %g \\Omega, C = %.1f \\muF, V_{r(pp)} = %.1f V', R_C, C_C*1e6, Vrpp_C_plot));
exportgraphics(fig, fullfile(outdir, 'T13_C_cap_filter.png'), 'Resolution', 130);

%% D - Step-down chopper, R-L-E load (2023 Q3b)
Vs_D = 220;  R_D = 10;  L_D = 15e-3;  E_D = 20;  f_D = 50e3;  k_D = 0.8;   % GIVEN
T_D = 1/f_D;  tau_D = L_D/R_D;  z_D = T_D*R_D/L_D;
I1_D = Vs_D/R_D*(exp(k_D*z_D) - 1)/(exp(z_D) - 1) - E_D/R_D
I2_D = Vs_D/R_D*(exp(-k_D*z_D) - 1)/(exp(-z_D) - 1) - E_D/R_D
t_D = linspace(0, 3*T_D, 6001);
tm_D = mod(t_D, T_D);  on_D = tm_D < k_D*T_D;
io_D = on_D.*(I1_D*exp(-tm_D/tau_D) + (Vs_D - E_D)/R_D*(1 - exp(-tm_D/tau_D))) + ...
      ~on_D.*(I2_D*exp(-(tm_D - k_D*T_D)/tau_D) - E_D/R_D*(1 - exp(-(tm_D - k_D*T_D)/tau_D)));
vo_D = on_D*Vs_D + ~on_D*0;            % freewheeling diode clamps vo to 0 while off
is_D = on_D.*io_D;                     % source supplies io only while the switch is on
Ia_D_plot = trapz(t_D, io_D)/(3*T_D)   % 15.60 A = (kVs - E)/R
Is_D_plot = trapz(t_D, is_D)/(3*T_D)   % = T06 Is (Ri = Vs/Is = 17.63 Ohm)
fig = figure('Color', 'w', 'Position', [0 0 760 560]);  theme(fig, 'light');
subplot(3,1,1); plot(t_D*1e6, vo_D, 'Color', c1, 'LineWidth', 1.6); ylabel('v_o (V)'); grid on; ylim([-0.1 1.15]*Vs_D); xlim([0 3*T_D*1e6]);
title(sprintf('Step-down chopper, k = %.2f, f = %g kHz', k_D, f_D/1e3));
subplot(3,1,2); plot(t_D*1e6, io_D, 'Color', c2, 'LineWidth', 1.6); hold on; yline(I1_D, ':', 'I_1', 'LabelHorizontalAlignment', 'left'); yline(I2_D, ':', 'I_2', 'LabelHorizontalAlignment', 'left');
ylim([I1_D I2_D] + [-0.3 0.3]*(I2_D - I1_D)); ylabel('i_o (A)'); grid on; xlim([0 3*T_D*1e6]);
subplot(3,1,3); plot(t_D*1e6, is_D, 'Color', c3, 'LineWidth', 1.4); ylabel('i_s (A)'); xlabel('t (\mus)'); grid on; xlim([0 3*T_D*1e6]);
exportgraphics(fig, fullfile(outdir, 'T13_D_chopper.png'), 'Resolution', 130);

%% E - Square-wave full-bridge inverter into R-L-C (2023 Q4c)
nb_E = 2;  Vs_E = 230;  R_E = 10;  L_E = 50e-3;  C_E = 200e-6;  f_E = 50;   % GIVEN (no C: Inf)
nmax_E = 399;                          % harmonics in the plotted sum
w_E = 2*pi*f_E;  Vsq_E = nb_E*Vs_E/2;
n_E = (1:2:nmax_E).';
t_E = linspace(0, 2/f_E, 4001);
Xn_E = n_E*w_E*L_E - 1./(n_E*w_E*C_E);
In_E = 4*Vsq_E./(n_E*pi)./sqrt(R_E^2 + Xn_E.^2);
io_E = sum(In_E.*sin(n_E*w_E*t_E - atan(Xn_E/R_E)), 1);
vo_E = Vsq_E*sign(sin(w_E*t_E));
io1_E = In_E(1)*sin(w_E*t_E - atan(Xn_E(1)/R_E));
Io_E_plot = sqrt(trapz(t_E, io_E.^2)/(2/f_E))   % T08: sqrt(P0/R) = 20.78 A
Io1_E_plot = sqrt(trapz(t_E, io1_E.^2)/(2/f_E)) % T08 Io1 = 20.70 A
fig = figure('Color', 'w', 'Position', [0 0 760 460]);  theme(fig, 'light');
subplot(2,1,1); plot(t_E*1e3, vo_E, 'Color', c1, 'LineWidth', 1.6); hold on; plot(t_E*1e3, 4*Vsq_E/pi*sin(w_E*t_E), '--', 'Color', cg);
ylabel('v_o (V)'); legend('v_o', 'v_{o1}', 'Location', 'eastoutside'); grid on; title('Square-wave inverter, R-L-C load');
subplot(2,1,2); plot(t_E*1e3, io_E, 'Color', c2, 'LineWidth', 1.6); hold on; plot(t_E*1e3, io1_E, '--', 'Color', cg);
ylabel('i_o (A)'); xlabel('t (ms)'); legend('i_o', 'i_{o1}', 'Location', 'eastoutside'); grid on;
exportgraphics(fig, fullfile(outdir, 'T13_E_inverter.png'), 'Resolution', 130);

%% F - Sinusoidal PWM, bipolar (full bridge)
Vs_F = 100;  f_F = 50;  mf_F = 15;  ma_F = 0.8;   % GIVEN: carrier = mf*f, ma = Ar/Ac
t_F = linspace(0, 1/f_F, 20001);
carrier_F = 2/pi*asin(sin(2*pi*mf_F*f_F*t_F - pi/2));   % triangle, +-1
ref_F = ma_F*sin(2*pi*f_F*t_F);
g_F = ref_F > carrier_F;               % S1, S2 on when the reference is above the carrier
vo_F = Vs_F*(2*g_F - 1);
V1_F_plot = 2*trapz(t_F, vo_F.*sin(2*pi*f_F*t_F))*f_F   % fundamental peak ~ ma*Vs = 80 V
fig = figure('Color', 'w', 'Position', [0 0 760 520]);  theme(fig, 'light');
subplot(3,1,1); plot(t_F*1e3, carrier_F, 'Color', cg); hold on; plot(t_F*1e3, ref_F, 'Color', c1, 'LineWidth', 1.6);
ylabel('signal'); legend('carrier', 'reference', 'Location', 'eastoutside'); grid on; title(sprintf('Bipolar SPWM, m_f = %g, m_a = %.2f', mf_F, ma_F));
subplot(3,1,2); plot(t_F*1e3, g_F, 'Color', c2, 'LineWidth', 1.2); ylim([-0.2 1.2]); ylabel('S_1, S_2'); grid on;
subplot(3,1,3); plot(t_F*1e3, vo_F, 'Color', c3, 'LineWidth', 1); hold on; plot(t_F*1e3, V1_F_plot*sin(2*pi*f_F*t_F), '--', 'Color', c1, 'LineWidth', 1.4);
ylabel('v_o (V)'); xlabel('t (ms)'); legend('v_o', 'v_{o1}', 'Location', 'eastoutside'); grid on;
exportgraphics(fig, fullfile(outdir, 'T13_F_spwm.png'), 'Resolution', 130);

%% G - Cascaded multilevel staircase (2022 Q6, 2023 Q3c)
s_G = 3;  Vcell_G = 100;               % GIVEN: H-bridges per phase, cell dc voltage
alpha_G = asind(((1:s_G) - 0.5)/s_G);  % GIVEN switching angles [deg] (equal-area rule, as T10 C)
x_G = linspace(0, 360, 36001);         % wt in degrees, one cycle
q_G = mod(x_G, 180);  q_G = min(q_G, 180 - q_G);   % fold to the first quarter
vo_G = Vcell_G*sum(q_G >= alpha_G.', 1).*sign(sind(x_G));
V1_G_plot = trapz(x_G*pi/180, vo_G.*sind(x_G))/pi % = T10 V1_c (peak fundamental)
Vrms_G_plot = sqrt(trapz(x_G, vo_G.^2)/360)         % = T10 Vrms_c
fig = figure('Color', 'w', 'Position', [0 0 760 320]);  theme(fig, 'light');
plot(x_G, vo_G, 'Color', c1, 'LineWidth', 1.6); hold on; plot(x_G, V1_G_plot*sind(x_G), '--', 'Color', c2, 'LineWidth', 1.2);
xline(alpha_G, ':', compose('\\alpha_%d', 1:s_G)); xlim([0 360]); xticks(0:45:360);
xlabel('\omegat (deg)'); ylabel('v_o (V)'); legend('v_o', 'v_{o1}', 'Location', 'southoutside', 'Orientation', 'horizontal'); grid on;
title(sprintf('Cascaded %d-level staircase, %d cells of %g V', 2*s_G + 1, s_G, Vcell_G));
exportgraphics(fig, fullfile(outdir, 'T13_G_multilevel.png'), 'Resolution', 130);

%% H - Single-phase full converter at alpha (2022 Q5e,f, 2023 Q3d)
Vs_H = 220;  R_H = 10;  alpha_H = 45;  Ia_H = 10;   % GIVEN: Vs RMS, Ia = ripple-free load current case
Vm_H = sqrt(2)*Vs_H;
x_H = linspace(0, 720, 144001);          % wt in degrees, two cycles
vs_H = Vm_H*sind(x_H);
ph_H = mod(x_H, 180);
on_H = ph_H >= alpha_H;                % R load: current flows from alpha to 180 in every half
voR_H = on_H.*abs(vs_H);
voL_H = vs_H.*sign(sind(x_H - alpha_H));   % ripple-free Ia: T1,T2 conduct alpha..180+alpha
isL_H = Ia_H*sign(sind(x_H - alpha_H)); % square-wave input current shifted by alpha
VdcR_H_plot = trapz(x_H, voR_H)/720    % 169.06 V at 45 deg (T11 VdcR)
VrmsR_H_plot = sqrt(trapz(x_H, voR_H.^2)/720)   % 209.77 V
VdcL_H_plot = trapz(x_H, voL_H)/720    % 140.06 V = 2Vm/pi cos(alpha)
fig = figure('Color', 'w', 'Position', [0 0 760 560]);  theme(fig, 'light');
subplot(3,1,1); plot(x_H, vs_H, 'Color', cg); hold on; plot(x_H, voR_H, 'Color', c1, 'LineWidth', 1.6);
yline(VdcR_H_plot, '--', sprintf('V_{dc} = %.1f V', VdcR_H_plot)); ylabel('v (V)'); legend('v_s', 'v_o (R)', 'Location', 'eastoutside'); grid on;
title(sprintf('Full converter, \\alpha = %g\\circ', alpha_H)); xlim([0 720]); xticks(0:90:720);
subplot(3,1,2); plot(x_H, vs_H, 'Color', cg); hold on; plot(x_H, voL_H, 'Color', c2, 'LineWidth', 1.6);
yline(VdcL_H_plot, '--', sprintf('V_{dc} = %.1f V', VdcL_H_plot)); ylabel('v (V)'); legend('v_s', 'v_o (I_a const)', 'Location', 'eastoutside'); grid on; xlim([0 720]); xticks(0:90:720);
subplot(3,1,3); plot(x_H, isL_H, 'Color', c3, 'LineWidth', 1.6); ylim([-1.3 1.3]*Ia_H); ylabel('i_s (A)'); xlabel('\omegat (deg)');
legend('i_s (I_a const)', 'Location', 'eastoutside'); grid on; xlim([0 720]); xticks(0:90:720);
exportgraphics(fig, fullfile(outdir, 'T13_H_full_converter.png'), 'Resolution', 130);

%% I - Diode reverse recovery (2023 Q1d)
IF_I = 160;  didt_I = 80e6;  trr_I = 6e-6;  SF_I = 0.5;   % GIVEN: forward current (only sets the drawing), -di/dt [A/s], SF = tb/ta
ta_I = trr_I/(1 + SF_I);  tb_I = trr_I - ta_I;
IRR_I = ta_I*didt_I                    % 320 A
t0_I = IF_I/didt_I;                    % current reaches zero t0 after turn-off starts
tI = [-1e-6, 0, t0_I, t0_I + ta_I, t0_I + trr_I, t0_I + trr_I + 2e-6];
iI = [IF_I, IF_I, 0, -IRR_I, 0, 0];
QRR_I_plot = -trapz(tI(3:5), iI(3:5))  % 960 uC = IRR*trr/2
fig = figure('Color', 'w', 'Position', [0 0 600 320]);  theme(fig, 'light');
plot(tI*1e6, iI, 'Color', c1, 'LineWidth', 1.8); hold on; yline(0, 'k');
xline((t0_I + [0 ta_I trr_I])*1e6, ':', {'0', 't_a', 't_{rr}'}); yline(-IRR_I, '--', sprintf('I_{RR} = %.0f A', IRR_I));
xlabel('t (\mus)'); ylabel('i_D (A)'); grid on; title(sprintf('Reverse recovery: t_a = %.1f \\mus, t_b = %.1f \\mus, Q_{RR} = %.0f \\muC', ta_I*1e6, tb_I*1e6, QRR_I_plot*1e6));
exportgraphics(fig, fullfile(outdir, 'T13_I_reverse_recovery.png'), 'Resolution', 130);
