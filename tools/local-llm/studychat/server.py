#!/usr/bin/env python3
"""Study Chat: a local LLM (LM Studio) that answers from the course notes in the vault.

    python3 server.py            serve http://127.0.0.1:8791 (the chat page + API)
    python3 server.py --check    build every course index, print counts, exit

Runs as a systemd user service (install.sh), so nothing has to be open in a terminal.
Standard library only. Everything stays on this machine: the server binds to 127.0.0.1 and talks
to LM Studio on 127.0.0.1:1234.

API (used by the page, by ask.m in MATLAB and by eval.py):
  GET  /api/status                      LM Studio reachable? model loaded? courses
  GET  /api/find?course=34840&q=...     note search only (no model), instant
  POST /api/chat  {course, messages, think, retrieval, exclude_exam}
                                        streamed (text/event-stream): sources, think, text, done
  POST /api/ask   same body             one JSON answer (for MATLAB)

Retrieval: every Markdown note of the course is split at its headings (sections of at most
~1400 characters), indexed with BM25, and the best sections are pasted in front of the question.
The index is rebuilt automatically when a note changes.
"""
import http.server
import json
import math
import os
import re
import shutil
import socketserver
import subprocess
import sys
import threading
import time
import urllib.error
import urllib.request
from collections import Counter
from pathlib import Path
from urllib.parse import parse_qs, urlparse

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
VAULT = REPO / "Obsidian" / "Courses"
CONFIG_FILE = Path(os.environ.get("STUDYCHAT_CONFIG", Path.home() / ".config" / "studychat" / "config.json"))

DEFAULTS = {
    "port": 8791,
    "lmstudio": "http://127.0.0.1:1234",
    # "llamacpp": llama.cpp's llama-server at the address above; this server starts it (llama_server, model_path)
    #             when it is not running and stops it again on exit. No LM Studio involved.
    # "lmstudio": LM Studio at the address above, started and loaded with `lms`.
    # "openai": any OpenAI-compatible server at that address that is already running with its model loaded;
    #           "model", "context" and "temperature" still apply, nothing is started here.
    "backend": "lmstudio",
    "llama_server": "",                    # llamacpp: path of the llama-server binary
    "model_path": "",                      # llamacpp: path of the .gguf file
    "gpu_layers": 99,                      # llamacpp: layers on the GPU (99 = all, 0 = CPU only)
    "llama_args": ["-fa", "on", "--min-p", "0"],   # llamacpp: extra llama-server arguments
    "reasoning_effort_think": "",          # sent when thinking is on, e.g. "medium" (empty: the model's default)
    "extra_request": {},                   # extra fields for every request, e.g. {"top_p": 0.8}
    # what the server loads into LM Studio if the model is not loaded yet (per machine: config.json)
    "model": "qwen-local",                 # identifier used in requests
    "model_key": "qwen/qwen3.5-9b",        # what `lms load` loads
    "gpu": "0.6",                          # GPU offload ratio for `lms load` ("max", "off" or 0..1)
    "context": 16384,                     # >= ~14k so the course sheet fits (else it is left out)
    "parallel": 1,
    "extra_load_args": [],
    "temperature": 0.2,
    "max_tokens_think": 9000,
    "max_tokens_plain": 6000,
    "top_k": 6,
    "budget_chars": 7000,
    "source": "both",                      # what the search uses: "kb" (cards), "notes" or "both"
    # The course sheet (kb/<course>/SHEET.txt) goes into the system prompt, and the model gets a calculator tool.
    # Measured on the laptop, 34840 made-up MC questions: plain 48/58, sheet + calculator 57/58.
    "sheet": True,
    "tools": True,
    "max_tool_rounds": 8,
    "top_k_with_sheet": 4,
    "budget_chars_with_sheet": 4500,
    # Obsidian questions: folders under Obsidian/ that are watched for `??` lines, and the course used
    # when neither the line nor the note's folder names one
    "watch": ["Courses", "Ask"],
    "default_course": "34840",
}

BASE_PROMPT = (
    "You help a DTU student prepare for and work through exam questions. "
    "Work step by step in your answer: say what is asked (and in which form: peak or rms, dB or ratio, which unit), "
    "write the formula, insert the numbers, compute, and check that the result is plausible. Read every given value in "
    "the question; small details matter. "
    "For multiple choice, compare your result with each option and end with a line 'Answer: <letter>'. "
    "When a calculation is involved, give the MATLAB line that computes it. "
    "Write maths in LaTeX between $...$ (inline) or $$...$$ (display)."
)
NOTES_PROMPT = (
    " Each question comes with knowledge cards and sections of the student's course notes, numbered [1], [2], ...: "
    "a 'recipe' card gives the steps for that type of problem: follow them. "
    "use their formulas and conventions where they fit, and cite the ones you used as [n]. The notes may contain worked "
    "examples with other numbers: never copy their numbers, use the values given in the question. "
    "If the notes do not cover the question, say so and answer from general knowledge."
)

SHEET_PROMPT = (
    " The course reference sheet below holds the course's formulas, conventions and decision points: "
    "use it first, and follow its conventions."
)
TOOLS_PROMPT = (
    " You have a calculator tool `calc`. Use it for every numeric computation (do not do arithmetic in your head): "
    "pass all steps in one call, with named intermediate values, then use the returned numbers. Compute every "
    "value from the numbers in THIS question (the examples in the notes use other numbers), and really call the tool: "
    "writing an expression in the text does not run it."
)
TOOLS_SUFFIX = ("\n\nWork it out step by step: list the given values and the formula, then use the calc tool for every "
                "numeric computation, check the result, then state it. For multiple choice end with \"Answer: X\"; "
                "for a calculation end with a line \"Final answer:\" listing each requested value with its unit.")
