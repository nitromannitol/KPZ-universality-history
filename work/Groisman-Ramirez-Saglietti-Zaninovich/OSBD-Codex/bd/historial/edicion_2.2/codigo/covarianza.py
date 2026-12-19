"""Experimento finito independiente en un anillo. No aproxima con error
riguroso ni la red infinita ni el equilibrio. Los errores típicos se estiman
entre réplicas completas sin suponer independencia entre sitios."""
import numpy as np

L = 256
rep = 1536
times = (1, 5, 25, 125, 625)
seed = 21893514
rng = np.random.default_rng(seed)
h = np.zeros((rep, L), dtype=np.int32)
rows = np.arange(rep)


def run_clocks(t):
    remaining = rng.poisson(L*t, rep)
    for start in range(0, remaining.max(), 512):
        locs = rng.integers(0, L, (512, rep), dtype=np.int32)
        for k, i in enumerate(locs, start):
            if k >= remaining.max():
                return
            h[rows, i] = np.where(
                k < remaining, np.maximum(
                    h[rows, i]+1,
                    np.maximum(h[rows, i-1], h[rows, (i+1) % L])),
                h[rows, i])


def report(x):
    return f"{x.mean():8.5f} ({x.std(ddof=1)/np.sqrt(rep):.5f})"


def summarize(t):
    print(f"t={t}   E[bloque] por réplica, error estándar entre paréntesis")
    g = np.maximum(h, np.roll(h, 1, axis=1)-1)
    eta = np.roll(h, 1, axis=1)-h
    m = np.roll(g, 1, axis=1)-g
    print(" k    cov gradientes h     cov gradientes g      var(h_k-h_0)/k")
    for k in (1, 2, 3, 4, 6, 8, 12, 16, 32, 64, 128):
        a, b = [(u*np.roll(u, k, axis=1)).mean(axis=1) for u in (eta, m)]
        v = ((h-np.roll(h, k, axis=1))**2).mean(axis=1)/k
        print(f"{k:3d}   {report(a)}  {report(b)}  {report(v)}", flush=True)


if __name__ == "__main__":
    print("Anillo plano de tasa uno", L, "réplicas", rep, "semilla", seed, "numpy", np.__version__)
    t0 = 0
    for time in times:
        run_clocks(time-t0)
        summarize(time)
        t0 = time

