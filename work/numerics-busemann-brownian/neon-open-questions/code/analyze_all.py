"""Master analysis script: computes all ring, shape, square, and twoleg statistics with honest SEs."""
import glob
import json
import math
import os
import sys
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ring_utils import analyze_ring_group

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "data")


def combine_chunks(means, ses, ns):
    """Exact pooled mean and unbiased SE from independent chunks with (mean_r, se_r, n_r)."""
    means = np.asarray(means, dtype=np.float64)
    ses = np.asarray(ses, dtype=np.float64)
    ns = np.asarray(ns, dtype=np.float64)
    ntot = ns.sum()
    mu = (ns[:, None] * means).sum(axis=0) / ntot if means.ndim > 1 else (ns * means).sum() / ntot
    # Within-chunk sum of squares: n_r * (n_r - 1) * se_r^2
    if means.ndim > 1:
        ss_in = ((ns * (ns - 1.0))[:, None] * (ses ** 2)).sum(axis=0)
        ss_bt = (ns[:, None] * ((means - mu[None, :]) ** 2)).sum(axis=0)
    else:
        ss_in = (ns * (ns - 1.0) * (ses ** 2)).sum()
        ss_bt = (ns * ((means - mu) ** 2)).sum()
    var_tot = (ss_in + ss_bt) / max(1.0, ntot - 1.0)
    return mu, np.sqrt(np.maximum(0.0, var_tot) / ntot)


def analyze_rings():
    out = {}
    calibrated = {}
    for Ldir in ("L4096", "L8192", "L16384"):
        pdir = os.path.join(DATA, "rings", Ldir)
        if not os.path.isdir(pdir):
            continue
        metas = sorted(glob.glob(os.path.join(pdir, "*_r0_meta.json")))
        out[Ldir] = {}
        for mfn in metas:
            base = os.path.basename(mfn)
            tag = base[:-len("_r0_meta.json")]
            reps = sorted(glob.glob(os.path.join(pdir, f"{tag}_r*_meta.json")))
            prefixes = [fn[:-len("_meta.json")] for fn in reps]
            res = analyze_ring_group(prefixes)
            out[Ldir][tag] = res
            if Ldir == "L4096":
                # Second-order exact diagonal constant g(1,1) = mu + E[J(mu)] + O((mu - mu_*)^2)
                gdiag = res["mu"] + res["EJ"]
                calibrated[tag] = dict(
                    gdiag=gdiag,
                    gdiag_se=res["EJ_se"],
                    mu=res["mu"],
                    EJ=res["EJ"],
                    tilt_err=res["tilt_err"],
                )
    if calibrated:
        json.dump(calibrated, open(os.path.join(DATA, "rings", "calibrated_gdiag.json"), "w"), indent=2)
    return out


def analyze_shape():
    sdir = os.path.join(DATA, "p2p", "shape")
    if not os.path.isdir(sdir):
        return {}
    files = sorted(glob.glob(os.path.join(sdir, "*_c0.json")))
    out = {}
    for fn0 in files:
        base = os.path.basename(fn0)[:-len("_c0.json")]
        chunks = sorted(glob.glob(os.path.join(sdir, f"{base}_c*.json")))
        js = [json.load(open(f)) for f in chunks]
        ns = [d["nsamp"] for d in js]
        gm, gse = combine_chunks([d["g_mean"] for d in js], [d["g_se"] for d in js], ns)
        cm, cse = combine_chunks([d["curv_mean"] for d in js], [d["curv_se"] for d in js], ns)
        out[base] = dict(
            model=js[0]["model"], par1=js[0]["par1"], par2=js[0]["par2"],
            N=js[0]["N"], nsamp=int(sum(ns)),
            s=js[0]["s"], g_mean=gm.tolist(), g_se=gse.tolist(),
            curv_h=js[0]["curv_h"], curv_mean=cm.tolist(), curv_se=cse.tolist(),
        )
    return out


def boot_se(vals, fn, nboot=200, seed=12345):
    rng = np.random.RandomState(seed)
    n = len(vals)
    bs = np.empty(nboot, dtype=np.float64)
    for b in range(nboot):
        idx = rng.randint(0, n, size=n)
        bs[b] = fn(vals[idx])
    return float(bs.std(ddof=1))


