%% T20 - Basics from the weekly sheets: plane-wave numbers, cavity, temperature, gas, bands, siren, pairs
% 34840 exam toolkit. Fill in the GIVEN blocks, run, read the printed lines.
%
% Solves the small "warm-up" types that the older templates did not
% check: wavelength / velocity / displacement of a plane wave, two
% coherent tones with a phase lag, adiabatic cavity pressure, sound speed
% vs temperature and gas (pipe retuning, helium), 1/n-octave bandwidth,
% air-water pressure transmission, a lossy tube's net intensity and
% maximum SPL, distance from levels, a monopole's level from its power,
% a pair of sources in phase / antiphase, and several incoherent sources
% at different distances.
%
% Matches (all official sheet answers): Week 1 P1-P4 (block A: 34.3 cm,
% 18.3 rad/m, 2.42 mm/s, 0.385 um; 1 / 0.71 / 0 / 0.0087 Pa; 2.84 Pa;
% 1.029, 106.9 Hz), Week 2 P2-P3 (block B: x2.91; 0.5 and 1793), Week 3 P4
% (block C: 57.8 Hz), Week 4 exam problem A and MC2 (block D: 1.27e-4
% W/m^2, 97.0 dB; 0.5 / 1.4 / 10 m), Week 5 P2, P4, P5, A (block E: 82.6 /
% 72.1 dB, 74.6 mW, 5.6 mW, 0.0843 Pa, 8.94 Pa).
% NOTE the constants: Weeks 1-2 use rho = 1.204, Week 4 rho c = 413, Week 5
% c = 344 (as their official solutions). The exams use rho = 1.2, c = 343.

%% A - Week 1: plane wave, coherent pair, cavity, temperature (rho = 1.204, c = 343)
rho_A = 1.204;  c_A = 343;  gamma = 1.401;  P0 = 101.3e3;   % GIVEN air at 20 C
f_A = 1000;  p_amp_A = 1;              % GIVEN [Hz], pressure amplitude [Pa]
% $$\lambda = \frac{c}{f},\quad k = \frac{2\pi f}{c},\quad |u| = \frac{|p|}{\rho c},\quad |\xi| = \frac{|u|}{\omega}$$
lambda_A = c_A/f_A                     % 0.343 m (official 34.3 cm)
k_A = 2*pi*f_A/c_A                     % 18.3 rad/m (official)
u_amp_A = p_amp_A/(rho_A*c_A)          % 2.42 mm/s (official)
xi_amp_A = u_amp_A/(2*pi*f_A)          % 0.385 um (official)
% Two equal coherent tones, one lagging by phi:
% $$|p| = |p_1 + p_2 e^{-j\varphi}|$$
p1_A = 0.5;  lag_A = [0 90 180 179];   % GIVEN each amplitude [Pa], lags [deg]
p_tot_A = abs(p1_A + p1_A*exp(-1j*lag_A*pi/180))   % 1, 0.71, 0, 0.0087 Pa (official)
% Adiabatic cavity: $$p = \gamma P_0\,\frac{\Delta V}{V}$$
dV_over_V_A = 0.002/100;               % GIVEN 0.002 %
p_cav_A = gamma*P0*dV_over_V_A         % 2.84 Pa (official)
% Temperature: $$c = 20.05\sqrt{T_K}\ \Rightarrow\ \frac{c_2}{c_1} = \sqrt{\frac{T_2}{T_1}},\qquad f\propto c$$
T_winter = 15 + 273.15;  T_summer = 32 + 273.15;  f_summer = 110;   % GIVEN
c_ratio_A = sqrt(T_summer/T_winter)    % 1.029 (official)
f_winter_A = f_summer/c_ratio_A        % 106.9 Hz (official; a quarter tone flat)

