#!/usr/bin/env python3
"""Build the offline 34870 oral mock exam: mock/index.html (one file, no internet, no libraries).

    python3 build_mock.py            # rebuild index.html from the vault notes
    python3 build_mock.py --test     # rebuild and check the parse (counts, no leftover LaTeX)

Sources (the single source of truth, edit those, then rebuild):
    Obsidian/Courses/34870 Electroacoustics/Exam Prep/Oral Question Bank.md     questions + model answers
    Obsidian/Courses/34870 Electroacoustics/Exam Prep/Oral Topics/NN - *.md     opener, story arc, board figure
The LaTeX in the notes is turned into plain Unicode text here, so the page needs no math renderer.
"""
import html, json, pathlib, re, sys

HERE = pathlib.Path(__file__).resolve().parent
VAULT = HERE.parents[3] / "Obsidian/Courses/34870 Electroacoustics/Exam Prep"
BANK = VAULT / "Oral Question Bank.md"
TOPICS = VAULT / "Oral Topics"
TEMPLATE = HERE / "template.html"
OUT = HERE / "index.html"

GREEK = {"alpha": "α", "beta": "β", "gamma": "γ", "delta": "δ", "Delta": "Δ", "varepsilon": "ε", "epsilon": "ε",
         "theta": "θ", "lambda": "λ", "mu": "µ", "pi": "π", "rho": "ρ", "sigma": "σ", "tau": "τ", "varphi": "φ",
         "phi": "φ", "omega": "ω", "Omega": "Ω", "eta": "η", "infty": "∞"}
SYMS = {r"\approx": "≈", r"\to": "→", r"\leftrightarrow": "↔", r"\Rightarrow": "⇒", r"\parallel": "∥", r"\cdot": "·",
        r"\times": "×", r"\pm": "±", r"\ll": "≪", r"\gg": "≫", r"\lesssim": "≲", r"\gtrsim": "≳", r"\le": "≤", r"\ge": "≥",
        r"\sum": "Σ", r"\oint": "∮", r"\int": "∫", r"\partial": "∂", r"\circ": "°", r"\ldots": "…", r"\dots": "…",
        r"\,": " ", r"\;": " ", r"\!": "", r"\quad": "  ", r"\{": "{", r"\}": "}", r"\%": "%"}
SUP = str.maketrans("0123456789+-()n", "⁰¹²³⁴⁵⁶⁷⁸⁹⁺⁻⁽⁾ⁿ")


def group(s, i):
    """Return (content, end) of the {...} group starting at s[i] == '{' (or a single char)."""
    if i < len(s) and s[i] == "{":
        depth, j = 0, i
        while j < len(s):
            depth += {"{": 1, "}": -1}.get(s[j], 0)
            if depth == 0:
                return s[i + 1:j], j + 1
            j += 1
        return s[i + 1:], len(s)
    return (s[i], i + 1) if i < len(s) else ("", i)


def tex(m):
    """LaTeX math -> plain Unicode text with <sub>/<sup> HTML (escaped)."""
    s = m.replace(r"\dfrac", r"\frac").replace(r"\tfrac", r"\frac")
    s = re.sub(r"\\(?:left|right|bigg|big|Big|displaystyle)(?![A-Za-z])", "", s)
    for k in sorted(SYMS, key=len, reverse=True):
        s = re.sub(re.escape(k) + (r"(?![A-Za-z])" if k[1:].isalpha() else ""), lambda _m, v=SYMS[k]: v, s)
    s = re.sub(r"\\(?:mathrm|text|operatorname|mathbf|boldsymbol)\s*\{([^{}]*)\}", r"\1", s)
    for k in sorted(GREEK, key=len, reverse=True):
        s = re.sub(r"\\" + k + r"(?![A-Za-z])", GREEK[k], s)
    out, i = [], 0
    while i < len(s):
        if s.startswith(r"\frac", i):
            a, i = group(s, i + 5)
            b, i = group(s, i)
            a, b = tex(a), tex(b)
            wrap = lambda t: t if re.fullmatch(r"[\wα-ωΑ-Ω·²³√<>/]+", re.sub(r"<[^>]+>", "", t)) else f"({t})"
            out.append(f"{wrap(a)}/{wrap(b)}")
        elif s.startswith(r"\sqrt", i):
            a, i = group(s, i + 5)
            out.append(f"√({tex(a)})")
        elif s[i] in "_^":
            kind = "sub" if s[i] == "_" else "sup"
            a, i = group(s, i + 1)
            out.append(f"<{kind}>{tex(a)}</{kind}>")
        elif s[i] == "\\":
            j = i + 1
            while j < len(s) and s[j].isalpha():
                j += 1
            out.append(s[i + 1:j])
            i = j
        elif s[i] in "{}":
            i += 1
        elif s[i] == "<":
            out.append("&lt;"); i += 1
        elif s[i] == ">":
            out.append("&gt;"); i += 1
        elif s[i] == "&":
            out.append("&amp;"); i += 1
        else:
            out.append(s[i]); i += 1
    return re.sub(r"\s+", " ", "".join(out)).strip()


def bold_marks(s):
    """Swap ** pairs outside math for \x01/\x02 so bold may span math."""
    res, n = [], 0
    for p in re.split(r"(\$\$.+?\$\$|\$.+?\$)", s):
        if p.startswith("$"):
            res.append(p); continue
        def sw(_m):
            nonlocal n
            n += 1
            return "\x01" if n % 2 else "\x02"
        res.append(re.sub(r"\*\*", sw, p))
    return "".join(res)


