function pe_help
%PE_HELP  One-line waveform plots for the 62755 exam ("plot / sketch the waveform").
% Put this line at the top of a live script once:
%   addpath(fullfile(getenv('HOME'),'DTU','5. Semester','Power Electronics','Exam','plotkit'))
%
% AC sources are always given as the PEAK voltage Vm. If the paper gives an rms
% value Vs, pass sqrt(2)*Vs. Every function draws one figure, prints the key
% numbers and returns them in a struct: r = pe_rectifier(230, 10); r.Vdc
% Add Save="name" to any call to also write plots/name.png.
%
%   pe_pulse(Ip, T0, T)                      pulse current, rms + avg   Shape="halfsine"|"rect"
%   pe_recovery(trr, didt, SF)               diode reverse recovery     IF=forward current (drawing only)
%   pe_rectifier(Vm, R)                      1-phase diode rectifier, R Type="full"|"half"
%   pe_rectifier_rle(Vm, R, L, E)            1-phase bridge, R-L-E load (continuous current)
%   pe_capfilter(Vm, R, C)                   bridge + smoothing capacitor
%   pe_capfilter(Vm, R, C, PF=true)          ... + input current pulses and the PF
%   pe_rectifier3(Vm, R)                     3-phase bridge, R load     Vm = peak PHASE voltage
%   pe_chopper(Vs, R, L, E, f, k)            step-down chopper, R-L-E load
%   pe_inverter(Vs, R, L, C)                 square-wave inverter, R-L-C load   Bridge="full"|"half", C=Inf for none
%   pe_spwm(Vs, mf, ma)                      sinusoidal PWM (bipolar)
%   pe_multilevel(Vcell, levels)             cascaded H-bridge staircase   Angles=[deg] optional
%   pe_converter(Vm, R, alpha)               1-phase full converter (thyristors) at alpha   Ia=load current for the inductive case
%
% Hand-in helpers:
%   make_exam_mlx                            exam PDF -> live script with every question (file picker)
%   final_mlx('Exam.mlx')                    HAND-IN: strip every generated hint, then tidy_mlx
%   tidy_mlx('Exam.mlx')                     pasted $..$, **bold**, '- ' lines -> real equations, bold, bullets
%   make_handin_pdf('Exam.mlx')              re-run everything and export the PDF
%
% All functions take f=50 by default (pass f=60 etc. as a name-value pair, except
% pe_chopper where f is the switching frequency and positional).
help pe_help
end
