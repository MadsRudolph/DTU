#!/usr/bin/env python3
"""Recompute every closed-form number quoted in the oral-exam notes (topic pages, Board Derivations,
Question Bank). Measured numbers are checked by ../figures/make_figures.py (figure_numbers.txt).

    ~/.local/share/video-venv/bin/python check_numbers.py      # exits 1 if any check fails
"""
import math, sys
from scipy.special import j1, struve

RHO, C = 1.2, 343.0
fails = 0


def check(name, got, want, tol):
    global fails
    ok = abs(got - want) <= tol
    fails += not ok
    print(f"{'PASS' if ok else 'FAIL'}  {name}: {got:.4g} (quoted {want}, tol {tol})")


# D6 radiation mass, end correction, woofer air mass
a = 0.1055
MA1 = 8 * RHO / (3 * math.pi**2 * a)
check("M_A1 woofer kg/m^4", MA1, 3.1, 0.05)
check("air mass per face g", MA1 * (math.pi * a**2) ** 2 * 1e3, 3.8, 0.05)
check("end correction / a", 8 / (3 * math.pi), 0.85, 0.005)
check("ka = 1 frequency for a = 10.55 cm (Hz)", C / (2 * math.pi * a), 517, 1)
# D10 proximity
r = 0.05
k = 2 * math.pi * 100 / C
check("proximity +dB at 100 Hz, 5 cm", 20 * math.log10(math.sqrt(1 + 1 / (k * r) ** 2)), 20.8, 0.05)
check("proximity corner kHz, 5 cm", C / (2 * math.pi * r) / 1e3, 1.09, 0.005)
# D14 pistonphone
p = 20e-6 * 10 ** (124 / 20)
check("124 dB in Pa", p, 31.7, 0.05)
check("dV/V for 124 dB (x1e-4)", p / (1.4 * 101325) * 1e4, 2.2, 0.05)
# D18/D19 woofer
check("V_AS L from 42.0/22.7", 88 * ((42.0 / 22.7) ** 2 - 1), 213, 1.5)
# D17 efficiency with fitted woofer
Bl, Mmd, RE, SD = 8.283, 0.03668, 5.7, math.pi * a**2
Mms = Mmd + 2 * SD**2 * MA1
check("M_MS g", Mms * 1e3, 44.2, 0.1)
check("efficiency %", RHO / (2 * math.pi * C * RE) * (Bl * SD / Mms) ** 2 * 100, 0.42, 0.01)
# D23 BW2 inverted +3 dB
s = 1j
check("BW2 inverted at fc dB", 20 * math.log10(abs((1 - s**2) / (s**2 + math.sqrt(2) * s + 1))), 3.01, 0.01)
# D24 L-pad, 6 ohm nominal tweeter
def lpad(Rs, Rp, R=6.0):
    Rpar = Rp * R / (Rp + R)
    return 20 * math.log10(Rpar / (Rs + Rpar))
check("L-pad 4.7/3.3 dB", lpad(4.7, 3.3), -10.1, 0.05)
check("L-pad 4.7/8.2 dB", lpad(4.7, 8.2), -7.4, 0.05)
check("L-pad gain from Rp change dB", lpad(4.7, 8.2) - lpad(4.7, 3.3), 2.7, 0.05)
# D26/D27 piston
check("Q at ka = 1", 1 / (1 - j1(2) / 1), 2.36, 0.01)
for ka, want in ((0.1, 2.0),):
    check(f"Q at ka = {ka}", ka**2 / (1 - j1(2 * ka) / ka), want, 0.01)
check("J1 null 3.832: 2J1(v)/v", 2 * j1(3.832) / 3.832, 0.0, 1e-3)
check("-6 dB at 2.215", 20 * math.log10(2 * j1(2.215) / 2.215), -6.0, 0.03)
# D28 edge dips, Lab E circle
a, r = 0.30, 2.44
D = a + math.sqrt(r**2 + a**2) - r
check("path difference m", D, 0.318, 0.001)
check("1st dip Hz", C / D, 1078, 2)
check("2nd dip Hz", 2 * C / D, 2156, 3)
check("baffle step c/(pi W), W = 0.45 m", C / (math.pi * 0.45), 243, 1)
# Lab B kR at 1155 Hz, R = 0.125 m
check("Lab B kR at 1155 Hz", 2 * math.pi * 1155 / C * 0.125, 2.6, 0.05)
# Lab E piston 3 cm at 60 deg: -3 dB and null
import numpy as np
f = np.linspace(500, 20000, 200001)
v = 2 * np.pi * f / C * 0.03 * math.sin(math.radians(60))
Dd = 20 * np.log10(np.abs(2 * j1(v) / v))
check("piston 3 cm 60 deg -3 dB kHz", f[np.argmin(np.abs(Dd + 3))] / 1e3, 3.4, 0.05)
check("piston 3 cm 60 deg null kHz", 3.8317 * C / (2 * math.pi * 0.03 * math.sin(math.radians(60))) / 1e3, 8.1, 0.06)
# radiation network vs exact, max dB error
ka = np.logspace(-2, 1.3, 2000); aa = 0.1; w = ka / aa * C; Zc = RHO * C / (math.pi * aa**2)
Zex = Zc * (1 - j1(2 * ka) / ka + 1j * struve(1, 2 * ka) / ka)
RA1, RA2, CA1 = 0.441 * Zc, Zc, 5.94 * aa**3 / (RHO * C**2)
Zl = 1 / (1 / (1j * w * MA1 * 0.1055 / aa) + 1 / (RA2 + 1 / (1 / RA1 + 1j * w * CA1)))
check("lumped radiation network max error dB", float(np.max(np.abs(20 * np.log10(np.abs(Zl / Zex))))), 1.1, 0.1)
print(f"\n{'ALL PASS' if not fails else str(fails) + ' FAILED'}")
sys.exit(1 if fails else 0)
