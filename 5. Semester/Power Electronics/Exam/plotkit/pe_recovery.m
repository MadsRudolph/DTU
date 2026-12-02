function r = pe_recovery(trr, didt, SF, opts)
%PE_RECOVERY  Diode reverse recovery (Rashid): SF = tb/ta, triangular reverse pulse.
%   r = pe_recovery(6e-6, 80e6, 0.5)          trr [s], di/dt [A/s], softness factor
%   r = pe_recovery(6e-6, 80e6, 0.5, IF=100)  forward current, only sets the drawing
arguments
    trr (1,1) double; didt (1,1) double; SF (1,1) double
    opts.IF (1,1) double = NaN
    opts.Save (1,1) string = ""
end
r.ta = trr/(1 + SF);  r.tb = trr - r.ta;
r.IRR = r.ta*didt;  r.QRR = 0.5*r.IRR*trr;
IF = opts.IF; if isnan(IF), IF = 0.5*r.IRR; end
t0 = IF/didt;
t = [-0.15*trr, 0, t0, t0 + r.ta, t0 + trr, t0 + 1.3*trr];
i = [IF, IF, 0, -r.IRR, 0, 0];
fig = pk_fig(640, 320);
fill([t0 t0+r.ta t0+trr]*1e6, [0 -r.IRR 0], pk_col(1), 'FaceAlpha', 0.15, 'EdgeColor', 'none'); hold on
plot(t*1e6, i, 'Color', pk_col(1), 'LineWidth', 1.8); yline(0, 'k')
xline((t0 + [0 r.ta trr])*1e6, ':', {'i = 0', 't_a', 't_{rr}'}, 'LabelOrientation', 'horizontal', 'LabelVerticalAlignment', 'bottom');
yline(-r.IRR, '--', sprintf('-I_{RR} = -%.4g A', r.IRR));
text((t0 + 0.55*trr)*1e6, -0.35*r.IRR, 'Q_{RR}', 'HorizontalAlignment', 'center');
xlabel('t (\mus)'); ylabel('i_D (A)'); grid on
title(sprintf('Reverse recovery: t_a = %.3g \\mus, t_b = %.3g \\mus, I_{RR} = %.4g A, Q_{RR} = %.4g \\muC', ...
    r.ta*1e6, r.tb*1e6, r.IRR, r.QRR*1e6))
fprintf('ta = %.4g us, tb = %.4g us, I_RR = %.4g A, Q_RR = %.4g uC\n', r.ta*1e6, r.tb*1e6, r.IRR, r.QRR*1e6);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