EXPLAIN_SUFFIX = ("\n\nExplain it clearly, as at an oral exam: the key idea first, then the physics behind it and the formula "
                  "that shows it, then what it means in practice. Use the calc tool if you compute a number.")
CONCEPT_MC_SUFFIX = ("\n\nMultiple choice: test each option against the notes and the physics, say in one line why it is "
                     "right or wrong, then end with \"Answer: X\". Use the calc tool only if a number has to be computed.")
FINAL_NUDGE = ("Stop using the calculator now. Using the results you already have, give the final answer "
               "(for multiple choice end with \"Answer: X\").")
MC_OPTIONS = re.compile(r"^\s*[-*]?\s*\(?[A-D][).:]", re.M)
TOOL_TEXT = re.compile(r"<tool_call>.*?(</tool_call>|$)", re.S)


def pick_suffix(question):
    """Calculation -> step-by-step recipe; MC without numbers -> option check; anything else -> oral style."""
    stem = MC_OPTIONS.split(question)[0]
    if re.search(r"\d", stem):
        return TOOLS_SUFFIX
    return CONCEPT_MC_SUFFIX if MC_OPTIONS.search(question) else EXPLAIN_SUFFIX

COURSES = {
    "34840": {
        "folder": "34840 Fundamentals of Acoustics and Noise Control",
        "name": "34840 Acoustics and Noise Control",
        "prompt": "Course: 34840 Fundamentals of Acoustics and Noise Control. Use rho = 1.2 kg/m^3 and c = 343 m/s "
                  "(rho*c = 411.6) unless the question says otherwise. Capital letters are peak amplitudes; "
                  "p_rms = |P|/sqrt(2).",
    },
    "62755": {
        "folder": "62755 Power Electronics",
        "name": "62755 Power Electronics",
        "prompt": "Course: 62755 Power Electronics (Rashid). Rectifiers, DC-DC converters, inverters, thyristors, "
                  "AC voltage controllers. State whether values are average, rms or peak.",
    },
    "34870": {
        "folder": "34870 Electroacoustics",
        "name": "34870 Electroacoustics (oral)",
        "prompt": "Course: 34870 Electroacoustics: lumped-element analogies, microphones, loudspeakers, enclosures, "
                  "crossovers. The exam is oral, so explain clearly as well as computing.",
    },
}
SKIP_DIRS = {"_Learn", "Transcripts", ".obsidian", "Images", "Slides", "Literature"}
SKIP_FILE = re.compile(r"Agent brief|Coverage Audit|Exam Day Checklist|Tuning plan|Draft answers")
EXAM_FILE = re.compile(r"MC Bank|Old Exams|Sample Exam|Worked\b|Quiz")
EXAM_HEAD = re.compile(r"\b20[12]\d\b.*\b(exam|Q\d)|Official|\bexam part\b", re.I)
STOP = set("the a an and or of to in is it for on at by be as that this with are from what which how if then so we you its "
           "was not but use one two can do does when where why will would should there their than into over under".split())

CFG = dict(DEFAULTS)


def load_config():
    if CONFIG_FILE.exists():
        CFG.update(json.loads(CONFIG_FILE.read_text()))


# ------------------------------------------------------------------ index
def tokens(s):
    s = s.lower()
    s = re.sub(r"\\(frac|sqrt|left|right|mathrm|text|cdot|quad|qquad|mathbf|times|approx)", " ", s)
    return [t for t in re.findall(r"\w+", s) if len(t) > 1 and t not in STOP]


def note_files(course):
    root = VAULT / COURSES[course]["folder"]
    out = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS and not d.startswith(".")]
        for f in filenames:
            if f.endswith(".md") and not SKIP_FILE.search(f):
                out.append(Path(dirpath) / f)
    return sorted(out)


def chunk_note(path):
    name = path.stem
    text = path.read_text(encoding="utf-8", errors="replace")
    text = re.sub(r"\A---\n.*?\n---\n", "", text, flags=re.S)
    text = re.sub(r"!\[\[[^\]]*\]\]", "", text)                        # image embeds
    text = re.sub(r"\[\[([^\]|#]*)(?:#[^\]|]*)?\|([^\]]*)\]\]", r"\2", text)  # [[note|alias]] -> alias
    text = re.sub(r"\[\[([^\]]*)\]\]", r"\1", text)
    chunks, head, buf = [], name, []

    def flush():
        body = "\n".join(buf).strip()
        if len(body) < 60:
            return
        cur = ""
        for para in re.split(r"\n\s*\n", body):
            if cur and len(cur) + len(para) > 1400:
                chunks.append((head, cur)); cur = ""
            cur = para if not cur else cur + "\n\n" + para
            while len(cur) > 2800:
                chunks.append((head, cur[:1400])); cur = cur[1400:]
        if len(cur) >= 60:
            chunks.append((head, cur))

    for line in text.split("\n"):
        m = re.match(r"^(#{1,4})\s+(.*)", line)
        if m:
            flush(); buf = []
            head = f"{name} › {m.group(2).strip()}"
        else:
            buf.append(line)
    flush()
    return [{"title": h, "text": t, "file": name} for h, t in chunks]


KB = HERE.parent / "kb"


def kb_files(course):
    d = KB / course
    return sorted(d.glob("*.md")) if d.is_dir() else []


def chunk_cards(path):
    """Knowledge cards (kb/FORMAT.md): every `## ` heading is one whole card; never split."""
    text = path.read_text(encoding="utf-8", errors="replace")
    m = re.search(r"^# (.+)$", text, re.M)
    file_title = m.group(1).strip() if m else path.stem
    cards = []
    for part in re.split(r"(?m)^## ", text)[1:]:
        head, _, body = part.partition("\n")
        kw = re.search(r"(?m)^keywords:\s*(.+)$", body)
        cards.append({"title": f"{file_title} › {head.strip()}", "text": body.strip()[:4000], "file": path.stem,
                      "boost": (kw.group(1) + " ") * 2 if kw else "", "kind": "card"})
    return cards


