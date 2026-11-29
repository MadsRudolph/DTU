function build_all
%BUILD_ALL  Builds the four Simscape check models for the 62755 exam circuits.
%   pe_rect1_rle            single-phase diode bridge, R-L-E load       (exam 2022 Q2)
%   pe_chopper_rle          step-down chopper + freewheel diode, R-L-E  (2023 Q3b, 2022 Q3)
%   pe_fullbridge_inverter  full-bridge square-wave inverter, series RLC (2023 Q4c)
%   pe_ctrl1_full           single-phase thyristor full converter, R / R+L (2023 Q3d)
%   Every value is a workspace variable, so check_all.m sets them before sim().
%   Foundation-library parts only (fl_lib): Diode = Vf + Ron, Switch = R_closed /
%   G_open controlled by a physical signal (> 0.5 = closed). A thyristor is
%   modelled as a gated switch in series with a diode, so it turns off by itself
%   when its current tries to reverse (natural commutation).
%   Run headless:  matlab -batch build_all

here = fileparts(mfilename('fullpath'));
build_rect(here);
build_chopper(here);
build_inverter(here);
build_ctrl(here);
fprintf('built 4 models in %s\n', here);
end

% ===================================================================== models
function build_rect(here)
mdl = start(here, 'pe_rect1_rle');
src(mdl, 'vs', 'ac', [50 200]);
for k = 1:4, dio(mdl, sprintf('D%d', k), [250 + 120*mod(k-1,2), 100 + 200*(k>2)]); end
el(mdl, 'R', 'Resistor', [600 100], {'R', 'R'});
el(mdl, 'L', 'Inductor', [600 200], {'l', 'L', 'r', '0', 'i_L_specify', 'on', 'i_L', 'iL0', 'i_L_priority', 'High'});
src(mdl, 'E', 'dc', [600 300]);
sens(mdl, 'io', 'i', [500 100]);
sens(mdl, 'vo', 'v', [700 200]);
sens(mdl, 'is', 'i', [150 100]);
G = gnd(mdl, [50 400]);
P = @(b) get_param([mdl '/' b], 'PortHandles');
% bridge: a = after is, b = vs-. D1: a->P, D3: b->P, D4: N->a, D2: N->b
net(mdl, P('vs').LConn(1), P('is').LConn(1));
net(mdl, P('is').RConn(2), P('D1').LConn(1), P('D4').RConn(1));             % node a
net(mdl, P('vs').RConn(1), P('D3').LConn(1), P('D2').RConn(1), G);          % node b (reference)
net(mdl, P('D1').RConn(1), P('D3').RConn(1), P('io').LConn(1), P('vo').LConn(1));   % P
net(mdl, P('io').RConn(2), P('R').LConn(1));
net(mdl, P('R').RConn(1), P('L').LConn(1));
net(mdl, P('L').RConn(1), P('E').LConn(1));
net(mdl, P('E').RConn(1), P('D4').LConn(1), P('D2').LConn(1), P('vo').RConn(2));    % N
finish(mdl, here, {'io', 'vo', 'is'}, '20/f', '1/(f*4000)');
end

function build_chopper(here)
mdl = start(here, 'pe_chopper_rle');
src(mdl, 'Vs', 'dc', [50 200]);
sw(mdl, 'S', [250 100], 'gate', {'Period', '1/fsw', 'PulseWidth', 'k*100', 'PhaseDelay', '0'});
dio(mdl, 'Dm', [400 250]);
el(mdl, 'L', 'Inductor', [550 100], {'l', 'L', 'r', '0', 'i_L_specify', 'on', 'i_L', 'iL0', 'i_L_priority', 'High'});
el(mdl, 'R', 'Resistor', [650 200], {'R', 'R'});
src(mdl, 'E', 'dc', [650 300]);
sens(mdl, 'io', 'i', [470 100]);
sens(mdl, 'is', 'i', [150 100]);
sens(mdl, 'vo', 'v', [470 250]);
G = gnd(mdl, [50 400]);
P = @(b) get_param([mdl '/' b], 'PortHandles');
net(mdl, P('Vs').LConn(1), P('is').LConn(1));
net(mdl, P('is').RConn(2), P('S').LConn(1));
net(mdl, P('S').RConn(2), P('Dm').RConn(1), P('io').LConn(1), P('vo').LConn(1));   % node x
net(mdl, P('io').RConn(2), P('L').LConn(1));
net(mdl, P('L').RConn(1), P('R').LConn(1));
net(mdl, P('R').RConn(1), P('E').LConn(1));
net(mdl, P('E').RConn(1), P('Dm').LConn(1), P('Vs').RConn(1), P('vo').RConn(2), G);
finish(mdl, here, {'io', 'is', 'vo'}, 'Tstop', '1/(fsw*200)');
end

