"""Compare simulated exponential LPP / FPP passage times with Tracy-Widom GUE.
Usage: python3 analyze.py DATADIR OUTDIR"""
import sys, json, glob, os, numpy as np
from scipy import stats
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tw import TW2, REF

datadir, outdir = sys.argv[1], sys.argv[2]
tw = TW2()

def moments(x):
    m = x.mean(); c = x - m; v = (c ** 2).mean()
    return np.array([m, v, (c ** 3).mean() / v ** 1.5, (c ** 4).mean() / v ** 2 - 3])

def boot_se(x, B=200):
    rs = np.random.RandomState(12345)
    bs = np.array([moments(x[rs.randint(0, len(x), len(x))]) for _ in range(B)])
    return bs.std(axis=0)

def ks_dist(x, cdf):
    x = np.sort(x); N = len(x); F = cdf(x)
    return max(np.max(np.arange(1, N + 1) / N - F), np.max(F - np.arange(N) / N))

# standardized TW-GUE and standardized (-TW-GUE)
sdTW = np.sqrt(REF["var"])
cdf_tw_std = lambda z: tw.cdf(REF["mean"] + sdTW * z)
cdf_negtw_std = lambda z: 1.0 - tw.cdf(REF["mean"] - sdTW * z)

res = {"lpp": [], "fpp": []}
lpp = {}
for f in sorted(glob.glob(f"{datadir}/lpp_n*.npy"), key=lambda s: int(s.split("_n")[1][:-4])):
    n = int(f.split("_n")[1][:-4]); L = np.load(f); lpp[n] = L
    chi = (L - 4 * n) / (2 ** (4 / 3) * n ** (1 / 3))
    mo, se = moments(chi), boot_se(chi)
    D = ks_dist(chi, tw.cdf); p = stats.kstest(chi, tw.cdf).pvalue
    z = (chi - chi.mean()) / chi.std()
    res["lpp"].append(dict(n=n, N=len(L), mean=mo[0], var=mo[1], skew=mo[2], exkurt=mo[3],
        se_mean=se[0], se_var=se[1], se_skew=se[2], se_exkurt=se[3], ks=D, ks_p=p,
        ks_floor=0.8687 / np.sqrt(len(L)),
        ks_shape_tw=ks_dist(z, cdf_tw_std), ks_shape_gauss=ks_dist(z, stats.norm.cdf)))
fpp = {}
for f in sorted(glob.glob(f"{datadir}/fpp_n*_c3.npy"), key=lambda s: int(s.split("_n")[1].split("_")[0])):
    n = int(f.split("_n")[1].split("_")[0]); T = np.load(f); fpp[n] = T
    mo, se = moments(T), boot_se(T)
    z = (T - T.mean()) / T.std()
    res["fpp"].append(dict(n=n, N=len(T), mean_over_n=mo[0] / n, var=mo[1], skew=mo[2], exkurt=mo[3],
        se_mean=se[0], se_var=se[1], se_skew=se[2], se_exkurt=se[3],
        ks_shape_negtw=ks_dist(z, cdf_negtw_std), ks_shape_gauss=ks_dist(z, stats.norm.cdf)))
# box-size check for FPP at n=128
bc = {}
for c in (3, 6):
    T = np.load(f"{datadir}/fpp_n128_c{c}.npy"); mo, se = moments(T), boot_se(T); bc[c] = dict(mo=mo.tolist(), se=se.tolist())
