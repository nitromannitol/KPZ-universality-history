#!/usr/bin/env python3
"""
Driver for Pre-registered Experiment A (h2-only):
  1. Calibrates diagonal mu_K via quadratic fixed-point iteration on L=4096 periodic rings.
  2. Runs production periodic rings (L=4096, 4 replicas: 2 flat + 2 rough, Tburn=200k, Trun=200k)
     for exp, trunc4, trunc6, trunc8, trunc10, unif, bern0.5, measuring:
       - calibrated mu_K and jackknife SE
       - ring diffusivity sigma_B^2 (low-q modes m=1..8) and flat-vs-rough z-score
       - block-sum kurtosis Kurt(S_n) = E[S_n^4]/(Var(S_n))^2 for n in {1,4,16,64,256}
       - autocovariance R(0..64) and NA sign diagnostics
       - reversibility skewness E[X_0^2 X_1 - X_0 X_1^2] / R(0)^{3/2}
  3. Runs tilted_p2l for exp, trunc4, trunc6, trunc8, trunc10 across
     m in {128, 256, 512, 1024, 2048} with nsamp = {1600, 1200, 800, 600, 400},
     r0 = 0.5, kappas = [0.0, 0.05, 0.10, 0.15], 6 threads, under nice -n 10.
  4. Saves compact JSON to h2-only/data/exp_a_trunc_exp.json.
"""

import json
import math
import os
import subprocess
import time
import numpy as np

BIN = "work/numerics-busemann-brownian/neon-open-questions/h2-only/.build/trunc_exp_check"
OUT = "work/numerics-busemann-brownian/neon-open-questions/h2-only/data/exp_a_trunc_exp.json"


def run_cmd(args):
    cmd = ["nice", "-n", "10"] + args
    res = subprocess.run(cmd, capture_output=True, text=True, check=True)
    return res.stdout


def jackknife_mean_se(vals):
    arr = np.asarray(vals, dtype=np.float64)
    n = len(arr)
    m = float(np.mean(arr))
    if n <= 1:
        return m, 0.0
    loo = (np.sum(arr) - arr) / (n - 1)
    se = float(math.sqrt(((n - 1) / n) * float(np.sum((loo - np.mean(loo)) ** 2))))
    return m, se


def calibrate_mu(law, mu_init, seed_base):
    """Two-step quadratic fixed-point calibration on L=4096 rings (4 threads)."""
    if law == "exp":
        return 2.0
    mu = mu_init
    for it, (tb, tr) in enumerate([(30000, 30000), (60000, 60000), (100000, 100000)]):
        out = run_cmd([BIN, "ring", law, "4096", f"{mu:.8f}", str(tb), str(tr), "40", "4", str(seed_base + 100 * it), "16"])
        d = json.loads(out)
        mean_j = float(np.mean([r["mean_J"] for r in d["replicas"]]))
        mu_next = 0.5 * (mu + mean_j)
        print(f"  [calib {law} it={it}] mu={mu:.7f} -> mean_J={mean_j:.7f} -> mu_next={mu_next:.7f}", flush=True)
        diff = abs(mean_j - mu)
        mu = mu_next
        if diff < 3e-4:
            break
    return mu


