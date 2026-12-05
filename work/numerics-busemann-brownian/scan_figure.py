"""Figure for the weight-law scan: long-run variance ratio and nearest-neighbour correlation of the
horizontal Busemann increments for Bernoulli(p) + eps U[0,1] weights, with the four reference laws.

Usage: python3 scan_figure.py DATADIR FIGDIR   (reads DATADIR/scan/scan_summary.json and, if present,
DATADIR/scan/L4096_bern<p>_e0.0_r* for the L = 4096 checks)
"""
import json
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ringlib import jackknife, load_group, spectrum_from_R

D, F = sys.argv[1], sys.argv[2]
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.3, "savefig.dpi": 160, "savefig.bbox": "tight"})
rows = json.load(open(f"{D}/scan/scan_summary.json"))
REF = {"Exp(1)": "#257de0", "N(0,1)": "#f47230", "Exp(1)+N(0,1)": "#00b894", "U[0,1]": "#6a4ce2"}
fig, axs = plt.subplots(1, 2, figsize=(11, 3.6))
for eps, col, lab in ((0.0, "#191919", r"Bernoulli(p), $\varepsilon=0$"), (0.1, "#ec4647", r"Bernoulli(p)$+0.1\,U[0,1]$")):
    pts = sorted((float(r["law"].split("_e")[0][4:]), r) for r in rows
                 if r["law"].startswith("bern") and abs(float(r["law"].split("_e")[1]) - eps) < 1e-9)
    p = np.array([a for a, _ in pts])
    for ax, key in ((axs[0], "ratio"), (axs[1], "C1")):
        y = np.array([r[key][0] for _, r in pts]); ye = np.array([r[key][1] for _, r in pts])
        ax.errorbar(p, y, yerr=2 * ye, color=col, marker="o", ms=4, label=lab + ", L = 1024")


def l4096(p):
    g = load_group(f"{D}/scan/L4096_bern{p}_e0.0_r*")
    L = g["L"]
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)
    m = np.arange(1, 9)
    q = 2 * np.pi * m / L

    def f(s):
        R = s[:-1] / s[-1]
        S = spectrum_from_R(R, L)
        s0 = np.polyfit(q, S[m], 1)[1]
        C = R + s0 / L
        return np.array([s0 / R[0], C[1] / C[0]])

    return jackknife(blocks, f)


pp, vals = [], []
for p in ("0.6", "0.65", "0.68", "0.7"):
    try:
        vals.append(l4096(p)); pp.append(float(p))
    except FileNotFoundError:
        pass
if pp:
    e = np.array([v[0] for v in vals]); s = np.array([v[1] for v in vals])
    for i, ax in enumerate(axs):
        ax.errorbar(pp, e[:, i], yerr=2 * s[:, i], color="#f2a600", marker="s", ms=4, ls="none",
                    label=r"Bernoulli(p), $\varepsilon=0$, L = 4096")
for r in rows:
    if r["law"] in REF:
        axs[0].axhline(r["ratio"][0], color=REF[r["law"]], lw=0.9, ls="--")
        axs[0].text(0.005, r["ratio"][0] + 0.012, r["law"], color=INK2, fontsize=7)
        axs[1].axhline(r["C1"][0], color=REF[r["law"]], lw=0.9, ls="--")
        axs[1].text(0.005, r["C1"][0] + 0.004, r["law"], color=INK2, fontsize=7)
for ax in axs:
    ax.axvline(0.7055, color=INK2, lw=0.8, ls=":")
    ax.set_xlabel("p")
    ax.set_xlim(0, 0.75)
axs[0].text(0.69, 0.55, r"$p_c^{\mathrm{site}}\approx 0.7055$", rotation=90, color=INK2, fontsize=7)
axs[0].set_ylabel(r"$\sigma^2/\mathrm{Var}\,I_0$  (1 = uncorrelated)")
axs[1].set_ylabel(r"$C(1)/C(0)$")
axs[0].set_ylim(0, 1.05)
axs[0].legend(fontsize=7, loc="lower left")
fig.suptitle("Negative dependence of horizontal Busemann increments across weight laws (dashed: reference laws); 2 s.e.",
             color=INK, y=1.03)
os.makedirs(F, exist_ok=True)
fig.savefig(f"{F}/fig7_scan.png")
plt.close(fig)
print("written", f"{F}/fig7_scan.png")
