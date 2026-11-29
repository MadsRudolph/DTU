#!/usr/bin/env python3
"""System D listening tests -> courses/34870/listening_data.js (window.LISTEN).

Reads, from the labs repo (never modified):
  Labs/Project/Final design/listening-test/results_2026-11-18/listening_results_2026-11-18.csv         test 1
  Labs/Project/Final design/listening-test/results_2026-11-26/listening_results_2026-11-26.csv         test 2
  Labs/Project/Final design/listening-test/results_2026-11-26_test3/listening_results_2026-11-26_test3.csv  test 3
  Labs/Project/Final design/lab-day/data/2026-11-12/S_3.mat  (+ 2026-11-10/S.mat for the frequency axis)

Output:
  tests      per test: label, date, the three Part B woofer gains (MiniDSP Out 1, dB), Part C status
  listeners  1L/1M/1R/2L/..., test, group member (0/1), experience. No names.
  r          every numeric rating as [listener index, part, item, condition, attribute, score]
             (best_sample / preferred carry their choice in the condition column, score 0; free-text comments are dropped)
  resp       the anechoic S_3 run split into its two channels, so the browser can scale the woofer live:
             fn (Hz), wr/wi = woofer channel (re, im), tr/ti = mid + tweeter channel with the second DSP
             high-pass biquad divided out (as analyze_all.py --est does), all at Out 1 = -5.8 dB, Rp 8.2 ohm.
  check      the estimated-response numbers from est_all.txt recomputed here (for the JS self-test)

The response maths is the --est block of analyze_all.py, copied as it stands. Needs numpy + scipy:
  ~/.local/share/video-venv/bin/python3 tools/export_listening.py
"""
import csv, json, pathlib
import numpy as np
import scipy.io as sio

ROOT = pathlib.Path(__file__).resolve().parents[2]
LT = ROOT / "Electroacoustics/Labs/Project/Final design/listening-test"
LD = ROOT / "Electroacoustics/Labs/Project/Final design/lab-day/data"
OUT = ROOT / "Study Bench/courses/34870/listening_data.js"

TESTS = [
    (1, LT / "results_2026-11-18/listening_results_2026-11-18.csv", "Test 1 · 18 Nov", {"L": -7.8, "D": -5.8, "H": -3.8}),
    (2, LT / "results_2026-11-26/listening_results_2026-11-26.csv", "Test 2 · 26 Nov am", {"L": -7.8, "D": -5.8, "H": -3.8}),
    (3, LT / "results_2026-11-26_test3/listening_results_2026-11-26_test3.csv", "Test 3 · 26 Nov pm", {"L": -11.6, "D": -5.8, "H": 0.0}),
]
FMIN = 120          # Hz; below the chamber is not valid, and the smoothing window at 150 Hz only reaches down to ~134 Hz

tests, listeners, rows = [], [], []
for t, path, label, gains in TESTS:
    data = list(csv.DictReader(open(path, encoding="utf-8")))
    tests.append({"id": t, "label": label, "date": data[0]["date"], "gains": gains})
    order = sorted({r["listener"] for r in data}, key=lambda k: "LMR".index(k[-1]))
    for k in order:
        r0 = next(x for x in data if x["listener"] == k)
        listeners.append({"id": k, "test": t, "seat": k[-1], "gm": int(r0["group_member"] == "yes"), "exp": r0["experience"]})
    for r in data:
        if r["attribute"] == "comment" or r["part"] not in "ABC":
            continue
        li = next(i for i, l in enumerate(listeners) if l["id"] == r["listener"])
        if r["attribute"] in ("best_sample", "preferred"):
            rows.append([li, r["part"], r["item"], r["condition"], r["attribute"], 0])
        else:
            sc = float(r["score"])
            rows.append([li, r["part"], r["item"], r["condition"], r["attribute"], int(sc) if sc == int(sc) else sc])

# ---- anechoic response (analyze_all.py --est) ----
fn = sio.loadmat(LD / "2026-11-10/S.mat", squeeze_me=True)["fn"].astype(float)
m = sio.loadmat(LD / "2026-11-12/S_3.mat", squeeze_me=True)
ch = [np.interp(fn, m["fn"], m["H"][:, k].real) + 1j * np.interp(fn, m["fn"], m["H"][:, k].imag) for k in (0, 1)]
c = [0.985071534815898, -1.970143069631796, 0.985071534815898, 1.969920198141118, -0.970365941122475]
z1 = np.exp(-1j * 2 * np.pi * fn / 96000)
BQ2 = ((c[0] + c[1] * z1 + c[2] * z1 ** 2) / (1 - c[3] * z1 - c[4] * z1 ** 2)) ** 2
BQ2[fn < 150] = 1
w3, t3 = ch[0], ch[1] / BQ2

# numbers for the browser's self-test, same maths as the script
lf = np.log2(fn)
sm = lambda x: np.array([np.nanmean(x[np.abs(lf - q) <= 1 / 12]) for q in lf])
resp = lambda g: sm(20 * np.log10(np.abs(w3 * 10 ** ((g + 5.8) / 20) + t3)))
band = lambda lo, hi: (fn >= lo) & (fn <= hi)
REF = np.median(resp(-5.8)[band(150, 15000)])
check = {}
for g in (-11.6, -7.8, -5.8, -3.8, -2.9, 0.0):
    y = resp(g) - REF
    mid = np.median(y[band(500, 2000)])
    check[str(g)] = [round(float(np.median(y[band(150, 300)]) - mid), 2), round(float(np.median(y[band(300, 500)]) - mid), 2),
                     round(float(np.ptp(y[band(150, 15000)])), 2)]

k = fn >= FMIN
sig = lambda a: [float(f"{x:.5g}") for x in a]
resp_out = {"fn": [int(x) for x in fn[k]], "wr": sig(w3[k].real), "wi": sig(w3[k].imag), "tr": sig(t3[k].real), "ti": sig(t3[k].imag)}

head = ("// System D listening tests 1-3 (IEC listening room, 18 and 26 Nov 2026) and the anechoic S_3 run (12 Nov).\n"
        "// Generated by Study Bench/tools/export_listening.py from the three listening_results CSVs and lab-day/data/2026-11-12/S_3.mat.\n"
        "// r rows: [listener, part, item, condition, attribute, score]; best_sample/preferred carry the choice in 'condition'.\n"
        "// resp: woofer channel w and mid+tweeter channel t (complex), Out 1 = -5.8 dB, Rp 8.2 ohm; check: [150-300, 300-500, spread] per gain.\n")
OUT.write_text(head + "window.LISTEN = " + json.dumps({"tests": tests, "listeners": listeners, "r": rows, "resp": resp_out, "check": check}, separators=(",", ":")) + ";\n")
print(OUT, OUT.stat().st_size // 1024, "KB;", len(rows), "ratings,", len(listeners), "listeners,", int(k.sum()), "response points")
for g, v in check.items():
    print(f"  {float(g):+6.1f} dB  150-300 {v[0]:+5.1f}  300-500 {v[1]:+5.1f}  spread {v[2]:5.1f}")
