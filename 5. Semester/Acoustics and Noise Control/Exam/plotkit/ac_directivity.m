function r = ac_directivity(ka, opts)
%AC_DIRECTIVITY  Directivity of a baffled circular piston: |2 J1(x)/x|, x = ka sin(theta).
%   r = ac_directivity(5)          ka = 2 pi f a / c
% Draws the polar pattern in dB (front half space). Returns the -3 dB angle th3
% (sin th3 = 1.62/ka) and the first null th1 (sin th1 = 3.83/ka), NaN where they do not exist.
arguments
    ka (1,1) double
    opts.Save (1,1) string = ""
end
th = linspace(-pi/2, pi/2, 1441); x = ka*sin(th);
D = ones(size(x)); nz = abs(x) > 1e-9; D(nz) = abs(2*besselj(1, x(nz))./x(nz));
LdB = max(20*log10(D), -40);
r.th3 = NaN; r.th1 = NaN;
if ka > 1.616, r.th3 = asind(1.6163/ka); end
if ka > 3.8317, r.th1 = asind(3.8317/ka); end
fig = ak_fig(520, 480);
polarplot(th, LdB + 40, 'Color', ak_col(1), 'LineWidth', 1.6); ax = gca;
ax.ThetaZeroLocation = 'top'; ax.ThetaLim = [-90 90]; ax.RLim = [0 40];
ax.RTick = [0 10 20 30 40]; ax.RTickLabel = {'-40', '-30', '-20', '-10', '0 dB'};
title(sprintf('Baffled piston, ka = %.3g: -3 dB at %.3g°, first null %.3g°', ka, r.th3, r.th1))
fprintf('ka = %.4g: -3 dB angle %.4g deg, first null %.4g deg (NaN = none)\n', ka, r.th3, r.th1);
ak_save(fig, opts.Save);
if nargout == 0, clear r, end
end
