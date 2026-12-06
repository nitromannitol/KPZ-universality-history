import json
import math
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

with open("data/exp1_unif.json") as f:
    e1 = json.load(f)
with open("data/exp2_exp3_obstructions.json") as f:
    e23 = json.load(f)

# ============================================================
# Figure 1: Experiment 1 (Unif[0,1] LPP checks)
# ============================================================
fig, axes = plt.subplots(1, 3, figsize=(13.5, 4.1), dpi=160)

# Panel (a): Characteristic L1 cancellation vs Horizontal L1 (centered)
ax = axes[0]
for t_val, label, marker, color in [
    (0.5, r"$t_*=1/2$", "o", "#1f77b4"),
    (1.0 / 3.0, r"$t_*=1/3$", "s", "#d62728"),
]:
    rows = [r for r in e1["exp1a"] if abs(r["t_star"] - t_val) < 1e-3]
    ms = np.array([r["m"] for r in rows], dtype=float)
    cl1 = np.array([r["char_cl1"] for r in rows])
    cse = np.array([r["char_cse"] for r in rows])
    hl1 = np.array([r["horiz_cl1"] for r in rows])
    hse = np.array([r["horiz_cse"] for r in rows])
    ax.errorbar(ms, cl1, yerr=1.96 * cse, marker=marker, color=color, lw=1.8,
                label=rf"Char. $L^1$ ({label})")
    ax.errorbar(ms, hl1, yerr=1.96 * hse, marker=marker, ls="--", color=color, alpha=0.65, lw=1.4,
                label=rf"Horiz. $L^1$ ({label})")

m_ref = np.array([32.0, 256.0])
ax.plot(m_ref, 0.34 * m_ref ** (1.0 / 3.0), "k:", lw=1.2, label=r"$\propto m^{1/3}$")
ax.plot(m_ref, 0.25 * m_ref ** 0.5, "k-.", lw=1.1, alpha=0.7, label=r"$\propto m^{1/2}$")
ax.set_xscale("log", base=2)
ax.set_yscale("log")
ax.set_xlabel(r"Row scale $m$")
ax.set_ylabel(r"Centered $L^1$ fluctuation")
ax.set_title(r"(a) Characteristic cancellation on $\mathrm{Unif}[0,1]$")
ax.legend(fontsize=7.2, loc="upper left", ncol=1)
ax.grid(True, which="both", alpha=0.25)

# Panel (b): Characteristic L1 / sqrt(m log(2m)) and cancellation ratio
ax = axes[1]
for t_val, label, marker, color in [
    (0.5, r"$t_*=1/2$", "o", "#1f77b4"),
    (1.0 / 3.0, r"$t_*=1/3$", "s", "#d62728"),
]:
    rows = [r for r in e1["exp1a"] if abs(r["t_star"] - t_val) < 1e-3]
    ms = np.array([r["m"] for r in rows], dtype=float)
    c_m13 = np.array([r["char_cl1_over_m13"] for r in rows])
    c_rat = np.array([r["cancel_ratio_centered"] for r in rows])
    ax.plot(ms, c_m13, marker=marker, color=color, lw=1.8, label=rf"Char $L^1 / m^{{1/3}}$ ({label})")
    ax.plot(ms, c_rat, marker=marker, ls="--", color=color, alpha=0.7, lw=1.5, label=rf"Char / Horiz ({label})")
ax.set_xscale("log", base=2)
ax.set_xlabel(r"Row scale $m$")
ax.set_ylabel(r"Normalized ratio")
ax.set_title(r"(b) $m^{1/3}$ plateau and cancellation ratio")
ax.set_ylim(0.0, 0.95)
ax.legend(fontsize=7.5, loc="upper right")
ax.grid(True, which="both", alpha=0.25)

# Panel (c): Single-row exit deviation vs prefix max wandering
ax = axes[2]
for t_val, label, marker, color in [
    (0.5, r"$t_*=1/2$", "o", "#1f77b4"),
    (1.0 / 3.0, r"$t_*=1/3$", "s", "#d62728"),
]:
    rows = [r for r in e1["exp1b"] if abs(r["t_star"] - t_val) < 1e-3]
    Ns = np.array([r["N"] for r in rows], dtype=float)
    em = np.array([r["exit_mean"] for r in rows])
    ese = np.array([r["exit_se"] for r in rows])
    pm = np.array([r["pref_mean"] for r in rows])
    pse = np.array([r["pref_se"] for r in rows])
    slope_e = np.polyfit(np.log(Ns), np.log(em), 1)[0]
    slope_p = np.polyfit(np.log(Ns), np.log(pm), 1)[0]
    ax.errorbar(Ns, em, yerr=1.96 * ese, marker=marker, color=color, lw=1.8,
                label=rf"$|K_N-\rho_* N|$ ({label}, slope {slope_e:.2f})")
    ax.errorbar(Ns, pm, yerr=1.96 * pse, marker=marker, ls="--", color=color, alpha=0.7, lw=1.4,
                label=rf"Prefix max ({label}, slope {slope_p:.2f})")