class Index:
    def __init__(self, course, kind="notes"):
        self.course, self.kind, self.sig, self.lock = course, kind, None, threading.Lock()

    def signature(self):
        files = kb_files(self.course) if self.kind == "kb" else note_files(self.course)
        return tuple((str(p), p.stat().st_mtime) for p in files)

    def ensure(self):
        sig = self.signature()
        with self.lock:
            if sig == self.sig:
                return
            docs = []
            for p, _ in sig:
                docs += chunk_cards(Path(p)) if self.kind == "kb" else chunk_note(Path(p))
            self.docs = docs
            self.tf = [Counter(tokens(d["title"] + " " + d["title"] + " " + d.get("boost", "") + d["text"])) for d in docs]
            self.len = [sum(c.values()) for c in self.tf]
            self.avg = sum(self.len) / max(1, len(self.len))
            df = Counter()
            for c in self.tf:
                df.update(c.keys())
            n = len(docs)
            self.idf = {t: math.log(1 + (n - d + 0.5) / (d + 0.5)) for t, d in df.items()}
            self.sig = sig
            self.files = len(sig)

    def search(self, query, k=6, budget=7000, exclude_exam=False):
        self.ensure()
        q = set(tokens(query))
        k1, b = 1.2, 0.75
        scored = []
        for i, c in enumerate(self.tf):
            d = self.docs[i]
            if exclude_exam and (EXAM_FILE.search(d["file"]) or EXAM_HEAD.search(d["title"])):
                continue
            s = 0.0
            for t in q:
                f = c.get(t)
                if f:
                    s += self.idf[t] * f * (k1 + 1) / (f + k1 * (1 - b + b * self.len[i] / self.avg))
            if s > 0:
                scored.append((s, i))
        scored.sort(reverse=True)
        hits, used = [], 0
        for s, i in scored:
            if len(hits) >= k:
                break
            d = self.docs[i]
            if hits and used + len(d["text"]) > budget:
                continue
            hits.append({**d, "score": round(s, 1)})
            used += len(d["text"])
        return hits


INDEX = {c: Index(c) for c in COURSES}
KBINDEX = {c: Index(c, "kb") for c in COURSES}


def search(course, query, source, exclude_exam, k=None, budget=None):
    """source: 'kb' (cards), 'notes' (vault notes) or 'both' (cards first, then a little of the notes)."""
    k, budget = k or CFG["top_k"], budget or CFG["budget_chars"]
    has_kb = bool(kb_files(course))
    if source == "kb" and has_kb:
        return KBINDEX[course].search(query, k, budget)
    if source == "both" and has_kb:
        cards = KBINDEX[course].search(query, max(1, k - 2), int(budget * 0.7))
        used = sum(len(h["text"]) for h in cards)
        notes = INDEX[course].search(query, 2, max(1500, budget - used), exclude_exam)
        return cards + notes
    return INDEX[course].search(query, k, budget, exclude_exam)


# ------------------------------------------------------------------ course sheet and calculator
_sheets = {}


def sheet(course):
    """kb/<course>/SHEET.txt (not a card file: .txt is not indexed). Cached until the file changes."""
    p = KB / course / "SHEET.txt"
    try:
        mt = p.stat().st_mtime
    except FileNotFoundError:
        return ""
    if _sheets.get(course, (None,))[0] != mt:
        _sheets[course] = (mt, p.read_text(encoding="utf-8", errors="replace").strip())
    return _sheets[course][1]


_M = math
CALC_ENV = {k: getattr(_M, k) for k in ["sqrt", "exp", "log", "log10", "log2", "sin", "cos", "tan", "asin", "acos",
                                         "atan", "atan2", "sinh", "cosh", "tanh", "pi", "floor", "ceil", "e", "inf"]}
CALC_ENV.update(abs=abs, round=round, min=min, max=max, hypot=_M.hypot,
                sind=lambda x: _M.sin(_M.radians(x)), cosd=lambda x: _M.cos(_M.radians(x)),
                tand=lambda x: _M.tan(_M.radians(x)), asind=lambda x: _M.degrees(_M.asin(x)),
                acosd=lambda x: _M.degrees(_M.acos(x)), atand=lambda x: _M.degrees(_M.atan(x)),
                deg2rad=_M.radians, rad2deg=_M.degrees, db10=lambda x: 10 * _M.log10(x),
                db20=lambda x: 20 * _M.log10(x), sum=lambda *a: sum(a), mean=lambda *a: sum(a) / len(a))


def _cx(name):
    """math.<name> for real arguments in its domain, cmath.<name> otherwise (as MATLAB: sqrt(-4) = 2j)."""
    import cmath
    rf, cf = getattr(_M, name), getattr(cmath, name)

    def f(x):
        if isinstance(x, complex):
            return cf(x)
        try:
            return rf(x)
        except ValueError:
            return cf(x)
    return f


CALC_ENV.update({k: _cx(k) for k in ["sqrt", "exp", "log", "log10", "sin", "cos", "tan", "sinh", "cosh", "tanh"]})
CALC_ENV.update(j=1j, i=1j, real=lambda z: complex(z).real, imag=lambda z: complex(z).imag,
                conj=lambda z: complex(z).conjugate(), angle=lambda z: _M.atan2(complex(z).imag, complex(z).real),
                angled=lambda z: _M.degrees(_M.atan2(complex(z).imag, complex(z).real)))
