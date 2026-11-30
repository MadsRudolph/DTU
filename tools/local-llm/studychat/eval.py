#!/usr/bin/env python3
"""Score the Study Chat server on multiple-choice questions, per course and per setup.

    python3 eval.py --course 34840 --set official            # the 45 official 34840 MC questions
    python3 eval.py --course 62755 --configs plain full      # made-up questions (default set)
    python3 eval.py --course all --set madeup --port 8792

Questions: ../eval/<course>.json, a list of {"id", "set": "official"|"madeup", "q", "ans"}.
Talks to the running server (/api/ask) exactly as MATLAB `ask` and the Obsidian `??` route do. The search hides
the MC banks, the worked old exams and every section headed as an exam question (exclude_exam).
Results: eval_results/<course>.json (resumable; delete a config's entry to rerun it). Prints a table.
Another model: put it in the server's config.json, restart the server and add --tag <name>; its results then go
to eval_results/<name>/ and the first model's results stay as they are.
"""
import argparse
import json
import re
import time
import urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
QDIR = HERE.parent / "eval"
OUT = HERE / "eval_results"
CONFIGS = {
    "plain": {"retrieval": False, "sheet": False, "tools": False},          # the model alone
    "tools": {"retrieval": False, "sheet": False, "tools": True},           # + calculator
    "kb": {"retrieval": True, "source": "kb", "sheet": False, "tools": False},
    "sheet_tools": {"retrieval": False, "sheet": True, "tools": True},      # the laptop's best setup
    "full": {"retrieval": True, "source": "both", "sheet": True, "tools": True},   # the server default
    "kb_sheet_tools": {"retrieval": True, "source": "kb", "sheet": True, "tools": True},
}


def letter(text):
    m = re.findall(r"Answer\s*[:=]\s*\**\s*\(?([A-D])\b", text or "")
    if m:
        return m[-1]
    m = re.findall(r"\b(?:option|answer is)\s*\**\(?([A-D])\)?\b", text or "", re.I)
    return m[-1] if m else "?"


NUM = re.compile(r"[-+]?(?:\d+(?:\.\d*)?|\.\d+)(?:\s*(?:[eE]|\\times\s*10\^|[x×·]\s*10\^)\s*\{?\s*([-+−]?\d+)\s*\}?)?")


def numbers(text):
    """Every number in an answer, with 1.2e-3, 1.2 \\times 10^{-3} and 1.2 × 10^-3 read as one value."""
    out = []
    for m in NUM.finditer((text or "").replace(",", "")):
        mant = re.match(r"[-+]?(?:\d+(?:\.\d*)?|\.\d+)", m.group(0)).group(0)
        try:
            v = float(mant) * (10 ** int(m.group(1).replace("−", "-")) if m.group(1) else 1)
        except (ValueError, OverflowError):
            continue
        out.append(v)
    return out


def num_score(answer, nums):
    """How many key values appear in the answer (relative tol; a unit-prefix factor 1e±3/1e±6 is accepted)."""
    # score what the answer concludes, not the working: the text after the last "Final answer" that is followed
    # by numbers (else all of it)
    answer = answer or ""
    for m in reversed(list(re.finditer(r"final answer", answer, flags=re.I))):
        if numbers(answer[m.end():]):
            answer = answer[m.end():]
            break
    vals = numbers(answer)
    hit = 0
    for k in nums:
        ref, tol = float(k["value"]), float(k.get("tol", 0.02))
        if any(abs(abs(v) * f - abs(ref)) <= tol * abs(ref) + 1e-12 for v in vals for f in (1, 1e3, 1e-3, 1e6, 1e-6)):
            hit += 1
    return hit


def ask(port, course, q, cfg):
    body = {"course": course, "exclude_exam": True, "think": False,
            "messages": [{"role": "user", "content": q}], **cfg}
    t0 = time.time()
    with urllib.request.urlopen(urllib.request.Request(f"http://127.0.0.1:{port}/api/ask", json.dumps(body).encode(),
                                                       {"Content-Type": "application/json"}), timeout=3600) as r:
        d = json.load(r)
    if d.get("error"):
        raise RuntimeError(d["error"])
    return {"got": letter(d.get("answer")), "full_answer": d.get("answer") or "", "seconds": round(time.time() - t0, 1), "tokens": d.get("completion_tokens"),
            "finish": d.get("finish_reason"), "calc": len(d.get("calc") or []),
            "sources": [s["title"] for s in d.get("sources", [])], "answer": (d.get("answer") or "")[-700:]}