N_ref = np.array([64.0, 512.0])
ax.plot(N_ref, 0.95 * N_ref ** (2.0 / 3.0), "k:", lw=1.2, label=r"$\propto N^{2/3}$")
ax.plot(N_ref, 1.05 * N_ref ** 0.75, "k-.", lw=1.1, alpha=0.65, label=r"$\propto N^{3/4}$")
ax.set_xscale("log", base=2)
ax.set_yscale("log")
ax.set_xlabel(r"Prefix scale $N$")
ax.set_ylabel(r"Transverse deviation")
ax.set_title(r"(c) Single-row exit vs prefix wandering")
ax.legend(fontsize=6.8, loc="upper left")
ax.grid(True, which="both", alpha=0.25)

plt.tight_layout()
plt.savefig("figures/fig1_unif_checks.png", dpi=160)
plt.close()

# ============================================================
# Figure 2: Experiments 2 and 3 (Obstructions 1 and 2)
# ============================================================
fig, axes = plt.subplots(1, 3, figsize=(13.5, 4.1), dpi=160)

# Panel (a): Exponential phi-mixing of renewal Markov chain (Exp 2A)
ax = axes[0]
ns = np.array([r["n"] for r in e23["exp2a"]["tv_curve"]], dtype=float)
tvs = np.array([r["max_tv"] for r in e23["exp2a"]["tv_curve"]], dtype=float)
lam2 = e23["exp2a"]["lambda2_mod"]
ax.semilogy(ns, tvs, "b-", lw=2.0, label=r"$\max_a d_{\mathrm{TV}}(P_A^n(a,\cdot),\pi)$")
ax.semilogy(ns, 0.8 * (lam2 ** ns), "r--", lw=1.3, label=rf"$0.8\,|\lambda_2|^n$ ($|\lambda_2|={lam2:.4f}$)")
ax.set_xlabel(r"Step $n$")
ax.set_ylabel(r"Total variation distance")
ax.set_title(r"(a) Exponential mixing of renewal chain ($M=12$)")
ax.legend(fontsize=8.0, loc="upper right")
ax.grid(True, which="both", alpha=0.25)

# Panel (b): Mixing resonance I^mix strict separation on exp-3 grid (Exp 2B)
ax = axes[1]
pts = e23["exp2b"]["grid_exp3_separation"]["plot_pts"]
x = np.array([p["log2_N"] for p in pts])
vN = np.array([p["var_N"] for p in pts])
env_old = np.array([p["env_old_l2"] for p in pts])
env_new = np.array([p["env_new_l2"] for p in pts])
ax.semilogy(x, vN, color="#1f77b4", lw=1.4, label=r"$\mathrm{Var}(S_N(I^{\mathrm{mix}}))$")
ax.semilogy(x, x / 128.0, "k:", lw=1.2, label=r"$\frac{1}{128}\log_2 N$ floor")
ax.semilogy(x, env_old, color="#2ca02c", lw=1.5, ls="--", label=r"Old Thm 2 $L^2$ ratio ($\geq 1.05$)")
ax.semilogy(x, env_new, color="#d62728", lw=1.5, ls="-.", label=r"New Thm 1(1) ratio (dips $<10^{-3}$)")
ax.axhline(1.0, color="#555555", ls=":", lw=1.0)
ax.set_xlabel(r"$\log_2 N$")
ax.set_ylabel(r"Variance / envelope ratio")
ax.set_title(r"(b) $I^{\mathrm{mix}}$ separation ($N_2=2^{12}, N_3=2^{36}$)")
ax.set_ylim(5e-5, 1e13)
ax.legend(fontsize=6.8, loc="upper left")
ax.grid(True, which="both", alpha=0.25)

# Panel (c): Exact Martin boundary asymptotics (Exp 3A)
ax = axes[2]
mrows = e23["exp3"]["exp3a_martin"]
ts = np.array([r["t"] for r in mrows])
rl = np.array([r["ratio_low"] for r in mrows])
rh = np.array([r["ratio_high"] for r in mrows])
ax.fill_between(ts, rl, rh, color="#1f77b4", alpha=0.28, label=r"Exact envelope over all $\nu(I_r)=1/2$")
ax.plot(ts, rl, "b-o", ms=4, lw=1.4)
ax.plot(ts, rh, "b-s", ms=4, lw=1.4)
ax.axhline(1.0, color="k", ls="--", lw=1.1, label=r"Martin limit $1$")
ax.set_xscale("log")
ax.set_xlabel(r"Boundary coordinate $t=R^{-2}$")
ax.set_ylabel(r"$(f(t)-f(0)) / \sqrt{t}$")
ax.set_title(r"(c) Martin limit on $I_r=[(r+1)^{-2},r^{-2}]$", fontsize=10.5)
ax.set_ylim(0.75, 1.30)
ax.legend(fontsize=7.8, loc="upper left")
ax.grid(True, which="both", alpha=0.25)

plt.tight_layout(pad=1.2)
plt.savefig("figures/fig2_obstructions.png", dpi=160)
plt.close()
print("Saved figures/fig1_unif_checks.png and figures/fig2_obstructions.png")
