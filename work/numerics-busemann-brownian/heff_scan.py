"""Local Hurst exponent of the Busemann increment spectrum (numerical).

Usage: python3 heff_scan.py DATADIR label=pattern [label=pattern ...]
For each group (replicas pooled, jackknife over blocks), S(q) is averaged in logarithmic q-bins
(4 per octave of n), normalized by Var I_0 = R(0), and
  H_eff = (1 - dlnS/dlnq) / 2  between adjacent bins, reported at n = 1/q (geometric mean);
  D(n)  = [S(q/2) - S(q)] / R(0), the additive gain of the normalized spectrum over one octave.
A Brownian limit needs H_eff -> 1/2 and D -> 0; persistent H_eff > 1/2 means Var(sum of n increments)
grows faster than linearly at the scales probed.
"""
import sys

import numpy as np

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from ringlib import jackknife, load_group, spectrum_from_R  # noqa: E402


def compute(g):
    """Binned normalized spectrum, local H_eff and octave gains, with jackknife errors."""
    L = g["L"]
    m = np.arange(1, L // 2 + 1)
    nq = L / (2 * np.pi * m)
    edges = 2.0 ** np.arange(1, np.log2(L / (2 * np.pi)) + 0.25, 0.25)
    bins = [np.where((nq >= a) & (nq < b))[0] for a, b in zip(edges[:-1], edges[1:])]
    bins = [b for b in bins if len(b) > 0]
    nc = np.array([np.exp(np.log(nq[b]).mean()) for b in bins])
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)

    def f(s):
        R = s[:-1] / s[-1]
        S = spectrum_from_R(R, L)[1:] / R[0]
        Sb = np.array([S[b].mean() for b in bins])
        H = 0.5 * (1 + np.diff(np.log(Sb)) / np.diff(np.log(nc)))          # dlnS/dlnq = -dlnS/dln n
        return np.concatenate([Sb, H, Sb[4:] - Sb[:-4]])

    est, se = jackknife(blocks, f)
    k = len(bins)
    return dict(L=L, nrep=len(g["runs"]), mu=g["mu"], n=nc, S=est[:k], S_se=se[:k],
                nH=np.sqrt(nc[1:] * nc[:-1]), H=est[k:2 * k - 1], H_se=se[k:2 * k - 1],
                nD=nc[4:], D=est[2 * k - 1:], D_se=se[2 * k - 1:])


if __name__ == "__main__":
    D = sys.argv[1]
    for arg in sys.argv[2:]:
        lab, pat = arg.rsplit("=", 1)
        r = compute(load_group(f"{D}/{pat}"))
        k = len(r["n"])
        print(f"\n{lab}  (L={r['L']}, {r['nrep']} replicas, mu={r['mu']:.6g})")
        print(f"  {'n':>8} {'S/Var':>14} {'H_eff (2 bins, n~)':>22} {'D per octave to n':>22}")
        for i in range(1, k, 2):
            hh = r["H"][i - 1:i + 1].mean() if i < k - 1 else r["H"][i - 1]
            hs = np.sqrt((r["H_se"][i - 1:i + 1] ** 2).mean() / 2) if i < k - 1 else r["H_se"][i - 1]
            dd = f"{r['D'][i - 4]:+.4f}({r['D_se'][i - 4]:.4f})" if i >= 4 else ""
            print(f"  {r['n'][i]:8.1f} {r['S'][i]:8.4f}({r['S_se'][i]:.4f}) {hh:14.4f}({hs:.4f}) {dd:>22}")
