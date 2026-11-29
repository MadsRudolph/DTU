#!/usr/bin/env python3
"""Printable PDFs of the 34870 oral-exam notes (the oral allows printed aids only).

    python3 build_print.py           # writes the .tex files here and builds them with ~/.local/bin/tectonic

Outputs (also copied into the vault's Exam Prep folder):
    34870_oral_topics.pdf            the 10 topic pages, one A4 page each, with their key figure
    34870_board_derivations.pdf      Board Derivations.md
    34870_question_bank.pdf          Oral Question Bank.md

The converter only knows the Markdown used in these notes: frontmatter, headings, paragraphs, flat
bullet and numbered lists, callouts, ![[image]] embeds, **bold**, *italic*, `code`, [[wiki|links]],
$math$ and $$display math$$. Mermaid blocks are dropped (they are navigation aids, not content).
"""
import pathlib, re, shutil, subprocess, sys

HERE = pathlib.Path(__file__).resolve().parent
VAULT = HERE.parents[3] / "Obsidian/Courses/34870 Electroacoustics"
PREP = VAULT / "Exam Prep"
IMG = VAULT / "Images/Oral"
TECTONIC = pathlib.Path.home() / ".local/bin/tectonic"

UNI = {"→": r"$\to$", "≈": r"$\approx$", "↔": r"$\leftrightarrow$", "×": r"$\times$", "∥": r"$\parallel$",
       "≪": r"$\ll$", "≫": r"$\gg$", "≤": r"$\le$", "≥": r"$\ge$", "√": r"$\surd$", "±": r"$\pm$", "·": r"$\cdot$",
       "²": r"$^2$", "³": r"$^3$", "⁴": r"$^4$", "⁵": r"$^5$", "⁻": r"$^-$", "₀": r"$_0$", "₁": r"$_1$", "₂": r"$_2$",
       "″": r"$''$", "∮": r"$\oint$", "Σ": r"$\Sigma$", "π": r"$\pi$", "λ": r"$\lambda$", "θ": r"$\theta$",
       "ρ": r"$\rho$", "ω": r"$\omega$", "Δ": r"$\Delta$", "α": r"$\alpha$", "γ": r"$\gamma$", "µ": r"$\mu$", "Ω": r"$\Omega$",
       "–": "--", "—": "---", "…": r"\ldots{}", "°": r"$^\circ$", "−": r"$-$", "∝": r"$\propto$", "∂": r"$\partial$", "≲": r"$\lesssim$", "∞": r"$\infty$"}
ESC = {"\\": r"\textbackslash{}", "&": r"\&", "%": r"\%", "#": r"\#", "_": r"\_", "{": r"\{", "}": r"\}",
       "~": r"\textasciitilde{}", "^": r"\textasciicircum{}"}


def esc(t):
    t = "".join(ESC.get(ch, ch) for ch in t)
    return "".join(UNI.get(ch, ch) for ch in t)


def bold_marks(s):
    """Swap ** pairs outside math/code for \x01 (open) and \x02 (close), so bold may span math."""
    res, n = [], 0
    for p in re.split(r"(\$\$.+?\$\$|\$.+?\$|`[^`]+`)", s):
        if p[:1] in "$`":
            res.append(p); continue
        def sw(_m):
            nonlocal n
            n += 1
            return "\x01" if n % 2 else "\x02"
        res.append(re.sub(r"\*\*", sw, p))
    return "".join(res)


