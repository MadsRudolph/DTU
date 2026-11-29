#!/usr/bin/env python3
"""34870 oral exam: the printable figure pack.

    ~/.local/share/video-venv/bin/python make_figures.py

Writes
    png/Fnn_<name>.png                          one figure per file (also copied to the vault Images/Oral/)
    34870_oral_figure_pack.pdf                  every figure, one A4 landscape page each, in topic order
    figure_numbers.txt                          every number quoted on a figure, recomputed here

Data come from Group 10's own measurements in the labs repo (read only, nothing is written there):
    Lab A sim (part1_data.npz), Lab B (data/*.mat + bem/bem_results.csv), Lab C (matlab/results/),
    Lab D (data/*.mat), Lab E (data/*.mat), Project/Final design (box_model.py fit, xover.py design).
Everything else is a closed-form textbook curve computed here.
Needs numpy, scipy, matplotlib (the video-venv has them). Set PYTHONDONTWRITEBYTECODE so importing
the project modules leaves no __pycache__ in the labs repo.
"""
import os, sys, json, shutil, pathlib, math, textwrap
os.environ.setdefault("PYTHONDONTWRITEBYTECODE", "1")
sys.dont_write_bytecode = True
import numpy as np
import scipy.io as sio
from scipy.special import j1, struve
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.backends.backend_pdf import PdfPages

HERE = pathlib.Path(__file__).resolve().parent
EA = HERE.parents[1]                                   # 5. Semester/Electroacoustics
LABS = EA / "Labs"
FINAL = LABS / "Project" / "Final design"
VAULT_IMG = EA.parents[1] / "Obsidian/Courses/34870 Electroacoustics/Images/Oral"
PNG = HERE / "png"
PNG.mkdir(exist_ok=True)

RHO, C0 = 1.2, 343.0
plt.rcParams.update({
    "font.size": 15, "axes.titlesize": 17, "axes.labelsize": 16, "legend.fontsize": 13,
    "xtick.labelsize": 14, "ytick.labelsize": 14, "lines.linewidth": 2.4,
    "axes.grid": True, "grid.alpha": 0.35, "grid.linestyle": "-", "axes.grid.which": "both",
    "figure.facecolor": "white", "axes.facecolor": "white", "savefig.facecolor": "white",
    "axes.prop_cycle": matplotlib.cycler(color=["#1f4e9c", "#c0392b", "#1e8449", "#d68910", "#7d3c98", "#555555"]),
})
BLUE, RED, GREEN, ORANGE, PURPLE, GREY = "#1f4e9c", "#c0392b", "#1e8449", "#d68910", "#7d3c98", "#555555"

NUM = []                                               # (figure, text) lines for figure_numbers.txt
FIGS = []                                              # (id, topic, fig)


def note(fid, s):
    NUM.append(f"{fid}: {s}")


def page(fid, name, topic, title, nrows=1, ncols=1, sharex=True, **kw):
    fig, ax = plt.subplots(nrows, ncols, figsize=(11.69, 8.27), sharex=sharex, **kw)
    fig.suptitle(textwrap.fill(f"Topic {topic}  ·  {title}", 78), fontsize=18, fontweight="bold", x=0.02, ha="left")
    FIGS.append((fid, name, topic, fig))
    return fig, ax


def source(fig, s):
    fig.text(0.02, 0.008, textwrap.fill(s, 135), fontsize=10.5, color=GREY, ha="left", va="bottom")


def fax(a, lo=None, hi=None):
    a.set_xscale("log")
    if lo:
        a.set_xlim(lo, hi)
    a.xaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(
        lambda v, _: (f"{v/1000:g}k" if v >= 1000 else f"{v:g}")))


def ld(p):
    return sio.loadmat(p, squeeze_me=True)


def deg(x):
    return np.degrees(np.angle(x))


def db(x):
    return 20 * np.log10(np.abs(x))


# ---------------------------------------------------------------- Topic 1: analogies, resonance
def f01():
    d = np.load(LABS / "Lab A/sim/part1_data.npz")
    f = d["f"]
    fig, ax = page("F01", "labA_ZM_resonance", 1, "Resonance = |Z| minimum, anti-resonance = |Z| maximum (Lab A part 1)", 2, 1)
    for t, c, lab in (("Stiff", GREY, "stiff link"), ("Soft", BLUE, "soft link")):
        Z = 1 / d[t + "_u_vc"]                                  # 1 N force source -> Z_M = f/u_vc
        ax[0].loglog(f, np.abs(Z), color=c, label=lab)
        ax[1].semilogx(f, deg(Z), color=c, label=lab)
    for x, s, y in ((51.2, "resonance\n51.2 Hz", 0.4), (1288, "anti-resonance\n1.29 kHz, 334 N·s/m", 600), (1790, "resonance\n1.79 kHz", 12)):
        ax[0].annotate(s, (x, y), ha="center", fontsize=13, color=RED)
    ax[0].set_ylabel("|Z_M| = |f / u_coil|  (N·s/m)")
    ax[0].set_ylim(0.2, 3e3)
    ax[0].legend(loc="upper left")
    ax[1].set_ylabel("phase of Z_M (°)")
    ax[1].set_yticks([-90, -45, 0, 45, 90])
    ax[1].set_xlabel("frequency (Hz)")
    ax[1].text(15, -70, "−90°: compliance controlled", fontsize=13)
    ax[1].text(150, 60, "+90°: mass controlled", fontsize=13)
    fax(ax[1], 10, 1e4)
    source(fig, "Group 10 Lab A part 1 (dual diaphragm, 1 N force source, KiCad/ngspice sim). Read the phase zero crossings, not a velocity peak.")
    a = np.abs(1 / d["Soft_u_vc"])
    k = np.argmax(a * ((f > 500) & (f < 1500)))
    note("F01", f"soft-link anti-resonance {f[k]:.0f} Hz, |Z_M| {a[k]:.0f} N s/m (fine grid in the runthrough: 51.2 Hz, 1.29 kHz, 1.79 kHz)")


