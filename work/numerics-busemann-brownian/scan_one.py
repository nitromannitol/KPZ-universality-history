"""One point of the weight-law scan: find the diagonal slope by bisection, then run the ring.

Usage: python3 scan_one.py BIN OUTDIR model eps lo hi seed [niter]
  lo < mu_diag < hi must bracket the root of f(mu) = nu(mu) - mu, which is decreasing in mu
  (nu = mean vertical increment). The bracket endpoints are never simulated, only midpoints,
  so lo may sit near the mean weight, where rows with sum(w) >= L mu would need redrawing.
Writes OUTDIR/<model>_e<eps>_* ring output (L = 1024) and OUTDIR/<model>_e<eps>_tune.json.
"""
import json
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ringlib import load_group, stat_J

binp, out, model, eps, lo, hi, seed = sys.argv[1:8]
lo, hi, seed = float(lo), float(hi), int(seed)
niter = int(sys.argv[8]) if len(sys.argv) > 8 else 11
hi0 = hi
tag = f"{out}/{model}_e{eps}"
hist = []
for it in range(niter):
    mu = 0.5 * (lo + hi)
    pre = f"{tag}_tune{it}"
    subprocess.run([binp, model, eps, "1024", repr(mu), "40000", "200000", "8", "4", "flat", "0", str(seed + it), pre],
                   check=True)
    g = load_group(pre)
    (mJ, _, _), se = stat_J(g)
    unstable = g["runs"][0]["meta"]["unstable_rows"]
    hist.append(dict(mu=mu, nu=mJ, se=se[0], unstable=unstable))
    for suf in ("R.bin", "mom.bin", "J.bin", "trace.bin", "snap.bin", "meta.json"):
        os.remove(f"{pre}_{suf}")
    if mJ > mu:
        lo = mu
    else:
        hi = mu
mu = 0.5 * (lo + hi)
json.dump(dict(model=model, eps=float(eps), mu_diag=mu, bracket_hi=hi0, history=hist), open(f"{tag}_tune.json", "w"), indent=1)
subprocess.run([binp, model, eps, "1024", repr(mu), "200000", "5000000", "10", "4", "flat", "0", str(seed + 100),
                f"{tag}_r0"], check=True)
print(f"{model} eps={eps}: mu_diag={mu:.5f}", flush=True)
