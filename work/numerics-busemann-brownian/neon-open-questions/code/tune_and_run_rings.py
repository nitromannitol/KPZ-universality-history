"""Tune diagonal slopes mu (E[J(mu)] = mu) and run production ring ensembles on <= 8 cores."""
import concurrent.futures
import json
import math
import os
import subprocess
import sys
import time
import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.path.join(ROOT, "code", "busemann_ring_ext")
OUT = os.path.join(ROOT, "data", "rings")
TUNE_DIR = os.path.join(OUT, "tune")
os.makedirs(TUNE_DIR, exist_ok=True)

P_CRIT = 0.70548522

# (tag, model_arg, eps, exact_mu_or_None, init_mu_guess, Ew_exact, v0_rough, run_L8192)
MODELS = [
    # Control
    ("exp",              "exp",          0.0,  2.0,  2.0,    1.0,                                      0.50, True),
    # Test 1A: supercritical top atom spread over [1, 1+eps]
    ("bern0.8_e0",       "bern0.8",      0.0,  1.0,  1.0,    0.8,                                      0.02, True),
    ("bern0.8_e0.02",    "bern0.8",      0.02, None, 1.012,  0.81,                                     0.01, True),
    ("bern0.8_e0.05",    "bern0.8",      0.05, None, 1.032,  0.825,                                    0.01, True),
    ("bern0.8_e0.10",    "bern0.8",      0.10, None, 1.064,  0.85,                                     0.02, True),
    ("bern0.8_e0.20",    "bern0.8",      0.20, None, 1.130,  0.90,                                     0.04, True),
    ("bern0.8_e0.40",    "bern0.8",      0.40, None, 1.265,  1.00,                                     0.08, True),
    # Test 1B-i: critical Bernoulli spread over [1, 1+eps]
    ("bernpc_e0",        "bern0.70548522", 0.0,  1.0,  1.0,  P_CRIT,                                   0.02, True),
    ("bernpc_e0.02",     "bern0.70548522", 0.02, None, 1.011, P_CRIT + 0.01,                           0.01, True),
    ("bernpc_e0.05",     "bern0.70548522", 0.05, None, 1.028, P_CRIT + 0.025,                          0.01, True),
    ("bernpc_e0.10",     "bern0.70548522", 0.10, None, 1.058, P_CRIT + 0.05,                           0.02, True),
    ("bernpc_e0.20",     "bern0.70548522", 0.20, None, 1.120, P_CRIT + 0.10,                           0.04, True),
    # Test 1B-ii: second-class critical zero-diffusivity construction secb6 spread over [1-eps, 1]
    ("secb6_e0",         "secb6",        0.0,  1.0,  1.0,    1.0 - (1.0 - P_CRIT) / 7.0,               0.01, True),
    ("secb6_e0.02",      "secb6",        0.02, None, 0.992,  1.0 - P_CRIT * 0.01 - (1 - P_CRIT) / 7.0, 0.005, True),
    ("secb6_e0.05",      "secb6",        0.05, None, 0.980,  1.0 - P_CRIT * 0.025 - (1 - P_CRIT) / 7.0, 0.005, True),
    ("secb6_e0.10",      "secb6",        0.10, None, 0.962,  1.0 - P_CRIT * 0.05 - (1 - P_CRIT) / 7.0, 0.01, True),
    ("secb6_e0.20",      "secb6",        0.20, None, 0.928,  1.0 - P_CRIT * 0.10 - (1 - P_CRIT) / 7.0, 0.02, True),
    # Test 1C: other finite-moment mechanisms (no top atom)
    ("powtop2",          "powtop2",      0.0,  None, 0.87,   2.0 / 3.0,                                0.05, True),
    ("powtop10",         "powtop10",     0.0,  None, 0.985,  10.0 / 11.0,                              0.02, True),
    ("powtop20",         "powtop20",     0.0,  None, 0.993,  20.0 / 21.0,                              0.01, True),
    ("bimod_rare",       "bimod_rare",   0.0,  None, 2.50,   0.70,                                     0.50, True),
    ("bimod_sym",        "bimod_sym",    0.0,  None, 0.85,   0.50,                                     0.05, True),
    ("pois1",            "pois1",        0.0,  None, 1.95,   1.00,                                     0.50, True),
    # Q2 slope calibration for ptail5 (= plog0) and pareto5
    ("ptail5",           "ptail5",       0.0,  None, 2.0125, 0.99956,                                  0.50, False),
    ("pareto5",          "pareto5",      0.0,  None, 1.60,   1.25,                                     0.20, False),
]


def run_one(args):
    cmd, tag = args
    t0 = time.time()
    r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    dt = time.time() - t0
    if r.returncode != 0:
        raise RuntimeError(f"Failed {tag}: {r.stderr}")
    return tag, dt


