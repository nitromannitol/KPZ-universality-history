"""Summarize the weight-law scan (ring L = 1024, one replica per law, 10 blocks).

Usage: python3 scan_analyze.py SCANDIR [extra group patterns as label=pattern ...]
For each law: mu_diag, Var(I_0), sigma^2/Var(I_0) with sigma^2 = S(0) from a linear fit of the spectral
density on the 8 lowest modes (S(q) = sigma^2 + b q, the k^-2 tail gives the linear term),
C(1)/C(0), tail amplitude A = mean of k^2 C(k)/C(0) over 16 <= k <= 40.
"""
import glob
import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ringlib import jackknife, load_group, spectrum_from_R

D = sys.argv[1]
groups = []
for f in sorted(glob.glob(f"{D}/*_r0_meta.json")):
    pre = f[: -len("_r0_meta.json")]
    groups.append((os.path.basename(pre), pre + "_r*"))
for extra in sys.argv[2:]:
    lab, pat = extra.rsplit("=", 1)
    groups.append((lab, pat))


def summarize(pat):
    g = load_group(pat)
    L = g["L"]
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)
    m = np.arange(1, 9)
    q = 2 * np.pi * m / L
    k2 = np.arange(16, 41)

    def f(s):
        R = s[:-1] / s[-1]
        S = spectrum_from_R(R, L)
        b, s0 = np.polyfit(q, S[m], 1)
        C = R + s0 / L
        return np.array([R[0], s0 / R[0], C[1] / C[0], np.mean(k2 ** 2 * C[k2] / C[0])])

    e, s = jackknife(blocks, f)
    return g, e, s


rows = []
print(f"{'law':28s} {'mu_diag':>8s} {'Var I0':>10s} {'sigma2/VarI0':>16s} {'C(1)/C(0)':>16s} {'A':>16s}")
for lab, pat in groups:
    try:
        g, e, s = summarize(pat)
    except Exception as ex:  # incomplete run
        print(f"{lab:28s} skipped ({ex})")
        continue
    mu = g["mu"]
    print(f"{lab:28s} {mu:8.4f} {e[0]:10.5f} {e[1]:9.4f}({s[1]:.4f}) {e[2]:+9.4f}({s[2]:.4f}) {e[3]:+9.4f}({s[3]:.4f})")
    rows.append(dict(law=lab, mu=mu, varI=[e[0], s[0]], ratio=[e[1], s[1]], C1=[e[2], s[2]], A=[e[3], s[3]]))
json.dump(rows, open(f"{D}/scan_summary.json", "w"), indent=1)