def f02():
    """1-DOF mass-spring-damper in both analogies: series RLC (IA) vs parallel (MA) and the Q family."""
    M, C = 0.01, 1 / (4 * np.pi**2 * 100**2 * 0.01)             # f0 = 100 Hz, 10 g
    f = np.logspace(0, 4, 2000)
    w = 2 * np.pi * f
    fig, ax = page("F02", "resonator_Q", 1, "The 1-DOF resonator, force-driven: velocity response and Z_M for three dampings", 2, 1)
    for Q, c in ((0.5, GREEN), (2, BLUE), (10, RED)):
        R = 2 * np.pi * 100 * M / Q
        Z = 1j * w * M + R + 1 / (1j * w * C)
        ax[0].loglog(f, np.abs(1 / Z), color=c, label=f"Q = {Q}")
        ax[1].semilogx(f, deg(Z), color=c)
    ax[0].set_ylabel("|u| for 1 N  (m/s)")
    ax[0].legend(loc="lower center")
    ax[0].text(3, 2e-3, "stiffness-controlled\nu ≈ jωC_M f  (+20 dB/dec)", fontsize=13)
    ax[0].text(900, 2e-3, "mass-controlled\nu ≈ f / jωM  (−20 dB/dec)", fontsize=13)
    ax[0].text(104, 0.3, "damping-\ncontrolled\nu = f/R_M", fontsize=13)
    ax[1].set_ylabel("phase of Z_M (°)")
    ax[1].set_yticks([-90, 0, 90])
    ax[1].set_xlabel("frequency (Hz)   (f₀ = 100 Hz,  Q = ω₀M/R,  −3 dB band = f₀/Q)")
    fax(ax[1], 1, 1e4)
    source(fig, "Closed form: Z_M = jωM + R + 1/(jωC). IA: series L-R-C (same velocity). MA: the same three in parallel, mass to ground.")


# ---------------------------------------------------------------- Topic 2: radiation impedance
def f03():
    ka = np.logspace(-2, 1.3, 800)
    a = 0.1
    k = ka / a
    w = k * C0
    Zc = RHO * C0 / (np.pi * a**2)
    R = 1 - j1(2 * ka) / ka
    X = struve(1, 2 * ka) / ka
    RA1, RA2, CA1, MA1 = 0.441 * Zc, Zc, 5.94 * a**3 / (RHO * C0**2), 8 * RHO / (3 * np.pi**2 * a)
    jw = 1j * w
    Zl = 1 / (1 / (jw * MA1) + 1 / (RA2 + 1 / (1 / RA1 + jw * CA1)))
    fig, ax = page("F03", "radiation_impedance", 2, "Radiation impedance of a baffled piston, normalised to ρc/S", 1, 1)
    ax.loglog(ka, R, color=BLUE, label="resistance  1 − J₁(2ka)/ka")
    ax.loglog(ka, X, color=RED, label="reactance  H₁(2ka)/ka")
    ax.loglog(ka, (Zl / Zc).real, "--", color=BLUE, lw=1.8, label="lumped network, Re")
    ax.loglog(ka, (Zl / Zc).imag, "--", color=RED, lw=1.8, label="lumped network, Im")
    ax.loglog(ka[ka < 0.6], (ka**2 / 2)[ka < 0.6], ":", color=GREY, lw=2, label="(ka)²/2")
    ax.loglog(ka[ka < 0.8], (8 * ka / (3 * np.pi))[ka < 0.8], ":", color=ORANGE, lw=2, label="8ka/3π  = ωM_A1 / (ρc/S)")
    ax.set_xlim(0.01, 20)
    ax.set_ylim(1e-4, 3)
    ax.set_xlabel("ka")
    ax.set_ylabel("Z_AR / (ρc/S)")
    ax.legend(loc="lower right")
    ax.text(0.012, 0.9, "low ka: an air plug (mass) M_A1 = 8ρ/(3π²a)\n→ end correction Δl = 8a/3π = 0.85a\n"
            "radiated power ∝ Re ∝ (ka)², i.e. ∝ f²\nhigh ka: Z_AR → ρc/S (plane wave)", fontsize=13, va="top")
    ax.axvline(1, color=GREY, lw=1)
    source(fig, "Network M_A1 ∥ [R_A2 + (R_A1 ∥ C_A1)], R_A1 = 0.441ρc/πa², R_A2 = ρc/πa², C_A1 = 5.94a³/ρc² (Beranek; Problems 11.2).")
    err = np.max(np.abs(db(Zl / Zc) - db(R + 1j * X)))
    note("F03", f"lumped network vs exact |Z_AR|: max {err:.2f} dB over ka 0.01-20")
    note("F03", f"System D woofer a = 0.1055 m: M_A1 = {8*RHO/(3*np.pi**2*0.1055):.2f} kg/m^4, air mass per face = "
         f"{8*RHO/(3*np.pi**2*0.1055)*(np.pi*0.1055**2)**2*1e3:.1f} g (rho 1.2)")


# ---------------------------------------------------------------- Topic 3 + 7: Lab D woofer
def woofer_model():
    sys.path.insert(0, str(FINAL / "ltspice" / "task1"))
    import box_model as bm
    drv = bm.fit()[0]
    return bm, drv


