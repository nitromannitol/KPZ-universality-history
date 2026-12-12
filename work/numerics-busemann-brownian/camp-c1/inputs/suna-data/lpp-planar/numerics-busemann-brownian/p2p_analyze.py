"""Analysis of planar_p2p output: KPZ diagnostics per law and size (all results numerical).

Usage: python3 p2p_analyze.py DATADIR FIGDIR
For each law and n (chunks <law>_n<n>_c*.bin pooled):
  one point:  mean, sd, IQR, skewness, excess kurtosis of T = L(n,n); KS distance of the standardized law
              to the standardized Tracy-Widom GUE law (shape only; centering and scale are estimated);
  exponents:  local chi from IQR(2n)/IQR(n) and from Var(2n)/Var(n); local xi from the median of
              W = max |x - y| on the geodesic and from the IQR of M (geodesic displacement at x + y = n - 1);
  clipping:   P(T != T_clip) and the 90% quantile of (T - T_clip)/IQR(T) for the four caps;
  extremes:   median of the largest geodesic weight divided by IQR(T);
  profile:    Var(G(n-1+j, n-1-j) - T) / n^(2/3) at j = n^(2/3) (two-point profile increment);
  robust:     Kelly skewness (q90 + q10 - 2 q50)/(q90 - q10) and tail ratio (q90 - q10)/(q75 - q25), against TW;
  right tail: with Z = (T - median)/IQR and z_p the TW value of the same statistic at upper level p,
              P(Z > z_p)/p for p = 0.01 and 0.002 (equals 1 for an exact TW law; a power-law tail keeps it > 1).
Errors are bootstrap standard errors over samples (200 resamples).
"""
import glob
import json
import os
import re
import sys

import numpy as np

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "numerics-tracy-widom"))
from tw import REF, TW2  # noqa: E402

D, F = sys.argv[1], sys.argv[2]
rng = np.random.default_rng(1)
TWS = TW2()
TWMU, TWSD = REF["mean"], np.sqrt(REF["var"])
TWQ = lambda p: np.interp(p, TWS.F, TWS.s)
_q = {p: TWQ(p) for p in (0.10, 0.25, 0.5, 0.75, 0.90)}
TW_KELLY = (_q[0.90] + _q[0.10] - 2 * _q[0.5]) / (_q[0.90] - _q[0.10])
TW_TAILR = (_q[0.90] - _q[0.10]) / (_q[0.75] - _q[0.25])
TW_ZP = {p: (TWQ(1 - p) - _q[0.5]) / (_q[0.75] - _q[0.25]) for p in (0.01, 0.002)}


def robust(x):
    q10, q25, q50, q75, q90 = np.percentile(x, [10, 25, 50, 75, 90])
    return np.array([(q90 + q10 - 2 * q50) / (q90 - q10), (q90 - q10) / (q75 - q25)])


def tailx(x):
    q25, q50, q75 = np.percentile(x, [25, 50, 75])
    z = (x - q50) / (q75 - q25)
    return np.array([np.mean(z > TW_ZP[p]) / p for p in (0.01, 0.002)])


def load(law, n):
    recs, profs, js = [], [], None
    for f in sorted(glob.glob(f"{D}/{law}_n{n}_c*.json")):
        js = json.load(open(f))
        nd, NP = js["nd"], js["NP"]
        raw = np.fromfile(f[:-5] + ".bin", dtype=np.uint8)
        rs = nd * 8 + NP * 4
        k = raw.size // rs
        raw = raw[: k * rs].reshape(k, rs)
        recs.append(np.frombuffer(raw[:, : nd * 8].tobytes(), dtype=np.float64).reshape(k, nd))
        profs.append(np.frombuffer(raw[:, nd * 8:].tobytes(), dtype=np.float32).reshape(k, NP))
    if js is None:
        return None
    return js, np.concatenate(recs), np.concatenate(profs)


def iqr(x):
    q = np.percentile(x, [25, 75])
    return q[1] - q[0]


def shape(x):
    z = (x - x.mean()) / x.std()
    return np.array([np.mean(z ** 3), np.mean(z ** 4) - 3])


def ks_std(x):
    z = np.sort((x - x.mean()) / x.std())
    Fz = TWS.cdf(TWMU + TWSD * z)
    i = np.arange(1, len(z) + 1) / len(z)
    return max(np.max(i - Fz), np.max(Fz - (i - 1 / len(z))))


