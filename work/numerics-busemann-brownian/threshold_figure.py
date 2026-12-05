"""Figure 12: where KPZ fails (numerical).

Usage: python3 threshold_figure.py FIGDIR --p2p DIR [DIR ...] --summary JSON [JSON ...] --ring DATADIR
(a)-(c) Clipping gain G_n = E[T - T_clip]/n^(1/3), cap m + 2 s n^(1/3), normalized by its value at n = 256:
    (a) Exp(1) bulk with a power tail s^(-alpha) of fixed weight 0.02 (only alpha varies), (b) Pareto laws,
    (c) tails at alpha = 5 with log corrections, and lognormal laws.
    Heuristic: G_n ~ n^((5 - alpha)/3) for a tail s^(-alpha); KPZ needs G_n -> 0.
(f) Fitted slope of log G_n over n >= 1024 against alpha, with the heuristic (5 - alpha)/3.
(d) Busemann local Hurst exponent, averaged over n in [60, 400], against alpha; Flory 3/(1 + alpha) below
    alpha = 5 and the Brownian value 1/2 above.
(e) Point-to-point local chi (from IQR(2n)/IQR(n)), weighted mean over n >= 1024, against alpha;
    Flory 3/(2 alpha - 1) below alpha = 5 and the KPZ value 1/3 above.
"""
import glob
import json
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from clipgain import gains  # noqa: E402
from heff_scan import compute  # noqa: E402
from ringlib import load_group  # noqa: E402

args = sys.argv[1:]
F = args[0]
opt, cur = {"--p2p": [], "--summary": [], "--ring": []}, None
for a in args[1:]:
    if a in opt:
        cur = a
    else:
        opt[cur].append(a)

INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.5, "savefig.dpi": 160, "savefig.bbox": "tight"})
RED, ORANGE, GOLD, GREEN, BLUE, VIOLET, PINK, MAG, PURPLE, NAVY = (
    "#ec4647", "#f47230", "#f2a600", "#00b894", "#257de0", "#6a4ce2", "#ee7fac", "#c2185b", "#8e24aa", "#3949ab")
FORK = [("ptail4.5", 4.5, RED), ("ptail4.75", 4.75, ORANGE), ("plog0", 5.0, INK), ("ptail5.25", 5.25, "#519ced"),
        ("ptail5.5", 5.5, BLUE), ("ptail6", 6.0, "#0f4a96")]
PARETO = [("pareto3", 3.0, "#7a0a0a"), ("pareto3.5", 3.5, "#a31515"), ("pareto4", 4.0, "#c62828"),
          ("pareto4.5", 4.5, RED), ("pareto5", 5.0, INK), ("pareto5.25", 5.25, ORANGE), ("pareto6", 6.0, GOLD), ("pareto10", 10.0, GREEN)]
BORDER = [("plog-1", "s^-5 log s tail (s^5 P -> infinity)", RED, ":"),
          ("plog1", "s^-5 / log s tail (E w^5 infinite, s^5 P -> 0)", BLUE, ":"),
          ("plog2", "s^-5 / log^2 s tail (E w^5 finite)", GREEN, ":"),
          ("lognorm1", "lognormal(1)", VIOLET, "-."), ("lognorm1.25", "lognormal(1.25)", MAG, "-.")]


def fit_slope(ns, g, se, nmin=1024):
    """Weighted least-squares slope of log G against log n over n >= nmin, with its standard error."""
    ok = (ns >= nmin) & (g > 0)
    x, y, w = np.log(ns[ok]), np.log(g[ok]), (g[ok] / se[ok]) ** 2
    xm = (w * x).sum() / w.sum()
    b = (w * (x - xm) * y).sum() / (w * (x - xm) ** 2).sum()
    return b, 1 / np.sqrt((w * (x - xm) ** 2).sum())


def curve(ax, ns, g, se, **kw):
    ok = g > 0
    ax.errorbar(ns[ok], g[ok] / g[ok][0], yerr=se[ok] / g[ok][0], marker="o", ms=3, elinewidth=0.8, **kw)


def logaxes(ax, title):
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel("n")
    ax.set_ylabel("G_n / G_256")
    ax.set_title(title, color=INK, fontsize=9)
    ax.axhline(1, color=INK2, lw=0.6)


fig, axs = plt.subplots(2, 3, figsize=(16, 10))
(a1, a2, a3), (a4, a5, a6) = axs
G = gains(opt["--p2p"], k=3)
nn = np.array([256, 8192])
for law, al, col in FORK:
    if law in G:
        curve(a1, *G[law], color=col, label=f"tail 0.02 (s/u)^-{al:g}")
        a1.plot(nn, (nn / 256) ** ((5 - al) / 3), color=col, lw=0.8, ls=(0, (1, 2)))
a1.plot([], [], color=INK2, lw=0.8, ls=(0, (1, 2)), label="heuristic n^((5 - alpha)/3)")
logaxes(a1, "(a) Exp(1) bulk below u = ln 50, power tail above: only alpha changes")
a1.legend(fontsize=7, loc="upper left")
for law, al, col in PARETO:
    if law in G:
        curve(a2, *G[law], color=col, label=f"Pareto({al:g})")
logaxes(a2, "(b) Pareto(alpha) weights")
a2.legend(fontsize=7, loc="lower left", ncol=2)
for law, lab, col, ls in BORDER:
    if law in G:
        curve(a3, *G[law], color=col, ls=ls, label=lab)
