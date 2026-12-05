"""Loading, pooling and jackknife error bars for busemann_ring output.

Notation (see busemann_ring.c): on the ring Z_L, x_j = I_j - mu, S_n = sum of n consecutive x_j,
R(k) = (1/L) sum_j x_j x_{j+k} (circular), V(n) = E S_n^2, Q(n) = V(n) L / (n (L - n)).
"""
import glob
import json
import os
from fractions import Fraction

import numpy as np


def load_run(prefix):
    meta = json.load(open(prefix + "_meta.json"))
    L, NB = meta["L"], meta["NB"]
    lags = np.array(meta["lags"])
    K = L // 2 + 1
    R = np.fromfile(prefix + "_R.bin").reshape(NB, K)
    mom = np.fromfile(prefix + "_mom.bin").reshape(NB, len(lags), 9)
    J = np.fromfile(prefix + "_J.bin").reshape(NB, 4)
    tr = np.fromfile(prefix + "_trace.bin").reshape(-1, 6)
    snap = np.fromfile(prefix + "_snap.bin").reshape(4, L)
    return dict(meta=meta, L=L, lags=lags, R=R, mom=mom, J=J, trace=tr, snap=snap, prefix=prefix)


def load_group(pattern):
    runs = [load_run(f[: -len("_meta.json")]) for f in sorted(glob.glob(pattern + "_meta.json"))]
    if not runs:
        raise FileNotFoundError(pattern)
    L = runs[0]["L"]
    assert all(r["L"] == L for r in runs)
    # block-level sums: R sums (= block mean * count), counts, moment sums, J sums
    Rs = np.concatenate([r["R"] for r in runs])          # sums over snapshots of R(k)
    cnt = np.concatenate([r["J"][:, 0] for r in runs])  # snapshots per block
    mom = np.concatenate([r["mom"] for r in runs])
    Js = np.concatenate([r["J"] for r in runs])
    rep = np.concatenate([np.full(r["R"].shape[0], i) for i, r in enumerate(runs)])
    return dict(runs=runs, L=L, mu=runs[0]["meta"]["mu"], lags=runs[0]["lags"], Rs=Rs, cnt=cnt,
                mom=mom, Js=Js, rep=rep, model=runs[0]["meta"]["model"], eps=runs[0]["meta"]["eps"])


def jackknife(blocks, f):
    """blocks: array whose first axis indexes blocks of additive sums; f maps a summed array to a statistic.
    Returns (estimate on all blocks, jackknife standard error)."""
    tot = blocks.sum(axis=0)
    full = f(tot)
    B = blocks.shape[0]
    loo = np.array([f(tot - blocks[b]) for b in range(B)])
    se = np.sqrt((B - 1) / B * ((loo - loo.mean(axis=0)) ** 2).sum(axis=0))
    return full, se


def V_from_R(R, L):
    """V(n) for n = 1..L/2 from the circular autocovariance R(0..L/2)."""
    n = np.arange(1, L // 2 + 1)
    c1 = np.concatenate([[0.0], np.cumsum(R[1:])])                 # c1[m] = sum_{k=1}^m R(k)
    c2 = np.concatenate([[0.0], np.cumsum(np.arange(1, len(R)) * R[1:])])
    return n * R[0] + 2 * (n * c1[n - 1] - c2[n - 1])


def stat_R(g):
    """Pooled R(k), k = 0..L/2, with jackknife errors over blocks."""
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)
    return jackknife(blocks, lambda s: s[:-1] / s[-1])


