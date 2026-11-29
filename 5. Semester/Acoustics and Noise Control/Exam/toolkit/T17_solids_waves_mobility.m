%% T17 - Structure-borne sound: waves in solids, bending, input mobility, isolator on a mobile floor
% 34840 exam toolkit. Fill in the GIVEN blocks, run, read the printed lines.
%
% Solves: longitudinal speed in a rod and in a plate, shear speed,
% bending stiffness, bending-wave speed and wavelength (exact and the
% 1.8 c_L h f rule), the critical frequency where c_B = c, the input
% mobility of rods / beams / plates (course text 6.3.4), and the
% isolator effectiveness E_iso when the floor is not rigid (L11 pages
% 48-52), plus the power a source injects into a receiver.
%
% Matches: course text Table 6.3.1 (block A: steel 5060 / 5270 / 3160 m/s),
% Lecture 11 sec. 6 (block B: 4 mm glass and 100 / 200 mm concrete f_c),
% Lecture 11 sec. 9-10 (blocks C-D: 140 mm concrete Y = 2.8e-6 m/(N s),
% 100 kg on 98.1 kN/m at 100 Hz: E_iso 52.1 dB rigid, 51.9 dB on the slab).
% Blocks B-D are own worked examples from the lecture note (recomputed).
% Companion: T14/T16 (mass on springs), T15 (f_c, sound insulation).

%% Constants
rho = 1.2;  c = 343;       % air (exam sheet)

%% A - Wave speeds in a solid (course text eq. 6.3.3-6.3.5)
% $$c_{L,rod} = \sqrt{\frac{E}{\rho_M}},\qquad c_{L,plate} = \sqrt{\frac{E}{\rho_M(1-\nu^2)}},\qquad c_S = \sqrt{\frac{G}{\rho_M}} = \sqrt{\frac{E}{2\rho_M(1+\nu)}}$$
E_A = 2.0e11;  rhoM_A = 7.8e3;  nu_A = 0.28;   % GIVEN steel (Table 6.3.1)
cL_rod = sqrt(E_A/rhoM_A)                % 5064 m/s (table c_l2 5060)
cL_plate = sqrt(E_A/(rhoM_A*(1 - nu_A^2)))  % 5275 m/s (table c_l1 5270), ~5 % faster
cS = sqrt(E_A/(2*rhoM_A*(1 + nu_A)))     % 3165 m/s (table 3160)
Zchar_ratio = rhoM_A*cL_rod/(rho*c)      % rho c_L of steel / rho c of air ~ 1e5

%% B - Bending waves and the critical frequency
% $$B' = \frac{Eh^3}{12(1-\nu^2)},\quad m'' = \rho_M h,\quad c_B = \sqrt{\omega}\sqrt[4]{\frac{B'}{m''}}\approx\sqrt{1.8\,c_L h f},\quad \lambda_B = \frac{c_B}{f}$$
% $$f_c = \frac{c^2}{2\pi}\sqrt{\frac{m''}{B'}}\approx\frac{c^2}{1.8\,c_L h}$$
E_B = [6.0e10 2.6e10 2.6e10];          % GIVEN glass, dense concrete, dense concrete [Pa]
rhoM_B = [2400 2300 2300];             % GIVEN [kg/m^3]
nu_B = [0.24 0.2 0.2];                 % GIVEN
h_B = [0.004 0.10 0.20];               % GIVEN thickness [m]
f_B = 1000;                            % GIVEN frequency for c_B [Hz]
Bp_B = E_B.*h_B.^3./(12*(1 - nu_B.^2)) % bending stiffness per width [N m]
m_B = rhoM_B.*h_B                      % mass per area [kg/m^2]
cL_B = sqrt(E_B./(rhoM_B.*(1 - nu_B.^2)));
cB_B = sqrt(2*pi*f_B)*(Bp_B./m_B).^(1/4)   % exact [m/s]; 100 mm concrete at 1 kHz: 789 m/s
cB_rule_B = sqrt(1.8*cL_B.*h_B*f_B)        % rule (course eq. 6.3.11)
lambdaB_B = cB_B/f_B
fc_B = c^2/(2*pi)*sqrt(m_B./Bp_B)      % 3148 Hz, 189 Hz, 94.5 Hz
fc_rule_B = c^2./(1.8*cL_B.*h_B)       % within 1 % of the exact value
% c_B grows with sqrt(f) (dispersive). f_c is where c_B = c: above it the
% plate radiates efficiently (coincidence). Thick plate -> low f_c.
% Thin-plate formulas hold while lambda_B > 6h.

%% C - Input mobility of the receiver (point force, course text 6.3.4)
% $$Y_{rod,end} = \frac{1}{m'c_L},\quad Y_{beam,end} = \frac{1-j}{m'c_B},\quad Y_{beam,inf} = \frac{1-j}{4m'c_B},\quad Y_{plate,edge} = \frac{1}{3.5\sqrt{B'm''}},\quad Y_{plate,inf} = \frac{1}{8\sqrt{B'm''}}$$
E_C = 2.6e10;  rhoM_C = 2300;  nu_C = 0.2;  h_C = 0.14;   % GIVEN 140 mm concrete slab
Bp_C = E_C*h_C^3/(12*(1 - nu_C^2))     % 6.19e6 N m
m_C = rhoM_C*h_C                       % 322 kg/m^2
Y_plate_inf = 1/(8*sqrt(Bp_C*m_C))     % 2.80e-6 m/(N s), real: the plate acts like a damper
Y_plate_edge = 1/(3.5*sqrt(Bp_C*m_C))
% Source/elements as mobilities: mass 1/(j w m), spring j w/s, damper 1/r.

%% D - Isolator effectiveness on a rigid vs a mobile floor (L11 pages 51-52)
% $$E_{iso} = \left|1+\frac{Y_I}{Y_S+Y_R}\right|^2,\qquad Y_I = \frac{j\omega}{s},\quad Y_S = \frac{1}{j\omega m}$$
m_D = 100;  s_D = 98.1e3;  f_D = 100;  % GIVEN machine mass [kg], isolator stiffness [N/m], [Hz]
w_D = 2*pi*f_D;
Y_I = 1j*w_D/s_D;
Y_S = 1/(1j*w_D*m_D);
Y_R = [0 Y_plate_inf];                 % GIVEN receiver: rigid floor, then the 140 mm slab
Eiso_dB = 10*log10(abs(1 + Y_I./(Y_S + Y_R)).^2)   % 52.1 dB rigid, 51.9 dB on the slab
% Good isolation needs |Y_I| >> |Y_S + Y_R|: the isolator must be the most
% mobile (softest) element. A light floor at its resonance spoils it.

%% E - Source bolted straight onto a receiver: force, velocity, power
% $$F = \frac{v_{free}}{Y_S+Y_R},\qquad v_R = \frac{Y_R}{Y_S+Y_R}v_{free},\qquad P = \tfrac12|F|^2\,\mathrm{Re}\{Y_R\}$$
v_free_E = 1e-3;                        % GIVEN free velocity amplitude of the source [m/s]
F_E = v_free_E/(Y_S + Y_plate_inf);
F_E_amp = abs(F_E)
vR_E_amp = abs(Y_plate_inf*F_E)
P_E = 0.5*abs(F_E)^2*real(Y_plate_inf)  % power into the slab [W]