res["fpp_box_check_n128"] = bc
# Rate fits. LPP: least-squares log-log slopes of KS distance, |mean error| and
# |variance error| over 25 <= n <= 400, where the finite-n bias is well above
# sampling noise (for n >= 800 all three are at noise level).
ln = np.array([r["n"] for r in res["lpp"]]); merr = np.array([r["mean"] for r in res["lpp"]]) - REF["mean"]
verr = np.array([r["var"] for r in res["lpp"]]) - REF["var"]
ks = np.array([r["ks"] for r in res["lpp"]])
sel = (ln >= 25) & (ln <= 400)
slope = lambda y: np.polyfit(np.log(ln[sel]), np.log(np.abs(y[sel])), 1)[0]
res["fit_lpp_slopes_25_400"] = dict(ks=slope(ks), mean_err=slope(merr), var_err=slope(verr))
# FPP: local variance exponents log2(Var T_{2n} / Var T_n), and weighted
# least-squares extrapolation skew(n) = s_inf + a n^{-beta} on n >= 64 for two
# assumed correction exponents beta (the answer depends on beta: heuristic only).
fn = np.array([r["n"] for r in res["fpp"]]); fv = np.array([r["var"] for r in res["fpp"]])
res["fpp_local_var_exponents"] = {f"{fn[i]}->{fn[i+1]}": float(np.log(fv[i + 1] / fv[i]) / np.log(fn[i + 1] / fn[i])) for i in range(len(fn) - 1)}
fsk = np.array([r["skew"] for r in res["fpp"]]); fse = np.array([r["se_skew"] for r in res["fpp"]]); s64 = fn >= 64
ext = {}
for beta in (1 / 3, 2 / 3):
    A = np.c_[np.ones(s64.sum()), fn[s64] ** (-beta)] / fse[s64][:, None]
    coef = np.linalg.lstsq(A, fsk[s64] / fse[s64], rcond=None)[0]
    ext[f"beta={beta:.3f}"] = dict(s_inf=float(coef[0]), se=float(np.sqrt(np.linalg.inv(A.T @ A)[0, 0])))
res["fpp_skew_extrapolation"] = ext
json.dump(res, open(f"{outdir}/results.json", "w"), indent=1, default=float)

# ---------- tables ----------
with open(f"{outdir}/results.md", "w") as fo:
    fo.write("## Exponential LPP, chi_n = (L(n,n) - 4n) / (2^{4/3} n^{1/3})\n\n")
    fo.write(f"TW-GUE: mean {REF['mean']:.4f}, var {REF['var']:.4f}, skew {REF['skew']:.4f}, exkurt {REF['exkurt']:.4f}\n\n")
    fo.write("| n | samples | mean (±SE) | var (±SE) | skew (±SE) | ex. kurt (±SE) | KS dist to F2 | KS p-value | KS noise floor |\n|---|---|---|---|---|---|---|---|---|\n")
    for r in res["lpp"]:
        fo.write(f"| {r['n']} | {r['N']} | {r['mean']:.4f} ± {r['se_mean']:.4f} | {r['var']:.4f} ± {r['se_var']:.4f} | "
                 f"{r['skew']:.4f} ± {r['se_skew']:.4f} | {r['exkurt']:.4f} ± {r['se_exkurt']:.4f} | {r['ks']:.4f} | {r['ks_p']:.3g} | {r['ks_floor']:.4f} |\n")
    fo.write("\n## Exponential FPP (Exp(1) edge weights), T(0, n e1); standardized shape vs -TW-GUE (skew -0.2241, exkurt 0.0934)\n\n")
    fo.write("| n | samples | E T / n | Var T | skew (±SE) | ex. kurt (±SE) | KS(std, -TW std) | KS(std, Gaussian) |\n|---|---|---|---|---|---|---|---|\n")
    for r in res["fpp"]:
        fo.write(f"| {r['n']} | {r['N']} | {r['mean_over_n']:.5f} | {r['var']:.3f} | {r['skew']:.4f} ± {r['se_skew']:.4f} | "
                 f"{r['exkurt']:.4f} ± {r['se_exkurt']:.4f} | {r['ks_shape_negtw']:.4f} | {r['ks_shape_gauss']:.4f} |\n")
    fo.write("\n## LPP standardized-shape KS (same footing as FPP)\n\n| n | KS(std, TW std) | KS(std, Gaussian) |\n|---|---|---|\n")
    for r in res["lpp"]:
        fo.write(f"| {r['n']} | {r['ks_shape_tw']:.4f} | {r['ks_shape_gauss']:.4f} |\n")
    sl = res["fit_lpp_slopes_25_400"]
    fo.write(f"\n## Rate fits\n\nLPP log-log slopes over 25 <= n <= 400: KS distance {sl['ks']:.3f}, "
             f"|mean error| {sl['mean_err']:.3f}, |variance error| {sl['var_err']:.3f} (El Karoui's proved rate: -2/3).\n\n")
    fo.write("FPP local variance exponents: " + ", ".join(f"{k}: {v:.3f}" for k, v in res["fpp_local_var_exponents"].items()) + " (KPZ prediction 2/3).\n\n")
    fo.write("FPP skewness extrapolation s_inf (heuristic; depends on assumed correction exponent beta): "
             + ", ".join(f"{k}: {v['s_inf']:.4f} ± {v['se']:.4f}" for k, v in ext.items()) + " (-TW-GUE: -0.2241).\n")
    fo.write("\n## FPP box check at n = 128 (half-width h = ceil(c n^{2/3}))\n\n| c | h | mean (±SE) | var (±SE) | skew (±SE) | ex. kurt (±SE) |\n|---|---|---|---|---|---|\n")
    for c in (3, 6):
        mo, se = bc[c]["mo"], bc[c]["se"]
        fo.write(f"| {c} | {int(np.ceil(c * 128 ** (2 / 3)))} | {mo[0]:.4f} ± {se[0]:.4f} | {mo[1]:.4f} ± {se[1]:.4f} | {mo[2]:.4f} ± {se[2]:.4f} | {mo[3]:.4f} ± {se[3]:.4f} |\n")
