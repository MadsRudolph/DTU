% Draws one example figure per plotkit function into tools/previews/<name>.png (headless).
% Then: python3 tools/make_previews.py   (shrinks them and writes src/previews.js), node build.js
here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', '..', 'plotkit'));
set(groot, 'defaultFigureVisible', 'off');
out = fullfile(here, 'previews'); if ~exist(out, 'dir'), mkdir(out); end
old = cd(here);   % pk_save writes plots/<name>.png under the current folder
calls = {
  'pe_pulse',         @() pe_pulse(100, 10e-3, 20e-3, Save="pe_pulse")
  'pe_pulse_rect',    @() pe_pulse(100, 10e-3, 20e-3, Shape="rect", Save="pe_pulse_rect")
  'pe_rectifier_half', @() pe_rectifier(230, 10, Type="half", Save="pe_rectifier_half")
  'pe_recovery',      @() pe_recovery(6e-6, 80e6, 0.5, Save="pe_recovery")
  'pe_rectifier',     @() pe_rectifier(230, 10, Save="pe_rectifier")
  'pe_rectifier_rle', @() pe_rectifier_rle(sqrt(2)*230, 2.5, 6.5e-3, 10, Save="pe_rectifier_rle")
  'pe_capfilter',     @() pe_capfilter(sqrt(2)*220, 500, 150e-6, Save="pe_capfilter")
  'pe_rectifier3',    @() pe_rectifier3(230, 10, Save="pe_rectifier3")
  'pe_chopper',       @() pe_chopper(220, 10, 15e-3, 20, 1e3, 0.6, Save="pe_chopper")
  'pe_converter',     @() pe_converter(sqrt(2)*220, 10, 45, Save="pe_converter")
  'pe_inverter',      @() pe_inverter(230, 10, 50e-3, 200e-6, Save="pe_inverter")
  'pe_spwm',          @() pe_spwm(100, 15, 0.8, Save="pe_spwm")
  'pe_multilevel',    @() pe_multilevel(100, 7, Save="pe_multilevel")
};
for i = 1:size(calls, 1)
    evalc('calls{i,2}();'); close all
    movefile(fullfile(here, 'plots', calls{i,1} + ".png"), fullfile(out, calls{i,1} + ".png"));
end
rmdir(fullfile(here, 'plots'));
cd(old);
