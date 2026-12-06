#!/usr/bin/env python3
"""Generate Figures 1 and 2 for power-variance/REPORT.md."""
import json
import math
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

os.makedirs("figures", exist_ok=True)

plt.rcParams.update({
    "font.size": 10,
    "axes.titlesize": 11,
    "axes.labelsize": 10,
    "legend.fontsize": 8.5,
    "figure.dpi": 180,
})


def make_fig1():
    d = json.load(open("data/exp1_unif.json"))
    fig, axes = plt.subplots(1, 3, figsize=(13.2, 3.8))

    # Panel (a): Shape profile f(t) and Martin sqrt(t) boundary steepness
    ax = axes[0]
    pts = d["exp_1a_shape_2048"]["points"]
    ts = np.array([p["t"] for p in pts if p["t"] <= 0.501])
    fs = np.array([p["mean"] for p in pts if p["t"] <= 0.501])
    ses = np.array([p["se"] for p in pts if p["t"] <= 0.501])
    ratios = (fs - 0.5) / np.sqrt(ts)
    ratio_ses = ses / np.sqrt(ts)
    ax.errorbar(ts, ratios, yerr=2.0 * ratio_ses, fmt="o-", color="#1f77b4", lw=1.6, ms=4.5, capsize=2.5,
                label=r"$(\hat f_{2048}(t)-1/2)/\sqrt{t}$")
    ax.axhline(1.0 / math.sqrt(3.0), color="#d62728", ls="--", lw=1.3,
               label=r"Martin limit $2\sigma_0 = 1/\sqrt{3}$")
    ax.set_xlabel(r"Direction $t$")
    ax.set_ylabel(r"$(f(t) - m_0)/\sqrt{t}$")
    ax.set_title(r"(a) $\mathrm{Unif}[0,1]$ boundary steepness")
    ax.set_xlim(0.0, 0.52)
    ax.set_ylim(0.30, 0.62)
    ax.grid(alpha=0.25)
    ax.legend(loc="lower left", frameon=True)

    # Panel (b): Tilted mean deficit -Phi(m) vs m^{1/3} and proved sqrt(m log 2m)
    ax = axes[1]
    ms = np.array([r["m"] for r in d["exp_1b_tilted_diag"]], dtype=float)
    def_diag = np.array([-r["Phi_hat"] for r in d["exp_1b_tilted_diag"]], dtype=float)
    se_diag = np.array([r["Phi_se"] for r in d["exp_1b_tilted_diag"]], dtype=float)
    def_off = np.array([-r["Phi_hat"] for r in d["exp_1b_tilted_offdiag"]], dtype=float)
    se_off = np.array([r["Phi_se"] for r in d["exp_1b_tilted_offdiag"]], dtype=float)
    ax.errorbar(ms, def_diag / np.cbrt(ms), yerr=2.0 * se_diag / np.cbrt(ms), fmt="s-", color="#1f77b4",
                lw=1.6, ms=5, capsize=2.5, label=r"Diagonal $t_*=1/2$")
    ax.errorbar(ms, def_off / np.cbrt(ms), yerr=2.0 * se_off / np.cbrt(ms), fmt="^-", color="#2ca02c",
                lw=1.6, ms=5, capsize=2.5, label=r"Off-diagonal $t_*=1/3$")
    ax.set_xscale("log", base=2)
    ax.set_xticks(ms)
    ax.set_xticklabels([str(int(m)) for m in ms])
    ax.set_xlabel(r"Row height $m$")
    ax.set_ylabel(r"$-\widehat{\Phi}(m) / m^{1/3}$")
    ax.set_title(r"(b) Tilted mean deficit $-\Phi(m)/m^{1/3}$")
    ax.set_ylim(0.4, 0.9)
    ax.grid(alpha=0.25)
    ax.legend(loc="upper right", frameon=True)

    # Panel (c): Prefix wandering scaling and K-uniformity inset
    ax = axes[2]
    Ns = np.array([r["N"] for r in d["exp_1c_prefix_diag"]], dtype=float)
    Wd = np.array([r["mean_W"] for r in d["exp_1c_prefix_diag"]], dtype=float)
    Wd_se = np.array([r["se_W"] for r in d["exp_1c_prefix_diag"]], dtype=float)
    Wo = np.array([r["mean_W"] for r in d["exp_1c_prefix_offdiag"]], dtype=float)
    Wo_se = np.array([r["se_W"] for r in d["exp_1c_prefix_offdiag"]], dtype=float)
    ax.errorbar(Ns, Wd, yerr=2.0 * Wd_se, fmt="o-", color="#1f77b4", lw=1.6, ms=5, capsize=2.5,
                label=f"Diag ($t_*=1/2$, slope {d['exp_1c_slope_diag']:.2f})")
    ax.errorbar(Ns, Wo, yerr=2.0 * Wo_se, fmt="^-", color="#2ca02c", lw=1.6, ms=5, capsize=2.5,
                label=f"Off-diag ($t_*=1/3$, slope {d['exp_1c_slope_offdiag']:.2f})")
    # Reference slopes 2/3 and 3/4
    ax.plot(Ns, 0.95 * (Ns ** (2.0 / 3.0)), "k--", lw=1.1, alpha=0.7, label=r"KPZ $N^{2/3}$")
    ax.plot(Ns, 0.72 * (Ns ** 0.75), color="#d62728", ls=":", lw=1.3, label=r"Tube scale $N^{3/4}$")
    ax.set_xscale("log", base=2)
    ax.set_yscale("log")
    ax.set_xticks(Ns)
    ax.set_xticklabels([str(int(n)) for n in Ns])
    ax.set_xlabel(r"Prefix length $N$ ($K=4N$)")
    ax.set_ylabel(r"Mean max $|x_1 - \rho_* x_2|$")
    ax.set_title(r"(c) Geodesic prefix wandering on $\mathrm{Unif}[0,1]$")
    ax.grid(alpha=0.25, which="both")
    ax.legend(loc="upper left", frameon=True, fontsize=8.0)

    fig.tight_layout()
    fig.savefig("figures/fig1_unif_checks.png")
    plt.close(fig)


