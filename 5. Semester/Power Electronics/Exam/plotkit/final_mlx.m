function final_mlx(mlx)
%FINAL_MLX  Make the exam live script ready to hand in: remove every generated hint, then tidy_mlx.
%
%   final_mlx('Exam_2026.mlx')
%
% Removes what make_exam_mlx / exam2mlx and the blank template put in to help you,
% so it cannot end up in the PDF:
%   - the workflow/instructions text at the top ("exam2mlx: generated from", "Rules:",
%     "The workflow…", "Two ways to start", "Per calculation:", "Hand-in:" …)
%   - "Formula sheet page: …", "Explain bank: …", "Givens to type: …", "Givens from earlier …",
%     "Not in the text: …", "Hint: …" lines
%   - the topic after the question number in headings ("Question 2a - single-phase
%     rectifier, R load" -> "Question 2a")
%   - "% Paste here:" and "% Plot (uncomment …)" comments and still-commented "% pe_…(…)" calls in code
%   - blank-template sections you never filled in ("(question text)")
% Then it runs tidy_mlx (formatting) and lists anything left that still looks like a hint.
% A backup old/<name>_before_final.mlx is written first. Afterwards: Run All, Export to PDF.

arguments
    mlx (1,:) char
end
[folder, name, ext] = fileparts(mlx);
if isempty(folder), folder = pwd; end
if isempty(ext), ext = '.mlx'; end
file = fullfile(folder, [name ext]);
if ~isfile(file), error('final_mlx:notFound', 'No such file: %s', file); end

try
    doc = matlab.desktop.editor.findOpenDocument(file);
    if ~isempty(doc)
        if doc.Modified
            error('final_mlx:unsaved', 'Save %s first (Ctrl+S), then run final_mlx again.', [name ext]);
        end
        doc.close;
    end
catch err
    if strcmp(err.identifier, 'final_mlx:unsaved'), rethrow(err); end
end

if ~exist(fullfile(folder, 'old'), 'dir'), mkdir(fullfile(folder, 'old')); end
copyfile(file, fullfile(folder, 'old', [name '_before_final' ext]));
tmp = tempname; mkdir(tmp); cleanup = onCleanup(@() rmdir(tmp, 's'));
unzip(file, tmp);
docFile = fullfile(tmp, 'matlab', 'document.xml');
xml = fileread(docFile, 'Encoding', 'UTF-8');

hintStarts = ["exam2mlx:", "The figures are copied", "Rules:", "The workflow for every calculation", ...
    "Explain questions:", "Explain bank:", "Formula sheet page:", "Givens to type:", "Givens from earlier", ...
    "Not in the text:", "Hint:", "Two ways to start", "Use this live script", "Or generate one from the exam PDF", ...
    "Per calculation:", "Per explain question:", "Unclear or missing values:", "Hand-in:", "When done:"];

[paras, gaps] = regexp(xml, '<w:p>.*?</w:p>', 'match', 'split');
keep = true(size(paras));
nHint = 0; nHead = 0; nCode = 0; nSect = 0;
txt = cellfun(@plainText, paras, 'UniformOutput', false);
isHead = cellfun(@(p) contains(p, '<w:pStyle w:val="heading"/>'), paras);

% blank-template sections: a section is removed only if NOTHING in it was filled in
% (placeholder question, empty "Answer:" line, "Paste here", no code). A section you
% answered stays, even if "(question text)" was never replaced; only that placeholder goes.
isPlace = @(t) ~isempty(regexp(strtrim(t), ['^(Q\d+[a-z]?\s*\(question text\)|Answer \d+[a-z]?:?|' ...
    '\(list every assumption here as well\)|Paste here:?|)$'], 'once'));
isCodeEmpty = @(p) isempty(regexprep(regexprep(strjoin(regexp(p, '<!\[CDATA\[(.*?)\]\]>', 'tokens', 'once'), ''), ...
    '%\s*Paste here:?', ''), '\s', ''));
h = find(isHead);
nPlace = 0;
for k = 1:numel(h)
    last = numel(paras); if k < numel(h), last = h(k+1) - 1; end
    rng = h(k)+1:last;
    if ~any(contains(txt(rng), '(question text)') | contains(txt(rng), '(list every assumption here as well)'))
        continue
    end
    filled = false;
    for i = rng
        if contains(paras{i}, '<w:pStyle w:val="code"/>')
            if ~isCodeEmpty(paras{i}), filled = true; end
        elseif contains(paras{i}, '<w:sectPr/>')
            % section break
        elseif ~isPlace(txt{i})
            filled = true;
        end
    end
    if ~filled
        keep(h(k):last) = false; nSect = nSect + 1;
    else
        for i = rng
            if contains(txt{i}, '(question text)') || contains(txt{i}, '(list every assumption here as well)')
                keep(i) = false; nPlace = nPlace + 1;
            end
        end
    end
end

for i = find(keep)
    p = paras{i}; t = strtrim(txt{i});
    if contains(p, '<w:pStyle w:val="code"/>')
        code = regexp(p, '<!\[CDATA\[(.*?)\]\]>', 'tokens', 'once');
        if isempty(code), continue; end
        lines = splitlines(string(code{1}));
        drop = ~cellfun(@isempty, regexp(cellstr(lines), ...
            '^\s*%\s*(Paste here:?|Plot \(uncomment.*|pe_\w+\(.*\)\s*)$', 'once'));
        if any(drop)
            nCode = nCode + nnz(drop);
            lines(drop) = [];
            while ~isempty(lines) && strtrim(lines(1)) == "", lines(1) = []; end
            while ~isempty(lines) && strtrim(lines(end)) == "", lines(end) = []; end
            if isempty(lines)
                keep(i) = false;
            else
                paras{i} = strrep(p, ['<![CDATA[' code{1} ']]>'], ['<![CDATA[' char(strjoin(lines, newline)) ']]>']);
            end
        end
    elseif isHead(i)
        new = regexprep(t, '^(Question \d+[a-z]?(?:\s*\([ivx]+\))?)\s+-\s+.*$', '$1');
        if ~strcmp(new, t)
            paras{i} = regexprep(p, '<w:r>.*</w:r>', ['<w:r><w:t>' new '</w:t></w:r>']);
            nHead = nHead + 1;
        end
    elseif any(startsWith(t, hintStarts))
        keep(i) = false; nHint = nHint + 1;
    end
end

out = gaps{1};
for i = 1:numel(paras)
    if keep(i), out = [out paras{i}]; end %#ok<AGROW>
    out = [out gaps{i+1}]; %#ok<AGROW>
end
% removed sections leave section breaks behind: no doubles, none at the start or the end
% (the Live Editor will not open a document that ends in a section break)
brk = '<w:p><w:pPr><w:sectPr/></w:pPr></w:p>';
out = regexprep(out, ['(' regexptranslate('escape', brk) '){2,}'], brk);
out = regexprep(out, [regexptranslate('escape', brk) '(</w:body>)'], '$1');
out = regexprep(out, ['(<w:body>)' regexptranslate('escape', brk)], '$1');
fid = fopen(docFile, 'w', 'n', 'UTF-8'); fwrite(fid, out, 'char'); fclose(fid);
items = dir(fullfile(tmp, '**', '*')); items = items(~[items.isdir]);
rel = cellfun(@(d, n) erase(fullfile(d, n), [tmp filesep]), {items.folder}, {items.name}, 'UniformOutput', false);
zipOut = [tempname '.zip'];
zip(zipOut, rel, tmp);
movefile(zipOut, file, 'f');
fprintf('final_mlx: removed %d hint lines, %d code comments/commented plot calls, %d empty template sections (+%d placeholders in answered ones); %d headings shortened (backup old/%s_before_final%s)\n', ...
    nHint, nCode, nSect, nPlace, nHead, name, ext);

tidy_mlx(file);

% anything left that still smells like a hint
tmp2 = tempname; mkdir(tmp2); c2 = onCleanup(@() rmdir(tmp2, 's'));
unzip(file, tmp2);
left = plainText(fileread(fullfile(tmp2, 'matlab', 'document.xml'), 'Encoding', 'UTF-8'));
sus = regexp(left, '[^.\n]{0,40}(formula sheet|Explain bank|Paste here|exam2mlx|Givens to type|tidy_mlx|make_exam_mlx|bank\]|\[bank)[^.\n]{0,40}', 'match');
if isempty(sus)
    fprintf('final_mlx: no hint text left. Now press Run All, then Export to PDF.\n');
else
    fprintf('final_mlx: check these, they still look like hints:\n');
    fprintf('   ... %s ...\n', sus{:});
    fprintf('Then press Run All, then Export to PDF.\n');
end
end

function t = plainText(p)
t = regexprep(p, '<!\[CDATA\[.*?\]\]>', ' ');
t = regexprep(t, '<[^>]+>', '');
t = strrep(strrep(strrep(t, '&lt;', '<'), '&gt;', '>'), '&amp;', '&');
end
