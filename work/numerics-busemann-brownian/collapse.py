"""Do deviations from Tracy-Widom depend on the law only through the large-weight count? (numerical)

Usage: python3 collapse.py SUMMARY_JSON [SUMMARY_JSON ...] FIGDIR
Reads p2p_summary.json files written by p2p_analyze.py. For each law and n, with m the mean weight and
IQR_n the interquartile range of T = L(n,n), the large-weight count at level theta is
    Lambda_n(theta) = 2 n^(5/3) P(w > m + theta IQR_n),
the expected number of sites in the tube |x - y| <= n^(2/3) whose weight exceeds the mean by theta
fluctuation units (exact tails, no fitting). Heuristic: KPZ needs Lambda_n(theta) -> 0 for every theta > 0,
which holds iff s^5 P(w > s) -> 0, given IQR_n of order n^(1/3).
Printed against Lambda_n(1): skewness excess (TW 0.2241), right-tail excess P(Z > z_0.01)/0.01 - 1 (TW 0),
and the median share of T's IQR carried by the largest geodesic weight.
"""
import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from laws import mean, tail  # noqa: E402

*files, F = sys.argv[1:]
rows = []
for f in files:
    for law, by_n in json.load(open(f)).items():
        m = mean(law)
        for n, r in by_n.items():
            n = int(n)
            lam = {th: 2 * n ** (5 / 3) * tail(law, m + th * r["iqr"]) for th in (0.5, 1.0, 2.0)}
            rows.append(dict(law=law, n=n, N=r["N"], lam=lam, skx=r["skew"] - 0.2241, sk_se=r["skew_se"],
                             tx=r.get("tail01", np.nan) - 1, tx_se=r.get("tail01_se", np.nan),
                             top=r["top1_rel"], clip=r["clip_q90"][3]))
rows.sort(key=lambda r: r["lam"][1.0])
print("All values numerical except Lambda (exact from the law and the measured IQR).")
print(f"{'law':>11} {'n':>5} {'Lam(.5)':>9} {'Lam(1)':>9} {'Lam(2)':>9} {'skew-TW':>15} {'tail01-1':>15} {'top1/IQR':>8}")
for r in rows:
    print(f"{r['law']:>11} {r['n']:5d} {r['lam'][0.5]:9.3g} {r['lam'][1.0]:9.3g} {r['lam'][2.0]:9.3g} "
          f"{r['skx']:+.3f}({r['sk_se']:.3f}) {r['tx']:+.3f}({r['tx_se']:.3f}) {r['top']:8.3f}")

import matplotlib  # noqa: E402

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "savefig.dpi": 160, "savefig.bbox": "tight"})
COL = {"exp": INK, "unif": "#999999", "gauss": "#bbbbbb", "pareto3": "#7a0a0a", "pareto3.5": "#a31515",
       "pareto4": "#c62828", "pareto4.5": "#ec4647", "pareto5.25": "#f47230", "pareto6": "#f2a600",
       "pareto10": "#00b894", "lognorm1": "#257de0", "lognorm1.25": "#6a4ce2", "plog-1": "#ee7fac",
       "plog0": "#c2185b", "plog1": "#8e24aa", "plog2": "#3949ab"}
fig, axs = plt.subplots(1, 3, figsize=(15, 4.6))
laws = sorted({r["law"] for r in rows})
for law in laws:
    rr = sorted([r for r in rows if r["law"] == law], key=lambda r: r["n"])
    x = np.array([max(r["lam"][1.0], 1e-6) for r in rr])
    for ax, key, se in ((axs[0], "skx", "sk_se"), (axs[1], "tx", "tx_se")):
        y = np.array([r[key] for r in rr]); e = np.array([r[se] for r in rr])
        ax.errorbar(x, y, yerr=e, color=COL.get(law, INK2), marker="o", ms=3.5, lw=1.2, elinewidth=0.8, label=law)
    axs[2].plot(x, [r["top"] for r in rr], color=COL.get(law, INK2), marker="o", ms=3.5, lw=1.2, label=law)
for ax, t in zip(axs, ["skewness minus TW value", "right-tail excess P(Z > z_0.01)/0.01 - 1",
                       "median largest geodesic weight / IQR(T)"]):
    ax.set_xscale("log")
    ax.set_xlabel("Lambda_n(1): expected tube sites with w > mean + IQR(T_n)")
    ax.set_title(t, color=INK, fontsize=9)
    ax.axhline(0, color=INK, lw=0.8)
axs[2].legend(fontsize=6.5, ncol=2)
fig.suptitle("Point-to-point LPP: deviation from Tracy-Widom against the large-weight count "
             "(each curve: one law, n = 256 to 8192 increasing along it)", color=INK, y=1.03)
os.makedirs(F, exist_ok=True)
fig.tight_layout()
fig.savefig(f"{F}/fig11_collapse.png")
print("figure:", f"{F}/fig11_collapse.png")
