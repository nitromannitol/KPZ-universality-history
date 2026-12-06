#!/usr/bin/env python3
"""
Master production runner for brownian-limit pre-registered Experiments 1 and 2:
  Step A: Calibrate mu = (1/2) g(1,1) via BOTH point-to-point n^{-2/3} extrapolation
          AND periodic ring 1/L extrapolation (validated against exact mu=2 for exp).
  Step B: Run tilted_p2l across m in {128, 256, 512, 1024, 2048, 4096} for all 6 laws
          and compute both direct m^{-1/3} E[M_{m,kappa,r0}] (with propagated SE(mu))
          and mu-invariant Richardson estimator c_{0,Rich}(m,kappa).
  Step C: Run periodic ring L=4096 (6 independent replicas, 3 flat + 3 rough) for all 5
          non-flat laws + exp control to measure sigma_B^2, internal linear predictor
          beta_lin(n; p), and cross-replica nonlinear predictor beta_nl(n) for Hypothesis (H1).
  Step D: Run planar_col (T=2048) for exp and unif to measure the column-filtration
          lower bound ||S_n||_2 - ||B(0,(n,n)) - E B(0,(n,n))||_2 directly.
All raw outputs are small JSON/CSV files under brownian-limit/data/ (< 5 MB total).
"""
import json
import math
import os
import subprocess
import time
import numpy as np

BIN_P2L = "./brownian-limit/.build/p2l_tilted"
BIN_RING = "./brownian-limit/.build/ring_h1"
DATA_DIR = "brownian-limit/data"
NTHREADS = 6

def run_cmd(cmd):
    t0 = time.time()
    out = subprocess.check_output(cmd, text=True)
    return out, time.time() - t0

