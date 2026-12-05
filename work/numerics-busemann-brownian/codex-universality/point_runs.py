"""Time, validate and run the two-triangle point-to-point sampler."""
import argparse
from collections import Counter
import itertools
import math
from pathlib import Path
import struct
import subprocess
import time

ROOT = Path(__file__).resolve().parent
LAWS = [("bern0.5", 0), ("bern0.8", 0), ("bern0.70548522", 0), ("geom", 0),
        ("unif", 0), ("bern0.8", .15)]
SIZES = [(128, 8192), (512, 3072), (1024, 1536)]

def simulate(law, n, samples, jitter, seed, path):
    start = time.monotonic()
    subprocess.run([str(x) for x in (ROOT / ".build/point", law, n, samples, jitter,
                                     seed, ROOT / path)], check=True, timeout=20500)
    print(f"{path} samples={samples} seconds={time.monotonic()-start:.2f}", flush=True)

def pilot():
    for dep, (law, jitter) in enumerate(LAWS):
        simulate(law, 128, 64, jitter, 900051 + dep, f"data/pilot/point_{dep}.bin")
    # Exact enumeration of all 3 by 3 Bernoulli environments and all six paths.
    n = 3
    expected = Counter()
    for bits in itertools.product((0, 1), repeat=n*n):
        paths = []
        for east in itertools.combinations(range(4), 2):
            x = y = 0
            score = bits[0]
            for t in range(4):
                if t in east: x += 1
                else: y += 1
                if t == 1: mid = x - y
                score += bits[3*y+x]
            paths.append((score, mid))
        best = max(z for z, mid in paths)
        mids = [mid for z, mid in paths if z == best]
        expected[best, min(mids), max(mids)] += 1
    samples = 131072
    name = "data/pilot/point_exact.bin"
    simulate("bern0.5", n, samples, 0, 900062, name)
    observed = Counter(struct.iter_unpack("=3d", (ROOT / name).read_bytes()))
    assert not (set(observed) - set(expected))
    max_z = 0.
    for key, frequency in expected.items():
        p = frequency / (2 ** 9)
        max_z = max(max_z, abs(observed[key] - samples*p)/math.sqrt(samples*p*(1-p)))
    print(f"Exact 3 by 3 distribution: {len(expected)} cells, maximum discrepancy {max_z:.2f} SE")
    assert max_z < 5.5

def production():
    for i, (law, jitter) in enumerate(LAWS):
        tag = law if not jitter else "mixture"
        for n, count in SIZES:
            simulate(law, n, count, jitter, 905001 + i * 2000 + n, f"data/point/{tag}_n{n}.bin")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("pilot", "main"))
    if parser.parse_args().stage == "pilot": pilot()
    else: production()
