#!/usr/bin/env python3
"""Generate Figure 1 (Experiment 1 LPP checks) and Figure 2 (Experiment 2 analytic obstructions)."""
import json
import math
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
D1 = os.path.join(BASE, "data", "exp1_lpp.json")
D2 = os.path.join(BASE, "data", "exp2_analytic.json")
FIG_DIR = os.path.join(BASE, "figures")
os.makedirs(FIG_DIR, exist_ok=True)


def make_fig1():
    with open(D1) as f:
        d = json.load(f)

    fig, axes = plt.subplots(1, 3, figsize=(13.5, 4.1))
    colors = {"unif": "#1f77b4", "bern": "#d62728"}
    labels = {"unif": "Unif[0,1]", "bern": "Ber(1/2)"}

    # Panel (a): Exact doubling bound Delta_dbl(n) / n^{1/3} and calibrated D(n,n) / n^{1/3}
    ax = axes[0]
    for law in ["unif", "bern"]:
        rows = d["exp1A_1C"][law]
        ns = [r["n"] for r in rows]
        dbl_r = [r["dbl_over_n13"] for r in rows]
        dbl_se = [r["se_dbl"] / (r["n"] ** (1.0 / 3.0)) for r in rows]
        dcal_r = [r["D_cal_over_n13"] for r in rows]
        dcal_se = [r["D_cal_se"] / (r["n"] ** (1.0 / 3.0)) for r in rows]
        ax.errorbar(ns, dbl_r, yerr=dbl_se, marker="o", linestyle="-", color=colors[law],
                    capsize=3, label=f"{labels[law]} $\\Delta_{{\\mathrm{{dbl}}}}(n)/n^{{1/3}}$")
        ax.errorbar(ns, dcal_r, yerr=dcal_se, marker="s", linestyle="--", color=colors[law],
                    alpha=0.75, capsize=3, label=f"{labels[law]} $D_{{\\mathrm{{cal}}}}(n,n)/n^{{1/3}}$")
    ax.set_xscale("log", base=2)
    ax.set_ylim(0.15, 1.28)
    ax.set_xlabel("$n$")
    ax.set_ylabel("Ratio to $n^{1/3}$")
    ax.set_title("(a) Doubling bound and $D(n,n)$")
    ax.grid(True, alpha=0.3)
    ax.legend(fontsize=7.2, loc="upper left", ncol=2)

    # Panel (b): 3-layer thin-tube pair gain vs K (log-log) with reference slopes 1/3 and 1/8
    ax = axes[1]
    for law in ["unif", "bern"]:
        rows = d["exp1B"][law]
        ks = [r["K"] for r in rows]
        gt = [r["mean_gain_tube"] for r in rows]
        gse = [r["se_gain_tube"] for r in rows]
        ax.errorbar(ks, gt, yerr=gse, marker="o", linestyle="-", color=colors[law],
                    capsize=3, label=f"{labels[law]} $\\frac{{1}}{{2}}\\mathbb{{E}}|Y_1^{{\\mathrm{{tube}}}}-Y_2^{{\\mathrm{{tube}}}}|$")
    # Reference slope lines anchored at K=64
    k_ref = [64, 512]
    y0 = d["exp1B"]["unif"][0]["mean_gain_tube"]
    ax.plot(k_ref, [y0 * (k / 64.0) ** (1.0 / 3.0) for k in k_ref], "k--", lw=1.1, label="KPZ slope $K^{1/3}$")
    ax.plot(k_ref, [0.75 * y0 * (k / 64.0) ** (1.0 / 8.0) for k in k_ref], "k:", lw=1.2, label="Thm 1 lower slope $K^{1/8}$")
    ax.set_xscale("log", base=2)
    ax.set_yscale("log")
    ax.set_xlabel("$K$")
    ax.set_ylabel("Tube pair fluctuation gain")
    ax.set_title("(b) Thin-tube pair gain (Theorem 1)")
    ax.grid(True, alpha=0.3)
    ax.legend(fontsize=7.5, loc="upper left")

    # Panel (c): Midpoint hitting p_0(n) and ball hitting p_{A_4}(n) (Theorem 2 Part 3)
    ax = axes[2]
    for law in ["unif", "bern"]:
        rows = d["exp1A_1C"][law]
        ns = [r["n"] for r in rows]
        p0 = [r["p_hit0"] for r in rows]
        p4 = [r["p_hitA4"] for r in rows]
        ax.plot([x for x, y in zip(ns, p0) if y > 0], [y for y in p0 if y > 0],
                marker="o", linestyle="-", color=colors[law], label=f"{labels[law]} $p_0(n)$")
        ax.plot(ns, p4, marker="^", linestyle="--", color=colors[law], alpha=0.8,
                label=f"{labels[law]} $\\mathbb{{P}}(\\gamma\\cap A_4\\neq\\emptyset)$")
    ax.axhline(0.125, color="gray", linestyle=":", lw=1.1, label="Threshold $1/8$")
    ax.set_xscale("log", base=2)
    ax.set_yscale("log")
    ax.set_xlabel("$n$")
    ax.set_ylabel("Hitting probability")
    ax.set_title("(c) Midpoint avoidance (Theorem 2.3)")
    ax.grid(True, alpha=0.3)
    ax.legend(fontsize=7.5, loc="lower left")

    fig.tight_layout()
    out_path = os.path.join(FIG_DIR, "fig1_lpp_nonrandom.png")
    fig.savefig(out_path, dpi=180)
    plt.close(fig)
    print("Saved", out_path)


