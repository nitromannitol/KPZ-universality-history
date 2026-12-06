#!/usr/bin/env python3
"""
Generate publication-quality figures for h2-only/REPORT.md Section 6:
  1. figures/fig1_trunc_exp_h2.png
  2. figures/fig2_kurtosis_and_constructions.png
"""

import json
import math
import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BASE = "work/numerics-busemann-brownian/neon-open-questions/h2-only"


def main():
    with open(os.path.join(BASE, "data/exp_a_trunc_exp.json")) as f:
        exp_a = json.load(f)
    with open(os.path.join(BASE, "data/exp_b_constructions.json")) as f:
        exp_b = json.load(f)

    fig_dir = os.path.join(BASE, "figures")
    os.makedirs(fig_dir, exist_ok=True)

    plt.rcParams.update({
        "font.size": 10,
        "axes.labelsize": 10.5,
        "axes.titlesize": 11,
        "legend.fontsize": 8.5,
        "xtick.labelsize": 9.5,
        "ytick.labelsize": 9.5,
        "figure.dpi": 160,
    })

    # ================= Figure 1: Truncated Exp (H2) & Shape Gap =================
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.2, 4.4))

    colors = {
        "exp": "#111111",
        "trunc10": "#1f77b4",
        "trunc8": "#2ca02c",
        "trunc6": "#ff7f0e",
        "trunc4": "#d62728",
    }
    labels = {
        "exp": r"$\mathrm{Exp}(1)$ ($K=\infty$)",
        "trunc10": r"$\min(\mathrm{Exp}(1),10)$ ($e^{K/2}\!\approx\!148$)",
        "trunc8": r"$\min(\mathrm{Exp}(1),8)$ ($e^{K/2}\!\approx\!55$)",
        "trunc6": r"$\min(\mathrm{Exp}(1),6)$ ($e^{K/2}\!\approx\!20$)",
        "trunc4": r"$\min(\mathrm{Exp}(1),4)$ ($e^{K/2}\!\approx\!7.4$)",
    }
    markers = {"exp": "o", "trunc10": "s", "trunc8": "^", "trunc6": "D", "trunc4": "v"}

    ms = [128, 256, 512, 1024, 2048]
    for law in ["exp", "trunc10", "trunc8", "trunc6", "trunc4"]:
        d = exp_a["tilted_p2l"][law]["by_m"]
        ys = [d[str(m)]["kappas"]["0.10"]["scaled_mean"] for m in ms]
        es = [d[str(m)]["kappas"]["0.10"]["se_tot"] for m in ms]
        ax1.errorbar(ms, ys, yerr=es, fmt=markers[law] + "-", color=colors[law],
                     lw=1.6, ms=5.5, capsize=3, label=labels[law])

    ax1.axhline(0.0, color="#666666", lw=1.0, ls="--")
    ax1.axvline(math.exp(4.0), color=colors["trunc8"], lw=1.0, ls=":", alpha=0.85)
    ax1.axvline(math.exp(5.0), color=colors["trunc10"], lw=1.0, ls=":", alpha=0.85)
    ax1.text(math.exp(4.0) * 1.07, -0.18, r"$e^{8/2}\!\approx\!55$", color=colors["trunc8"], fontsize=8.0, rotation=90, va="top")
    ax1.text(math.exp(5.0) * 1.07, -0.18, r"$e^{10/2}\!\approx\!148$", color=colors["trunc10"], fontsize=8.0, rotation=90, va="top")
    ax1.set_xscale("log", base=2)
    ax1.set_xlim(42, 2600)
    ax1.set_ylim(-1.82, 0.12)
    ax1.set_xticks(ms)
    ax1.set_xticklabels([str(m) for m in ms])
    ax1.set_xlabel(r"System height $m$")
    ax1.set_ylabel(r"$m^{-1/3}\,\mathbb{E}[\mathcal{M}_{m,0.10,0.5}^{(K)}]$")
    ax1.set_title(r"(a) Condition (H2) beyond box coupling ($r_0=0.5$, $\kappa=0.10$)")
    ax1.legend(loc="upper right", bbox_to_anchor=(0.99, 0.90), frameon=True, framealpha=0.94, fontsize=8.2)
    ax1.grid(True, alpha=0.25)

    # Panel (b): Shape gap 2 - mu_K vs proved upper bound 7 e^{-K/2}
    Ks = [4, 6, 8, 10]
    gaps = [exp_a["shape_gaps"][f"trunc{K}"]["gap_2_minus_mu"] for K in Ks]
    gap_ses = [exp_a["shape_gaps"][f"trunc{K}"]["mu_se"] for K in Ks]
    k_grid = np.linspace(3.6, 10.4, 200)
    ax2.errorbar(Ks, gaps, yerr=[2.0 * s for s in gap_ses], fmt="o-", color="#d62728",
                 lw=1.8, ms=6.5, capsize=3.5, label=r"Measured $2-\hat{\mu}_K$ ($\pm 2\mathrm{SE}$)")
    ax2.plot(k_grid, 7.0 * np.exp(-0.5 * k_grid), "--", color="#111111", lw=1.6,
             label=r"Proved upper bound $7\,e^{-K/2}$ (HO17)")
    ax2.plot(k_grid, 4.0 * np.exp(-0.5 * k_grid), ":", color="#555555", lw=1.3,
             label=r"Pre-registered $4\,e^{-K/2}$")
    ax2.plot(k_grid, np.exp(-k_grid) * (gaps[0] / math.exp(-4.0)), "-.", color="#1f77b4", lw=1.3,
             label=r"Reference $\propto e^{-K}$")
    ax2.set_yscale("log")
    ax2.set_xticks(Ks)
    ax2.set_xlabel(r"Truncation cap $K$")
    ax2.set_ylabel(r"Diagonal shape gap $\mu_\infty - \mu_K$")
    ax2.set_title(r"(b) Exponentially small shape gap versus (HO17)")
    ax2.legend(loc="lower left", frameon=True, framealpha=0.92)
    ax2.grid(True, which="both", alpha=0.25)

    fig.tight_layout()
    p1 = os.path.join(fig_dir, "fig1_trunc_exp_h2.png")
    fig.savefig(p1, dpi=180, bbox_inches="tight")
    plt.close(fig)

    # ================= Figure 2: Kurtosis, Autocovariance, and Exact Constructions =================
    fig, axes = plt.subplots(1, 3, figsize=(14.0, 4.2))

    # Panel (a): Kurtosis Kurt(S_n) vs n
    ax = axes[0]
    k_laws = [
        ("exp", r"$\mathrm{Exp}(1)$", "#111111", "o"),
        ("trunc4", r"$\min(\mathrm{Exp}(1),4)$", "#d62728", "v"),
        ("trunc8", r"$\min(\mathrm{Exp}(1),8)$", "#2ca02c", "^"),
        ("unif", r"$\mathrm{Unif}[0,1]$", "#1f77b4", "s"),
        ("bern0.5", r"$\mathrm{Ber}(1/2)$", "#9467bd", "D"),
    ]
    kns = [1, 4, 16, 64, 256]
    for law, lbl, col, mk in k_laws:
        kd = exp_a["ring"][law]["kurtosis_by_n"]
        ys = [kd[str(n)]["kurt"] for n in kns]
        es = [kd[str(n)]["kurt_se"] for n in kns]
        ax.errorbar(kns, ys, yerr=es, fmt=mk + "-", color=col, lw=1.5, ms=5, capsize=2.5, label=lbl)
    ax.axhline(3.0, color="#555555", lw=1.1, ls="--", label="Gaussian (3.0)")
    ax.set_xscale("log", base=2)
    ax.set_xticks(kns)
    ax.set_xticklabels([str(n) for n in kns])
    ax.set_xlabel(r"Block length $n$")
    ax.set_ylabel(r"$\mathbb{E}[S_n^4]/(\mathrm{Var}(S_n))^2$")
    ax.set_title(r"(a) Ring block-sum kurtosis ($L=4096$)")
    ax.legend(loc="upper right", frameon=True, framealpha=0.9)
    ax.grid(True, alpha=0.25)

    # Panel (b): Normalized autocovariance C(k)/C(0) for k = 1..12
    ax = axes[1]
    lags = np.arange(1, 13)
    for law, lbl, col, mk in k_laws:
        rd = exp_a["ring"][law]
        r0 = rd["R0"]
        ys = [rd["R_lags_0_16"][k] / r0 for k in lags]
        es = [rd["R_se_0_16"][k] / r0 for k in lags]
        ax.errorbar(lags, ys, yerr=es, fmt=mk + "-", color=col, lw=1.4, ms=4.5, capsize=2.5, label=lbl)
    ax.axhline(0.0, color="#444444", lw=1.0, ls="--")
    ax.set_xticks([1, 2, 4, 6, 8, 10, 12])
    ax.set_xlabel(r"Lag $k$")
    ax.set_ylabel(r"Autocorrelation $C(k)/C(0)$")
    ax.set_title(r"(b) Short-lag Busemann correlations")
    ax.legend(loc="lower right", frameon=True, framealpha=0.9)
    ax.grid(True, alpha=0.25)

    # Panel (c): Exact Theorem 1(1) strictness (sparse Gaussian linear process)
    ax = axes[2]
    cps = exp_b["theorem_1a_sparse_linear_strictness"]["dyadic_checkpoints"]
    rs = [c["r"] for c in cps]
    proj = [c["proj_norm_over_sqrt_n"] for c in cps]
    pusum = [c["pu_dyadic_partial_sum"] for c in cps]
    ax_r = ax.twinx()
    l1, = ax.plot(rs, proj, "o-", color="#1f77b4", lw=1.7, ms=4.5,
                  label=r"$\|\mathbb{E}[S_{2^r}^+\mid\mathcal{H}_0]\|_2 / 2^{r/2}$ (left)")
    l2, = ax_r.plot(rs, pusum, "s--", color="#d62728", lw=1.7, ms=4.5,
                    label=r"Peligrad–Utev dyadic sum (right)")
    ax.set_xlabel(r"Dyadic scale $r = \log_2 n$")
    ax.set_ylabel(r"Projective ratio (vanishes)", color="#1f77b4")
    ax_r.set_ylabel(r"Partial (H1) sum (diverges)", color="#d62728")
    ax.set_title(r"(c) Exact strictness: (H1') holds, (H1) fails")
    ax.grid(True, alpha=0.25)
    ax.legend(handles=[l1, l2], loc="center right", frameon=True, framealpha=0.92, fontsize=8.0)

    fig.tight_layout()
    p2 = os.path.join(fig_dir, "fig2_kurtosis_and_constructions.png")
    fig.savefig(p2, dpi=180, bbox_inches="tight")
    plt.close(fig)
    print(f"Saved figures:\n  {p1}\n  {p2}")


if __name__ == "__main__":
    main()
