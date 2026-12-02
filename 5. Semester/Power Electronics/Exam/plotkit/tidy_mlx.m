function tidy_mlx(mlx)
%TIDY_MLX  Turn pasted Markdown in a live script's text into real formatting.
%
%   tidy_mlx('Exam_2023.mlx')
%
% Text pasted into the Live Editor (from Obsidian notes, for example) keeps its
% Markdown as plain characters, so it shows raw in the PDF. This converts, in
% text paragraphs only (code is never touched):
%   $...$      -> inline equation          $$...$$  -> display equation
%   **...**    -> bold
%   "- " or "* " or "• " at the start of a line -> bullet list item
% and repairs equations that ended up with a stray $ inside them.
%
% The file is closed in the editor if it is open (save it first!), a backup
% <name>_before_tidy.mlx is written next to it, and the tidied file is reopened.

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

copyfile(file, fullfile(folder, [name '_before_tidy' ext]));
tmp = tempname; mkdir(tmp); cleanup = onCleanup(@() rmdir(tmp, 's'));
unzip(file, tmp);
docFile = fullfile(tmp, 'matlab', 'document.xml');
xml = fileread(docFile, 'Encoding', 'UTF-8');

[paras, gaps] = regexp(xml, '<w:p>.*?</w:p>', 'match', 'split');
nEq = 0; nBold = 0; nList = 0;
for i = 1:numel(paras)
    p = paras{i};
    % stray $ inside equations: "I_{RR}$" -> "I_{RR}"
    p = regexprep(p, '(<w:customXml w:element="equation">.*?<w:t>(?:<!\[CDATA\[)?)\$+', '$1');
    p = regexprep(p, '\$+((?:\]\]>)?</w:t></w:r></w:customXml>)', '$1');
    if isempty(regexp(p, '<w:pStyle w:val="text"/>', 'once')), paras{i} = p; continue; end
    % merge neighbouring plain runs so a marker split over runs is found
    p = strrep(p, '</w:t></w:r><w:r><w:t>', '');
    % bullet: first plain run starts with "- ", "* " or "• "
    tok = regexp(p, '^(<w:p><w:pPr>.*?</w:pPr>)(<w:r><w:t>)(?:- |\* |• )', 'tokens', 'once');
    if ~isempty(tok)
        p = [ '<w:p><w:pPr><w:pStyle w:val="ListParagraph"/><w:numPr><w:numId w:val="1"/></w:numPr></w:pPr>' ...
              '<w:r><w:t>' p(numel(tok{1}) + numel(tok{2}) + 3:end) ];
        p = strrep(p, '<w:r><w:t></w:t></w:r>', '');
        nList = nList + 1;
    end
    % markers inside each plain run
    [runs, rest] = regexp(p, '<w:r><w:t>([^<]*)</w:t></w:r>', 'tokens', 'split');
    out = rest{1};
    for k = 1:numel(runs)
        [r, ne, nb] = convertRun(runs{k}{1});
        out = [out r rest{k+1}]; %#ok<AGROW>
        nEq = nEq + ne; nBold = nBold + nb;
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
fprintf('tidy_mlx: %d equations, %d bold, %d bullets in %s (backup %s_before_tidy%s)\n', ...
    nEq, nBold, nList, [name ext], name, ext);
if wasOpen, open(file); end
end

function [x, ne, nb] = convertRun(t)
% Split one plain run's text at $$..$$, $..$ and **..** and rebuild it as runs.
ne = 0; nb = 0; x = '';
pat = '\$\$(.+?)\$\$|\$([^$]+?)\$|\*\*(.+?)\*\*';
[toks, starts, ends] = regexp(t, pat, 'tokens', 'start', 'end');
pos = 1;
for k = 1:numel(toks)
    x = [x plainRun(t(pos:starts(k)-1))]; %#ok<AGROW>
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
x = [x plainRun(t(pos:end))];
end

function x = plainRun(s)
if isempty(s), x = ''; else, x = ['<w:r><w:t>' s '</w:t></w:r>']; end
end

function x = eqRun(latex, display)
x = ['<w:customXml w:element="equation"><w:customXmlPr><w:attr w:name="displayStyle" w:val="' display ...
     '"/></w:customXmlPr><w:r><w:t>' latex '</w:t></w:r></w:customXml>'];
end
