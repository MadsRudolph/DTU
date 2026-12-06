function r = ac_transmissibility(f0, opts)
%AC_TRANSMISSIBILITY  Force transmissibility of a spring-mounted machine against frequency.
%   r = ac_transmissibility(10)                  mounted resonance f0 (Hz), undamped
%   r = ac_transmissibility(10, zeta=0.05, f=50) damping ratio and the forcing frequency
% T = sqrt((1 + (2 zeta r)^2)/((1 - r^2)^2 + (2 zeta r)^2)), r = f/f0. Isolation starts at
% f = sqrt(2) f0. Returns T and TdB at f, and Tres at resonance.
arguments
    f0 (1,1) double
    opts.zeta (1,1) double = 0
    opts.f (1,1) double = NaN
    opts.Save (1,1) string = ""
end
z = opts.zeta; Tf = @(f) sqrt((1 + (2*z*f/f0).^2)./((1 - (f/f0).^2).^2 + (2*z*f/f0).^2));
fv = logspace(log10(f0/10), log10(max(30*f0, 3*opts.f)), 3000);
fig = ak_fig(760, 380);
semilogx(fv, 20*log10(Tf(fv)), 'Color', ak_col(1), 'LineWidth', 1.6); hold on
xline(sqrt(2)*f0, ':', '\surd2 f_0'); yline(0, ':'); grid on
r.Tres = Inf; if z > 0, r.Tres = sqrt(1 + (2*z)^2)/(2*z); end
r.T = NaN; r.TdB = NaN;
if isfinite(opts.f), r.T = Tf(opts.f); r.TdB = 20*log10(r.T); plot(opts.f, r.TdB, 'o', 'MarkerFaceColor', ak_col(2), 'Color', ak_col(2)); end
ylim([max(-60, min(20*log10(Tf(fv)))) - 3, min(40, max(20*log10(Tf(fv)))) + 3])
xlabel('f (Hz)'); ylabel('T (dB)'); title(sprintf('f_0 = %.4g Hz, \\zeta = %g', f0, z))
fprintf('f0 = %.4g Hz, isolation above %.4g Hz, T at resonance %.4g\n', f0, sqrt(2)*f0, r.Tres);
if isfinite(opts.f), fprintf('at f = %g Hz: T = %.4g (%.2f dB, isolation %.2f dB)\n', opts.f, r.T, r.TdB, -r.TdB); end
ak_save(fig, opts.Save);
if nargout == 0, clear r, end
end
