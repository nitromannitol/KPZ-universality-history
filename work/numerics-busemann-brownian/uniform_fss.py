"""Finite-size analysis for one weight law (default: U[0,1]) across ring sizes L, with planar checks.

Usage: python3 uniform_fss.py DATADIR FIGDIR [model]
Groups: model_L<L>_r* for L = 1024, 4096, 16384, 32768, 65536 (for L >= 16384, even replicas start flat,
odd replicas start from i.i.d. increments with variance 0.3), planar_model_T*_r*.bin.

Observables (all for x_j = I_j - mu on the ring Z_L):
  S(q)   spectral density of the increments at q = 2 pi m / L, m >= 1 (no ring correction needed);
         Brownian limit  <=>  S(q) -> sigma^2 in (0, infinity) as q -> 0.
  Q_L(n) = Var(S_n) L / (n (L - n)); for a Brownian bridge on the ring this equals sigma^2.
  C(k)   = R_L(k) + sigma^2 / L, the planar covariance under the conditioning model.
  H(n)   = (1/2) log2(V(2n)/V(n)) with V(n) = V_L(n) + sigma^2 n^2 / L.
"""
import json
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ringlib import V_from_R, jackknife, load_group, stat_S

D, F = sys.argv[1], sys.argv[2]
model = sys.argv[3] if len(sys.argv) > 3 else "unif"
os.makedirs(F, exist_ok=True)
INK, INK2, GRID = "#191919", "#666666", "#e5e5e5"
COLL = {1024: "#257de0", 4096: "#f47230", 16384: "#00b894", 32768: "#6a4ce2", 65536: "#191919"}
plt.rcParams.update({"font.size": 9, "axes.edgecolor": INK2, "axes.labelcolor": INK, "xtick.color": INK2,
                     "ytick.color": INK2, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.6,
                     "axes.spines.top": False, "axes.spines.right": False, "legend.frameon": False,
                     "lines.linewidth": 1.3, "savefig.dpi": 160, "savefig.bbox": "tight"})


def subgroup(g, keep):
    """Restrict a group to the replicas whose prefix ends with one of the suffixes in keep."""
    sel = [i for i, r in enumerate(g["runs"]) if any(r["prefix"].endswith(k) for k in keep)]
    mask = np.isin(g["rep"], sel)
    h = dict(g)
    for key in ("Rs", "cnt", "mom", "Js", "rep"):
        h[key] = g[key][mask]
    h["runs"] = [g["runs"][i] for i in sel]
    return h