CALC_TOOL = [{"type": "function", "function": {
    "name": "calc",
    "description": "Evaluate numeric MATLAB-style expressions (real or complex scalars: write 1j or 0.4+0.4j; "
                   "real imag abs angle (rad) angled (deg) conj). Values you name stay defined for later calls on "
                   "the same question. Operators + - * / ^, functions sqrt exp "
                   "log (natural) log10 log2 sin cos tan (radians) sind cosd tand (degrees) asin acos atan atan2 "
                   "sinh cosh tanh abs hypot min max round floor ceil, constants pi e. Separate several steps with ';' "
                   "and name intermediate values, e.g. 'w = 2*pi*500; A = 0.161*200/1.2; Lp = 75 + 10*log10(4/A)'. "
                   "Returns every value.",
    "parameters": {"type": "object", "properties": {"expr": {"type": "string"}}, "required": ["expr"]}}}]


def matlab_lines(log):
    """The calculator steps as MATLAB lines: one statement per line, comments kept, steps that failed left out."""
    out = []
    for x in log:
        failed = {r.split(": error")[0].strip() for r in x["result"].split("\n") if ": error" in r}
        for line in str(x["expr"]).split("\n"):
            code, _, com = line.partition("%")
            for st in [t.strip() for t in code.split(";") if t.strip()]:
                rhs = re.sub(r"^[A-Za-z_]\w*\s*=(?!=)\s*", "", st)
                if st not in failed and rhs not in failed and st not in out:
                    out.append(st)
            if com.strip() and not code.strip():
                out.append("% " + com.strip())
    return out


def calc(expr, env=None):
    """Evaluate ';'-separated steps. Pass the same dict as env to keep named values between calls."""
    env = dict(CALC_ENV) if env is None else env
    if "pi" not in env:
        env.update(CALC_ENV)
    out = []
    expr = "\n".join(l.split("%")[0] for l in str(expr).split("\n"))     # MATLAB comments are not steps
    for part in [x.strip() for x in expr.replace("\n", ";").split(";") if x.strip()]:
        name = None
        m = re.match(r"^([A-Za-z_]\w*)\s*=(?!=)\s*(.+)$", part)
        if m:
            name, part = m.group(1), m.group(2)
        py = (part.replace(".^", "**").replace("^", "**").replace(".*", "*").replace("./", "/")
              .replace("\u00d7", "*").replace("\u2212", "-"))
        py = re.sub(r"(?<![\w.])((?:\d+(?:\.\d*)?|\.\d+)(?:[eE][-+]?\d+)?)(?=pi\b|sqrt|\()", r"\1*", py)  # 2pi -> 2*pi
        names = set(re.findall(r"[A-Za-z_]\w*", re.sub(r"\d+(\.\d*)?[eE][-+]?\d+", "0", py)))
        bad = names - set(env)
        if bad or "__" in py or len(py) > 400:
            out.append(f"{part}: error, unknown name(s) {sorted(bad)}" + ("; calc does numbers only: no text, "
                       "string() or disp(); every value assigned is printed anyway" if
                       ('"' in part or "'" in part or bad & {"string", "disp", "num2str", "fprintf", "sprintf"})
                       else "") if bad else f"{part}: error, not allowed")
            continue
        try:
            v = eval(py, {"__builtins__": {}}, env)   # names are checked against the whitelist above
            if isinstance(v, bool) or not isinstance(v, (int, float, complex)):
                raise ValueError("not a number (no lists needed: every named value is already printed above)")
            if isinstance(v, complex) and abs(v.imag) <= 1e-12 * max(1.0, abs(v.real)):
                v = v.real
            if name:
                env[name] = v
            if isinstance(v, complex):
                txt = (f"{v.real:.6g} {'+' if v.imag >= 0 else '-'} {abs(v.imag):.6g}j  (abs {abs(v):.6g}, "
                       f"angle {_M.degrees(_M.atan2(v.imag, v.real)):.4g} deg)")
            else:
                txt = f"{v:.6g}"
            out.append(f"{name + ' = ' if name else ''}{txt}")
        except Exception as ex:
            out.append(f"{part}: error {ex}")
    return "\n".join(out) or "error: empty expression"


def run_tool(call, env=None):
    try:
        args = json.loads(call["function"].get("arguments") or "{}")
        expr = args.get("expr", "") if isinstance(args, dict) else str(args)
    except Exception:
        expr = call["function"].get("arguments", "")
    return expr, calc(expr, env) if call["function"].get("name") == "calc" else "error: unknown tool"


def complete(req):
    """Non-streaming request with the calculator loop. Returns (text, usage totals, finish_reason, tool log)."""
    req = json.loads(json.dumps(req))
    toks, log, finish, said = 0, [], None, []     # said: text written before each calculator call
    cenv = dict(CALC_ENV)                           # named calculator values live for the whole question
    for _ in range(int(CFG["max_tool_rounds"]) + 1):
        with urllib.request.urlopen(urllib.request.Request(
                CFG["lmstudio"] + "/v1/chat/completions", json.dumps(req).encode("utf-8"),
                {"Content-Type": "application/json"}), timeout=3600) as r:
            out = json.load(r)
        toks += (out.get("usage") or {}).get("completion_tokens") or 0
        ch = out["choices"][0]
        msg, finish = ch["message"], ch.get("finish_reason")
        calls = msg.get("tool_calls") or []
        if not calls:
            return join_said(said, msg.get("content")), toks, finish, log
        if (msg.get("content") or "").strip():
            said.append(TOOL_TEXT.sub("", msg["content"]).strip())
        req["messages"].append({"role": "assistant", "content": msg.get("content") or "", "tool_calls": calls})
        for c in calls:
            expr, res = run_tool(c, cenv)
            log.append({"expr": expr, "result": res})
            req["messages"].append({"role": "tool", "tool_call_id": c.get("id", ""), "content": res})
        if len(log) >= 3 * int(CFG["max_tool_rounds"]):
            req.pop("tools", None)
    req.pop("tools", None)                          # out of rounds: one last answer without the tool
    req["messages"].append({"role": "user", "content": FINAL_NUDGE})
    with urllib.request.urlopen(urllib.request.Request(
            CFG["lmstudio"] + "/v1/chat/completions", json.dumps(req).encode("utf-8"),
            {"Content-Type": "application/json"}), timeout=3600) as r:
        out = json.load(r)
    toks += (out.get("usage") or {}).get("completion_tokens") or 0
    return join_said(said, TOOL_TEXT.sub("", out["choices"][0]["message"].get("content") or "")), toks, "toolloop", log