def analyze_ring(raw):
    reps = raw["replicas"]
    nrep = len(reps)
    mu = raw["mu"]
    mean_js = [r["mean_J"] for r in reps]
    mj_mean, mj_se = jackknife_mean_se(mean_js)
    # Symmetrized diagonal shape estimator mu_hat = 0.5*(mu + mean_J)
    mu_hat = 0.5 * (mu + mj_mean)
    mu_hat_se = 0.5 * mj_se
    tilt_err = mj_mean - mu

    # Low-q diffusivity plateau: average over modes m = 1..8
    s_plateaus = [float(np.mean(r["S_low"][:8])) for r in reps]
    sig2_mean, sig2_se = jackknife_mean_se(s_plateaus)
    s_flat = [float(np.mean(r["S_low"][:8])) for r in reps if r["rough"] == 0]
    s_rough = [float(np.mean(r["S_low"][:8])) for r in reps if r["rough"] == 1]
    mf, sf = jackknife_mean_se(s_flat)
    mr, sr = jackknife_mean_se(s_rough)
    z_fr = (mf - mr) / math.sqrt(sf * sf + sr * sr) if (sf * sf + sr * sr) > 0 else 0.0

    # Block-sum kurtosis across n in {1, 4, 16, 64, 256}
    kurt_ns = raw["kurt_ns"]
    kurt_summary = {}
    for ki, bn in enumerate(kurt_ns):
        # Leave-one-replica-out jackknife on ratio E[S_n^4] / (E[S_n^2])^2
        m2s = np.array([r["m2"][ki] for r in reps], dtype=np.float64)
        m4s = np.array([r["m4"][ki] for r in reps], dtype=np.float64)
        full_k = float(np.mean(m4s) / (np.mean(m2s) ** 2))
        loo_k = []
        for idx in range(nrep):
            mask = np.arange(nrep) != idx
            loo_k.append(float(np.mean(m4s[mask]) / (np.mean(m2s[mask]) ** 2)))
        loo_k = np.array(loo_k)
        se_k = float(math.sqrt(((nrep - 1) / nrep) * float(np.sum((loo_k - np.mean(loo_k)) ** 2))))
        var_over_n_reps = m2s / bn
        vn_mean, vn_se = jackknife_mean_se(var_over_n_reps)
        kurt_summary[str(bn)] = {
            "kurt": round(full_k, 5),
            "kurt_se": round(se_k, 5),
            "var_over_n": round(vn_mean, 6),
            "var_over_n_se": round(vn_se, 6),
        }

    # Autocovariance R(0..64) mean and SE, plus NA sign check
    max_lag = len(reps[0]["R"]) - 1
    R_mat = np.array([r["R"] for r in reps], dtype=np.float64)
    R_mean = np.mean(R_mat, axis=0)
    R_se = np.array([jackknife_mean_se(R_mat[:, k])[1] for k in range(max_lag + 1)], dtype=np.float64)
    r0 = float(R_mean[0])
    c1_over_c0 = float(R_mean[1] / r0)
    c1_se = float(R_se[1] / r0)
    # Check max positive z-score among lags k = 1..64
    z_lags = [float(R_mean[k] / R_se[k]) if R_se[k] > 0 else 0.0 for k in range(1, max_lag + 1)]
    max_pos_z = float(max(z_lags))
    max_pos_lag = int(np.argmax(z_lags)) + 1
    n_pos_gt2 = int(sum(1 for z in z_lags if z > 2.0))

    # Reversibility skewness E[X_0^2 X_1 - X_0 X_1^2] / R(0)^{3/2}
    rev_vals = [r["rev_num"] / (r["R"][0] ** 1.5) for r in reps]
    rev_mean, rev_se = jackknife_mean_se(rev_vals)

    nunstable = sum(r["nunstable"] for r in reps)

    return {
        "law": raw["law"],
        "L": raw["L"],
        "mu_input": round(mu, 8),
        "mean_J": round(mj_mean, 8),
        "mean_J_se": round(mj_se, 8),
        "tilt_err": round(tilt_err, 8),
        "mu_hat": round(mu_hat, 8),
        "mu_hat_se": round(mu_hat_se, 8),
        "nunstable": int(nunstable),
        "R0": round(r0, 6),
        "C1_over_C0": round(c1_over_c0, 6),
        "C1_over_C0_se": round(c1_se, 6),
        "sigma_B2_hat": round(sig2_mean, 6),
        "sigma_B2_se": round(sig2_se, 6),
        "z_flat_rough": round(z_fr, 3),
        "rev_skew": round(rev_mean, 6),
        "rev_skew_se": round(rev_se, 6),
        "na_max_pos_z_lag1_64": round(max_pos_z, 3),
        "na_max_pos_lag": max_pos_lag,
        "na_count_z_gt2_lag1_64": n_pos_gt2,
        "R_lags_0_16": [round(float(x), 7) for x in R_mean[:17]],
        "R_se_0_16": [round(float(x), 7) for x in R_se[:17]],
        "kurtosis_by_n": kurt_summary,
    }


