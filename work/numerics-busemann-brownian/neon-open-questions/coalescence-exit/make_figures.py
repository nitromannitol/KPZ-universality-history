"""
make_figures.py

Generate two summary figures for coalescence-exit/REPORT.md:
  1. fig_coalescence_exit.png:
     (left)  Coalescence tail P(|Gamma_0 \Delta Gamma_{e1}| > r) for Unif[0,1], N(0,1), Exp(1)
             against KPZ r^{-2/3}, barrier r^{-1/2}, and proved r^{-1/4} reference slopes.
     (right) Exit-point fluctuation E|K_N(0) - N| and std(K_N(0) - N) vs N, plus
             stationary Gaussian boundary obstruction E|K_N - N| / (N/sqrt(log N)).
  2. fig_burke_obstructions.png:
     (left)  Burke / dual-weight & 3-step tree self-duality z-scores comparing
             Unif[0,1] and N(0,1) against the integrable Exp(1) control.
     (right) Exact smooth chi^2-divergence of phi_eps(x) = x - eps*x*(1-x) vs naive scaling
             and empirical Prekopa probabilities P(G'_{0,(n,n)} <= E[G']) vs e^{-1}.
"""

import csv
import json
import math
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def load_csv(path):
    rows = []
    with open(path, "r") as f:
        header = f.readline().strip().split(",")
        for line in f:
            line = line.strip()
            if not line:
                continue
            # Handle both quoted and unquoted Unif[0,1] / N(0,1)
            line = line.replace('"Unif[0,1]"', "Unif01").replace("Unif[0,1]", "Unif01")
            line = line.replace('"N(0,1)"', "N01").replace("N(0,1)", "N01")
            line = line.replace('"Exp(1)"', "Exp1").replace("Exp(1)", "Exp1")
            parts = line.split(",")
            d = dict(zip(header, parts))
            if d["law"] == "Unif01":
                d["law"] = "Unif[0,1]"
            elif d["law"] == "N01":
                d["law"] = "N(0,1)"
            elif d["law"] == "Exp1":
                d["law"] = "Exp(1)"
            rows.append(d)
    return rows


