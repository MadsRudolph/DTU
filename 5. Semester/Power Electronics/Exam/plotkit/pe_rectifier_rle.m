function r = pe_rectifier_rle(Vm, R, L, E, opts)
%PE_RECTIFIER_RLE  Single-phase bridge into an R-L-E load, continuous current (Rashid 3.4).
%   r = pe_rectifier_rle(sqrt(2)*230, 2.5, 6.5e-3, 10)   Vm = PEAK source voltage
% Returns I0 (current at wt = 0, pi, ...), Idc, Irms. If I0 < 0 the current is
% discontinuous and the formula does not hold (a warning is printed).
arguments
    Vm (1,1) double; R (1,1) double; L (1,1) double; E (1,1) double
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
end
w = 2*pi*opts.f; Z = sqrt(R^2 + (w*L)^2); th = atan(w*L/R);
r.I0 = Vm/Z*(1 + exp(-R/L*pi/w))/(1 - exp(-R/L*pi/w))*sin(th) - E/R;
if r.I0 < 0, warning('I0 < 0: current is discontinuous, continuous-mode formula invalid'); end
x = linspace(0, 4*pi, 8001); xh = mod(x, pi);
io = Vm/Z*sin(xh - th) + (r.I0 + E/R + Vm/Z*sin(th))*exp(-R/(w*L)*xh) - E/R;
vs = Vm*sin(x); is = sign(vs).*io;
r.Idc = trapz(x, io)/(4*pi); r.Irms = sqrt(trapz(x, io.^2)/(4*pi));
fig = pk_fig(760, 480);
subplot(2,1,1); plot(x/pi, vs, 'Color', pk_col(4)); hold on; plot(x/pi, abs(vs), 'Color', pk_col(1), 'LineWidth', 1.6)
yline(E, ':', 'E'); ylabel('v (V)'); grid on; legend('v_s', 'v_o', 'Location', 'eastoutside')
title(sprintf('Bridge, R-L-E load: I_0 = %.4g A', r.I0))
subplot(2,1,2); plot(x/pi, io, 'Color', pk_col(2), 'LineWidth', 1.6); hold on; plot(x/pi, is, '--', 'Color', pk_col(3))
yline(r.Idc, '--', sprintf('I_{dc} = %.4g A', r.Idc)); ylabel('i (A)'); xlabel('\omegat / \pi'); grid on
legend('i_o', 'i_s', 'Location', 'eastoutside')
fprintf('I0 = %.4g A, Idc = %.4g A, Irms = %.4g A\n', r.I0, r.Idc, r.Irms);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
