function r = pe_multilevel(Vcell, levels, opts)
%PE_MULTILEVEL  Cascaded H-bridge staircase: levels = 2*cells + 1 (5, 7, 9, ...).
%   r = pe_multilevel(100, 7)                         3 cells, equal-area angles
%   r = pe_multilevel(100, 7, Angles=[10 30 50])      your own switching angles [deg]
% Returns cells, angles, fundamental peak V1, Vrms, THD.
arguments
    Vcell (1,1) double; levels (1,1) double
    opts.Angles (1,:) double = []
    opts.Save (1,1) string = ""
end
s = (levels - 1)/2;
if s ~= round(s) || s < 1, error('levels must be odd and >= 3 (2*cells + 1)'); end
a = opts.Angles; if isempty(a), a = asind(((1:s) - 0.5)/s); end
x = linspace(0, 360, 36001); q = mod(x, 180); q = min(q, 180 - q);
vo = Vcell*sum(q >= a(:), 1).*sign(sind(x));
r.cells = s; r.angles = a;
r.V1 = 4*Vcell/pi*sum(cosd(a)); r.Vrms = sqrt(trapz(x, vo.^2)/360);
r.THD = sqrt(r.Vrms^2 - r.V1^2/2)/(r.V1/sqrt(2));
fig = pk_fig(760, 320);
plot(x, vo, 'Color', pk_col(1), 'LineWidth', 1.6); hold on; plot(x, r.V1*sind(x), '--', 'Color', pk_col(2))
xline(a, ':', compose('\\alpha_%d', 1:s)); xlim([0 360]); xticks(0:45:360); grid on
xlabel('\omegat (deg)'); ylabel('v_o (V)'); legend('v_o', 'v_{o1}', 'Location', 'southoutside', 'Orientation', 'horizontal')
title(sprintf('Cascaded %d-level inverter: %d H-bridges of %g V', levels, s, Vcell))
fprintf('%d cells, angles = %s deg, V1 = %.4g V peak, Vrms = %.4g V, THD = %.4g %%\n', s, mat2str(round(a, 2)), r.V1, r.Vrms, 100*r.THD);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