def analyze_square():
    qdir = os.path.join(DATA, "p2p", "square")
    if not os.path.isdir(qdir):
        return {}
    files = sorted(glob.glob(os.path.join(qdir, "*_c0.json")))
    out = {}
    for fn0 in files:
        base = os.path.basename(fn0)[:-len("_c0.json")]
        chunks = sorted(glob.glob(os.path.join(qdir, f"{base}_c*.json")))
        arrs = []
        maxerr = 0.0
        meta0 = None
        for f in chunks:
            d = json.load(open(f))
            if meta0 is None:
                meta0 = d
            maxerr = max(maxerr, d["max_trace_relerr"])
            b = np.fromfile(f[:-5] + ".bin", dtype=np.float64).reshape(-1, 6)
            arrs.append(b)
        data = np.vstack(arrs)
        n = meta0["n"]
        nsamp = len(data)
        T, WR, WL, MR, ML, span = [data[:, i] for i in range(6)]
        n13 = n ** (1.0 / 3.0)
        n23 = n ** (2.0 / 3.0)
        Tm = float(T.mean())
        Tsd = float(T.std(ddof=1))
        Tse = Tsd / math.sqrt(nsamp)
        q25, q50, q75 = np.percentile(T, [25, 50, 75])
        iqrT = float(q75 - q25)
        skew_fn = lambda a: float(((a - a.mean()) ** 3).mean() / (a.std(ddof=1) ** 3)) if a.std(ddof=1) > 0 else 0.0
        kelly_fn = lambda a: float((np.percentile(a, 75) + np.percentile(a, 25) - 2 * np.percentile(a, 50)) / max(1e-15, np.percentile(a, 75) - np.percentile(a, 25)))
        sd_fn = lambda a: float(a.std(ddof=1))
        iqr_fn = lambda a: float(np.percentile(a, 75) - np.percentile(a, 25))
        skew = skew_fn(T)
        skew_se = boot_se(T, skew_fn, 200, 101 + n)
        kelly = kelly_fn(T)
        kelly_se = boot_se(T, kelly_fn, 200, 202 + n)
        sd_se = boot_se(T, sd_fn, 200, 303 + n)
        iqrT_se = boot_se(T, iqr_fn, 200, 404 + n)
        iqrMR = iqr_fn(MR)
        iqrMR_se = boot_se(MR, iqr_fn, 200, 505 + n)
        iqrML = iqr_fn(ML)
        out[base] = dict(
            model=meta0["model"], par1=meta0["par1"], par2=meta0["par2"],
            n=n, nsamp=nsamp, max_trace_relerr=maxerr,
            T_mean_over_n=Tm / n, T_mean_over_n_se=Tse / n,
            s_n=Tsd / n13, s_n_se=sd_se / n13,
            iqrT_over_n13=iqrT / n13, iqrT_over_n13_se=iqrT_se / n13,
            skew=skew, skew_se=skew_se,
            kelly=kelly, kelly_se=kelly_se,
            WR_mean_over_n23=float(WR.mean()) / n23, WR_se_over_n23=float(WR.std(ddof=1) / math.sqrt(nsamp)) / n23,
            WL_mean_over_n23=float(WL.mean()) / n23,
            iqrMR_over_n23=iqrMR / n23, iqrMR_se_over_n23=iqrMR_se / n23,
            iqrML_over_n23=iqrML / n23,
            tie_span_mean_over_n=float(span.mean()) / n,
            tie_span_se_over_n=float(span.std(ddof=1) / math.sqrt(nsamp)) / n,
            tie_frac_nonzero=float((span > 0).mean()),
        )
    return out