def boot(f, *arrs, B=200):
    m = len(arrs[0])
    vals = [f(*[a[idx] for a in arrs]) for idx in (rng.integers(0, m, m) for _ in range(B))]
    return np.std(vals, axis=0)


laws = sorted({re.match(r"(.+)_n\d+_c\d+\.json", os.path.basename(f)).group(1) for f in glob.glob(f"{D}/*_c*.json")})
NS = [256, 512, 1024, 2048, 4096, 8192, 16384, 32768]
out = {}
for law in laws:
    rows = {}
    for n in NS:
        L = load(law, n)
        if L is None:
            continue
        js, rec, prof = L
        K = js["K"]
        T = rec[:, 0]; Tc = rec[:, 1:1 + K]; W = rec[:, 1 + K]; M = rec[:, 2 + K]; top1 = rec[:, 3 + K]
        I = iqr(T)
        r = dict(N=len(T), mean=T.mean(), sd=T.std(), iqr=I, iqr_se=float(boot(iqr, T)))
        sh = shape(T); r["skew"], r["exkurt"] = sh; r["skew_se"], r["exkurt_se"] = boot(shape, T)
        r["ks"] = ks_std(T)
        r["kelly"], r["tailr"] = robust(T); r["kelly_se"], r["tailr_se"] = boot(robust, T)
        r["tail01"], r["tail002"] = tailx(T); r["tail01_se"], r["tail002_se"] = boot(tailx, T)
        r["W_med"] = np.median(W); r["M_iqr"] = iqr(M)
        r["clip_p"] = [float(np.mean(np.abs(T - Tc[:, k]) > 1e-9 * (1 + abs(T.mean())))) for k in range(K)]
        r["clip_q90"] = [float(np.percentile(T - Tc[:, k], 90) / I) for k in range(K)]
        r["caps"] = js["caps"]
        r["top1_rel"] = float(np.median(top1) / I)
        J, st = js["J"], js["stride"]
        offs = np.arange(-(J // st) * st, (J // st) * st + 1, st)
        j0 = int(round(n ** (2 / 3)))
        ip = np.argmin(np.abs(offs - j0)); im = np.argmin(np.abs(offs + j0))
        r["prof_var"] = float(0.5 * (np.var(prof[:, ip]) + np.var(prof[:, im])) / n ** (2 / 3))
        r["_T"], r["_W"], r["_M"] = T, W, M
        rows[n] = r
    ns = sorted(rows)
    for a, b in zip(ns, ns[1:]):
        if b != 2 * a:
            continue
        Ta, Tb = rows[a]["_T"], rows[b]["_T"]
        chi = 0.5 * np.log2(np.var(Tb) / np.var(Ta)) if True else 0
        ci = np.log2(iqr(Tb) / iqr(Ta))
        ci_se = np.hypot(rows[a]["iqr_se"] / rows[a]["iqr"], rows[b]["iqr_se"] / rows[b]["iqr"]) / np.log(2)
        xi_w = np.log2(np.median(rows[b]["_W"]) / np.median(rows[a]["_W"]))
        xi_m = np.log2(iqr(rows[b]["_M"]) / iqr(rows[a]["_M"]))
        rows[b].update(chi_iqr=ci, chi_iqr_se=ci_se, chi_var=chi, xi_W=xi_w, xi_M=xi_m)
    out[law] = {n: {k: v for k, v in r.items() if not k.startswith("_")} for n, r in rows.items()}

TWS_SK, TWS_KU = REF["skew"], REF["exkurt"]
print("All values numerical. TW-GUE: skewness %.4f, excess kurtosis %.4f, Kelly skewness %.4f, tail ratio %.4f; "
      "KPZ: chi = 1/3, xi = 2/3." % (TWS_SK, TWS_KU, TW_KELLY, TW_TAILR))
for law, rows in out.items():
    print(f"\n{law}")
    print(f"  {'n':>5} {'N':>6} {'IQR':>9} {'chi_IQR':>13} {'chi_var':>7} {'skew':>14} {'exkurt':>14} {'KS_std':>7} "
          f"{'xi_W':>6} {'xi_M':>6} {'P(T!=Tclip) caps n^.25,n^.30,.5n^1/3,2n^1/3':>44} {'top1/IQR':>8} {'profvar':>7}")
    for n, r in sorted(rows.items()):
        ch = f"{r['chi_iqr']:.3f}({r['chi_iqr_se']:.3f})" if "chi_iqr" in r else "-"
        cv = f"{r['chi_var']:.3f}" if "chi_var" in r else "-"
        xw = f"{r['xi_W']:.3f}" if "xi_W" in r else "-"
        xm = f"{r['xi_M']:.3f}" if "xi_M" in r else "-"
        cp = " ".join(f"{p:.3f}" for p in r["clip_p"])
        print(f"  {n:5d} {r['N']:6d} {r['iqr']:9.3f} {ch:>13} {cv:>7} {r['skew']:+.3f}({r['skew_se']:.3f}) "
              f"{r['exkurt']:+.3f}({r['exkurt_se']:.3f}) {r['ks']:7.4f} {xw:>6} {xm:>6} {cp:>44} {r['top1_rel']:8.3f} {r['prof_var']:7.3f}")
print("\nRobust shape and right tail (TW values: Kelly %.4f, tail ratio %.4f, tail excess 1, 1)" % (TW_KELLY, TW_TAILR))
for law, rows in out.items():
    print(f"\n{law}")
    print(f"  {'n':>5} {'N':>6} {'Kelly':>15} {'tail ratio':>15} {'P(Z>z_.01)/.01':>16} {'P(Z>z_.002)/.002':>17} {'q90 (T-Tclip)/IQR, cap 2n^1/3':>30}")
    for n, r in sorted(rows.items()):
        print(f"  {n:5d} {r['N']:6d} {r['kelly']:+.4f}({r['kelly_se']:.4f}) {r['tailr']:.4f}({r['tailr_se']:.4f}) "
              f"{r['tail01']:9.3f}({r['tail01_se']:.3f}) {r['tail002']:10.3f}({r['tail002_se']:.3f}) {r['clip_q90'][3]:30.4f}")
json.dump(out, open(f"{D}/p2p_summary.json", "w"), indent=1, default=float)

# ---------- figure ----------
import matplotlib  # noqa: E402

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.3, "savefig.dpi": 160, "savefig.bbox": "tight"})
COL = {"exp": INK, "unif": "#999999", "gauss": "#bbbbbb", "pareto3": "#7a0a0a", "pareto4.5": "#ec4647",
       "pareto5.25": "#f47230", "pareto6": "#f2a600", "pareto10": "#00b894", "lognorm1": "#257de0",
       "lognorm1.25": "#6a4ce2", "plog-1": "#ee7fac", "plog0": "#c2185b", "plog1": "#8e24aa", "plog2": "#3949ab"}
