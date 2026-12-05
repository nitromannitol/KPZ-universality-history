"""Analysis of the ring runs: is the horizontal Busemann process Brownian?

Usage: python3 analyze.py DATADIR FIGDIR
Writes FIGDIR/*.png and DATADIR/summary.json, and prints a summary.

Notation. On the ring Z_L with mean increment mu, x_j = I_j - mu, S_n = x_0 + ... + x_{n-1}
(so S_n = B((0,0),(n,0)) - n mu along a horizontal row), R(k) = circular autocovariance,
V(n) = Var S_n, Q(n) = V(n) L / (n (L - n)).
If the planar process has summable covariance C(k) with sigma^2 = sum_k C(k) > 0, and the ring law is
the planar law conditioned on the total sum (exact for Exp(1) weights, where the ring law is Dirichlet),
then R(k) = C(k) - sigma^2 / L and V_L(n) = V(n) - sigma^2 n^2 / L, so Q(n) -> sigma^2 for 1 << n.
"""
import json
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ringlib import V_from_R, dirichlet_window_moments, jackknife, load_group, stat_J, stat_moments

D, F = sys.argv[1], sys.argv[2]
os.makedirs(F, exist_ok=True)
MODELS = [("exp", "Exp(1)"), ("gauss", "N(0,1)"), ("pexp", "Exp(1) + N(0,1)"), ("unif", "U[0,1]")]
COL = {"exp": "#257de0", "gauss": "#f47230", "pexp": "#00b894", "unif": "#6a4ce2"}
LS = {1024: dict(ls="-", marker="o", ms=3), 4096: dict(ls="-", marker="s", ms=3)}
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.4, "savefig.dpi": 160, "savefig.bbox": "tight"})


