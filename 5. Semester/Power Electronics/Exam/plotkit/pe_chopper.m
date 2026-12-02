function r = pe_chopper(Vs, R, L, E, f, k, opts)
%PE_CHOPPER  Step-down chopper into an R-L-E load (Rashid 5.3): vo, io, is.
%   r = pe_chopper(220, 10, 15e-3, 20, 50e3, 0.8)    f = switching frequency [Hz]
% Returns I1 (min), I2 (max), ripple dI, Ia, Io rms, Is, Ri = Vs/Is,
% and the continuous-mode check.
arguments
    Vs (1,1) double; R (1,1) double; L (1,1) double; E (1,1) double; f (1,1) double; k (1,1) double
    opts.Save (1,1) string = ""
end
T = 1/f; tau = L/R; z = T*R/L;
r.I1 = Vs/R*(exp(k*z) - 1)/(exp(z) - 1) - E/R;
r.I2 = Vs/R*(exp(-k*z) - 1)/(exp(-z) - 1) - E/R;
r.dI = r.I2 - r.I1;
r.dI_max = Vs/R*tanh(R/(4*f*L));
r.E_crit = Vs*(exp(k*z) - 1)/(exp(z) - 1);    % continuous if E < this (I1 >= 0)
r.continuous = r.I1 >= 0;
if ~r.continuous, warning('I1 < 0: discontinuous current, these formulas do not hold'); end
t = linspace(0, 3*T, 6001); tm = mod(t, T); on = tm < k*T;
io = on.*(r.I1*exp(-tm/tau) + (Vs - E)/R*(1 - exp(-tm/tau))) + ...
    ~on.*(r.I2*exp(-(tm - k*T)/tau) - E/R*(1 - exp(-(tm - k*T)/tau)));
is = on.*io;
r.Ia = (k*Vs - E)/R;
r.Io = sqrt(trapz(t, io.^2)/(3*T));
r.Is = trapz(t, is)/(3*T); r.Ri = Vs/r.Is;
fig = pk_fig(760, 560);
subplot(3,1,1); plot(t*1e6, on*Vs, 'Color', pk_col(1), 'LineWidth', 1.6); ylabel('v_o (V)'); grid on; ylim([-0.1 1.15]*Vs)
title(sprintf('Step-down chopper, k = %.3g, f = %g kHz', k, f/1e3))
subplot(3,1,2); plot(t*1e6, io, 'Color', pk_col(2), 'LineWidth', 1.6); hold on
yline(r.I1, ':', sprintf('I_1 = %.4g A', r.I1), 'LabelHorizontalAlignment', 'left'); yline(r.I2, ':', sprintf('I_2 = %.4g A', r.I2), 'LabelHorizontalAlignment', 'left')
pad = max(0.3*r.dI, 1e-3); ylim([r.I1 - pad, r.I2 + pad]); ylabel('i_o (A)'); grid on
subplot(3,1,3); plot(t*1e6, is, 'Color', pk_col(3), 'LineWidth', 1.4); ylabel('i_s (A)'); xlabel('t (\mus)'); grid on
fprintf('I1 = %.4g A, I2 = %.4g A, dI = %.4g A (max ripple at k = 0.5: %.4g A)\n', r.I1, r.I2, r.dI, r.dI_max);
fprintf('Ia = %.4g A, Io(rms) = %.4g A, Is = %.4g A, Ri = Vs/Is = %.4g Ohm\n', r.Ia, r.Io, r.Is, r.Ri);
fprintf('continuous: %d (needs E < %.4g V, i.e. I1 >= 0)\n', r.continuous, r.E_crit);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