def f04():
    bm, drv = woofer_model()
    m = ld(LABS / "Lab D/data/labD_woofer_free.mat")
    f, Z = m["fn"], m["Z"]
    k = (f >= 8) & (f <= 3000)
    f, Z = f[k], Z[k]
    s = bm.system(f, drv, None)
    w = 2 * np.pi * f
    blocked = bm.RE + 1j * w * drv["Le"]
    fig, ax = page("F04", "labD_gyrator_inversion", 3, "Gyrator inversion: Z_E = R_E + jωL_E + (Bl)² / Z_M  (our woofer, free air)", 2, 1)
    ax[0].loglog(f, np.abs(Z), color=BLUE, label="measured |Z_E| (Lab D)")
    ax[0].loglog(f, np.abs(s["ZE"]), "--", color=RED, lw=1.8, label="model, fitted Bl, M_MD, C_MS, R_MS, L_E")
    ax[0].loglog(f, np.abs(blocked), ":", color=GREY, lw=2.2, label="blocked coil R_E + jωL_E")
    ax[0].loglog(f, np.abs(s["ZE"] - blocked), "-.", color=GREEN, lw=1.6, label="motional part (Bl)²/Z_M")
    ax[0].set_ylabel("|Z_E|  (Ω)")
    ax[0].set_ylim(0.5, 300)
    ax[0].legend(loc="upper right")
    ax[0].annotate("mechanical resonance (Z_M min)\n= electrical PEAK", (22.7, 117), (60, 150), fontsize=13,
                   arrowprops=dict(arrowstyle="->", color=RED), color=RED)
    ax[1].semilogx(f, deg(Z), color=BLUE)
    ax[1].semilogx(f, deg(s["ZE"]), "--", color=RED, lw=1.8)
    ax[1].set_ylabel("phase of Z_E (°)")
    ax[1].set_yticks([-90, -45, 0, 45, 90])
    ax[1].set_xlabel("frequency (Hz)")
    ax[1].text(9, 50, "inductive below f_S\n(the mechanical compliance\nlooks like an L)", fontsize=12)
    ax[1].text(45, -75, "capacitive above f_S (the mass looks like a C)", fontsize=12)
    fax(ax[1], 8, 3000)
    source(fig, f"Scan-Speak 26W/8534G00, Lab D 6-Oct-2026, free air, no filling. Fit: Bl {drv['Bl']:.2f} T·m, M_MD {drv['Mmd']*1e3:.1f} g, "
           f"C_MS {drv['Cms']*1e3:.3f} mm/N, R_MS {drv['Rms']:.2f} kg/s, L_E {drv['Le']*1e3:.2f} mH, R_E {bm.RE} Ω.")
    note("F04", f"peak predicted by R_E + (Bl)^2/R_MS = {bm.RE + drv['Bl']**2/drv['Rms']:.1f} ohm vs measured {np.abs(Z).max():.1f} ohm "
         "(R_MS here includes the air load's resistance through the fit, so it is approximate)")


def f05():
    m = ld(LABS / "Lab D/data/labD_woofer_free.mat")
    f, Z = m["fn"], m["Z"]
    k = (f >= 8) & (f <= 300)
    f, Z = f[k], np.abs(Z[k])
    RE = 5.7
    i = np.argmax(Z)
    # parabola through the three top points in log f
    lf = np.log(f[i - 1:i + 2])
    p = np.polyfit(lf, Z[i - 1:i + 2], 2)
    fs = math.exp(-p[1] / (2 * p[0]))
    Zmax = np.polyval(p, math.log(fs))
    r0 = Zmax / RE
    lev = math.sqrt(RE * Zmax)
    below = np.where((Z[:-1] < lev) & (Z[1:] >= lev))[0]
    above = np.where((Z[:-1] >= lev) & (Z[1:] < lev))[0]
    interp = lambda j: math.exp(np.interp(lev, sorted([Z[j], Z[j + 1]]), [math.log(f[j]), math.log(f[j + 1])][::1 if Z[j] < Z[j + 1] else -1]))
    f1, f2 = interp(below[-1]), interp(above[0])
    Qms = fs * math.sqrt(r0) / (f2 - f1)
    Qes = Qms / (r0 - 1)
    Qts = Qms * Qes / (Qms + Qes)
    fig, ax = page("F05", "labD_TS_from_impedance", 7, "Thiele-Small parameters from one impedance curve (our woofer, Lab D)", 1, 1)
    ax.loglog(f, Z, color=BLUE, label="measured |Z_E|, free air")
    ax.axhline(RE, color=GREY, ls=":", lw=2)
    ax.axhline(lev, color=GREEN, ls="--", lw=1.6)
    ax.axhline(Zmax, color=RED, ls="--", lw=1.2)
    ax.text(9, RE * 1.08, f"R_E = {RE} Ω", fontsize=14, color=GREY)
    ax.text(9, lev * 1.08, f"√(R_E·Z_max) = {lev:.1f} Ω", fontsize=14, color=GREEN)
    ax.text(9, Zmax * 1.06, f"Z_max = R_E + (Bl)²/R_MS = {Zmax:.0f} Ω", fontsize=14, color=RED)
    for x, s in ((f1, "f₁"), (fs, "f_S"), (f2, "f₂")):
        ax.axvline(x, color=GREY, lw=1)
        ax.text(x, 2.2, f" {s}\n {x:.1f} Hz", fontsize=13)
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("|Z_E|  (Ω)")
    ax.set_ylim(2, 250)
    ax.text(70, 60, f"r₀ = Z_max/R_E = {r0:.1f}\n"
            f"Q_MS = f_S√r₀ / (f₂ − f₁) = {Qms:.1f}\n"
            f"Q_ES = Q_MS / (r₀ − 1) = {Qes:.2f}\n"
            f"Q_TS = Q_MS·Q_ES/(Q_MS+Q_ES) = {Qts:.2f}\n\n"
            "Q_ES ≪ Q_MS: the back-EMF into R_E\ndoes the damping, not the rubber",
            fontsize=14, va="top", bbox=dict(fc="white", ec=GREY))
    fax(ax, 8, 300)
    source(fig, "V_AS then from the added (closed) box: V_AS = V_B[(f_C/f_S)² − 1] with f_C = 42.0 Hz, V_B = 88 L → about 210 L (data sheet 165 L).")
    note("F05", f"f_S {fs:.2f} Hz, Z_max {Zmax:.1f} ohm, f1 {f1:.2f}, f2 {f2:.2f}, r0 {r0:.2f}, Q_MS {Qms:.2f}, Q_ES {Qes:.3f}, Q_TS {Qts:.3f} "
         "(study plan: 22.7 Hz, 9.9 / 0.51 / 0.49)")
    vas = 0.088 * ((42.0 / fs) ** 2 - 1)
    note("F05", f"V_AS = 88 L [(42.0/{fs:.2f})^2 - 1] = {vas*1e3:.0f} L")


