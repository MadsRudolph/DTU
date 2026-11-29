%% T04 - Three-phase and multiphase diode rectifiers: R load, RL+E load
% 62755 exam toolkit. Fill in the GIVEN lines of the block you need, run, read the printed lines.
%
% Matches: Problem 3.4 (block A: 3-phase bridge, Idc 60 A at 280.7 V: Vm 169.7 V,
%   eta 99.83 %, FF 1.0009, RF 4.2 %, TUF 0.9542, PIV 293.9 V, Im 62.83 A);
%   Problem 3.3 (block B: 3-phase star, Idc 30 A at 140 V: eta 96.77 %,
%   FF 1.0166, RF 18.27 %, TUF 0.6642, PIV 293.2 V, Im 36.28 A);
%   Assignment A.3.3 / A 2.3 at 50 Hz (block C: Vab 208 V, L 1.5 mH, R 2.5,
%   E 10 V: I0 105.19 A, ID(av) 36.12 A, ID(rms) 62.59 A, Io(rms) 108.40 A,
%   PF 0.9553; Rashid's 60 Hz I0 = 105.85 A).
% Notes: [[Topic 3 - Diode Rectifiers#6. Three-phase bridge rectifier (Rev. slides 22–28)]]

%% A - Three-phase bridge, R load (Vm = PEAK PHASE voltage)
Vdc_given = 280.7;  Idc = 60;          % GIVEN (or give Vm and R directly)
% $$V_{dc} = \frac{3\sqrt3}{\pi}V_m = 1.654\,V_m$$
Vm = Vdc_given/(3*sqrt(3)/pi)          % 169.7 V
R = Vdc_given/Idc
Vdc = 3*sqrt(3)/pi*Vm
% $$V_{rms} = V_m\sqrt{\tfrac32 + \tfrac{9\sqrt3}{4\pi}}$$
Vrms = Vm*sqrt(3/2 + 9*sqrt(3)/(4*pi))
Irms = Vrms/R
eta = (Vdc*Idc)/(Vrms*Irms)            % 0.9983
FF = Vrms/Vdc                          % 1.0009
RF = sqrt(FF^2 - 1)                    % 0.042
% $$I_m = \frac{\sqrt3V_m}{R},\quad I_{D,av} = \frac{I_{dc}}{3},\quad I_{D,rms} = I_m\sqrt{\tfrac1\pi\left(\tfrac\pi6 + \tfrac12\sin\tfrac{2\pi}{6}\right)}$$
Im = sqrt(3)*Vm/R                      % 62.83 A
ID_av = Idc/3
ID_rms = Im*sqrt((pi/6 + sin(2*pi/6)/2)/pi)   % 0.5518 Im
Is = sqrt(2)*ID_rms                    % 0.7804 Im (line current)
Vph = Vm/sqrt(2)
% $$TUF = \frac{P_{dc}}{3V_sI_s}$$
TUF = (Vdc*Idc)/(3*Vph*Is)             % 0.9542
PIV = sqrt(3)*Vm                       % 293.9 V
PF = (Vrms*Irms)/(3*Vph*Is)            % 0.9558

%% B - q-phase star rectifier, R load (Problem 3.3: q = 3)
q = 3;  Vdc_q_given = 140;  Idc_q = 30;    % GIVEN
% $$V_{dc} = V_m\frac q\pi\sin\frac\pi q,\quad V_{rms} = V_m\sqrt{\frac{q}{2\pi}\left(\frac\pi q + \tfrac12\sin\frac{2\pi}{q}\right)}$$
Vm_q = Vdc_q_given/(q/pi*sin(pi/q))    % 169.3 V
R_q = Vdc_q_given/Idc_q
Vrms_q = Vm_q*sqrt(q/(2*pi)*(pi/q + sin(2*pi/q)/2))
eta_q = (Vdc_q_given*Idc_q)/(Vrms_q^2/R_q)   % 0.9677
FF_q = Vrms_q/Vdc_q_given              % 1.0166
RF_q = sqrt(FF_q^2 - 1)                % 0.1827
Im_q = Vm_q/R_q                        % peak diode current 36.28 A
% Each diode = one secondary winding, conducts 2*pi/q:
% $$I_s = I_m\sqrt{\frac{1}{2\pi}\left(\frac\pi q + \tfrac12\sin\frac{2\pi}{q}\right)}$$
Is_q = Im_q*sqrt((pi/q + sin(2*pi/q)/2)/(2*pi))
TUF_q = (Vdc_q_given*Idc_q)/(q*Vm_q/sqrt(2)*Is_q)   % 0.6642
PIV_q = sqrt(3)*Vm_q                   % q = 3: line peak; q even: 2 Vm
% Dominant output harmonic is at q*f (6-phase: 300 Hz at 50 Hz)

%% C - Three-phase bridge with R-L-E load, continuous current (A.3.3)
Vab = 208;  f = 50;  Rl = 2.5;  L = 1.5e-3;  E = 10;   % GIVEN: Vab = rms LINE voltage
w = 2*pi*f;
Z = sqrt(Rl^2 + (w*L)^2)
theta = atan(w*L/Rl);                  % [rad]
theta_deg = theta*180/pi
% Output follows vab = sqrt(2) Vab sin(wt) for pi/3 <= wt <= 2pi/3; steady state i(pi/3) = i(2pi/3) = I0
% $$I_0 = \frac{\sqrt2V_{ab}}{Z}\,\frac{\sin(2\pi/3 - \theta) - \sin(\pi/3 - \theta)e^{-\frac{R}{L}\frac{\pi}{3\omega}}}{1 - e^{-\frac{R}{L}\frac{\pi}{3\omega}}} - \frac ER$$
I0 = sqrt(2)*Vab/Z*(sin(2*pi/3 - theta) - sin(pi/3 - theta)*exp(-Rl/L*pi/(3*w)))/(1 - exp(-Rl/L*pi/(3*w))) - E/Rl   % 105.19 A
io = @(x) sqrt(2)*Vab/Z*sin(x - theta) + (I0 + E/Rl - sqrt(2)*Vab/Z*sin(pi/3 - theta))*exp(-Rl/(w*L)*(x - pi/3)) - E/Rl;
Idc_C = integral(io, pi/3, 2*pi/3)/(pi/3)
Io_rms = sqrt(integral(@(x) io(x).^2, pi/3, 2*pi/3)/(pi/3))   % 108.40 A
ID_av_C = Idc_C/3                      % 36.12 A
ID_rms_C = Io_rms/sqrt(3)              % 62.59 A
Is_C = sqrt(2)*ID_rms_C                % line current
% $$PF = \frac{I_{o,rms}^2R + EI_{dc}}{\sqrt3V_{ab}I_s}$$
PF_C = (Io_rms^2*Rl + E*Idc_C)/(sqrt(3)*Vab*Is_C)   % 0.9553
