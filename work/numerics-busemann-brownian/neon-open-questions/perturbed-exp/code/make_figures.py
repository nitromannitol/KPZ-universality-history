#!/usr/bin/env python3
import json
import math
import pathlib

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

BASE = pathlib.Path(__file__).resolve().parent.parent
DATA = json.loads((BASE / "data" / "pe_results.json").read_text())
FIG_DIR = BASE / "figures"
FIG_DIR.mkdir(parents=True, exist_ok=True)

COLORS = {"0": "#1b9e77", "1": "#d95f02", "2": "#7570b3"}
LABELS = {
    "0": r"1A: $\mathrm{Exp}(1)+\frac{1}{2}\mathrm{Unif}[0,1]$",
    "1": r"1B: $\mathrm{Exp}(1)+\frac{1}{2}\mathcal{N}(0,1)$",
    "2": r"2: $\mathcal{N}(0,1)$",
}


def make_fig1():
    fig, axes = plt.subplots(1, 3, figsize=(13.2, 4.0), dpi=160)

    # Panel (a): Martin boundary steepness (fhat(t) - m0)/sqrt(t) vs 2 sigma_0
    ax = axes[0]
    for k in ["0", "1", "2"]:
        info = DATA["laws"][k]
        pts = DATA["exp2a_shape"][k]["points"]
        ts = [p["t"] for p in pts if p["t"] <= 0.505]
        ratios = [(p["fhat"] - info["m0"]) / math.sqrt(p["t"]) for p in pts if p["t"] <= 0.505]
        ax.plot(ts, ratios, "o-", color=COLORS[k], label=LABELS[k], linewidth=1.6, markersize=4.5)
        ax.axhline(2.0 * math.sqrt(info["sigma0_sq"]), color=COLORS[k], linestyle="--", alpha=0.55, linewidth=1.1)
    ax.set_xlabel(r"$t$")
    ax.set_ylabel(r"$(\hat f_{1024}(t) - m_0)/\sqrt{t}$")
    ax.set_title("(a) Martin boundary steepness")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=7.5, loc="lower left")

    # Panel (b): Tilted mean deficit -Phi(m)/m^{1/3} at t*=1/2 and t*=1/3
    ax = axes[1]
    ms = [128, 256, 512]
    for k in ["0", "1", "2"]:
        rows = DATA["exp2b_tilted"][k]
        yd = [r["diag"]["negPhi_m13"] for r in rows]
        yo = [r["off"]["negPhi_m13"] for r in rows]
        ax.plot(ms, yd, "o-", color=COLORS[k], label=LABELS[k] + r" ($t_*=1/2$)", linewidth=1.6, markersize=5)
        ax.plot(ms, yo, "s--", color=COLORS[k], alpha=0.75, linewidth=1.3, markersize=4.5)
    ax.set_xscale("log", base=2)
    ax.set_xticks(ms)
    ax.set_xticklabels([str(m) for m in ms])
    ax.set_xlabel(r"$m$")
    ax.set_ylabel(r"$-\widehat\Phi(m)/m^{1/3}$")
    ax.set_title(r"(b) Tilted deficit (solid $t_*=\frac{1}{2}$, dashed $\frac{1}{3}$)")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=7.0, loc="best")

    # Panel (c): Geodesic prefix wandering (t*=1/2) vs N^{3/4} reference
    ax = axes[2]
    Ns = [128, 256, 512]
    for k in ["0", "1", "2"]:
        w = DATA["exp2c_wander"][k]["diag"]
        ys = [r["mean_W"] for r in w["rows"]]
        ses = [r["se_W"] for r in w["rows"]]
        ax.errorbar(Ns, ys, yerr=ses, fmt="o-", color=COLORS[k],
                    label=f"{LABELS[k]} ($\\hat\\xi={w['slope']:.2f}$)", linewidth=1.6, markersize=5, capsize=3)
    ref75 = [0.85 * (n ** 0.75) for n in Ns]
    ax.plot(Ns, ref75, "k:", linewidth=1.4, label=r"$0.85\,N^{3/4}$ tube scale")
    ax.set_xscale("log", base=2)
    ax.set_yscale("log", base=2)
    ax.set_xticks(Ns)
    ax.set_xticklabels([str(n) for n in Ns])
    ax.set_xlabel(r"$N$")
    ax.set_ylabel(r"Mean prefix wandering $W$")
    ax.set_title(r"(c) Prefix wandering ($K=4N$, $t_*=1/2$)")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=7.0, loc="upper left")

    fig.tight_layout()
    fig.savefig(FIG_DIR / "fig1_testbed_checks.png")
    plt.close(fig)


