"""Figure 13: G_n = E[T - T_clip]/n^(1/3) against the expected excess above the cap in the n^(2/3) tube.

Usage: python3 gain_collapse.py FIGDIR DATADIR [DATADIR ...]
For cap c_n = m + 2 s n^(1/3) (m, s mean and standard deviation of the law; the ptail family uses the
caps of plog0), with G_n = E[T - T_clip]/n^(1/3) measured from the paired clipped copies, compare
    Pi_n = n^(4/3) E (w - c_n)_+ ,
the expected total excess above the cap over n^(5/3) sites (a tube of width n^(2/3) around the diagonal),
in units of n^(1/3). Pi_n is exact (computed from the law); G_n and the ratio C_n = G_n / Pi_n are numerical.
(a) G_n against Pi_n; (b) C_n against n with a fit C_inf + b n^(-1/3) to the laws with an Exp(1) bulk;
(c) Pi_n computed out to n = 1e12 (no simulation), simulated range shaded.
Proved (elementary): for c_n = m + kappa n^(1/3), Pi_n -> 0 iff t^5 P(w > t) -> 0 as t -> infinity, because
t^4 E (w - t)_+ <= sup_{s >= t} s^5 P(w > s) / 4 and t^4 E (w - t)_+ >= 2^-5 (2t)^5 P(w > 2t).
"""
import glob
import json
import math
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from clipgain import gains  # noqa: E402
from laws import excess  # noqa: E402
from p2p_jobs import moments  # noqa: E402

F, DIRS = sys.argv[1], sys.argv[2:]
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.3, "savefig.dpi": 160, "savefig.bbox": "tight"})
RED, INKC, BLUE, GREEN = "#ec4647", INK, "#257de0", "#00b894"
# law: (label, color by fate of s^5 P(w > s): red grows or alpha < 5, black constant, blue/green tends to 0)
LAWS = {
    "pareto3": ("Pareto(3)", "#7a0a0a"), "pareto3.5": ("Pareto(3.5)", "#a31515"), "pareto4": ("Pareto(4)", "#c62828"),
    "pareto4.5": ("Pareto(4.5)", RED), "pareto5": ("Pareto(5)", INKC), "ptail4.5": ("Exp bulk, s^-4.5 tail", RED),
    "ptail4.75": ("Exp bulk, s^-4.75 tail", "#f47230"), "plog-1": ("Exp bulk, s^-5 log s tail", "#f47230"),
    "plog0": ("Exp bulk, s^-5 tail", INKC),
    "ptail5.25": ("Exp bulk, s^-5.25 tail", "#519ced"), "plog1": ("Exp bulk, s^-5 / log s tail", "#519ced"),
    "plog2": ("Exp bulk, s^-5 / log^2 s tail", "#26a69a"), "pareto5.25": ("Pareto(5.25)", "#519ced"),
    "ptail5.5": ("Exp bulk, s^-5.5 tail", BLUE), "ptail6": ("Exp bulk, s^-6 tail", "#0f4a96"),
    "pareto6": ("Pareto(6)", "#0f4a96"), "pareto10": ("Pareto(10)", GREEN),
    "lognorm1": ("lognormal(1)", "#6a4ce2"), "lognorm1.25": ("lognormal(1.25)", "#8e24aa")}


def marker(law):
    return "o" if law.startswith(("ptail", "plog")) else "D" if law.startswith("pareto") else "s"


def cap_of(law, n):
    m, s = moments("plog0" if law.startswith("ptail") else law)
    return m + 2 * s * n ** (1 / 3)


def pi(law, n):
    return n ** (4 / 3) * excess(law, cap_of(law, n))


G = gains(DIRS, k=3)
caps = {}
for D in DIRS:
    for f in glob.glob(f"{D}/*_c0.json"):
        js = json.load(open(f))
        caps[(js["model"], js["n"])] = js["caps"][3]
