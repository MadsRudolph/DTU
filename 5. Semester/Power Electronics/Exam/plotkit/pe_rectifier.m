function r = pe_rectifier(Vm, R, opts)
%PE_RECTIFIER  Single-phase diode rectifier with an R load: vs, vo, diode and source currents.
%   r = pe_rectifier(230, 10)               full wave (bridge or centre-tap: same vo)
%   r = pe_rectifier(230, 10, Type="half")  half wave
% Vm is the PEAK source voltage. Returns Vdc, Vrms, Idc, Irms, and the
% performance figures eta, FF, RF, TUF, PIV, CF, PF (bridge; centre-tap TUF differs).
arguments
    Vm (1,1) double; R (1,1) double
    opts.Type (1,1) string = "full"
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
end
x = linspace(0, 4*pi, 8001); vs = Vm*sin(x);
half = opts.Type == "half";
if half, vo = max(vs, 0); else, vo = abs(vs); end
io = vo/R;
if half
    r.Vdc = Vm/pi; r.Vrms = Vm/2; is = io;
    r.TUF = (r.Vdc^2/R)/((Vm/sqrt(2))*(Vm/2/R)); r.PIV = Vm;
    r.CF = (Vm/R)/(Vm/2/R); r.PF = (r.Vrms^2/R)/((Vm/sqrt(2))*(Vm/2/R));
else
    r.Vdc = 2*Vm/pi; r.Vrms = Vm/sqrt(2); is = vs/R;
    r.TUF = (r.Vdc^2/R)/((Vm/sqrt(2))*(Vm/sqrt(2)/R)); r.PIV = Vm;
    r.CF = sqrt(2); r.PF = 1;
end
r.Idc = r.Vdc/R; r.Irms = r.Vrms/R;
r.eta = r.Vdc^2/r.Vrms^2; r.FF = r.Vrms/r.Vdc; r.RF = sqrt(r.FF^2 - 1);
fig = pk_fig(760, 560);
subplot(3,1,1); plot(x/pi, vs, 'Color', pk_col(4)); hold on; plot(x/pi, vo, 'Color', pk_col(1), 'LineWidth', 1.6)
yline(r.Vdc, '--', sprintf('V_{dc} = %.4g V', r.Vdc)); ylabel('v (V)'); grid on
legend('v_s', 'v_o', 'Location', 'eastoutside')
title(sprintf('Single-phase %s-wave rectifier, V_m = %g V, R = %g \\Omega', opts.Type, Vm, R))
subplot(3,1,2)
if half
    plot(x/pi, io, 'Color', pk_col(2), 'LineWidth', 1.4); legend('i_{D1} = i_o', 'Location', 'eastoutside')
else
    plot(x/pi, (vs > 0).*vs/R, 'Color', pk_col(2), 'LineWidth', 1.4); hold on
    plot(x/pi, (vs < 0).*(-vs)/R, '--', 'Color', pk_col(3), 'LineWidth', 1.4)
    legend('i_{D1} = i_{D2}', 'i_{D3} = i_{D4}', 'Location', 'eastoutside')
end
ylabel('i_D (A)'); grid on
subplot(3,1,3); plot(x/pi, is, 'Color', pk_col(1), 'LineWidth', 1.4); hold on; plot(x/pi, io, '--', 'Color', pk_col(2))
yline(r.Idc, ':', sprintf('I_{dc} = %.4g A', r.Idc)); ylabel('i (A)'); xlabel('\omegat / \pi'); grid on
legend('i_s', 'i_o', 'Location', 'eastoutside')
fprintf('Vdc = %.4g V, Vrms = %.4g V, Idc = %.4g A, Irms = %.4g A\n', r.Vdc, r.Vrms, r.Idc, r.Irms);
fprintf('eta = %.4g, FF = %.4g, RF = %.4g, TUF = %.4g, PIV = %.4g V, CF = %.4g, PF = %.4g\n', ...
    r.eta, r.FF, r.RF, r.TUF, r.PIV, r.CF, r.PF);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
