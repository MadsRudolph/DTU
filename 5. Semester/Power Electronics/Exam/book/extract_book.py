#!/usr/bin/env python3
"""Extract Rashid, Power Electronics 4th ed. (PDF) into searchable page data.

Writes, next to this script:
  book_pages.json  one record per PDF page (pdf, printed, chapter, section, text)
  book_index.json  TOC, examples, problem blocks, figure/table captions
  text/chNN.txt    plain text per chapter with "=== p. N ===" markers
                   (front.txt, appA.txt..., answers.txt, index.txt for the rest)

Needs poppler's pdftotext. Usage:
  python3 extract_book.py [path/to/book.pdf]
"""
import json
import re
import subprocess
import sys
import unicodedata
from pathlib import Path

HERE = Path(__file__).resolve().parent
DEFAULT_PDF = (HERE / "../../../../Obsidian/Courses/62755 Power Electronics/Literature/"
               "power-electronics-devices-circuits-and-applications-4th-ed-9780133125900-"
               "0273769081-9780273769088-0133125904_compress.pdf").resolve()
TOC_PDF_PAGES = range(5, 18)   # "Contents" pages in the PDF


def pdftotext(pdf, first, last, layout=False):
    args = ["pdftotext", "-f", str(first), "-l", str(last), "-enc", "UTF-8"]
    if layout:
        args.append("-layout")
    out = subprocess.run(args + [str(pdf), "-"], capture_output=True, check=True).stdout
    return out.decode("utf-8", "replace").split("\f")


def norm(s):
    s = unicodedata.normalize("NFKC", s)            # ligatures, math italic letters
    s = s.replace("", "").replace("−", "-").replace("\t", " ")
    # drop control / private-use characters (the TOC has stray BEL characters), keep newlines
    s = "".join(c for c in s if c == "\n" or unicodedata.category(c) not in ("Cc", "Co", "Cf"))
    return s


FOOTER = re.compile(r"^\s*[A-Z0-9]{3}_RASH\w*\.indd\s+(\d+)\s+.*$", re.M)


def clean_page(raw):
    """Return (display text, printed page from the footer or None)."""
    m = FOOTER.search(raw)
    printed = int(m.group(1)) if m else None
    txt = FOOTER.sub("", raw)
    txt = norm(txt)
    txt = re.sub(r"[ ]{2,}", " ", txt)
    txt = re.sub(r"\n\s*\n\s*\n+", "\n\n", txt).strip()
    return txt, printed


def search_text(display):
    """One line, hyphenation at line ends joined, whitespace collapsed."""
    t = re.sub(r"(\w)-\n\s*(\w)", r"\1\2", display)
    t = re.sub(r"\s+", " ", t)
    return t.strip()


