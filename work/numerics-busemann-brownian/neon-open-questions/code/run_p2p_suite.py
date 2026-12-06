"""Run point-to-point suites (shape, square, twoleg) on <= 8 cores."""
import concurrent.futures
import json
import os
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(ROOT, "code", "p2p_ext")
DATA = os.path.join(ROOT, "data", "p2p")
os.makedirs(DATA, exist_ok=True)


def run_one(args):
    cmd, tag = args
    t0 = time.time()
    r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    dt = time.time() - t0
    if r.returncode != 0:
        raise RuntimeError(f"Failed {tag}: {r.stderr}")
    return tag, dt


def build_shape_jobs():
    os.makedirs(os.path.join(DATA, "shape"), exist_ok=True)
    jobs = []
    # (tag, model, par1, par2, N_list)
    specs = [
        ("exp",          "exp",    0.0,        0.0,  [(2048, 512, 4), (4096, 256, 4)]),
        ("bern0.8_e0",   "bern",   0.8,        0.0,  [(2048, 512, 4), (4096, 256, 4)]),
        ("bern0.8_e0.02","bern",   0.8,        0.02, [(2048, 512, 4)]),
        ("bern0.8_e0.05","bern",   0.8,        0.05, [(2048, 512, 4), (4096, 256, 4)]),
        ("bern0.8_e0.10","bern",   0.8,        0.10, [(2048, 512, 4), (4096, 256, 4)]),
        ("bern0.8_e0.20","bern",   0.8,        0.20, [(2048, 512, 4), (4096, 256, 4)]),
        ("bern0.8_e0.40","bern",   0.8,        0.40, [(2048, 512, 4), (4096, 256, 4)]),
        ("bernpc_e0",    "bern",   0.70548522, 0.0,  [(2048, 512, 4)]),
        ("bernpc_e0.05", "bern",   0.70548522, 0.05, [(2048, 512, 4)]),
        ("bernpc_e0.20", "bern",   0.70548522, 0.20, [(2048, 512, 4)]),
        ("secb6_e0",     "secb",   6.0,        0.0,  [(2048, 512, 4)]),
        ("secb6_e0.05",  "secb",   6.0,        0.05, [(2048, 512, 4)]),
        ("secb6_e0.20",  "secb",   6.0,        0.20, [(2048, 512, 4)]),
        ("powtop10",     "powtop", 10.0,       0.0,  [(2048, 512, 4)]),
        ("powtop20",     "powtop", 20.0,       0.0,  [(2048, 512, 4)]),
    ]
    for midx, (tag, mn, p1, p2, nlist) in enumerate(specs):
        for N, ntot, nch in nlist:
            per = ntot // nch
            for c in range(nch):
                pre = os.path.join(DATA, "shape", f"{tag}_N{N}_c{c}")
                if os.path.exists(pre + ".json"):
                    continue
                seed = 3000000 + midx * 10000 + N + c * 7
                cmd = [BIN, "shape", mn, f"{p1:.12g}", f"{p2:.12g}", str(N), str(per), str(seed), pre]
                jobs.append((cmd, f"shape/{tag}_N{N}_c{c}"))
    return jobs


def build_square_jobs():
    os.makedirs(os.path.join(DATA, "square"), exist_ok=True)
    jobs = []
    # (tag, model, par1, par2, sizes_dict)
    full_sizes = [(256, 4096, 4), (512, 2048, 4), (1024, 2048, 4), (2048, 1024, 8), (4096, 512, 8)]
    med_sizes  = [(256, 4096, 4), (512, 2048, 4), (1024, 1024, 4), (2048, 512, 8)]
    specs = [
        ("exp",           "exp",        0.0,  0.0,  full_sizes),
        ("bern0.8_e0",    "bern",       0.8,  0.0,  full_sizes),
        ("bern0.8_e0.15", "bern",       0.8,  0.15, full_sizes),
        ("bern0.8_e0.30", "bern",       0.8,  0.30, full_sizes),
        ("bern0.8_e0.50", "bern",       0.8,  0.50, full_sizes),
        ("powtop10",      "powtop",     10.0, 0.0,  med_sizes),
        ("powtop20",      "powtop",     20.0, 0.0,  med_sizes),
        ("bimod_rare",    "bimod_rare", 0.0,  0.0,  med_sizes),
        ("pois1",         "pois",       1.0,  0.0,  med_sizes),
    ]
    for midx, (tag, mn, p1, p2, slist) in enumerate(specs):
        for n, ntot, nch in slist:
            per = ntot // nch
            for c in range(nch):
                pre = os.path.join(DATA, "square", f"{tag}_n{n}_c{c}")
                if os.path.exists(pre + ".json"):
                    continue
                seed = 5000000 + midx * 10000 + n + c * 13
                cmd = [BIN, "square", mn, f"{p1:.12g}", f"{p2:.12g}", str(n), str(per), str(seed), pre]
                jobs.append((cmd, f"square/{tag}_n{n}_c{c}"))
    return jobs


def build_twoleg_jobs():
    os.makedirs(os.path.join(DATA, "twoleg"), exist_ok=True)
    # Read calibrated diagonal time constant g(1,1) from calibrated_gdiag.json
    cal_path = os.path.join(ROOT, "data", "rings", "calibrated_gdiag.json")
    if not os.path.exists(cal_path):
        raise RuntimeError(f"Missing {cal_path}; run L4096 ring calibration first.")
    gmap = json.load(open(cal_path))
    jobs = []
    sizes = [(256, 2048, 4), (512, 2048, 4), (1024, 1024, 4), (2048, 512, 8), (4096, 512, 8)]
    specs = [
        ("exp",     "exp",    0.0, 0.0, 4.0),
        ("ptail5",  "ptail",  5.0, 0.0, gmap["ptail5"]["gdiag"]),
        ("pareto5", "pareto", 5.0, 0.0, gmap["pareto5"]["gdiag"]),
    ]
    for midx, (tag, mn, p1, p2, gdiag) in enumerate(specs):
        for n, ntot, nch in sizes:
            per = ntot // nch
            for c in range(nch):
                pre = os.path.join(DATA, "twoleg", f"{tag}_n{n}_c{c}")
                if os.path.exists(pre + ".json"):
                    continue
                seed = 7000000 + midx * 10000 + n + c * 19
                cmd = [
                    BIN, "twoleg", mn, f"{p1:.12g}", f"{p2:.12g}",
                    str(n), str(per), str(seed), f"{gdiag:.10f}", pre,
                ]
                jobs.append((cmd, f"twoleg/{tag}_n{n}_c{c}"))
    return jobs


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "all"
    jobs = []
    if mode in ("all", "shape"):
        jobs += build_shape_jobs()
    if mode in ("all", "square"):
        jobs += build_square_jobs()
    if mode in ("all", "twoleg"):
        jobs += build_twoleg_jobs()
    if not jobs:
        print("All requested p2p jobs already completed.", flush=True)
        return
    print(f"=== Running {len(jobs)} p2p jobs ({mode}) on max_workers=8 ===", flush=True)
    t0 = time.time()
    done = 0
    with concurrent.futures.ProcessPoolExecutor(max_workers=8) as ex:
        for tag, dt in ex.map(run_one, jobs):
            done += 1
            if done % 16 == 0 or done == len(jobs):
                print(f"  [{done:3d}/{len(jobs)}] {tag:30s} ({dt:.1f}s, elapsed {time.time() - t0:.1f}s)", flush=True)
    print(f"p2p batch ({mode}) finished in {time.time() - t0:.1f}s.", flush=True)


if __name__ == "__main__":
    main()
