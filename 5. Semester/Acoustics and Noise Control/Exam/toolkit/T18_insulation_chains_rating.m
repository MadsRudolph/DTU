%% T18 - Sound insulation chains: band by band to dB(A), factory to outside, R_w, limits, enclosures
% 34840 exam toolkit. Fill in the GIVEN blocks, run, read the printed lines.
%
% Solves: the level next door band by band and its A-weighted total,
% the whole "noisy factory" chain (window path outside, background
% subtraction, ceiling absorption, the R new windows need), the ISO 717
% single-number rating R_w, random vs field incidence, the thick-wall
% upper limit, a double wall in all three frequency ranges, an enclosure
% around a machine, and a full room -> wall -> room chain from L_W.
%
% Matches: sheet "Problems 11" (2026) P1 (block A: 33.7 dB(A), official
% 34) and P2 (block B: R = 21 dB, official), slide 26 thick-wall limits
% (block E: 68 / 80 / 94 dB), Week 12 extra 2 / 2023 MC10 (block D),
% Week 12 extra 12 (block C: R_w = 48 dB, own). Blocks F-H are own
% examples, numbers recomputed independently in Python.
% Companion: T15 (mass law, f_c, composite walls, 2023 MC8 two rooms).

%% Constants
rho = 1.2;  c = 343;
rho_c = rho*c;

%% A - Radio through a party wall, octave bands -> dB(A) (sheet P1)
% $$L_2 = L_1 - R' + 10\log_{10}\frac{S}{A_2},\quad A_2 = \frac{0.16V}{T_2},\qquad L_A = 10\log_{10}\sum 10^{(L_{2,i}+K_{A,i})/10}$$
f_A  = [125 250 500 1000 2000 4000];   % GIVEN octave bands [Hz]
L1_A = [70 77 78 78 79 75];            % GIVEN source room [dB]
R_A  = [40 42 49 55 61 67];            % GIVEN R' of the wall [dB]
T2_A = [1.0 1.0 1.2 1.2 1.0 0.8];      % GIVEN receiving room T [s]
S_A = 15;  V2_A = 50;                  % GIVEN wall area [m^2], receiving room volume [m^3]
KA_A = [-16.1 -8.6 -3.2 0 1.2 1.0];    % A-weighting at those centres (course Table 1.3.2)
A2_A = 0.16*V2_A./T2_A                 % receiving room absorption per band [m^2]
L2_A = L1_A - R_A + 10*log10(S_A./A2_A)   % 32.7 37.7 32.5 26.5 20.7 9.8 dB
L2A_A = L2_A + KA_A
LA_total_A = 10*log10(sum(10.^(L2A_A/10)))   % 33.7 dB(A) (official 33.7 ~ 34)
% S/A2 > 1 here (small, dead room): the bedroom is LOUDER than L1 - R'.

%% B - Noisy factory: windows -> outside, background, ceiling, new windows (sheet P2)
% $$L_2 = L_1 - R - 10\log_{10}\frac{8\pi r^2}{S}\quad\text{(diffuse inside, half-space point source outside, Q = 2)}$$
L1_B = 89;  R_B = 17;  S_B = 32;  r_B = 40;   % GIVEN inside level, window R, window area, distance
L_meas_B = 43;  L_limit_B = 40;               % GIVEN measured outside, allowed outside [dB(A)]
L_win_B = L1_B - R_B - 10*log10(8*pi*r_B^2/S_B)          % 41.0 dB from the windows now
L_bg_B = 10*log10(10^(L_meas_B/10) - 10^(L_win_B/10))     % 38.7 dB background (stays!)
L_win_allowed_B = 10*log10(10^(L_limit_B/10) - 10^(L_bg_B/10))   % 34.2 dB
dL_needed_B = L_win_B - L_win_allowed_B                  % 6.8 dB from the window path
% Ceiling: alpha 0.05 -> 0.85 on 256 m^2 of a 16 x 16 x 14 m hall, T = 2.5 s
V_B = 16*16*14;  T_B = 2.5;  S_ceil_B = 16*16;  a_old_B = 0.05;  a_new_B = 0.85;   % GIVEN
A_old_B = 55.3*V_B/(c*T_B)                               % 231 m^2
A_new_B = A_old_B + S_ceil_B*(a_new_B - a_old_B)         % 436 m^2 (add the CHANGE, not 256*0.85)
dL_ceiling_B = 10*log10(A_new_B/A_old_B)                 % 2.8 dB lower inside
R_new_B = R_B + dL_needed_B - dL_ceiling_B               % 21.0 dB (official 21 dB)

