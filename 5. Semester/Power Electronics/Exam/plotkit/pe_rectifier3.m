function r = pe_rectifier3(Vm, R, opts)
%PE_RECTIFIER3  Three-phase diode bridge (6-pulse) with an R load.
%   r = pe_rectifier3(sqrt(2)*230, 10)   Vm = PEAK PHASE voltage (line peak = sqrt(3)*Vm)
% Top diodes D1, D3, D5 conduct on the most positive phase (a, b, c); bottom
% diodes D4, D6, D2 on the most negative. Each diode conducts 120 deg;
% vo = the largest line voltage, six pulses per cycle.
arguments
    Vm (1,1) double; R (1,1) double
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
end
x = linspace(0, 720, 14401);
v = Vm*[sind(x); sind(x - 120); sind(x + 120)];
[vmax, top] = max(v, [], 1); [vmin, bot] = min(v, [], 1);
vo = vmax - vmin; io = vo/R;
r.Vdc = 3*sqrt(3)*Vm/pi; r.Vrms = sqrt(3)*Vm*sqrt(0.5 + 3*sqrt(3)/(4*pi));
r.Idc = r.Vdc/R; r.Irms = r.Vrms/R; r.PIV = sqrt(3)*Vm;
r.ID_avg = r.Idc/3; r.ID_rms = r.Irms/sqrt(3);
fig = pk_fig(760, 620);
subplot(3,1,1); plot(x, v, 'Color', pk_col(4)); hold on; plot(x, vmax, 'Color', pk_col(2), 'LineWidth', 1.2); plot(x, vmin, 'Color', pk_col(3), 'LineWidth', 1.2)
ylabel('v (V)'); grid on; xlim([0 720]); xticks(0:60:720)
title(sprintf('Three-phase bridge, V_m = %g V (phase), R = %g \\Omega', Vm, R))
legend('v_a','v_b','v_c','top rail','bottom rail','Location','eastoutside')
subplot(3,1,2); plot(x, vo, 'Color', pk_col(1), 'LineWidth', 1.6); hold on
plot(x, sqrt(3)*Vm*sind(x + 30), ':', 'Color', pk_col(4))
yline(r.Vdc, '--', sprintf('V_{dc} = %.4g V', r.Vdc)); ylabel('v_o (V)'); grid on; xlim([0 720]); xticks(0:60:720)
legend('v_o','v_{ab}','Location','eastoutside')
subplot(3,1,3); names = {'D1','D3','D5'};
for p = 1:3, plot(x, (top == p).*io + (p-1)*0, 'LineWidth', 1.4, 'Color', pk_col(p)); hold on; end
ylabel('i_D top (A)'); xlabel('\omegat (deg)'); grid on; xlim([0 720]); xticks(0:60:720)
legend(names, 'Location', 'eastoutside')
r.sequence = 'D1-D2, D2-D3, D3-D4, D4-D5, D5-D6, D6-D1 (60 deg each)';
fprintf('Vdc = %.4g V (= 1.654 Vm), Vrms = %.4g V, Idc = %.4g A, PIV = %.4g V, per diode Iavg = %.4g A, Irms = %.4g A\n', ...
    r.Vdc, r.Vrms, r.Idc, r.PIV, r.ID_avg, r.ID_rms);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
