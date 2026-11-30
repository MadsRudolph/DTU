function reply = ask(varargin)
%ASK  Ask the local model from the MATLAB command window, answered from your course notes.
%
%   ask("What R does a 2 m2 window need so a 25 m2 wall of 55 dB still gives 50 dB?")
%   ask                     chat loop: type, Enter; empty line or "exit" stops
%   ask course 62755        switch course (34840 default, 62755, 34870)
%   ask think on|off        step-by-step thinking (off default: ~1 min; on: several minutes)
%   ask notes on|off        use the course notes (on default)
%   ask sources             show the note sections the last answer used
%   ask calc                show the calculator steps behind the last answer's numbers
%   ask find mass law       search the notes only: instant, no model
%   ask reset               forget the conversation
%   r = ask("...");         the answer as a string too
%
% Talks to the Study Chat server (http://127.0.0.1:8791, a systemd user service; the same server
% serves the chat page in the browser). The server does the note search and keeps llama.cpp
% running with the model loaded. Source: ~/DTU/tools/local-llm/.

persistent S
if isempty(S)
    S = struct('course', "34840", 'think', false, 'notes', true, 'history', {{}}, 'last', [], 'answer', "", 'calc', []);
end
if nargin == 0
    fprintf('Study Chat (%s). Empty line or "exit" to stop; reset, sources, find ..., course ..., think on|off work here too.\n', tag(S));
    while true
        q = strtrim(string(input('you> ', 's')));
        if q == "" || q == "exit", break; end
        [S, done] = command(S, q);
        if ~done, S = send(S, q); end
    end
    if nargout, reply = ""; end
    return
end
q = strtrim(strjoin(string(varargin), " "));
[S, done] = command(S, q);
if ~done, S = send(S, q); end
if nargout, reply = S.answer; end
end

function [S, done] = command(S, q)
done = true; w = split(q); on = numel(w) > 1 && any(lower(w(2)) == ["on", "1", "true"]);
switch lower(w(1))
    case "reset", S.history = {}; fprintf('(conversation cleared)\n');
    case "course"
        if numel(w) > 1, S.course = w(2); S.history = {}; end
        fprintf('(%s, new conversation)\n', tag(S));
    case "think", S.think = on; fprintf('(%s)\n', tag(S));
    case "notes", S.notes = on; fprintf('(%s)\n', tag(S));
    case "sources", showSources(S.last);
    case "calc"
        if isempty(S.calc), fprintf('(no calculator steps)\n'); end
        for k = 1:numel(S.calc), fprintf('>> %s\n%s\n\n', S.calc(k).expr, S.calc(k).result); end
    case "find"
        r = call("GET", "/api/find?course=" + S.course + "&k=6&q=" + urlencode(char(strjoin(w(2:end), " "))), []);
        if ~isempty(r), showSources(r.hits); end
    otherwise, done = false;
end
end

function S = send(S, q)
S.answer = "";
msgs = [S.history, {struct('role', 'user', 'content', char(q))}];
body = struct('course', char(S.course), 'think', S.think, 'retrieval', S.notes, 'messages', {msgs});
fprintf('(asking: %s ...)\n', tag(S));
r = call("POST", "/api/ask", body);
if isempty(r), return; end
if isfield(r, 'error'), fprintf(2, 'Study Chat: %s\n', r.error); return; end
fprintf('\n%s\n\n', r.answer);
src = "";
if ~isempty(r.sources), src = "; notes: " + strjoin(compose("[%d] %s", [r.sources.n]', string({r.sources.title})'), "  "); end
warn = ""; if isfield(r, 'finish_reason') && isequal(r.finish_reason, 'length'), warn = "  RAN OUT OF ROOM: try ask think off"; end
S.calc = []; if isfield(r, 'calc') && ~isempty(r.calc), S.calc = r.calc; end
nc = ""; if ~isempty(S.calc), nc = sprintf(", %d calculator steps: ask calc", numel(S.calc)); end
fprintf('(%g s, %d tokens%s%s)%s\n', r.seconds, r.completion_tokens, nc, src, warn);
S.last = r.sources; S.answer = string(r.answer);
S.history = [msgs, {struct('role', 'assistant', 'content', char(r.answer))}];
if numel(S.history) > 8, S.history = S.history(end-7:end); end
end

function r = call(method, path, body)
url = "http://127.0.0.1:8791" + path;
opts = weboptions('Timeout', 3600, 'ContentType', 'json', 'CharacterEncoding', 'UTF-8', ...
    'MediaType', 'application/json; charset=utf-8');
for attempt = 1:2
    try
        if method == "GET", r = webread(url, opts); else, r = webwrite(url, jsonencode(body), opts); end
        return
    catch err
        if attempt == 1 && ~contains(err.message, "status")
            fprintf('(Study Chat server not reachable: starting it)\n');
            system('systemctl --user start studychat.service'); pause(3);
        else
            fprintf(2, 'Study Chat: %s\n', err.message); r = []; return
        end
    end
end
r = [];
end

function showSources(h)
if isempty(h), fprintf('(no note sections)\n'); return; end
for k = 1:numel(h)
    t = string(h(k).text);
    fprintf('\n[%d] %s\n%s\n', h(k).n, h(k).title, extractBefore(t + " ", min(strlength(t), 600) + 1));
end
fprintf('\n');
end

function t = tag(S)
t = "course " + S.course + ", notes " + onoff(S.notes) + ", thinking " + onoff(S.think);
end
function s = onoff(b), if b, s = "on"; else, s = "off"; end, end
