"""Run the LPP and FPP simulators in parallel chunks; writes OUTDIR/<tag>.npy per job.
Usage: python3 run_sims.py BINDIR OUTDIR
Each job is split into 24 chunks of N // 24 samples (so 10^5 requested -> 99,984 kept),
chunk k of job (n, c) seeded deterministically: LPP 10^6 n + k, FPP 10^7 c + 10^6 n + k."""
import sys, os, subprocess, numpy as np, math
from concurrent.futures import ThreadPoolExecutor
bindir, outdir = sys.argv[1], sys.argv[2]
CH = 24
jobs = []  # (tag, cost, list_of_cmds)
for n, N in [(25, 100000), (50, 100000), (100, 100000), (200, 100000),
             (400, 100000), (800, 100000), (1600, 100000), (3200, 40000)]:
    jobs.append((f"lpp_n{n}", n * n * N, n, N, lambda n, N, k, f: [f"{bindir}/lpp_exp", str(n), str(N // CH), str(10**6 * n + k), f]))
for n, N, c in [(32, 100000, 3), (64, 100000, 3), (128, 100000, 3), (128, 100000, 6),
                (256, 100000, 3), (512, 50000, 3), (1024, 20000, 3)]:
    h = math.ceil(c * n ** (2 / 3))
    jobs.append((f"fpp_n{n}_c{c}", 3 * (n + 2 * h) * 2 * h * N, n, N,
                 (lambda h: lambda n, N, k, f: [f"{bindir}/fpp_exp", str(n), str(h), str(N // CH), str(10**7 * c + 10**6 * n + k), f])(h)))
tasks = []
for tag, cost, n, N, mk in jobs:
    for k in range(CH):
        tasks.append((cost, tag, k, mk(n, N, k, f"{outdir}/{tag}_{k}.bin")))
tasks.sort(key=lambda t: -t[0])
def run(t):
    subprocess.run(t[3], check=True); return t[1]
with ThreadPoolExecutor(max_workers=os.cpu_count()) as ex:
    list(ex.map(run, tasks))
for tag, *_ in jobs:
    parts = [np.fromfile(f"{outdir}/{tag}_{k}.bin") for k in range(CH)]
    np.save(f"{outdir}/{tag}.npy", np.concatenate(parts))
    for k in range(CH): os.remove(f"{outdir}/{tag}_{k}.bin")
    print(tag, sum(len(p) for p in parts), flush=True)
