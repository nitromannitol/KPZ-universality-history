#!/usr/bin/env python3
"""Generate Figures 1 and 2 for busemann-upper/REPORT.md."""
import json
import math
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def make_fig1(d1):
    fig, axes = plt.subplots(2, 2, figsize=(11.5, 9.0), dpi=180)
    plt.subplots_adjust(hspace=0.33, wspace=0.28)

    # Panel (a): Theorem 1(2) counterexample on [0,3]^2
    ax = axes[0, 0]
    for i in range(4):
        ax.plot([i, i], [0, 3], color="#cccccc", lw=0.8, zorder=1)
        ax.plot([0, 3], [i, i], color="#cccccc", lw=0.8, zorder=1)
    # Original omega: Gamma_0 = (0,0)->(1,0)->(2,0)->(3,0), Gamma_{e1} = (1,0)->(2,0)->(3,0)
    ax.plot([0, 1, 2, 3], [0, 0, 0, 0], color="#1f77b4", lw=3.0, label=r"$\omega$: $\Gamma_0,\Gamma_{e_1}$ (coalesce at $(1,0)$)", zorder=3)
    # Resampled omega^{(z)}: Gamma_0 = (0,0)->(0,1)->(1,1)->(1,2)->(2,2), Gamma_{e1} = (1,0)->(1,1)->(1,2)->(2,2)
    ax.plot([0, 0, 1, 1, 2], [0, 1, 1, 2, 2], color="#d62728", lw=2.4, ls="--",
            label=r"$\omega^{(z)}$: $\Gamma_0$ (coalesce at $(1,1)$)", zorder=4)
    ax.plot([1, 1], [0, 1], color="#ff7f0e", lw=2.4, ls=":", label=r"$\omega^{(z)}$: $\Gamma_{e_1}$ prefix", zorder=4)
    # Highlight key vertices
    ax.scatter([1], [0], s=80, color="#1f77b4", edgecolor="k", zorder=5)
    ax.scatter([1], [1], s=80, color="#d62728", edgecolor="k", zorder=5)
    ax.scatter([2], [2], s=110, marker="s", color="#9467bd", edgecolor="k", zorder=6)
    ax.text(1.06, -0.26, r"$c_1=(1,0)$", fontsize=8.5, color="#1f77b4")
    ax.text(1.10, 0.80, r"$c_2=(1,1)$", fontsize=8.5, color="#d62728")
    ax.text(2.10, 2.08, r"$z=(2,2)$", fontsize=9.0, fontweight="bold", color="#6a3d9a")
    ax.text(0.06, 0.12, r"$(0,0)$", fontsize=8)
    ax.text(2.05, 0.14, r"$0.60$", fontsize=8, color="#333333")
    ax.text(2.85, 0.14, r"$0.95$", fontsize=8, color="#333333")
    ax.text(0.06, 1.12, r"$0.45$", fontsize=8, color="#333333")
    ax.text(1.10, 1.12, r"$0.50$", fontsize=8, color="#333333")
    ax.text(1.06, 2.12, r"$0.45$", fontsize=8, color="#333333")
    r1a = d1["exp1a"]
    ax.text(-0.20, 2.38, f"Exp 1A ({r1a['n_draws']:,} draws):\n100% pass\n"
                         f"min $\\Delta B = {r1a['min_dB']:.3f}$\nmean $= {r1a['mean_dB']:.3f}$",
            fontsize=7.6, bbox=dict(boxstyle="round,pad=0.28", fc="#f8f8f8", ec="#aaaaaa"))
    ax.set_xlim(-0.32, 3.45)
    ax.set_ylim(-0.50, 3.80)
    ax.set_xticks([0, 1, 2, 3])
    ax.set_yticks([0, 1, 2, 3])
    ax.set_xlabel("$x$")
    ax.set_ylabel("$y$")
    ax.set_title("(a) Counterexample to pre-coalescence resampling support")
    ax.legend(loc="upper right", fontsize=7.2, framealpha=0.95)

    # Panel (b): Unif[0,1] survival tails of B^{(K)}(0, e1) and tau_1^{(K)}
    ax = axes[0, 1]
    r256 = d1["exp1bc_K256"]
    r512 = d1["exp1bc_K512"]
    u256 = np.array(r256["u_grid"])
    pB256 = np.array(r256["tail_B1"])
    pT256 = np.array(r256["tail_tau1"])
    pB512 = np.array(r512["tail_B1"])
    pT512 = np.array(r512["tail_tau1"])

    m256 = pB256 > 0
    m512 = pB512 > 0
    ax.semilogy(u256[m256], pB256[m256], "o-", color="#1f77b4", ms=4.5, lw=1.6,
                label=r"$P(B^{(K)}(0,e_1) > u)$, $K=256$")
    ax.semilogy(u256[m512], pB512[m512], "s--", color="#d62728", ms=4.5, lw=1.6,
                label=r"$P(B^{(K)}(0,e_1) > u)$, $K=512$")
    # Reference exponential line fitted on u in [1.5, 3.5] at K=512
    fit_m = (u256 >= 1.5) & (u256 <= 3.5) & (pB512 > 0)
    sl, ic = np.polyfit(u256[fit_m], np.log(pB512[fit_m]), 1)
    ufit = np.linspace(1.0, 3.8, 50)
    ax.semilogy(ufit, np.exp(sl * ufit + ic), ":", color="#222222", lw=1.5,
                label=f"exp fit ($K=512$): slope ${sl:.2f}$")
    # Exit height tail at integer points
    int_u = np.array([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0])
    idx_int = [np.argmin(np.abs(u256 - v)) for v in int_u]
    ax.semilogy(int_u, pT512[idx_int], "^-", color="#2ca02c", ms=4.5, lw=1.4,
                label=r"$P(\tau_1^{(K)} \geq u)$, $K=512$")
    ax.set_xlabel("$u$")
    ax.set_ylabel("Empirical tail probability")
    ax.set_title(r"(b) $\mathrm{Unif}[0,1]$ Busemann and exit-height upper tails")
    ax.set_xlim(0.3, 7.3)
    ax.set_ylim(5e-5, 1.3)
    ax.grid(True, which="both", ls=":", alpha=0.45)
    ax.legend(loc="center right", fontsize=7.6, framealpha=0.94)

    # Panel (c): Coalescence tail and growing truncated Efron-Stein / Talagrand sums
    ax = axes[1, 0]
    cr = np.array(r512["coal_r"], dtype=float)
    cp512 = np.array(r512["coal_tail"], dtype=float)
    cp256 = np.array(r256["coal_tail"], dtype=float)
    m5 = (cr <= 256) & (cp512 > 0)
    m2 = (cr <= 128) & (cp256 > 0)
    ax.loglog(cr[m2], cp256[m2], "o-", color="#1f77b4", ms=4.2, lw=1.4, label=r"$P(D_K(0,e_1) > r)$, $K=256$")
    ax.loglog(cr[m5], cp512[m5], "s-", color="#d62728", ms=4.2, lw=1.5, label=r"$P(D_K(0,e_1) > r)$, $K=512$")
    # Reference r^{-2/3}
    rref = np.array([4.0, 256.0])
    c0 = cp512[np.argmin(np.abs(cr - 16.0))] * (16.0 ** (2.0 / 3.0))
    ax.loglog(rref, c0 * (rref ** (-2.0 / 3.0)), "--", color="#222222", lw=1.3, label=r"reference $r^{-2/3}$")
    ax.set_xlabel("Level $r$")
    ax.set_ylabel(r"$\widehat{P}(D_K(0,e_1) > r)$")
    ax.set_title(r"(c) $\mathrm{Unif}[0,1]$ coalescence tail and Efron-Stein / Talagrand growth")
    ax.grid(True, which="both", ls=":", alpha=0.45)
    ax.legend(loc="lower left", fontsize=7.5, framealpha=0.92)

    # Inset showing truncated Efron-Stein and Talagrand growth vs R
    ax_in = ax.inset_axes([0.52, 0.50, 0.45, 0.45])
    Rg = np.array(r512["R_grid"], dtype=float)
    ax_in.plot(Rg, r512["es_trunc"], "o-", color="#d62728", ms=3.2, lw=1.3, label="Efron-Stein")
    ax_in.plot(Rg, r512["tal_exact_trunc"], "s-", color="#9467bd", ms=3.2, lw=1.3, label="Talagrand exact")
    ax_in.plot(Rg, r512["tal_jensen_trunc"], "^:", color="#2ca02c", ms=3.0, lw=1.2, label="Talagrand Jensen")
    ax_in.set_xscale("log", base=2)
    ax_in.set_xlabel("$R$", fontsize=7.5, labelpad=1)
    ax_in.set_ylabel("Trunc. sum", fontsize=7.5, labelpad=1)
    ax_in.tick_params(labelsize=6.8)
    ax_in.grid(True, ls=":", alpha=0.4)
    ax_in.legend(loc="upper left", fontsize=6.4, framealpha=0.9)

    # Panel (d): Pisier L1 bound vs empirical E|S_n|
    ax = axes[1, 1]
    ns = np.array(r512["n_list"], dtype=float)
    ax.loglog(ns, r512["pisier_rhs"], "s-", color="#d62728", ms=5.5, lw=1.8,
              label=r"Pisier RHS $\frac{1}{2}\widehat{E}[\sqrt{M_K(n)}]$ ($K=512$)")
    ax.loglog(ns, r256["pisier_rhs"], "o--", color="#ff7f0e", ms=4.5, lw=1.4,
              label=r"Pisier RHS ($K=256$)")
    ax.loglog(ns, r512["E_abs_Sn"], "^-", color="#1f77b4", ms=5.5, lw=1.8,
              label=r"Empirical $\widehat{E}|S_n^{(K)}|$ ($K=512$)")
    ax.loglog(ns, r256["E_abs_Sn"], "v--", color="#2ca02c", ms=4.5, lw=1.4,
              label=r"Empirical $\widehat{E}|S_n^{(K)}|$ ($K=256$)")
    # Reference n^{3/4} and n^{1/2}
    ax.loglog(ns, 1.35 * (ns ** 0.75), ":", color="#555555", lw=1.2, label=r"reference $n^{3/4}$")
    ax.loglog(ns, 0.36 * (ns ** 0.50), "-.", color="#888888", lw=1.2, label=r"reference $n^{1/2}$")
    ax.set_xticks(ns)
    ax.set_xticklabels([str(int(x)) for x in ns])
    ax.set_xlabel("Horizontal distance $n$")
    ax.set_ylabel("$L^1$ magnitude / upper bound")
    ax.set_title(r"(d) Pisier $L^1$ bound vs empirical $\widehat{E}|S_n^{(K)}|$")
    ax.grid(True, which="both", ls=":", alpha=0.45)
    ax.legend(loc="upper left", fontsize=7.3, framealpha=0.92)

    out_path = Path("figures/fig1_unif_busemann.png")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out_path, bbox_inches="tight")
    plt.close(fig)