def make_fig2():
    d = json.load(open("data/exp2_obstructions.json"))
    fig, axes = plt.subplots(1, 2, figsize=(11.8, 4.1))

    # Panel (a): Obstruction 2 multi-stage dyadic escape
    ax = axes[0]
    chains = d["exp_2a_obstruction_2"]["analytic_chains"]
    for M, color, marker, yoff in [(3, "#1f77b4", "o", 9), (10, "#ff7f0e", "s", -14)]:
        sub = [r for r in chains if r["M"] == M and int(r["n"].split("e")[1]) >= 32]
        xs = [int(r["n"].split("e")[1]) for r in sub]
        ys = [r["max_Delta_over_eps"] for r in sub]
        ax.plot(xs, ys, marker=marker, color=color, lw=1.8, ms=6,
                label=rf"$M={M}$ ($C^{{1,1/{M}}}$ upper, $\theta_0=2^{{-{M**sub[0]['k0']}}}$)")
        for x, y, r in zip(xs, ys, sub):
            if r["num_stages"] >= 2:
                ax.annotate(f"{r['num_stages']} stg", (x, y), textcoords="offset points",
                            xytext=(0, yoff), ha="center", fontsize=8.0, color=color)
    ax.axhline(1.0, color="#d62728", ls="--", lw=1.3, label=r"Budget threshold $\Delta_j/\varepsilon_j = 1$")
    ax.set_xscale("log")
    ax.set_xlabel(r"$\log_{10} n$ (scale $n$)")
    ax.set_ylabel(r"$\max_{0\leq j<J} \Delta_j / \varepsilon_j$")
    ax.set_title(r"(a) Obstruction 2: dyadic escape stays below budget")
    ax.set_ylim(-0.02, 1.12)
    ax.grid(alpha=0.25)
    ax.legend(loc="center right", frameon=True)

    # Panel (b): Obstruction 4 bounded mixing process resonance vs two-scale bound
    ax = axes[1]
    o4 = d["exp_2c_obstruction_4"]
    pdat = o4["plot_data"]
    Ns = np.array([p["N"] for p in pdat], dtype=float)
    vN = np.array([p["Var_S_N"] for p in pdat], dtype=float)
    vM = np.array([p["Var_S_MN"] for p in pdat], dtype=float)
    vfloor = np.array([p["log_floor"] for p in pdat], dtype=float)
    vmax = np.maximum(vN, vM)
    ref = (Ns ** 0.25) * (np.log(4.0 * Ns) ** (-0.25))
    ax.loglog(Ns, vN, color="#1f77b4", lw=1.4, label=r"$\mathrm{Var}(S_N(I^{\mathrm{res}}))$ (drops at $N_r$)")
    ax.loglog(Ns, vmax, color="#2ca02c", lw=1.8, ls="-", alpha=0.85,
              label=r"$\max(\mathrm{Var}\, S_{M_N}, \mathrm{Var}\, S_N)$")
    ax.loglog(Ns, ref, color="#d62728", ls="--", lw=1.3,
              label=r"Two-scale lower bound $N^{1/4}(\log 4N)^{-1/4}$")
    ax.loglog(Ns, vfloor, color="#9467bd", ls=":", lw=1.3,
              label=r"Bounded floor $\frac{1}{128}\log_2 N$")
    for Nr in [16, 4096, 1 << 36]:
        ax.axvline(Nr, color="gray", ls=":", lw=0.9, alpha=0.7)
    ax.set_xlabel(r"Length $N$")
    ax.set_ylabel(r"Variance")
    ax.set_title(r"(b) Obstruction 4: resonances beat all-$N$ bound")
    ax.set_xlim(16, 1.5 * (1 << 36))
    ax.set_ylim(1e-2, 1e12)
    ax.grid(alpha=0.25, which="both")
    ax.legend(loc="upper left", frameon=True, fontsize=8.0)

    fig.tight_layout()
    fig.savefig("figures/fig2_obstructions.png")
    plt.close(fig)


if __name__ == "__main__":
    make_fig1()
    make_fig2()
    print("Generated figures/fig1_unif_checks.png and figures/fig2_obstructions.png")