logaxes(a3, "(c) Borderline tails")
a3.legend(fontsize=7, loc="upper left")
print("fitted slope of log G_n over n >= 1024 against (5 - alpha)/3:")
for fam, mk, items in (("Exp bulk + power tail", "o", FORK), ("Pareto", "D", PARETO)):
    pts = [(al, *fit_slope(*G[law])) for law, al, _ in items if law in G]
    for al, b, e in pts:
        print(f"  {fam:22s} alpha={al:5.2f} slope={b:+.3f}({e:.3f}) heuristic {(5 - al) / 3:+.3f}")
    al, b, e = map(np.array, zip(*pts))
    a6.errorbar(al, b, yerr=e, ls="none", marker=mk, ms=5, color=INK if mk == "o" else ORANGE, label=fam)
alpha = np.linspace(2.6, 11, 300)
a6.plot(alpha, (5 - alpha) / 3, color=INK2, lw=0.8, label="(5 - alpha)/3")
a6.axhline(0, color=INK2, lw=0.6)
a6.axvline(5, color=INK2, lw=0.7, ls="--")
a6.set_xlabel("tail exponent alpha")
a6.set_ylabel("d log G_n / d log n, fitted over n in [1024, 8192]")
a6.set_title("(f) Growth rate of the large-weight contribution", color=INK, fontsize=9)
a6.legend(fontsize=7, loc="upper right")

# (d) Busemann Hurst exponent
a4.plot(alpha, np.where(alpha < 5, 3 / (1 + alpha), 0.5), color=INK, lw=1.0, label="Flory 3/(1+alpha); 1/2 for alpha > 5")
D = opt["--ring"][0] if opt["--ring"] else None
ring_groups = [(3.0, ["flory/L16384_pareto3_e0_r*", "flory/L4096_pareto3_e0_r*"]),
               (3.5, ["flory/L16384_pareto3.5_e0_r*", "flory/L4096_pareto3.5_e0_r*"]),
               (4.0, ["flory/L16384_pareto4_e0_r*", "flory/L4096_pareto4_e0_r*"]),
               (4.5, ["r2/L65536_pareto4.5_e0_r*", "heavy/L16384_pareto4.5_e0_r*"]),
               (5.5, ["r2/L65536_pareto5.5_e0_r*"]),
               (6.0, ["r2/L65536_pareto6_e0_r*", "heavy/L4096_pareto6_e0_r*"]),
               (10.0, ["heavy/L4096_pareto10_e0_r*"])]
for al, pats in ring_groups:
    pat = next((p for p in pats if D and glob.glob(f"{D}/{p}_meta.json")), None)
    if pat is None:
        continue
    r = compute(load_group(f"{D}/{pat}"))
    sel = (r["nH"] >= 60) & (r["nH"] <= 400)
    w = 1 / r["H_se"][sel] ** 2
    h, e = (r["H"][sel] * w).sum() / w.sum(), 1 / np.sqrt(w.sum())
    a4.errorbar([al], [h], yerr=[e], color=RED if al < 5 else GREEN, marker="o", ms=5, capsize=0)
    a4.annotate(f"L={r['L']}", (al, h), fontsize=6.5, color=INK2, xytext=(5, 4), textcoords="offset points")
a4.axvline(5, color=INK2, lw=0.7, ls="--")
a4.set_xlabel("Pareto tail exponent alpha")
a4.set_ylabel("Busemann local Hurst exponent, n in [60, 400]")
a4.set_title("(d) Horizontal Busemann increments, Pareto(alpha)", color=INK, fontsize=9)
a4.legend(fontsize=7, loc="upper right")

# (e) point-to-point chi
a5.plot(alpha, np.where(alpha < 5, 3 / (2 * alpha - 1), 1 / 3), color=INK, lw=1.0,
        label="Flory 3/(2 alpha - 1); 1/3 for alpha > 5")
summ = {}
for f in opt["--summary"]:
    summ.update(json.load(open(f)))
for law, al in [("pareto3", 3.0), ("pareto3.5", 3.5), ("pareto4", 4.0), ("pareto4.5", 4.5), ("pareto5", 5.0),
                ("pareto5.25", 5.25), ("pareto6", 6.0), ("pareto10", 10.0)]:
    if law not in summ:
        continue
    rows = [r for n, r in summ[law].items() if int(n) >= 1024 and "chi_iqr" in r]
    if not rows:
        continue
    w = np.array([1 / r["chi_iqr_se"] ** 2 for r in rows])
    c = np.array([r["chi_iqr"] for r in rows])
    a5.errorbar([al], [(c * w).sum() / w.sum()], yerr=[1 / np.sqrt(w.sum())], color=RED if al < 5 else GREEN,
                marker="o", ms=5, capsize=0)
a5.axvline(5, color=INK2, lw=0.7, ls="--")
a5.set_xlabel("Pareto tail exponent alpha")
a5.set_ylabel("local chi, weighted over n >= 1024")
a5.set_title("(e) Point-to-point fluctuation exponent, Pareto(alpha)", color=INK, fontsize=9)
a5.legend(fontsize=7, loc="upper right")
fig.suptitle("Heavy-tailed LPP: the large-weight contribution grows below alpha = 5, is constant at the s^-5 tail, "
             "and vanishes above", color=INK, y=1.02)
os.makedirs(F, exist_ok=True)
fig.tight_layout()
fig.savefig(f"{F}/fig12_threshold.png")
print("figure:", f"{F}/fig12_threshold.png")
