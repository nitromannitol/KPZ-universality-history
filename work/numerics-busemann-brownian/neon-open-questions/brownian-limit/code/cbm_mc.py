#!/usr/bin/env python3
"""
Compute C_BM = E[sup_{x in R} (W(x) - x^2)] where W is two-sided standard Brownian motion,
using fine-grid Monte Carlo with Richardson extrapolation in sqrt(dx) (Asmussen-Glynn-Pitman
discretization correction O(sqrt(dx))) and compare against our proved upper bound 2*(1 + sqrt(2/pi)).
"""
import json
import math
import numpy as np

def estimate_cbm(dx, xmax=6.0, n_paths=200000, batch=10000, seed=20261206):
    rng = np.random.default_rng(seed)
    n_steps = int(round(xmax / dx))
    x = np.arange(1, n_steps + 1, dtype=np.float64) * dx
    quad = x * x
    s_dx = math.sqrt(dx)
    vals = []
    done = 0
    while done < n_paths:
        b = min(batch, n_paths - done)
        # Right side
        w_r = np.cumsum(rng.standard_normal((b, n_steps)) * s_dx, axis=1)
        m_r = np.maximum(0.0, np.max(w_r - quad[None, :], axis=1))
        # Left side (independent)
        w_l = np.cumsum(rng.standard_normal((b, n_steps)) * s_dx, axis=1)
        m_l = np.maximum(0.0, np.max(w_l - quad[None, :], axis=1))
        vals.append(np.maximum(m_r, m_l))
        done += b
    arr = np.concatenate(vals)
    mean = float(np.mean(arr))
    se = float(np.std(arr, ddof=1) / math.sqrt(len(arr)))
    return mean, se

def main():
    grids = [1.0 / 256.0, 1.0 / 1024.0, 1.0 / 4096.0]
    n_paths = [200000, 160000, 80000]
    res = []
    for i, (dx, npa) in enumerate(zip(grids, n_paths)):
        m, se = estimate_cbm(dx, xmax=6.0, n_paths=npa, batch=5000, seed=20261206 + 100 * i)
        res.append({"dx": dx, "sqrt_dx": math.sqrt(dx), "n_paths": npa, "mean": m, "se": se})
        print(f"dx={dx:.6f} (sqrt_dx={math.sqrt(dx):.6f}) n={npa}: C_BM_grid = {m:.6f} +/- {se:.6f}")
    # Weighted linear fit in sqrt(dx) -> intercept at dx = 0
    xs = np.array([r["sqrt_dx"] for r in res])
    ys = np.array([r["mean"] for r in res])
    ses = np.array([r["se"] for r in res])
    w = 1.0 / (ses * ses)
    X = np.vstack([np.ones_like(xs), xs]).T
    cov = np.linalg.inv((X.T * w) @ X)
    beta = cov @ ((X.T * w) @ ys)
    cbm_extrap = float(beta[0])
    cbm_se = float(math.sqrt(cov[0, 0]))
    proved_ub = 2.0 * (1.0 + math.sqrt(2.0 / math.pi))
    print(f"Extrapolated C_BM (dx -> 0): {cbm_extrap:.6f} +/- {cbm_se:.6f}  (slope in sqrt(dx): {beta[1]:.4f})")
    print(f"Proved upper bound 2*(1 + sqrt(2/pi)): {proved_ub:.6f}")
    out = {
        "grids": res,
        "C_BM_extrap": cbm_extrap,
        "C_BM_se": cbm_se,
        "slope_sqrt_dx": float(beta[1]),
        "proved_upper_bound": proved_ub,
    }
    with open("brownian-limit/data/cbm_mc.json", "w") as f:
        json.dump(out, f, indent=2)

if __name__ == "__main__":
    main()
