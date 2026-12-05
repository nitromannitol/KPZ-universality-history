"""Exponential-LPP control: compare ring statistics with the exact Dirichlet law.

Usage: python3 check_exp.py PATTERN   (e.g. DATA/exp_L1024_s*)
Prints z-scores (simulated - exact)/se for R(k), Q(n), window moments, and the mean vertical increment.
"""
import sys

import numpy as np

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from ringlib import dirichlet_window_moments, load_group, stat_J, stat_moments, stat_Q, stat_R

g = load_group(sys.argv[1])
L, mu = g["L"], g["mu"]
R, Rse = stat_R(g)
Rex = np.full_like(R, -mu ** 2 / (L + 1)); Rex[0] = mu ** 2 * (L - 1) / (L + 1)
z = (R - Rex) / Rse
print(f"L={L}, blocks={len(g['cnt'])}, snapshots={g['cnt'].sum():.0f}")
print(f"R(0) = {R[0]:.5f} +- {Rse[0]:.5f}  exact {Rex[0]:.5f}")
for k in [1, 2, 3, 5, 10, 30, 100, L // 4, L // 2]:
    print(f"R({k}) * (L+1)/mu^2 = {R[k] * (L + 1) / mu**2:+.3f} +- {Rse[k] * (L + 1) / mu**2:.3f}   (exact -1)")
print(f"z-scores of R(k), k=0..L/2: mean {z.mean():+.3f}, sd {z.std():.3f}, max|z| {np.abs(z).max():.2f}")
Q, Qse = stat_Q(g)
Qex = mu ** 2 * L / (L + 1)
for n in [1, 4, 16, 64, 256, L // 4, L // 2]:
    print(f"Q({n}) = {Q[n - 1]:.4f} +- {Qse[n - 1]:.4f}   exact {Qex:.4f}")
M, Mse = stat_moments(g)
print("lag   var(sim/exact)   skew sim/exact          exkurt sim/exact        rho sim/exact          rhoU sim/exact")
for i, n in enumerate(g["lags"]):
    if n not in (1, 2, 4, 8, 16, 31, 61, 119, 233, 455, L // 2):
        continue
    d = dirichlet_window_moments(int(n), L, mu)
    print(f"{n:4d}  {M[i,0]/d['var']:.4f}+-{Mse[i,0]/d['var']:.4f}  "
          f"{M[i,1]:+.4f}+-{Mse[i,1]:.4f}/{d['skew']:+.4f}  {M[i,2]:+.4f}+-{Mse[i,2]:.4f}/{d['exkurt']:+.4f}  "
          f"{M[i,3]:+.4f}+-{Mse[i,3]:.4f}/{d['rho']:+.4f}  {M[i,4]:+.4f}+-{Mse[i,4]:.4f}/{d['rhoU']:+.4f}")
Jm, Jse = stat_J(g)
print(f"mean vertical increment {Jm[0]:.5f} +- {Jse[0]:.5f};  Var J {Jm[1]:.4f} +- {Jse[1]:.4f};  Cov(I_j,J_j) {Jm[2]:+.4f} +- {Jse[2]:.4f}")