def main():
    t0 = time.time()
    laws_all = [
        ("exp", 2.0),
        ("trunc4", 1.885),
        ("trunc6", 1.985),
        ("trunc8", 1.998),
        ("trunc10", 1.9997),
        ("unif", 0.958585),
        ("bern0.5", 0.90364),
    ]

    ring_results = {}
    mu_calibrated = {}

    print("=== Step 1 & 2: Ring calibration & production runs (L=4096, 4 reps, Tburn=200k, Trun=200k) ===", flush=True)
    for idx, (law, mu0) in enumerate(laws_all):
        ts = time.time()
        mu_use = calibrate_mu(law, mu0, 202612060 + 1000 * idx)
        print(f"[ring prod] {law} at mu={mu_use:.7f} ...", flush=True)
        out = run_cmd([BIN, "ring", law, "4096", f"{mu_use:.8f}", "200000", "200000", "40", "4", str(202612900 + 1000 * idx), "64"])
        raw = json.loads(out)
        summary = analyze_ring(raw)
        ring_results[law] = summary
        mu_calibrated[law] = (summary["mu_hat"], summary["mu_hat_se"])
        print(f"  done in {time.time()-ts:.1f}s | mu_hat={summary['mu_hat']:.7f}+-{summary['mu_hat_se']:.7f} | "
              f"sigB2={summary['sigma_B2_hat']:.4f}+-{summary['sigma_B2_se']:.4f} | z_FR={summary['z_flat_rough']:+.2f} | "
              f"Kurt(256)={summary['kurtosis_by_n']['256']['kurt']:.3f}+-{summary['kurtosis_by_n']['256']['kurt_se']:.3f} | "
              f"C1/C0={summary['C1_over_C0']:+.5f} | rev={summary['rev_skew']:+.5f}", flush=True)

    print("\n=== Step 3: Tilted point-to-line H2 check for exp and truncK (K=4,6,8,10) ===", flush=True)
    p2l_laws = ["exp", "trunc4", "trunc6", "trunc8", "trunc10"]
    ms_ns = [(128, 1600), (256, 1200), (512, 800), (1024, 600), (2048, 400)]
    kappas = ["0.0", "0.05", "0.10", "0.15"]
    p2l_results = {}

    for lidx, law in enumerate(p2l_laws):
        mu_hat, mu_se = mu_calibrated[law]
        if law == "exp":
            mu_hat, mu_se = 2.0, 0.0
        p2l_results[law] = {"mu_used": mu_hat, "mu_se": mu_se, "by_m": {}}
        for m, nsamp in ms_ns:
            ts = time.time()
            out = run_cmd([BIN, "tilted_p2l", law, str(m), f"{mu_hat:.8f}", "0.5",
                           str(nsamp), "6", str(202613000 + 10000 * lidx + m)] + kappas)
            entry = {"nsamp": nsamp, "kappas": {}}
            m13 = m ** (1.0 / 3.0)
            m23 = m ** (2.0 / 3.0)
            mu_prop_se = 2.0 * m23 * mu_se  # worst-case propagation on |k-m|<=0.5m: (k+m)/m^{1/3} <= 2.5 m^{2/3}; use 2.5
            mu_prop_se_25 = 2.5 * m23 * mu_se
            for line in out.strip().splitlines():
                parts = line.split(",")
                if parts[0] == "p2p_m":
                    entry["p2p_scaled"] = round(float(parts[7]), 5)
                    entry["p2p_se_mc"] = round(float(parts[8]), 5)
                    entry["p2p_se_tot"] = round(math.hypot(float(parts[8]), 2.0 * m23 * mu_se), 5)
                    entry["mean_trunc_hits"] = round(float(parts[9]), 3)
                elif parts[0] == "p2l":
                    kap_s = f"{float(parts[5]):.2f}"
                    sc = float(parts[9])
                    se_mc = float(parts[10])
                    se_tot = math.hypot(se_mc, mu_prop_se_25)
                    entry["kappas"][kap_s] = {
                        "scaled_mean": round(sc, 5),
                        "se_mc": round(se_mc, 5),
                        "se_tot": round(se_tot, 5),
                        "abs_u_mean": round(float(parts[11]), 4),
                        "abs_u_se": round(float(parts[12]), 4),
                    }
            p2l_results[law]["by_m"][str(m)] = entry
            k010 = entry["kappas"]["0.10"]
            print(f"  [p2l] {law:7s} m={m:4d} ({time.time()-ts:4.1f}s) | hits={entry['mean_trunc_hits']:8.1f} | "
                  f"M(0.10)/m^{{1/3}}={k010['scaled_mean']:+.4f}+-{k010['se_tot']:.4f} | "
                  f"p2p/m^{{1/3}}={entry['p2p_scaled']:+.4f}", flush=True)

    # Shape gap comparison table
    shape_gaps = {}
    for K, law in [(4, "trunc4"), (6, "trunc6"), (8, "trunc8"), (10, "trunc10")]:
        mh, mse = mu_calibrated[law]
        gap = 2.0 - mh
        shape_gaps[law] = {
            "K": K,
            "mu_hat": round(mh, 8),
            "mu_se": round(mse, 8),
            "gap_2_minus_mu": round(gap, 8),
            "bound_4_exp_neg_K2": round(4.0 * math.exp(-K / 2.0), 8),
            "bound_7_exp_neg_K2": round(7.0 * math.exp(-K / 2.0), 8),
            "exp_neg_K": round(math.exp(-K), 8),
            "ratio_gap_to_exp_neg_K": round(gap / math.exp(-K), 4),
        }

    payload = {
        "runtime_sec": round(time.time() - t0, 2),
        "shape_gaps": shape_gaps,
        "ring": ring_results,
        "tilted_p2l": p2l_results,
    }
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w") as f:
        json.dump(payload, f, indent=2)
    print(f"\nAll Experiment A runs completed in {time.time()-t0:.1f}s. Saved to {OUT}", flush=True)


if __name__ == "__main__":
    main()
