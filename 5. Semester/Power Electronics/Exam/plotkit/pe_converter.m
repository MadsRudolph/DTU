function r = pe_converter(Vm, R, alpha, opts)
%PE_CONVERTER  Single-phase full converter (4 thyristors) at firing angle alpha [deg].
%   r = pe_converter(sqrt(2)*220, 10, 45)          Vm = PEAK source voltage, R load (L = 0, E = 0)
%   r = pe_converter(sqrt(2)*220, 10, 45, Ia=10)   also the highly inductive (ripple-free Ia) case
% R load: current from alpha to pi each half, Vdc = Vm/pi (1 + cos alpha).
% Inductive: T1,T2 conduct alpha..pi+alpha, Vdc = 2Vm/pi cos alpha (negative above 90 deg = inverting).
arguments
    Vm (1,1) double; R (1,1) double; alpha (1,1) double
    opts.Ia (1,1) double = NaN
    opts.Save (1,1) string = ""
end
x = linspace(0, 720, 14401); vs = Vm*sind(x);
voR = (mod(x, 180) >= alpha).*abs(vs);
r.VdcR = Vm/pi*(1 + cosd(alpha));
r.VrmsR = Vm/sqrt(2)*sqrt((pi - deg2rad(alpha) + sind(2*alpha)/2)/pi);
r.IdcR = r.VdcR/R; r.IrmsR = r.VrmsR/R;
r.VdcL = 2*Vm/pi*cosd(alpha);
ind = ~isnan(opts.Ia);
fig = pk_fig(760, 300 + 260*ind);
if ind, subplot(2 + 1, 1, 1); end
plot(x, vs, 'Color', pk_col(4)); hold on; plot(x, voR, 'Color', pk_col(1), 'LineWidth', 1.6)
yline(r.VdcR, '--', sprintf('V_{dc} = %.4g V', r.VdcR)); xline(alpha + [0 180 360 540], ':')
ylabel('v (V)'); grid on; xlim([0 720]); xticks(0:90:720); legend('v_s', 'v_o (R load)', 'Location', 'eastoutside')
title(sprintf('Full converter, \\alpha = %g\\circ, R = %g \\Omega', alpha, R)); if ~ind, xlabel('\omegat (deg)'); end
if ind
    voL = vs.*sign(sind(x - alpha)); isL = opts.Ia*sign(sind(x - alpha));
    subplot(3,1,2); plot(x, vs, 'Color', pk_col(4)); hold on; plot(x, voL, 'Color', pk_col(2), 'LineWidth', 1.6)
    yline(r.VdcL, '--', sprintf('V_{dc} = %.4g V', r.VdcL)); ylabel('v (V)'); grid on; xlim([0 720]); xticks(0:90:720)
    legend('v_s', 'v_o (I_a const)', 'Location', 'eastoutside')
    subplot(3,1,3); plot(x, isL, 'Color', pk_col(3), 'LineWidth', 1.6); ylim([-1.3 1.3]*opts.Ia); grid on
    xlim([0 720]); xticks(0:90:720); ylabel('i_s (A)'); xlabel('\omegat (deg)'); legend('i_s', 'Location', 'eastoutside')
    r.PF = 2*sqrt(2)/pi*cosd(alpha);
end
fprintf('R load: Vdc = %.4g V, Vrms = %.4g V, Idc = %.4g A, Irms = %.4g A\n', r.VdcR, r.VrmsR, r.IdcR, r.IrmsR);
fprintf('inductive (ripple-free Ia): Vdc = %.4g V%s\n', r.VdcL, ternary(ind, sprintf(', input PF = %.4g', 2*sqrt(2)/pi*cosd(alpha)), ''));
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
function s = ternary(c, a, b), if c, s = a; else, s = b; end, end
