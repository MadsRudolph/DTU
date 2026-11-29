%% T12 - Device losses, junction temperature, heat sink, transistor snubbers
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches the worked examples in the topic notes (own numbers, recomputed):
%   block A: 100 V, 20 A, k 0.5, 20 kHz, VON 1.5 V, tr 1 us, tf 2 us ->
%     Pon 15 W, Psw 20 W (resistive) / 60 W (inductive);
%   block B: PT 50 W, TJmax 150, TA 40, RJC 0.5, RCS 0.2 -> RSA 1.5 C/W, TC 125 C;
%     75 W on that sink -> TJ 205 C;
%   block C: Vs 220 V, IL 100 A, tr 1 us, tf 3 us, fs 10 kHz -> Ls 2.2 uH,
%     Cs 1.36 uF, Rs 2.54 Ohm (damping) / 24.4 Ohm (3RsCs = Ts), Ps 330 W.
% Notes: [[Topic 1 - Introduction, Switches, Protection and Losses#3.1 Losses (eqs. 1.3–1.4 on slides 17–18)]],
%        [[Topic 4 - Power Transistors#8. di/dt and dv/dt limits and snubbers (slides 33–35)]]

%% A - Conduction and switching loss
V = 100;  I = 20;  k = 0.5;  fs = 20e3;  VON = 1.5;  tr = 1e-6;  tf = 2e-6;   % GIVEN
Ron = 0;  Irms = I*sqrt(k);            % GIVEN: MOSFET -> set VON = 0 and Ron
% $$P_{on} = V_{ON}I_{av} + R_{on}I_{rms}^2$$
Pon = VON*I*k + Ron*Irms^2             % 15 W
% $$P_{sw} = \tfrac16VI(t_r + t_f)f_s\ \text{(resistive)},\qquad P_{sw} = \tfrac12VI(t_r + t_f)f_s\ \text{(inductive, clamped)}$$
Psw_R = V*I*(tr + tf)*fs/6             % 20 W
Psw_L = V*I*(tr + tf)*fs/2             % 60 W
PG = 0;                                % GIVEN gate-drive power
PT = Pon + Psw_L + PG                  % 75 W
% Diode recovery loss (if a diode recovers into this switch): ~ QRR*V*fs
QRR = 0;                               % GIVEN [C]
P_rr = QRR*V*fs

%% B - Thermal chain junction -> case -> sink -> ambient
P = 50;  TJmax = 150;  TA = 40;  RJC = 0.5;  RCS = 0.2;   % GIVEN
% $$T_J - T_A = P(R_{JC} + R_{CS} + R_{SA})$$
RSA_max = (TJmax - TA)/P - RJC - RCS   % 1.5 C/W
TC = TJmax - P*RJC                     % 125 C
TS = TC - P*RCS                        % sink temperature
TJ_75W = TA + PT*(RJC + RCS + RSA_max) % 205 C: too hot with the 75 W of block A
RSA_for_75W = (TJmax - TA)/PT - RJC - RCS   % 0.77 C/W needed

%% C - Snubbers for a transistor switching an inductive load
Vs = 220;  IL = 100;  tr_c = 1e-6;  tf_c = 3e-6;  fs_c = 10e3;   % GIVEN
% $$L_s = \frac{V_st_r}{I_L}\ (di/dt = V_s/L_s),\qquad C_s = \frac{I_Lt_f}{V_s}\ (dv/dt = I_L/C_s)$$
Ls = Vs*tr_c/IL                        % 2.2 uH
Cs = IL*tf_c/Vs                        % 1.36 uF
% $$R_s = 2\sqrt{L_s/C_s}\ \text{(critical damping)},\qquad 3R_sC_s = T_s \Rightarrow R_s = \frac{1}{3f_sC_s}$$
Rs_damp = 2*sqrt(Ls/Cs)                % 2.54 Ohm
Rs_discharge = 1/(3*fs_c*Cs)           % 24.4 Ohm
% $$P_s = \tfrac12C_sV_s^2f_s$$
Ps = Cs*Vs^2*fs_c/2                    % 330 W burnt in Rs