def make_fig2():
    with open(D2) as f:
        d = json.load(f)

    fig, axes = plt.subplots(1, 2, figsize=(10.8, 4.1))

    # Panel (a): Obstruction 2 exact DP subadditive envelope D_res(n)
    ax = axes[0]
    curve = d["exp2B"]["curve"]
    ns = [c["n"] for c in curve]
    ds = [c["D"] for c in curve]
    fl = [c["floor"] for c in curve]
    hb = [c["half_n13"] for c in curve]
    ax.plot(ns, ds, color="#1f77b4", lw=1.5, label="$D_{\\mathrm{res}}(n)$ (exact DP)")
    ax.plot(ns, fl, color="#2ca02c", linestyle="--", lw=1.2, label="Floor $1 + \\log n$")
    ax.plot(ns, hb, color="#d62728", linestyle=":", lw=1.3, label="Gap bound $\\frac{1}{2} n^{1/3}$")
    ax.scatter([64, 4096], [d["exp2B"]["D_at_64"], d["exp2B"]["D_at_4096"]],
               color="#d62728", zorder=5, s=36, label="Resonances $N_1=64,\\ N_2=4096$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel("$n$")
    ax.set_ylabel("$D_{\\mathrm{res}}(n)$")
    ax.set_title("(a) Subadditive resonance envelope (Obstruction 2)")
    ax.grid(True, alpha=0.3)
    ax.legend(fontsize=8, loc="upper left")

    # Panel (b): Vitali good-set fraction & C^{1,1} ratio on depth-5 super-thin Cantor staircase
    ax = axes[1]
    vrows = d["exp2A"]["vitali_checks"]
    deltas = [r["delta"] for r in vrows]
    gfrac = [r["good_leb_over_delta"] for r in vrows]
    qratio = [r["max_quad_over_Lambda"] for r in vrows]
    lratio = [r["max_lin_err_over_C0_delta"] for r in vrows]
    ax.plot(deltas, gfrac, "o-", color="#1f77b4", label="$\\mathrm{Leb}(\\mathcal{G}_\\delta)/\\delta$ (bound $\\geq 0.25$)")
    ax.axhline(0.25, color="#1f77b4", linestyle=":", lw=1.1)
    ax.plot(deltas, qratio, "s--", color="#d62728", label="Max $C^{1,1}$ ratio $/\\Lambda_\\delta$ (bound $\\leq 1$)")
    ax.plot(deltas, lratio, "^-.", color="#2ca02c", label="Max tilt error $/(C_0\\delta)$ (bound $\\leq 0.75$)")
    ax.axhline(0.75, color="#2ca02c", linestyle=":", lw=1.0)
    ax.set_xscale("log")
    ax.invert_xaxis()
    ax.set_ylim(-0.06, 1.12)
    ax.set_xlabel("Scale $\\delta$")
    ax.set_ylabel("Normalized quantity")
    ax.set_title("(b) Vitali regularity on super-thin Cantor $f_5$")
    ax.grid(True, alpha=0.3)
    ax.legend(fontsize=7.8, loc="upper right")

    fig.tight_layout()
    out_path = os.path.join(FIG_DIR, "fig2_analytic_obstructions.png")
    fig.savefig(out_path, dpi=180)
    plt.close(fig)
    print("Saved", out_path)


if __name__ == "__main__":
    make_fig1()
    make_fig2()