def make_fig2(d2):
    fig, axes = plt.subplots(1, 3, figsize=(13.5, 4.2), dpi=180)
    plt.subplots_adjust(wspace=0.30)

    # Panel (a): Exp 2A (R14 Step 3 refutation)
    ax = axes[0]
    rows = d2["exp2a_r14_refutation"]
    exps = np.array([r["S_exp10"] for r in rows], dtype=float)
    ratios = np.array([r["ratio_gap_to_S_m1_16"] for r in rows], dtype=float)
    ax.semilogy(exps, ratios, "o-", color="#d62728", ms=6.0, lw=1.8,
                label=r"$|u_y - u_x| / S^{-1/16}$ (exact deficit $= 0$)")
    ax.axhline(1.0, color="#555555", ls="--", lw=1.1, label="Threshold ratio $= 1$")
    for x, y, r in zip(exps, ratios, rows):
        ax.annotate(f"$k={r['k']}$", (x, y), textcoords="offset points", xytext=(0, 7),
                    ha="center", fontsize=8)
    ax.set_xlabel(r"Scale exponent $\log_{10} S$")
    ax.set_ylabel(r"Ratio $|u_y - u_x| / S^{-1/16}$")
    ax.set_title("(a) Obstruction 2: R14 Step 3 gap")
    ax.set_ylim(0.3, 55.0)
    ax.grid(True, which="both", ls=":", alpha=0.45)
    ax.legend(loc="upper left", fontsize=7.6, framealpha=0.92)

    # Panel (b): Exp 2B (Obstruction 4: sub-polynomial resonance profile)
    ax = axes[1]
    b = d2["exp2b_subpoly_resonance"]
    xs = np.array(b["profile_log2_n"], dtype=float)
    l2_lo = np.array(b["profile_lower_log2_var"], dtype=float)
    l2_hi = np.array(b["profile_upper_log2_var"], dtype=float)
    # Plot effective exponent log2(Var)/log2(n) vs log10(log2(n))
    lx = np.log10(xs)
    ax.plot(lx, l2_hi / xs, "-", color="#1f77b4", lw=1.8, label=r"Upper bound $\frac{5}{2}n^2 4^{-\sqrt{\log_2 n}}$")
    ax.plot(lx, l2_lo / xs, "-", color="#2ca02c", lw=1.4, alpha=0.85, label=r"Active mode lower bound")
    # Mark resonance dips at N_1, N_2, N_3
    dip_lx = [math.log10(d["log2_Nr"]) for d in b["dips"][:3]]
    dip_eff = [d["effective_exponent_log2Var_over_log2Nr"] for d in b["dips"][:3]]
    ax.scatter(dip_lx, dip_eff, s=55, color="#d62728", edgecolor="k", zorder=5,
               label=r"Resonance dips at $N_1, N_2, N_3$")
    for d in b["dips"][:3]:
        dx = 16 if d["r"] < 3 else -6
        ax.annotate(f"$N_{d['r']}$: {d['effective_exponent_log2Var_over_log2Nr']:.1e}",
                    (math.log10(d["log2_Nr"]), d["effective_exponent_log2Var_over_log2Nr"]),
                    textcoords="offset points", xytext=(dx, 10), ha="center", fontsize=7.4, color="#a01010")
    ax.axhline(0.25, color="#888888", ls=":", lw=1.1, label="Exponent $1/4$")
    ax.set_xlabel(r"Scale $\log_{10}(\log_2 n)$")
    ax.set_ylabel(r"Effective variance exponent $\log_2 \mathrm{Var}(S_n) / \log_2 n$")
    ax.set_title(r"(b) Obstruction 4: $I^{(1/2)}$ sub-polynomial dips")
    ax.set_ylim(-0.08, 2.15)
    ax.grid(True, ls=":", alpha=0.45)
    ax.legend(loc="center right", bbox_to_anchor=(0.99, 0.50), fontsize=7.2, framealpha=0.94)

    # Panel (c): Exp 2C (Obstruction 5: Martin error decay and dyadic chain check)
    ax = axes[2]
    c = d2["exp2c_martin_dyadic_chain"]
    mc = c["martin_checks"]
    inv_log2 = np.array([1.0 / (math.log(2.0 / m["s_mid"]) ** 2) for m in mc])
    rel_err = np.array([m["rel_err_over_sqrt_s"] for m in mc])
    ax.loglog(inv_log2, rel_err, "s-", color="#9467bd", ms=5.5, lw=1.8,
              label=r"$\max_{[s_{k+1},s_k]} (\gamma_{\mathrm{Exp}}-\gamma_0)/\sqrt{s}$")
    # Exact asymptotic slope line sigma0 / 64 * (log(2/s))^{-2}
    asym = (1.0 / math.sqrt(12.0)) / 64.0
    ax.loglog(inv_log2, asym * inv_log2, "--", color="#222222", lw=1.3,
              label=r"Asymptotic $\frac{\sigma_0}{64}(\log(2/s))^{-2}$")
    ch_lines = ["Dyadic chain $s_0=0 \\to s_J=1$:"]
    for ch in c["chains"]:
        ch_lines.append(f"$K={ch['K']}$: $\\max\\, y_r\\Delta_r/\\sqrt{{y_r}}={ch['max_step_ratio_yDelta_over_sqrty']:.3f}$")
    ax.text(0.05, 0.95, "\n".join(ch_lines), transform=ax.transAxes, va="top", ha="left",
            fontsize=7.4, bbox=dict(boxstyle="round,pad=0.3", fc="#f8f8f8", ec="#aaaaaa"))
    ax.set_xlabel(r"$(\log(2/s))^{-2}$")
    ax.set_ylabel(r"Relative Martin error / $\sqrt{s}$")
    ax.set_title("(c) Obstruction 5: Martin dyadic chain")
    ax.grid(True, which="both", ls=":", alpha=0.45)
    ax.legend(loc="lower right", fontsize=7.3, framealpha=0.92)

    out_path = Path("figures/fig2_obstructions.png")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out_path, bbox_inches="tight")
    plt.close(fig)


def main():
    d1 = json.loads(Path("data/exp1_unif_busemann.json").read_text())
    d2 = json.loads(Path("data/exp2_obstructions.json").read_text())
    make_fig1(d1)
    make_fig2(d2)
    print("Generated figures/fig1_unif_busemann.png and figures/fig2_obstructions.png")


if __name__ == "__main__":
    main()