def main():
    sim_rows = load_csv(".build/sim_results_3000.csv")
    with open(".build/verify_obstructions.json", "r") as f:
        obs = json.load(f)

    colors = {"Unif[0,1]": "#1f77b4", "N(0,1)": "#d62728", "Exp(1)": "#2ca02c"}
    markers = {"Unif[0,1]": "o", "N(0,1)": "s", "Exp(1)": "^"}

    # --- Figure 1: Coalescence tail & exit-point scaling ---
    fig, axes = plt.subplots(1, 2, figsize=(11.5, 4.6), dpi=160)

    ax = axes[0]
    for law in ["Unif[0,1]", "N(0,1)", "Exp(1)"]:
        sub = [r for r in sim_rows if r["kind"] == "symdiff" and r["law"] == law]
        rs = np.array([float(r["param"]) for r in sub])
        ps = np.array([float(r["v1"]) for r in sub])
        ses = np.array([float(r["v2"]) for r in sub])
        ax.errorbar(rs, ps, yerr=2.0 * ses, fmt=markers[law] + "-", color=colors[law],
                    capsize=3, markersize=5, lw=1.6, label=law)
    r_ref = np.array([16.0, 512.0])
    ax.plot(r_ref, 0.90 * (r_ref ** (-2.0 / 3.0)), "k--", lw=1.2, label=r"KPZ slope $r^{-2/3}$")
    ax.plot(r_ref, 0.45 * (r_ref ** (-0.5)), ":", color="#666666", lw=1.3, label=r"threshold $r^{-1/2}$")
    ax.plot(r_ref, 0.30 * (r_ref ** (-0.25)), "-.", color="#8c564b", lw=1.2, label=r"proved $r^{-1/4}$ slope")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel(r"Symmetric difference cutoff $r$")
    ax.set_ylabel(r"$\mathbb{P}(|\Gamma_0^{\mathrm{left}} \Delta \Gamma_{e_1}^{\mathrm{left}}| > r)$")
    ax.set_title("Adjacent cocycle geodesic coalescence tail")
    ax.grid(True, which="both", ls=":", alpha=0.4)
    ax.legend(fontsize=8.2, loc="lower left")

    ax = axes[1]
    for law in ["Unif[0,1]", "N(0,1)", "Exp(1)"]:
        sub = [r for r in sim_rows if r["kind"] == "strip" and r["law"] == law]
        Ns = np.array([float(r["param"]) for r in sub])
        ab = np.array([float(r["v7"]) for r in sub])
        ax.plot(Ns, ab, markers[law] + "-", color=colors[law], markersize=5, lw=1.6,
                label=f"{law} $\\mathbb{{E}}|K_N(0)-N|$")
    N_ref = np.array([16.0, 256.0])
    ax.plot(N_ref, 1.55 * (N_ref ** (2.0 / 3.0)), "k--", lw=1.2, label=r"KPZ slope $N^{2/3}$")
    ax.plot(N_ref, 1.05 * (N_ref ** 0.75), ":", color="#666666", lw=1.3, label=r"Newman-Piza $N^{3/4}$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel(r"Strip height $N$")
    ax.set_ylabel(r"Mean exit-point displacement $\mathbb{E}|K_N(0) - N|$")
    ax.set_title("Stationary exit-point fluctuations")
    ax.grid(True, which="both", ls=":", alpha=0.4)
    ax.legend(fontsize=8.2, loc="upper left")

    fig.tight_layout()
    fig.savefig("fig_coalescence_exit.png", dpi=160)
    plt.close(fig)

    # --- Figure 2: Burke failure & stationary Gaussian obstruction ---
    fig, axes = plt.subplots(1, 2, figsize=(11.5, 4.6), dpi=160)

    ax = axes[0]
    labels = [
        r"$\mathrm{Cov}(B_1,B_2)$",
        r"$\mathrm{Cov}(\check\omega_{1,1},\check\omega_{2,1})$",
        r"$\mathrm{Cov}(\check\omega_{1,1},B_1)$",
        r"3-step RUR diff",
        r"3-step RUU diff",
    ]
    x = np.arange(len(labels))
    width = 0.26
    for idx, law in enumerate(["Unif[0,1]", "N(0,1)", "Exp(1)"]):
        drow = [r for r in sim_rows if r["kind"] == "dual" and r["law"] == law][0]
        trow = [r for r in sim_rows if r["kind"] == "tree3" and r["law"] == law][0]
        zs = [
            float(drow["v5"]) / float(drow["v6"]),
            float(drow["v7"]) / float(drow["v8"]),
            float(drow["v9"]) / float(drow["v10"]),
            float(trow["v3"]) / float(trow["v4"]),
            float(trow["v7"]) / float(trow["v8"]),
        ]
        ax.bar(x + (idx - 1) * width, zs, width=width, color=colors[law], alpha=0.85, label=law)
    ax.axhline(0.0, color="k", lw=0.8)
    ax.axhline(2.5, color="#555555", ls="--", lw=0.9)
    ax.axhline(-2.5, color="#555555", ls="--", lw=0.9, label=r"$\pm 2.5\sigma$ reference")
    ax.set_xticks(x)
    ax.set_xticklabels(labels, fontsize=8.0, rotation=15)
    ax.set_ylabel("Signed $z$-score (600 samples)")
    ax.set_title("Burke and 3-step self-duality tests")
    ax.grid(True, axis="y", ls=":", alpha=0.4)
    ax.legend(fontsize=8.2, loc="lower right")

    ax = axes[1]
    p2c = obs["part_2c"]
    Ns_o = np.array([row[0] for row in p2c], dtype=float)
    ratios = np.array([row[3] for row in p2c], dtype=float)
    p_big = np.array([row[4] for row in p2c], dtype=float)
    se_p = np.array([row[5] for row in p2c], dtype=float)
    ax.plot(Ns_o, ratios, "o-", color="#1f77b4", lw=1.8, markersize=6,
            label=r"$\mathbb{E}|K_N-N|\,/\,(N/\sqrt{\log N})$")
    ax.errorbar(Ns_o, p_big, yerr=2.0 * se_p, fmt="s--", color="#d62728", capsize=3,
                lw=1.6, markersize=5, label=r"$\mathbb{P}(|K_N-N| \geq 0.05\,N/\sqrt{\log N})$")
    ax.axhline(0.10, color="k", ls=":", lw=1.2, label="Proved lower bound $0.10$")
    ax.set_xscale("log")
    ax.set_ylim(0.0, 1.05)
    ax.set_xlabel(r"Strip height $N$")
    ax.set_ylabel("Scaled exit-point ratio / exceedance probability")
    ax.set_title("Obstruction 3: stationary Gaussian boundary")
    ax.grid(True, which="both", ls=":", alpha=0.4)
    ax.legend(fontsize=8.0, loc="lower left", bbox_to_anchor=(0.02, 0.14))

    fig.tight_layout()
    fig.savefig("fig_burke_obstructions.png", dpi=160)
    plt.close(fig)
    print("Generated fig_coalescence_exit.png and fig_burke_obstructions.png")


if __name__ == "__main__":
    main()