%% B - Week 2: helium, air-water transmission (rho_air = 1.204, c = 343)
c_He = 1000;                           % GIVEN sound speed in helium [m/s]
f_ratio_He = c_He/c_A                  % x2.91: same geometry, same wavelengths (official)
Z_air = rho_A*c_A;  Z_water = 1000*1480;   % GIVEN water
% $$R_{12} = \frac{Z_2-Z_1}{Z_2+Z_1},\quad T_p = \frac{p_t}{p_i} = \frac{2Z_2}{Z_1+Z_2}$$
R_air_to_water = (Z_water - Z_air)/(Z_water + Z_air)   % 0.99944 (official)
Pi_over_Pt_air_to_water = (Z_air + Z_water)/(2*Z_water)   % 0.50 (official)
Pi_over_Pt_water_to_air = (Z_air + Z_water)/(2*Z_air)     % 1793 (official)

%% C - Week 3 P4: bandwidth of a 1/n-octave filter
% $$\Delta f = f_c\left(2^{1/(2n)} - 2^{-1/(2n)}\right)$$
n_C = 12;  fc_C = 1000;                % GIVEN
df_C = fc_C*(2^(1/(2*n_C)) - 2^(-1/(2*n_C)))   % 57.8 Hz (official)

%% D - Week 4: lossy tube (rho c = 413, as the sheet) and distances from levels
% $$I_{net} = \frac{W_{abs}}{S},\quad I_i = \frac{I_{net}}{\alpha},\quad p_{i,rms} = \sqrt{\rho c I_i},\quad p_{max} = p_i(1+|R|),\ |R| = \sqrt{1-\alpha}$$
rho_c_D = 413;  d_D = 0.10;  W_abs_D = 1e-6;  alpha_D = 0.10;   % GIVEN
S_D = pi*(d_D/2)^2;
I_net_D = W_abs_D/S_D                  % 1.27e-4 W/m^2 (sheet answer)
pi_rms_D = sqrt(rho_c_D*I_net_D/alpha_D);
Lp_max_D = 20*log10(pi_rms_D*(1 + sqrt(1 - alpha_D))/20e-6)   % 97.0 dB (sheet answer)
% Free field, point source: $$r = r_1\,10^{(L_1 - L)/20}$$
L_D = [70 61 44];                      % GIVEN levels, with 64 dB at 1 m
r_D = 1*10.^((64 - L_D)/20)            % 0.5, 1.4, 10 m (MC2, answer c)

%% E - Week 5: monopole power, pair in phase / antiphase, three sirens (rho = 1.2, c = 344)
rho_E = 1.2;  c_E = 344;  rho_c_E = rho_E*c_E;
W_E = 0.020;  f_E = 250;  r_E = [3 10];    % GIVEN power [W], [Hz], distances [m]
% $$p_{rms}^2 = \frac{W\rho c}{4\pi r^2}$$
Lp_E = 10*log10(W_E*rho_c_E./(4*pi*r_E.^2)/(20e-6)^2)   % 82.6, 72.15 dB (official 82.6, 72.1)
k_E = 2*pi*f_E/c_E;  d_E = 0.20;       % GIVEN spacing of the pair [m]
% $$W_{in\,phase} = 2W\Big(1+\frac{\sin kd}{kd}\Big),\qquad W_{anti} = 2W\Big(1-\frac{\sin kd}{kd}\Big)\approx\frac86(kh)^2W,\ h = d/2$$
W_inphase_E = 2*W_E*(1 + sin(k_E*d_E)/(k_E*d_E))   % 74.7 mW (official 74.6)
W_anti_E = 2*W_E*(1 - sin(k_E*d_E)/(k_E*d_E))      % 5.33 mW exact
W_anti_approx_E = 8/6*(k_E*d_E/2)^2*W_E            % 5.56 mW (official 5.6, small-kh formula)
% Three sirens, equal power, at 3, 4 and 20 km, different frequencies, 74.5 dB together:
r_s = [3000 4000 20000];  L_tot_s = 74.5;   % GIVEN
p_tot_s = 20e-6*10^(L_tot_s/20);
p_3km = p_tot_s/sqrt(sum((r_s(1)./r_s).^2))   % 0.0843 Pa rms (official)
p_40m_amp = sqrt(2)*p_3km*r_s(1)/40           % 8.95 Pa amplitude (official 8.94)