def f06():
    bm, drv = woofer_model()
    f = np.logspace(1, 3.5, 800)
    w = 2 * np.pi * f
    SD = bm.SD
    a = math.sqrt(SD / np.pi)
    MA1 = 8 * RHO / (3 * np.pi**2 * a)
    Mms = drv["Mmd"] + 2 * SD**2 * MA1
    ZM = 1j * w * Mms + drv["Rms"] + 1 / (1j * w * drv["Cms"])
    ZE = bm.RE + 1j * w * drv["Le"]
    u = drv["Bl"] * 2.83 / (ZE * ZM + drv["Bl"] ** 2)            # 2.83 V
    p = RHO / (2 * np.pi * 1.0) * 1j * w * SD * u                 # half space, 1 m
    x = u / (1j * w)
    fig, ax = page("F06", "loudspeaker_mass_control", 7, "Why a loudspeaker is flat: mass-controlled cone, p ∝ acceleration (infinite baffle, 2.83 V)", 2, 1)
    ax[0].semilogx(f, db(p / 20e-6), color=BLUE, label="on-axis SPL at 1 m")
    flat = RHO / (2 * np.pi) * drv["Bl"] * SD * 2.83 / (bm.RE * Mms)
    ax[0].axhline(db(flat / 20e-6), color=RED, ls="--", lw=1.6, label="ρ/(2π)·Bl·S_D·e_g/(R_E·M_MS)")
    ax[0].set_ylabel("SPL (dB re 20 µPa)")
    ax[0].set_ylim(50, 100)
    ax[0].legend(loc="lower right")
    ax[0].text(11, 56, "below f_S: 2nd-order high-pass, +12 dB/oct", fontsize=13)
    ax[1].loglog(f, np.abs(x) * 1e3, color=GREEN, label="cone excursion |x|")
    ax[1].axhline(6, color=RED, ls=":", lw=2, label="X_max = 6 mm")
    ax[1].set_ylabel("|x| (mm)")
    ax[1].set_xlabel("frequency (Hz)")
    ax[1].legend(loc="lower left")
    ax[1].text(150, 0.5, "excursion falls 12 dB/oct above f_S:\nbass output is an excursion problem", fontsize=13)
    fax(ax[1], 10, 3000)
    source(fig, f"Our woofer, fitted parameters; M_MS = M_MD + 2S_D²M_A1 = {Mms*1e3:.1f} g (baffle both sides). Above ~ka = 1 (500 Hz) beaming and breakup take over.")
    note("F06", f"M_MS {Mms*1e3:.2f} g, flat level {db(flat/20e-6):.1f} dB SPL @ 2.83 V/1 m, eta = "
         f"{RHO/(2*np.pi*C0*bm.RE)*(drv['Bl']*SD/Mms)**2*100:.2f} %, static excursion at 2.83 V {drv['Bl']*drv['Cms']*2.83/bm.RE*1e3:.2f} mm")


# ---------------------------------------------------------------- Topic 4: dynamic microphone
def f07():
    f = np.logspace(1, 4.3, 1000)
    w = 2 * np.pi * f
    M, f0, Bl, S = 0.4e-3, 300.0, 3.0, 5e-4
    C = 1 / ((2 * np.pi * f0) ** 2 * M)
    fig, ax = page("F07", "dynamic_mic", 4, "Dynamic microphone: damping-controlled band-pass, and the proximity effect", 1, 2, sharex=False)
    for Q, c in ((0.3, GREEN), (1, BLUE), (4, RED)):
        R = 2 * np.pi * f0 * M / Q
        H = Bl * S / (1j * w * M + R + 1 / (1j * w * C))
        ax[0].loglog(f, np.abs(H) * 1e3, color=c, label=f"Q = {Q}")
    ax[0].set_xlabel("frequency (Hz)")
    ax[0].set_ylabel("|e/p|  (mV/Pa, example values)")
    ax[0].legend(loc="lower center")
    ax[0].set_title("e/p = −Bl·S_D / Z_MT\nmore R_MT: wider band, lower level", fontsize=14)
    fax(ax[0], 10, 2e4)
    for r, c in ((0.025, RED), (0.05, ORANGE), (0.1, BLUE), (0.5, GREEN), (5, GREY)):
        k = w / C0
        ax[1].semilogx(f, db(1 + 1 / (1j * k * r)), color=c, label=f"r = {r*100:g} cm")
    ax[1].set_xlabel("frequency (Hz)")
    ax[1].set_ylabel("gradient-mic bass boost (dB)")
    ax[1].set_title("pure gradient (figure 8): |1 + 1/jkr|\n+6 dB/oct below f = c/2πr", fontsize=14)
    ax[1].legend(loc="upper right")
    ax[1].set_ylim(-1, 32)
    fax(ax[1], 20, 2e4)
    source(fig, "Closed forms (L4 §4b, L5 §2d). Cardioid = half pressure + half gradient, so it gets about half the boost. Ribbon/figure-8 the most.")
    note("F07", f"proximity: r = 5 cm, 100 Hz boost {db(1+1/(1j*2*np.pi*100/C0*0.05)):.1f} dB; corner c/2pi r = {C0/(2*np.pi*0.05):.0f} Hz")