def md(s):
    """Inline markdown (bold, italics, code, wiki links, math) -> HTML."""
    s = bold_marks(s)
    parts = re.split(r"(\$\$.+?\$\$|\$.+?\$)", s)
    res = []
    for p in parts:
        if p.startswith("$"):
            res.append(f'<span class="m">{tex(p.strip("$"))}</span>')
            continue
        p = html.escape(p, quote=False)
        p = re.sub(r"\[\[([^\]|#]+)(?:#[^\]|]*)?\|([^\]]+)\]\]", r"\2", p)
        p = re.sub(r"\[\[([^\]|#]+)(?:#[^\]]*)?\]\]", r"\1", p)
        p = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"<i>\1</i>", p)
        p = re.sub(r"`([^`]+)`", r"<code>\1</code>", p)
        res.append(p)
    return "".join(res).replace("\x01", "<b>").replace("\x02", "</b>")


def parse_bank():
    txt = BANK.read_text()
    topics = {}
    chunks = re.split(r"^## (Topic \d+|Cross-topic questions)\s*$", txt, flags=re.M)
    cross = []
    for head, body in zip(chunks[1::2], chunks[2::2]):
        body = body.split("\n---")[0]
        if head.startswith("Cross"):
            for b in re.findall(r"^- (.+)$", body, flags=re.M):
                q, _, a = b.partition("** ")
                cross.append({"q": md(q.strip("* ")), "a": md(a), "kind": "X", "tag": ""})
            continue
        n = int(head.split()[1])
        title = re.search(r"^\*\*(.+?)\*\*\s*$", body, flags=re.M).group(1)
        qs = []
        for m in re.finditer(r"^\*\*([EF])(\d+)\. (.+?)\*\*(.*?)\n\*Answer:\*\s*(.+?)(?=\n\n|\Z)", body, flags=re.M | re.S):
            qs.append({"kind": m.group(1), "id": f"{n}{m.group(1)}{m.group(2)}", "q": md(m.group(3)),
                       "tag": md(m.group(4).strip()), "a": md(m.group(5).strip())})
        topics[n] = {"title": md(title), "qs": qs}
    return topics, cross


def parse_topic_pages(topics):
    for p in sorted(TOPICS.glob("[0-9][0-9] - *.md")):
        n = int(p.name[:2])
        t = p.read_text()
        opener = re.search(r"\[!abstract\] Opening line\n> (.+?)\n\n", t, flags=re.S)
        arc = re.search(r"## 5-minute story arc\n(.+?)\n\n##", t, flags=re.S)
        draw = re.search(r"## Draw this at the board\n(.+?)\n", t)
        traps = re.search(r"## Traps\n(.+?)\n\n##", t, flags=re.S)
        topics[n].update({
            "opener": md(opener.group(1).replace("\n> ", " ")) if opener else "",
            "arc": [md(re.sub(r"^\d+\.\s*", "", x)) for x in arc.group(1).strip().split("\n")] if arc else [],
            "draw": md(draw.group(1)) if draw else "",
            "traps": [md(x[2:]) for x in traps.group(1).strip().split("\n") if x.startswith("- ")] if traps else [],
        })


def build():
    topics, cross = parse_bank()
    parse_topic_pages(topics)
    data = {"topics": topics, "cross": cross}
    page = TEMPLATE.read_text().replace("/*DATA*/null", json.dumps(data, ensure_ascii=False))
    OUT.write_text(page)
    return data, page


def test(data, page):
    ok = True
    def chk(cond, msg):
        nonlocal ok
        print(("PASS  " if cond else "FAIL  ") + msg)
        ok &= bool(cond)
    t = data["topics"]
    chk(sorted(t) == list(range(1, 11)), f"10 topics parsed ({sorted(t)})")
    for n, v in sorted(t.items()):
        e = sum(q["kind"] == "E" for q in v["qs"]); f = sum(q["kind"] == "F" for q in v["qs"])
        chk(e >= 3 and f >= 3 and v["opener"] and len(v["arc"]) == 5 and v["draw"] and v["traps"],
            f"topic {n}: {e} examiner + {f} follow-up questions, opener, 5-step arc, board figure, {len(v['traps'])} traps")
    chk(len(data["cross"]) >= 4, f"{len(data['cross'])} cross-topic questions")
    blob = json.dumps(data, ensure_ascii=False)
    left = re.findall(r"\\\\[A-Za-z]+|\$", blob)
    chk(not left, f"no LaTeX left in the data ({sorted(set(left))[:8]})")
    chk("http://" not in page and "https://" not in page, "page loads nothing from the internet")
    import shutil, subprocess
    exe = shutil.which("chromium") or shutil.which("google-chrome-stable") or shutil.which("google-chrome")
    if exe:
        r = subprocess.run([exe, "--headless", "--disable-gpu", "--no-sandbox", "--virtual-time-budget=4000",
                            "--dump-dom", OUT.as_uri() + "#selftest"], capture_output=True, text=True, timeout=90)
        m = re.search(r'data-selftest="([^"]*)"', r.stdout)
        chk(m and m.group(1).startswith("PASS"), f"browser self-test: {m.group(1) if m else 'no result'}")
    else:
        print("SKIP  browser self-test (no chromium)")
    print("ALL PASS" if ok else "FAILED")
    return ok


if __name__ == "__main__":
    d, pg = build()
    print(f"wrote {OUT} ({len(pg)//1024} KB)")
    if "--test" in sys.argv:
        sys.exit(0 if test(d, pg) else 1)
