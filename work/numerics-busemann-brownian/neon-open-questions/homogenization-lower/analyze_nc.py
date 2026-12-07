"""Numerical test N1 of log.md: adjacent-block covariance a(n) = Cov(S_n, S_{2n} - S_n).

Usage: python3 analyze_nc.py [law] [L ...]      e.g.  python3 analyze_nc.py unif 16384 65536

Reads the existing ring output of busemann_ring.c in ../../data/<law>_L<L>_r*_{R,mom}.bin (read only).
Two estimators, both with the ring-to-plane conversion C(k) = R(k) + sigma^2/L used in
../../busemann_light_tails.md (exact for Exp(1), assumed otherwise):
  E1: a(n) = sum_{m=1}^{2n-1} min(m, 2n-m) C(m), with C from the pooled R(k);
  E2: a(n) = (sum_blocks sum d_j d_{j+n}) / (sum_blocks cnt) + n^2 sigma^2 / L, from _mom.bin.
sigma^2 is estimated as in analyze.py: sum_{|k|<=K} R(k) / (1 - (2K+1)/L) with K = L/16.
Errors: standard error over the NB * (number of replicas) blocks (blocks treated as independent).
Writes nc_<law>_L<L>.json next to this script.
"""
import glob
import json
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.normpath(os.path.join(HERE, "..", "..", "data"))


def load(law, L):
    runs = []
    for meta_path in sorted(glob.glob(os.path.join(DATA, f"{law}_L{L}_r*_meta.json"))):
        pre = meta_path[: -len("_meta.json")]
        meta = json.load(open(meta_path))
        NB, lags = meta["NB"], np.array(meta["lags"])
        K = L // 2 + 1
        R = np.fromfile(pre + "_R.bin").reshape(NB, K)
        cnt = np.fromfile(pre + "_J.bin").reshape(NB, 4)[:, 0]  # snapshots per block (ringlib.load_group)
        R = R / cnt[:, None]                                       # block means of R(k)
        mom = np.fromfile(pre + "_mom.bin").reshape(NB, len(lags), 9)
        runs.append(dict(meta=meta, R=R, mom=mom, lags=lags))
    if not runs:
        raise SystemExit(f"no runs for {law} L={L} in {DATA}")
    return runs


def sigma2_of(Rblk, L):
    K = L // 16
    s = Rblk[:, 0] + 2 * Rblk[:, 1 : K + 1].sum(axis=1)
    return s / (1 - (2 * K + 1) / L)


def main():
    law = sys.argv[1] if len(sys.argv) > 1 else "unif"
    Ls = [int(x) for x in sys.argv[2:]] or [16384, 65536]
    for L in Ls:
        runs = load(law, L)
        Rblk = np.concatenate([r["R"] for r in runs])  # block means of R(k), one row per block
        nblk = Rblk.shape[0]
        s2_blk = sigma2_of(Rblk, L)
        s2 = s2_blk.mean()
        C0 = Rblk[:, 0].mean()
        # E1 per block, so that the error includes the covariance between lags
        ns = [n for n in (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024) if 2 * n <= L // 4]
        E1 = {}
        for n in ns:
            m = np.arange(1, 2 * n)
            w = np.minimum(m, 2 * n - m).astype(float)
            vals = (Rblk[:, 1 : 2 * n] * w).sum(axis=1) + n * n * s2_blk / L
            E1[n] = (vals.mean(), vals.std(ddof=1) / np.sqrt(nblk))
        # variance v(n) from R: v(n) = n C(0) + 2 sum_{k<n} (n-k) C(k)
        V = {}
        for n in ns:
            k = np.arange(1, n)
            vals = n * (Rblk[:, 0] + s2_blk / L) + 2 * ((n - k) * (Rblk[:, 1:n] + s2_blk[:, None] / L)).sum(axis=1)
            V[n] = (vals.mean(), vals.std(ddof=1) / np.sqrt(nblk))
        # E2 from mom, at the stored lags that are powers of two
        lags = runs[0]["lags"]
        mom = np.concatenate([r["mom"] for r in runs])  # [blocks][nlag][9]
        E2 = {}
        for q, n in enumerate(lags):
            n = int(n)
            if n not in ns:
                continue
            per = mom[:, q, 4] / mom[:, q, 0] + n * n * s2_blk / L
            E2[n] = (per.mean(), per.std(ddof=1) / np.sqrt(nblk))
        out = dict(law=law, L=L, blocks=nblk, C0=C0, sigma2=[s2, s2_blk.std(ddof=1) / np.sqrt(nblk)],
                   E1={str(n): E1[n] for n in ns}, E2={str(n): E2[n] for n in E2},
                   v={str(n): V[n] for n in ns})
        json.dump(out, open(os.path.join(HERE, f"nc_{law}_L{L}.json"), "w"), indent=1)
        print(f"\n{law} L={L}: blocks={nblk}, C(0)={C0:.5f}, sigma^2={s2:.5f} +- {out['sigma2'][1]:.5f},"
              f" sigma^2/C(0)={s2 / C0:.4f}")
        print("   n    a(n) E1            a(n) E2            decrease per octave (E1)   a(n)/v(n)")
        prev = None
        for n in ns:
            a, ae = E1[n]
            e2 = E2.get(n)
            e2s = f"{e2[0]:+.5f} ({e2[1]:.5f})" if e2 else "        -         "
            dec = f"{prev - a:+.5f}" if prev is not None else "    -   "
            print(f"{n:5d}  {a:+.5f} ({ae:.5f})  {e2s}   {dec:>10}               {a / V[n][0]:+.5f}")
            prev = a


if __name__ == "__main__":
    main()
