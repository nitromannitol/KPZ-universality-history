"""Write the production job list (one shell command per line) used for the runs in this folder.

Usage: python3 make_jobs.py RING_BIN PLANAR_BIN DATADIR > jobs.txt
Diagonal slopes mu from tune_mu.py (ring L = 1024); exp uses the exact value mu = 2.
"""
import sys

ring, planar, D = sys.argv[1:4]
MODELS = [("exp", 0, 2.0), ("gauss", 0, 0.8693578146889955), ("pexp", 1, 2.308363165320275),
          ("unif", 0, 0.7488186356844302)]
jobs = []
for m, eps, mu in MODELS:            # L = 4096: 4 replicas, Tburn 1e6, Trun 4e6
    for r in range(4):
        jobs.append(f"{ring} {m} {eps} 4096 {mu!r} 1000000 4000000 10 4 flat 0 {4096000 + 10 * len(m) + r} {D}/{m}_L4096_r{r}")
for m, eps, mu in MODELS:            # L = 1024: 8 replicas (exp 4), Tburn 2e5, Trun 1e7
    for r in range(4 if m == "exp" else 8):
        jobs.append(f"{ring} {m} {eps} 1024 {mu!r} 200000 10000000 10 4 flat 0 {1024000 + 10 * len(m) + r} {D}/{m}_L1024_r{r}")
for m in ("exp", "gauss"):          # planar point-to-line cross-check
    for r in range(2):
        jobs.append(f"{planar} {m} 0 8192 4096 250 {77 + r + 10 * len(m)} {D}/planar_{m}_T8192_r{r}.bin")
print("\n".join(jobs))
