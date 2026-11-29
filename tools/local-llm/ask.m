function reply = ask(varargin)
%ASK  Talk to the local LM Studio model from the MATLAB command window,
%     optionally grounded in a course's notes (retrieval, BM25 keyword search).
%
%   ask("What is the critical frequency of 10 mm glass?")   one question
%   ask                                                     chat loop: type, Enter; empty line or "exit" stops
%   ask course 34840                                        answer from the 34840 notes (retrieval on)
%   ask course off                                          plain model, no notes
%   ask sources                                             show the note sections used for the last answer
%   ask find mass law double wall                           search the notes only (no model, instant)
%   ask reset                                               forget the conversation
%   ask model qwen-local                                    switch model (`lms ps` lists identifiers)
%   r = ask("...");                                         answer as a string too
%
% Server: LM Studio on http://localhost:1234 (`lms server start`, `lms load ...`). Works offline.
% Retrieval: the course's Markdown notes are split at headings, indexed once per MATLAB session
% (a few seconds), and the best-matching sections are pasted in front of each question.
% Courses are listed in courseFolders() below.

persistent S
if isempty(S)
    S = struct('model', "qwen-local", 'history', {systemMsg("")}, 'course', "", 'idx', [], ...
               'last', [], 'topk', 6, 'budget', 7000, 'exclude', strings(0));
end

if nargin == 0
    fprintf('Chat with %s%s. Empty line or "exit" to stop; "reset", "sources", "course <code|off>" work here too.\n', ...
        S.model, courseTag(S));
    while true
        q = strtrim(string(input('you> ', 's')));
        if q == "" || q == "exit", break; end
        [S, handled] = command(S, q);
        if ~handled, S = send(S, q); end
    end
    if nargout, reply = ""; end
    return
end

q = strtrim(strjoin(string(varargin), " "));
[S, handled] = command(S, q);
if handled, if nargout, reply = ""; end, return; end
S = send(S, q);
if nargout, reply = S.lastAnswer; end
end

% ---------------------------------------------------------------- commands
function [S, handled] = command(S, q)
handled = true;
w = split(q);
switch lower(w(1))
    case "reset"
        S.history = systemMsg(S.course); fprintf('(conversation cleared)\n');
    case "model"
        if numel(w) > 1, S.model = w(2); end
        fprintf('(model: %s)\n', S.model);
    case "sources"
        showSources(S.last);
    case "course"
        if numel(w) < 2 || lower(w(2)) == "off"
            S.course = ""; S.idx = []; fprintf('(retrieval off: plain model)\n');
        else
            S.exclude = strings(0);
            if numel(w) > 2 && lower(w(3)) == "noexam"   % for fair tests: hide the worked old exams / MC bank
                S.exclude = ["MC Bank", "Old Exams"];
            end
            S.course = w(2); S.idx = buildIndex(S.course, S.exclude);
            fprintf('(course %s: %d note sections from %d files)\n', S.course, numel(S.idx.text), numel(unique(S.idx.file)));
        end
        S.history = systemMsg(S.course);
    case "find"
        if isempty(S.idx), fprintf(2, 'No course selected: ask course 34840\n'); return; end
        hits = retrieve(S.idx, strjoin(w(2:end), " "), S.topk, S.budget);
        showSources(hits);
    otherwise
        handled = false;
end
end

% ---------------------------------------------------------------- one turn
function S = send(S, q)
S.lastAnswer = "";
user = char(q);
if ~isempty(S.idx)
    % search with this question plus the previous one, so follow-ups keep their topic
    prev = ""; if numel(S.history) >= 3, prev = string(S.history{end-1}.content); end
    S.last = retrieve(S.idx, q + " " + prev, S.topk, S.budget);
    ctx = strings(0);
    for k = 1:numel(S.last.title)
        ctx(end+1) = sprintf('[%d] %s\n%s', k, S.last.title(k), S.last.text(k)); %#ok<AGROW>
    end
    user = sprintf(['Course notes (most relevant sections):\n\n%s\n\n---\nQuestion: %s\n\n' ...
        'Use the notes where they apply and cite them as [n]. If the notes do not cover it, say so and use general acoustics.'], ...
        strjoin(ctx, "\n\n"), q);