def join_said(said, last):
    """The whole answer: what came before the calculator calls, then the final message."""
    text = "\n\n".join(t for t in said + [(last or "").strip()] if t)
    # an explanation sometimes ends in a filler line "Answer: The explanation above covers ..."; MC "Answer: C" stays
    return re.sub(r"\n+[ \t]*\**Answer\**[ \t]*:[ \t*]*(?![ \t*]|\(?[A-D]\b)[^\n]*\s*$", "", text)


# ------------------------------------------------------------------ LM Studio
def lms_bin():
    for p in (shutil.which("lms"), Path.home() / ".lmstudio" / "bin" / "lms"):
        if p and Path(p).exists():
            return str(p)
    return None


_ensure_lock = threading.Lock()


def lm_get(path, timeout=5):
    with urllib.request.urlopen(CFG["lmstudio"] + path, timeout=timeout) as r:
        return json.load(r)


def loaded_models():
    lms = lms_bin()
    if not lms:
        return None
    try:
        out = subprocess.run([lms, "ps", "--json"], capture_output=True, text=True, timeout=30).stdout
        # only models on THIS machine: LM Studio silently hands a request for a model that is not loaded to any
        # loaded model, including one on another machine over LM Link
        return [m.get("identifier") for m in json.loads(out or "[]") if not m.get("deviceIdentifier")]
    except Exception:
        return None


_llama = {"proc": None}


def start_llama_server():
    """Start llama.cpp's llama-server with the configured model and wait until it answers. Returns "" or an error."""
    exe, model = Path(CFG["llama_server"]).expanduser(), Path(CFG["model_path"]).expanduser()
    if not exe.is_file() or not model.is_file():
        return f"llama-server or model file missing: {exe}, {model} (config llama_server, model_path)"
    if _llama["proc"] and _llama["proc"].poll() is None:
        _llama["proc"].terminate()
    u = urlparse(CFG["lmstudio"])
    cmd = [str(exe), "-m", str(model), "--alias", CFG["model"], "-c", str(CFG["context"]),
           "-np", str(CFG["parallel"]), "-ngl", str(CFG["gpu_layers"]), "--host", u.hostname or "127.0.0.1",
           "--port", str(u.port or 8080)] + [str(a) for a in CFG["llama_args"]]
    logf = Path.home() / ".local" / "state" / "studychat"
    logf.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ)      # the release archives keep their libraries next to the binary
    env["LD_LIBRARY_PATH"] = ":".join(x for x in (str(exe.parent), "/opt/cuda/lib64", env.get("LD_LIBRARY_PATH")) if x)
    with open(logf / "llama-server.log", "w") as out:
        _llama["proc"] = subprocess.Popen(cmd, cwd=exe.parent, env=env, stdout=out, stderr=subprocess.STDOUT)
    for _ in range(300):
        if _llama["proc"].poll() is not None:
            tail = (logf / "llama-server.log").read_text(errors="replace")[-400:]
            return f"llama-server stopped while loading: {tail}"
        try:
            lm_get("/health", timeout=2)
            return ""
        except Exception:
            time.sleep(1)
    return "llama-server did not answer within 5 min"


def stop_llama_server():
    if _llama["proc"] and _llama["proc"].poll() is None:
        _llama["proc"].terminate()
        try:
            _llama["proc"].wait(15)
        except subprocess.TimeoutExpired:
            _llama["proc"].kill()


def ensure_lmstudio(load=True):
    """Start the LM Studio server and load the configured model if needed. Returns a status dict."""
    with _ensure_lock:
        st = {"server": False, "model": CFG["model"], "loaded": False, "note": ""}
        if CFG["backend"] in ("openai", "llamacpp"):
            try:
                lm_get("/v1/models"); st["server"] = st["loaded"] = True
            except Exception as e:
                st["note"] = f"no model server at {CFG['lmstudio']}: {e}"
                if CFG["backend"] == "llamacpp" and load:
                    st["note"] = start_llama_server()
                    st["server"] = st["loaded"] = not st["note"]
            return st
        lms = lms_bin()
        try:
            lm_get("/v1/models"); st["server"] = True
        except Exception:
            if lms:
                subprocess.run([lms, "server", "start"], capture_output=True, timeout=60)
                try:
                    lm_get("/v1/models", timeout=10); st["server"] = True
                except Exception as e:
                    st["note"] = f"LM Studio server did not start: {e}"
            else:
                st["note"] = "lms not found: install LM Studio"
        if not st["server"]:
            return st
        ids = loaded_models() or []
        st["loaded"] = CFG["model"] in ids
        if not st["loaded"] and load and lms:
            cmd = [lms, "load", CFG["model_key"], "-y", "--identifier", CFG["model"], "-c", str(CFG["context"]),
                   "--gpu", str(CFG["gpu"]), "--parallel", str(CFG["parallel"])] + list(CFG["extra_load_args"])
            r = subprocess.run(cmd, capture_output=True, text=True, timeout=600)
            st["loaded"] = CFG["model"] in (loaded_models() or [])
            if not st["loaded"]:
                st["note"] = "lms load failed: " + (r.stdout + r.stderr).strip()[-400:]
        return st