def calibrate_mu():
    """Calibrate mu = (1/2) g(1,1) for unif, bern0.5, exp_unif (and validate exp)."""
    laws = ["exp", "unif", "bern0.5", "exp_unif"]
    # Point-to-point sizes and sample counts (fast on 6 threads: ~25s total)
    p2p_plan = [(256, 4800), (512, 3600), (1024, 2400), (2048, 1200), (4096, 480)]
    calib = {}

    for law in laws:
        print(f"\n=== Calibrating mu for {law} ===")
        pts = []
        for n, nsamp in p2p_plan:
            out, dt = run_cmd([BIN_P2L, "p2p_calib", law, str(n), str(nsamp), str(NTHREADS), "7001"])
            parts = out.strip().split(",")
            mean, se = float(parts[4]), float(parts[5])
            pts.append({"n": n, "nsamp": nsamp, "mean": mean, "se": se, "dt": dt})
            print(f"  p2p {law} n={n:4d} (N={nsamp:4d}, {dt:.2f}s): {mean:.7f} +/- {se:.7f}")
        # Weighted fit: mean(n) = mu + a * n^{-2/3} + b * n^{-1} (using n >= 256)
        # Also 2-param fit on n >= 512: mean(n) = mu + a * n^{-2/3}
        ns = np.array([p["n"] for p in pts], dtype=np.float64)
        ys = np.array([p["mean"] for p in pts], dtype=np.float64)
        ses = np.array([p["se"] for p in pts], dtype=np.float64)
        w = 1.0 / (ses * ses)

        # 3-param fit on all 5 sizes
        X3 = np.vstack([np.ones_like(ns), ns ** (-2.0 / 3.0), ns ** (-1.0)]).T
        cov3 = np.linalg.inv((X3.T * w) @ X3)
        b3 = cov3 @ ((X3.T * w) @ ys)
        chi2_3 = float(np.sum(w * (ys - X3 @ b3) ** 2))

        # 2-param fit on n >= 512
        mask = ns >= 512
        X2 = np.vstack([np.ones(np.sum(mask)), ns[mask] ** (-2.0 / 3.0)]).T
        w2 = w[mask]
        cov2 = np.linalg.inv((X2.T * w2) @ X2)
        b2 = cov2 @ ((X2.T * w2) @ ys[mask])
        chi2_2 = float(np.sum(w2 * (ys[mask] - X2 @ b2) ** 2))

        mu_p2p = float(b3[0])
        mu_p2p_se = float(math.sqrt(cov3[0, 0]))
        print(f"  p2p 3-param fit: mu = {mu_p2p:.7f} +/- {mu_p2p_se:.7f} (chi2={chi2_3:.2f}/2)")
        print(f"  p2p 2-param fit (n>=512): mu = {b2[0]:.7f} +/- {math.sqrt(cov2[0,0]):.7f} (chi2={chi2_2:.2f}/2)")

        # Cross-check with periodic ring at L = 1024, 2048, 4096 (finding diagonal fixed point J(mu)=mu!)
        # For a symmetric law, near the diagonal J(mu) = f(mu) with f'(mu_diag) = -1,
        # so the diagonal mu_L satisfies mu_L = (mu_in + J_L(mu_in)) / 2 to O((mu_in - mu_L)^2)!
        # Let's verify this! Since f is an involution (f(f(a)) = a) with f(mu*) = mu*,
        # f'(mu*) = -1, hence (a + f(a))/2 = mu* + O((a - mu*)^2)!!
        ring_pts = []
        mu_guess = 2.0 if law == "exp" else mu_p2p
        for L, Tburn, Trun in [(1024, 15000, 60000), (2048, 30000, 120000), (4096, 60000, 180000)]:
            out, dt = run_cmd([BIN_RING, law, str(L), f"{mu_guess:.10f}", str(Tburn), str(Trun), "20", "6", str(8100 + L), "16"])
            jdata = json.loads(out)
            js = np.array([rep["mean_J"] for rep in jdata["replicas"]])
            jmean = float(np.mean(js))
            jse = float(np.std(js, ddof=1) / math.sqrt(len(js)))
            mu_L = 0.5 * (mu_guess + jmean)
            mu_L_se = 0.5 * jse
            ring_pts.append({"L": L, "mu_in": mu_guess, "mean_J": jmean, "se_J": jse, "mu_L": mu_L, "mu_L_se": mu_L_se, "dt": dt})
            print(f"  ring {law} L={L:4d} ({dt:.2f}s): J={jmean:.7f}+/-{jse:.7f} => mu_L={mu_L:.7f}+/-{mu_L_se:.7f}")
        # Extrapolate mu_L = mu_inf + c / L
        Ls = np.array([p["L"] for p in ring_pts], dtype=np.float64)
        mLs = np.array([p["mu_L"] for p in ring_pts], dtype=np.float64)
        sLs = np.array([max(p["mu_L_se"], 1e-7) for p in ring_pts], dtype=np.float64)
        wL = 1.0 / (sLs * sLs)
        XL = np.vstack([np.ones_like(Ls), 1.0 / Ls]).T
        covL = np.linalg.inv((XL.T * wL) @ XL)
        bL = covL @ ((XL.T * wL) @ mLs)
        chi2_L = float(np.sum(wL * (mLs - XL @ bL) ** 2))
        mu_ring = float(bL[0])
        mu_ring_se = float(math.sqrt(covL[0, 0]))
        print(f"  ring 1/L fit: mu = {mu_ring:.7f} +/- {mu_ring_se:.7f} (chi2={chi2_L:.2f}/1)")

        # Combined conservative mu estimate and uncertainty (include half discrepancy if > se)
        if law == "exp":
            mu_use, mu_se = 2.0, 0.0
        else:
            # Ring 1/L extrapolation has much smaller SE; combine with discrepancy check vs p2p
            diff = abs(mu_ring - mu_p2p)
            comb_se = math.sqrt(mu_ring_se ** 2 + mu_p2p_se ** 2)
            mu_use = mu_ring
            mu_se = max(mu_ring_se, 0.5 * diff if diff > 2.0 * comb_se else mu_ring_se)
            print(f"  ==> Adopted mu({law}) = {mu_use:.7f} +/- {mu_se:.7f} (|ring - p2p| = {diff:.7f}, {diff/comb_se:.2f} sigma)")

        calib[law] = {
            "p2p_pts": pts,
            "p2p_mu_3p": mu_p2p,
            "p2p_se_3p": mu_p2p_se,
            "p2p_chi2_3p": chi2_3,
            "p2p_mu_2p": float(b2[0]),
            "p2p_se_2p": float(math.sqrt(cov2[0, 0])),
            "ring_pts": ring_pts,
            "ring_mu": mu_ring,
            "ring_se": mu_ring_se,
            "ring_chi2": chi2_L,
            "mu_use": mu_use,
            "mu_se": mu_se,
        }

    # Exact mu = 1 for bern0.8 and secb6_e0
    calib["bern0.8"] = {"mu_use": 1.0, "mu_se": 0.0}
    calib["secb6_e0"] = {"mu_use": 1.0, "mu_se": 0.0}

    with open(os.path.join(DATA_DIR, "mu_calibration.json"), "w") as f:
        json.dump(calib, f, indent=2)
    return calib

