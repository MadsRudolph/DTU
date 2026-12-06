function r = ac_standing(pi_, R, f, opts)
%AC_STANDING  Standing wave in front of a reflecting surface (plane wave, normal incidence).
%   r = ac_standing(0.9, 0.9, 630)            incident amplitude pi_ (Pa), reflection R, frequency f
%   r = ac_standing(0.4+0.4j, 0.9, 630, d=0.6) also mark the point d in front of the surface
% R may be complex. Draws |p| against the distance from the surface (surface at 0) and
% the level in dB. Returns pd (amplitude at d), pmax, pmin, Lmax, Lmin (dB re 20 uPa,
% rms = amplitude/sqrt(2)), the standing wave ratio s, alpha = 1 - |R|^2 and the first
% minimum dmin from the surface.
arguments
    pi_ (1,1) double; R (1,1) double; f (1,1) double
    opts.d (1,1) double = NaN
    opts.c (1,1) double = 343
    opts.Save (1,1) string = ""
end
c = opts.c; k = 2*pi*f/c; lam = c/f;
xmax = max(1.25*lam, 1.15*opts.d); if ~isfinite(xmax), xmax = 1.25*lam; end
x = linspace(0, xmax, 2001);
p = abs(pi_*exp(1j*k*x) + R*pi_*exp(-1j*k*x));   % x = distance in front of the surface
L = 20*log10(p/sqrt(2)/20e-6);
r.pmax = abs(pi_)*(1 + abs(R)); r.pmin = abs(pi_)*abs(1 - abs(R));
r.Lmax = 20*log10(r.pmax/sqrt(2)/20e-6); r.Lmin = 20*log10(max(r.pmin, eps)/sqrt(2)/20e-6);
r.s = r.pmax/max(r.pmin, eps); r.alpha = 1 - abs(R)^2;
r.dmin = mod((angle(R) + pi)/(2*k), lam/2);   % 2kx + angle(R) = pi
r.pd = NaN;
if isfinite(opts.d), r.pd = abs(pi_*exp(1j*k*opts.d) + R*pi_*exp(-1j*k*opts.d)); end
fig = ak_fig(760, 420);
yyaxis left; plot(x, p, 'Color', ak_col(1), 'LineWidth', 1.6); hold on
yline(abs(pi_), ':', '|p_i|'); ylabel('|p| amplitude (Pa)'); ylim([0 1.1*r.pmax])
if isfinite(opts.d), plot(opts.d, r.pd, 'o', 'MarkerFaceColor', ak_col(2), 'Color', ak_col(2)); end
yyaxis right; plot(x, L, '--', 'Color', ak_col(4)); ylabel('L_p (dB re 20 \muPa, rms)')
xlabel('distance in front of the surface (m)'); grid on; set(gca, 'XDir', 'reverse')
title(sprintf('f = %g Hz, |R| = %.3g, \\alpha = %.3g, s = %.3g, first minimum %.3g m from the surface', f, abs(R), r.alpha, r.s, r.dmin))
fprintf('pmax = %.4g Pa (Lmax %.2f dB), pmin = %.4g Pa (Lmin %.2f dB), s = %.4g, alpha = %.4g, dmin = %.4g m\n', r.pmax, r.Lmax, r.pmin, r.Lmin, r.s, r.alpha, r.dmin);
if isfinite(opts.d), fprintf('at d = %g m: |p| = %.4g Pa (%.2f dB)\n', opts.d, r.pd, 20*log10(r.pd/sqrt(2)/20e-6)); end
ak_save(fig, opts.Save);
if nargout == 0, clear r, end
end
