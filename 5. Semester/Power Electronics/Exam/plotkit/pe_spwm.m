function r = pe_spwm(Vs, mf, ma, opts)
%PE_SPWM  Bipolar sinusoidal PWM on a full bridge: carrier, reference, gate, vo.
%   r = pe_spwm(100, 15, 0.8)     Vs dc, mf = fc/f, ma = Ar/Ac
% Returns the fundamental peak V1 (about ma*Vs for ma <= 1).
arguments
    Vs (1,1) double; mf (1,1) double; ma (1,1) double
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
end
f = opts.f; t = linspace(0, 1/f, 20001);
car = 2/pi*asin(sin(2*pi*mf*f*t - pi/2)); ref = ma*sin(2*pi*f*t);
g = ref > car; vo = Vs*(2*g - 1);
r.V1 = 2*f*trapz(t, vo.*sin(2*pi*f*t));
fig = pk_fig(760, 520);
subplot(3,1,1); plot(t*1e3, car, 'Color', pk_col(4)); hold on; plot(t*1e3, ref, 'Color', pk_col(1), 'LineWidth', 1.6)
ylabel('signal'); grid on; legend('carrier', 'reference', 'Location', 'eastoutside')
title(sprintf('Bipolar SPWM, m_f = %g, m_a = %.3g', mf, ma))
subplot(3,1,2); plot(t*1e3, g, 'Color', pk_col(2), 'LineWidth', 1.2); ylim([-0.2 1.2]); ylabel('S_1, S_2'); grid on
subplot(3,1,3); plot(t*1e3, vo, 'Color', pk_col(3)); hold on; plot(t*1e3, r.V1*sin(2*pi*f*t), '--', 'Color', pk_col(1), 'LineWidth', 1.4)
ylabel('v_o (V)'); xlabel('t (ms)'); grid on; legend('v_o', 'v_{o1}', 'Location', 'eastoutside')
fprintf('fundamental peak V1 = %.4g V (ma*Vs = %.4g V)\n', r.V1, ma*Vs);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