# ---------------------------------------------------------------- Topic 5/6: condenser, scattering, f_s and Q
def f08():
    ref = ld(LABS / "Lab B/data/labB_nomockup.mat")
    raw = np.genfromtxt(LABS / "Lab B/bem/bem_results.csv", delimiter=",", names=True)
    fig, ax = page("F08", "labB_scattering", 5, "Body scattering: pressure on a 0.25 m cylinder face vs free field (Lab B)", 1, 1)
    for a, c in (("000", RED), ("045", ORANGE), ("090", BLUE)):
        m = ld(LABS / f"Lab B/data/labB_ang{a}.mat")
        fn = m["fn"]
        k = (fn >= 60) & (fn <= 5500)
        ax.semilogx(fn[k], db(m["H"][k] / ref["H"][k]), color=c, label=f"measured {int(a)}°")
        ax.semilogx(raw["f_Hz"], raw[f"Round_p_centre_{int(a)}deg_dB"], "--", color=c, lw=1.6, label=f"BEM centre {int(a)}°")
    ax.semilogx(raw["f_Hz"], raw["Round_p_FP_0deg_dB"], ":", color="black", lw=2, label="BEM 3 cm in front, 0°")
    ka2 = 2 * np.pi * np.array([200, 2000]) / C0 * 0.125
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("p_face / p_free field  (dB)")
    ax.set_ylim(-20, 13)
    ax.axhline(6, color=GREY, lw=1, ls=":")
    ax.text(70, 6.4, "+6 dB = rigid-wall doubling", fontsize=12, color=GREY)
    ax.text(70, -8, f"kR < 0.5 (below 200 Hz): body invisible\nkR ≈ 1.2-3: up to +8.6 dB on axis\n(diffraction from the rim adds to the reflection)", fontsize=13)
    ax.legend(loc="lower left", ncol=2, fontsize=12, bbox_to_anchor=(0.0, 0.0))
    fax(ax, 60, 5500)
    source(fig, "Group 10, 22-Sep-2026, UMIK at 2.8 m, mock-up Ø0.25 m. Above 2 kHz the UMIK tip's 2-3 cm gap dominates (notch 3.9 kHz = λ/4); the 3 cm BEM point matches.")
    m = ld(LABS / "Lab B/data/labB_ang000.mat")
    r = db(m["H"] / ref["H"])
    k = np.argmax(r * (m["fn"] < 2000))
    note("F08", f"0 deg peak {r[k]:.2f} dB at {m['fn'][k]:.0f} Hz; kR there = {2*np.pi*m['fn'][k]/C0*0.125:.2f}")


def f09():
    r3 = ld(LABS / "Lab C/matlab/results/part3_results.mat")
    fn = r3["fn"]
    fig, ax = page("F09", "labC_fs_Q", 6, "f_s and Q from a measured actuator response (Lab C, two B&K capsules)", 2, 1)
    i1k = np.argmin(np.abs(fn - 1000))
    for H, lab, c, fs, Q in ((r3["H_pv_1"], "Mic 1 = 4134 pressure", BLUE, r3["fs_1"], r3["Q_1"]),
                             (r3["H_pv_2"], "Mic 2 = 4133 free field", RED, r3["fs_2"], r3["Q_2"])):
        Hn = H / H[i1k]
        ph = np.unwrap(np.angle(Hn))
        ax[0].semilogx(fn, db(Hn), color=c, label=f"{lab}:  f_s {fs/1e3:.1f} kHz, Q {Q:.2f}")
        ax[1].semilogx(fn, np.degrees(ph), color=c)
        ax[0].plot(fs, 20 * np.log10(Q), "o", color=c, ms=10)
        ax[1].plot(fs, -90, "o", color=c, ms=10)
    ax[0].set_ylabel("|H| re 1 kHz (dB)")
    ax[0].legend(loc="lower left")
    ax[0].set_ylim(-14, 4)
    ax[0].text(250, 2, "Q = |H(f_s)| / |H(f ≪ f_s)|  (linear; Q < 1 is a DROP)", fontsize=14)
    ax[1].axhline(-90, color=GREY, ls=":", lw=2)
    ax[1].text(250, -80, "step 1: f_s where the phase has fallen 90°", fontsize=14)
    ax[1].set_ylabel("phase re 1 kHz (°)")
    ax[1].set_xlabel("frequency (Hz)")
    ax[1].set_ylim(-150, 20)
    fax(ax[1], 100, 4.5e4)
    source(fig, "Group 10 Lab C, 29-Sep-2026, electrostatic actuator. Actuator = shape (no scattering), the calibrator sets the level. Free-field mic is over-damped on purpose.")
    note("F09", f"4134 f_s {r3['fs_1']:.0f} Hz Q {r3['Q_1']:.3f}; 4133 f_s {r3['fs_2']:.0f} Hz Q {r3['Q_2']:.3f}; "
         f"least squares 4134 {r3['fit_1'][0]:.0f} Hz/{r3['fit_1'][1]:.3f}, 4133 {r3['fit_2'][0]:.0f} Hz/{r3['fit_2'][1]:.3f}")


