function mlx = make_exam_mlx(pdf, name)
%MAKE_EXAM_MLX  Exam paper PDF -> live script with every question in it. No terminal needed.
%
%   make_exam_mlx                  file picker for the PDF, asks for a name (default Exam_2026)
%   make_exam_mlx(pdf)             that PDF, name Exam_2026
%   make_exam_mlx(pdf, 'Exam_X')   that PDF and name
%
% Writes <name>.m, <name>.mlx and <name>_figures/ in Exam/practice/ and opens the .mlx.
% It runs Exam/tools/exam2mlx.py for the text and figures, builds the live script in
% THIS MATLAB (no second MATLAB is started), then puts the figures in.
% If anything fails: use Exam/practice/Exam_2026_blank.mlx and type the questions in.

exam = fileparts(fileparts(mfilename('fullpath')));       % .../Exam
practice = fullfile(exam, 'practice');
tool = fullfile(exam, 'tools', 'exam2mlx.py');

if nargin < 1 || isempty(pdf)
    start = fullfile(getenv('HOME'), 'Downloads');
    if ~isfolder(start), start = getenv('HOME'); end
    [f, d] = uigetfile({'*.pdf', 'Exam paper (*.pdf)'}, 'Pick the exam paper PDF', [start filesep]);
    if isequal(f, 0), disp('make_exam_mlx: cancelled.'); mlx = ''; return; end
    pdf = fullfile(d, f);
end
if nargin < 2 || isempty(name)
    name = 'Exam_2026';
    if nargin < 1
        a = inputdlg('Name of the live script (no extension):', 'make_exam_mlx', [1 45], {name});
        if ~isempty(a) && ~isempty(strtrim(a{1})), name = strtrim(a{1}); end
    end
end
name = regexprep(name, '\.mlx$|\.m$', '');
% never clash with an existing file: Exam_2026 -> Exam_2026_2 -> ...
base = name; k = 1;
while isfile(fullfile(practice, [name '.m'])) || isfile(fullfile(practice, [name '.mlx']))
    k = k + 1; name = sprintf('%s_%d', base, k);
end
if ~strcmp(name, base), fprintf('make_exam_mlx: %s exists, using %s\n', base, name); end

wb = waitbar(0.1, 'Reading the exam PDF (text, figures)...', 'Name', 'make_exam_mlx');
cleanupWb = onCleanup(@() deleteIfValid(wb));
% MATLAB's own LD_LIBRARY_PATH can break the system's python/poppler: run without it
cmd = sprintf('env -u LD_LIBRARY_PATH python3 %s %s -o %s --outdir %s --no-mlx 2>&1', ...
    q(tool), q(pdf), q(name), q(practice));
[st, out] = system(cmd);
disp(out);
if st ~= 0
    deleteIfValid(wb);
    errordlg(sprintf(['exam2mlx could not read the paper:\n\n%s\n\n' ...
        'Fallback: open Exam_2026_blank.mlx and type the questions in.'], strtrim(out)), 'make_exam_mlx');
    mlx = ''; return
end

waitbar(0.55, wb, 'Building the live script...');
m = fullfile(practice, [name '.m']);
mlx = fullfile(practice, [name '.mlx']);
matlab.internal.liveeditor.openAndSave(m, mlx);

waitbar(0.85, wb, 'Putting the figures in...');
[st, out2] = system(sprintf('env -u LD_LIBRARY_PATH python3 %s --insert-figures %s 2>&1', q(tool), q(mlx)));
disp(out2);
if st ~= 0
    warndlg(sprintf('The live script is there, but the figures could not be put in:\n%s\nThey are in %s_figures/.', strtrim(out2), name), 'make_exam_mlx');
end

waitbar(1, wb, 'Done'); deleteIfValid(wb);
cd(practice);
open(mlx);
fprintf(['make_exam_mlx: %s is open. Check every hint against the paper.\n' ...
    'Hand-in later: Ctrl+S, tidy_mlx(''%s.mlx''), Run All, Export to PDF.\n'], [name '.mlx'], name);
if nargout == 0, clear mlx, end
end

function s = q(p)
% single-quote a path for the shell
s = ['''' strrep(p, '''', '''\''''') ''''];
end

function deleteIfValid(h)
if ~isempty(h) && isvalid(h), delete(h); end
end
