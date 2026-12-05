"""Launch independent replicas of busemann_ring in parallel.

Usage: python3 run_ring.py BIN OUTDIR TAG model eps mu L Tburn Trun NB severy nrep seed0 [init v0] [maxpar]
Output prefixes: OUTDIR/TAG_r<i>. Seeds seed0 + i.
"""
import subprocess
import sys
import time

binp, outdir, tag, model, eps, mu, L, Tb, Tr, NB, sev, nrep, seed0 = sys.argv[1:14]
init = sys.argv[14] if len(sys.argv) > 14 else "flat"
v0 = sys.argv[15] if len(sys.argv) > 15 else "0"
maxpar = int(sys.argv[16]) if len(sys.argv) > 16 else 8
procs = []
t0 = time.time()
for i in range(int(nrep)):
    while sum(p.poll() is None for p in procs) >= maxpar:
        time.sleep(2)
    pre = f"{outdir}/{tag}_r{i}"
    procs.append(subprocess.Popen([binp, model, eps, L, mu, Tb, Tr, NB, sev, init, v0, str(int(seed0) + i), pre]))
codes = [p.wait() for p in procs]
print(f"{tag}: done in {time.time() - t0:.0f}s, exit codes {codes}", flush=True)