function build_inverter(here)
mdl = start(here, 'pe_fullbridge_inverter');
src(mdl, 'Vs', 'dc', [50 250]);
half = {'Period', '1/f', 'PulseWidth', '50'};
sw(mdl, 'Q1', [250 100], 'g1', [half, {'PhaseDelay', '0'}]);
sw(mdl, 'Q4', [250 350], 'g4', [half, {'PhaseDelay', '1/(2*f)'}]);
sw(mdl, 'Q3', [650 100], 'g3', [half, {'PhaseDelay', '1/(2*f)'}]);
sw(mdl, 'Q2', [650 350], 'g2', [half, {'PhaseDelay', '0'}]);
el(mdl, 'R', 'Resistor', [380 230], {'R', 'R'});
el(mdl, 'L', 'Inductor', [460 230], {'l', 'L', 'r', '0'});
el(mdl, 'C', 'Capacitor', [540 230], {'c', 'C'});
sens(mdl, 'io', 'i', [320 230]);
sens(mdl, 'is', 'i', [150 100]);
sens(mdl, 'vo', 'v', [450 320]);
G = gnd(mdl, [50 450]);
P = @(b) get_param([mdl '/' b], 'PortHandles');
net(mdl, P('Vs').LConn(1), P('is').LConn(1));
net(mdl, P('is').RConn(2), P('Q1').LConn(1), P('Q3').LConn(1));                 % dc+
net(mdl, P('Q1').RConn(2), P('Q4').LConn(1), P('io').LConn(1), P('vo').LConn(1)); % a
net(mdl, P('io').RConn(2), P('R').LConn(1));
net(mdl, P('R').RConn(1), P('L').LConn(1));
net(mdl, P('L').RConn(1), P('C').LConn(1));
net(mdl, P('C').RConn(1), P('Q3').RConn(2), P('Q2').LConn(1), P('vo').RConn(2)); % b
net(mdl, P('Q4').RConn(2), P('Q2').RConn(2), P('Vs').RConn(1), G);               % dc-
finish(mdl, here, {'io', 'is', 'vo'}, '20/f', '1/(f*4000)');
end

function build_ctrl(here)
mdl = start(here, 'pe_ctrl1_full');
src(mdl, 'vs', 'ac', [50 250]);
win = {'Period', '1/f', 'PulseWidth', '50'};
d1 = {'PhaseDelay', 'alpha/(360*f)'}; d2 = {'PhaseDelay', '(alpha + 180)/(360*f)'};
thy(mdl, 'T1', [250 100], [win d1]);  thy(mdl, 'T2', [550 350], [win d1]);
thy(mdl, 'T3', [550 100], [win d2]);  thy(mdl, 'T4', [250 350], [win d2]);
el(mdl, 'R', 'Resistor', [800 150], {'R', 'R'});
el(mdl, 'L', 'Inductor', [800 250], {'l', 'L', 'r', '0'});
sens(mdl, 'io', 'i', [700 100]);
sens(mdl, 'vo', 'v', [900 200]);
sens(mdl, 'is', 'i', [150 100]);
G = gnd(mdl, [50 450]);
P = @(b) get_param([mdl '/' b], 'PortHandles');
% each thyristor is a subsystem-free pair: switch <name>s then diode <name>d (anode side = switch)
A = @(t) P([t 's']).LConn(1); K = @(t) P([t 'd']).RConn(1);
for t = {'T1', 'T2', 'T3', 'T4'}, net(mdl, P([t{1} 's']).RConn(2), P([t{1} 'd']).LConn(1)); end
net(mdl, P('vs').LConn(1), P('is').LConn(1));
net(mdl, P('is').RConn(2), A('T1'), K('T4'));                         % node a
net(mdl, P('vs').RConn(1), A('T3'), K('T2'), G);                      % node b
net(mdl, K('T1'), K('T3'), P('io').LConn(1), P('vo').LConn(1));       % P
net(mdl, P('io').RConn(2), P('R').LConn(1));
net(mdl, P('R').RConn(1), P('L').LConn(1));
net(mdl, P('L').RConn(1), A('T4'), A('T2'), P('vo').RConn(2));        % N
finish(mdl, here, {'io', 'vo', 'is'}, 'Tstop', '1/(f*4000)');
end

% ===================================================================== helpers
function mdl = start(here, mdl)
if bdIsLoaded(mdl), close_system(mdl, 0); end
slx = fullfile(here, [mdl '.slx']);
if isfile(slx), delete(slx); end
new_system(mdl);
end