def run_exp1_h2(calib):
    """Experiment 1: Parabolically tilted point-to-line test of Hypothesis (H2)."""
    print("\n================ EXPERIMENT 1: HYPOTHESIS (H2) ================")
    kappa_grids = {
        "exp":      [0.0, 0.04, 0.08, 0.12, 0.16, 0.20, 0.24],
        "unif":     [0.0, 0.01, 0.02, 0.03, 0.04, 0.05, 0.06],
        "bern0.5":  [0.0, 0.01, 0.02, 0.03, 0.04, 0.05, 0.06],
        "exp_unif": [0.0, 0.04, 0.08, 0.12, 0.16, 0.20, 0.24],
        "bern0.8":  [0.0, 0.005, 0.01, 0.02],
        "secb6_e0": [0.0, 0.005, 0.01, 0.02],
    }
    m_plan = [(128, 9600), (256, 7200), (512, 4800), (1024, 3000), (2048, 1500), (4096, 480)]
    r0 = 0.5
    results = {}

    for law, kappas in kappa_grids.items():
        mu = calib[law]["mu_use"]
        mu_se = calib[law]["mu_se"]
        print(f"\n--- Tilted p2l for {law} (mu={mu:.7f} +/- {mu_se:.7f}) ---")
        law_res = {"mu": mu, "mu_se": mu_se, "r0": r0, "kappas": kappas, "by_m": {}}
        for m, nsamp in m_plan:
            cmd = [BIN_P2L, "tilted_p2l", law, str(m), f"{mu:.10f}", f"{r0:.4f}", str(nsamp), str(NTHREADS), str(9001 + m)] + [f"{k:.5f}" for k in kappas]
            out, dt = run_cmd(cmd)
            entry = {"nsamp": nsamp, "dt": dt, "p2l": {}}
            for line in out.strip().splitlines():
                parts = line.split(",")
                if parts[0] == "p2p_m":
                    entry["p2p_mean"] = float(parts[5])
                    entry["p2p_se"] = float(parts[6])
                    entry["p2p_scaled"] = float(parts[7])
                    entry["p2p_scaled_se"] = float(parts[8])
                elif parts[0] == "p2l":
                    kap = float(parts[5])
                    mean = float(parts[7])
                    se = float(parts[8])
                    sc = float(parts[9])
                    sc_se_stat = float(parts[10])
                    # Propagate mu calibration uncertainty: |d/dmu (M / m^{1/3})| <= 2 m^{2/3}
                    sc_se_mu = 2.0 * (m ** (2.0 / 3.0)) * mu_se
                    sc_se_tot = math.sqrt(sc_se_stat ** 2 + sc_se_mu ** 2)
                    entry["p2l"][f"{kap:.5f}"] = {
                        "kappa": kap,
                        "mean": mean,
                        "se": se,
                        "scaled": sc,
                        "scaled_se_stat": sc_se_stat,
                        "scaled_se_mu": sc_se_mu,
                        "scaled_se_tot": sc_se_tot,
                        "argmax_u": float(parts[11]),
                        "argmax_u_se": float(parts[12]),
                    }
            law_res["by_m"][str(m)] = entry
            k_show = f"{kappas[2]:.5f}" if len(kappas) > 2 else f"{kappas[1]:.5f}"
            d0 = entry["p2l"][f"{kappas[0]:.5f}"]
            dk = entry["p2l"][k_show]
            print(f"  m={m:4d} (N={nsamp:4d}, {dt:5.2f}s): k=0 -> {d0['scaled']:+.4f}+/-{d0['scaled_se_tot']:.4f} | k={dk['kappa']:.3f} -> {dk['scaled']:+.4f}+/-{dk['scaled_se_tot']:.4f} (|u|={dk['argmax_u']:.2f})")

        # Compute mu-invariant Richardson estimator c0_Rich(m, kappa) = (E[M_{2m}] - 2 E[M_m]) / ((2 - 2^{1/3}) m^{1/3})
        denom_const = 2.0 - (2.0 ** (1.0 / 3.0))
        rich = {}
        for m in [128, 256, 512, 1024, 2048]:
            m2 = 2 * m
            rich[f"{m}_{m2}"] = {}
            for kap in kappas:
                ks = f"{kap:.5f}"
                a = law_res["by_m"][str(m)]["p2l"][ks]
                b = law_res["by_m"][str(m2)]["p2l"][ks]
                c0_hat = (b["mean"] - 2.0 * a["mean"]) / (denom_const * (m ** (1.0 / 3.0)))
                c0_se = math.sqrt(b["se"] ** 2 + 4.0 * a["se"] ** 2) / (denom_const * (m ** (1.0 / 3.0)))
                rich[f"{m}_{m2}"][ks] = {"kappa": kap, "c0_rich": c0_hat, "c0_rich_se": c0_se}
        law_res["richardson"] = rich
        results[law] = law_res

    with open(os.path.join(DATA_DIR, "exp1_h2.json"), "w") as f:
        json.dump(results, f, indent=2)
    return results