def make_fig2():
    fig, axes = plt.subplots(1, 3, figsize=(13.2, 4.0), dpi=160)

    # Panel (a): Exact 1D exponential entropy ratio (PE13) vs lambda
    ax = axes[0]
    grid = DATA["exp1a_lsi"]["grid"]
    taus = sorted(set(g["tau"] for g in grid))
    for tau in [0.0, 0.25, 1.0, 3.0, 8.0]:
        sub = [g for g in grid if g["tau"] == tau]
        lams = [g["lam"] for g in sub]
        rats = [g["ratio"] for g in sub]
        ax.plot(lams, rats, "o-", linewidth=1.5, markersize=4, label=rf"$\tau={tau:g}$")
    ax.axhline(1.0, color="k", linestyle="--", linewidth=1.2)
    ax.set_xlabel(r"$\lambda$")
    ax.set_ylabel("Entropy / RHS of (PE13)")
    ax.set_title("(a) Exact 1D $\\mathrm{Exp}(1)$ LSI check")
    ax.set_ylim(0.0, 1.08)
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=7.5, loc="lower right")

    # Panel (b): Empirical upper-tail vs proved Bernstein/sub-Gaussian bound (PE8) at m=512
    ax = axes[1]
    cs = [0.5, 1.0, 1.5]
    ckeys = ["05", "10", "15"]
    for k in ["0", "1", "2"]:
        row = DATA["exp1b_conc"][k]["rows"][-1]
        emp = [max(row[f"up_{ck}"], 5e-4) for ck in ckeys]
        bnd = [row["proved_up"][ck] for ck in ckeys]
        ax.plot(cs, emp, "o-", color=COLORS[k], linewidth=1.6, markersize=5, label=LABELS[k] + " (emp)")
        ax.plot(cs, bnd, "s--", color=COLORS[k], alpha=0.65, linewidth=1.2, markersize=4.5)
    ax.set_yscale("log")
    ax.set_xlabel(r"$c = s/\sqrt{L}$ ($L=1024$)")
    ax.set_ylabel("Upper tail probability")
    ax.set_title("(b) Empirical upper tail vs (PE8) (dashed)")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=7.0, loc="lower left")

    # Panel (c): Unbounded-below recovery-coarsening remainder RMS vs proved bound (PE29)
    ax = axes[2]
    Ns = [256, 1024, 4096]
    for k in ["1", "2"]:
        rows = DATA["exp3_remainder"][k]
        rms = [r["rms_maxR"] for r in rows]
        bnd = [r["proved_rms_bound"] for r in rows]
        ax.plot(Ns, rms, "o-", color=COLORS[k], linewidth=1.6, markersize=5, label=LABELS[k] + " (emp RMS)")
        ax.plot(Ns, bnd, "s--", color=COLORS[k], alpha=0.7, linewidth=1.2, markersize=4.5, label=LABELS[k] + " (bound)")
    shell = [math.sqrt(n * math.log(4.0 * n)) for n in Ns]
    ax.plot(Ns, shell, "k:", linewidth=1.5, label=r"Shell scale $\sqrt{N\log(4N)}$")
    ax.set_xscale("log", base=2)
    ax.set_yscale("log", base=2)
    ax.set_xticks(Ns)
    ax.set_xticklabels([str(n) for n in Ns])
    ax.set_xlabel(r"$N$")
    ax.set_ylabel("Remainder magnitude")
    ax.set_title("(c) Coarsening remainder vs (PE29)")
    ax.grid(True, alpha=0.25)
    ax.legend(fontsize=6.8, loc="upper left")

    fig.tight_layout()
    fig.savefig(FIG_DIR / "fig2_concentration_remainder.png")
    plt.close(fig)


if __name__ == "__main__":
    make_fig1()
    make_fig2()
    print("Generated figures in", FIG_DIR)