def eval_EJ(model_arg, eps, mu, L, Tburn, Trun, seed, prefix):
    cmd = [
        BIN, model_arg, f"{eps:.12g}", str(L), f"{mu:.12f}",
        str(Tburn), str(Trun), "4", "16", "flat", "0", str(seed), prefix,
    ]
    subprocess.run(cmd, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    J = np.fromfile(prefix + "_J.bin", dtype=np.float64).reshape(-1, 4)
    meta = json.load(open(prefix + "_meta.json"))
    mJ = float(J[:, 1].sum() / J[:, 0].sum())
    return mJ, meta["unstable_rows"]


def tune_one(item):
    tag, model_arg, eps, exact_mu, guess, Ew, v0, _ = item
    if exact_mu is not None:
        return tag, exact_mu, 0.0, 0
    mu = guess
    seed_base = abs(hash(tag)) % 100000 + 1000
    # 4 iterations on L=1024, then 2 iterations on L=2048
    schedule = [
        (1024, 8192, 16384),
        (1024, 8192, 16384),
        (1024, 16384, 32768),
        (2048, 16384, 32768),
        (2048, 32768, 65536),
    ]
    if tag in ("ptail5", "pareto5"):
        schedule.append((4096, 32768, 98304))
    last_diff = 0.0
    last_un = 0
    for it, (L, Tb, Tr) in enumerate(schedule):
        pre = os.path.join(TUNE_DIR, f"{tag}_it{it}")
        mJ, un = eval_EJ(model_arg, eps, mu, L, Tb, Tr, seed_base + it * 17, pre)
        last_diff = mJ - mu
        last_un = un
        # Symmetry at diagonal gives dE[J]/dmu = -1, so midpoint update converges rapidly
        mu_new = 0.5 * (mu + mJ)
        if mu_new <= Ew + 0.003:
            mu_new = 0.5 * (mu + Ew + 0.003)
        mu = mu_new
    # Final verification run at the converged mu on L=2048 (or 4096 for Q2 calibration)
    Lv = 4096 if tag in ("ptail5", "pareto5") else 2048
    mJ, un = eval_EJ(model_arg, eps, mu, Lv, 32768, 65536, seed_base + 999, os.path.join(TUNE_DIR, f"{tag}_chk"))
    last_diff = mJ - mu
    last_un = un
    if abs(last_diff) > 2e-4:
        mu = 0.5 * (mu + mJ)
    return tag, mu, last_diff, last_un


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "all"
    slopes_path = os.path.join(OUT, "tuned_slopes.json")

    if mode in ("all", "tune") or not os.path.exists(slopes_path):
        print("=== Tuning diagonal slopes (max_workers=8) ===", flush=True)
        t0 = time.time()
        slopes = {}
        with concurrent.futures.ProcessPoolExecutor(max_workers=8) as ex:
            futs = [ex.submit(tune_one, item) for item in MODELS]
            for fut in concurrent.futures.as_completed(futs):
                tag, mu, diff, un = fut.result()
                slopes[tag] = dict(mu=mu, check_diff=diff, unstable=un)
                print(f"  {tag:16s}  mu={mu:.8f}  (E[J]-mu={diff:+.2e}, unstable={un})", flush=True)
        json.dump(slopes, open(slopes_path, "w"), indent=2)
        print(f"Tuning done in {time.time() - t0:.1f}s.", flush=True)
    else:
        slopes = json.load(open(slopes_path))

    if mode == "tune":
        return

    # Build production job list
    jobs = []
    # L=4096: 6 replicas (3 flat, 3 rough), Tburn=65536, Trun=196608, NB=8, severy=16
    if mode in ("all", "L4096"):
        os.makedirs(os.path.join(OUT, "L4096"), exist_ok=True)
        for idx, (tag, model_arg, eps, _, _, _, v0, _) in enumerate(MODELS):
            mu = slopes[tag]["mu"]
            for r in range(6):
                init = "flat" if r % 2 == 0 else "rough"
                seed = 4096000 + idx * 100 + r
                pre = os.path.join(OUT, "L4096", f"{tag}_r{r}")
                if os.path.exists(pre + "_meta.json"):
                    continue
                cmd = [
                    BIN, model_arg, f"{eps:.12g}", "4096", f"{mu:.12f}",
                    "65536", "196608", "8", "16", init, f"{v0:.8g}", str(seed), pre,
                ]
                jobs.append((cmd, f"L4096/{tag}_r{r}"))

    # L=8192: 4 replicas (2 flat, 2 rough), Tburn=131072, Trun=393216, NB=8, severy=32
    if mode in ("all", "L8192"):
        os.makedirs(os.path.join(OUT, "L8192"), exist_ok=True)
        for idx, (tag, model_arg, eps, _, _, _, v0, do8k) in enumerate(MODELS):
            if not do8k:
                continue
            mu = slopes[tag]["mu"]
            for r in range(4):
                init = "flat" if r % 2 == 0 else "rough"
                seed = 8192000 + idx * 100 + r
                pre = os.path.join(OUT, "L8192", f"{tag}_r{r}")
                if os.path.exists(pre + "_meta.json"):
                    continue
                cmd = [
                    BIN, model_arg, f"{eps:.12g}", "8192", f"{mu:.12f}",
                    "131072", "393216", "8", "32", init, f"{v0:.8g}", str(seed), pre,
                ]
                jobs.append((cmd, f"L8192/{tag}_r{r}"))

    if not jobs:
        print("All requested ring jobs already completed.", flush=True)
        return

    print(f"=== Running {len(jobs)} ring jobs on max_workers=8 ===", flush=True)
    t0 = time.time()
    done = 0
    with concurrent.futures.ProcessPoolExecutor(max_workers=8) as ex:
        for tag, dt in ex.map(run_one, jobs):
            done += 1
            if done % 8 == 0 or done == len(jobs):
                print(f"  [{done:3d}/{len(jobs)}] {tag:28s} ({dt:.1f}s, elapsed {time.time() - t0:.1f}s)", flush=True)
    print(f"Ring batch finished in {time.time() - t0:.1f}s.", flush=True)


if __name__ == "__main__":
    main()