# ------------------------------------------------------------------ prompting
def build_messages(body):
    course = body.get("course") or "34840"
    if course not in COURSES:
        raise ValueError(f"unknown course {course}")
    msgs = [m for m in body.get("messages", []) if m.get("role") in ("user", "assistant") and m.get("content")]
    if not msgs or msgs[-1]["role"] != "user":
        raise ValueError("the last message must be the user's question")
    msgs = msgs[-9:]
    question = msgs[-1]["content"]
    use_notes = body.get("retrieval", True)
    # the sheet is ~8k tokens: it needs a context of at least ~14k (config "context"), else it is left out
    use_sheet = (bool(body.get("sheet", CFG["sheet"])) and bool(sheet(course))
                 and int(CFG["context"]) >= 14000 + len(sheet(course)) // 3 - 6500)
    use_tools = bool(body.get("tools", CFG["tools"]))
    hits = []
    system = BASE_PROMPT + " " + COURSES[course]["prompt"]
    if use_tools:
        system += TOOLS_PROMPT
    if use_notes:
        prev = next((m["content"] for m in reversed(msgs[:-1]) if m["role"] == "user"), "")
        k, budget = ((CFG["top_k_with_sheet"], CFG["budget_chars_with_sheet"]) if use_sheet else (None, None))
        hits = search(course, question + " " + prev, body.get("source") or CFG["source"], bool(body.get("exclude_exam")),
                      k, budget)
        system += NOTES_PROMPT
        if hits:
            notes = "\n\n".join(f"[{i + 1}] {h['title']}\n{h['text']}" for i, h in enumerate(hits))
            msgs = msgs[:-1] + [{"role": "user", "content": f"Course notes:\n\n{notes}\n\n---\nQuestion: {question}"}]
    if use_tools:   # a calculation or multiple choice gets the step-by-step recipe, a "why" question the oral style
        suffix = pick_suffix(question)
        msgs = msgs[:-1] + [dict(msgs[-1], content=msgs[-1]["content"] + suffix)]
    if use_sheet:
        system += SHEET_PROMPT + "\n\nCourse reference sheet:\n\n" + sheet(course)
    think = bool(body.get("think", False))
    req = {"model": CFG["model"], "messages": [{"role": "system", "content": system}] + msgs,
           "temperature": float(body.get("temperature", CFG["temperature"])),
           "max_tokens": CFG["max_tokens_think"] if think else CFG["max_tokens_plain"]}
    if not think:
        req["reasoning_effort"] = "none"
    elif CFG["reasoning_effort_think"]:
        req["reasoning_effort"] = CFG["reasoning_effort_think"]
    req.update(CFG["extra_request"])
    if use_tools:
        req["tools"] = CALC_TOOL
    return req, hits


def public_hits(hits):
    return [{"n": i + 1, "title": h["title"], "score": h["score"], "text": h["text"], "kind": h.get("kind", "note")}
            for i, h in enumerate(hits)]


# ------------------------------------------------------------------ HTTP
class Handler(http.server.BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, fmt, *args):
        sys.stderr.write("%s %s\n" % (time.strftime("%H:%M:%S"), fmt % args))

    def send_json(self, obj, code=200):
        data = json.dumps(obj).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        u = urlparse(self.path)
        if u.path in ("/", "/index.html"):
            return self.static(HERE / "chat.html")
        if u.path.startswith("/vendor/"):
            p = (HERE / u.path.lstrip("/")).resolve()
            if HERE / "vendor" in p.parents and p.is_file():
                return self.static(p)
        if u.path == "/api/status":
            st = ensure_lmstudio(load=False)
            st["courses"] = [{"code": c, "name": v["name"]} for c, v in COURSES.items()]
            st["config"] = {k: CFG[k] for k in ("backend", "model", "model_key", "gpu", "context")}
            return self.send_json(st)
        if u.path == "/api/find":
            q = parse_qs(u.query)
            course = q.get("course", ["34840"])[0]
            if course not in COURSES:
                return self.send_json({"error": "unknown course"}, 400)
            hits = search(course, q.get("q", [""])[0], q.get("source", [CFG["source"]])[0], False, int(q.get("k", [8])[0]), 20000)
            return self.send_json({"hits": public_hits(hits)})
        self.send_error(404)

    def static(self, path):
        data = path.read_bytes()
        ctype = {".html": "text/html; charset=utf-8", ".js": "text/javascript", ".css": "text/css",
                 ".woff2": "font/woff2"}.get(path.suffix, "application/octet-stream")
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-cache" if path.suffix == ".html" else "max-age=86400")
        self.end_headers()
        self.wfile.write(data)

    def read_body(self):
        n = int(self.headers.get("Content-Length", 0))
        return json.loads(self.rfile.read(n) or b"{}")

    def do_POST(self):
        u = urlparse(self.path)
        if u.path not in ("/api/chat", "/api/ask"):
            return self.send_error(404)
        try:
            body = self.read_body()
            req, hits = build_messages(body)
        except Exception as e:
            return self.send_json({"error": str(e)}, 400)
        st = ensure_lmstudio(load=True)
        if not st["loaded"]:
            return self.send_json({"error": "model not loaded: " + st.get("note", "")}, 503)
        if u.path == "/api/ask":
            return self.ask(req, hits)
        return self.stream(req, hits)

    def upstream(self, req):
        return urllib.request.urlopen(urllib.request.Request(
            CFG["lmstudio"] + "/v1/chat/completions", json.dumps(req).encode("utf-8"),
            {"Content-Type": "application/json"}), timeout=3600)

    def ask(self, req, hits):
        t0 = time.time()
        try:
            text, toks, finish, log = complete(req)
        except urllib.error.HTTPError as e:
            return self.send_json({"error": f"LM Studio {e.code}: {e.read()[:300].decode(errors='replace')}"}, 502)
        self.send_json({"answer": text, "sources": public_hits(hits), "calc": log,
                        "seconds": round(time.time() - t0, 1), "completion_tokens": toks, "finish_reason": finish})

    def stream(self, req, hits):
        req = dict(req, stream=True, stream_options={"include_usage": True})
        self.send_response(200)
        self.send_header("Content-Type", "text/event-stream; charset=utf-8")
        self.send_header("Cache-Control", "no-cache")
        self.send_header("Connection", "close")
        self.end_headers()
        self.close_connection = True

        def emit(obj):
            self.wfile.write(b"data: " + json.dumps(obj).encode() + b"\n\n")
            self.wfile.flush()

        t0, finish, toks, rtoks, ncalls = time.time(), None, 0, 0, 0
        cenv = dict(CALC_ENV)
        try:
            emit({"type": "sources", "sources": public_hits(hits)})
            for rnd in range(int(CFG["max_tool_rounds"]) + 2):
                if rnd > int(CFG["max_tool_rounds"]):
                    req.pop("tools", None)
                    req["messages"].append({"role": "user", "content": FINAL_NUDGE})
                content, calls, usage = "", {}, {}
                with self.upstream(req) as r:
                    for raw in r:
                        line = raw.decode("utf-8", errors="replace").strip()
                        if not line.startswith("data:") or line == "data: [DONE]":
                            continue
                        ev = json.loads(line[5:])
                        if ev.get("usage"):
                            usage = ev["usage"]
                        for ch in ev.get("choices", []):
                            d = ch.get("delta", {})
                            if d.get("reasoning_content"):
                                emit({"type": "think", "t": d["reasoning_content"]})
                            if d.get("content"):
                                content += d["content"]
                                emit({"type": "text", "t": d["content"]})
                            for tc in d.get("tool_calls") or []:
                                c = calls.setdefault(tc.get("index", 0), {"id": "", "type": "function",
                                                                         "function": {"name": "", "arguments": ""}})
                                c["id"] = tc.get("id") or c["id"]
                                f = tc.get("function") or {}
                                c["function"]["name"] += f.get("name") or ""
                                c["function"]["arguments"] += f.get("arguments") or ""
                            finish = ch.get("finish_reason") or finish
                toks += usage.get("completion_tokens") or 0
                rtoks += (usage.get("completion_tokens_details") or {}).get("reasoning_tokens") or 0
                if not calls:
                    break
                calls = [calls[i] for i in sorted(calls)]
                req["messages"].append({"role": "assistant", "content": content, "tool_calls": calls})
                for c in calls:
                    expr, res = run_tool(c, cenv)
                    ncalls += 1
                    emit({"type": "tool", "expr": expr, "result": res})
                    req["messages"].append({"role": "tool", "tool_call_id": c["id"], "content": res})
            emit({"type": "done", "seconds": round(time.time() - t0, 1), "finish_reason": finish,
                  "completion_tokens": toks, "reasoning_tokens": rtoks, "calc_calls": ncalls})
        except (BrokenPipeError, ConnectionResetError):
            pass  # the page pressed Stop; closing the upstream connection stops the generation
        except Exception as e:
            try:
                emit({"type": "error", "error": str(e)})
            except Exception:
                pass


# ------------------------------------------------------------------ questions written in Obsidian
# Write `?? your question` in a note (more lines may follow, e.g. the options of a multiple-choice question),
# then press Enter twice. The block is replaced by a callout and the answer is written into it.
#   ??62755 ...   another course than the note's folder     ??+ ...  thinking on     ??- ...  without the notes
OBSIDIAN = REPO / "Obsidian"
Q_LINE = re.compile(r"^\?\?([+-]*)(\d{5})?[ \t]+(\S.*)$")
_seen = {}
_queue_lock = threading.Lock()


def watched_notes():
    for root in CFG["watch"]:
        base = OBSIDIAN / root
        if not base.exists():
            continue
        for dirpath, dirnames, filenames in os.walk(base):
            dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS and not d.startswith(".")]
            for f in filenames:
                if f.endswith(".md"):
                    yield Path(dirpath) / f