fig, (a1, a2, a3) = plt.subplots(1, 3, figsize=(17, 5.4))
print("G_n (numerical), Pi_n = n^(4/3) E(w - c_n)_+ (exact), C_n = G_n / Pi_n")
exp_bulk = []
for law in LAWS:
    if law not in G:
        continue
    ns, g, se = G[law]
    for n in ns:  # the cap used in the runs must be the one assumed here
        assert abs(caps[(law, n)] - cap_of(law, n)) < 1e-6 * caps[(law, n)], (law, n)
    p = np.array([pi(law, n) for n in ns])
    ok = g > 0
    lab, col = LAWS[law]
    kw = dict(color=col, marker=marker(law), ms=3.5, elinewidth=0.8, label=lab)
    a1.errorbar(p[ok], g[ok], yerr=se[ok], **kw)
    a2.errorbar(ns[ok], g[ok] / p[ok], yerr=se[ok] / p[ok], **kw)
    if law.startswith(("ptail", "plog")):
        exp_bulk += [(n, gi / pi_, si / pi_) for n, gi, si, pi_ in zip(ns[ok], g[ok], se[ok], p[ok])]
    print(f"{law:>12} " + "  ".join(f"n={n}: G={gi:.4g} Pi={pi_:.4g} C={gi / pi_:.3f}"
                                     for n, gi, pi_ in zip(ns, g, p)))
lim = np.array([1e-3, 300])
a1.plot(lim, lim, color=INK2, lw=0.8, ls="--", label="G_n = Pi_n")
for ax in (a1,):
    ax.set_xscale("log")
    ax.set_yscale("log")
a1.set_xlabel("Pi_n = n^(4/3) E (w - c_n)_+   (exact)")
a1.set_ylabel("G_n = E[T - T_clip] / n^(1/3)   (numerical)")
a1.set_title("(a) G_n against Pi_n, one curve per law, n from 256 upward", color=INK, fontsize=9)
a1.legend(fontsize=6.3, ncol=2, loc="upper left")

n_, c_, e_ = map(np.array, zip(*exp_bulk))
X = np.vstack([np.ones_like(n_), n_ ** (-1 / 3)]).T
W = 1 / e_ ** 2
cov = np.linalg.inv(X.T @ (X * W[:, None]))
cinf, b = cov @ (X.T @ (W * c_))
chi2 = (W * (c_ - X @ np.array([cinf, b])) ** 2).sum()
print(f"fit over Exp-bulk laws: C_n = {cinf:.3f}({math.sqrt(cov[0, 0]):.3f}) + {b:.2f}({math.sqrt(cov[1, 1]):.2f}) "
      f"n^(-1/3), chi2 = {chi2:.1f} for {len(c_) - 2} degrees of freedom")
nn = np.geomspace(200, 40000, 100)
fitline, = a2.plot(nn, cinf + b * nn ** (-1 / 3), color=INK2, lw=0.9, ls="--",
                   label=f"fit {cinf:.2f} + {b:.1f} n^(-1/3) (Exp-bulk laws; legend of (a))")
a2.set_xscale("log")
a2.set_ylim(0, 2)
a2.set_xlabel("n")
a2.set_ylabel("C_n = G_n / Pi_n")
a2.set_title("(b) C_n = G_n / Pi_n", color=INK, fontsize=9)
a2.legend(handles=[fitline], fontsize=7, loc="lower left")

big = np.geomspace(256, 1e12, 120)
for law in ["pareto4.5", "pareto5", "plog-1", "plog0", "plog1", "plog2", "ptail5.5", "lognorm1", "lognorm1.25"]:
    lab, col = LAWS[law]
    p = np.array([pi(law, n) for n in big])
    a3.plot(big, p / p[0], color=col, label=lab, ls={"o": "-", "D": "--", "s": "-."}[marker(law)])
    if law.startswith("lognorm"):
        k = int(np.argmax(p))
        print(f"{law}: Pi_n is largest at n = {big[k]:.3g} (exact)")
a3.axvspan(256, 32768, color="#f0f0f0", lw=0)
a3.annotate("simulated", (600, 0.012), fontsize=7, color=INK2)
a3.set_xscale("log")
a3.set_yscale("log")
a3.set_ylim(1e-2, 1e2)
a3.set_xlabel("n")
a3.set_ylabel("Pi_n / Pi_256   (exact, no simulation)")
a3.set_title("(c) Pi_n out to n = 1e12: Pi_n -> 0 iff s^5 P(w > s) -> 0", color=INK, fontsize=9)
a3.legend(fontsize=6.5, loc="upper left")
fig.suptitle("Point-to-point LPP, cap c_n = m + 2 s n^(1/3): G_n = E[T - T_clip]/n^(1/3) is a nearly law-independent "
             "multiple of Pi_n = n^(4/3) E(w - c_n)_+", color=INK, y=1.03)
os.makedirs(F, exist_ok=True)
fig.tight_layout()
fig.savefig(f"{F}/fig13_gain_collapse.png")
print("figure:", f"{F}/fig13_gain_collapse.png")
