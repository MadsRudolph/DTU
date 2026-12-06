function test_plotkit
%TEST_PLOTKIT  Check every pe_* function against the toolkit's verified numbers.
%   cd plotkit; test_plotkit      (headless: matlab -batch test_plotkit)
set(groot, 'defaultFigureVisible', 'off');
c = {};   % {label, got, want, tol}
r = pe_pulse(100, 10e-3, 20e-3);                c(end+1,:) = {'pulse halfsine rms', r.Irms, 50, 1e-6};
                                                c(end+1,:) = {'pulse halfsine avg', r.Iavg, 31.831, 1e-3};
r = pe_pulse(100, 10e-3, 20e-3, Shape="rect");  c(end+1,:) = {'pulse rect rms', r.Irms, 70.711, 1e-3};
r = pe_recovery(6e-6, 80e6, 0.5);               c(end+1,:) = {'recovery IRR', r.IRR, 320, 1e-9};
                                                c(end+1,:) = {'recovery QRR', r.QRR, 960e-6, 1e-12};
r = pe_rectifier(230, 10);                      c(end+1,:) = {'bridge Vdc', r.Vdc, 146.42, 0.01};
                                                c(end+1,:) = {'bridge Vrms', r.Vrms, 162.63, 0.01};
                                                c(end+1,:) = {'bridge TUF', r.TUF, 0.8106, 1e-4};
                                                c(end+1,:) = {'bridge RF', r.RF, 0.4834, 1e-4};
r = pe_rectifier(230, 10, Type="half");         c(end+1,:) = {'half TUF', r.TUF, 0.2865, 1e-4};
                                                c(end+1,:) = {'half PF', r.PF, 0.7071, 1e-4};
r = pe_rectifier_rle(sqrt(2)*230, 2.5, 6.5e-3, 10); c(end+1,:) = {'RLE I0 (2022 Q2)', r.I0, 62.53, 0.01};
r = pe_capfilter(sqrt(2)*220, 500, 151.4e-6);   c(end+1,:) = {'capfilter linear Vdc', r.Vdc_lin, 290.6, 0.1};
r = pe_capfilter(100, 20, 1e-3, PF=true);       c(end+1,:) = {'capfilter PF (ODE check 0.598)', r.PF, 0.596, 0.005};
r = pe_capfilter(100, 20, 100e-6, PF=true);     c(end+1,:) = {'capfilter PF small C (ODE 0.893)', r.PF, 0.893, 0.005};
r = pe_rectifier3(100, 10);                     c(end+1,:) = {'3ph Vdc/Vm', r.Vdc/100, 1.6540, 1e-4};
                                                c(end+1,:) = {'3ph Vrms/Vm', r.Vrms/100, 1.6554, 1e-4};
r = pe_chopper(220, 10, 15e-3, 20, 50e3, 0.8);  c(end+1,:) = {'chopper Ia', r.Ia, 15.6, 1e-9};
                                                c(end+1,:) = {'chopper Ri', r.Ri, 17.63, 0.01};
                                                c(end+1,:) = {'chopper continuous', double(r.continuous), 1, 0};
r = pe_inverter(230, 10, 50e-3, 200e-6);        c(end+1,:) = {'inverter Io1', r.Io1, 20.70, 0.01};
                                                c(end+1,:) = {'inverter THD %', 100*r.THD, 8.37, 0.01};
                                                c(end+1,:) = {'inverter P0', r.P0, 4316, 1};
                                                c(end+1,:) = {'inverter Is', r.Is, 18.77, 0.01};
                                                c(end+1,:) = {'inverter IQ rms', r.IQ_rms, 14.69, 0.01};
                                                c(end+1,:) = {'inverter IQ peak', r.IQ_peak, 29.27, 0.02};
r = pe_inverter(48, 5, 0, Inf);                 c(end+1,:) = {'2022 Q4c P0', r.P0, 460.8, 0.1};
r = pe_spwm(100, 15, 0.8);                      c(end+1,:) = {'spwm V1', r.V1, 80, 1};
r = pe_multilevel(100, 7);                      c(end+1,:) = {'7-level cells', r.cells, 3, 0};
r = pe_converter(sqrt(2)*220, 10, 45, Ia=10);   c(end+1,:) = {'converter VdcR', r.VdcR, 169.06, 0.01};
                                                c(end+1,:) = {'converter VrmsR', r.VrmsR, 209.77, 0.01};
                                                c(end+1,:) = {'converter VdcL', r.VdcL, 140.06, 0.01};
close all
ok = 0;
for i = 1:size(c, 1)
    pass = abs(c{i,2} - c{i,3}) <= c{i,4};
    ok = ok + pass;
    if ~pass, fprintf('FAIL %-22s got %.6g want %.6g\n', c{i,1}, c{i,2}, c{i,3}); end
end
fprintf('%d of %d plotkit checks passed\n', ok, size(c, 1));
end
