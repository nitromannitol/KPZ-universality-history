"""Follow-up L=16384 confirmation for powtop20 vs secb6_e0 (8 jobs on 8 cores)."""
import concurrent.futures
import json
import os
import subprocess
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(ROOT, "code", "busemann_ring_ext")
OUT = os.path.join(ROOT, "data", "rings", "L16384")
os.makedirs(OUT, exist_ok=True)
slopes = json.load(open(os.path.join(ROOT, "data", "rings", "tuned_slopes.json")))


def run_one(args):
    cmd, tag = args
    t0 = time.time()
    r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if r.returncode != 0:
        raise RuntimeError(f"{tag}: {r.stderr}")
    return tag, time.time() - t0


def main():
    jobs = []
    specs = [
        ("powtop20", "powtop20", 0.0, slopes["powtop20"]["mu"], 0.01),
        ("secb6_e0", "secb6",    0.0, 1.0,                      0.01),
    ]
    for idx, (tag, mn, eps, mu, v0) in enumerate(specs):
        for r in range(4):
            init = "flat" if r % 2 == 0 else "rough"
            pre = os.path.join(OUT, f"{tag}_r{r}")
            if os.path.exists(pre + "_meta.json"):
                continue
            seed = 16384000 + idx * 100 + r
            cmd = [
                BIN, mn, f"{eps:.12g}", "16384", f"{mu:.12f}",
                "131072", "393216", "8", "32", init, f"{v0:.8g}", str(seed), pre,
            ]
            jobs.append((cmd, f"L16384/{tag}_r{r}"))
    if not jobs:
        print("L16384 confirmation already completed.")
        return
    print(f"=== Running {len(jobs)} L=16384 confirmation jobs on 8 cores ===", flush=True)
    t0 = time.time()
    with concurrent.futures.ProcessPoolExecutor(max_workers=8) as ex:
        for tag, dt in ex.map(run_one, jobs):
            print(f"  done {tag} ({dt:.1f}s)", flush=True)
    print(f"L=16384 batch finished in {time.time() - t0:.1f}s.", flush=True)


if __name__ == "__main__":
    main()
