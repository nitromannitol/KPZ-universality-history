"""Run the shell commands in a job file (one per line) with at most P running at once.
Usage: python3 run_jobs.py JOBFILE P LOGFILE"""
import subprocess
import sys
import time

jobs = [l.strip() for l in open(sys.argv[1]) if l.strip()]
P = int(sys.argv[2])
log = open(sys.argv[3], "a")
running = {}
t0 = time.time()
i = 0
while i < len(jobs) or running:
    for p in [p for p in running if p.poll() is not None]:
        log.write(f"[{time.time() - t0:7.0f}s] exit {p.returncode}: {running.pop(p)}\n")
        log.flush()
    while i < len(jobs) and len(running) < P:
        running[subprocess.Popen(jobs[i], shell=True)] = jobs[i]
        i += 1
    time.sleep(2)
log.write(f"ALLDONE after {time.time() - t0:.0f}s\n")
