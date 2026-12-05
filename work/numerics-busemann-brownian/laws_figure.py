"""Figure comparing weight laws: sign and size of the dependence of horizontal Busemann increments.

Usage: python3 laws_figure.py DATADIR FIGDIR
Left: C(1)/C(0) at L = 1024 for every law simulated, grouped by the shape of the weight density
(log-concave, log-convex, exponential, neither). Right: spectral density S(q)/Var(I_0) at L = 1024
(dashed) and L = 4096 (solid) for the laws with tails heavier than exponential, with Exp(1) and U[0,1].
A finite positive limit of S(q) as q -> 0 is the Brownian scenario. All values are numerical.
"""
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ringlib import jackknife, load_group, spectrum_from_R, stat_S

D, F = sys.argv[1], sys.argv[2]
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.3, "savefig.dpi": 160, "savefig.bbox": "tight"})

# (label, pattern at L = 1024, density class)
LAWS = [
    ("Bernoulli(0.7)", "scan/bern0.7_e0.0_r*", "neither"),
    ("Bernoulli(0.5)", "scan/bern0.5_e0.0_r*", "neither"),
    ("Bernoulli(0.2)", "scan/bern0.2_e0.0_r*", "neither"),
    ("U[0,1]", "unif_L1024_r*", "concave"),
    ("N(0,1)", "gauss_L1024_r*", "concave"),
    ("Gamma(4)", "gammafam/gamma4_e0_r*", "concave"),
    ("Exp(1)+N(0,1)", "pexp_L1024_r*", "concave"),
    ("Gamma(2)", "gammafam/gamma2_e0_r*", "concave"),
    ("Exp(1)", "exp_L1024_r*", "exp"),
    ("hyperexponential", "gammafam/hyp0.5_e0_r*", "convex"),
    ("Gamma(1/2)", "gammafam/gamma0.5_e0_r*", "convex"),
    ("Gamma(1/4)", "gammafam/gamma0.25_e0_r*", "convex"),
    ("Pareto(10)", "heavy/pareto10_e0_r*", "convex"),
    ("Pareto(6)", "heavy/pareto6_e0_r*", "convex"),
    ("Pareto(4.5)", "heavy/pareto4.5_e0_r*", "convex"),
    ("Weibull(1/2)", "heavy/weib0.5_e0_r*", "convex"),
    ("lognormal", "heavy/lognorm_e1.0_r*", "neither"),
]
CLS = {"concave": ("#257de0", "log-concave density"), "convex": ("#ec4647", "log-convex density"),
       "exp": (INK, "exponential (both)"), "neither": ("#999999", "neither")}


def c1(pat):
    g = load_group(f"{D}/{pat}")
    L = g["L"]
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)
    m = np.arange(1, 9)
    q = 2 * np.pi * m / L

    def f(s):
        R = s[:-1] / s[-1]
        S = spectrum_from_R(R, L)
        s0 = np.polyfit(q, S[m], 1)[1]
        C = R + s0 / L
        return np.array([C[1] / C[0]])

    e, s = jackknife(blocks, f)
    return e[0], s[0]


fig, axs = plt.subplots(1, 2, figsize=(12, 4.6), gridspec_kw=dict(width_ratios=[1, 1.15]))
ax = axs[0]
vals = [(lab, *c1(pat), cls) for lab, pat, cls in LAWS]
y = np.arange(len(vals))[::-1]
seen = set()
for yi, (lab, e, s, cls) in zip(y, vals):
    col, name = CLS[cls]
    ax.errorbar(e, yi, xerr=2 * s, color=col, marker="o", ms=5, ls="none",
                label=name if cls not in seen else None)
    seen.add(cls)
ax.axvline(0, color=INK2, lw=0.8)
ax.set_yticks(y)
ax.set_yticklabels([v[0] for v in vals])
ax.set_xlabel(r"$C(1)/C(0)$, correlation of adjacent increments (L = 1024)")
ax.grid(axis="y", visible=False)
ax.legend(fontsize=7, loc="center left")
ax.set_title("Sign of the dependence follows the shape of the density", color=INK, fontsize=9)

ax = axs[1]
SPEC = [("Exp(1)", "exp_L1024_r*", "exp_L4096_r*", INK), ("U[0,1]", "unif_L1024_r*", "unif_L4096_r*", "#999999"),
        ("Pareto(10)", "heavy/pareto10_e0_r*", "heavy/L4096_pareto10_e0_r*", "#00b894"),
        ("Pareto(6)", "heavy/pareto6_e0_r*", "heavy/L4096_pareto6_e0_r*", "#6a4ce2"),
        ("Weibull(1/2)", "heavy/weib0.5_e0_r*", "heavy/L4096_weib0.5_e0_r*", "#257de0"),
        ("lognormal", "heavy/lognorm_e1.0_r*", "heavy/L4096_lognorm_e1.0_r*", "#f47230"),
        ("Pareto(4.5)", "heavy/pareto4.5_e0_r*", "heavy/L4096_pareto4.5_e0_r*", "#ec4647")]
for lab, p1, p4, col in SPEC:
    for pat, ls, lw in ((p1, "--", 1.0), (p4, "-", 1.4)):
        try:
            g = load_group(f"{D}/{pat}")
        except FileNotFoundError:
            continue
        R0 = g["Rs"][:, 0].sum() / g["cnt"].sum()
        q, S, se = stat_S(g, per_decade=6)
        sel = q < 1.0
        if ls == "-":
            ax.fill_between(q[sel], (S[sel] - 2 * se[sel]) / R0, (S[sel] + 2 * se[sel]) / R0, color=col, alpha=0.18, lw=0)
        ax.plot(q[sel], S[sel] / R0, color=col, ls=ls, lw=lw, label=lab if ls == "-" else None)
        if ls == "-":
            ax.text(q[sel][0] * 0.85, S[sel][0] / R0, lab, color=INK2, fontsize=7, ha="right", va="center")
ax.set_xscale("log")
ax.set_xlim(4e-4, 1.0)
ax.set_xlabel("wavenumber q")
ax.set_ylabel(r"$S(q)/\mathrm{Var}\,I_0$")
ax.legend(fontsize=7, loc="upper right", title="solid L = 4096 (2 s.e. band), dashed L = 1024", title_fontsize=7)
ax.set_title("Brownian limit needs a finite plateau as q -> 0", color=INK, fontsize=9)
os.makedirs(F, exist_ok=True)
fig.tight_layout()
fig.savefig(f"{F}/fig8_laws.png")
plt.close(fig)
print("written", f"{F}/fig8_laws.png")
for lab, e, s, cls in vals:
    print(f"{lab:18s} {cls:8s} C(1)/C(0) = {e:+.4f} ({s:.4f})")
