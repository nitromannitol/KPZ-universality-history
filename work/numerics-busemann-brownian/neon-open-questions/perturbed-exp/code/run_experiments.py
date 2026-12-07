#!/usr/bin/env python3
import json
import math
import os
import pathlib
import subprocess
import time

BASE = pathlib.Path(__file__).resolve().parent.parent
BIN = BASE / ".build" / "pe_checks"
DATA_DIR = BASE / "data"
DATA_DIR.mkdir(parents=True, exist_ok=True)

LAWS = {
    0: {
        "name": "Exp(1) + 0.5 Unif[0,1]",
        "tag": "1A",
        "m0": 1.25,
        "sigma0_sq": 49.0 / 48.0,
        "C_plus": 2.125,
        "lam_plus": 0.5,
        "C_minus": 1.25,
        "lam_minus": 2.0,
        "sigma_minus_sq": 1.25,
    },
    1: {
        "name": "Exp(1) + 0.5 N(0,1)",
        "tag": "1B",
        "m0": 1.0,
        "sigma0_sq": 1.25,
        "C_plus": 2.125,
        "lam_plus": 0.5,
        "C_minus": 1.125,
        "lam_minus": float("inf"),
        "sigma_minus_sq": 1.25,
    },
    2: {
        "name": "N(0,1)",
        "tag": "2",
        "m0": 0.0,
        "sigma0_sq": 1.0,
        "C_plus": 0.5,
        "lam_plus": float("inf"),
        "C_minus": 0.5,
        "lam_minus": float("inf"),
        "sigma_minus_sq": 1.0,
    },
}


def run_bin(args):
    env = os.environ.copy()
    env["OMP_NUM_THREADS"] = "8"
    cmd = ["nice", "-n", "10", str(BIN)] + [str(a) for a in args]
    out = subprocess.check_output(cmd, env=env, text=True).strip()
    return json.loads(out)


def proved_tail(s, L, C, lam):
    q = (s * s) / (4.0 * C * L)
    if math.isinf(lam):
        return math.exp(-q)
    return math.exp(-min(q, 0.5 * lam * s))


def exp1a_exact_lsi():
    taus = [-2.0, 0.0, 0.25, 1.0, 3.0, 8.0]
    lams = [-10.0, -2.0, -0.5, 0.1, 0.5, 0.9, 0.99]
    grid = []
    max_ratio = 0.0
    for tau in taus:
        for lam in lams:
            if tau <= 0.0:
                # Y = E - tau, Ent(e^{lam Y}) = e^{-lam tau} * (lam/(1-lam)^2 + log(1-lam)/(1-lam))
                # RHS = (lam^2/(1-lam)) * e^{-lam tau} / (1-lam)
                ent_norm = lam / ((1.0 - lam) ** 2) + math.log(1.0 - lam) / (1.0 - lam)
                rhs_norm = (lam * lam) / ((1.0 - lam) ** 2)
                ratio = ent_norm / rhs_norm
            else:
                p = math.exp(-tau)
                Ez = (1.0 - p) + p / (1.0 - lam)
                Ezlogz = p * lam / ((1.0 - lam) ** 2)
                ent = Ezlogz - Ez * math.log(Ez)
                rhs = (lam * lam / (1.0 - lam)) * (p / (1.0 - lam))
                ratio = ent / rhs
            max_ratio = max(max_ratio, ratio)
            grid.append({"tau": tau, "lam": lam, "ratio": round(ratio, 8)})
    return {"max_ratio": max_ratio, "passed": max_ratio <= 1.0 + 1e-12, "grid": grid}


def fit_slope(xs, ys):
    lx = [math.log(x) for x in xs]
    ly = [math.log(y) for y in ys]
    mx = sum(lx) / len(lx)
    my = sum(ly) / len(ly)
    num = sum((a - mx) * (b - my) for a, b in zip(lx, ly))
    den = sum((a - mx) ** 2 for a in lx)
    return num / den


def richardson_23(Ns, vals):
    # Linear fit y = a + b * N^{-2/3}
    xs = [n ** (-2.0 / 3.0) for n in Ns]
    mx = sum(xs) / len(xs)
    my = sum(vals) / len(vals)
    b = sum((x - mx) * (y - my) for x, y in zip(xs, vals)) / sum((x - mx) ** 2 for x in xs)
    a = my - b * mx
    return a, b


