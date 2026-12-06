#!/usr/bin/env python3
"""
Generate crisp PNG figures for brownian-limit/REPORT.md from data/*.json:
  figures/fig1_h2_tilted_p2l.png : Hypothesis (H2) across all 6 laws (scaled E[M_{m,kappa,0.5}] vs m,
                                   kappa sweep with mu-free Richardson check, and Theorem 2 lower
                                   bound sigma_B^lb vs ring diffusivity sigma_B).
  figures/fig2_h1_vs_column.png  : Hypothesis (H1) internal predictor beta_lin(n) vs planar
                                   column-filtration lower bound, plus unbiased out-of-fold linear
                                   squared norm and paired quadratic nonlinear excess.
"""
import json
import math
import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

DATA_DIR = "brownian-limit/data"
FIG_DIR = "brownian-limit/figures"

def set_log2_x(ax):
    try:
        ax.set_xscale("log", base=2)
    except (TypeError, ValueError):
        ax.set_xscale("log", basex=2)

def load_json(name):
    with open(os.path.join(DATA_DIR, name)) as f:
        return json.load(f)

def make_fig1(h2, h1, cbm):
    plt.rcParams.update({
        "font.size": 9.5,
        "axes.labelsize": 10,
        "axes.titlesize": 10.2,
        "legend.fontsize": 7.6,
        "xtick.labelsize": 8.5,
        "ytick.labelsize": 8.5,
    })
    fig, axes = plt.subplots(1, 3, figsize=(14.0, 4.35), constrained_layout=True)

    # Panel (a): m^{-1/3} E[M_{m,kappa,0.5}] vs m across positive kappa for KPZ laws vs negative controls
    ax = axes[0]
    specs = [
        ("exp",      "0.08000", "Exp(1), $\\kappa=0.08$",            "#1f77b4", "o", "-"),
        ("exp_unif", "0.08000", "Exp(1)+0.5 U[0,1], $\\kappa=0.08$", "#9467bd", "D", "-"),
        ("unif",     "0.02000", "U[0,1], $\\kappa=0.02$",            "#2ca02c", "s", "-"),
        ("bern0.5",  "0.02000", "Ber(0.5), $\\kappa=0.02$",          "#ff7f0e", "^", "-"),
        ("secb6_e0", "0.00500", "secb6 ($p=p_c$), $\\kappa=0.005$",  "#7f7f7f", "v", "--"),
        ("bern0.8",  "0.00500", "Ber(0.8) flat, $\\kappa=0.005$",    "#d62728", "x", ":"),
    ]
    ms = [128, 256, 512, 1024, 2048, 4096]
    for law, ks, label, color, mk, ls in specs:
        ys, es = [], []
        for m in ms:
            d = h2[law]["by_m"][str(m)]["p2l"][ks]
            ys.append(d["scaled"])
            es.append(d["scaled_se_tot"])
        ax.errorbar(ms, ys, yerr=es, label=label, color=color, marker=mk, linestyle=ls,
                    markersize=4.5, linewidth=1.4, capsize=2.5)
    ax.axhline(0.0, color="black", linewidth=0.9, linestyle="-", alpha=0.65)
    set_log2_x(ax)
    ax.set_xticks(ms)
    ax.set_xticklabels([str(m) for m in ms])
    ax.set_ylim(-2.22, 0.55)
    ax.set_xlabel("$m$")
    ax.set_ylabel("$m^{-1/3}\\,\\mathbb{E}[\\mathcal{M}_{m,\\kappa,0.5}]$")
    ax.set_title("(a) Hypothesis (H2) across $m$")
    ax.legend(loc="center left", bbox_to_anchor=(0.01, 0.435), frameon=True, framealpha=0.95, fontsize=7.2)
    ax.grid(True, alpha=0.25)

    # Panel (b): Kappa sweep at m = 2048 (filled: direct with SE(mu); open: mu-free Richardson 1024->2048)
    ax = axes[1]
    sweep_specs = [
        ("exp",      "Exp(1)",            "#1f77b4", "o"),
        ("exp_unif", "Exp(1)+0.5 U[0,1]", "#9467bd", "D"),
        ("unif",     "U[0,1]",            "#2ca02c", "s"),
        ("bern0.5",  "Ber(0.5)",          "#ff7f0e", "^"),
    ]
    for law, label, color, mk in sweep_specs:
        kappas = h2[law]["kappas"]
        ys, es = [], []
        ry, re = [], []
        for k in kappas:
            ks = f"{k:.5f}"
            d = h2[law]["by_m"]["2048"]["p2l"][ks]
            ys.append(d["scaled"])
            es.append(d["scaled_se_tot"])
            rd = h2[law]["richardson"]["1024_2048"][ks]
            ry.append(-rd["c0_rich"])
            re.append(rd["c0_rich_se"])
        ax.errorbar(kappas, ys, yerr=es, label=f"{label} ($m=2048$)", color=color,
                    marker=mk, linestyle="-", markersize=4.5, linewidth=1.4, capsize=2.5)
        ax.errorbar(kappas, ry, yerr=re, color=color, marker=mk, linestyle="none",
                    markerfacecolor="white", markersize=4.8, alpha=0.82, capsize=2.0)
    ax.axhline(0.0, color="black", linewidth=0.9, alpha=0.65)
    ax.set_ylim(-2.15, 0.45)
    ax.set_xlabel("$\\kappa$")
    ax.set_ylabel("$m^{-1/3}\\,\\mathbb{E}[\\mathcal{M}_{m,\\kappa,0.5}]$")
    ax.set_title("(b) Quadratic tilt sweep (open: $\\mu$-free Rich.)")
    ax.legend(loc="lower right", frameon=True, framealpha=0.92)
    ax.grid(True, alpha=0.25)

    # Panel (c): Theorem 2 lower bound sigma_B^lb(kappa) vs ring sigma_B
    ax = axes[2]
    cbm_mc = cbm["C_BM_extrap"]
    cbm_ub = cbm["proved_upper_bound"]
    bar_laws = ["exp", "exp_unif", "unif", "bern0.5"]
    bar_labels = ["Exp(1)", "Exp+0.5U", "U[0,1]", "Ber(0.5)"]
    sig_ring, sig_ring_se = [], []
    lb_mc, lb_ub = [], []
    for law in bar_laws:
        rinfo = h1["ring"][law]
        sig_ring.append(rinfo["sigma_B"])
        sig_ring_se.append(rinfo["sigma_B_se"])
        best_mc, best_ub = 0.0, 0.0
        for k in h2[law]["kappas"]:
            if k <= 0:
                continue
            d = h2[law]["by_m"]["2048"]["p2l"][f"{k:.5f}"]
            c0 = max(0.0, -d["scaled"])
            val_mc = ((c0 / cbm_mc) ** 0.75) * (k ** 0.25)
            val_ub = ((c0 / cbm_ub) ** 0.75) * (k ** 0.25)
            if val_mc > best_mc:
                best_mc = val_mc
                best_ub = val_ub
        lb_mc.append(best_mc)
        lb_ub.append(best_ub)
    x = np.arange(len(bar_laws))
    w = 0.26
    ax.bar(x - w, sig_ring, width=w, yerr=sig_ring_se, color="#1f77b4", label="Ring $\\hat\\sigma_B$", capsize=3)
    ax.bar(x,     lb_mc,    width=w, color="#2ca02c", label="Thm 2 LB (MC $C_{\\mathrm{BM}}=0.790$)")
    ax.bar(x + w, lb_ub,    width=w, color="#ff7f0e", label="Thm 2 LB (proved $C_{\\mathrm{BM}}\\leq 3.60$)")
    ax.set_xticks(x)
    ax.set_xticklabels(bar_labels)
    ax.set_ylim(0.0, 2.35)
    ax.set_ylabel("Diffusivity $\\sigma_B$")
    ax.set_title("(c) Theorem 2 lower bound vs ring $\\hat\\sigma_B$")
    ax.legend(loc="upper right", frameon=True, framealpha=0.92)
    ax.grid(True, axis="y", alpha=0.25)

    os.makedirs(FIG_DIR, exist_ok=True)
    outpath = os.path.join(FIG_DIR, "fig1_h2_tilted_p2l.png")
    fig.savefig(outpath, dpi=180)
    plt.close(fig)
    print(f"Saved {outpath}")