%% C - Single-number rating R_w (ISO 717-1, 16 third-octave bands 100-3150 Hz)
% Shift the reference curve in 1 dB steps; keep the highest position where
% the sum of shortfalls (R below the curve) is <= 32 dB; R_w = curve at 500 Hz.
R_C = [37.0 36.8 33.0 32.2 35.1 38.1 41.2 44.1 47.2 50.3 53.2 56.1 59.3 62.2 65.1 68.1];   % GIVEN measured/model R [dB]
ref52 = [33 36 39 42 45 48 51 52 53 54 55 56 56 56 56 56];   % reference curve in its 52 dB position
shift = (-40:40)';                                           % try every position
dev_sum = sum(max(ref52 + shift - R_C, 0), 2);               % sum of unfavourable deviations per position
ok = dev_sum <= 32;
Rw = 52 + max(shift(ok))                                     % 48 dB (Week 12 extra 12)
dev_at_Rw = dev_sum(shift == Rw - 52)                        % 31.1 dB <= 32
% Impact sound L_n,w: falling curve, deviations where L_n is ABOVE it, same 32 dB rule, lower = better.

%% D - Normal, random and field incidence (Week 12 extra 2, 2023 MC10)
% $$R_{random} = R_0 - 10\log_{10}(0.23R_0),\qquad R_{field}\approx R_0 - 5\ \mathrm{dB}$$
m_D = 55;  f_D = 1000;                 % GIVEN [kg/m^2], [Hz]
R0_D = 20*log10(2*pi*f_D*m_D/(2*rho_c))   % 52.5 dB
R_random_D = R0_D - 10*log10(0.23*R0_D)   % 41.6 dB
R_field_D = R0_D - 5                      % 47.5 dB: "about 5 dB lower" (2023 MC10)

%% E - Upper limit of a thick homogeneous wall (slide 26)
% $$R_{N,max} = 20\log_{10}\frac{\rho_M c_L}{2\rho c}$$
rhoM_E = [500 2300 7800];  cL_E = [4000 3500 5100];   % GIVEN wood, concrete, steel (typical values)
R_max_E = 20*log10(rhoM_E.*cL_E/(2*rho_c))           % 67.7 79.8 93.7 dB (slide: 68 / 80 / 94)

%% F - Double wall in all three ranges (own example: 2 x 10 kg/m^2, 10 cm cavity, field mass law)
% $$f_0 = \frac{c}{2\pi}\sqrt{\frac{\rho}{d}\Big(\frac1{m_1}+\frac1{m_2}\Big)},\quad f_d = \frac{c}{2\pi d}:\quad
%   R = \begin{cases}R_{m_1+m_2} & f<f_0\\ R_1+R_2+20\log_{10}(2kd) & f_0<f<f_d\\ R_1+R_2+6 & f>f_d\end{cases}$$
m1_F = 10;  m2_F = 10;  d_F = 0.10;   % GIVEN [kg/m^2], [kg/m^2], [m]
f_F = [50 250 1000];                  % GIVEN frequencies [Hz]
f0_F = c/(2*pi)*sqrt(rho/d_F*(1/m1_F + 1/m2_F))   % 84.6 Hz
fd_F = c/(2*pi*d_F)                               % 546 Hz
k_F = 2*pi*f_F/c;
R1_F = 20*log10(2*pi*f_F*m1_F/(2*rho_c)) - 5;
R2_F = 20*log10(2*pi*f_F*m2_F/(2*rho_c)) - 5;
R_single_F = 20*log10(2*pi*f_F*(m1_F + m2_F)/(2*rho_c)) - 5   % same mass as one leaf
R_double_F = (f_F < f0_F).*R_single_F + (f_F >= f0_F & f_F < fd_F).*(R1_F + R2_F + 20*log10(2*k_F*d_F)) + (f_F >= fd_F).*(R1_F + R2_F + 6)
% 12.7 dB (below f0: one mass; AT f0 it is even worse), 40.5 dB, 71.3 dB

%% G - Enclosure around a machine (course text eq. 5.5.4)
% $$\Delta L = R + 10\log_{10}\alpha_{inside}$$
R_G = 30;  alpha_G = [0.05 0.5];      % GIVEN panel R [dB], absorption inside (bare, lined)
dL_G = R_G + 10*log10(alpha_G)         % 17.0 dB bare, 27.0 dB lined: line the box

%% H - Full chain: machine L_W in room 1 -> wall -> room 2 (own example)
% $$L_1 = L_W + 10\log_{10}\frac{4}{A_1}\ \text{(reverberant)},\qquad L_2 = L_1 - R + 10\log_{10}\frac{S}{A_2}$$
LW_H = 100;  V1_H = 200;  T1_H = 1.2;  % GIVEN source power level, room 1
R_H = 45;  S_H = 12;                   % GIVEN wall R and area
V2_H = 60;  T2_H = 0.6;                % GIVEN room 2
A1_H = 55.3*V1_H/(c*T1_H)
L1_H = LW_H + 10*log10(4/A1_H)         % 91.7 dB
A2_H = 55.3*V2_H/(c*T2_H)
L2_H = L1_H - R_H + 10*log10(S_H/A2_H) % 45.4 dB