end
msgs = [S.history, {struct('role', 'user', 'content', user)}];
body = struct('model', char(S.model), 'messages', {msgs}, 'temperature', 0.3, 'max_tokens', 6000);
opts = weboptions('MediaType', 'application/json', 'Timeout', 1200, 'ContentType', 'json');
fprintf('(thinking%s...)\n', courseTag(S)); t0 = tic;
try
    r = webwrite('http://localhost:1234/v1/chat/completions', body, opts);
catch err
    fprintf(2, 'No answer from LM Studio: %s\nIs the server running (lms server start) and the model loaded (lms ps)?\n', err.message);
    return
end
answer = string(r.choices(1).message.content);
answer = strtrim(regexprep(answer, '(?s)<think>.*?</think>', ''));
fprintf('\n%s\n\n(%.0f s, %d tokens', answer, toc(t0), r.usage.completion_tokens);
if ~isempty(S.idx), fprintf('; notes: %s', strjoin(compose('[%d] %s', (1:numel(S.last.title))', S.last.title), '  ')); end
fprintf(')\n');
% keep only the bare question and the answer in the history (the notes would fill the context)
S.history{end+1} = struct('role', 'user', 'content', char(q));
S.history{end+1} = struct('role', 'assistant', 'content', char(answer));
if numel(S.history) > 9, S.history = [S.history(1), S.history(end-7:end)]; end
S.lastAnswer = answer;
end

% ---------------------------------------------------------------- retrieval
function idx = buildIndex(course, exclude)
folders = courseFolders(course);
files = strings(0);
for f = folders
    d = dir(fullfile(f, '**', '*.md'));
    files = [files, string(fullfile({d.folder}, {d.name}))]; %#ok<AGROW>
end
skip = ["Agent brief", "Coverage Audit", "Exam Day Checklist", exclude];
files = files(~contains(files, skip));
if isempty(files), error('ask:nonotes', 'No notes found for course %s (looked in %s).', course, strjoin(folders, ', ')); end
title = strings(0); text = strings(0); file = strings(0);
for fp = files
    [~, name] = fileparts(fp);
    t = string(fileread(fp));
    t = regexprep(t, '^---\n.*?\n---\n', '', 'once');
    lines = splitlines(t);
    head = name; buf = strings(0);
    for i = 1:numel(lines) + 1
        atEnd = i > numel(lines);
        isHead = ~atEnd && ~isempty(regexp(lines(i), '^#{1,4} ', 'once'));
        if atEnd || isHead
            [title, text, file] = addChunks(title, text, file, head, strjoin(buf, newline), name);
            buf = strings(0);
            if isHead, head = name + " › " + strtrim(regexprep(lines(i), '^#+\s*', '')); end
        else
            buf(end+1) = lines(i); %#ok<AGROW>
        end
    end
end
% BM25 over title + text (the title is counted twice: headings are good keywords)
docs = cellfun(@tokens, cellstr(title + " " + title + " " + text), 'UniformOutput', false);
vocab = unique([docs{:}]);
map = containers.Map(cellstr(vocab), num2cell(1:numel(vocab)));
I = []; J = [];
for d = 1:numel(docs)
    if isempty(docs{d}), continue; end
    j = cell2mat(values(map, cellstr(docs{d})));
    I = [I, repmat(d, 1, numel(j))]; J = [J, j]; %#ok<AGROW>
end
tf = sparse(I, J, 1, numel(docs), numel(vocab));
idx = struct('title', title, 'text', text, 'file', file, 'tf', tf, 'map', map, ...
    'len', full(sum(tf, 2)), 'df', full(sum(tf > 0, 1)));
idx.avg = mean(idx.len);
end

function [title, text, file] = addChunks(title, text, file, head, body, name)
body = strtrim(body);
if strlength(body) < 60, return; end
maxc = 1400;
paras = split(body, string([newline newline]));
cur = "";
for p = paras'
    if strlength(cur) + strlength(p) > maxc && cur ~= ""
        title(end+1) = head; text(end+1) = cur; file(end+1) = name; cur = "";
    end
    if cur == "", cur = p; else, cur = cur + newline + newline + p; end
    while strlength(cur) > 2 * maxc   % one huge paragraph or table: cut it
        title(end+1) = head; text(end+1) = extractBefore(cur, maxc + 1); file(end+1) = name;
        cur = extractAfter(cur, maxc);
    end
end
if strlength(cur) >= 60, title(end+1) = head; text(end+1) = cur; file(end+1) = name; end
end

function hits = retrieve(idx, q, k, budget)
qt = unique(tokens(char(q)));
qt = qt(isKey(idx.map, cellstr(qt)));
n = numel(idx.text); score = zeros(n, 1);
k1 = 1.2; b = 0.75;
for t = qt
    j = idx.map(char(t));
    f = full(idx.tf(:, j));
    idf = log(1 + (n - idx.df(j) + 0.5) / (idx.df(j) + 0.5));
    score = score + idf * f .* (k1 + 1) ./ (f + k1 * (1 - b + b * idx.len / idx.avg));
end
[s, order] = sort(score, 'descend');
order = order(s > 0);
hits = struct('title', strings(0), 'text', strings(0), 'score', []);
used = 0;
for i = order'
    if numel(hits.title) >= k, break; end
    if used + strlength(idx.text(i)) > budget && ~isempty(hits.title), continue; end
    hits.title(end+1) = idx.title(i); hits.text(end+1) = idx.text(i); hits.score(end+1) = score(i);
    used = used + strlength(idx.text(i));
end
end

function t = tokens(s)
s = lower(string(s));
s = regexprep(s, '\\(?:frac|sqrt|left|right|mathrm|text|cdot|quad)', ' ');
t = string(regexp(s, '[a-z0-9_αβγδεζηθκλμνξπρστφχψωδ]+', 'match'));
stop = ["the","a","an","and","or","of","to","in","is","it","for","on","at","by","be","as","that","this","with", ...
        "are","from","what","which","how","if","then","so","we","you","its","was","not","but","use","one","two"];
t = t(strlength(t) > 1 & ~ismember(t, stop));
end

function showSources(h)
if isempty(h) || isempty(h.title), fprintf('(no note sections)\n'); return; end
for k = 1:numel(h.title)
    fprintf('\n[%d] %s  (score %.1f)\n%s\n', k, h.title(k), h.score(k), extractBefore(h.text(k) + " ", min(strlength(h.text(k)), 500) + 1));
end
fprintf('\n');
end

function f = courseFolders(course)
root = fullfile(getenv('HOME'), 'DTU', 'Obsidian', 'Courses');
switch string(course)
    case "34840"
        base = fullfile(root, '34840 Fundamentals of Acoustics and Noise Control');
        f = string(fullfile(base, {'Lecture Notes', 'Exercises/Work', 'Exam Prep'}));
    otherwise
        d = dir(fullfile(root, course + "*"));
        if isempty(d), error('ask:course', 'Unknown course %s. Add it to courseFolders() in ask.m.', course); end
        f = string(fullfile(d(1).folder, d(1).name));
end
end

function t = courseTag(S)
if S.course == "", t = ""; else, t = " + " + S.course + " notes"; end
end

function h = systemMsg(course)
txt = ['You help a student with DTU 34840 Fundamentals of Acoustics and Noise Control. ' ...
    'Use rho = 1.2 kg/m^3 and c = 343 m/s unless told otherwise. Be brief: the formula, the numbers, the result with unit. ' ...
    'When useful, give the MATLAB line that computes it. Plain text, no LaTeX.'];
if course ~= ""
    txt = [txt ' You are given sections of the course notes with each question; prefer their formulas, conventions and numbers.'];
end
h = {struct('role', 'system', 'content', txt)};
end
