"""Job list for planar_p2p with the laws ptail<a>: Exp(1) bulk below u = ln 50 and tail 0.02 (s/u)^(-a) above.

Usage: python3 ptail_jobs.py BIN OUTDIR {a|b} > jobs.txt
Only the tail exponent a changes across the family; ptail5 is the law plog0 of p2p_jobs.py (same sampler).
All members use the caps of plog0 (m, s its mean and standard deviation):
  m + s n^0.25,  m + s n^0.30,  m + 0.5 s n^(1/3),  m + 2 s n^(1/3).
Seeds: 88_000_000 + 1_000_003 j + 10_007 n + c, with j the index of the law in PTAIL and c the chunk.
Run a: a = 4.5, 5.5, 6 at n = 256 to 8192 with 32768, 32768, 16384, 8192, 4096, 4096 samples.
Run b: a = 4.75, 5.25 at the same sizes and samples, then 2048 samples at n = 16384 for a = 4.5, 5.5
(8 chunks of 256); jobs are written longest first.
"""
import sys

from p2p_jobs import plog_moments

BIN, OUT, RUN = sys.argv[1], sys.argv[2], sys.argv[3]
PTAIL = ["ptail4.5", "ptail5.5", "ptail6", "ptail4.75", "ptail5.25"]
LADDER = [(256, 32768, 1), (512, 32768, 1), (1024, 16384, 1), (2048, 8192, 1), (4096, 4096, 2), (8192, 4096, 4)]
m, s = plog_moments(0.0)
jobs = []
if RUN == "a":
    plan = [(law, n, ns // nch, 0, nch) for law in PTAIL[:3] for n, ns, nch in LADDER]
else:
    plan = ([(law, 16384, 256, 0, 8) for law in ("ptail4.5", "ptail5.5")]
            + [(law, n, ns // nch, 0, nch) for law in PTAIL[3:] for n, ns, nch in LADDER])
for law, n, per, c0, c1 in plan:
    caps = [m + s * n ** 0.25, m + s * n ** 0.30, m + 0.5 * s * n ** (1 / 3), m + 2 * s * n ** (1 / 3)]
    for c in range(c0, c1):
        seed = 88_000_000 + 1_000_003 * PTAIL.index(law) + 10_007 * n + c
        cost = per * n * n
        jobs.append((cost, f"{BIN} {law} {n} {per} {seed} {OUT}/{law}_n{n}_c{c} "
                     + " ".join(f"{x:.10g}" for x in caps)))
if RUN == "b":
    jobs.sort(key=lambda j: -j[0])
for _, line in jobs:
    print(line)
