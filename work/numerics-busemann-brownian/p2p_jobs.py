"""Job list for planar_p2p (point-to-point LPP with clipped copies), KPZ threshold study.

Usage: python3 p2p_jobs.py BIN OUTDIR [round2] > jobs.txt
Round 2 (third argument "round2"): laws exp, pareto4.5, pareto5.25, pareto6, lognorm1, plog0 at
n = 32768 (1024 samples, 16 chunks), n = 16384 (4096 samples, 16 chunks), and 3072 more samples at n = 8192
(chunks c4..c9), longest jobs first. Law indices (hence seeds) are those of round 1.
Laws: controls exp, unif, gauss; Pareto alpha = 3, 4.5, 5.25, 6, 10; lognormal sigma = 1, 1.25;
borderline plog<gamma> (Exp(1) bulk, tail 0.02 (s/u)^-5 (1+ln(s/u))^-gamma above u = ln 50), gamma = -1, 0, 1, 2.
Caps (clipped copies), with m, s the mean and standard deviation of the weight law:
  m + s n^0.25,  m + s n^0.30,  m + 0.5 s n^(1/3),  m + 2 s n^(1/3).
Sizes and samples: n = 256, 512, 1024, 2048, 4096, 8192 with 32768, 32768, 16384, 8192, 4096, 1024 samples,
split into chunks with distinct seeds. Jobs are ordered by size so that every law advances together.
"""
import math
import sys

import numpy as np
from scipy.integrate import quad

def plog_moments(g):
    u = math.log(50.0)
    e1 = 1 - 0.02 * (1 + u)                      # E[w; w < u] for Exp(1)
    e2 = 2 - 0.02 * (u * u + 2 * u + 2)          # E[w^2; w < u]
    tail = lambda s: 0.02 * (s / u) ** -5 * (1 + math.log(s / u)) ** -g
    t1 = 0.02 * u + quad(tail, u, math.inf, limit=200)[0]
    t2 = 0.02 * u * u + 2 * quad(lambda s: s * tail(s), u, math.inf, limit=200)[0]
    m = e1 + t1
    return m, math.sqrt(e2 + t2 - m * m)


def moments(model):
    if model == "exp":
        return 1.0, 1.0
    if model == "unif":
        return 0.5, math.sqrt(1 / 12)
    if model == "gauss":
        return 0.0, 1.0
    if model.startswith("pareto"):
        a = float(model[6:])
        return a / (a - 1), math.sqrt(a / ((a - 1) ** 2 * (a - 2)))
    if model.startswith("lognorm"):
        s2 = float(model[7:]) ** 2
        return math.exp(s2 / 2), math.sqrt((math.exp(s2) - 1) * math.exp(s2))
    if model.startswith("plog"):
        return plog_moments(float(model[4:]))
    raise ValueError(model)


LAWS = ["exp", "unif", "gauss", "pareto3", "pareto4.5", "pareto5.25", "pareto6", "pareto10",
        "lognorm1", "lognorm1.25", "plog-1", "plog0", "plog1", "plog2"]
SIZES = [(256, 32768, 1), (512, 32768, 1), (1024, 16384, 1), (2048, 8192, 2), (4096, 4096, 4), (8192, 1024, 4)]
# (n, samples per chunk, first chunk, last chunk + 1)
if __name__ == "__main__":
    BIN, OUT = sys.argv[1], sys.argv[2]
    PLAN = [(n, ns // nch, 0, nch) for n, ns, nch in SIZES]
    SEL = LAWS
    if len(sys.argv) > 3 and sys.argv[3] == "round2":
        PLAN = [(32768, 64, 0, 16), (16384, 256, 0, 16), (8192, 512, 4, 10)]
        SEL = ["lognorm1", "pareto5.25", "pareto6", "plog0", "pareto4.5", "exp"]
    for n, per, c0, c1 in PLAN:
        for law in SEL:
            li = LAWS.index(law)
            m, s = moments(law)
            caps = [m + s * n ** 0.25, m + s * n ** 0.30, m + 0.5 * s * n ** (1 / 3), m + 2 * s * n ** (1 / 3)]
            for c in range(c0, c1):
                seed = 1_000_003 * (li + 1) + 10_007 * n + c
                print(f"{BIN} {law} {n} {per} {seed} {OUT}/{law}_n{n}_c{c} " + " ".join(f"{x:.10g}" for x in caps))
