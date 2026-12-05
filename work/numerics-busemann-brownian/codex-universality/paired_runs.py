"""Compare two initial rows under identical future disorder."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import struct

from ring_runs import ROOT, run


def trajectory(job):
    pair, initial = job
    slope = json.loads((ROOT / "data/refined_slopes.json").read_text())["ptail5"]
    run(f"paired/ptail5_L32768_pair{pair}_{initial}", "ptail5", slope, 32768,
        786432, 1572864, 980100 + pair, initial, 10., row_seed=980000 + pair)


def pilot():
    for rep in range(2):
        run(f"pilot/paired_{rep}", "ptail5", 2.01248, 2048, 2048, 8192,
            990100 + rep, "flat", row_seed=990000)
    for suffix, tolerance in (("snap", 1.e-8), ("R", 1.e-7)):
        files = [ROOT / f"data/pilot/paired_{rep}_{suffix}.bin" for rep in range(2)]
        values = [struct.iter_unpack("=d", f.read_bytes()) for f in files]
        largest = max(abs(a - b) for (a,), (b,) in zip(*values))
        print(f"{suffix}: maximum absolute paired discrepancy {largest:.6g}", flush=True)
        if largest > tolerance:
            raise ValueError(f"paired pilot failed for {suffix}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("pilot", "main"))
    stage = parser.parse_args().stage
    if stage == "pilot":
        pilot()
    else:
        (ROOT / "data/paired").mkdir(exist_ok=True)
        jobs = [(pair, initial) for pair in range(3) for initial in ("flat", "iid")]
        with ThreadPoolExecutor(max_workers=6) as pool:
            list(pool.map(trajectory, jobs))
