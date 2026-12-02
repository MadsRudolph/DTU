function r = pe_inverter(Vs, R, L, C, opts)
%PE_INVERTER  Square-wave inverter into an R-L-C load (Fourier sum): vo, io, fundamental.
%   r = pe_inverter(230, 10, 50e-3, 200e-6)                 full bridge, vo = +-Vs
%   r = pe_inverter(48, 2.4, 0, Inf, Bridge="half")          half bridge, vo = +-Vs/2, R load
% Returns the first harmonics table [n Vn_pk Zn theta_deg In_pk], Io1 (rms),
% Io (rms), THD of io, P0, P01, Is (avg dc supply), IQ_rms, IQ_peak (true waveform peak).
arguments
    Vs (1,1) double; R (1,1) double; L (1,1) double; C (1,1) double
    opts.Bridge (1,1) string = "full"
    opts.f (1,1) double = 50
    opts.Save (1,1) string = ""
end
nb = 1 + (opts.Bridge == "full"); Vsq = nb*Vs/2; w = 2*pi*opts.f;
n = (1:2:1999).';
Xn = n*w*L - 1./(n*w*C);
Zn = sqrt(R^2 + Xn.^2); th = atan2(Xn, R);
Vn = 4*Vsq./(n*pi); In = Vn./Zn;
r.table_n_Vpk_Z_thdeg_Ipk = [n(1:5) Vn(1:5) Zn(1:5) rad2deg(th(1:5)) In(1:5)];
r.Io1 = In(1)/sqrt(2); r.Io = sqrt(sum(In.^2)/2);
r.THD = sqrt(sum(In(2:end).^2))/In(1);
r.P0 = r.Io^2*R; r.P01 = r.Io1^2*R;
r.Is = r.P0/Vs;
t = linspace(0, 2/opts.f, 8001); m = 1:200;
io = sum(In(m).*sin(n(m)*w*t - th(m)), 1);
r.IQ_rms = r.Io/sqrt(2); r.IQ_peak = max(abs(io));
fig = pk_fig(760, 460);
subplot(2,1,1); plot(t*1e3, Vsq*sign(sin(w*t)), 'Color', pk_col(1), 'LineWidth', 1.6); hold on
plot(t*1e3, Vn(1)*sin(w*t), '--', 'Color', pk_col(4)); ylabel('v_o (V)'); grid on
legend('v_o', 'v_{o1}', 'Location', 'eastoutside'); title(sprintf('Square-wave %s-bridge inverter, f = %g Hz', opts.Bridge, opts.f))
subplot(2,1,2); plot(t*1e3, io, 'Color', pk_col(2), 'LineWidth', 1.6); hold on
plot(t*1e3, In(1)*sin(w*t - th(1)), '--', 'Color', pk_col(4)); ylabel('i_o (A)'); xlabel('t (ms)'); grid on
legend('i_o', 'i_{o1}', 'Location', 'eastoutside')
disp('   n     Vn_pk     Zn     theta_deg   In_pk'); disp(r.table_n_Vpk_Z_thdeg_Ipk)
fprintf('Io1 = %.4g A, Io = %.4g A, THD_i = %.4g %%, P0 = %.4g W, P01 = %.4g W, Is = %.4g A\n', ...
    r.Io1, r.Io, 100*r.THD, r.P0, r.P01, r.Is);
fprintf('per transistor: I_rms = %.4g A, I_peak = %.4g A (true peak of the plotted io)\n', r.IQ_rms, r.IQ_peak);
pk_save(fig, opts.Save);
if nargout == 0, clear r, end
end
