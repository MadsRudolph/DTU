function r = ac_floor(h, opts)
%AC_FLOOR  Monopole at height h above a hard floor, and the dipole: power against frequency.
%   r = ac_floor(0.5)            source height h (m) above a rigid plane
%   r = ac_floor(0.5, f=200)     also mark one frequency
%   r = ac_floor(0.5, d=0.2)     also draw an antiphase pair (dipole) at spacing d
%   r = ac_floor(NaN, d=0.2)     the dipole alone
% Floor: W/W_free = 1 + sin(2kh)/(2kh) (+3 dB at low f, 0 dB far above).
% Dipole: W/W_mono = 2(1 - sin(kd)/(kd)) (falls 20 dB/decade at low f).
arguments
    h (1,1) double
    opts.f (1,1) double = NaN
    opts.d (1,1) double = NaN
    opts.c (1,1) double = 343
    opts.Save (1,1) string = ""
end
c = opts.c; fmax = max([4*c/(2*h), 4*c/opts.d, 1.3*opts.f], [], 'omitnan'); fv = logspace(log10(fmax/100), log10(fmax), 1500);
Wh = @(f) 10*log10(1 + sin(4*pi*f*h/c)./(4*pi*f*h/c));
Wd = @(f) 10*log10(2*(1 - sin(2*pi*f*opts.d/c)./(2*pi*f*opts.d/c)));
fig = ak_fig(760, 380);
leg = {}; hold on; set(gca, 'XScale', 'log')
if isfinite(h), semilogx(fv, Wh(fv), 'Color', ak_col(1), 'LineWidth', 1.6); leg{end+1} = 'monopole over the floor'; end
if isfinite(opts.d), semilogx(fv, Wd(fv), 'Color', ak_col(3), 'LineWidth', 1.4); leg{end+1} = sprintf('dipole, d = %g m', opts.d); end
r.Wh = NaN; r.Wd = NaN;
if isfinite(opts.f)
    if isfinite(h), r.Wh = Wh(opts.f); end
    if isfinite(opts.d), r.Wd = Wd(opts.f); end
    plot(opts.f, [r.Wh r.Wd], 'o', 'MarkerFaceColor', ak_col(2), 'Color', ak_col(2)); leg{end+1} = sprintf('f = %g Hz', opts.f);
end
yline(3, ':'); yline(0, ':'); xlabel('f (Hz)'); ylabel('power re one free monopole (dB)'); grid on
legend(leg, 'Location', 'southoutside', 'Orientation', 'horizontal'); ylim([max(-30, min(ylim)) 4.5])
if isfinite(h), title(sprintf('Source %g m above a hard floor: +3 dB below about %.3g Hz', h, c/(8*h))); else, title(sprintf('Antiphase pair, d = %g m: -20 dB per decade below %.3g Hz', opts.d, c/(2*pi*opts.d))); end
if isfinite(opts.f), fprintf('at f = %g Hz:', opts.f); if isfinite(h), fprintf(' floor %+.2f dB', r.Wh); end; if isfinite(opts.d), fprintf(', dipole %+.2f dB', r.Wd); end; fprintf('\n'); end
ak_save(fig, opts.Save);
if nargout == 0, clear r, end
end