def f10():
    f = np.logspace(2, 5, 800)
    x = f / 22e3
    fig, ax = page("F10", "condenser_lowpass_T", 5, "Condenser microphone: stiffness-controlled low-pass, and the free-field design trick", 1, 1)
    a = 6.35e-3
    k = 2 * np.pi * f / C0
    ka = k * a
    T = 1 + (1 - j1(2 * ka) / ka + 1j * struve(1, 2 * ka) / ka)
    for Q, c, lab in ((0.84, BLUE, "pressure mic, Q 0.84"), (0.34, RED, "free-field mic, Q 0.34")):
        H = 1 / (1 - x**2 + 1j * x / Q)
        ax.semilogx(f, db(H), color=c, label=f"capsule alone: {lab}")
        if Q < 0.5:
            ax.semilogx(f, db(H * T), "--", color=c, lw=2, label="free-field mic × body (plane-reflection T, ½″)")
    ax.semilogx(f, db(T), ":", color=GREY, lw=2, label="T = 1 + Z_AR/(ρc/S), ½″ capsule (→ +6 dB)")
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("sensitivity re low-frequency value (dB)")
    ax.set_ylim(-15, 8)
    ax.legend(loc="lower left")
    ax.text(150, 5, "M = E·S_D·C_MT / x₀ below f₀ = 1/(2π√(M_MT C_MT))", fontsize=14)
    fax(ax, 100, 1e5)
    source(fig, "Closed form (L5 §4j, L6 §3); f₀ 22 kHz as an example. The plane-reflection T ignores the rim diffraction, so the real body boost is larger (Lab B: +8.6 dB).")


# ---------------------------------------------------------------- Topic 8: enclosures
def f11():
    fig, ax = page("F11", "labD_box_impedance", 8, "Free air → closed box → vented box: what the impedance shows (Lab D, our woofer)", 2, 1)
    for t, c, lab in (("woofer_free", GREY, "free air"), ("woofer_closed", BLUE, "closed 88 L (vent plugged)"), ("vent_L160", RED, "vented, L = 160 mm")):
        m = ld(LABS / f"Lab D/data/labD_{t}.mat")
        f, Z = m["fn"], m["Z"]
        k = (f >= 8) & (f <= 400)
        ax[0].loglog(f[k], np.abs(Z[k]), color=c, label=lab)
        ax[1].semilogx(f[k], deg(Z[k]), color=c)
    ax[0].annotate("f_S 22.7 Hz", (22.7, 117), (9, 200), fontsize=13, arrowprops=dict(arrowstyle="->"))
    ax[0].annotate("f_C 42.0 Hz:\nthe box air is an extra spring", (42, 120), (70, 140), fontsize=13, arrowprops=dict(arrowstyle="->"))
    ax[0].annotate("f_B 23.4 Hz at the dip:\ncone nearly still, vent radiates", (23.4, 9), (60, 10), fontsize=13, arrowprops=dict(arrowstyle="->", color=RED), color=RED)
    ax[0].set_ylabel("|Z_E| (Ω)")
    ax[0].set_ylim(4, 300)
    ax[0].legend(loc="center right", fontsize=12)
    ax[1].set_ylabel("phase (°)")
    ax[1].set_yticks([-90, 0, 90])
    ax[1].set_xlabel("frequency (Hz)")
    fax(ax[1], 8, 400)
    source(fig, "Group 10 Lab D, 6-Oct-2026. Closed: f_C = f_S√(1+α), α = V_AS/V_AB. Vented: two peaks, f_B at the minimum between them (|Z| → about R_E + losses).")
    m = ld(LABS / "Lab D/data/labD_vent_L160.mat")
    f, Z = m["fn"], np.abs(m["Z"])
    k = (f > 15) & (f < 35)
    note("F11", f"vent L160 dip at {f[k][np.argmin(Z[k])]:.2f} Hz, |Z| {Z[k].min():.2f} ohm")


def f12():
    bm, drv = woofer_model()
    import box_model as bmm
    fit = bm.fit()
    RAB, QL, QP, MAPs = fit[1], fit[2], fit[3], fit[4]
    fig, ax = page("F12", "labD_nearfield", 8, "Near field: cone dips and vent peaks at f_B; far field = a_D·p_cone + a_P·p_vent", 1, 1)
    for t, c, lab in (("nf_cone_L160", BLUE, "measured cone, near field"), ("nf_vent_L160", RED, "measured vent mouth, near field")):
        m = ld(LABS / f"Lab D/data/labD_{t}.mat")
        f, H = m["fn"], m["H"]
        k = (f >= 10) & (f <= 400)
        ax.semilogx(f[k], db(H[k]) - db(H[k]).max(), color=c, lw=2.2, label=lab)
    f = np.logspace(1, np.log10(400), 600)
    s = bm.system(f, drv, bm.vent_box(RAB, QL, QP, MAPs[0.16], 1.0))
    ref = np.abs(s["p1m"]).max()
    ax.semilogx(f, db(s["p1m"] / ref), "--", color="black", lw=2, label="model far field 1 m (cone + vent, complex sum)")
    ax.axvline(24.6, color=GREY, lw=1)
    ax.text(25.5, -38, "f_B ≈ 24.6 Hz\n(model; measured dip 23.4)", fontsize=13)
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("level re own maximum (dB)")
    ax.set_ylim(-45, 5)
    ax.legend(loc="lower right")
    ax.text(110, -24, "far field below f_B: cone and vent\nin antiphase → 24 dB/oct", fontsize=13)
    fax(ax, 10, 400)
    source(fig, "Lab D near field (vented, filled, L = 160 mm) + the fitted box model. The two measured curves come from SEPARATE runs: not phase-coherent, so do not sum them as complex numbers.")


