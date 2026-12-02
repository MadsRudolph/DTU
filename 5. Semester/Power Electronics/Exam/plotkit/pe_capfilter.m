function r = pe_capfilter(Vm, R, C, opts)
%PE_CAPFILTER  Full-wave bridge with a smoothing capacitor across the load R.
%   r = pe_capfilter(sqrt(2)*220, 500, 150e-6)    Vm = PEAK source voltage
% Draws |vs| and vo (exponential discharge after each peak). Returns the plotted
% Vdc and peak-to-peak ripple, plus the linear textbook estimates
% Vr_lin = Vm/(2fRC) and Vdc_lin = Vm - Vr_lin/2.
arguments
    Vm (1,1) double; R (1,1) double; C (1,1) double
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
end
f = opts.f; T = 1/f; t = linspace(0, 2*T, 8001);
vrect = abs(Vm*sin(2*pi*f*t));
vo = max(vrect, Vm*exp(-mod(t - T/4, T/2)/(R*C)));
vo(t < T/4) = vrect(t < T/4);
k = t >= T/4;
r.Vdc = mean(vo(k)); r.Vrpp = max(vo(k)) - min(vo(k));
r.Vr_lin = Vm/(2*f*R*C); r.Vdc_lin = Vm - r.Vr_lin/2;
fig = pk_fig(760, 320);
plot(t*1e3, vrect, ':', 'Color', pk_col(4)); hold on; plot(t*1e3, vo, 'Color', pk_col(1), 'LineWidth', 1.6)
yline(r.Vdc, '--', sprintf('V_{dc} \\approx %.4g V', r.Vdc)); xlabel('t (ms)'); ylabel('v (V)'); grid on
legend('|v_s|', 'v_o', 'Location', 'southoutside', 'Orientation', 'horizontal')
title(sprintf('C filter: R = %g \\Omega, C = %.4g \\muF, V_{r(pp)} = %.4g V', R, C*1e6, r.Vrpp))
fprintf('Vdc = %.4g V, ripple pp = %.4g V (linear estimate: Vr = %.4g V, Vdc = %.4g V)\n', r.Vdc, r.Vrpp, r.Vr_lin, r.Vdc_lin);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
