"""Generate all four PNG figures for REPORT.md from data/summary.json."""
import json
import math
import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "data", "summary.json")
FIGDIR = os.path.join(ROOT, "figures")
os.makedirs(FIGDIR, exist_ok=True)

plt.rcParams.update({
    "font.size": 10,
    "axes.titlesize": 11,
    "axes.labelsize": 10,
    "legend.fontsize": 8.5,
    "xtick.labelsize": 9,
    "ytick.labelsize": 9,
    "figure.dpi": 200,
    "axes.grid": True,
    "grid.alpha": 0.25,
    "lines.linewidth": 1.6,
})


def fig1_spread_atom_rings(S):
    r8 = S["rings"]["L8192"]
    fig, axes = plt.subplots(2, 2, figsize=(12.5, 8.8))

    # (a) bern0.8 + eps U
    ax = axes[0, 0]
    cols = ["#111111", "#1f77b4", "#2ca02c", "#ff7f0e", "#d62728", "#9467bd"]
    eps_a = [0.0, 0.02, 0.05, 0.10, 0.20, 0.40]
    tags_a = ["bern0.8_e0", "bern0.8_e0.02", "bern0.8_e0.05", "bern0.8_e0.10", "bern0.8_e0.20", "bern0.8_e0.40"]
    for tag, ep, col in zip(tags_a, eps_a, cols):
        d = r8[tag]
        q = np.array(d["spec_q"])
        y = np.array(d["spec_S"])
        ye = np.array(d["spec_S_se"])
        lbl = r"$\varepsilon=0$ (atom)" if ep == 0 else rf"$\varepsilon={ep:g}$"
        ax.errorbar(q, y, yerr=ye, color=col, fmt="-o", ms=3.0, capsize=2, label=lbl)
    qref = np.logspace(-3.0, -0.8, 30)
    ax.plot(qref, 0.35 * qref ** 2, "--", color="gray", lw=1.2, label=r"$\propto q^2$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(6e-4, 3.5)
    ax.set_ylim(5e-7, 1.0)
    ax.set_xlabel(r"Wavenumber $q = 2\pi m / L$")
    ax.set_ylabel(r"Raw spectrum $S(q)$")
    ax.set_title(r"(a) Supercritical $\mathrm{Ber}(0.8) + \varepsilon U[0,1]$ ($L=8192$)")
    ax.legend(loc="lower right", ncol=2, frameon=True)

    # (b) secb6 spread over [1-eps, 1]
    ax = axes[0, 1]
    eps_b = [0.0, 0.02, 0.05, 0.10, 0.20]
    tags_b = ["secb6_e0", "secb6_e0.02", "secb6_e0.05", "secb6_e0.10", "secb6_e0.20"]
    for tag, ep, col in zip(tags_b, eps_b, cols[:5]):
        d = r8[tag]
        q = np.array(d["spec_q"])
        y = np.array(d["spec_S"])
        ye = np.array(d["spec_S_se"])
        lbl = r"$\varepsilon=0$ (atom)" if ep == 0 else rf"$\varepsilon={ep:g}$"
        ax.errorbar(q, y, yerr=ye, color=col, fmt="-s", ms=3.0, capsize=2, label=lbl)
    qref = np.logspace(-3.0, -0.8, 30)
    ax.plot(qref, 0.017 * qref ** 2, "--", color="gray", lw=1.2, label=r"$\propto q^2$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(6e-4, 3.5)
    ax.set_ylim(3e-8, 0.2)
    ax.set_xlabel(r"Wavenumber $q = 2\pi m / L$")
    ax.set_ylabel(r"Raw spectrum $S(q)$")
    ax.set_title(r"(b) Critical coboundary family $\mathrm{secb6}(\varepsilon)$ ($L=8192$)")
    ax.legend(loc="lower right", ncol=2, frameon=True)

    # (c) bernpc + eps U
    ax = axes[1, 0]
    tags_c = ["bernpc_e0", "bernpc_e0.02", "bernpc_e0.05", "bernpc_e0.10", "bernpc_e0.20"]
    for tag, ep, col in zip(tags_c, eps_b, cols[:5]):
        d = r8[tag]
        q = np.array(d["spec_q"])
        y = np.array(d["spec_S"])
        ye = np.array(d["spec_S_se"])
        lbl = r"$\varepsilon=0$ ($p=p_c$)" if ep == 0 else rf"$\varepsilon={ep:g}$"
        ax.errorbar(q, y, yerr=ye, color=col, fmt="-^", ms=3.2, capsize=2, label=lbl)
    qref = np.logspace(-3.0, -0.8, 30)
    ax.plot(qref, 0.42 * qref, "--", color="gray", lw=1.2, label=r"$\propto q^{1}$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(6e-4, 3.5)
    ax.set_ylim(4e-4, 1.0)
    ax.set_xlabel(r"Wavenumber $q = 2\pi m / L$")
    ax.set_ylabel(r"Raw spectrum $S(q)$")
    ax.set_title(r"(c) Critical $\mathrm{Ber}(p_*) + \varepsilon U[0,1]$ ($L=8192$)")
    ax.legend(loc="lower right", ncol=2, frameon=True)

    # (d) Plateau diffusivity sigma_B^2(eps) vs eps
    ax = axes[1, 1]
    e_a = np.array([0.02, 0.05, 0.10, 0.20, 0.40])
    s_a = np.array([r8[t]["sigma2_extrap"] for t in tags_a[1:]])
    se_a = np.array([r8[t]["sigma2_extrap_se"] for t in tags_a[1:]])
    ax.errorbar(e_a, s_a, yerr=se_a, fmt="o-", color="#1f77b4", capsize=3, label=r"$\mathrm{Ber}(0.8)+\varepsilon U$ ($q^2$-sub.)")

    e_b = np.array([0.02, 0.05, 0.10, 0.20])
    s_b = np.array([r8[t]["sigma2_extrap"] for t in tags_b[1:]])
    se_b = np.array([r8[t]["sigma2_extrap_se"] for t in tags_b[1:]])
    ax.errorbar(e_b, s_b, yerr=se_b, fmt="s-", color="#d62728", capsize=3, label=r"$\mathrm{secb6}(\varepsilon)$ ($q^2$-sub.)")

    s_c = np.array([r8[t]["sigma2_ulow"] for t in tags_c[1:]])
    se_c = np.array([r8[t]["sigma2_ulow_se"] for t in tags_c[1:]])
    ax.errorbar(e_b, s_c, yerr=se_c, fmt="^-", color="#2ca02c", capsize=3, label=r"$\mathrm{Ber}(p_*)+\varepsilon U$ ($m\leq 4$)")

    eg = np.logspace(math.log10(0.015), math.log10(0.5), 40)
    ax.plot(eg, 0.236 * eg ** 2, "--", color="#1f77b4", alpha=0.7, lw=1.2, label=r"$0.236\,\varepsilon^2$")
    ax.plot(eg, 0.22 * eg ** 1.2, ":", color="#2ca02c", alpha=0.8, lw=1.3, label=r"$\propto \varepsilon^{1.2}$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlabel(r"Atom spread width $\varepsilon$")
    ax.set_ylabel(r"Estimated diffusivity $\hat\sigma_B^2(\varepsilon)$")
    ax.set_title(r"(d) Diffusivity scaling with spread width $\varepsilon$ ($L=8192$)")
    ax.legend(loc="lower right", frameon=True)

    fig.tight_layout()
    out = os.path.join(FIGDIR, "fig1_spread_atom_rings.png")
    fig.savefig(out)
    plt.close(fig)
    print("Saved", out)


def fig2_spread_atom_shape_p2p(S):
    sh = S["shape"]
    sq = S["square"]
    fig, axes = plt.subplots(2, 2, figsize=(12.5, 8.8))

    # (a) Off-diagonal limit shape g(s, 1-s) - g(0.5, 0.5) at N=4096
    ax = axes[0, 0]
    cols = ["#111111", "#2ca02c", "#ff7f0e", "#d62728", "#9467bd"]
    for tag, ep, col in zip(
        ["bern0.8_e0_N4096", "bern0.8_e0.05_N4096", "bern0.8_e0.10_N4096", "bern0.8_e0.20_N4096", "bern0.8_e0.40_N4096"],
        [0.0, 0.05, 0.10, 0.20, 0.40],
        cols,
    ):
        d = sh[tag]
        s_arr = np.array(d["s"])
        g_arr = np.array(d["g_mean"]) - d["g_mean"][20]
        g_se = np.array(d["g_se"])
        lbl = r"$\varepsilon=0$ (flat edge)" if ep == 0 else rf"$\varepsilon={ep:g}$"
        ax.plot(s_arr, g_arr, "-", color=col, label=lbl)
    ax.set_xlim(0.20, 0.80)
    ax.set_xlabel(r"Direction $s$ along anti-diagonal $x+y=N$")
    ax.set_ylabel(r"$g_\varepsilon(s, 1-s) - g_\varepsilon(0.5, 0.5)$")
    ax.set_title(r"(a) Off-diagonal shape for $\mathrm{Ber}(0.8)+\varepsilon U$ ($N=4096$)")
    ax.legend(loc="lower center", ncol=2, frameon=True)

    # (b) Diagonal curvature -Delta_h^2 g(0.5) at h=0.08 vs eps
    ax = axes[0, 1]
    e2 = [0.0, 0.02, 0.05, 0.10, 0.20, 0.40]
    t2 = ["bern0.8_e0_N2048", "bern0.8_e0.02_N2048", "bern0.8_e0.05_N2048", "bern0.8_e0.10_N2048", "bern0.8_e0.20_N2048", "bern0.8_e0.40_N2048"]
    c2 = [sh[t]["curv_mean"][3] for t in t2]
    ce2 = [sh[t]["curv_se"][3] for t in t2]
    ax.errorbar(e2, c2, yerr=ce2, fmt="o-", color="#1f77b4", capsize=3, label=r"$\mathrm{Ber}(0.8)+\varepsilon U$ ($N=2048$)")

    e4 = [0.0, 0.05, 0.10, 0.20, 0.40]
    t4 = ["bern0.8_e0_N4096", "bern0.8_e0.05_N4096", "bern0.8_e0.10_N4096", "bern0.8_e0.20_N4096", "bern0.8_e0.40_N4096"]
    c4 = [sh[t]["curv_mean"][3] for t in t4]
    ce4 = [sh[t]["curv_se"][3] for t in t4]
    ax.errorbar(e4, c4, yerr=ce4, fmt="s--", color="#0d47a1", capsize=3, label=r"$\mathrm{Ber}(0.8)+\varepsilon U$ ($N=4096$)")

    es = [0.0, 0.05, 0.20]
    ts = ["secb6_e0_N2048", "secb6_e0.05_N2048", "secb6_e0.20_N2048"]
    cs = [sh[t]["curv_mean"][3] for t in ts]
    ces = [sh[t]["curv_se"][3] for t in ts]
    ax.errorbar(es, cs, yerr=ces, fmt="^-", color="#d62728", capsize=3, label=r"$\mathrm{secb6}(\varepsilon)$ ($N=2048$)")

    eg = np.linspace(0, 0.42, 40)
    ax.plot(eg, 1.48 * eg, ":", color="gray", lw=1.3, label=r"$1.48\,\varepsilon$")
    ax.set_xlabel(r"Atom spread width $\varepsilon$")
    ax.set_ylabel(r"Curvature $-\Delta_{0.08}^2 g_\varepsilon(0.5)$")
    ax.set_title(r"(b) Diagonal curvature vs $\varepsilon$ (paired $h=0.08$)")
    ax.legend(loc="upper left", frameon=True)

    # (c) One-point skewness crossover
    ax = axes[1, 0]
    ns = [256, 512, 1024, 2048, 4096]
    sq_specs = [
        ("exp",           r"$\mathrm{Exp}(1)$ control",    "#7f7f7f", "d--"),
        ("bern0.8_e0",    r"$\mathrm{Ber}(0.8)$ ($\varepsilon=0$)", "#111111", "o-"),
        ("bern0.8_e0.15", r"$\mathrm{Ber}(0.8)+0.15U$",    "#2ca02c", "s-"),
        ("bern0.8_e0.30", r"$\mathrm{Ber}(0.8)+0.30U$",    "#ff7f0e", "^-"),
        ("bern0.8_e0.50", r"$\mathrm{Ber}(0.8)+0.50U$",    "#d62728", "v-"),
    ]
    for prefix, lbl, col, fmt in sq_specs:
        y = [sq[f"{prefix}_n{n}"]["skew"] for n in ns]
        ye = [sq[f"{prefix}_n{n}"]["skew_se"] for n in ns]
        ax.errorbar(ns, y, yerr=ye, fmt=fmt, color=col, capsize=3, label=lbl)
    ax.axhline(0.2241, color="#555555", ls=":", lw=1.2, label=r"$\mathrm{TW}_{\mathrm{GUE}}$ ($0.224$)")
    ax.axhline(0.0, color="#aaaaaa", ls="-", lw=0.8)
    ax.set_xscale("log", basex=2)
    ax.set_xticks(ns)
    ax.set_xticklabels([str(n) for n in ns])
    ax.set_xlabel(r"System size $n$")
    ax.set_ylabel(r"One-point skewness of $T_n$")
    ax.set_title(r"(c) One-point skewness crossover for spread $\mathrm{Ber}(0.8)$")
    ax.legend(loc="lower right", frameon=True, fontsize=8)

    # (d) Scaled amplitude s_n = sd(T_n)/n^{1/3} and wandering IQR(MR)/n^{2/3}
    ax = axes[1, 1]
    for prefix, lbl, col, fmt in sq_specs[1:]:
        y = [sq[f"{prefix}_n{n}"]["s_n"] for n in ns]
        ye = [sq[f"{prefix}_n{n}"]["s_n_se"] for n in ns]
        ax.errorbar(ns, y, yerr=ye, fmt=fmt, color=col, capsize=3, label=lbl)
    ax.set_xscale("log", basex=2)
    ax.set_xticks(ns)
    ax.set_xticklabels([str(n) for n in ns])
    ax.set_ylim(0.03, 0.35)
    ax.set_xlabel(r"System size $n$")
    ax.set_ylabel(r"$s_n = \mathrm{sd}(T_n) / n^{1/3}$")
    ax.set_title(r"(d) Fluctuation scale $s_n$ for $\mathrm{Ber}(0.8)+\varepsilon U$")
    ax.legend(loc="upper right", ncol=2, frameon=True, fontsize=8.0)

    fig.tight_layout()
    out = os.path.join(FIGDIR, "fig2_spread_atom_shape_p2p.png")
    fig.savefig(out)
    plt.close(fig)
    print("Saved", out)


def fig3_other_laws(S):
    r8 = S["rings"]["L8192"]
    r16 = S["rings"].get("L16384", {})
    fig, axes = plt.subplots(1, 3, figsize=(15.0, 4.8))

    # (a) Normalized spectra S(q)/R(0) at L=8192 for Test 1C laws
    ax = axes[0]
    specs = [
        ("bimod_rare", r"$\mathrm{bimod\_rare}$", "#d62728", "o-"),
        ("exp",        r"$\mathrm{Exp}(1)$",      "#111111", "--"),
        ("pois1",      r"$\mathrm{Poisson}(1)$",  "#1f77b4", "s-"),
        ("bimod_sym",  r"$\mathrm{bimod\_sym}$",  "#2ca02c", "^-"),
        ("powtop2",    r"$\mathrm{powtop2}$",     "#ff7f0e", "v-"),
        ("powtop10",   r"$\mathrm{powtop10}$",    "#9467bd", "d-"),
    ]
    for tag, lbl, col, fmt in specs:
        d = r8[tag]
        q = np.array(d["spec_q"])
        r0 = d["R0"]
        y = np.array(d["spec_S"]) / r0
        ye = np.array(d["spec_S_se"]) / r0
        ax.errorbar(q, y, yerr=ye, fmt=fmt, color=col, ms=3.0, capsize=2, label=lbl)
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(6e-4, 3.5)
    ax.set_ylim(1e-3, 2.5)
    ax.set_xlabel(r"Wavenumber $q = 2\pi m / L$")
    ax.set_ylabel(r"Normalized spectrum $S(q) / R(0)$")
    ax.set_title(r"(a) Normalized spectra ($L=8192$)")
    ax.legend(loc="lower right", frameon=True, fontsize=8)

    # (b) Ultra-low-q comparison: powtop10, powtop20, and secb6_e0 at L=8192 and L=16384
    ax = axes[1]
    for tag, lbl, col, fmt in [
        ("powtop10", r"$\mathrm{powtop10}$ ($L=8192$)",  "#9467bd", "d-"),
        ("powtop20", r"$\mathrm{powtop20}$ ($L=8192$)",  "#1f77b4", "o-"),
        ("secb6_e0", r"$\mathrm{secb6}(0)$ ($L=8192$)",  "#111111", "s-"),
    ]:
        d = r8[tag]
        ax.errorbar(d["spec_q"], d["spec_S"], yerr=d["spec_S_se"], fmt=fmt, color=col, ms=3.2, capsize=2, label=lbl)
    if "powtop20" in r16 and "secb6_e0" in r16:
        d16p = r16["powtop20"]
        d16s = r16["secb6_e0"]
        ax.errorbar(d16p["spec_q"][:14], d16p["spec_S"][:14], yerr=d16p["spec_S_se"][:14],
                    fmt="o", color="#d62728", ms=4.5, capsize=2.5, label=r"$\mathrm{powtop20}$ ($L=16384$)")
        ax.errorbar(d16s["spec_q"][:14], d16s["spec_S"][:14], yerr=d16s["spec_S_se"][:14],
                    fmt="s", color="#555555", ms=4.0, capsize=2.5, label=r"$\mathrm{secb6}(0)$ ($L=16384$)")
        plat = d16p["sigma2_extrap"]
    else:
        plat = r8["powtop20"]["sigma2_extrap"]
    qref = np.logspace(-3.4, -1.0, 30)
    ax.plot(qref, 0.017 * qref ** 2, "--", color="gray", lw=1.1, label=r"$\propto q^2$")
    ax.axhline(plat, color="#d62728", ls=":", lw=1.2, label=rf"$\hat\sigma_B^2 = {plat*1e8:.2f}\times 10^{{-8}}$")
    ax.set_xscale("log")
    ax.set_yscale("log")
    ax.set_xlim(3e-4, 0.5)
    ax.set_ylim(8e-9, 5e-3)
    ax.set_xlabel(r"Wavenumber $q = 2\pi m / L$")
    ax.set_ylabel(r"Raw spectrum $S(q)$")
    ax.set_title(r"(b) Plateau emergence in $\mathrm{powtop20}$ vs coboundary")
    ax.legend(loc="lower right", frameon=True, fontsize=7.5)

    # (c) C(1)/C(0) across Test 1C laws (refuting log-convex => C(1)>0)
    ax = axes[2]
    laws = ["powtop20", "powtop10", "powtop2", "bimod_sym", "pois1", "exp", "bimod_rare"]
    labels = [
        "powtop20\n(log-conv.)", "powtop10\n(log-conv.)", "powtop2\n(log-conv.)",
        "bimod_sym", "Poisson(1)", "Exp(1)", "bimod_rare"
    ]
    vals = [r8[t]["C1_over_C0"] for t in laws]
    errs = [r8[t]["C1_over_C0_se"] for t in laws]
    bar_cols = ["#d62728", "#d62728", "#d62728", "#1f77b4", "#1f77b4", "#7f7f7f", "#2ca02c"]
    y_pos = np.arange(len(laws))
    ax.barh(y_pos, vals, xerr=errs, color=bar_cols, alpha=0.85, capsize=3)
    ax.axvline(0.0, color="#111111", lw=1.0)
    ax.set_yticks(y_pos)
    ax.set_yticklabels(labels, fontsize=8.5)
    ax.set_xlabel(r"First-lag correlation $C(1) / C(0)$ ($L=8192$)")
    ax.set_title(r"(c) $C(1)/C(0)$ sign test (red = strictly log-convex)")

    fig.tight_layout()
    out = os.path.join(FIGDIR, "fig3_other_laws.png")
    fig.savefig(out)
    plt.close(fig)
    print("Saved", out)


def fig4_q2_twoleg(S):
    tl = S["twoleg"]
    fig, axes = plt.subplots(1, 3, figsize=(15.0, 4.8))

    # (a) Scaled two-leg deficit profile delta(u, n) at n=4096 with parabolic fits
    ax = axes[0]
    specs = [
        ("exp",     r"$\mathrm{Exp}(1)$",           "#1f77b4", "o"),
        ("ptail5",  r"$\mathrm{plog0}$ ($s^{-5}$)", "#d62728", "s"),
        ("pareto5", r"$\mathrm{Pareto}(5)$",        "#2ca02c", "^"),
    ]
    u_grid = np.linspace(-1.45, 1.45, 100)
    for tag, lbl, col, mk in specs:
        d = tl[f"{tag}_n4096"]
        u = np.array(d["bin_u"])
        y = np.array(d["bin_def2_mean"])
        ye = np.array(d["bin_def2_se"])
        ax.errorbar(u, y, yerr=ye, fmt=mk, color=col, ms=3.5, capsize=2, label=rf"{lbl} ($c_2={d['quad_c2']:.2f}$)")
        ax.plot(u_grid, d["quad_c0"] + d["quad_c2"] * u_grid ** 2, "-", color=col, alpha=0.8)
    # Exact Exp(1) parabola shifted to match c0
    d_exp = tl["exp_n4096"]
    ax.plot(u_grid, d_exp["quad_c0"] + (1.5 * math.log(2.0)) * u_grid ** 2, "--", color="#111111", lw=1.1,
            label=r"Exact $\mathrm{Exp}$ $\frac{3}{2}\ln 2 \approx 1.04$")
    ax.set_xlabel(r"Scaled offset $u = (i - j) / n^{2/3}$")
    ax.set_ylabel(r"Mean scaled deficit $\delta(u, n)$")
    ax.set_title(r"(a) Two-leg deficit profile ($n=4096$)")
    ax.legend(loc="center", bbox_to_anchor=(0.50, 0.36), frameon=True, fontsize=8)

    # (b) Tube-averaged two-leg probability vs n
    ax = axes[1]
    ns = [256, 512, 1024, 2048, 4096]
    curves = [
        ("exp",     6, r"$\mathrm{Exp}(1)$, $K=10$",       "#1f77b4", "o-"),
        ("exp",     5, r"$\mathrm{Exp}(1)$, $K=8$",        "#1f77b4", "o--"),
        ("ptail5",  6, r"$\mathrm{plog0}$ ($s^{-5}$), $K=10$", "#d62728", "s-"),
        ("ptail5",  5, r"$\mathrm{plog0}$ ($s^{-5}$), $K=8$",  "#d62728", "s--"),
        ("pareto5", 4, r"$\mathrm{Pareto}(5)$, $K=6$",     "#2ca02c", "^-"),
        ("pareto5", 3, r"$\mathrm{Pareto}(5)$, $K=4$",     "#2ca02c", "^--"),
    ]
    for tag, kidx, lbl, col, fmt in curves:
        y = [tl[f"{tag}_n{n}"]["tube_p2_mean"][kidx] for n in ns]
        ye = [tl[f"{tag}_n{n}"]["tube_p2_se"][kidx] for n in ns]
        ax.errorbar(ns, y, yerr=ye, fmt=fmt, color=col, capsize=3, label=lbl)
    ax.set_xscale("log", basex=2)
    ax.set_xticks(ns)
    ax.set_xticklabels([str(n) for n in ns])
    ax.set_ylim(0.35, 1.03)
    ax.set_xlabel(r"System size $n$")
    ax.set_ylabel(r"Tube-averaged $\bar p_{\mathrm{2leg}}(K, n)$")
    ax.set_title(r"(b) Uniform positivity of two-leg probability")
    ax.legend(loc="lower left", frameon=True, fontsize=7.8, ncol=2)

    # (c) Binned p_2leg(u; K=10, n) across n for plog0 (s^-5)
    ax = axes[2]
    for n, col, fmt in [(256, "#ff7f0e", "^--"), (1024, "#2ca02c", "s-"), (4096, "#d62728", "o-")]:
        d = tl[f"ptail5_n{n}"]
        ax.errorbar(d["bin_u"], d["bin_p2_K10"], yerr=d["bin_p2_K10_se"],
                    fmt=fmt, color=col, ms=3.5, capsize=2, label=rf"$n={n}$")
    ax.axvline(-1.0, color="gray", ls=":", lw=1.0)
    ax.axvline(+1.0, color="gray", ls=":", lw=1.0)
    ax.set_ylim(0.25, 0.95)
    ax.set_xlabel(r"Scaled offset $u = (i - j) / n^{2/3}$")
    ax.set_ylabel(r"$p_{\mathrm{2leg}}(u; K=10, n)$")
    ax.set_title(r"(c) Tube collapse for $\mathrm{plog0}$ ($s^{-5}$ tail)")
    ax.legend(loc="lower center", frameon=True)

    fig.tight_layout()
    out = os.path.join(FIGDIR, "fig4_q2_twoleg.png")
    fig.savefig(out)
    plt.close(fig)
    print("Saved", out)


def main():
    S = json.load(open(DATA))
    fig1_spread_atom_rings(S)
    fig2_spread_atom_shape_p2p(S)
    fig3_other_laws(S)
    fig4_q2_twoleg(S)


if __name__ == "__main__":
    main()