def stat_Q(g):
    L = g["L"]
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)
    n = np.arange(1, L // 2 + 1)
    return jackknife(blocks, lambda s: V_from_R(s[:-1] / s[-1], L) * L / (n * (L - n)))


def stat_moments(g):
    """For each lag n in g['lags']: variance, skewness, excess kurtosis of S_n, correlation of adjacent
    windows, and correlation of squared sums U = S_n^2 of adjacent windows and of windows at distance 2n."""
    def f(s):
        c, a2, a3, a4, dd, uu1, uu2, u1, u2 = [s[:, i] for i in range(9)]
        m2, m3, m4 = a2 / c, a3 / c, a4 / c
        varU = u2 / c - (u1 / c) ** 2
        return np.stack([m2, m3 / m2 ** 1.5, m4 / m2 ** 2 - 3, (dd / c) / m2,
                         (uu1 / c - (u1 / c) ** 2) / varU, (uu2 / c - (u1 / c) ** 2) / varU], axis=1)
    return jackknife(g["mom"], f)


def stat_J(g):
    """Mean and variance of vertical increments J, and Cov(I_j, J_j)."""
    def f(s):
        c, sj, sj2, sij = s
        mJ = sj / c
        return np.array([mJ, sj2 / c - mJ ** 2, sij / c - g["mu"] * mJ])
    return jackknife(g["Js"], f)


# ---------------- exact Dirichlet predictions for exponential LPP on the ring ----------------
# For Exp(1) weights the ring stationary law of (I_j) is i.i.d. exponential conditioned on the sum,
# i.e. (I_j)/(L mu) ~ Dirichlet(1,...,1); then S_n/(L mu) + n/L ~ Beta(n, L - n).

def _rising(a, k):
    p = 1
    for i in range(k):
        p *= a + i
    return p


def dirichlet_window_moments(n, L, mu=2.0):
    """Exact variance, skewness, excess kurtosis, adjacent correlation and squared-sum correlations
    (adjacent, distance 2n) of centred window sums under the Dirichlet law. Uses exact rationals."""
    # D1, D2 are the masses of two disjoint windows of size n (adjacent or not: same law by exchangeability)
    def E(i, j):  # E[D1^i D2^j]
        return Fraction(_rising(n, i) * _rising(n, j), _rising(L, i + j))
    p = Fraction(n, L)
    from scipy.special import comb as _c

    def comb(a, b):
        return int(_c(a, b, exact=True))

    def Ec(i, j):  # E[(D1-p)^i (D2-p)^j]
        tot = Fraction(0)
        for a in range(i + 1):
            for b in range(j + 1):
                tot += comb(i, a) * comb(j, b) * E(a, b) * (-p) ** (i - a) * (-p) ** (j - b)
        return tot
    m2, m3, m4 = Ec(2, 0), Ec(3, 0), Ec(4, 0)
    cov = Ec(1, 1)
    covU = Ec(2, 2) - m2 * m2
    varU = m4 - m2 * m2
    scale = (L * mu) ** 2
    return dict(var=float(m2) * scale, skew=float(m3) / float(m2) ** 1.5, exkurt=float(m4 / m2 ** 2) - 3,
                rho=float(cov / m2), rhoU=float(covU / varU))


def spectrum_from_R(R, L):
    """S(m) = sum_{k in Z_L} R(k) cos(2 pi k m / L), m = 0..L/2, from R(0..L/2) (circular, even)."""
    Rf = np.concatenate([R, R[1:L // 2][::-1]])
    return np.fft.rfft(Rf).real


def stat_S(g, per_decade=12):
    """Spectral density of the increments at q = 2 pi m / L, m >= 1, averaged in logarithmic bins of q.
    The ring's fixed-sum constraint only affects m = 0, so no correction is needed.
    Returns (q_center, S, se) with jackknife errors over blocks."""
    L = g["L"]
    m = np.arange(1, L // 2 + 1)
    q = 2 * np.pi * m / L
    edges = np.exp(np.arange(np.log(q[0]) - 1e-9, np.log(np.pi) + 1 / per_decade, np.log(10) / per_decade))
    idx = np.digitize(q, edges)
    bins = [np.where(idx == b)[0] for b in np.unique(idx)]
    qc = np.array([np.exp(np.log(q[b]).mean()) for b in bins])
    blocks = np.concatenate([g["Rs"], g["cnt"][:, None]], axis=1)

    def f(s):
        S = spectrum_from_R(s[:-1] / s[-1], L)[1:]
        return np.array([S[b].mean() for b in bins])

    est, se = jackknife(blocks, f)
    return qc, est, se