def main():
    t0 = time.time()
    res = {"laws": {str(k): {kk: (None if isinstance(vv, float) and math.isinf(vv) else vv) for kk, vv in v.items()} for k, v in LAWS.items()}}

    print("=== Experiment 1A: Exact 1D exponential entropy inequality (PE13) ===")
    res["exp1a_lsi"] = exp1a_exact_lsi()
    print(f"  max_ratio = {res['exp1a_lsi']['max_ratio']:.8f}, passed = {res['exp1a_lsi']['passed']}")

    print("=== Experiment 1B: RNG check + LPP concentration vs (PE8) ===")
    res["exp1b_rng"] = {}
    res["exp1b_conc"] = {}
    for law in [0, 1, 2]:
        r_rng = run_bin(["rng", law, 10000000])
        res["exp1b_rng"][str(law)] = r_rng
        print(f"  RNG law {LAWS[law]['tag']}: mean={r_rng['mean']:.6f} (z={r_rng['z_mean']:+.2f}), var={r_rng['var']:.6f} (z={r_rng['z_var']:+.2f})")
        conc_rows = []
        info = LAWS[law]
        for m in [128, 256, 512]:
            row = run_bin(["conc", law, m, 2000])
            L = row["L"]
            sqL = math.sqrt(L)
            row["proved_up"] = {
                "05": proved_tail(0.5 * sqL, L, info["C_plus"], info["lam_plus"]),
                "10": proved_tail(1.0 * sqL, L, info["C_plus"], info["lam_plus"]),
                "15": proved_tail(1.5 * sqL, L, info["C_plus"], info["lam_plus"]),
            }
            row["proved_lo"] = {
                "05": proved_tail(0.5 * sqL, L, info["C_minus"], info["lam_minus"]),
                "10": proved_tail(1.0 * sqL, L, info["C_minus"], info["lam_minus"]),
                "15": proved_tail(1.5 * sqL, L, info["C_minus"], info["lam_minus"]),
            }
            conc_rows.append(row)
            print(
                f"  Conc law {info['tag']} m={m}: var={row['var']:.3f}, "
                f"up15={row['up_15']:.4f} (bound {row['proved_up']['15']:.4f}), "
                f"lo15={row['lo_15']:.4f} (bound {row['proved_lo']['15']:.4f})"
            )
        vslope = fit_slope([128, 256, 512], [r["var"] for r in conc_rows])
        res["exp1b_conc"][str(law)] = {"rows": conc_rows, "var_slope": vslope}
        print(f"  Conc law {info['tag']} fitted var slope = {vslope:.4f}")

    print("=== Experiment 2A & calibration: Shape steepness, curvature, and Richardson slopes ===")
    res["exp2a_shape"] = {}
    res["calibration"] = {}
    for law in [0, 1, 2]:
        info = LAWS[law]
        s512 = run_bin(["shape", law, 512, 600])
        s1024 = run_bin(["shape", law, 1024, 300])
        s2048 = run_bin(["shape", law, 2048, 300])
        res["exp2a_shape"][str(law)] = s1024

        def get_pt(obj, t_target):
            return min(obj["points"], key=lambda p: abs(p["t_req"] - t_target))

        f50_vals = [get_pt(s512, 0.5)["fhat"], get_pt(s1024, 0.5)["fhat"], get_pt(s2048, 0.5)["fhat"]]
        f33_vals = [get_pt(s512, 1.0 / 3.0)["fhat"], get_pt(s1024, 1.0 / 3.0)["fhat"], get_pt(s2048, 1.0 / 3.0)["fhat"]]
        fp33_vals = [s512["fprime_third"]["val"], s1024["fprime_third"]["val"], s2048["fprime_third"]["val"]]

        f50_ext, _ = richardson_23([512, 1024, 2048], f50_vals)
        f33_ext, _ = richardson_23([512, 1024, 2048], f33_vals)
        fp33_ext, _ = richardson_23([512, 1024, 2048], fp33_vals)

        # Diagonal: g(1/2, 1/2) = f(1/2), mu1 = mu2 = f(1/2)
        mu_diag = f50_ext
        # Off-diagonal t*=1/3: mu1 = f(1/3) + (2/3) f'(1/3), mu2 = f(1/3) - (1/3) f'(1/3)
        mu1_off = f33_ext + (2.0 / 3.0) * fp33_ext
        mu2_off = f33_ext - (1.0 / 3.0) * fp33_ext

        res["calibration"][str(law)] = {
            "f50_vals": f50_vals,
            "f50_ext": f50_ext,
            "f33_vals": f33_vals,
            "f33_ext": f33_ext,
            "fp33_vals": fp33_vals,
            "fp33_ext": fp33_ext,
            "mu_diag": mu_diag,
            "mu1_off": mu1_off,
            "mu2_off": mu2_off,
        }
        p02 = get_pt(s1024, 0.02)
        ratio02 = (p02["fhat"] - info["m0"]) / math.sqrt(p02["t"])
        two_sig = 2.0 * math.sqrt(info["sigma0_sq"])
        curvs = ", ".join(f"h={c['h']:.2f}: {c['val']:.3f}+/-{c['se']:.3f}" for c in s1024["curv"])
        print(f"  Shape law {info['tag']}: ratio(t=0.02)={ratio02:.4f} (2sigma={two_sig:.4f}), curv=[{curvs}]")
        print(f"  Calib law {info['tag']}: mu_diag={mu_diag:.6f}, mu1_off={mu1_off:.6f}, mu2_off={mu2_off:.6f}")

    print("=== Experiment 2B: Tilted mean deficit -Phi(m) ===")
    res["exp2b_tilted"] = {}
    for law in [0, 1, 2]:
        info = LAWS[law]
        cal = res["calibration"][str(law)]
        rows = []
        for m, nsamp in [(128, 1200), (256, 800), (512, 500)]:
            kmax = int(2.5 * m)
            row = run_bin(["tilted", law, m, kmax, nsamp, f"{cal['mu_diag']:.8f}", f"{cal['mu_diag']:.8f}",
                           f"{cal['mu1_off']:.8f}", f"{cal['mu2_off']:.8f}"])
            rows.append(row)
            print(
                f"  Tilted law {info['tag']} m={m}: "
                f"diag -Phi/m^(1/3)={row['diag']['negPhi_m13']:.3f} (k*={row['diag']['kstar']}), "
                f"off -Phi/m^(1/3)={row['off']['negPhi_m13']:.3f} (k*={row['off']['kstar']})"
            )
        res["exp2b_tilted"][str(law)] = rows

    print("=== Experiment 2C: Geodesic prefix wandering (K=4N) ===")
    res["exp2c_wander"] = {}
    for law in [0, 1, 2]:
        info = LAWS[law]
        res["exp2c_wander"][str(law)] = {"diag": [], "off": []}
        for label, rnum, rden in [("diag", 1, 1), ("off", 1, 2)]:
            rows = []
            for N, nsamp in [(128, 600), (256, 400), (512, 300)]:
                row = run_bin(["wander", law, N, 4, rnum, rden, nsamp])
                rows.append(row)
            slope = fit_slope([128, 256, 512], [r["mean_W"] for r in rows])
            res["exp2c_wander"][str(law)][label] = {"rows": rows, "slope": slope}
            print(
                f"  Wander law {info['tag']} {label}: "
                + ", ".join(f"N={r['N']}:{r['mean_W']:.2f}+/-{r['se_W']:.2f}(q90={r['q90_W']:.1f})" for r in rows)
                + f", slope={slope:.4f}"
            )

    print("=== Experiment 3: Unbounded-below recovery-coarsening remainder max R_{m,a} ===")
    res["exp3_remainder"] = {}
    for law in [1, 2]:
        info = LAWS[law]
        rows = []
        for N in [256, 1024, 4096]:
            row = run_bin(["remainder", law, N, 2000])
            rows.append(row)
            print(
                f"  Remainder law {info['tag']} N={N} (L0={row['L0']}, K={row['K']}): "
                f"rms={row['rms_maxR']:.3f}+/-{row['se_rms']:.3f} vs bound={row['proved_rms_bound']:.3f}, "
                f"ratio_to_shell={row['ratio_to_shell']:.4f}"
            )
        res["exp3_remainder"][str(law)] = rows

    elapsed = time.time() - t0
    res["elapsed_sec"] = round(elapsed, 2)
    out_path = DATA_DIR / "pe_results.json"
    out_path.write_text(json.dumps(res, indent=2))
    print(f"\nSaved all results to {out_path} in {elapsed:.2f}s.")


if __name__ == "__main__":
    main()
