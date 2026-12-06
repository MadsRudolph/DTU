function r = pe_capfilter(Vm, R, C, opts)
%PE_CAPFILTER  Full-wave bridge with a smoothing capacitor across the load R.
%   r = pe_capfilter(sqrt(2)*220, 500, 150e-6)    Vm = PEAK source voltage
% Draws |vs| and vo (exponential discharge after the diodes turn off). Returns the plotted
% Vdc and peak-to-peak ripple, plus the linear textbook estimates
% Vr_lin = Vm/(2fRC) and Vdc_lin = Vm - Vr_lin/2.
%   pe_capfilter(Vm, R, C, PF=true)   also draws the INPUT current i_s (the narrow
% charging pulses) under v_s and returns the input power factor PF, the crest
% factor CF, the displacement factor DF = cos(phi1) and the distortion I_s1/I_s.
% Compare PF with C = 0 (R only, PF = 1) to show what the capacitor does.
arguments
    Vm (1,1) double; R (1,1) double; C (1,1) double
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
    opts.PF (1,1) logical = false
end
f = opts.f; T = 1/f; t = linspace(0, 2*T, 8001);
vrect = abs(Vm*sin(2*pi*f*t));
% ideal diodes: C follows |vs| while |vs| falls slower than the RC discharge (the
% diodes stay on a little past the peak), then discharges until |vs| catches up
vo = vrect; dk = exp(-(t(2) - t(1))/(R*C));
for i = 2:numel(t), vo(i) = max(vrect(i), vo(i-1)*dk); end
k = t >= T/4;
r.Vdc = mean(vo(k)); r.Vrpp = max(vo(k)) - min(vo(k));
r.Vr_lin = Vm/(2*f*R*C); r.Vdc_lin = Vm - r.Vr_lin/2;
if opts.PF
    % the diodes conduct only while vo follows |vs|: is = C dvo/dt + vo/R there, 0 elsewhere
    on = abs(vo - vrect) < 1e-9*Vm;
    io = gradient(vo, t)*C + vo/R;
    is = on .* io .* sign(sin(2*pi*f*t));
    is(t < T/4) = NaN;   % hide the start-up inrush
    kk = t >= T; tt = t(kk); vs = Vm*sin(2*pi*f*tt); isk = is(kk);
    P = trapz(tt, vs.*isk)/T; Is = sqrt(trapz(tt, isk.^2)/T);
    a1 = 2/T*trapz(tt, isk.*cos(2*pi*f*tt)); b1 = 2/T*trapz(tt, isk.*sin(2*pi*f*tt));
    r.Is = Is; r.Is1 = hypot(a1, b1)/sqrt(2); r.Ispk = max(abs(isk));
    r.PF = P/(Vm/sqrt(2)*Is); r.DF = cos(atan2(a1, b1)); r.distortion = r.Is1/Is; r.CF = r.Ispk/Is;
    fig = pk_fig(760, 560); subplot(2,1,1)
end
if ~opts.PF, fig = pk_fig(760, 320); end
plot(t*1e3, vrect, ':', 'Color', pk_col(4)); hold on; plot(t*1e3, vo, 'Color', pk_col(1), 'LineWidth', 1.6)
yline(r.Vdc, '--', sprintf('V_{dc} \\approx %.4g V', r.Vdc)); xlabel('t (ms)'); ylabel('v (V)'); grid on
legend('|v_s|', 'v_o', 'Location', 'southoutside', 'Orientation', 'horizontal')
title(sprintf('C filter: R = %g \\Omega, C = %.4g \\muF, V_{r(pp)} = %.4g V', R, C*1e6, r.Vrpp))
if opts.PF
    subplot(2,1,2)
    yyaxis left; plot(t*1e3, Vm*sin(2*pi*f*t), ':', 'Color', pk_col(4)); ylabel('v_s (V)'); ylim(1.15*[-Vm Vm])
    yyaxis right; plot(t*1e3, is, 'Color', pk_col(2), 'LineWidth', 1.6); ylabel('i_s (A)'); ylim(1.15*[-r.Ispk r.Ispk])
    xlabel('t (ms)'); grid on
    title(sprintf('Input current: PF = %.3g (DF = cos\\phi_1 = %.3g, I_{s1}/I_s = %.3g), CF = %.3g', r.PF, r.DF, r.distortion, r.CF))
    fprintf('Input: Is = %.4g A rms, peak %.4g A, PF = %.3g (DF %.3g x distortion %.3g), CF = %.3g\n', r.Is, r.Ispk, r.PF, r.DF, r.distortion, r.CF);
end
fprintf('Vdc = %.4g V, ripple pp = %.4g V (linear estimate: Vr = %.4g V, Vdc = %.4g V)\n', r.Vdc, r.Vrpp, r.Vr_lin, r.Vdc_lin);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