# ---------------------------------------------------------------- Topic 9: crossovers
def f13():
    f = np.logspace(1, 4, 1000)
    s = 1j * f / 1000
    fig, ax = page("F13", "crossover_sums", 9, "Why the crossover type matters: |LP + HP| at f_c = 1 kHz (ideal filters, resistive load)", 1, 1)
    bw2l, bw2h = 1 / (s**2 + math.sqrt(2) * s + 1), s**2 / (s**2 + math.sqrt(2) * s + 1)
    lr2l, lr2h = 1 / (s + 1) ** 2, s**2 / (s + 1) ** 2
    lr4l, lr4h = bw2l**2, bw2h**2
    bw1l, bw1h = 1 / (s + 1), s / (s + 1)
    for H, lab, c, ls in ((bw1l + bw1h, "BW1: flat (90° apart)", GREY, "-"),
                          (bw2l + bw2h, "BW2 same polarity: full null at f_c (180° apart)", RED, "-"),
                          (bw2l - bw2h, "BW2 one inverted: +3 dB bump", ORANGE, "-"),
                          (lr2l - lr2h, "LR2 one inverted: flat", GREEN, "--"),
                          (lr4l + lr4h, "LR4 in phase: flat (all-pass)", BLUE, "-")):
        ax.semilogx(f, db(H), color=c, ls=ls, label=lab)
    ax.semilogx(f, db(lr4l), ":", color=BLUE, lw=1.6, label="LR4 branches, −6 dB at f_c")
    ax.semilogx(f, db(lr4h), ":", color=BLUE, lw=1.6)
    ax.set_ylim(-30, 6)
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("|sum| (dB)")
    ax.legend(loc="lower left", fontsize=13)
    fax(ax, 10, 1e4)
    source(fig, "Closed form (L9 §2-3). The course DigitalCrossover.m gives Butterworth biquads; LR4 = two identical BW2 (Q 0.707) in cascade. Real drivers add their own phase.")
    note("F13", f"BW2 same polarity at fc: |sum| = {abs(bw2l+bw2h)[np.argmin(abs(f-1000))]:.1e}; inverted {db(bw2l-bw2h)[np.argmin(abs(f-1000))]:.2f} dB")


def f14():
    sys.path.insert(0, str(FINAL / "design"))
    import xover
    d = xover.Data()
    des = json.loads((FINAL / "design/design.json").read_text())
    d.set_box({"MAP": des["box"]["MAP"], "fill": des["box"].get("fill", 1.0)})
    out, _ = xover.evaluate(d, des, "on")
    f = d.f
    fig, ax = page("F14", "systemD_design", 9, "System D: our crossover, built on measured Lab E units (model, on axis)", 1, 1)
    sm = lambda y: xover.smooth(f, db(y), 6)
    ax.semilogx(f, sm(out["woof"]), color=GREEN, lw=2, label="woofer: LR4 325 Hz (MiniDSP), −4.5 dB, vented 160 mm")
    ax.semilogx(f, sm(out["mid"]), color=ORANGE, lw=2, label="mid: passive LP2 0.82 mH / 6.8 µF + LR4 HP")
    ax.semilogx(f, sm(out["tw"]), color=PURPLE, lw=2, label="tweeter: HP2 5.6 µF / 0.22 mH + L-pad 4.7/3.3 Ω")
    ax.semilogx(f, sm(out["sum"]), color="black", lw=3, label="system (complex sum, one phase reference)")
    lvl = np.median(sm(out["sum"])[(f > 150) & (f < 15000)])
    ax.axhspan(lvl - 2, lvl + 2, color=BLUE, alpha=0.08)
    ax.set_ylim(lvl - 30, lvl + 10)
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("dB re 1 Pa/V (1/6-oct smoothed)")
    ax.legend(loc="lower center", fontsize=12)
    fax(ax, 50, 19000)
    m = xover.metrics(d, des)
    source(fig, f"xover.py (Project/Final design) on Lab E transfer functions + Lab D impedances; phase compensated with d = −1.15 m. "
           f"Spread 150 Hz-15 kHz {m['on']['spread']:.1f} dB.")
    note("F14", f"design spread on axis {m['on']['spread']:.2f} dB, 30 deg {m['off30']['spread']:.2f} dB; crossovers "
         f"{m['x_wm'] or float('nan'):.0f} / {m['x_mt'] or float('nan'):.0f} Hz")


# ---------------------------------------------------------------- Topic 10: directivity, diffraction
def f15():
    th = np.linspace(-np.pi / 2, np.pi / 2, 721)
    fig = plt.figure(figsize=(11.69, 8.27))
    fig.suptitle("Topic 10  ·  The piston in a baffle: directivity D(θ) and directivity factor Q", fontsize=18, fontweight="bold", x=0.02, ha="left")
    FIGS.append(("F15", "piston_directivity", 10, fig))
    ax = fig.add_subplot(1, 2, 1, projection="polar")
    for ka, c in ((0.5, GREY), (1, GREEN), (2, BLUE), (4, ORANGE), (8, RED)):
        v = ka * np.sin(th)
        D = np.where(np.abs(v) < 1e-9, 1.0, 2 * j1(v) / np.where(np.abs(v) < 1e-9, 1, v))
        ax.plot(th, np.clip(db(D), -30, 0) + 30, color=c, label=f"ka = {ka}")
    ax.set_thetamin(-90); ax.set_thetamax(90); ax.set_theta_zero_location("N"); ax.set_theta_direction(-1)
    ax.set_rticks([0, 10, 20, 30]); ax.set_yticklabels(["−30", "−20", "−10", "0 dB"], fontsize=11)
    ax.legend(loc="lower left", bbox_to_anchor=(-0.15, -0.15), fontsize=12)
    ax.set_title("D(θ) = 2J₁(ka sinθ)/(ka sinθ)", fontsize=15, pad=18)
    ax2 = fig.add_subplot(1, 2, 2)
    ka = np.logspace(-1, 1.3, 400)
    Q = ka**2 / (1 - j1(2 * ka) / ka)
    ax2.semilogx(ka, 10 * np.log10(Q), color=BLUE, label="DI = 10 log Q, piston in baffle")
    ax2.semilogx(ka, 20 * np.log10(ka), ":", color=GREY, label="(ka)² asymptote")
    ax2.axhline(3.01, color=RED, ls="--", lw=1.4, label="Q = 2 (half space), 3 dB")
    ax2.set_xlabel("ka")
    ax2.set_ylabel("DI (dB)")
    ax2.set_ylim(0, 25)
    ax2.legend(loc="upper left")
    ax2.text(0.12, 12, "Q = 4π / ∮D² dΩ\ncoverage = angle where D > −6 dB\n−6 dB at ka sinθ = 2.215\n1st null at ka sinθ = 3.832", fontsize=13)
    fig.text(0.02, 0.008, "Closed form (L11 §1). Our woofer (a = 10.55 cm): ka = 1 at 517 Hz. A flat on-axis response then means the radiated power falls.", fontsize=11, color=GREY)
    note("F15", f"ka=1 for a=0.1055 at {C0/(2*np.pi*0.1055):.0f} Hz; Q(ka=1)={1/(1-j1(2)/1):.2f}; Q(ka=4) = {16/(1-j1(8)/4):.1f}")