def analyze_twoleg():
    tdir = os.path.join(DATA, "p2p", "twoleg")
    if not os.path.isdir(tdir):
        return {}
    files = sorted(glob.glob(os.path.join(tdir, "*_c0.json")))
    out = {}
    for fn0 in files:
        base = os.path.basename(fn0)[:-len("_c0.json")]
        chunks = sorted(glob.glob(os.path.join(tdir, f"{base}_c*.json")))
        js = [json.load(open(f)) for f in chunks]
        ns = [d["nsamp"] for d in js]
        Tm, Tse = combine_chunks([d["T_mean"] for d in js], [d["T_se"] for d in js], ns)
        d2m, d2se = combine_chunks([d["tube_def2_mean"] for d in js], [d["tube_def2_se"] for d in js], ns)
        dgm, dgse = combine_chunks([d["tube_defg_mean"] for d in js], [d["tube_defg_se"] for d in js], ns)
        p2m, p2se = combine_chunks([d["tube_p2_mean"] for d in js], [d["tube_p2_se"] for d in js], ns)
        pgm, pgse = combine_chunks([d["tube_pg_mean"] for d in js], [d["tube_pg_se"] for d in js], ns)
        bd2m, bd2se = combine_chunks([d["bin_def2_mean"] for d in js], [d["bin_def2_se"] for d in js], ns)
        bp6m, bp6se = combine_chunks([d["bin_p2_K6"] for d in js], [d["bin_p2_K6_se"] for d in js], ns)
        bp10m, bp10se = combine_chunks([d["bin_p2_K10"] for d in js], [d["bin_p2_K10_se"] for d in js], ns)

        # Weighted quadratic fit delta(u) = c0 + c2 * u^2 over |u| <= 1.3
        u = np.array(js[0]["bin_u"], dtype=np.float64)
        mask = np.abs(u) <= 1.3
        X = np.column_stack([np.ones(mask.sum()), u[mask] ** 2])
        w = 1.0 / np.maximum(1e-12, bd2se[mask] ** 2)
        XtWX = (X.T * w) @ X
        XtWy = (X.T * w) @ bd2m[mask]
        coef = np.linalg.solve(XtWX, XtWy)
        cov = np.linalg.inv(XtWX)
        # Note: bins are correlated within each sample; report fit coef and check symmetry residual
        out[base] = dict(
            model=js[0]["model"], par1=js[0]["par1"], n=js[0]["n"], nsamp=int(sum(ns)),
            gdiag=js[0]["gdiag"], tube_sites=js[0]["tube_sites"],
            max_fr_err=max(d["max_fr_err"] for d in js),
            max_order_viol=max(d["max_order_viol"] for d in js),
            T_mean_over_n=float(Tm) / js[0]["n"], T_se_over_n=float(Tse) / js[0]["n"],
            Ks=js[0]["Ks"],
            tube_def2_mean=float(d2m), tube_def2_se=float(d2se),
            tube_defg_mean=float(dgm), tube_defg_se=float(dgse),
            tube_p2_mean=p2m.tolist(), tube_p2_se=p2se.tolist(),
            tube_pg_mean=pgm.tolist(), tube_pg_se=pgse.tolist(),
            bin_u=js[0]["bin_u"], bin_sites=js[0]["bin_sites"],
            bin_def2_mean=bd2m.tolist(), bin_def2_se=bd2se.tolist(),
            bin_p2_K6=bp6m.tolist(), bin_p2_K6_se=bp6se.tolist(),
            bin_p2_K10=bp10m.tolist(), bin_p2_K10_se=bp10se.tolist(),
            quad_c0=float(coef[0]), quad_c2=float(coef[1]),
            quad_c2_naive_se=float(math.sqrt(cov[1, 1])),
        )
    return out


def main():
    summary = dict(
        rings=analyze_rings(),
        shape=analyze_shape(),
        square=analyze_square(),
        twoleg=analyze_twoleg(),
    )
    out_path = os.path.join(DATA, "summary.json")
    json.dump(summary, open(out_path, "w"), indent=2)
    print(f"Wrote {out_path}")

    # Compact console printouts for quick inspection
    for Ldir in ("L4096", "L8192", "L16384"):
        if Ldir not in summary["rings"] or not summary["rings"][Ldir]:
            continue
        print(f"\n=== RINGS {Ldir} ===")
        hdr = f"{'tag':16s} {'mu':>9s} {'E[J]-mu':>9s} {'R(0)':>9s} {'C1/C0':>11s} {'sig2_low':>15s} {'sig2/R0':>12s} {'z_FR':>6s}"
        print(hdr)
        for tag, r in sorted(summary["rings"][Ldir].items()):
            print(f"{tag:16s} {r['mu']:9.6f} {r['tilt_err']:+9.2e} {r['R0']:9.5f} "
                  f"{r['C1_over_C0']:+6.3f}({r['C1_over_C0_se']:.3f}) "
                  f"{r['sigma2_low']:7.4f}({r['sigma2_low_se']:.4f}) "
                  f"{r['sigma2_low_norm']:6.3f}({r['sigma2_low_norm_se']:.3f}) "
                  f"{r['flat_rough'].get('z_flat_rough', float('nan')):+6.2f}")


if __name__ == "__main__":
    main()