def guess_course(question):
    """The course whose knowledge cards use the question's words most: each word votes with its share of cards
    per course. On the eval sets: 62755 52/52, 34870 40/40, 34840 108/118 (the two acoustics courses overlap)."""
    score = dict.fromkeys(COURSES, 0.0)
    df = {}
    for c in COURSES:
        if kb_files(c):
            KBINDEX[c].ensure()
            df[c] = (Counter(t for card in KBINDEX[c].tf for t in card), max(1, len(KBINDEX[c].tf)))
    for t in set(tokens(question)):
        if len(t) < 3 or not re.search(r"[a-z]", t):
            continue
        p = {c: df[c][0].get(t, 0) / df[c][1] for c in df}
        tot = sum(p.values())
        for c in p:
            score[c] += p[c] / tot if tot else 0.0
    best = max(score, key=score.get)
    return best if score[best] > 0 else CFG["default_course"]


def course_of(path, explicit, question=""):
    if explicit in COURSES:
        return explicit
    rel = path.relative_to(OBSIDIAN).parts
    for part in rel:
        code = part[:5]
        if code in COURSES:
            return code
    return guess_course(question) if question else CFG["default_course"]


def find_questions(text):
    """Complete `??` blocks: the ?? line plus following non-empty lines, followed by a blank line."""
    lines = text.split("\n")
    out, i = [], 0
    while i < len(lines):
        m = Q_LINE.match(lines[i])
        if m:
            j = i + 1
            while j < len(lines) and lines[j].strip():
                j += 1
            if j < len(lines) - 1 or (j < len(lines) and text.endswith("\n\n")):   # a blank line follows: finished
                out.append((i, j, m.group(1), m.group(2), "\n".join([m.group(3)] + lines[i + 1:j]).strip()))
            i = j
        i += 1
    return out