function el(mdl, name, kind, xy, prm)
add_block(['fl_lib/Electrical/Electrical Elements/' kind], [mdl '/' name], 'Position', [xy xy + [40 30]], prm{:});
end

function src(mdl, name, kind, xy)
if strcmp(kind, 'ac')
    add_block('fl_lib/Electrical/Electrical Sources/AC Voltage Source', [mdl '/' name], 'Position', [xy xy + [40 40]], ...
        'amp', 'Vm', 'frequency', 'f', 'frequency_unit', 'Hz', 'shift', '0');
else
    add_block('fl_lib/Electrical/Electrical Sources/DC Voltage Source', [mdl '/' name], 'Position', [xy xy + [40 40]], 'v0', name);
end
end

function dio(mdl, name, xy)
el(mdl, name, 'Diode', xy, {'Vf', 'Vf', 'Ron', 'Ron', 'Goff', 'Goff'});
end

function sw(mdl, name, xy, gname, pulse)
el(mdl, name, 'Switch', xy, {'R_closed', 'Ron', 'G_open', 'Goff', 'Threshold', '0.5'});
gate(mdl, [name '_' gname], xy + [0 -70], pulse, get_param([mdl '/' name], 'PortHandles'));
end

function thy(mdl, name, xy, pulse)
el(mdl, [name 's'], 'Switch', xy, {'R_closed', 'Ron', 'G_open', 'Goff', 'Threshold', '0.5'});
dio(mdl, [name 'd'], xy + [0 60]);
gate(mdl, [name '_gate'], xy + [-60 -70], pulse, get_param([mdl '/' name 's'], 'PortHandles'));
end

function gate(mdl, name, xy, pulse, ph)
add_block('simulink/Sources/Pulse Generator', [mdl '/' name], 'Position', [xy xy + [30 30]], ...
    'PulseType', 'Time based', 'Amplitude', '1', pulse{:});
add_block('nesl_utility/Simulink-PS Converter', [mdl '/' name '_ps'], 'Position', [xy + [50 0] xy + [70 20]]);
p1 = get_param([mdl '/' name], 'PortHandles'); p2 = get_param([mdl '/' name '_ps'], 'PortHandles');
add_line(mdl, p1.Outport(1), p2.Inport(1), 'autorouting', 'smart');
add_line(mdl, p2.RConn(1), ph.RConn(1), 'autorouting', 'smart');   % Switch: RConn(1) = control, LConn(1)/RConn(2) = terminals
end

function sens(mdl, name, kind, xy)
if kind == 'i', b = 'Current Sensor'; u = 'A'; else, b = 'Voltage Sensor'; u = 'V'; end
add_block(['fl_lib/Electrical/Electrical Sensors/' b], [mdl '/' name], 'Position', [xy xy + [40 40]]);
add_block('nesl_utility/PS-Simulink Converter', [mdl '/' name '_ps'], 'Position', [xy + [0 80] xy + [30 100]], 'Unit', u);
add_block('simulink/Sinks/To Workspace', [mdl '/' name '_ws'], 'Position', [xy + [60 80] xy + [120 100]], ...
    'VariableName', name, 'SaveFormat', 'Timeseries');
p = get_param([mdl '/' name], 'PortHandles'); q = get_param([mdl '/' name '_ps'], 'PortHandles'); r = get_param([mdl '/' name '_ws'], 'PortHandles');
add_line(mdl, p.RConn(1), q.LConn(1), 'autorouting', 'smart');
add_line(mdl, q.Outport(1), r.Inport(1), 'autorouting', 'smart');
end

function h = gnd(mdl, xy)
add_block('fl_lib/Electrical/Electrical Elements/Electrical Reference', [mdl '/Ground'], 'Position', [xy xy + [30 30]]);
add_block('nesl_utility/Solver Configuration', [mdl '/Solver'], 'Position', [xy + [-80 0] xy + [-30 30]]);
pg = get_param([mdl '/Ground'], 'PortHandles'); ps = get_param([mdl '/Solver'], 'PortHandles');
add_line(mdl, ps.RConn(1), pg.LConn(1), 'autorouting', 'smart');
h = pg.LConn(1);
end

function net(mdl, varargin)
for k = 2:numel(varargin), add_line(mdl, varargin{k-1}, varargin{k}, 'autorouting', 'smart'); end
end

function finish(mdl, here, ~, stop, maxstep)
set_param(mdl, 'StopTime', stop, 'Solver', 'ode23t', 'MaxStep', maxstep, ...
    'RelTol', '1e-5', 'AbsTol', '1e-7', 'ReturnWorkspaceOutputs', 'on');
save_system(mdl, fullfile(here, [mdl '.slx']));
close_system(mdl, 0);
end
