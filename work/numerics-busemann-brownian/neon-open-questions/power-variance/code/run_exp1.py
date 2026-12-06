#!/usr/bin/env python3
"""Run Experiment 1 on Unif[0,1] directed LPP using .build/unif_checks."""
import json
import math
import os
import subprocess
import time
import numpy as np

os.makedirs("data", exist_ok=True)
BIN = "./.build/unif_checks"
ENV = dict(os.environ, OMP_NUM_THREADS="8")


def run_cmd(args):
    t0 = time.time()
    out = subprocess.check_output(["nice", "-n", "10", BIN] + [str(a) for a in args], env=ENV, text=True)
    dt = time.time() - t0
    data = json.loads(out.strip())
    data["elapsed_s"] = round(dt, 3)
    return data


def main():
    results = {}

    print("1. RNG verification (10^7 draws)...")
    results["rng_test"] = run_cmd(["rng_test", 10000000, 20261206])
    print("  ", results["rng_test"])

    print("2. Experiment 1A: Shape profile f(t) at N=2048 (400 samples)...")
    shape_2048 = run_cmd(["shape", 2048, 400, 1001])
    results["exp_1a_shape_2048"] = shape_2048
    pts = {round(p["t"], 4): p for p in shape_2048["points"]}
    for t in [0.01, 0.02, 0.04, 0.08, 0.16, 0.25, 0.35, 0.50]:
        p = pts[t]
        ratio = (p["mean"] - 0.5) / math.sqrt(t)
        print(f"  t={t:4.2f}: f_hat={p['mean']:.6f} +/- {p['se']:.6f}, (f-0.5)/sqrt(t)={ratio:.4f}")
    # Symmetric diagonal curvatures at h=0.10, 0.15, 0.25
    curvs = {}
    for h in [0.10, 0.15, 0.25]:
        fl = pts[round(0.5 - h, 4)]
        fr = pts[round(0.5 + h, 4)]
        fc = pts[0.5]
        c_val = -(fl["mean"] + fr["mean"] - 2.0 * fc["mean"]) / (h * h)
        c_se = math.sqrt(fl["se"] ** 2 + fr["se"] ** 2 + 4.0 * fc["se"] ** 2) / (h * h)
        curvs[str(h)] = {"curv": c_val, "se": c_se}
        print(f"  -Delta_{h}^2 f(0.5) = {c_val:.4f} +/- {c_se:.4f}")
    results["exp_1a_diag_curv"] = curvs

    # Calibrate off-diagonal slope (mu1, mu2) at t* = 1/3 (rho* = 1/2) using f(t) near t=1/3 at N=4096 (200 samples)
    # Wait: let's measure G' at (k, N-k) around t = 1/3 at N=2048 and N=4096 via tilted calibration or direct shape!
    # Actually we know f(t) = g(t, 1-t); mu1 = f(t) + (1-t)*f'(t), mu2 = f(t) - t*f'(t).
    # Let's compute f(t) at t = 1/3 and t = 1/3 +/- 0.02 at N=2048 from a direct quick check?
    # Even better: use shape points t=0.25, 0.35, 0.40, 0.50 (quadratic fit on [0.25, 0.50]) for initial estimate
    # AND cross-check with the tilted maximizer k_*(m) itself (at exact (mu1, mu2), k_*(m)/m -> rho* = 0.5!).
    ts_fit = np.array([0.25, 0.35, 0.40, 0.50])
    fs_fit = np.array([pts[t]["mean"] for t in ts_fit])
    poly = np.polyfit(ts_fit, fs_fit, 2)
    t_off = 1.0 / 3.0
    # Add small finite-N correction +0.0014 (at N=2048, g(0.5,0.5) - f_2048(0.5) = 0.749037 - pts[0.5]['mean'])
    f_corr = 0.749037 - pts[0.5]["mean"]
    f_t3 = float(np.polyval(poly, t_off)) + f_corr
    fp_t3 = float(np.polyval(np.polyder(poly), t_off))
    mu1_off = f_t3 + (1.0 - t_off) * fp_t3
    mu2_off = f_t3 - t_off * fp_t3
    print(f"  Calibrated t*=1/3 (rho*=0.5): f(1/3)={f_t3:.6f}, f'(1/3)={fp_t3:.6f}, mu1={mu1_off:.6f}, mu2={mu2_off:.6f}")
    results["offdiag_calibration"] = {
        "t_star": t_off, "rho_star": 0.5, "f_corr": f_corr,
        "f_t3": f_t3, "fp_t3": fp_t3, "mu1": mu1_off, "mu2": mu2_off
    }

    print("3. Experiment 1B: Tilted mean deficit & lower tail (PV3, PV4)...")
    tilted_diag = []
    tilted_off = []
    m_list = [(128, 2000), (256, 1600), (512, 1000), (1024, 600)]
    for m, nsamp in m_list:
        d = run_cmd(["tilted", m, 1.0, 0.749037, 0.749037, nsamp, 3000 + m])
        tilted_diag.append(d)
        print(f"  diag m={m:4d}: k*={d['k_star']:4d} (k0={d['k0']:4d}), -Phi/m^(1/3)={d['minus_Phi_over_m13']:.4f}, "
              f"P_low(0.5*sqrtL)={d['lower_tail'][1]['emp_prob']:.5f} vs PV3={d['lower_tail'][1]['pv3_bound']:.4f} ({d['elapsed_s']}s)")
        o = run_cmd(["tilted", m, 0.5, mu1_off, mu2_off, nsamp, 4000 + m])
        tilted_off.append(o)
        print(f"  offd m={m:4d}: k*={o['k_star']:4d} (k0={o['k0']:4d}), -Phi/m^(1/3)={o['minus_Phi_over_m13']:.4f}, "
              f"P_low(0.5*sqrtL)={o['lower_tail'][1]['emp_prob']:.5f} vs PV3={o['lower_tail'][1]['pv3_bound']:.4f} ({o['elapsed_s']}s)")
    results["exp_1b_tilted_diag"] = tilted_diag
    results["exp_1b_tilted_offdiag"] = tilted_off

    print("4. Experiment 1C: Prefix wandering of length N inside K=4N geodesics (higher samples)...")
    prefix_diag = []
    prefix_off = []
    p_list = [(128, 1200), (256, 1000), (512, 600), (1024, 400)]
    for N, nsamp in p_list:
        pd = run_cmd(["prefix", N, 4, 0.5, nsamp, 5000 + N])
        prefix_diag.append(pd)
        print(f"  diag N={N:4d} (K={4*N:4d}): mean_W={pd['mean_W']:.3f} +/- {pd['se_W']:.3f}, q90={pd['q90_W']:.2f} ({pd['elapsed_s']}s)")
        po = run_cmd(["prefix", N, 4, 1.0 / 3.0, nsamp, 6000 + N])
        prefix_off.append(po)
        print(f"  offd N={N:4d} (K={4*N:4d}): mean_W={po['mean_W']:.3f} +/- {po['se_W']:.3f}, q90={po['q90_W']:.2f} ({po['elapsed_s']}s)")

    # Fit wandering exponents
    for name, arr in [("diag", prefix_diag), ("offdiag", prefix_off)]:
        Ns = np.array([r["N"] for r in arr], dtype=float)
        Ws = np.array([r["mean_W"] for r in arr], dtype=float)
        slope, intercept = np.polyfit(np.log(Ns), np.log(Ws), 1)
        results[f"exp_1c_slope_{name}"] = float(slope)
        print(f"  Fitted prefix wandering exponent ({name}): {slope:.4f}")
    results["exp_1c_prefix_diag"] = prefix_diag
    results["exp_1c_prefix_offdiag"] = prefix_off

    print("5. Experiment 1C (K-uniformity): Prefix wandering at N=256 as K/N varies in {2,4,8,12}...")
    kunif_diag = []
    kunif_off = []
    for kmult in [2, 4, 8, 12]:
        kd = run_cmd(["prefix", 256, kmult, 0.5, 400, 7000 + kmult])
        kunif_diag.append(kd)
        ko = run_cmd(["prefix", 256, kmult, 1.0 / 3.0, 400, 8000 + kmult])
        kunif_off.append(ko)
        print(f"  K/N={kmult:2d}: diag mean_W={kd['mean_W']:.3f} +/- {kd['se_W']:.3f}, "
              f"offd mean_W={ko['mean_W']:.3f} +/- {ko['se_W']:.3f} ({kd['elapsed_s']+ko['elapsed_s']:.2f}s)")
    results["exp_1c_kunif_diag"] = kunif_diag
    results["exp_1c_kunif_offdiag"] = kunif_off

    with open("data/exp1_unif.json", "w") as f:
        json.dump(results, f, indent=2)
    print("Saved data/exp1_unif.json")


if __name__ == "__main__":
    main()
