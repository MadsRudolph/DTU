% Draws one example figure per plotkit function into tools/previews/<name>.png (headless).
% Then: python3 tools/make_previews.py   (shrinks them and writes src/previews.js), node build.js
here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', '..', 'plotkit'));
set(groot, 'defaultFigureVisible', 'off');
out = fullfile(here, 'previews'); if ~exist(out, 'dir'), mkdir(out); end
old = cd(here);   % ak_save writes plots/<name>.png under the current folder
calls = {
  'ac_standing',         @() ac_standing(0.4+0.4j, 0.9, 630, d=0.6, Save="ac_standing")
  'ac_twosource',        @() ac_twosource(80, 77, 0.5, f=500, Save="ac_twosource")
  'ac_floor',            @() ac_floor(0.5, f=200, d=0.2, Save="ac_floor")
  'ac_transmissibility', @() ac_transmissibility(10, zeta=0.05, f=50, Save="ac_transmissibility")
  'ac_masslaw',          @() ac_masslaw(20, fc=1200, eta=0.01, f=500, Save="ac_masslaw")
  'ac_directivity',      @() ac_directivity(5, Save="ac_directivity")
};
for i = 1:size(calls, 1)
    evalc('calls{i,2}();'); close all
    movefile(fullfile(here, 'plots', calls{i,1} + ".png"), fullfile(out, calls{i,1} + ".png"));
end
rmdir(fullfile(here, 'plots'));
cd(old);