print(open(f"{outdir}/results.md").read())

# ---------- figures ----------
C1, C2, C3 = "#257de0", "#f47230", "#00b894"
TXT, TXT2, GRID = "#191919", "#666666", "#e6e6e6"
plt.rcParams.update({"font.size": 10, "axes.edgecolor": TXT2, "axes.labelcolor": TXT, "xtick.color": TXT2,
                     "ytick.color": TXT2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.8,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False})

# Fig 1: LPP histogram at largest n vs TW and Gaussian (linear + log)
nmax = max(lpp); chi = (lpp[nmax] - 4 * nmax) / (2 ** (4 / 3) * nmax ** (1 / 3))
s = np.linspace(-7, 3, 600)
fig, ax = plt.subplots(1, 2, figsize=(11, 4))
for a, logy in zip(ax, (False, True)):
    h, e = np.histogram(chi, bins=np.linspace(-7, 3, 81), density=True)
    a.bar(0.5 * (e[1:] + e[:-1]), h, width=(e[1] - e[0]) * 0.9, color="#b6d5f8", label=f"simulated, n={nmax}, {len(chi):,} samples")
    a.plot(s, tw.pdf(s), color=C1, lw=2, label="Tracy–Widom GUE density")
    a.plot(s, stats.norm.pdf(s, chi.mean(), chi.std()), color=C2, lw=2, ls="--", label="Gaussian, same mean & variance")
    a.set_xlabel(r"$\chi_n=(L(n,n)-4n)/(2^{4/3}n^{1/3})$")
    if logy: a.set_yscale("log"); a.set_ylim(1e-5, 1); a.set_title("log scale (tails)", color=TXT, loc="left")
    else: a.set_title("linear scale", color=TXT, loc="left")
fig.suptitle(f"Exponential LPP vs Tracy–Widom GUE (simulated, n = {nmax})", color=TXT, x=0.01, ha="left")
hd, lb = ax[0].get_legend_handles_labels(); fig.legend(hd, lb, loc="lower center", ncol=3, fontsize=9, frameon=False)
fig.tight_layout(rect=[0, 0.07, 1, 0.92]); fig.savefig(f"{outdir}/fig1_lpp_histogram.png", dpi=150); plt.close(fig)

