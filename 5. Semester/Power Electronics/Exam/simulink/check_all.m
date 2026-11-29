function check_all
%CHECK_ALL  Simulates every check model headless and compares the steady state
%   with the hand/toolkit answers. Prints a PASS/FAIL table, writes results.csv
%   and one waveform PNG per case into figures/.
%   Run headless:  matlab -batch check_all
%   Averages and rms values are taken over whole periods of a UNIFORM time grid
%   (the variable-step solver output is resampled first: a plain mean over the
%   solver steps is biased towards the switching edges, where the steps crowd).

here = fileparts(mfilename('fullpath'));
addpath(here);
set(groot, 'defaultFigureVisible', 'off');
figdir = fullfile(here, 'figures'); if ~isfolder(figdir), mkdir(figdir); end
common = {'Vf', 1e-3, 'Ron', 1e-4, 'Goff', 1e-8};   % diode knee 1 mV: the block needs Vf > 0
rows = {};   % case, quantity, simulated, reference, tol (relative)

% ---------------------------------------------------------------- 1. rectifier
p = struct('Vm', sqrt(2)*230, 'f', 50, 'R', 2.5, 'L', 6.5e-3, 'E', 10, 'iL0', 0);
o = run('pe_rect1_rle', p, common);
T = 1/p.f; [t, io, vo, is] = uniform(o, {'io', 'vo', 'is'}, 4*T, 4000);
I0 = interp1(t, io, t(1) + 2*T);                       % ωt = 0 of a late cycle (stop time is a whole number of periods)
rows = [rows; {'rect 2022 Q2', 'I0 at wt=0 (A)', I0, 62.53, 0.01}];
rows = [rows; {'rect 2022 Q2', 'Vdc (V)', mean(vo), 2*p.Vm/pi, 0.01}];
rows = [rows; {'rect 2022 Q2', 'Idc = (Vdc-E)/R (A)', mean(io), (2*p.Vm/pi - p.E)/p.R, 0.01}];
rows = [rows; {'rect 2022 Q2', 'Irms (A)', rms(io), NaN, 0}];
rows = [rows; {'rect 2022 Q2', 'PIV (V)', max(abs(vo)), p.Vm, 0.01}];
plotcase(figdir, 'rect1_rle_2022Q2', t, {vo, io, is}, {'v_o (V)', 'i_o (A)', 'i_s (A)'}, ...
    sprintf('Single-phase bridge, R = 2.5 \\Omega, L = 6.5 mH, E = 10 V, 230 V: i_o continuous, I_0 = %.2f A', I0));

% ---------------------------------------------------------------- 2. chopper
cases = {'chopper 2023 Q3b', struct('Vs', 220, 'R', 10, 'L', 15e-3, 'fsw', 50e3, 'k', 0.8, 'E', 20), [15.577 15.623 15.60];
         'chopper 2022 Q3',  struct('Vs', 230, 'R', 10, 'L', 10e-3, 'fsw', 10e3, 'k', 0.5, 'E', 0),  [11.213 11.787 11.50]};
for c = 1:2
    p = cases{c, 2}; ref = cases{c, 3};
    p.iL0 = 0; p.Tstop = 8*p.L/p.R;                    % start from zero current: 8 time constants
    o = run('pe_chopper_rle', p, common);
    T = 1/p.fsw; [t, io, is, vo] = uniform(o, {'io', 'is', 'vo'}, 5*T, 2000);
    rows = [rows; {cases{c,1}, 'I1 min (A)', min(io), ref(1), 0.005}; {cases{c,1}, 'I2 max (A)', max(io), ref(2), 0.005}; ...
        {cases{c,1}, 'Ia (A)', mean(io), ref(3), 0.005}; {cases{c,1}, 'ripple I2-I1 (A)', max(io) - min(io), ref(2) - ref(1), 0.05}; ...
        {cases{c,1}, 'Ri = Vs/Is (ohm)', p.Vs/mean(is), p.Vs/(p.k*ref(3)), 0.01}];
    plotcase(figdir, sprintf('chopper_rle_%d', c), t, {vo, io, is}, {'v_o (V)', 'i_o (A)', 'i_s (A)'}, ...
        sprintf('Step-down chopper, %s: I_1 = %.3f A, I_2 = %.3f A', cases{c,1}, min(io), max(io)));
end

% ---------------------------------------------------------------- 3. inverter
p = struct('Vs', 230, 'f', 50, 'R', 10, 'L', 50e-3, 'C', 200e-6);
o = run('pe_fullbridge_inverter', p, common);
T = 1/p.f; [t, io, is, vo] = uniform(o, {'io', 'is', 'vo'}, 5*T, 4000);
b1 = 2*mean(io .* sin(2*pi*p.f*t)); a1 = 2*mean(io .* cos(2*pi*p.f*t));
Io1 = hypot(a1, b1)/sqrt(2); Io = rms(io);
rows = [rows; {'inverter 2023 Q4c', 'Io1 rms (A)', Io1, 20.70, 0.01}; {'inverter 2023 Q4c', 'Io rms (A)', Io, 20.78, 0.01}; ...
    {'inverter 2023 Q4c', 'THD of io (%)', 100*sqrt(Io^2 - Io1^2)/Io1, 8.37, 0.03}; ...
    {'inverter 2023 Q4c', 'P0 (W)', mean(io.^2)*p.R, 4316, 0.01}; {'inverter 2023 Q4c', 'Is avg (A)', mean(is), 18.77, 0.01}; ...
    {'inverter 2023 Q4c', 'transistor rms Io/sqrt2 (A)', Io/sqrt(2), 14.69, 0.01}; {'inverter 2023 Q4c', 'io peak (A)', max(abs(io)), 29.3, 0.02}];
