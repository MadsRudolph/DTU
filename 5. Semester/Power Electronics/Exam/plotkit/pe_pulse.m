function r = pe_pulse(Ip, T0, T, opts)
%PE_PULSE  Pulse current of peak Ip, width T0, period T: plot, I_rms, I_avg.
%   r = pe_pulse(100, 10e-3, 20e-3)                    half-sine pulse (default)
%   r = pe_pulse(100, 10e-3, 20e-3, Shape="rect")      rectangular pulse
arguments
    Ip (1,1) double; T0 (1,1) double; T (1,1) double
    opts.Shape (1,1) string = "halfsine"
    opts.Save (1,1) string = ""
end
t = linspace(0, 2*T, 8001); tm = mod(t, T); on = tm < T0;
if opts.Shape == "rect"
    i = Ip*on;
    r.Irms = Ip*sqrt(T0/T);  r.Iavg = Ip*T0/T;
else
    i = Ip*sin(pi*tm/T0).*on;
    r.Irms = Ip*sqrt(T0/(2*T));  r.Iavg = 2*Ip*T0/(pi*T);
end
fig = pk_fig(640, 300);
plot(t*1e3, i, 'Color', pk_col(1), 'LineWidth', 1.8); hold on
yline(r.Iavg, '--', sprintf('I_{avg} = %.2f A', r.Iavg)); yline(r.Irms, ':', sprintf('I_{rms} = %.2f A', r.Irms));
xlabel('t (ms)'); ylabel('i (A)'); grid on; ylim([-0.05 1.15]*Ip)
title(sprintf('%s pulse: I_p = %g A, T_0 = %g ms, T = %g ms', opts.Shape, Ip, T0*1e3, T*1e3))
fprintf('I_rms = %.4g A, I_avg = %.4g A\n', r.Irms, r.Iavg);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
