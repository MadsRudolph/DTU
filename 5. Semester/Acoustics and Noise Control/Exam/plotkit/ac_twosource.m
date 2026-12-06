function r = ac_twosource(L1, L2, dr, opts)
%AC_TWOSOURCE  Two coherent sources at one point: total level against frequency.
%   r = ac_twosource(80, 77, 0.5)            levels alone (dB) and path difference dr (m)
%   r = ac_twosource(80, 77, 0.5, f=343)     also mark one frequency
%   ..., Phase=180                           extra phase between the sources (antiphase pair)
% Draws L_tot = L1 + 10 log10(1 + a^2 + 2a cos(k dr + Phase)), a = 10^((L2-L1)/20),
% with the incoherent sum dashed. Returns the first cancellation frequency f_cancel,
% the in-phase maximum Lmax and the minimum Lmin, and Lf at f if given.
arguments
    L1 (1,1) double; L2 (1,1) double; dr (1,1) double
    opts.f (1,1) double = NaN
    opts.Phase (1,1) double = 0
    opts.c (1,1) double = 343
    opts.Save (1,1) string = ""
end
c = opts.c; a = 10^((L2 - L1)/20);
fc1 = mod(180 - opts.Phase, 360)/360*c/abs(dr);   % first frequency where k dr + Phase = 180°
if ~isfinite(fc1) || fc1 == 0, fc1 = c/(2*max(abs(dr), eps)); end
fmax = max([min(4*fc1, 20000), 1.3*opts.f]); fv = linspace(1, fmax, 4000);
Lt = @(f) L1 + 10*log10(max(1 + a^2 + 2*a*cosd(360*f*dr/c + opts.Phase), 1e-12));
r.Lmax = L1 + 20*log10(1 + a); r.Lmin = L1 + 20*log10(max(abs(1 - a), 1e-6));
r.Lincoh = L1 + 10*log10(1 + a^2); r.f_cancel = fc1; r.Lf = NaN;
fig = ak_fig(760, 380);
plot(fv, Lt(fv), 'Color', ak_col(1), 'LineWidth', 1.4); hold on
yline(r.Lincoh, '--', sprintf('incoherent %.1f dB', r.Lincoh), 'Color', ak_col(4));
if isfinite(opts.f), r.Lf = Lt(opts.f); plot(opts.f, r.Lf, 'o', 'MarkerFaceColor', ak_col(2), 'Color', ak_col(2)); end
xlabel('f (Hz)'); ylabel('L_{tot} (dB)'); grid on; ylim([max(r.Lmin, r.Lmax - 40) - 3, r.Lmax + 3])
title(sprintf('L_1 = %g dB, L_2 = %g dB, \\Deltar = %g m: dips every %.4g Hz from %.4g Hz', L1, L2, dr, c/abs(dr), fc1))
fprintf('max %.2f dB (in phase), min %.2f dB (antiphase), incoherent %.2f dB, first cancellation %.4g Hz\n', r.Lmax, r.Lmin, r.Lincoh, fc1);
if isfinite(opts.f), fprintf('at f = %g Hz: L_tot = %.2f dB\n', opts.f, r.Lf); end
ak_save(fig, opts.Save);
if nargout == 0, clear r, end
end