def analyse(g):
    L = g["L"]
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)
    n = np.arange(1, L // 2 + 1)
    Kp = L // 16          # truncation for the long-run variance estimate

    def stats(s):
        R = s[:-1] / s[-1]
        V = V_from_R(R, L)
        Q = V * L / (n * (L - n))
        # sigma^2(K) = sum_{|k|<=K} R(k) / (1 - (2K+1)/L)
        cs = R[0] + 2 * np.cumsum(R[1:])
        Ks = np.arange(1, len(R))
        sig2K = cs / (1 - (2 * Ks + 1) / L)
        sig2 = sig2K[Kp - 1]
        C = R + sig2 / L
        Vinf = V + sig2 * n ** 2 / L
        # local exponent H(n) = (1/2) log2(Vinf(2n)/Vinf(n)), n <= L/4
        H = 0.5 * np.log2(Vinf[2 * n[: L // 4] - 1] / Vinf[n[: L // 4] - 1])
        return np.concatenate([R, Q, sig2K, [sig2], C, Vinf, H])

    est, se = jackknife(blocks, stats)
    K = L // 2 + 1
    out = {}
    pos = 0
    for name, size in [("R", K), ("Q", L // 2), ("sig2K", K - 1), ("sig2", 1), ("C", K), ("Vinf", L // 2), ("H", L // 4)]:
        out[name] = (est[pos:pos + size], se[pos:pos + size])
        pos += size
    # power-law fit of the covariance tail: on k in [8, kmax) where |C| > 5 s.e. with one sign,
    # gamma from least squares of log|C(k)| on log k, and amplitude A = mean of k^2 C(k)/C(0) over [16, kmax)
    C, Ce = out["C"]
    kmax = 8
    while kmax < min(129, K) and abs(C[kmax]) > 5 * Ce[kmax] and np.sign(C[kmax]) == np.sign(C[8]):
        kmax += 1
    out["fit"] = None
    if kmax >= 24:
        kk = np.arange(8, kmax)
        k2 = kk[kk >= 16]

        def fit(s):
            R = s[:-1] / s[-1]
            sig2 = (R[0] + 2 * R[1:Kp + 1].sum()) / (1 - (2 * Kp + 1) / L)
            Cf = R + sig2 / L
            slope = np.polyfit(np.log(kk), np.log(np.abs(Cf[kk] / Cf[0])), 1)[0]
            return np.array([-slope, np.mean(k2 ** 2 * Cf[k2] / Cf[0])])

        fe, fs = jackknife(blocks, fit)
        out["fit"] = dict(gamma=[fe[0], fs[0]], A=[fe[1], fs[1]], krange=[8, int(kmax) - 1])
    out["mom"] = stat_moments(g)
    out["J"] = stat_J(g)
    out["L"] = L
    out["mu"] = g["mu"]
    out["nblocks"] = len(g["cnt"])
    out["nrep"] = len(g["runs"])
    out["rows"] = sum(r["meta"]["Trun"] for r in g["runs"])
    out["lags"] = g["lags"]
    out["snap"] = g["runs"][0]["snap"]
    return out


res = {}
for m, _ in MODELS:
    for L in (1024, 4096):
        pat = f"{D}/{m}_L{L}_r*"
        try:
            g = load_group(pat)
        except FileNotFoundError:
            continue
        res[(m, L)] = analyse(g)
        print(f"loaded {m} L={L}: {res[(m, L)]['nrep']} replicas, {res[(m, L)]['rows']:.3g} rows", flush=True)

# ---------------- summary ----------------
summary = {}
print("\nmodel  L     mu       nu-mu        Var(I)=R(0)     sigma^2 (K=L/16)   sigma^2/R(0)   Q(16)/s2  Q(64)/s2  Q(256)/s2  Q(L/2)/s2   H(L/8)")
for (m, L), r in res.items():
    s2, s2e = r["sig2"][0][0], r["sig2"][1][0]
    Q, Qe = r["Q"]
    H, He = r["H"]
    Jm, Je = r["J"]
    row = dict(model=m, L=L, mu=r["mu"], nu_minus_mu=[Jm[0] - r["mu"], Je[0]], R0=[r["R"][0][0], r["R"][1][0]],
               sigma2=[s2, s2e], ratio=s2 / r["R"][0][0],
               Q_over_sigma2={int(n): [Q[n - 1] / s2, Qe[n - 1] / s2] for n in (1, 4, 16, 64, 256, L // 4, L // 2)},
               H={int(n): [H[n - 1], He[n - 1]] for n in (16, 64, L // 8, L // 4)},
               C={int(k): [r["C"][0][k], r["C"][1][k]] for k in (1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 128)},
               nrep=r["nrep"], rows=r["rows"], fit=r["fit"])
    summary[f"{m}_L{L}"] = row
    print(f"{m:6s} {L:5d} {r['mu']:.4f}  {Jm[0]-r['mu']:+.4f}+-{Je[0]:.4f}  {r['R'][0][0]:.5f}+-{r['R'][1][0]:.5f}  "
          f"{s2:.5f}+-{s2e:.5f}  {s2/r['R'][0][0]:.4f}   "
          + "  ".join(f"{Q[n-1]/s2:.4f}" for n in (16, 64, 256, L // 2))
          + f"   {H[L//8-1]:.4f}+-{He[L//8-1]:.4f}")
json.dump(summary, open(f"{D}/summary.json", "w"), indent=1)

print("\nCovariance tail fits C(k)/C(0) ~ A k^(-gamma):")
for (m, L), r in res.items():
    print(f"{m:6s} {L:5d} {r['fit']}")
print("\nC(k) = R(k) + sigma^2/L, in units of R(0):")
for (m, L), r in res.items():
    C, Ce = r["C"]
    print(f"{m:6s} {L:5d} " + " ".join(f"k={k}:{C[k]/C[0]:+.2e}({Ce[k]/C[0]:.0e})" for k in (1, 2, 4, 8, 16, 32, 64)))

# ---------------- Figure 1: Q(n)/R(0) ----------------
fig, axs = plt.subplots(1, 4, figsize=(13, 3.2), sharey=False)
for ax, (m, lab) in zip(axs, MODELS):
    for L in (1024, 4096):
        if (m, L) not in res:
            continue
        r = res[(m, L)]
        R0 = r["R"][0][0]
        Q, Qe = r["Q"]
        n = np.arange(1, L // 2 + 1)
        sel = np.unique(np.round(np.geomspace(1, L // 2, 40)).astype(int)) - 1
        ax.errorbar(n[sel], Q[sel] / R0, yerr=2 * Qe[sel] / R0, color=COL[m], alpha=1.0 if L == 4096 else 0.55,
                    lw=1.2, capsize=0, label=f"L = {L}", **LS[L])
        if L == 4096 or (m, 4096) not in res:
            s2, s2e = r["sig2"][0][0], r["sig2"][1][0]
            ax.axhspan((s2 - 2 * s2e) / R0, (s2 + 2 * s2e) / R0, color=COL[m], alpha=0.12, lw=0)
    ax.set_xscale("log")
    ax.set_title(lab, color=INK)
    ax.set_xlabel("window length n")
    ax.legend(loc="upper right")
axs[0].set_ylabel(r"$\mathrm{Var}\,S_n \cdot \frac{L}{n(L-n)} \;/\; \mathrm{Var}\,I_0$")
fig.suptitle(r"Busemann variance $\mathrm{Var}\,B((0,0),(n,0))$ per unit length on the periodic row; band: $\hat\sigma^2/\mathrm{Var}\,I_0 \pm 2$ s.e.; "
             "error bars 2 s.e.", color=INK, y=1.04)
fig.savefig(f"{F}/fig1_variance.png")
plt.close(fig)

# ---------------- Figure 2: covariance of increments ----------------
fig, axx = plt.subplots(2, 4, figsize=(13, 6.6), sharey="row")
axs = axx[0]
for j, (m, lab) in enumerate(MODELS):
    for L in (1024, 4096):
        if (m, L) not in res:
            continue
        r = res[(m, L)]
        C, Ce = r["C"]
        kc = np.arange(1, 129)
        axx[1, j].errorbar(kc, kc ** 2 * C[kc] / C[0], yerr=2 * kc ** 2 * Ce[kc] / C[0], fmt="o", ms=2.5, color=COL[m],
                           alpha=1.0 if L == 4096 else 0.5, label=f"L = {L}")
    axx[1, j].axhline(0, color=INK, lw=0.8)
    axx[1, j].set_ylim(-0.45, 0.25)
    axx[1, j].set_xscale("log")
    axx[1, j].set_xlabel("lag k")
    axx[1, j].legend(fontsize=7)
axx[1, 0].set_ylabel(r"$k^2\,C(k)/C(0)$")
for ax, (m, lab) in zip(axs, MODELS):
    for L in (1024, 4096):
        if (m, L) not in res:
            continue
        r = res[(m, L)]
        C, Ce = r["C"]
        k = np.arange(1, 257)
        c, ce = C[k] / C[0], Ce[k] / C[0]
        ok = np.abs(c) > 2 * ce
        a = 1.0 if L == 4096 else 0.55
        ax.errorbar(k[ok & (c > 0)], c[ok & (c > 0)], yerr=2 * ce[ok & (c > 0)], fmt="o", ms=3.5, color=COL[m], alpha=a,
                    label=f"L = {L}, C > 0" if True else None)
        ax.errorbar(k[ok & (c < 0)], -c[ok & (c < 0)], yerr=2 * ce[ok & (c < 0)], fmt="o", ms=3.5, mfc="white",
                    color=COL[m], alpha=a, label=f"L = {L}, C < 0")
        ax.plot(k, 2 * ce, color=COL[m], lw=0.8, ls=":", alpha=a)
    kk = np.array([2, 200.0])
    ax.plot(kk, 3e-2 * kk ** -2.0, color=INK2, lw=0.8, ls="--")
    ax.text(150, 3e-2 * 150 ** -2.0 * 1.6, r"$k^{-2}$", color=INK2)
    ax.set_xscale("log"); ax.set_yscale("log")
    ax.set_ylim(1e-7, 1)
    ax.set_title(lab, color=INK)
axs[0].set_ylabel(r"$|C(k)|/C(0)$,  $C(k)=R_L(k)+\hat\sigma^2/L$")
axs[1].legend(loc="upper right", fontsize=7)
fig.suptitle("Covariance of horizontal Busemann increments. Top: |C(k)| (filled: C > 0, open: C < 0; dotted: 2 s.e.; "
             "only |C| > 2 s.e. shown). Bottom: k^2 C(k)/C(0), 2 s.e.", color=INK, y=0.95)
fig.savefig(f"{F}/fig2_covariance.png")
plt.close(fig)

# ---------------- Figure 3: Gaussianity ----------------
fig, axs = plt.subplots(1, 2, figsize=(10, 3.4))
for m, lab in MODELS:
    L = 4096 if (m, 4096) in res else 1024
    if (m, L) not in res:
        continue
    r = res[(m, L)]
    M, Me = r["mom"]
    lags = r["lags"]
    sel = lags <= L // 8
    axs[0].errorbar(lags[sel], np.sqrt(lags[sel]) * M[sel, 1], yerr=2 * np.sqrt(lags[sel]) * Me[sel, 1], color=COL[m],
                    marker="o", ms=3, label=lab)
    axs[1].errorbar(lags[sel], lags[sel] * M[sel, 2], yerr=2 * lags[sel] * Me[sel, 2], color=COL[m], marker="o", ms=3,
                    label=lab)
for ax, t in zip(axs, [r"$\sqrt{n}\,\cdot$ skewness of $S_n$", r"$n\,\cdot$ excess kurtosis of $S_n$"]):
    ax.set_xscale("log"); ax.set_xlabel("window length n"); ax.set_title(t, color=INK)
    ax.axhline(0, color=INK, lw=0.8)
axs[0].legend()
fig.suptitle("Gaussianity: constant curves mean skewness ~ n^{-1/2} and kurtosis ~ n^{-1}, as for sums of weakly dependent "
             "variables (L = 4096; 2 s.e.)", color=INK)
fig.savefig(f"{F}/fig3_gaussianity.png")
plt.close(fig)

# ---------------- Figure 4: dependence between adjacent windows ----------------
fig, axs = plt.subplots(1, 2, figsize=(10, 3.4))
for m, lab in MODELS:
    L = 4096 if (m, 4096) in res else 1024
    if (m, L) not in res:
        continue
    r = res[(m, L)]
    M, Me = r["mom"]
    lags = r["lags"].astype(float)
    s2 = r["sig2"][0][0]
    sel = lags <= L // 8
    rhoL, var = M[:, 3], M[:, 0]
    # undo the ring constraint: rho_inf = (rho_L V_L + s2 n^2/L) / (V_L + s2 n^2/L)
    rho_inf = (rhoL * var + s2 * lags ** 2 / L) / (var + s2 * lags ** 2 / L)
    axs[0].errorbar(lags[sel], rho_inf[sel], yerr=2 * Me[sel, 3], color=COL[m], marker="o", ms=3, label=lab)
    axs[1].errorbar(lags[sel], M[sel, 4] - rhoL[sel] ** 2, yerr=2 * Me[sel, 4], color=COL[m], marker="o", ms=3, label=lab)
axs[0].set_title(r"Corr$(S_{[0,n)}, S_{[n,2n)})$, ring constraint removed", color=INK)
axs[1].set_title(r"Corr$(S_{[0,n)}^2, S_{[n,2n)}^2) - \rho_L^2$  (0 for a Gaussian bridge)", color=INK)
for ax in axs:
    ax.set_xscale("log"); ax.set_xlabel("window length n"); ax.axhline(0, color=INK, lw=0.8)
axs[0].legend()
fig.suptitle("Dependence between adjacent windows (Brownian motion: both vanish; L = 4096; 2 s.e.)", color=INK)
fig.savefig(f"{F}/fig4_adjacent.png")
plt.close(fig)

# ---------------- Figure 5: sample profiles ----------------
fig, axs = plt.subplots(4, 1, figsize=(10, 7), sharex=True)
for ax, (m, lab) in zip(axs, MODELS):
    L = 4096 if (m, 4096) in res else 1024
    if (m, L) not in res:
        continue
    r = res[(m, L)]
    x = r["snap"][-1] - r["mu"]
    S = np.concatenate([[0], np.cumsum(x)])
    ax.plot(np.arange(L + 1) / L, S / np.sqrt(r["sig2"][0][0] * L), color=COL[m], lw=0.7)
    ax.set_ylabel(lab, color=INK)
axs[-1].set_xlabel("j / L")
fig.suptitle(r"One stationary Busemann profile per model, $(B((0,0),(j,0)) - j\mu)/\sqrt{\hat\sigma^2 L}$ on the periodic row, L = 4096",
             color=INK)
fig.savefig(f"{F}/fig5_profiles.png")
plt.close(fig)
# ---------------- planar point-to-line cross-check ----------------
KP, MSZ = 32, [1, 2, 4, 8, 16, 32, 64]
print("\nPlanar point-to-line check (triangle T = 8192, distance to line >= 4096) against the ring:")
fig, axs = plt.subplots(1, 2, figsize=(10, 3.4))
for m, lab in MODELS:
    files = sorted(f for f in os.listdir(D) if f.startswith(f"planar_{m}_T8192_r"))
    if not files:
        continue
    recs = np.concatenate([np.fromfile(f"{D}/{f}").reshape(-1, 2 + KP + 1 + 3 * len(MSZ)) for f in files])

    def pstat(s):
        nn, sx = s[0], s[1]
        mean = sx / nn
        C = s[2:2 + KP + 1] / nn - mean ** 2
        W = s[2 + KP + 1:].reshape(len(MSZ), 3)
        VW = W[:, 2] / W[:, 0] - (W[:, 1] / W[:, 0]) ** 2
        return np.concatenate([[mean], C / C[0], VW])

    pe, ps = jackknife(recs, pstat)
    L = 4096 if (m, 4096) in res else 1024
    r = res[(m, L)]
    C, Ce = r["C"]
    Vinf = r["Vinf"][0]
    print(f"{m:6s} planar samples {len(recs)}: mean increment {pe[0]:.5f}+-{ps[0]:.5f} (ring mu {r['mu']:.5f})")
    print("        k:      " + " ".join(f"{k:>18d}" for k in (1, 2, 3, 4, 8, 16)))
    print("   planar C/C0: " + " ".join(f"{pe[1+k]:+.5f}({ps[1+k]:.5f})" for k in (1, 2, 3, 4, 8, 16)))
    print("   ring   C/C0: " + " ".join(f"{C[k]/C[0]:+.5f}({Ce[k]/C[0]:.5f})" for k in (1, 2, 3, 4, 8, 16)))
    print("   Var(W_m)/m planar vs ring: " + " ".join(f"m={mm}:{pe[2+KP+i]/mm:.4f}/{Vinf[mm-1]/mm:.4f}" for i, mm in enumerate(MSZ)))
    k = np.arange(1, 17)
    axs[0].errorbar(k, pe[1 + k], yerr=2 * ps[1 + k], color=COL[m], fmt="o", ms=4, mfc="white", label=f"{lab}, planar")
    axs[0].errorbar(k + 0.15, C[k] / C[0], yerr=2 * Ce[k] / C[0], color=COL[m], fmt="s", ms=3, label=f"{lab}, ring L={L}")
    mm = np.array(MSZ)
    axs[1].errorbar(mm, pe[2 + KP + 1 + np.arange(len(MSZ)) - 1] / mm, yerr=2 * ps[2 + KP + np.arange(len(MSZ))] / mm,
                    color=COL[m], fmt="o", ms=4, mfc="white", label=f"{lab}, planar")
    axs[1].plot(mm, Vinf[mm - 1] / mm, color=COL[m], marker="s", ms=3, label=f"{lab}, ring L={L}")
axs[0].axhline(0, color=INK, lw=0.8); axs[0].set_xlabel("lag k"); axs[0].set_title("C(k)/C(0)", color=INK)
axs[1].set_xscale("log"); axs[1].set_xlabel("window length m"); axs[1].set_title(r"Var(window sum)/m", color=INK)
axs[0].legend(fontsize=7)
fig.suptitle("Planar point-to-line Busemann approximation (open) versus ring stationary law (filled); 2 s.e.", color=INK, y=1.03)
fig.savefig(f"{F}/fig6_planar_check.png")
plt.close(fig)
print("figures written to", F)