# ---------------------------------------------------------------- TOC
def parse_toc(pdf):
    lines = []
    for pg in pdftotext(pdf, TOC_PDF_PAGES.start, TOC_PDF_PAGES.stop - 1, layout=True):
        for ln in pg.splitlines():
            ln = norm(ln).rstrip()
            if not ln.strip() or FOOTER.match(ln) or re.match(r"^\s*(\d+\s+)?Contents(\s+\d+)?\s*$", ln):
                continue
            lines.append(ln.strip())
    chapters, entries = [], []
    cur = None
    pend = None
    re_ch = re.compile(r"^(?:PART\s+\w+\s+.*?\s+\d+\s*)?Chapter\s+(\d+)\s+(.+?)\s+(\d+)$")
    re_app = re.compile(r"^(Appendix\s+([A-F])|Bibliography|Answers to Selected Problems|Index)\s*(.*?)\s+(\d+)$")
    re_sec = re.compile(r"^(\d+\.\d+(?:\.\d+)?)\s+(.+?)\s+(\d+)$")
    re_sec_open = re.compile(r"^(\d+\.\d+(?:\.\d+)?)\s+(.+)$")
    re_misc = re.compile(r"^(Summary|References|Review Questions|Problems)\s+(\d+)$")
    for ln in lines:
        if pend:
            ln2 = pend + " " + ln
            pend = None
            m = re_sec.match(ln2)
            if m:
                entries.append({"num": m.group(1), "title": m.group(2), "printed": int(m.group(3)), "ch": cur["id"]})
                continue
        if ln.startswith("PART ") and "Chapter" not in ln:
            continue
        m = re_ch.match(ln)
        if m:
            cur = {"id": f"ch{int(m.group(1)):02d}", "num": m.group(1), "title": m.group(3 - 1),
                   "label": f"Ch {m.group(1)} {m.group(2)}", "printed": int(m.group(3))}
            chapters.append(cur)
            continue
        m = re_app.match(ln)
        if m:
            if m.group(2):
                cid, label, title = f"app{m.group(2)}", f"App {m.group(2)} {m.group(3)}", m.group(3)
            else:
                cid = {"Bibliography": "biblio", "Answers to Selected Problems": "answers", "Index": "index"}[m.group(1)]
                label = title = m.group(1)
            cur = {"id": cid, "num": m.group(2) or "", "title": title, "label": label, "printed": int(m.group(4))}
            chapters.append(cur)
            continue
        if cur is None:
            continue
        m = re_misc.match(ln)
        if m:
            entries.append({"num": "", "title": m.group(1), "printed": int(m.group(2)), "ch": cur["id"]})
            continue
        m = re_sec.match(ln)
        if m:
            entries.append({"num": m.group(1), "title": m.group(2), "printed": int(m.group(3)), "ch": cur["id"]})
            continue
        if re_sec_open.match(ln):
            pend = ln
    # fix a few TOC typos where the printed number goes backwards inside a chapter
    for e in entries:
        e["title"] = re.sub(r"\s+", " ", e["title"]).strip()
    return chapters, entries


