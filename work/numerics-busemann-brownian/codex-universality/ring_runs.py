"""Run the recorded Mac ring experiments. Use pilot, tune, main or deep."""
import argparse
import concurrent.futures
import json
import os
from pathlib import Path
import struct
import subprocess
import time

ROOT = Path(__file__).resolve().parent
for name in ("VECLIB_MAXIMUM_THREADS", "OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"

# The first three horizontal means are pilot starting values.
SLOPES = {"ptail5": 2.0, "ptail6": 1.98, "pareto5.5": 1.51,
          "pareto6": 1.4576078491210938, "weib0.5": 6.898453216552735, "exp": 2.0}
ROUGH = {"ptail5": 5., "ptail6": 4., "pareto5.5": .55,
         "pareto6": .45, "weib0.5": 120., "exp": 4.}

def run(prefix, law, slope, length, burn, rows, seed, initial="flat", variance=0., stride=32,
        binary="ring", row_seed=None):
    prefix = ROOT / "data" / prefix
    args = [ROOT / ".build" / binary, law, 0, length, slope, burn, rows, 8, stride,
            initial, variance, seed, prefix]
    if row_seed is not None:
        args.append(row_seed)
    start = time.monotonic()
    subprocess.run([str(x) for x in args], check=True, timeout=20500, cwd=ROOT)
    elapsed = time.monotonic() - start
    info = json.loads(Path(str(prefix) + "_meta.json").read_text())
    raw = Path(str(prefix) + "_J.bin").read_bytes()
    terms = list(struct.iter_unpack("=4d", raw))
    nu = sum(x[1] for x in terms) / sum(x[0] for x in terms)
    print(f"{prefix.name}  L={length} rows={burn}+{rows} seconds={elapsed:.2f} "
          f"mu={slope:.8f} meanJ={nu:.8f} rejected={info['unstable_rows']}", flush=True)
    return nu

def pilot(item):
    idx, (law, slope) = item
    run("pilot/time_" + law, law, slope, 2048, 2048, 8192, 520001 + idx)

def tune(item):
    idx, (law, slope) = item
    # Near the symmetry point the slope of nu(mu)-mu is approximately -2.
    # Pilot errors and the final residual are reported independently.
    for stage, (length, rows) in enumerate(((1024, 32768), (2048, 65536), (4096, 131072))):
        nu = run(f"pilot/tune_{law}_{stage}", law, slope, length, rows // 2, rows,
                 521001 + 10 * idx + stage)
        slope += (nu - slope) / 2.
    return law, slope

def production(job):
    law, idx, slope, length, burn, rows, rep = job
    name = f"rings/{law}_L{length}_r{rep}"
    initial = "flat" if rep % 2 == 0 else "iid"
    run(name, law, slope, length, burn, rows, 53000000 + length * 100 + idx * 10 + rep,
        initial, ROUGH[law] * 2, 32)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("pilot", "tune", "main", "deep"))
    args = parser.parse_args()
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
        if args.stage == "pilot":
            list(pool.map(pilot, enumerate(SLOPES.items())))
        elif args.stage == "tune":
            slopes = dict(SLOPES)
            slopes.update(pool.map(tune, enumerate(list(SLOPES.items())[:3])))
            (ROOT / "data/slopes.json").write_text(json.dumps(slopes, indent=2) + "\n")
        else:
            slopes = json.loads((ROOT / "data/slopes.json").read_text())
            deep = args.stage == "deep"
            laws = ["ptail5", "ptail6", "pareto5.5"] if deep else list(SLOPES)
            length, burn, rows = (16384, 393216, 786432) if deep else (8192, 131072, 393216)
            jobs = [(law, list(SLOPES).index(law), slopes[law], length, burn, rows, rep)
                    for rep in range(6) for law in laws]
            list(pool.map(production, jobs))

if __name__ == "__main__":
    main()
