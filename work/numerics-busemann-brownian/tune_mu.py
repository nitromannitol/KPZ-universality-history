"""Find the diagonal slope mu_diag, i.e. the mean horizontal increment mu at which the mean vertical
increment nu(mu) equals mu (for weights whose law is symmetric under (x,y) -> (y,x) this is the
diagonal direction). Secant iteration on short ring runs.

Usage: python3 tune_mu.py BIN OUTDIR model eps mu0 mu1
"""
import json
import subprocess
import sys

import numpy as np

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from ringlib import load_group, stat_J

binp, outdir, model, eps, mu0, mu1 = sys.argv[1:7]
eps, mu0, mu1 = float(eps), float(mu0), float(mu1)
L, Tb, Tr = 1024, 50000, 400000


def nu(mu, seed):
    pre = f"{outdir}/tune_{model}_{eps:g}_{mu:.6f}"
    subprocess.run([binp, model, str(eps), str(L), repr(mu), str(Tb), str(Tr), "8", "4", "flat", "0",
                    str(seed), pre], check=True)
    g = load_group(pre)
    (mJ, vJ, cIJ), se = stat_J(g)
    return mJ, se[0]


hist = []
a, b = mu0, mu1
fa = nu(a, 11)[0] - a
fb = nu(b, 12)[0] - b
hist += [(a, fa), (b, fb)]
for it in range(6):
    c = b - fb * (b - a) / (fb - fa)
    m, se = nu(c, 13 + it)
    fc = m - c
    hist.append((c, fc))
    print(f"mu={c:.6f}  nu-mu={fc:+.5f} (se {se:.5f})", flush=True)
    a, fa, b, fb = b, fb, c, fc
    if abs(fc) < 2 * se + 1e-4:
        break
json.dump(dict(model=model, eps=eps, mu_diag=c, history=hist), open(f"{outdir}/mu_diag_{model}_{eps:g}.json", "w"))
print("mu_diag", model, eps, c)