def wikilink(title):
    note, _, head = title.partition(" › ")
    head = re.sub(r"[\[\]|#^]", "", head).strip()
    label = re.sub(r"[*$`]", "", head or note)
    label = label if len(label) <= 48 else label[:46] + "…"
    return f"[[{note}#{head}|{label}]]" if head else f"[[{note}]]"


def write_note(path, old, new):
    """Replace exactly one occurrence of `old`; skip if the note changed so that it is gone."""
    text = path.read_text(encoding="utf-8")
    if text.count(old) != 1:
        return False
    tmp = path.with_name("." + path.name + ".studychat")
    tmp.write_text(text.replace(old, new), encoding="utf-8")
    os.replace(tmp, path)
    return True


def answer_in_note(path, block_text, flags, explicit, question):
    course = course_of(path, explicit, question)
    guessed = explicit not in COURSES and not any(part[:5] in COURSES for part in path.relative_to(OBSIDIAN).parts)
    think, notes = "+" in flags, "-" not in flags
    tag = f"%%sc{int(time.time() * 1000) % 10**9}%%"
    head = question.split("\n")[0]
    head = head if len(head) <= 90 else head[:88] + "…"
    q_rest = question.split("\n")[1:]
    pending = "\n".join([f"> [!question]+ {head}"] + [f"> {l}" for l in q_rest] + [f"> *answering…* {tag}"])
    if not write_note(path, block_text, pending):
        return
    t0 = time.time()
    try:
        st = ensure_lmstudio(load=True)
        if not st["loaded"]:
            raise RuntimeError("model not loaded: " + st.get("note", ""))
        req, hits = build_messages({"course": course, "think": think, "retrieval": notes,
                                    "messages": [{"role": "user", "content": question}]})
        answer, _, finish, log = complete(req)
        answer = answer or "*(no answer: try `??+` or ask again)*"
        if finish == "length":
            answer += "\n\n*(ran out of room before finishing)*"
        foot = (f"*{course}" + (" (guessed from the question, `??<code>` picks another)" if guessed else "")
                + f" · {time.time() - t0:.0f} s" + (" · thinking" if think else "")
                + (f" · {len(log)} calc" if log else "") + "*")
        if hits:
            foot += " · " + " · ".join(("card: " + h["title"].split(" › ")[-1][:48]) if h.get("kind") == "card"
                                       else wikilink(h["title"]) for h in hits[:5])
        body = answer.split("\n") + [""]
        if log:                                      # the same steps as lines to paste into MATLAB
            body += ["> [!example]+ MATLAB", "> ```matlab", *[f"> {l}" for l in matlab_lines(log)], "> ```", ""]
        if log:                                      # the calculator steps, folded, so the numbers can be checked
            body += [f"> [!calc]- Calculator ({len(log)} step{'s' if len(log) > 1 else ''})"]
            for x in log:
                body += ["> ```", *[f"> {l}" for l in (">> " + x["expr"]).split("\n")],
                         *[f"> {l}" for l in x["result"].split("\n")], "> ```"]
            body += [""]
        body += [foot]
    except Exception as e:
        body = [f"*Study Chat could not answer: {e}*"]
    final = "\n".join([f"> [!question]+ {head}"] + [f"> {l}" for l in q_rest] + [">"] + [f"> {l}" if l else ">" for l in body])
    if not write_note(path, pending, final):
        sys.stderr.write(f"note changed, answer not written: {path}\n")


def watch_loop():
    first = True
    while True:
        try:
            now = time.time()
            for p in watched_notes():
                try:
                    mt = p.stat().st_mtime
                except FileNotFoundError:
                    continue
                if _seen.get(p) == mt:
                    continue
                if first:                       # existing ?? lines from before the start are left alone
                    _seen[p] = mt; continue
                if now - mt < 1.5:              # still being typed or saved
                    continue
                _seen[p] = mt
                text = p.read_text(encoding="utf-8", errors="replace")
                if "??" not in text:
                    continue
                lines = text.split("\n")
                for i, j, flags, explicit, question in find_questions(text):
                    block = "\n".join(lines[i:j])
                    with _queue_lock:            # one question at a time
                        answer_in_note(p, block, flags, explicit, question)
                    _seen[p] = p.stat().st_mtime
            first = False
        except Exception as e:
            sys.stderr.write(f"watch: {e}\n")
        time.sleep(2)


class Server(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True


def main():
    load_config()
    if "--check" in sys.argv:
        for c, ix in INDEX.items():
            t0 = time.time(); ix.ensure()
            print(f"{c}: {len(ix.docs)} sections from {ix.files} notes ({time.time() - t0:.2f} s)")
            kb = KBINDEX[c]; kb.ensure()
            print(f"{c}: {len(kb.docs)} knowledge cards from {kb.files} files")
        return
    for ix in INDEX.values():
        ix.ensure()
    threading.Thread(target=ensure_lmstudio, daemon=True).start()   # warm up: load the model in the background
    threading.Thread(target=watch_loop, daemon=True).start()        # `??` questions written in Obsidian
    srv = Server(("127.0.0.1", int(CFG["port"])), Handler)
    print(f"Study Chat on http://127.0.0.1:{CFG['port']}  (model {CFG['model']}, config {CONFIG_FILE})", flush=True)
    import signal
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))     # so that llama-server is stopped with the service
    try:
        srv.serve_forever()
    finally:
        stop_llama_server()


if __name__ == "__main__":
    main()