fig, axs = plt.subplots(2, 3, figsize=(14, 7.5))
panels = [("chi_iqr", "local chi from IQR(2n)/IQR(n)", 1 / 3), ("skew", "skewness of T", TWS_SK),
          ("kelly", "Kelly (quantile) skewness of T", TW_KELLY), ("tail01", "right-tail excess P(Z > z_0.01)/0.01", 1.0),
          ("xi_M", "local xi from IQR of midpoint displacement", 2 / 3), ("ks", "KS distance, standardized law vs standardized TW", 0)]
for ax, (key, title, ref) in zip(axs.flat, panels):
    for law, rows in out.items():
        ns = sorted(n for n in rows if (key is None or key in rows[n]))
        if not ns:
            continue
        y = [rows[n][key] for n in ns]
        ax.plot(ns, y, marker="o", ms=3, color=COL.get(law, INK2), label=law)
    if ref is not None:
        ax.axhline(ref, color=INK, lw=0.8, ls="--")
    ax.set_xscale("log")
    ax.set_title(title, color=INK, fontsize=9)
    ax.set_xlabel("n")
axs[0, 0].legend(fontsize=6.5, ncol=2)
fig.suptitle("Point-to-point LPP, KPZ diagnostics by weight law (dashed: KPZ / Tracy-Widom values)", color=INK)
os.makedirs(F, exist_ok=True)
fig.tight_layout()
fig.savefig(f"{F}/fig9_p2p.png")
print("\nfigure:", f"{F}/fig9_p2p.png")