plotcase(figdir, 'fullbridge_inverter_2023Q4c', t, {vo, io, is}, {'v_o (V)', 'i_o (A)', 'i_s (A)'}, ...
    'Full bridge, 180° square wave, series RLC 10 \Omega / 50 mH / 200 \muF: i_o is almost the fundamental');

% ---------------------------------------------------------------- 4. controlled rectifier
Vs = 220; al = 45;
for c = 1:2
    if c == 1, p = struct('Vm', sqrt(2)*Vs, 'f', 50, 'alpha', al, 'R', 10, 'L', 1e-6, 'Tstop', 0.1);  name = 'ctrl1 R load a=45 (2023 Q3d)';
        refV = sqrt(2)*Vs/pi*(1 + cosd(al)); refR = sqrt(2)*Vs/sqrt(2)*sqrt((pi - al*pi/180 + sind(2*al)/2)/pi);
    else, p = struct('Vm', sqrt(2)*Vs, 'f', 50, 'alpha', al, 'R', 10, 'L', 0.5, 'Tstop', 1.5);  name = 'ctrl1 R+0.5 H a=45 (continuous)';
        refV = 2*sqrt(2)*Vs/pi*cosd(al); refR = Vs;
    end
    o = run('pe_ctrl1_full', p, common);
    T = 1/p.f; [t, io, vo, is] = uniform(o, {'io', 'vo', 'is'}, 4*T, 4000);
    rows = [rows; {name, 'Vdc (V)', mean(vo), refV, 0.01}; {name, 'Vrms (V)', rms(vo), refR, 0.01}];
    if c == 1, rows = [rows; {name, 'Idc (A)', mean(io), refV/p.R, 0.01}]; else, rows = [rows; {name, 'Ia (A)', mean(io), refV/p.R, 0.02}]; end
    plotcase(figdir, sprintf('ctrl1_full_%d', c), t, {vo, io, is}, {'v_o (V)', 'i_o (A)', 'i_s (A)'}, ...
        sprintf('Thyristor full converter, %s: V_{dc} = %.1f V', name, mean(vo)));
end

% ---------------------------------------------------------------- report
fprintf('\n%-32s %-28s %12s %12s %8s  %s\n', 'case', 'quantity', 'simulated', 'reference', 'diff %', 'verdict');
nfail = 0; fid = fopen(fullfile(here, 'results.csv'), 'w'); fprintf(fid, 'case,quantity,simulated,reference,diff_pct,verdict\n');
for r = 1:size(rows, 1)
    [cs, q, s, ref, tol] = rows{r, :};
    if isnan(ref), d = NaN; v = 'info'; else, d = 100*(s - ref)/ref; v = 'PASS'; if abs(d) > 100*tol, v = 'FAIL'; nfail = nfail + 1; end, end
    fprintf('%-32s %-28s %12.4f %12.4f %8.2f  %s\n', cs, q, s, ref, d, v);
    fprintf(fid, '"%s","%s",%.6g,%.6g,%.3f,%s\n', cs, q, s, ref, d, v);
end
fclose(fid);
fprintf('\n%d checks, %d failed\n', sum(~cellfun(@isnan, rows(:,4))), nfail);
end

% ===================================================================== helpers
function out = run(mdl, p, common)
load_system(mdl);
in = Simulink.SimulationInput(mdl);
for k = 1:2:numel(common), in = in.setVariable(common{k}, common{k+1}); end
for fn = fieldnames(p)', in = in.setVariable(fn{1}, p.(fn{1})); end
out = sim(in);
close_system(mdl, 0);
end

function [t, varargout] = uniform(out, names, span, npp)
% resample the last `span` seconds (a whole number of periods) on a uniform grid, npp points per 1/5 of span
ts = out.get(names{1});
tend = ts.Time(end); t = linspace(tend - span, tend, 5*npp + 1)'; t(end) = [];
for k = 1:numel(names)
    s = out.get(names{k}); [tt, iu] = unique(s.Time); d = squeeze(s.Data); d = d(iu);
    varargout{k} = interp1(tt, d, t); %#ok<AGROW>
end
end

function plotcase(figdir, file, t, ys, labels, ttl)
f = figure('Color', 'w', 'Position', [0 0 900 620], 'Visible', 'off');
tl = tiledlayout(f, numel(ys), 1, 'TileSpacing', 'compact');
for k = 1:numel(ys)
    ax = nexttile(tl); plot(ax, (t - t(1))*1e3, ys{k}, 'LineWidth', 1.2); grid(ax, 'on'); ylabel(ax, labels{k});
    ax.Color = 'w'; ax.XColor = 'k'; ax.YColor = 'k';
end
xlabel(ax, 't (ms, last periods)'); title(tl, ttl, 'Interpreter', 'tex', 'FontSize', 10, 'Color', 'k'); xlabel(tl, ''); ax.XLabel.Color = 'k';
exportgraphics(f, fullfile(figdir, [file '.png']), 'Resolution', 130, 'BackgroundColor', 'white');
close(f);
end
