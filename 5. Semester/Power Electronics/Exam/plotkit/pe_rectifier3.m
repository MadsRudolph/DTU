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
fig = pk_fig(800, 820);
ph = [0 0.447 0.741; 0.85 0.325 0.098; 0.466 0.674 0.188];   % a blue, b orange, c green
% 1) phase voltages: the top diode follows the highest, the bottom diode the lowest
subplot(4,1,1); hold on
for p = 1:3, plot(x, v(p,:), 'Color', ph(p,:), 'LineWidth', 1); end
plot(x, vmax, 'k', 'LineWidth', 1.8); plot(x, vmin, 'k--', 'LineWidth', 1.8)
ylabel('v (V)'); grid on; xlim([0 720]); xticks(0:60:720); ylim(1.15*Vm*[-1 1])
title(sprintf('Three-phase bridge, V_m = %g V (peak phase), R = %g \\Omega', Vm, R))
legend('v_a','v_b','v_c','highest (top rail)','lowest (bottom rail)','Location','eastoutside')
% 2) output = top rail - bottom rail = the largest line voltage
subplot(4,1,2); hold on
VL = sqrt(3)*Vm; ang = [30 90 150 210 270 330];   % v_ab, v_ac, v_bc, v_ba, v_ca, v_cb
for k = 1:6, plot(x, VL*sind(x - ang(k) + 60), ':', 'Color', pk_col(4)); end
hv = plot(x, vo, 'Color', pk_col(1), 'LineWidth', 2);
hd = yline(r.Vdc, '--k', 'LineWidth', 1);
ylabel('v_o (V)'); grid on; xlim([0 720]); xticks(0:60:720); ylim([0 1.25*VL])
legend([hv hd], {'v_o = v_{top} - v_{bottom}', sprintf('V_{dc} = %.4g V', r.Vdc)}, 'Location', 'eastoutside')
title('Output: the largest line voltage (dotted), six caps per cycle; conducting pair above each cap')
% conducting pair in each 60 deg slot (Rashid numbering: top D1 D3 D5 = a b c, bottom D4 D6 D2 = a b c)
tn = {'D1','D3','D5'}; bn = {'D4','D6','D2'};
for xm = 60:60:660 [~, tp] = max(v(:, round(xm*20) + 1)); [~, bt] = min(v(:, round(xm*20) + 1));
    text(xm, 1.13*VL, [tn{tp} '-' bn{bt}], 'HorizontalAlignment', 'center', 'FontSize', 8)
end
% 3) top diodes  4) bottom diodes: each conducts 120 deg and carries io
subplot(4,1,3); hold on
for p = 1:3, plot(x, (top == p).*io, 'LineWidth', 1.4, 'Color', ph(p,:)); end
ylabel('i (A)'); grid on; xlim([0 720]); xticks(0:60:720); ylim([0 1.15*max(io)])
legend('D1 (a)','D3 (b)','D5 (c)', 'Location', 'eastoutside'); title('Top diodes: the one on the highest phase conducts, 120\circ each')
subplot(4,1,4); hold on
for p = 1:3, plot(x, (bot == p).*io, 'LineWidth', 1.4, 'Color', ph(p,:)); end
ylabel('i (A)'); xlabel('\omegat (deg)'); grid on; xlim([0 720]); xticks(0:60:720); ylim([0 1.15*max(io)])
legend('D4 (a)','D6 (b)','D2 (c)', 'Location', 'eastoutside'); title('Bottom diodes: the one on the lowest phase conducts, 120\circ each')
ax = findobj(fig, 'Type', 'axes');
for h = ax', h.Position([1 3]) = [0.08 0.66]; end   % same width, room for the legends
r.sequence = 'D1-D2, D2-D3, D3-D4, D4-D5, D5-D6, D6-D1 (60 deg each)';
fprintf('Vdc = %.4g V (= 1.654 Vm), Vrms = %.4g V, Idc = %.4g A, PIV = %.4g V, per diode Iavg = %.4g A, Irms = %.4g A\n', ...
    r.Vdc, r.Vrms, r.Idc, r.PIV, r.ID_avg, r.ID_rms);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