def inline(s):
    s = bold_marks(s)
    out = []
    for p in re.split(r"(\$\$.+?\$\$|\$.+?\$|`[^`]+`)", s):
        if p.startswith("$$"):
            out.append(r"\[" + p[2:-2] + r"\]")
        elif p.startswith("$"):
            out.append(p)
        elif p.startswith("`"):
            out.append(r"\texttt{" + esc(p[1:-1]) + "}")
        else:
            p = re.sub(r"!\[\[[^\]]+\]\]", "", p)
            p = re.sub(r"\[\[([^\]|#]+)(?:#[^\]|]*)?\|([^\]]+)\]\]", r"\2", p)
            p = re.sub(r"\[\[([^\]|#]+)#([^\]]+)\]\]", r"\1 (\2)", p)
            p = re.sub(r"\[\[([^\]|]+)\]\]", r"\1", p)
            it = re.split(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", p)
            out.append("".join(esc(x) if j % 2 == 0 else r"\emph{" + esc(x) + "}" for j, x in enumerate(it)))
    return "".join(out).replace("\x01", r"\textbf{").replace("\x02", "}")


def convert(md, img_width=r"\linewidth", title_level=1):
    md = re.sub(r"\A---\n.*?\n---\n", "", md, flags=re.S)
    md = re.sub(r"```mermaid.*?```\n?", "", md, flags=re.S)
    lines = md.split("\n")
    out, i, env = [], 0, None

    def close():
        nonlocal env
        if env:
            out.append(r"\end{" + env + "}")
            env = None

    while i < len(lines):
        ln = lines[i]
        m = re.match(r"^(#{1,4}) (.+)$", ln)
        if m:
            close()
            lvl = len(m.group(1))
            cmd = {1: r"\topictitle", 2: r"\osec", 3: r"\osubsec", 4: r"\osubsubsec"}[lvl]
            out.append(cmd + "{" + inline(m.group(2)) + "}")
            i += 1
            continue
        m = re.match(r"^> \[!(\w+)\]\s*(.*)$", ln)
        if m:
            close()
            body = []
            i += 1
            while i < len(lines) and lines[i].startswith(">"):
                body.append(lines[i][1:].strip())
                i += 1
            items, para = [], []
            for b in body:
                if re.match(r"^(\d+\.|-) ", b):
                    items.append(inline(re.sub(r"^(\d+\.|-) ", "", b)))
                elif b:
                    para.append(inline(b))
            txt = (r"\textbf{" + inline(m.group(2)) + r"}\ " if m.group(2) else "") + " ".join(para)
            if items:
                txt += r"\begin{enumerate}" + "".join(r"\item " + x for x in items) + r"\end{enumerate}"
            out.append(r"\callout{" + txt + "}")
            continue
        m = re.match(r"^!\[\[([^\]|]+)(?:\|[^\]]*)?\]\]\s*$", ln)
        if m:
            close()
            f = IMG / m.group(1)
            if f.exists():
                out.append(r"\par\smallskip\noindent\includegraphics[width=" + img_width + "]{" + str(f) + r"}\par\smallskip")
            i += 1
            continue
        m = re.match(r"^(\d+)\. (.+)$", ln)
        if m:
            if env != "enumerate":
                close(); out.append(r"\begin{enumerate}"); env = "enumerate"
            out.append(r"\item " + inline(m.group(2)))
            i += 1
            continue
        m = re.match(r"^- (.+)$", ln)
        if m:
            if env != "itemize":
                close(); out.append(r"\begin{itemize}"); env = "itemize"
            out.append(r"\item " + inline(m.group(1)))
            i += 1
            continue
        if re.match(r"^\s{2,}\S", ln) and env:          # continuation line of a list item
            out.append(inline(ln.strip()))
            i += 1
            continue
        if ln.strip() == "---":
            close(); out.append(r"\medskip\hrule\medskip"); i += 1; continue
        if not ln.strip():
            close(); out.append(""); i += 1; continue
        close()
        out.append(inline(ln))
        i += 1
    close()
    return "\n".join(out)


PRE = r"""\documentclass[%(size)s]{extarticle}
\usepackage[a4paper,margin=%(margin)s]{geometry}
\usepackage{fontspec}
\setmainfont{Noto Sans}
\usepackage{amsmath,amssymb,graphicx,xcolor,multicol,enumitem,needspace}
\raggedcolumns
\definecolor{acc}{HTML}{1F4E9C}\definecolor{soft}{HTML}{EEF2F9}\definecolor{grey}{HTML}{555555}
\setlength{\parindent}{0pt}\setlength{\parskip}{3pt}\setlength{\columnsep}{6mm}
\setlist{nosep,leftmargin=13pt,itemsep=1.5pt}
\pagestyle{plain}
\newcommand{\topictitle}[1]{{\Large\bfseries\color{acc}#1\par}\smallskip}
\newcommand{\osec}[1]{\par\needspace{5\baselineskip}\medskip{\large\bfseries\color{acc}#1\par}\smallskip}
\newcommand{\osubsec}[1]{\par\needspace{4\baselineskip}\smallskip{\bfseries\color{acc}#1\par}}
\newcommand{\osubsubsec}[1]{\par{\bfseries #1\par}}
\newcommand{\callout}[1]{\par\noindent\colorbox{soft}{\parbox{\dimexpr\linewidth-2\fboxsep}{#1}}\par\smallskip}
\begin{document}
"""


def topic_pages():
    parts = []
    for p in sorted((PREP / "Oral Topics").glob("[0-9][0-9] - *.md")):
        body = convert(p.read_text(), img_width=r"\linewidth")
        title, _, rest = body.partition("\n")
        rest = re.sub(r"\n(?:See also:.*)$", "", rest.rstrip())          # vault navigation line
        parts.append(title + "\n" + r"\begin{multicols}{2}" + "\n" + rest + "\n" + r"\end{multicols}" + "\n" + r"\clearpage")
    return (PRE % {"size": "9pt", "margin": "10mm"}) + "\n".join(parts) + "\n\\end{document}\n"


def single(name, cols=2, size="9pt"):
    body = convert((PREP / name).read_text())
    title, _, rest = body.partition("\n")
    rest = re.sub(r"\n(?:See also:.*)$", "", rest.rstrip())
    return (PRE % {"size": size, "margin": "11mm"}) + title + "\n" + r"\begin{multicols}{%d}" % cols + "\n" + rest + \
        "\n" + r"\end{multicols}" + "\n\\end{document}\n"


def build(stem, tex):
    (HERE / f"{stem}.tex").write_text(tex)
    r = subprocess.run([str(TECTONIC), "--keep-logs", f"{stem}.tex"], cwd=HERE, capture_output=True, text=True)
    if r.returncode:
        print(r.stdout[-3000:], r.stderr[-3000:])
        sys.exit(f"tectonic failed on {stem}")
    pdf = HERE / f"{stem}.pdf"
    pages = subprocess.run(["pdfinfo", str(pdf)], capture_output=True, text=True).stdout
    n = re.search(r"Pages:\s+(\d+)", pages).group(1)
    shutil.copy(pdf, PREP / pdf.name)
    log = (HERE / f"{stem}.log").read_text(errors="ignore").splitlines()
    warn = [l for l in log if "Missing character" in l]
    over = [l for l in log if l.startswith("Overfull \\hbox") and float(re.search(r"\((\d+\.?\d*)pt", l).group(1)) > 2]
    (HERE / f"{stem}.log").unlink()
    print(f"{pdf.name}: {n} pages, {len(over)} overfull boxes > 2 pt{'' if not warn else f', {len(set(warn))} missing glyphs: ' + str(sorted(set(warn))[:5])}")
    for l in over[:8]: print("   ", l)
    return int(n)


if __name__ == "__main__":
    n = build("34870_oral_topics", topic_pages())
    if n != 10:
        print(f"WARNING: topic set has {n} pages, expected 10 (one per topic)")
    build("34870_board_derivations", single("Board Derivations.md"))
    build("34870_question_bank", single("Oral Question Bank.md"))