def table(course, res, qs, configs):
    print(f"\n{course}: {len(qs)} questions")
    print("config            score    mean s  no answer")
    for c in configs:
        rs = [res.get(c, {}).get(q["id"]) for q in qs]
        rs = [r for r in rs if r]
        if not rs:
            continue
        if "of" in rs[0]:        # numeric items: values found / values asked, and items fully right
            found, asked = sum(r.get("found", 0) for r in rs), sum(r["of"] for r in rs)
            secs = [r["seconds"] for r in rs if "seconds" in r]
            print(f"{c:16s} {found:3d}/{asked:<4d} values, {sum(r.get('found', 0) == r['of'] for r in rs)}/{len(rs)} "
                  f"items all right, {sum(secs) / max(1, len(secs)):.0f} s")
            continue
        ok = sum(r["got"] == r["key"] for r in rs)
        secs = [r["seconds"] for r in rs if "seconds" in r]
        print(f"{c:16s} {ok:3d}/{len(rs):<4d} {sum(secs) / max(1, len(secs)):7.0f}  {sum(r['got'] in '?!' for r in rs):5d}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--course", default="34840", help="34840, 62755, 34870 or all")
    ap.add_argument("--set", default="madeup", help="official, madeup or all")
    ap.add_argument("--configs", nargs="*", default=["plain", "full"])
    ap.add_argument("--port", type=int, default=8791)
    ap.add_argument("--only-table", action="store_true")
    ap.add_argument("--ids", nargs="*", help="only these question ids")
    ap.add_argument("--rescore", action="store_true", help="numeric sets: score the stored answers again")
    ap.add_argument("--rerun", action="store_true", help="forget earlier results of these configs on this set first")
    ap.add_argument("--tag", default="", help="keep the results in eval_results/<tag>/ (one tag per model)")
    a = ap.parse_args()
    global OUT
    if a.tag:
        OUT = OUT / a.tag
    OUT.mkdir(parents=True, exist_ok=True)
    courses = ["34840", "62755", "34870"] if a.course == "all" else [a.course]
    for course in courses:
        qf = QDIR / (f"{course}_exam.json" if a.set == "exam" else f"{course}.json")
        if not qf.exists():
            print(f"{course}: no question file {qf}")
            continue
        qs = [q for q in json.loads(qf.read_text()) if a.set in ("all", "exam") or q["set"] == a.set]
        if a.ids:
            qs = [q for q in qs if q["id"] in a.ids]
        out = OUT / (f"{course}_exam.json" if a.set == "exam" else f"{course}.json")
        res = json.loads(out.read_text()) if out.exists() else {}
        if a.rescore:
            byid = {q["id"]: q for q in qs}
            for c in a.configs:
                for i, r in res.get(c, {}).items():
                    if i in byid and "nums" in byid[i] and "answer" in r:
                        r["found"] = num_score(r["answer"], byid[i]["nums"])
                        r["got"] = f"{r['found']}/{r['of']}"
            out.write_text(json.dumps(res, indent=1, ensure_ascii=False))
        if a.rerun and not a.only_table:
            for c in a.configs:
                for q in qs:
                    res.get(c, {}).pop(q["id"], None)
        if not a.only_table:
            jobs = [(c, q) for c in a.configs for q in qs if q["id"] not in res.get(c, {})]
            print(f"{course}: {len(qs)} questions, configs {a.configs}, {len(jobs)} runs to do", flush=True)
            for c, q in jobs:
                try:
                    r = ask(a.port, course, q["q"], CONFIGS[c])
                except Exception as e:
                    r = {"got": "!", "error": str(e)[:300]}
                full = r.pop("full_answer", "")
                if "nums" in q:
                    r.update(found=num_score(full, q["nums"]) if r["got"] != "!" else 0, of=len(q["nums"]),
                             key=[k["value"] for k in q["nums"]], answer=full)
                    r["got"] = f"{r['found']}/{r['of']}"
                    ok = r["found"] == r["of"]
                else:
                    r["key"] = q["ans"]
                    ok = r["got"] == q["ans"]
                res.setdefault(c, {})[q["id"]] = r
                out.write_text(json.dumps(res, indent=1, ensure_ascii=False))
                print(f"{course} {c:15s} {q['id']:10s} {r['got']} (key {r['key']}) {'OK ' if ok else 'BAD'} "
                      f"{r.get('seconds', '')} s {r.get('tokens', '')} tok {r.get('calc', '')} calc {r.get('error', '')}",
                      flush=True)
        table(course, res, qs, a.configs)


if __name__ == "__main__":
    main()
