function pdf = make_handin_pdf(mlx)
%MAKE_HANDIN_PDF  Run a live script from the top and export it as the hand-in PDF.
%
%   make_handin_pdf('Exam_62755.mlx')      % writes Exam_62755.pdf next to it
%   make_handin_pdf                        % newest .mlx in the current folder
%
% Same as Live Editor -> Export -> PDF, but it always re-runs every section
% first (so no stale output ends up in the PDF) and keeps going past an
% error, which then shows in red in the PDF instead of stopping the export.
% Works offline (tested 29-Nov-2026 with no network: 19 s for a short script).
% Afterwards: open the PDF and check that every "Answer" line is there.

if nargin < 1
    d = dir('*.mlx');
    if isempty(d), error('No .mlx file in %s', pwd); end
    [~, i] = max([d.datenum]);
    mlx = d(i).name;
end
[folder, name] = fileparts(mlx);
if isempty(folder), folder = pwd; end
pdf = fullfile(folder, [name '.pdf']);
export(fullfile(folder, [name '.mlx']), pdf, 'Run', true, 'CatchError', true);
fprintf('Wrote %s\n', pdf);
end