def make_fig2(h1):
    plt.rcParams.update({
        "font.size": 9.5,
        "axes.labelsize": 10,
        "axes.titlesize": 10.2,
        "legend.fontsize": 7.6,
        "xtick.labelsize": 8.5,
        "ytick.labelsize": 8.5,
    })
    fig, axes = plt.subplots(1, 2, figsize=(11.8, 4.4), constrained_layout=True)

    ring = h1["ring"]
    col = h1["planar_col"]
    fut_ns = ring["exp"]["fut_ns"]

    # Panel (a): Internal filtration predictor beta_lin(n)/sqrt(R0) vs column filtration lower bound
    ax = axes[0]
    law_styles = [
        ("exp",      "Exp(1)",            "#1f77b4", "o"),
        ("unif",     "U[0,1]",            "#2ca02c", "s"),
        ("bern0.5",  "Ber(0.5)",          "#ff7f0e", "^"),
        ("exp_unif", "Exp(1)+0.5 U[0,1]", "#9467bd", "D"),
        ("secb6_e0", "secb6 ($p=p_c$)",   "#7f7f7f", "v"),
    ]
    for law, label, color, mk in law_styles:
        norm = math.sqrt(ring[law]["R0"])
        ys = np.array(ring[law]["beta_lin"]) / norm
        es = np.array(ring[law]["beta_lin_se"]) / norm
        # Clip lower error bar cleanly for log plot
        yerr_lo = np.minimum(es, ys * 0.85)
        ax.errorbar(fut_ns, ys, yerr=[yerr_lo, es], label=f"Internal $\\mathcal{{H}}_0$: {label}",
                    color=color, marker=mk, linestyle="-", markersize=4.3, linewidth=1.35, capsize=2.3)

    for law, label, color, mk in [("exp", "Exp(1)", "#1f77b4", "o"), ("unif", "U[0,1]", "#2ca02c", "s")]:
        norm = math.sqrt(ring[law]["R0"])
        ns_c = [row["n"] for row in col[law]["rows"]]
        lbs = [row["col_lb"] / norm for row in col[law]["rows"]]
        ax.plot(ns_c, lbs, label=f"Column $\\mathcal{{F}}_n$ LB: {label}",
                color=color, marker=mk, markerfacecolor="white", linestyle="--", markersize=5.0, linewidth=1.5)

    n_ref = np.array([16.0, 256.0])
    ax.plot(n_ref, 0.35 * np.sqrt(n_ref), color="black", linestyle=":", linewidth=1.1, label="Slope $n^{1/2}$")
    set_log2_x(ax)
    ax.set_yscale("log")
    ax.set_xticks([1, 4, 16, 64, 256])
    ax.set_xticklabels(["1", "4", "16", "64", "256"])
    ax.set_ylim(8e-4, 60.0)
    ax.set_xlabel("Window length $n$")
    ax.set_ylabel("Predictor norm / $\\sqrt{\\mathrm{Var}(I_0)}$")
    ax.set_title("(a) Internal $\\mathcal{H}_0$ vs column $\\mathcal{F}_n$ norms")
    ax.legend(loc="upper left", frameon=True, framealpha=0.94, ncol=2, fontsize=6.9, columnspacing=0.9)
    ax.grid(True, alpha=0.25)

    # Panel (b): Unbiased out-of-fold ring-corrected linear norm^2 (filled) vs paired quadratic gain (open)
    ax = axes[1]
    for law, label, color, mk in [
        ("secb6_e0", "secb6 ($p=p_c$)",   "#7f7f7f", "v"),
        ("bern0.5",  "Ber(0.5)",          "#ff7f0e", "^"),
        ("unif",     "U[0,1]",            "#2ca02c", "s"),
        ("exp_unif", "Exp(1)+0.5 U[0,1]", "#9467bd", "D"),
        ("exp",      "Exp(1)",            "#1f77b4", "o"),
    ]:
        r0 = ring[law]["R0"]
        oof_lin = np.array(ring[law]["beta_lin_oof2"]) / r0
        oof_lin_se = np.array(ring[law]["beta_lin_oof2_se"]) / r0
        dnl = np.array(ring[law]["delta_nl2_oof"]) / r0
        dnl_se = np.array(ring[law]["delta_nl2_oof_se"]) / r0
        ax.errorbar(fut_ns, oof_lin, yerr=oof_lin_se, color=color, marker=mk, linestyle="-",
                    markersize=4.4, linewidth=1.35, capsize=2.3, label=f"{label}: OOF lin. $\\hat\\beta_{{\\mathrm{{lin}}}}^2/R(0)$")
        ax.errorbar(fut_ns, dnl, yerr=dnl_se, color=color, marker=mk, markerfacecolor="white",
                    linestyle="--", markersize=4.4, linewidth=1.0, alpha=0.85, capsize=2.0)
    # Add a single legend proxy for dashed/open curves
    ax.plot([], [], color="black", linestyle="--", marker="o", markerfacecolor="white", markersize=4.4,
            linewidth=1.0, label="Open/dashed: paired quad. gain $\\Delta_{\\mathrm{nl}}^2/R(0)$")
    ax.axhline(0.0, color="black", linewidth=0.9, alpha=0.65)
    set_log2_x(ax)
    ax.set_xticks([1, 4, 16, 64, 256])
    ax.set_xticklabels(["1", "4", "16", "64", "256"])
    ax.set_ylim(-0.18, 0.62)
    ax.set_xlabel("Window length $n$")
    ax.set_ylabel("OOF squared norm / $\\mathrm{Var}(I_0)$")
    ax.set_title("(b) Out-of-fold linear norm and quadratic excess")
    ax.legend(loc="center left", bbox_to_anchor=(0.01, 0.65), frameon=True, framealpha=0.94, fontsize=7.1)
    ax.grid(True, alpha=0.25)

    os.makedirs(FIG_DIR, exist_ok=True)
    outpath = os.path.join(FIG_DIR, "fig2_h1_vs_column.png")
    fig.savefig(outpath, dpi=180)
    plt.close(fig)
    print(f"Saved {outpath}")

def main():
    h2 = load_json("exp1_h2.json")
    h1 = load_json("exp2_h1.json")
    cbm = load_json("cbm_mc.json")
    make_fig1(h2, h1, cbm)
    make_fig2(h1)

if __name__ == "__main__":
    main()