def f16():
    fig, ax = page("F16", "labE_baffles", 10, "Box diffraction: one 3″ driver on three mountings, on axis (Lab E)", 1, 1)
    for t, c, lab in (("box_0", BLUE, "small box"), ("circle_0", RED, "circular screen a = 0.30 m, centred"), ("iec_0", GREEN, "IEC screen 0.51×0.71 m, offset driver")):
        m = ld(LABS / f"Lab E/data/labE_{t}.mat")
        f, H = m["fn"], m["H"]
        k = (f >= 100) & (f <= 18000)
        ax.semilogx(f[k], db(H[k]), color=c, label=lab)
    for x in (1059, 2115):
        ax.axvline(x, color=RED, ls=":", lw=1.4)
    ax.text(0.40, 0.03, "circle dips 1059 / 2115 Hz\n(path diff. λ: Δ = 0.318 m)", fontsize=13, color=RED, transform=ax.transAxes)
    ax.text(0.03, 0.03, "box below the screens at\n250-600 Hz: baffle step\n(c/πW ≈ 243 Hz)", fontsize=13, color=BLUE, transform=ax.transAxes)
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("p/V (dB re 1 Pa/V)")
    ax.set_ylim(-19, 15)
    ax.legend(loc="upper left")
    fax(ax, 100, 18000)
    source(fig, "Group 10 Lab E, 20-Oct-2026, mic 2.44 m. Centred circle = worst (all edges equal distance, one coherent edge wave). Offset driver and rounded edges spread it.")


def f17():
    fig, ax = page("F17", "labE_iec_directivity", 10, "The same driver off axis: it beams once ka > 1 (Lab E, IEC screen)", 1, 1)
    m0 = ld(LABS / "Lab E/data/labE_iec_0.mat")
    f = m0["fn"]
    k = (f >= 100) & (f <= 18000)
    for t, c in (("iec_15", GREEN), ("iec_30", ORANGE), ("iec_60", RED)):
        m = ld(LABS / f"Lab E/data/labE_{t}.mat")
        ax.semilogx(f[k], db(m["H"][k] / m0["H"][k]), color=c, label=f"measured {t[4:]}° re 0°")
    a = 0.03
    ff = np.logspace(2, np.log10(18000), 600)
    for ang, c in ((30, ORANGE), (60, RED)):
        v = 2 * np.pi * ff / C0 * a * np.sin(np.radians(ang))
        ax.semilogx(ff, db(2 * j1(v) / v), "--", color=c, lw=1.6, label=f"piston a = 3 cm, {ang}°")
    ax.set_ylim(-35, 6)
    ax.set_xlabel("frequency (Hz)")
    ax.set_ylabel("off-axis re on-axis (dB)")
    ax.legend(loc="lower left")
    fax(ax, 100, 18000)
    source(fig, "Lab E IEC screen runs. 60°: piston −3 dB 3.4 kHz / null 8.1 kHz, measured 3.45 / 7.96 kHz (−38 dB). At 15-30° the 3″ cone breaks up, so it beams earlier.")
    v = 2 * np.pi * ff / C0 * a * np.sin(np.radians(60))
    D = db(2 * j1(v) / v)
    note("F17", f"piston a 3 cm at 60 deg: -3 dB at {ff[np.argmin(abs(D+3))]:.0f} Hz, null at {3.8317*C0/(2*np.pi*a*np.sin(np.radians(60))):.0f} Hz")


def main():
    for fn in (f01, f02, f03, f04, f05, f06, f07, f08, f09, f10, f11, f12, f13, f14, f15, f16, f17):
        fn()
    VAULT_IMG.mkdir(parents=True, exist_ok=True)
    order = sorted(FIGS, key=lambda t: (t[2], t[0]))
    with PdfPages(HERE / "34870_oral_figure_pack.pdf") as pdf:
        for fid, name, topic, fig in order:
            fig.tight_layout(rect=(0, 0.045, 1, 0.92))
            p = PNG / f"{fid}_{name}.png"
            fig.savefig(p, dpi=110)
            shutil.copy(p, VAULT_IMG / p.name)
            pdf.savefig(fig)
            plt.close(fig)
    (HERE / "figure_numbers.txt").write_text("\n".join(NUM) + "\n")
    print("\n".join(NUM))
    print(f"{len(order)} figures -> {HERE/'34870_oral_figure_pack.pdf'}")


if __name__ == "__main__":
    main()
