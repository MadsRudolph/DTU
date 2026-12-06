function test_plotkit
%TEST_PLOTKIT  Check every ac_* function against worked numbers (headless: matlab -batch test_plotkit).
set(groot, 'defaultFigureVisible', 'off');
c = {};   % {label, got, want, tol}
r = ac_standing(0.9, 0.01, 400, d=0.6);          c(end+1,:) = {'2024 P1.1 |p1|', r.pd, 0.89, 0.005};
r = ac_standing(0.4+0.4j, 0.9, 630, d=0.6);      c(end+1,:) = {'2024 P1.1 |p2|', r.pd, 0.86, 0.005};
                                                 c(end+1,:) = {'alpha = 1 - R^2', r.alpha, 0.19, 1e-12};
                                                 c(end+1,:) = {'s = (1+R)/(1-R)', r.s, 19, 1e-9};
r = ac_standing(1, 1, 343);                      c(end+1,:) = {'hard wall dmin = lambda/4', r.dmin, 0.25, 1e-12};
r = ac_twosource(80, 80, 0.5, f=343);            c(end+1,:) = {'first cancellation c/(2dr)', r.f_cancel, 343, 1e-9};
                                                 c(end+1,:) = {'in phase +6 dB', r.Lmax, 86.0206, 1e-3};
                                                 c(end+1,:) = {'incoherent +3 dB', r.Lincoh, 83.0103, 1e-3};
r = ac_twosource(80, 74, 1, f=171.5);            c(end+1,:) = {'unequal antiphase', r.Lf, 80 + 20*log10(1 - 10^(-6/20)), 1e-6};
r = ac_floor(0.5, f=200, d=0.2);                 k = 2*pi*200/343;
                                                 c(end+1,:) = {'floor 1+sin2kh/2kh', r.Wh, 10*log10(1 + sin(2*k*0.5)/(2*k*0.5)), 1e-9};
                                                 c(end+1,:) = {'dipole 2(1-sinkd/kd)', r.Wd, 10*log10(2*(1 - sin(k*0.2)/(k*0.2))), 1e-9};
r = ac_floor(NaN, f=200, d=0.2);                 c(end+1,:) = {'dipole alone', r.Wd, 10*log10(2*(1 - sin(k*0.2)/(k*0.2))), 1e-9};
r = ac_transmissibility(10, f=50);               c(end+1,:) = {'undamped T at r = 5', r.T, 1/24, 1e-12};
r = ac_transmissibility(10, zeta=0.05, f=10);    c(end+1,:) = {'Tres zeta 0.05', r.T, sqrt(1 + 0.01)/0.1, 1e-9};
r = ac_masslaw(20, f=500);                       c(end+1,:) = {'mass law R0', r.R0, 20*log10(2*pi*500*20/(2*1.2*343)), 1e-9};
                                                 c(end+1,:) = {'field R0 - 5', r.Rf, r.R0 - 5, 1e-12};
r = ac_masslaw(20, fc=400, eta=0.01, f=1000);    c(end+1,:) = {'above fc', r.Rc, r.R0 + 10*log10(2*0.01*1000/(pi*400)), 1e-9};
r = ac_directivity(5);                           c(end+1,:) = {'-3 dB angle ka = 5', r.th3, asind(1.6163/5), 1e-9};
                                                 c(end+1,:) = {'first null ka = 5', r.th1, asind(3.8317/5), 1e-9};
                                                 c(end+1,:) = {'J1 zero is 3.8317', fzero(@(x) besselj(1, x), 3.8), 3.8317, 1e-4};
                                                 c(end+1,:) = {'half power 2J1(x)/x', fzero(@(x) 2*besselj(1, x)/x - 1/sqrt(2), 1.6), 1.6163, 1e-4};
close all
ok = 0;
for i = 1:size(c, 1)
    pass = abs(c{i,2} - c{i,3}) <= c{i,4};
    ok = ok + pass;
    if ~pass, fprintf('FAIL %-28s got %.6g want %.6g\n', c{i,1}, c{i,2}, c{i,3}); end
end
fprintf('%d of %d plotkit checks passed\n', ok, size(c, 1));
end
