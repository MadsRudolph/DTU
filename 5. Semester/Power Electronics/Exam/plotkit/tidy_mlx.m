function tidy_mlx(mlx)
%TIDY_MLX  Turn pasted Markdown in a live script's text into real formatting.
%
%   tidy_mlx('Exam_2023.mlx')
%
% Text pasted into the Live Editor (from Obsidian notes, for example) keeps its
% Markdown as plain characters, so it shows raw in the PDF. This converts, in
% text paragraphs only (code is never touched):
%   $...$      -> inline equation          $$...$$  -> display equation
%   bare TeX (\frac, \alpha, V_{dc}, V_m … without $, as copied from Obsidian's reading view) -> inline equation
%   **...**    -> bold
%   "- " or "* " or "• " at the start of a line -> bullet list item
%   code lines starting with "%|" -> text paragraphs between the code (the formula sheet's Copy as MATLAB
%   writes the formula name and equation that way), so pasted formula-sheet code ends up like the worked Q2a
% and repairs equations that ended up with a stray $ inside them.
%
% The file is closed in the editor if it is open (save it first!), a backup
% old/<name>_before_tidy.mlx is written in a subfolder next to it, and the tidied file is reopened.

arguments
    mlx (1,:) char
end
[folder, name, ext] = fileparts(mlx);
if isempty(folder), folder = pwd; end
if isempty(ext), ext = '.mlx'; end
file = fullfile(folder, [name ext]);
if ~isfile(file), error('tidy_mlx:notFound', 'No such file: %s', file); end

% Close it in the editor so an open copy cannot overwrite the result.
wasOpen = false;
try
    doc = matlab.desktop.editor.findOpenDocument(file);
    if ~isempty(doc)
        if doc.Modified
            error('tidy_mlx:unsaved', 'Save %s first (Ctrl+S), then run tidy_mlx again.', [name ext]);
        end
        doc.close; wasOpen = true;
    end
catch err
    if strcmp(err.identifier, 'tidy_mlx:unsaved'), rethrow(err); end
end

if ~exist(fullfile(folder, 'old'), 'dir'), mkdir(fullfile(folder, 'old')); end
copyfile(file, fullfile(folder, 'old', [name '_before_tidy' ext]));
tmp = tempname; mkdir(tmp); cleanup = onCleanup(@() rmdir(tmp, 's'));
unzip(file, tmp);
docFile = fullfile(tmp, 'matlab', 'document.xml');
xml = fileread(docFile, 'Encoding', 'UTF-8');

% Code lines that start with "%|" (what the formula sheet's Copy as MATLAB writes) become text
% paragraphs between the code, so the bold names and $$equations$$ below are formatted too.
nSplit = 0;
codePat = '<w:p><w:pPr><w:pStyle w:val="code"/></w:pPr><w:r><w:t><!\[CDATA\[(.*?)\]\]></w:t></w:r></w:p>';
[cps, cgaps] = regexp(xml, codePat, 'tokens', 'split');
if any(cellfun(@(c) ~isempty(regexp(c{1}, '(^|\n)\s*%\|', 'once')), cps))
    out = cgaps{1};
    for i = 1:numel(cps)
        [x, n] = splitCode(cps{i}{1});
        out = [out x cgaps{i+1}]; %#ok<AGROW>
        nSplit = nSplit + n;
    end
    xml = out;
    % the stored outputs belong to the old code lines: drop them, Run All brings them back
    outFile = fullfile(tmp, 'matlab', 'output.xml');
    if isfile(outFile)
        o = fileread(outFile, 'Encoding', 'UTF-8');
        o = regexprep(o, '<outputArray type="array">.*</outputArray>', '<outputArray type="array"/>');
        fid = fopen(outFile, 'w', 'n', 'UTF-8'); fwrite(fid, o, 'char'); fclose(fid);
    end
end

[paras, gaps] = regexp(xml, '<w:p>.*?</w:p>', 'match', 'split');
nEq = 0; nBold = 0; nList = 0;
for i = 1:numel(paras)
    p = paras{i};
    % stray $ inside equations: "I_{RR}$" -> "I_{RR}"
    p = regexprep(p, '(<w:customXml w:element="equation">.*?<w:t>(?:<!\[CDATA\[)?)\$+', '$1');
    p = regexprep(p, '\$+((?:\]\]>)?</w:t></w:r></w:customXml>)', '$1');
    % MATLAB's equation renderer needs braces: \sqrt2 -> \sqrt{2}, \frac12 -> \frac{1}{2} (in every equation)
    % repair: equations nested in an equation (an earlier tidy_mlx ran twice) -> one flat equation
    p = flattenEq(p);
    [eqs, eqGaps] = regexp(p, '<w:customXml w:element="equation">.*?</w:customXml>', 'match', 'split');
    if ~isempty(eqs)
        q = eqGaps{1};
        for k = 1:numel(eqs), q = [q fixTex(eqs{k}) eqGaps{k+1}]; end %#ok<AGROW>
        p = q;
    end
    % an equation run must not carry run formatting (bold etc.), or it shows as raw TeX
    p = strrep(p, '</w:customXmlPr><w:r><w:rPr><w:b/></w:rPr><w:t>', '</w:customXmlPr><w:r><w:t>');
    if isempty(regexp(p, '<w:pStyle w:val="(text|ListParagraph)"/>', 'once')), paras{i} = p; continue; end
    % bold runs: bare TeX inside them becomes an equation too (the rest stays bold)
    [bruns, brest] = regexp(p, '<w:r><w:rPr><w:b/></w:rPr><w:t>([^<]*)</w:t></w:r>', 'tokens', 'split');
    if ~isempty(bruns)
        q = brest{1};
        for k = 1:numel(bruns)
            [b, nn] = bareRuns(bruns{k}{1});
            b = strrep(b, '<w:r><w:t>', '<w:r><w:rPr><w:b/></w:rPr><w:t>');
            b = strrep(b, '</w:customXmlPr><w:r><w:rPr><w:b/></w:rPr><w:t>', '</w:customXmlPr><w:r><w:t>');   % not inside equations
            q = [q b brest{k+1}]; nEq = nEq + nn; %#ok<AGROW>
        end
        p = q;
    end
    % merge neighbouring plain runs so a marker split over runs is found
    % (only plain + plain: a plain run glued onto a bold run made the whole rest bold)
    prev = '';
    while ~strcmp(prev, p)
        prev = p;
        p = regexprep(p, '(<w:r><w:t>[^<]*)</w:t></w:r><w:r><w:t>', '$1');
    end
    % bullet: first plain run starts with "- ", "* " or "• "
    tok = regexp(p, '^(<w:p><w:pPr>.*?</w:pPr>)(<w:r><w:t>)(?:- |\* |• )', 'tokens', 'once');
    if ~isempty(tok)
        p = [ '<w:p><w:pPr><w:pStyle w:val="ListParagraph"/><w:numPr><w:numId w:val="1"/></w:numPr></w:pPr>' ...
              '<w:r><w:t>' p(numel(tok{1}) + numel(tok{2}) + 3:end) ];
        p = strrep(p, '<w:r><w:t></w:t></w:r>', '');
        nList = nList + 1;
    end
    % markers inside each plain run, but never inside an existing equation
    [eqs, segs] = regexp(p, '<w:customXml w:element="equation">.*?</w:customXml>', 'match', 'split');
    out = '';
    for s = 1:numel(segs)
        [runs, rest] = regexp(segs{s}, '<w:r><w:t>([^<]*)</w:t></w:r>', 'tokens', 'split');
        seg = rest{1};
        for k = 1:numel(runs)
            [r, ne, nb] = convertRun(runs{k}{1});
            seg = [seg r rest{k+1}]; %#ok<AGROW>
            nEq = nEq + ne; nBold = nBold + nb;
        end
        out = [out seg]; %#ok<AGROW>
        if s <= numel(eqs), out = [out eqs{s}]; end %#ok<AGROW>
    end
    paras{i} = out;
end
xml = gaps{1};
for i = 1:numel(paras), xml = [xml paras{i} gaps{i+1}]; end %#ok<AGROW>

fid = fopen(docFile, 'w', 'n', 'UTF-8'); fwrite(fid, xml, 'char'); fclose(fid);
items = dir(fullfile(tmp, '**', '*')); items = items(~[items.isdir]);
rel = cellfun(@(d, n) erase(fullfile(d, n), [tmp filesep]), {items.folder}, {items.name}, 'UniformOutput', false);
zipOut = [tempname '.zip'];
zip(zipOut, rel, tmp);
movefile(zipOut, file, 'f');
fprintf('tidy_mlx: %d text lines from %%| comments, %d equations, %d bold, %d bullets in %s (backup old/%s_before_tidy%s)\n', ...
    nSplit, nEq, nBold, nList, [name ext], name, ext);
if nSplit, fprintf('tidy_mlx: code was split, so press Run All to bring the outputs back.\n'); end
if wasOpen, open(file); end
end

function [x, n] = splitCode(code)
% One code block -> alternating code and text paragraphs at the "%|" lines.
lines = splitlines(string(code)); x = ''; n = 0; buf = strings(0);
for k = 1:numel(lines)
    tok = regexp(lines(k), '^\s*%\|\s?(.*)$', 'tokens', 'once');
    if isempty(tok)
        buf(end+1) = lines(k); %#ok<AGROW>
    else
        x = [x flushCode(buf)]; buf = strings(0); %#ok<AGROW>
        t = char(tok{1});
        t = strrep(strrep(strrep(t, '&', '&amp;'), '<', '&lt;'), '>', '&gt;');
        x = [x '<w:p><w:pPr><w:pStyle w:val="text"/><w:jc w:val="left"/></w:pPr><w:r><w:t>' t '</w:t></w:r></w:p>']; %#ok<AGROW>
        n = n + 1;
    end
end
x = [x flushCode(buf)];
end

function x = flushCode(buf)
% Code paragraph from the collected lines, without blank lines at either end.
while ~isempty(buf) && strtrim(buf(1)) == "", buf(1) = []; end
while ~isempty(buf) && strtrim(buf(end)) == "", buf(end) = []; end
if isempty(buf), x = ''; return; end
x = ['<w:p><w:pPr><w:pStyle w:val="code"/></w:pPr><w:r><w:t><![CDATA[' char(strjoin(buf, newline)) ']]></w:t></w:r></w:p>'];
end

function [x, ne, nb] = convertRun(t)
% Split one plain run's text at $$..$$, $..$ and **..** and rebuild it as runs.
ne = 0; nb = 0; x = '';
pat = '\$\$(.+?)\$\$|\$([^$]+?)\$|\*\*(.+?)\*\*';
[toks, starts, ends] = regexp(t, pat, 'tokens', 'start', 'end');
pos = 1;
for k = 1:numel(toks)
    [b, nn] = bareRuns(t(pos:starts(k)-1)); x = [x b]; ne = ne + nn; %#ok<AGROW>
    m = t(starts(k):ends(k));
    if startsWith(m, '$$')
        x = [x eqRun(strtrim(m(3:end-2)), 'true')]; ne = ne + 1; %#ok<AGROW>
    elseif startsWith(m, '$')
        x = [x eqRun(strtrim(m(2:end-1)), 'false')]; ne = ne + 1; %#ok<AGROW>
    else
        x = [x '<w:r><w:rPr><w:b/></w:rPr><w:t>' m(3:end-2) '</w:t></w:r>']; nb = nb + 1; %#ok<AGROW>
    end
    pos = ends(k) + 1;
end
[b, nn] = bareRuns(t(pos:end)); x = [x b]; ne = ne + nn;
end

function [x, n] = bareRuns(s)
% TeX without $ around it (what Obsidian's reading view puts on the clipboard:
% "V_{dc} = \frac{2V_m}{\pi}") -> inline equations. A span starts and ends with a
% TeX-looking word (\command, X_{..}, V_m, ^{..}) and may hold =, +, -, numbers between.
x = ''; n = 0;
if isempty(s), return; end
mathPat = '\\[a-zA-Z]+|(^|[^A-Za-z])[A-Za-z]{1,2}_(\{|[A-Za-z0-9]{1,4}($|[^A-Za-z0-9_]))|\^\{';
if isempty(regexp(s, mathPat, 'once')), x = plainRun(s); return; end
s = regexprep(s, '([A-Za-z]{2,}:)(?=\\|[A-Za-z]{1,2}_)', '$1 ');   % "harmonics:v_{an}" -> keep the word out of the equation
parts = regexp(s, '\S+|\s+', 'match'); N = numel(parts);
isW = false(1, N); isM = false(1, N); isC = false(1, N);
for k = 1:N
    q = parts{k};
    if isempty(regexp(q, '\S', 'once')), isW(k) = true; continue; end
    core = regexprep(q, '^[\(\[]+|[\)\]\.,;:]+$', '');
    isM(k) = ~isempty(regexp(core, mathPat, 'once'));
    isC(k) = ~isempty(regexp(core, '^(=|\+|-|−|±|·|\*|/|&lt;|&gt;|≤|≥|≈|\d+(\.\d+)?)$', 'once'));
end
buf = ''; k = 1;
while k <= N
    if ~isM(k), buf = [buf parts{k}]; k = k + 1; continue; end %#ok<AGROW>
    j = k; last = k;
    while j < N && (isW(j+1) || isM(j+1) || isC(j+1))
        j = j + 1; if isM(j), last = j; end
    end
    m = [parts{k:last}]; pre = ''; post = '';
    while ~isempty(m) && any(m(1) == '([') && sum(m == '(') + sum(m == '[') > sum(m == ')') + sum(m == ']')
        pre = [pre m(1)]; m = m(2:end); %#ok<AGROW>
    end
    while ~isempty(m) && (any(m(end) == '.,;:') || (any(m(end) == ')]') && sum(m == '(') + sum(m == '[') < sum(m == ')') + sum(m == ']')))
        post = [m(end) post]; m = m(1:end-1); %#ok<AGROW>
    end
    x = [x plainRun([buf pre]) eqRun(m, 'false')]; n = n + 1; %#ok<AGROW>
    buf = post; k = last + 1;
end
x = [x plainRun(buf)];
end

function x = plainRun(s)
if isempty(s), x = ''; else, x = ['<w:r><w:t>' s '</w:t></w:r>']; end
end

function x = eqRun(latex, display)
latex = fixTex(latex);
x = ['<w:customXml w:element="equation"><w:customXmlPr><w:attr w:name="displayStyle" w:val="' display ...
     '"/></w:customXmlPr><w:r><w:t>' latex '</w:t></w:r></w:customXml>'];
end

function t = fixTex(t)
% TeX shortcuts that MATLAB's equation renderer does not accept
t = regexprep(t, '\\sqrt\s*(\d)', '\\sqrt{$1}');
t = regexprep(t, '\\sqrt\s*(\\[a-zA-Z]+)', '\\sqrt{$1}');
t = regexprep(t, '\\(?:d|t)?frac\s*(\d)\s*(\d)', '\\frac{$1}{$2}');
t = regexprep(t, '\\(?:d|t)?frac(\{[^{}]*\})\s*(\d)', '\\frac$1{$2}');
t = regexprep(t, '\\(?:d|t)?frac\s*(\d)(\{[^{}]*\})', '\\frac{$1}$2');
end

function p = flattenEq(p)
% An equation whose content holds further equations: join all its text into one equation run.
open = '<w:customXml w:element="equation">';
k = 1;
while true
    st = strfind(p(k:end), open); if isempty(st), return; end
    st = st(1) + k - 1;
    prEnd = strfind(p(st:end), '</w:customXmlPr>'); prEnd = st + prEnd(1) - 1 + numel('</w:customXmlPr>') - 1;
    % find the balanced end of this customXml
    depth = 0; q = st; fin = 0;
    while q <= numel(p)
        if strncmp(p(q:end), '<w:customXml ', 13), depth = depth + 1; q = q + 13;
        elseif strncmp(p(q:end), '</w:customXml>', 14), depth = depth - 1;
            if depth == 0, fin = q + 13; break; end
            q = q + 14;
        else, q = q + 1; end
    end
    if fin == 0, return; end
    body = p(prEnd+1:fin-14);
    if contains(body, open)
        t = regexp(body, '<w:t[^>]*>([^<]*)</w:t>', 'tokens');
        t = strjoin(cellfun(@(c) c{1}, t, 'UniformOutput', false), '');
        t = regexprep(strtrim(t), '\s+', ' ');
        p = [p(1:prEnd) '<w:r><w:t>' fixTex(t) '</w:t></w:r></w:customXml>' p(fin+1:end)];
    end
    k = st + numel(open);
end
end
