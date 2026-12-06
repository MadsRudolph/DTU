function r = ac_masslaw(m, opts)
%AC_MASSLAW  Sound reduction index of a single panel against frequency.
%   r = ac_masslaw(20)                         mass per area m (kg/m^2): normal and field mass law
%   r = ac_masslaw(20, fc=1200, eta=0.01)      add the coincidence region above fc
%   r = ac_masslaw(20, f=500)                  mark one frequency
% R0 = 20 log10(2 pi f m/(2 rho c)), field = R0 - 5, above fc: R0 + 10 log10(2 eta f/(pi fc)).
arguments
    m (1,1) double
    opts.fc (1,1) double = NaN
    opts.eta (1,1) double = 0.01
    opts.f (1,1) double = NaN
    opts.rho (1,1) double = 1.2
    opts.c (1,1) double = 343
    opts.Save (1,1) string = ""
end
z = opts.rho*opts.c; fv = logspace(log10(50), log10(10000), 800);
R0 = @(f) 20*log10(2*pi*f*m/(2*z));
fig = ak_fig(760, 400);
semilogx(fv, R0(fv), ':', 'Color', ak_col(4)); hold on
semilogx(fv, R0(fv) - 5, 'Color', ak_col(1), 'LineWidth', 1.6); leg = {'normal incidence R_0', 'field R_0 - 5'};
r.R0 = NaN; r.Rf = NaN; r.Rc = NaN;
if isfinite(opts.fc)
    hi = fv >= opts.fc; semilogx(fv(hi), R0(fv(hi)) + 10*log10(2*opts.eta*fv(hi)/(pi*opts.fc)), 'Color', ak_col(3), 'LineWidth', 1.6);
    xline(opts.fc, '--', sprintf('f_c = %.4g Hz', opts.fc)); leg{end+1} = sprintf('above f_c, \\eta = %g', opts.eta);
end
if isfinite(opts.f)
    r.R0 = R0(opts.f); r.Rf = r.R0 - 5; plot(opts.f, r.Rf, 'o', 'MarkerFaceColor', ak_col(2), 'Color', ak_col(2)); leg{end+1} = sprintf('f = %g Hz', opts.f);
    if isfinite(opts.fc) && opts.f >= opts.fc, r.Rc = r.R0 + 10*log10(2*opts.eta*opts.f/(pi*opts.fc)); end
end
grid on; xlabel('f (Hz)'); ylabel('R (dB)'); legend(leg, 'Location', 'southeast')
title(sprintf('Single panel, m = %g kg/m^2: +6 dB per octave and per doubling of mass', m))
if isfinite(opts.f), fprintf('at f = %g Hz: R0 = %.2f dB, field %.2f dB', opts.f, r.R0, r.Rf); if isfinite(r.Rc), fprintf(', above fc %.2f dB', r.Rc); end; fprintf('\n'); end
ak_save(fig, opts.Save);
if nargout == 0, clear r, end
end