def analyze_h1_ring(jdata):
    """Compute sigma_B^2, z_FR, linear predictor beta_lin(n; p), and cross-replica beta_nl(n)."""
    L = jdata["L"]
    reps = jdata["replicas"]
    nrep = len(reps)
    fut_ns = jdata["fut_ns"]
    max_lag = jdata["max_lag"]

    # Per-replica low-q plateau (modes m=1..4) and R(k)
    S_lows = np.array([r["S_low"] for r in reps], dtype=np.float64) # [nrep, 32]
    Rs = np.array([r["R"] for r in reps], dtype=np.float64)         # [nrep, max_lag+1]
    Js = np.array([r["mean_J"] for r in reps], dtype=np.float64)
    roughs = np.array([r["rough"] for r in reps], dtype=int)
    nunstable = int(sum(r["nunstable"] for r in reps))

    # Ultra-low plateau from m=1..4 per replica
    sig2_rep = np.mean(S_lows[:, :4], axis=1)
    sig2_mean = float(np.mean(sig2_rep))
    sig2_se = float(np.std(sig2_rep, ddof=1) / math.sqrt(nrep))

    # Flat vs rough z-score on modes 1..4
    flat_s = sig2_rep[roughs == 0]
    rough_s = sig2_rep[roughs == 1]
    z_fr = float((np.mean(flat_s) - np.mean(rough_s)) / math.sqrt(np.var(flat_s, ddof=1)/len(flat_s) + np.var(rough_s, ddof=1)/len(rough_s) + 1e-30))

    # Linear predictor beta_lin(n; p) via Toeplitz Yule-Walker with ring correction C(k) = R(k) + sig2/L
    # Compute leave-one-replica-out jackknife for honest SE!
    def calc_beta_lin(R_vec, sig2_val, p_order):
        C = R_vec + sig2_val / float(L)
        # Toeplitz matrix Sigma_p[i, j] = C[|i - j|]
        idx = np.abs(np.arange(p_order)[:, None] - np.arange(p_order)[None, :])
        Sigma = C[idx]
        # Small ridge only if nearly singular (e.g. secb6 coboundary)
        evals = np.linalg.eigvalsh(Sigma)
        reg = max(0.0, 1e-10 * C[0] - float(evals[0]))
        if reg > 0:
            Sigma = Sigma + reg * np.eye(p_order)
        betas = []
        for n in fut_ns:
            # c_n[i] = Cov(S_n, I_{-i}) = sum_{m=1}^n C[m + i] for i = 0..p_order-1
            c_n = np.array([np.sum(C[i + 1 : i + n + 1]) for i in range(p_order)], dtype=np.float64)
            w = np.linalg.solve(Sigma, c_n)
            val2 = max(0.0, float(c_n @ w))
            betas.append(math.sqrt(val2))
        return np.array(betas)

    p_order = min(256, max_lag - max(fut_ns))
    R_all = np.mean(Rs, axis=0)
    beta_lin_all = calc_beta_lin(R_all, sig2_mean, p_order)
    # Leave-one-out jackknife for in-sample beta_lin, PLUS strictly unbiased out-of-fold
    # evaluation of the ring-corrected linear predictor squared norm (eliminates plug-in bias!).
    def make_C_sigma_cn(R_vec, sig2_val, p_ord):
        C = R_vec + sig2_val / float(L)
        idx = np.abs(np.arange(p_ord)[:, None] - np.arange(p_ord)[None, :])
        Sigma = C[idx]
        c_list = [np.array([np.sum(C[i + 1 : i + n + 1]) for i in range(p_ord)], dtype=np.float64) for n in fut_ns]
        return C, Sigma, c_list

    jk_lin = []
    beta_lin_oof2_reps = np.zeros((nrep, len(fut_ns)))
    for r in range(nrep):
        R_loo = np.mean(np.delete(Rs, r, axis=0), axis=0)
        s2_loo = float(np.mean(np.delete(sig2_rep, r)))
        jk_lin.append(calc_beta_lin(R_loo, s2_loo, p_order))

        # Out-of-fold evaluation on held-out replica r
        C_tr, Sig_tr, c_tr_list = make_C_sigma_cn(R_loo, s2_loo, p_order)
        C_te, Sig_te, c_te_list = make_C_sigma_cn(Rs[r], float(sig2_rep[r]), p_order)
        ev = np.linalg.eigvalsh(Sig_tr)
        reg = max(0.0, 1e-10 * C_tr[0] - float(ev[0]))
        if reg > 0:
            Sig_tr = Sig_tr + reg * np.eye(p_order)
        for fi in range(len(fut_ns)):
            w_tr = np.linalg.solve(Sig_tr, c_tr_list[fi])
            beta_lin_oof2_reps[r, fi] = float(2.0 * (w_tr @ c_te_list[fi]) - w_tr @ (Sig_te @ w_tr))

    jk_lin = np.array(jk_lin)
    beta_lin_se = np.sqrt((nrep - 1.0) / nrep * np.sum((jk_lin - np.mean(jk_lin, axis=0)) ** 2, axis=0))
    beta_lin_oof2_mean = np.mean(beta_lin_oof2_reps, axis=0)
    beta_lin_oof2_se = np.std(beta_lin_oof2_reps, axis=0, ddof=1) / math.sqrt(nrep)

    # Also check stability at half order p_order // 2
    beta_lin_half = calc_beta_lin(R_all, sig2_mean, p_order // 2)

    # Cross-replica out-of-fold nonlinear quadratic-feature predictor beta_nl(n)
    As = np.array([r["A"] for r in reps], dtype=np.float64)     # [nrep, 11, 11]
    Bs = np.array([r["B"] for r in reps], dtype=np.float64)     # [nrep, 9, 11]
    vSs = np.array([r["var_S"] for r in reps], dtype=np.float64) # [nrep, 9]

    beta_nl2_reps = np.zeros((nrep, len(fut_ns)))
    beta_lin5_reps = np.zeros((nrep, len(fut_ns))) # linear-only subset (features 0..5) out-of-fold
    for r in range(nrep):
        A_tr = np.mean(np.delete(As, r, axis=0), axis=0)
        B_tr = np.mean(np.delete(Bs, r, axis=0), axis=0)
        A_te = As[r]
        B_te = Bs[r]
        # Regularize slightly for numerical stability
        A_tr_reg = A_tr + 1e-10 * np.diag(np.diag(A_tr) + 1e-12)
        A5_tr = A_tr[:6, :6] + 1e-10 * np.diag(np.diag(A_tr[:6, :6]) + 1e-12)
        for fi in range(len(fut_ns)):
            w_nl = np.linalg.solve(A_tr_reg, B_tr[fi])
            # Unbiased out-of-fold R^2 numerator: 2 w^T b_te - w^T A_te w
            beta_nl2_reps[r, fi] = float(2.0 * (w_nl @ B_te[fi]) - w_nl @ (A_te @ w_nl))
            w_l5 = np.linalg.solve(A5_tr, B_tr[fi, :6])
            beta_lin5_reps[r, fi] = float(2.0 * (w_l5 @ B_te[fi, :6]) - w_l5 @ (A_te[:6, :6] @ w_l5))

    beta_nl2_mean = np.mean(beta_nl2_reps, axis=0)
    beta_nl2_se = np.std(beta_nl2_reps, axis=0, ddof=1) / math.sqrt(nrep)
    beta_lin5_mean = np.mean(beta_lin5_reps, axis=0)
    beta_lin5_se = np.std(beta_lin5_reps, axis=0, ddof=1) / math.sqrt(nrep)
    # Paired excess quadratic predictive variance (exact cancellation of linear ring-sum constraint!)
    delta_nl2_reps = beta_nl2_reps - beta_lin5_reps
    delta_nl2_mean = np.mean(delta_nl2_reps, axis=0)
    delta_nl2_se = np.std(delta_nl2_reps, axis=0, ddof=1) / math.sqrt(nrep)

    # Partial Maxwell-Woodroofe sum over dyadic lags using piecewise interpolation on n=1..256
    # Actually compute exact sum_{n=1}^{256} n^{-3/2} beta_lin(n) on ALL n=1..256 directly!
    C_all = R_all + sig2_mean / float(L)
    idx = np.abs(np.arange(p_order)[:, None] - np.arange(p_order)[None, :])
    Sigma = C_all[idx]
    evals = np.linalg.eigvalsh(Sigma)
    reg = max(0.0, 1e-10 * C_all[0] - float(evals[0]))
    if reg > 0:
        Sigma = Sigma + reg * np.eye(p_order)
    mw_partial = 0.0
    for n in range(1, 257):
        c_n = np.array([np.sum(C_all[i + 1 : i + n + 1]) for i in range(p_order)], dtype=np.float64)
        w = np.linalg.solve(Sigma, c_n)
        bn = math.sqrt(max(0.0, float(c_n @ w)))
        mw_partial += bn / (n ** 1.5)

    return {
        "law": jdata["law"],
        "L": L,
        "mu": jdata["mu"],
        "mean_J": float(np.mean(Js)),
        "se_J": float(np.std(Js, ddof=1) / math.sqrt(nrep)),
        "nunstable": nunstable,
        "R0": float(R_all[0]),
        "C1_over_C0": float((R_all[1] + sig2_mean / L) / (R_all[0] + sig2_mean / L)),
        "sigma2_B": sig2_mean,
        "sigma2_B_se": sig2_se,
        "sigma_B": math.sqrt(max(0.0, sig2_mean)),
        "sigma_B_se": sig2_se / (2.0 * math.sqrt(max(1e-12, sig2_mean))),
        "z_FR": z_fr,
        "p_order": p_order,
        "fut_ns": fut_ns,
        "var_S_mean": [float(x) for x in np.mean(vSs, axis=0)],
        "beta_lin": [float(x) for x in beta_lin_all],
        "beta_lin_se": [float(x) for x in beta_lin_se],
        "beta_lin_half_p": [float(x) for x in beta_lin_half],
        "beta_lin_oof2": [float(x) for x in beta_lin_oof2_mean],
        "beta_lin_oof2_se": [float(x) for x in beta_lin_oof2_se],
        "beta_nl2_oof": [float(x) for x in beta_nl2_mean],
        "beta_nl2_oof_se": [float(x) for x in beta_nl2_se],
        "beta_lin5_oof": [float(x) for x in beta_lin5_mean],
        "beta_lin5_oof_se": [float(x) for x in beta_lin5_se],
        "delta_nl2_oof": [float(x) for x in delta_nl2_mean],
        "delta_nl2_oof_se": [float(x) for x in delta_nl2_se],
        "mw_partial_sum_256": float(mw_partial),
        "S_low_mean": [float(x) for x in np.mean(S_lows, axis=0)],
    }

def run_exp2_h1(calib):
    """Experiment 2: Periodic ring H1 test + planar column-filtration test."""
    print("\n================ EXPERIMENT 2: HYPOTHESIS (H1) & COLUMN FILTRATION ================")
    ring_laws = ["exp", "unif", "bern0.5", "exp_unif", "secb6_e0"]
    L = 4096
    Tburn = 300000
    Trun = 300000
    severy = 20
    nrep = 6
    max_lag = 512

    ring_results = {}
    for law_idx, law in enumerate(ring_laws):
        mu = calib[law]["mu_use"]
        # Use ring_pts mu_L at L=4096 if available so tilt error on L=4096 ring is minimal!
        mu_ring_4096 = mu
        if "ring_pts" in calib[law]:
            for rp in calib[law]["ring_pts"]:
                if rp["L"] == 4096:
                    mu_ring_4096 = rp["mu_L"]
        print(f"\n--- Ring H1 for {law} (L={L}, mu={mu_ring_4096:.7f}, Tburn={Tburn}, Trun={Trun}, reps={nrep}) ---")
        out, dt = run_cmd([BIN_RING, law, str(L), f"{mu_ring_4096:.10f}", str(Tburn), str(Trun), str(severy), str(nrep), str(12001 + 100 * law_idx), str(max_lag)])
        jdata = json.loads(out)
        summary = analyze_h1_ring(jdata)
        summary["dt"] = dt
        ring_results[law] = summary
        print(f"  done in {dt:.1f}s | unstable={summary['nunstable']} | J-mu={summary['mean_J']-mu_ring_4096:+.6f} | sigma_B^2={summary['sigma2_B']:.6f}+/-{summary['sigma2_B_se']:.6f} | z_FR={summary['z_FR']:+.2f}")
        print(f"  beta_lin(n=1,16,64,256): {summary['beta_lin'][0]:.4f}, {summary['beta_lin'][4]:.4f}, {summary['beta_lin'][6]:.4f}, {summary['beta_lin'][8]:.4f} | MW_sum(1..256)={summary['mw_partial_sum_256']:.4f}")
        print(f"  beta_lin_oof2(n=16,64,256): {summary['beta_lin_oof2'][4]:+.4f}+/-{summary['beta_lin_oof2_se'][4]:.4f}, {summary['beta_lin_oof2'][6]:+.4f}+/-{summary['beta_lin_oof2_se'][6]:.4f}, {summary['beta_lin_oof2'][8]:+.4f}+/-{summary['beta_lin_oof2_se'][8]:.4f}")
        print(f"  delta_nl2_oof(n=16,64,256): {summary['delta_nl2_oof'][4]:+.5f}+/-{summary['delta_nl2_oof_se'][4]:.5f}, {summary['delta_nl2_oof'][6]:+.5f}+/-{summary['delta_nl2_oof_se'][6]:.5f}, {summary['delta_nl2_oof'][8]:+.5f}+/-{summary['delta_nl2_oof_se'][8]:.5f}")

    # Planar column-filtration test (T = 2048, 1200 samples on 6 threads)
    col_results = {}
    for law in ["exp", "unif"]:
        print(f"\n--- Planar column-filtration test for {law} (T=2048, N=1200) ---")
        out, dt = run_cmd([BIN_P2L, "planar_col", law, "2048", "1200", str(NTHREADS), "55001"])
        rows = []
        for line in out.strip().splitlines():
            p = line.split(",")
            rows.append({
                "T": int(p[2]), "n": int(p[3]), "nsamp": int(p[4]),
                "horiz_sd": float(p[5]), "horiz_sd_se": float(p[6]),
                "diag_sd": float(p[7]), "diag_sd_se": float(p[8]),
                "col_lb": float(p[9]),
            })
            print(f"  n={int(p[3]):3d}: ||S_n||_2={float(p[5]):.4f}+/-{float(p[6]):.4f} | ||B(0,(n,n))||_2={float(p[7]):.4f}+/-{float(p[8]):.4f} | col_LB={float(p[9]):.4f}")
        col_results[law] = {"dt": dt, "rows": rows}

    out_all = {"ring": ring_results, "planar_col": col_results}
    with open(os.path.join(DATA_DIR, "exp2_h1.json"), "w") as f:
        json.dump(out_all, f, indent=2)
    return out_all

def main():
    import sys
    t_start = time.time()
    if "--only-exp2" in sys.argv:
        with open(os.path.join(DATA_DIR, "mu_calibration.json")) as f:
            calib = json.load(f)
        run_exp2_h1(calib)
    else:
        calib = calibrate_mu()
        run_exp1_h2(calib)
        run_exp2_h1(calib)
    print(f"\nALL PRODUCTION RUNS COMPLETED in {time.time() - t_start:.1f}s")

if __name__ == "__main__":
    main()