def core(g):
    L = g["L"]
    n = np.arange(1, L // 2 + 1)
    Kp = min(256, L // 16)
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)

    def f(s):
        R = s[:-1] / s[-1]
        V = V_from_R(R, L)
        Q = V * L / (n * (L - n))
        sig2 = (R[0] + 2 * R[1:Kp + 1].sum()) / (1 - (2 * Kp + 1) / L)
        C = R + sig2 / L
        Vinf = V + sig2 * n ** 2 / L
        H = 0.5 * np.log2(Vinf[2 * n[: L // 4] - 1] / Vinf[n[: L // 4] - 1])
        return np.concatenate([[R[0], sig2], Q, C[:257], H])

    e, s = jackknife(blocks, f)
    out = dict(L=L, R0=(e[0], s[0]), sig2=(e[1], s[1]), Q=(e[2:2 + L // 2], s[2:2 + L // 2]),
               C=(e[2 + L // 2:2 + L // 2 + 257], s[2 + L // 2:2 + L // 2 + 257]),
               H=(e[2 + L // 2 + 257:], s[2 + L // 2 + 257:]))
    out["S"] = stat_S(g)
    # tail fit of C on k in [8, 48]: gamma and amplitude
    kk = np.arange(8, 49)

    def fit(s):
        R = s[:-1] / s[-1]
        sig2 = (R[0] + 2 * R[1:Kp + 1].sum()) / (1 - (2 * Kp + 1) / L)
        C = R + sig2 / L
        return np.array([-np.polyfit(np.log(kk), np.log(np.abs(C[kk] / C[0])), 1)[0],
                         np.mean(kk[kk >= 16] ** 2 * C[kk[kk >= 16]] / C[0])])

    out["fit"] = jackknife(blocks, fit)
    out["rows"] = sum(r["meta"]["Trun"] for r in g["runs"])
    out["nrep"] = len(g["runs"])
    return out


G = {}
for L in (1024, 4096, 16384, 32768, 65536):
    try:
        G[L] = load_group(f"{D}/{model}_L{L}_r*")
    except FileNotFoundError:
        pass
res = {L: core(g) for L, g in G.items()}
EVEN, ODD = [f"_r{i}" for i in range(0, 8, 2)], [f"_r{i}" for i in range(1, 8, 2)]
for L in (16384, 32768, 65536):
    if L in G and len(G[L]["runs"]) >= 2:
        flat, rough = subgroup(G[L], EVEN), subgroup(G[L], ODD)
        if flat["runs"] and rough["runs"]:
            res[f"{L}flat"], res[f"{L}rough"] = core(flat), core(rough)

print(f"model {model}")
print("group        reps  rows     Var(I0)     sigma^2/Var(I0)    gamma          A=k^2C/C0      "
      "Q(64)/Var   Q(512)/Var  Q(2048)/Var Q(L/2)/Var  H(512)        H(L/4)")
summ = {}
for key, r in res.items():
    L = r["L"]
    R0 = r["R0"][0]
    Q, Qe = r["Q"]
    H, He = r["H"]
    (ga, A), (gae, Ae) = r["fit"]
    qv = lambda n: f"{Q[n-1]/R0:.4f}({Qe[n-1]/R0:.4f})" if n <= L // 2 else "      -       "
    hv = lambda n: f"{H[n-1]:.4f}({He[n-1]:.4f})" if n <= L // 4 else "      -      "
    print(f"{str(key):12s} {r['nrep']:3d} {r['rows']:.2e} {R0:.6f}  {r['sig2'][0]/R0:.4f}({r['sig2'][1]/R0:.4f})  "
          f"{ga:.3f}({gae:.3f})  {A:+.4f}({Ae:.4f})  {qv(64)} {qv(512)} {qv(2048)} {qv(L//2)} {hv(512)} {hv(L//4)}")
    summ[str(key)] = dict(L=L, reps=r["nrep"], rows=r["rows"], R0=list(r["R0"]), sigma2_over_R0=[r["sig2"][0] / R0, r["sig2"][1] / R0],
                          gamma=[ga, gae], A=[A, Ae],
                          Q_over_R0={int(n): [Q[n - 1] / R0, Qe[n - 1] / R0] for n in (16, 64, 256, 512, 1024, 2048, 4096, 8192) if n <= L // 2},
                          H={int(n): [H[n - 1], He[n - 1]] for n in (16, 64, 256, 512, 1024, 2048, 4096) if n <= L // 4},
                          S_lowq=[[float(a), float(b / R0), float(c / R0)] for a, b, c in zip(*r["S"]) if a < 0.05])
json.dump(summ, open(f"{D}/fss_{model}.json", "w"), indent=1)

Ls = [L for L in (1024, 4096, 16384, 32768, 65536) if L in res]
R0ref = res[Ls[-1]]["R0"][0]
A_ref = res[Ls[-1]]["fit"][0][1]

# ---------- Figure U1: spectral density ----------
fig, axs = plt.subplots(1, 2, figsize=(11, 3.6))
for L in Ls:
    q, S, se = res[L]["S"]
    R0 = res[L]["R0"][0]
    for ax in axs:
        ax.errorbar(q, S / R0, yerr=2 * se / R0, color=COLL[L], marker="o", ms=3, label=f"ring L = {L}")
sig = res[Ls[-1]]["sig2"][0] / R0ref
qq = np.linspace(0, 0.12, 50)
axs[1].plot(qq, sig - np.pi * A_ref * qq, color=INK2, ls="--", lw=0.9,
            label=r"$\hat\sigma^2 + \pi c\, q$ (c from the $k^{-2}$ fit)")
axs[0].set_xscale("log")
axs[0].set_xlabel("wavenumber q")
axs[1].set_xlim(0, 0.12)
axs[1].set_ylim(sig - 0.03, sig - np.pi * A_ref * 0.12 + 0.03)
axs[1].set_xlabel("wavenumber q (linear scale, small q)")
axs[0].set_ylabel(r"$S(q)/\mathrm{Var}\,I_0$")
axs[0].legend()
axs[1].legend(fontsize=7)
fig.suptitle("Spectral density of the horizontal Busemann increments. Brownian limit: finite positive limit as q -> 0. "
             "Long-range correlations: divergence. 2 s.e.", color=INK, y=1.03)
fig.savefig(f"{F}/fss1_spectrum_{model}.png")
plt.close(fig)

# ---------- Figure U2: Q_L(n) and H(n) ----------
fig, axs = plt.subplots(1, 2, figsize=(11, 3.6))
for L in Ls:
    r = res[L]
    R0 = r["R0"][0]
    Q, Qe = r["Q"]
    n = np.arange(1, L // 2 + 1)
    sel = np.unique(np.round(np.geomspace(1, L // 2, 50)).astype(int)) - 1
    axs[0].errorbar(n[sel], Q[sel] / R0, yerr=2 * Qe[sel] / R0, color=COLL[L], marker="o", ms=3, label=f"L = {L}")
    H, He = r["H"]
    sel = np.unique(np.round(np.geomspace(4, L // 4, 30)).astype(int)) - 1
    axs[1].errorbar(n[sel], H[sel], yerr=2 * He[sel], color=COLL[L], marker="o", ms=3, label=f"L = {L}")
axs[0].set_xscale("log"); axs[1].set_xscale("log")
axs[0].set_ylim(sig - 0.05, sig + 0.15)
axs[0].set_xlabel("window length n"); axs[1].set_xlabel("window length n")
axs[0].set_ylabel(r"$\mathrm{Var}\,S_n\cdot\frac{L}{n(L-n)}\;/\;\mathrm{Var}\,I_0$")
axs[1].set_ylabel(r"$H(n)=\frac{1}{2}\log_2\frac{V(2n)}{V(n)}$")
axs[1].axhline(0.5, color=INK, lw=0.8)
axs[1].set_ylim(0.45, 0.55)
axs[0].legend(); axs[1].legend()
fig.suptitle("Busemann variance per unit length (left) and local exponent (right) for three ring sizes; 2 s.e.", color=INK, y=1.03)
fig.savefig(f"{F}/fss2_variance_{model}.png")
plt.close(fig)

# ---------- Figure U3: covariance, three L and planar ----------
fig, axs = plt.subplots(1, 2, figsize=(11, 3.6))
for L in Ls:
    C, Ce = res[L]["C"]
    k = np.arange(1, 97)
    axs[0].errorbar(k, k ** 2 * C[k] / C[0], yerr=2 * k ** 2 * Ce[k] / C[0], color=COLL[L], fmt="o", ms=2.5,
                    alpha=0.85, label=f"ring L = {L}")
axs[0].set_xscale("log"); axs[0].set_ylim(-0.45, 0.1); axs[0].axhline(0, color=INK, lw=0.8)
axs[0].set_xlabel("lag k"); axs[0].set_ylabel(r"$k^2 C(k)/C(0)$"); axs[0].legend(fontsize=7)
KP, MSZ = 32, [1, 2, 4, 8, 16, 32, 64]
PC = {8192: "#6a4ce2", 16384: "#ee7fac"}
for T in (8192, 16384):
    files = sorted(f for f in os.listdir(D) if f.startswith(f"planar_{model}_T{T}_r"))
    if not files:
        continue
    recs = np.concatenate([np.fromfile(f"{D}/{f}").reshape(-1, 2 + KP + 1 + 3 * len(MSZ)) for f in files])

    def pstat(s):
        mean = s[1] / s[0]
        C = s[2:2 + KP + 1] / s[0] - mean ** 2
        return np.concatenate([[mean], C / C[0], [C[0]]])

    pe, ps = jackknife(recs, pstat)
    k = np.arange(1, 25)
    axs[1].errorbar(k, k ** 2 * pe[1 + k], yerr=2 * k ** 2 * ps[1 + k], color=PC[T], fmt="o", ms=3.5, mfc="white",
                    label=f"planar point-to-line, T = {T}")
    Lr = Ls[-1]
    print(f"planar T={T}: {len(recs)} samples, mean increment {pe[0]:.5f}({ps[0]:.5f}) vs ring mu, "
          f"Var X {pe[-1]:.5f}({ps[-1]:.5f}) vs ring {res[Lr]['C'][0][0]:.5f}; C(k)/C(0) k=1,2,4,8,16: "
          + " ".join(f"{pe[1+kk]:+.5f}({ps[1+kk]:.5f})" for kk in (1, 2, 4, 8, 16)))
    summ[f"planar_T{T}"] = dict(samples=len(recs), mean=[pe[0], ps[0]], varX=[pe[-1], ps[-1]],
                                C_over_C0={kk: [pe[1 + kk], ps[1 + kk]] for kk in (1, 2, 3, 4, 8, 16, 24)})
Lr = Ls[-1]
C, Ce = res[Lr]["C"]
k = np.arange(1, 25)
axs[1].errorbar(k + 0.2, k ** 2 * C[k] / C[0], yerr=2 * k ** 2 * Ce[k] / C[0], color=COLL[Lr], fmt="s", ms=3,
                label=f"ring L = {Lr}")
axs[1].set_xlabel("lag k"); axs[1].set_ylabel(r"$k^2 C(k)/C(0)$"); axs[1].legend(fontsize=7)
axs[1].axhline(0, color=INK, lw=0.8)
fig.suptitle("Covariance of increments: three ring sizes (left) and planar point-to-line without periodicity (right); 2 s.e.",
             color=INK, y=1.03)
fig.savefig(f"{F}/fss3_covariance_{model}.png")
plt.close(fig)
json.dump(summ, open(f"{D}/fss_{model}.json", "w"), indent=1)

# ---------- Figure U4: relaxation, flat versus rough starts, largest ring ----------
Lrel = max([L for L in (16384, 32768, 65536) if f"{L}flat" in res], default=None)
if Lrel is not None:
    fig, axs = plt.subplots(1, 3, figsize=(13, 3.4))
    g = G[Lrel]
    burn = g["runs"][0]["meta"].get("Tburn", None)
    for rough_start, col, lab in ((False, "#257de0", "start: flat"), (True, "#f47230", "start: i.i.d., variance 0.3")):
        runs = [r for r in g["runs"] if (r["meta"]["init"] != "flat") == rough_start]
        nmin = min(len(r["trace"]) for r in runs)
        rows = runs[0]["trace"][:nmin, 0]
        nbin = max(1, int(round(Lrel ** 1.5 / 8 / 256)))   # bins of about L^(3/2)/8 rows
        nb = nmin // nbin
        for ax, qi, nn in ((axs[0], 2, Lrel // 16), (axs[1], 3, Lrel // 4), (axs[2], 4, Lrel // 2)):
            y = np.array([r["trace"][:nb * nbin, qi] for r in runs]) * Lrel / (nn * (Lrel - nn)) / R0ref
            yb = y.reshape(len(runs), nb, nbin).mean(axis=2)
            m, se = yb.mean(axis=0), yb.std(axis=0, ddof=1) / np.sqrt(len(runs))
            x = rows[:nb * nbin].reshape(nb, nbin).mean(axis=1) / 1e6
            ax.fill_between(x, m - 2 * se, m + 2 * se, color=col, alpha=0.2, lw=0)
            ax.plot(x, m, color=col, lw=1.2, label=f"{lab} ({len(runs)} runs)")
    for ax, t in zip(axs, ["n = L/16", "n = L/4", "n = L/2"]):
        if burn:
            ax.axvline(burn / 1e6, color=INK2, ls=":", lw=0.8)
        ax.axhline(sig, color=INK, lw=0.8)
        ax.set_xlabel("rows (millions)"); ax.set_title(t, color=INK)
        ax.set_ylim(0, 1.6 * sig)
    axs[0].set_ylabel(r"$Q_L(n)/\mathrm{Var}\,I_0$, bin means $\pm$ 2 s.e.")
    axs[0].legend(fontsize=7, loc="lower right")
    fig.suptitle(f"Relaxation on the ring L = {Lrel} from below (flat) and from above (rough); black: plateau of S(q); statistics use rows after the dotted line",
                 color=INK, y=1.03)
    fig.savefig(f"{F}/fss4_relaxation_{model}.png")
    plt.close(fig)
print("figures written to", F)
