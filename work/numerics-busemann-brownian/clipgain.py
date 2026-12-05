"""Clipping gain G_n(kappa) = E[T - T_clip] / n^(1/3) for the paired clipped copies (numerical).

Usage: python3 clipgain.py DATADIR [DATADIR ...]
Caps (from p2p_jobs.py): c_k = m + s n^0.25, m + s n^0.30, m + 0.5 s n^(1/3), m + 2 s n^(1/3)
(the ptail family uses the caps of plog0 for every member). For caps proportional to n^(1/3)
(k = 2, 3), KPZ scaling needs G_n -> 0: weights above the fluctuation scale must stop contributing.
Heuristic rate: G_n ~ n^((5 - alpha)/3) for a tail s^(-alpha). Errors: standard error of the paired mean.
"""
import glob
import json
import re
import sys

import numpy as np


def _read(f):
    js = json.load(open(f))
    nd, NP, K = js["nd"], js["NP"], js["K"]
    raw = np.fromfile(f[:-5] + ".bin", dtype=np.uint8)
    rs = nd * 8 + NP * 4
    k = raw.size // rs
    rec = np.frombuffer(raw[: k * rs].reshape(k, rs)[:, : nd * 8].tobytes(), dtype=np.float64).reshape(k, nd)
    return rec[:, [0]] - rec[:, 1:1 + K]


def load_diffs(dirs):
    """{law: {n: array (samples x K) of T - T_clip}} pooled over chunks and directories."""
    res = {}
    for D in dirs:
        for f in glob.glob(f"{D}/*_n*_c*.json"):
            law, n = re.match(r"(.+)_n(\d+)_c\d+\.json", f.split("/")[-1]).groups()
            res.setdefault(law, {}).setdefault(int(n), []).append(_read(f))
    return {law: {n: np.concatenate(v) for n, v in by_n.items()} for law, by_n in res.items()}


def gains(dirs, k=3):
    """{law: (n array, G_n array, standard errors)} for cap index k."""
    out = {}
    for law, by_n in load_diffs(dirs).items():
        ns = np.array(sorted(by_n))
        d = [by_n[n][:, k] / n ** (1 / 3) for n in ns]
        out[law] = (ns, np.array([x.mean() for x in d]), np.array([x.std() / np.sqrt(len(x)) for x in d]))
    return out


if __name__ == "__main__":
    res = load_diffs(sys.argv[1:])
    print("G_n(kappa) = E[T - T_clip]/n^(1/3); columns: cap m + 0.5 s n^(1/3) and cap m + 2 s n^(1/3); "
          "slope = local d log G / d log n")
    for law in sorted(res):
        print(f"\n{law}")
        prev = None
        for n in sorted(res[law]):
            d = res[law][n] / n ** (1 / 3)
            g, se = d.mean(0), d.std(0) / np.sqrt(len(d))
            sl = ["" for _ in range(4)]
            if prev is not None:
                sl = [f"{np.log(g[j] / prev[1][j]) / np.log(n / prev[0]):+.2f}" if g[j] > 0 and prev[1][j] > 0
                      else "" for j in range(4)]
            print(f"  n={n:5d} N={len(d):6d}  G(0.5)={g[2]:.4g}({se[2]:.2g}) slope {sl[2]:>6}   "
                  f"G(2)={g[3]:.4g}({se[3]:.2g}) slope {sl[3]:>6}")
            prev = (n, g)
