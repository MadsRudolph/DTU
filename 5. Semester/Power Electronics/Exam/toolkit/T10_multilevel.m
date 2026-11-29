%% T10 - Multilevel inverters: component counts, diode-clamped switching table, cascaded staircase spectrum, harmonic elimination
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches: m = 5 diode-clamped leg (block A: 4 capacitors, 8 switches, 12
%   clamping diodes, 9-level line voltage; block B switching table = exam 2022
%   Q6b); cascaded H-bridge (block C: s bridges -> 2s+1 levels, 7-level =
%   3 bridges as in exam 2023 Q3c, 5-level = 2 bridges as in 2022 Q6a);
%   Assignment 6.7 (block D: s = 5, fundamental 80 % of max, 5th/7th/11th/13th
%   removed: 6.57, 18.94, 27.18, 45.14, 62.24 deg, B1 = 5.093 Vdc, THD 7.93 %).
% Notes: [[Topic 6 - Inverters#8. Multilevel inverters (slides 31–57)]]

%% A - Counts for an m-level leg
m = 5;  Vdc = 400;                     % GIVEN levels (incl. 0) and total dc link [V]
% $$E_m = \frac{V_{dc}}{m-1}$$
Em = Vdc/(m - 1)                       % voltage step per capacitor
N_caps = m - 1                         % dc-link capacitors
N_switches = 2*(m - 1)                 % main switches per leg (all three topologies)
N_clamp_diodes = (m - 1)*(m - 2)       % diode-clamped (each rated Em)
N_flying_caps = (m - 1)*(m - 2)/2      % flying-capacitor (each rated Em)
levels_line = 2*m - 1                  % line-voltage levels
k_pos = 1:(m - 2);
% $$V_D = \frac{m - 1 - k}{m - 1}V_{dc}$$
VD_block = (m - 1 - k_pos)/(m - 1)*Vdc % blocking voltage of the clamping diodes at position k

%% B - Diode-clamped switching table (rows: output level, columns: Sa1..Sa4 then S'a1..S'a4)
% Level j*Em needs the j LOWEST upper switches (Sa(m-j)..Sa(m-1)) on; S'ai is the complement of Sai.
level_V = ((m - 1):-1:0)'*Em           % Vdc, 3Vdc/4, Vdc/2, Vdc/4, 0 (measured from the negative rail)
Sa = double(repmat(1:(m - 1), m, 1) > (m - 1) - ((m - 1):-1:0)')
Sa_comp = 1 - Sa
% Gating sequence over one cycle (staircase): 0 -> Em -> 2Em -> ... -> Vdc -> ... -> 0;
% referred to the middle node (n) the levels are +Vdc/2, +Vdc/4, 0, -Vdc/4, -Vdc/2.
level_vs_midpoint = level_V - Vdc/2

%% C - Cascaded H-bridge staircase: levels, angles, spectrum
s = 3;  Vcell = 100;                   % GIVEN: bridges per phase, dc voltage of each cell
m_c = 2*s + 1                          % 7-level for s = 3
alpha_c = asind(((1:s) - 0.5)/s)       % GIVEN switching angles [deg] (here: equal-area rule)
n = 1:2:1999;
% $$V_n = \frac{4V_{cell}}{n\pi}\sum_k\cos(n\alpha_k)\ \text{(peak)}$$
Vn_c = 4*Vcell./(n*pi).*sum(cosd(alpha_c.'*n), 1);
V1_c = Vn_c(1)                         % peak fundamental
% rms of the staircase (quarter wave): level j*Vcell between alpha_j and alpha_j+1
Vrms_c = Vcell*sqrt(2/pi*sum((2*(1:s) - 1).*(pi/2 - alpha_c*pi/180)))
THD_c = sqrt(Vrms_c^2 - (V1_c/sqrt(2))^2)/(V1_c/sqrt(2))
first_harmonics_peak = [n(1:7); Vn_c(1:7)].'

%% D - Harmonic elimination with s angles (Assignment 6.7)
s_d = 5;  Mratio = 0.8;  kill = [5 7 11 13];   % GIVEN: bridges, B1/B1max, harmonics to remove
% $$\sum_k\cos\alpha_k = M s,\qquad \sum_k\cos(n\alpha_k) = 0\ \text{for each removed } n$$
alpha_d = fminsearch(@(a) (sum(cosd(a)) - Mratio*s_d)^2 + sum(sum(cosd(kill.'*a), 2).^2), [10 20 30 40 60], optimset('TolX', 1e-12, 'TolFun', 1e-24, 'MaxFunEvals', 1e6, 'MaxIter', 1e6))
% fminsearch on the sum of squares (no Optimization Toolbox needed). Check the residual below is ~0.
% (start values matter: try a spread like 10 20 30 40 50 if this does not converge)
residual_d = (sum(cosd(alpha_d)) - Mratio*s_d)^2 + sum(sum(cosd(kill.'*alpha_d), 2).^2)
Vn_d = 4./(n*pi).*sum(cosd(alpha_d.'*n), 1);   % in units of Vdc per cell
B1_d = Vn_d(1)                         % 5.093 Vdc
Vrms_d = sqrt(2/pi*sum((2*(1:s_d) - 1).*(pi/2 - alpha_d*pi/180)))   % 3.613 Vdc
THD_d = sqrt(Vrms_d^2 - (B1_d/sqrt(2))^2)/(B1_d/sqrt(2))            % 7.93 %
DF_d = sqrt(sum((Vn_d(2:end)./n(2:end).^2).^2))/B1_d