# ---------------------------------------------------------------- main
def main():
    pdf = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_PDF
    if not pdf.exists():
        sys.exit(f"PDF not found: {pdf}")
    raw_pages = pdftotext(pdf, 1, 100000)
    if raw_pages and not raw_pages[-1].strip():
        raw_pages = raw_pages[:-1]
    n = len(raw_pages)
    print(f"{n} pages")

    chapters, entries = parse_toc(pdf)
    print(f"TOC: {len(chapters)} chapters/appendices, {len(entries)} entries")

    pages = []
    for i, raw in enumerate(raw_pages, start=1):
        disp, printed = clean_page(raw)
        if printed is None:
            printed = i - 1 if i >= 2 else None    # offset: printed = pdf - 1
        pages.append({"pdf": i, "printed": printed, "text": disp})

    # chapter + section per page (by printed page; front matter before ch 1)
    ch_sorted = sorted(chapters, key=lambda c: c["printed"])
    first_body = ch_sorted[0]["printed"]
    chap_by_id = {c["id"]: c for c in chapters}
    for p in pages:
        pr = p["printed"]
        ch = None
        if pr is not None and p["pdf"] > 16:
            for c in ch_sorted:
                if c["printed"] <= pr:
                    ch = c
        p["chapter"] = ch["id"] if ch else "front"
        sec = ""
        if ch:
            for e in entries:
                if e["ch"] == ch["id"] and e["printed"] <= pr:
                    sec = (e["num"] + " " + e["title"]).strip()
        p["section"] = sec

    # refine the section by the headings printed on each page. The TOC only knows where a
    # section starts; a page can begin in one section and start another lower down.
    sec_titles = {e["num"]: e["title"] for e in entries if e["num"]}
    keyn = lambda num: tuple(int(x) for x in num.split("."))
    simp = lambda t: re.sub(r"[^a-z]", "", t.lower())[:12]
    re_head = re.compile(r"^(\d+\.\d+(?:\.\d+)?)\s+(\S[^\n]{2,})$", re.M)
    state = {}
    for p in pages:
        ch = p["chapter"]
        if not ch.startswith("ch"):
            continue
        chn = int(ch[2:])
        lines = p["text"].split("\n")
        # running head on odd pages: "6.3 Principle of Operation 309" (section + page number)
        running = None
        for ln in lines[:2]:
            m = re.match(r"^(\d+\.\d+(?:\.\d+)?)\s+(.+?)\s+\d+$", ln.strip())
            if m and m.group(1) in sec_titles and simp(m.group(2)) == simp(sec_titles[m.group(1)]):
                running = m.group(1)
        before = state.get(ch)
        heads = []
        for i, ln in enumerate(lines):
            ln = ln.strip()
            if i < 2 and running and ln.startswith(running + " ") and re.search(r"\s\d+$", ln):
                continue                                   # the running head itself
            m = re_head.match(ln)
            if not m:
                continue
            num = m.group(1)
            if num in sec_titles and int(num.split(".")[0]) == chn and simp(m.group(2)) == simp(sec_titles[num]):
                cur = state.get(ch)
                if cur is None or keyn(num) > keyn(cur):    # headings only move forward
                    heads.append((i, num))
                    state[ch] = num
        if heads and heads[0][0] <= 2:
            top = heads[0][1]
        else:
            top = before or running or (heads[0][1] if heads else None)
        if top:
            p["section"] = f"{top} {sec_titles[top]}"
        elif not p["section"]:
            p["section"] = "Chapter opening"

    # end-of-chapter blocks (Summary/References/Review Questions/Problems) from the TOC
    blocks = []
    for c in chapters:
        ce = [e for e in entries if e["ch"] == c["id"]]
        nxt = [x["printed"] for x in ch_sorted if x["printed"] > c["printed"]]
        end = (min(nxt) - 1) if nxt else pages[-1]["printed"]
        for e in ce:
            if e["title"] == "Problems":
                blocks.append({"ch": c["id"], "printed_from": e["printed"], "printed_to": end})
    for p in pages:
        p["problems"] = any(b["ch"] == p["chapter"] and b["printed_from"] <= (p["printed"] or -1) <= b["printed_to"]
                            for b in blocks)
        if p["problems"]:
            p["section"] = "Problems"
    for b in blocks:
        b["pdf_from"] = b["printed_from"] + 1
        b["pdf_to"] = b["printed_to"] + 1

    # Examples, figures, tables
    examples, figures = [], []
    seen_ex = set()
    re_ex = re.compile(r"^Example\s+(\d+\.\d+)\s*(.*)$", re.M)
    re_fig = re.compile(r"^(Figure|Table)\s+(P?\d+\.\d+|[A-F]\.\d+)\b\s*(.*)$", re.M)
    for p in pages:
        if p["chapter"] in ("answers", "index"):
            continue
        p["examples"] = []
        for m in re_ex.finditer(p["text"]):
            num, title = m.group(1), m.group(2).strip()
            if not title:
                after = p["text"][m.end():].lstrip("\n").split("\n", 1)[0].strip()
                title = after
            kind = "pspice" if num in seen_ex else "example"
            if num not in seen_ex:
                # titles can wrap onto the next line
                nxt = p["text"][m.end():].lstrip("\n").split("\n", 1)[0].strip()
                if nxt and (title.endswith((" a", " an", " the", " with", " of", " and", " for", "-"))
                            or (len(nxt) < 60 and not nxt.endswith(".") and len(title) > 40 and nxt[0].isupper())):
                    title = (title + " " + nxt).replace("- ", "-")
                seen_ex.add(num)
                examples.append({"num": num, "title": title, "pdf": p["pdf"], "printed": p["printed"], "ch": p["chapter"]})
            else:
                examples.append({"num": num, "title": title + " (PSpice)", "pdf": p["pdf"], "printed": p["printed"],
                                 "ch": p["chapter"], "kind": kind})
            p["examples"].append(num)
        p["figures"] = []
        for m in re_fig.finditer(p["text"]):
            kind, num, cap = m.group(1), m.group(2), m.group(3).strip()
            # skip running text such as "Figure 1.10 shows the ..."
            if cap and cap[0].islower():
                continue
            if re.match(r"^(shows|gives|is|are|summarizes|lists)\b", cap):
                continue
            if not cap:
                nxt = p["text"][m.end():].lstrip("\n").split("\n", 1)[0].strip()
                if nxt and nxt[0].isupper() and len(nxt) < 120 and not re.match(r"^(Figure|Table)\s", nxt):
                    cap = nxt
            figures.append({"kind": kind, "num": num, "caption": cap[:140], "pdf": p["pdf"],
                            "printed": p["printed"], "ch": p["chapter"]})
            p["figures"].append(f"{kind} {num}")
    # one entry per figure number (first caption occurrence with a caption wins)
    best = {}
    for f in figures:
        k = (f["kind"], f["num"])
        if k not in best or (not best[k]["caption"] and f["caption"]):
            best[k] = f
    figures = sorted(best.values(), key=lambda f: (f["pdf"], f["kind"]))

    for p in pages:
        p["search"] = search_text(p["text"])

    # TOC with pdf pages
    toc = []
    for c in chapters:
        toc.append({"id": c["id"], "label": c["label"], "title": c["title"], "printed": c["printed"],
                    "pdf": c["printed"] + 1,
                    "sections": [{"num": e["num"], "title": e["title"], "printed": e["printed"], "pdf": e["printed"] + 1}
                                 for e in entries if e["ch"] == c["id"]]})

    (HERE / "book_pages.json").write_text(json.dumps(
        [{k: p[k] for k in ("pdf", "printed", "chapter", "section", "problems", "examples", "figures", "text")
          if k in p} for p in pages], ensure_ascii=False))
    (HERE / "book_index.json").write_text(json.dumps(
        {"pdf_file": pdf.name, "pdf_path": str(pdf), "offset_note": "printed page = pdf page - 1",
         "toc": toc, "examples": examples, "problems": blocks, "figures": figures}, ensure_ascii=False, indent=1))

    tdir = HERE / "text"
    tdir.mkdir(exist_ok=True)
    groups = {}
    for p in pages:
        groups.setdefault(p["chapter"], []).append(p)
    for cid, ps in groups.items():
        c = chap_by_id.get(cid)
        head = f"# {c['label']}  (printed p. {c['printed']})\n" if c else "# Front matter\n"
        body = "".join(f"\n=== p. {p['printed']} (pdf {p['pdf']}) | {p['section']} ===\n{p['text']}\n" for p in ps)
        (tdir / f"{cid}.txt").write_text(head + body)

    # compact data for the HTML
    data = {
        "pdf": str(pdf),
        "chapters": [{"id": c["id"], "label": c["label"]} for c in chapters],
        "toc": toc,
        "examples": [e for e in examples if e.get("kind") != "pspice"],
        "problems": blocks,
        "figures": figures,
        "pages": [[p["pdf"], p["printed"], p["chapter"], p["section"], int(p["problems"]),
                   p.get("examples", []), p.get("figures", []), p["text"]] for p in pages],
    }
    import os
    from urllib.parse import quote
    rel = os.path.relpath(pdf, HERE)
    data["pdf_url"] = quote(rel.replace(os.sep, "/"))          # relative: works on both PCs (~/DTU)
    js = "window.BOOK=" + json.dumps(data, ensure_ascii=False, separators=(",", ":")) + ";"
    js = js.replace("</", "<\\/")
    tpl = (HERE / "book-search.src.html").read_text()
    assert "/*BOOK_DATA*/" in tpl
    out = tpl.replace("/*BOOK_DATA*/", js)
    (HERE / "book-search.html").write_text(out)
    print(f"book-search.html {len(out.encode()) / 1e6:.1f} MB, PDF link {data['pdf_url'][:60]}...")
    print(f"examples {len([e for e in examples if e.get('kind') != 'pspice'])}, figures/tables {len(figures)}, "
          f"problem blocks {len(blocks)}")


if __name__ == "__main__":
    main()
