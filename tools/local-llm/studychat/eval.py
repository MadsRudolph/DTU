#!/usr/bin/env python3
"""Score the local model on the official 34840 multiple-choice questions (MC Bank, Part A).

    python3 eval.py                         every config in CONFIGS, all 45 questions
    python3 eval.py --only notes --years 2024 --workers 2

Talks to the running Study Chat server (/api/ask). For a fair test the note search hides the
MC bank, the worked old exams and every section headed as an exam question (exclude_exam).
Writes results to eval_results.json next to this file and prints a table.
"""
import argparse
import json
import re
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
MC = HERE.parents[2] / "Obsidian/Courses/34840 Fundamentals of Acoustics and Noise Control/Exam Prep/MC Bank - 34840.md"
CONFIGS = {
    "plain": {"retrieval": False, "think": False},
    "notes": {"retrieval": True, "source": "notes", "think": False},
    "kb": {"retrieval": True, "source": "kb", "think": False},
    "both": {"retrieval": True, "source": "both", "think": False},
    "both+think": {"retrieval": True, "source": "both", "think": True},
}


def questions():
    t = MC.read_text().split("## Part B")[0]
    out = []
    for qid, body, key in re.findall(r"#### (\d{4} Q\d+) — [^\n]*\n(.*?)\n> \[!success\]- Answer\n> \*\*([A-D])\.", t, re.S):
        body = re.sub(r"\*\*([A-D])\)\*\*", r"\1)", body.strip())
        out.append({"id": qid, "q": body, "key": key})
    return out


def ask(port, q, cfg):
    body = {"course": "34840", "exclude_exam": True, "messages": [{"role": "user", "content": q}], **cfg}
    t0 = time.time()
    with urllib.request.urlopen(urllib.request.Request(f"http://127.0.0.1:{port}/api/ask", json.dumps(body).encode(),
                                                       {"Content-Type": "application/json"}), timeout=3600) as r:
        d = json.load(r)
    m = re.findall(r"Answer:\s*\**\s*\(?([A-D])\b", d.get("answer", ""))
    return {"got": m[-1] if m else "?", "seconds": round(time.time() - t0, 1), "tokens": d.get("completion_tokens"),
            "finish": d.get("finish_reason"), "sources": [s["title"] for s in d.get("sources", [])],
            "answer": d.get("answer", "")[-600:]}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", nargs="*", default=list(CONFIGS))
    ap.add_argument("--years", nargs="*", default=["2022", "2023", "2024"])
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--port", type=int, default=8791)
    ap.add_argument("--out", default=str(HERE / "eval_results.json"))
    a = ap.parse_args()
    qs = [q for q in questions() if q["id"][:4] in a.years]
    out = Path(a.out)
    res = json.loads(out.read_text()) if out.exists() else {}
    jobs = [(c, q) for c in a.only for q in qs if q["id"] not in res.get(c, {})]
    print(f"{len(qs)} questions, configs {a.only}, {len(jobs)} runs to do", flush=True)

    def run(job):
        c, q = job
        try:
            r = ask(a.port, q["q"], CONFIGS[c])
        except Exception as e:
            r = {"got": "!", "error": str(e)}
        r["key"] = q["key"]
        res.setdefault(c, {})[q["id"]] = r
        out.write_text(json.dumps(res, indent=1))
        print(f"{c:12s} {q['id']}: {r['got']} (key {q['key']}) {'OK ' if r['got'] == q['key'] else 'BAD'} "
              f"{r.get('seconds', '')} s {r.get('tokens', '')} tok", flush=True)

    with ThreadPoolExecutor(a.workers) as ex:
        list(ex.map(run, jobs))
    print("\nconfig        score   mean s   no answer")
    for c in a.only:
        rs = [res.get(c, {}).get(q["id"]) for q in qs]
        rs = [r for r in rs if r]
        ok = sum(r["got"] == r["key"] for r in rs)
        secs = [r["seconds"] for r in rs if "seconds" in r]
        print(f"{c:12s} {ok:3d}/{len(rs):<3d} {sum(secs) / max(1, len(secs)):7.0f}   {sum(r['got'] in '?!' for r in rs)}")


if __name__ == "__main__":
    main()