# Fig 2: LPP convergence in n
R = res["lpp"]; nn = np.array([r["n"] for r in R])
fig, ax = plt.subplots(1, 3, figsize=(14, 4))
a = ax[0]
a.errorbar(nn, np.abs(merr), yerr=[r["se_mean"] for r in R], color=C1, lw=2, marker="o", ms=6, capsize=3, label=r"$|E\chi_n - E\,TW|$")
a.errorbar(nn, ks, color=C2, lw=2, marker="s", ms=6, label="KS distance to $F_2$")
a.plot(nn, [r["ks_floor"] for r in R], color=TXT2, lw=1.2, ls=":", label="KS sampling-noise level ($0.87/\\sqrt{N}$)")
ref = np.abs(merr[2]) * (nn / nn[2]) ** (-2 / 3)
a.plot(nn, ref, color=TXT2, lw=1, ls="--", label=r"slope $n^{-2/3}$")
a.set_xscale("log"); a.set_yscale("log"); a.set_xlabel("n"); a.legend(fontsize=8); a.set_title("distance to TW", color=TXT, loc="left")
for a, key, lab in ((ax[1], "skew", "skewness"), (ax[2], "exkurt", "excess kurtosis")):
    a.errorbar(nn, [r[key] for r in R], yerr=[r["se_" + key] for r in R], color=C1, lw=2, marker="o", ms=6, capsize=3, label="simulated LPP")
    a.axhline(REF[key], color=C3, lw=2, label=f"TW-GUE ({REF[key]:.4f})"); a.axhline(0, color=TXT2, lw=1, ls=":", label="Gaussian (0)")
    a.set_xscale("log"); a.set_xlabel("n"); a.set_title(lab, color=TXT, loc="left"); a.legend(fontsize=8)
fig.suptitle("Exponential LPP: convergence to Tracy–Widom GUE as n grows (simulated)", color=TXT, x=0.01, ha="left")
fig.tight_layout(rect=[0, 0, 1, 0.92]); fig.savefig(f"{outdir}/fig2_lpp_convergence.png", dpi=150); plt.close(fig)

# Fig 3: FPP standardized shape vs n, with LPP for comparison
F = res["fpp"]; fnn = np.array([r["n"] for r in F])
fig, ax = plt.subplots(1, 3, figsize=(14, 4))
for a, key, lab, sgn in ((ax[0], "skew", "skewness", -1), (ax[1], "exkurt", "excess kurtosis", 1)):
    a.errorbar(fnn, [r[key] for r in F], yerr=[r["se_" + key] for r in F], color=C2, lw=2, marker="s", ms=6, capsize=3, label="FPP  T(0, n e₁)")
    a.errorbar(nn, [sgn * r[key] for r in R], yerr=[r["se_" + key] for r in R], color=C1, lw=2, marker="o", ms=6, capsize=3,
               label="LPP  L(n,n)" + (" (sign flipped)" if sgn < 0 else ""))
    a.axhline(sgn * REF[key], color=C3, lw=2, label=f"−TW-GUE ({sgn*REF[key]:.4f})"); a.axhline(0, color=TXT2, lw=1, ls=":", label="Gaussian (0)")
    a.set_xscale("log"); a.set_xlabel("n"); a.set_title(lab + " of passage time", color=TXT, loc="left"); a.legend(fontsize=8)
a = ax[2]; nf = max(fpp); z = (fpp[nf] - fpp[nf].mean()) / fpp[nf].std(); zz = np.linspace(-4.5, 5, 600)
h, e = np.histogram(z, bins=np.linspace(-4.5, 5, 61), density=True)
a.bar(0.5 * (e[1:] + e[:-1]), h, width=(e[1] - e[0]) * 0.9, color="#fdd8c4", label=f"FPP standardized, n={nf}")
a.plot(zz, sdTW * tw.pdf(REF["mean"] - sdTW * zz), color=C3, lw=2, label="standardized −TW-GUE")
a.plot(zz, stats.norm.pdf(zz), color=TXT2, lw=1.5, ls="--", label="standard Gaussian")
a.set_yscale("log"); a.set_ylim(1e-4, 5); a.set_title("standardized density (log scale)", color=TXT, loc="left"); a.legend(loc="upper left", fontsize=8)
fig.suptitle("Exponential FPP: shape of the fluctuations vs −TW-GUE (simulated; constants unknown, so only shape is tested)", color=TXT, x=0.01, ha="left")
fig.tight_layout(rect=[0, 0, 1, 0.92]); fig.savefig(f"{outdir}/fig3_fpp_shape.png", dpi=150); plt.close(fig)
print("figures written")
