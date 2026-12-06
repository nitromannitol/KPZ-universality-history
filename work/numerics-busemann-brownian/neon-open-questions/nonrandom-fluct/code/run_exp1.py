#!/usr/bin/env python3
"""Drive Experiment 1 (lpp_nonrandom.c) and save summary JSON to data/exp1_lpp.json."""
import json
import math
import os
import subprocess
import time

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(BASE, ".build", "lpp_nonrandom")
OUT = os.path.join(BASE, "data", "exp1_lpp.json")
os.makedirs(os.path.dirname(OUT), exist_ok=True)

# Calibrated g(1,1) = 2 * mu from ../h2-only/REPORT.md Table 1
G11_REF = {
    "unif": {"val": 2.0 * 0.74901, "se": 2.0 * 0.00006},
    "bern": {"val": 2.0 * 0.90948, "se": 2.0 * 0.00012},
}

def run_cmd(args):
    env = os.environ.copy()
    env["OMP_NUM_THREADS"] = "8"
    res = subprocess.run(["nice", "-n", "10", BIN] + [str(a) for a in args],
                         capture_output=True, text=True, check=True, env=env)
    return json.loads(res.stdout.strip())

def fit_loglog(xs, ys):
    lx = [math.log(x) for x in xs]
    ly = [math.log(y) for y in ys]
    mx = sum(lx) / len(lx)
    my = sum(ly) / len(ly)
    num = sum((a - mx) * (b - my) for a, b in zip(lx, ly))
    den = sum((a - mx) ** 2 for a in lx)
    slope = num / den
    intercept = my - slope * mx
    return slope, intercept

def main():
    t0 = time.time()
    out = {"timestamp": time.strftime("%Y-%m-%d %H:%M:%S %Z"), "rng": {}, "exp1A_1C": {}, "exp1B": {}, "exp1B_tight": {}, "fits": {}}

    # RNG checks
    for idx, law in enumerate(["unif", "bern"]):
        out["rng"][law] = run_cmd(["rng_test", law, 10000000, 1001 + idx])
        print("RNG", law, out["rng"][law])

    # Experiment 1A + 1C: exact doubling + calibrated D(n,n) + midpoint hitting
    grid_n = [(64, 4000), (128, 3000), (256, 2000), (512, 1200), (1024, 600)]
    for li, law in enumerate(["unif", "bern"]):
        rows = []
        g11 = G11_REF[law]["val"]
        g11_se = G11_REF[law]["se"]
        for gi, (n, samp) in enumerate(grid_n):
            seed = 10000 + 1000 * li + 100 * gi
            r = run_cmd(["doubling_mid", law, n, samp, seed])
            d_cal = g11 * n - r["mean_Gprime_n"]
            d_cal_se = math.hypot(g11_se * n, r["se_Gprime_n"])
            r["D_cal"] = d_cal
            r["D_cal_se"] = d_cal_se
            r["dbl_over_n13"] = r["mean_dbl"] / (n ** (1.0 / 3.0))
            r["D_cal_over_n13"] = d_cal / (n ** (1.0 / 3.0))
            r["dbl_over_D_cal"] = r["mean_dbl"] / d_cal if d_cal > 0 else None
            rows.append(r)
            print(f"1A/1C {law} n={n}: dbl={r['mean_dbl']:.4f}+/-{r['se_dbl']:.4f} "
                  f"(dbl/n^1/3={r['dbl_over_n13']:.4f}), D_cal/n^1/3={r['D_cal_over_n13']:.4f}, "
                  f"p0={r['p_hit0']:.5f}, pA2={r['p_hitA2']:.4f}, pA4={r['p_hitA4']:.4f}, pA8={r['p_hitA8']:.4f}")
        out["exp1A_1C"][law] = rows
        xs = [r["n"] for r in rows]
        s_dbl, _ = fit_loglog(xs, [r["mean_dbl"] for r in rows])
        s_dcal, _ = fit_loglog(xs, [r["D_cal"] for r in rows])
        # fit p_hit0 on entries with p_hit0 > 0
        nz = [(r["n"], r["p_hit0"]) for r in rows if r["p_hit0"] > 0]
        s_p0 = fit_loglog([a for a, _ in nz], [b for _, b in nz])[0] if len(nz) >= 2 else None
        s_pA2, _ = fit_loglog(xs, [r["p_hitA2"] for r in rows])
        out["fits"][f"{law}_1A_1C"] = {
            "slope_dbl": s_dbl,
            "slope_D_cal": s_dcal,
            "slope_p_hit0": s_p0,
            "slope_p_hitA2": s_pA2,
        }

    # Experiment 1B: 3-layer thin tube check (pre-registered W = ceil(2.0 * K^{3/4}) and secondary tight W = ceil(0.5 * K^{3/4}))
    grid_K = [(64, 3000), (128, 2000), (256, 1200), (512, 800)]
    for li, law in enumerate(["unif", "bern"]):
        rows_main = []
        rows_tight = []
        for gi, (K, samp) in enumerate(grid_K):
            W_main = int(math.ceil(2.0 * (K ** 0.75)))
            W_tight = int(math.ceil(0.5 * (K ** 0.75)))
            r1 = run_cmd(["tube_pair", law, K, W_main, samp, 50000 + 1000 * li + 100 * gi])
            r2 = run_cmd(["tube_pair", law, K, W_tight, samp, 70000 + 1000 * li + 100 * gi])
            rows_main.append(r1)
            rows_tight.append(r2)
            print(f"1B {law} K={K} W={W_main}: esc={r1['p_escape']:.5f}, loss={r1['mean_loss']:.6f}, gain_tube={r1['mean_gain_tube']:.4f}")
            print(f"1B-tight {law} K={K} W={W_tight}: esc={r2['p_escape']:.5f}, loss={r2['mean_loss']:.6f}, gain_tube={r2['mean_gain_tube']:.4f}")
        out["exp1B"][law] = rows_main
        out["exp1B_tight"][law] = rows_tight
        xs = [r["K"] for r in rows_main]
        out["fits"][f"{law}_1B"] = {
            "slope_gain_tube_main": fit_loglog(xs, [r["mean_gain_tube"] for r in rows_main])[0],
            "slope_gain_tube_tight": fit_loglog(xs, [r["mean_gain_tube"] for r in rows_tight])[0],
        }

    out["elapsed_sec"] = time.time() - t0
    with open(OUT, "w") as f:
        json.dump(out, f, indent=2)
    print(f"Saved {OUT} in {out['elapsed_sec']:.2f}s")

if __name__ == "__main__":
    main()
