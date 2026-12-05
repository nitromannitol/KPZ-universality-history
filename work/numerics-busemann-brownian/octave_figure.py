"""Figure 10: normalized Busemann spectrum and its gain per octave, by weight law (numerical).

Usage: python3 octave_figure.py DATADIR FIGDIR
Left: S(n)/Var I_0 at n = 1/q. Right: D(n) = [S(at n) - S(at n/2)]/Var I_0 with jackknife errors.
A finite diffusion coefficient (Brownian limit) needs D(n) -> 0. Groups whose files are missing are skipped;
when the L = 65536 runs (DATADIR/r2) exist they replace the L = 16384 curves of the same law.
"""
import glob
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from heff_scan import compute  # noqa: E402
from ringlib import load_group  # noqa: E402

D, F = sys.argv[1], sys.argv[2]
BLUE = {"0.6": "#84b9f3", "0.7": "#519ced", "0.8": "#257de0", "0.9": "#1b64be", "1.0": "#0f4a96"}
GROUPS = [  # label, [patterns in order of preference], color, marker
    ("uniform", ["unif_L65536_r*", "unif_L16384_r*"], "#999999", "s"),
    *[(f"lognormal sigma={s}", [f"r2/L65536_lognorm_e{s}_r*", f"heavy/L16384_lognorm_e{s}_r*"], c, "o")
      for s, c in BLUE.items()],
    ("Pareto(6)", ["r2/L65536_pareto6_e0_r*", "heavy/L4096_pareto6_e0_r*"], "#f2a600", "D"),
    ("Pareto(5.5)", ["r2/L65536_pareto5.5_e0_r*"], "#f47230", "D"),
    ("Pareto(4.5)", ["r2/L65536_pareto4.5_e0_r*", "heavy/L16384_pareto4.5_e0_r*"], "#ec4647", "D"),
]
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.6, "savefig.dpi": 160, "savefig.bbox": "tight"})
fig, (a1, a2) = plt.subplots(1, 2, figsize=(12.5, 4.8))
for lab, pats, col, mk in GROUPS:
    pat = next((p for p in pats if glob.glob(f"{D}/{p}_meta.json")), None)
    if pat is None:
        continue
    r = compute(load_group(f"{D}/{pat}"))
    tag = f"{lab}  (L={r['L']}, {r['nrep']} rep.)"
    a1.plot(r["n"], r["S"], color=col, marker=mk, ms=3.5, label=tag)
    ok = r["D_se"] < 0.08
    a2.errorbar(r["nD"][ok], r["D"][ok], yerr=r["D_se"][ok], color=col, marker=mk, ms=3.5, capsize=0,
                elinewidth=0.9, label=tag)
for ax in (a1, a2):
    ax.set_xscale("log")
    ax.set_xlabel("n = 1/q (number of increments)")
a2.axhline(0, color=INK, lw=0.8)
a1.set_ylabel("S(q) / Var I_0")
a2.set_ylabel("D(n): gain of S / Var I_0 over the octave [n/2, n]")
a1.set_title("Normalized spectrum (a plateau means a finite diffusion coefficient)", color=INK, fontsize=9)
a2.set_title("Gain per octave (Brownian limit needs D -> 0)", color=INK, fontsize=9)
a1.legend(fontsize=7, loc="upper left")
fig.suptitle("Ring-stationary horizontal Busemann increments: lognormal crossover versus Pareto(4.5) growth",
             color=INK, y=1.03)
os.makedirs(F, exist_ok=True)
fig.tight_layout()
fig.savefig(f"{F}/fig10_octave_gain.png")
print("figure:", f"{F}/fig10_octave_gain.png")
