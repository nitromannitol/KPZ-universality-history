"""Utilities for loading and analyzing busemann_ring_ext outputs with whole-replica jackknife."""
import json
import math
import os
import numpy as np


def load_run(prefix):
    meta = json.load(open(prefix + "_meta.json"))
    L, NB = meta["L"], meta["NB"]
    lags = np.array(meta["lags"], dtype=np.int64)
    K = L // 2 + 1
    R = np.fromfile(prefix + "_R.bin", dtype=np.float64).reshape(NB, K)
    mom = np.fromfile(prefix + "_mom.bin", dtype=np.float64).reshape(NB, len(lags), 9)
    J = np.fromfile(prefix + "_J.bin", dtype=np.float64).reshape(NB, 4)
    tr = np.fromfile(prefix + "_trace.bin", dtype=np.float64).reshape(-1, 6)
    snap = np.fromfile(prefix + "_snap.bin", dtype=np.float64).reshape(4, L)
    return dict(meta=meta, L=L, lags=lags, R=R, mom=mom, J=J, trace=tr, snap=snap, prefix=prefix)


def spectrum_from_R(R, L):
    """Exact discrete cosine / real FFT spectrum S(m) for m = 0..L/2 from circular R(0..L/2)."""
    Rf = np.concatenate([R, R[1:L // 2][::-1]])
    return np.fft.rfft(Rf).real


def V_from_R(R, L):
    """Window variance V(n) = E[(sum_{j=0}^{n-1} x_j)^2] for n = 1..L/2 from R(0..L/2)."""
    n = np.arange(1, L // 2 + 1, dtype=np.float64)
    c1 = np.concatenate([[0.0], np.cumsum(R[1:])])
    c2 = np.concatenate([[0.0], np.cumsum(np.arange(1, len(R), dtype=np.float64) * R[1:])])
    return n * R[0] + 2.0 * (n * c1[:-1] - c2[:-1])


def replica_jackknife(rep_sums, fn):
    """Leave-one-replica-out jackknife on independent replica additive sums."""
    arr = np.asarray(rep_sums, dtype=np.float64)
    B = arr.shape[0]
    tot = arr.sum(axis=0)
    full = np.asarray(fn(tot), dtype=np.float64)
    if B < 2:
        return full, np.full_like(full, np.nan)
    loo = np.stack([np.asarray(fn(tot - arr[b]), dtype=np.float64) for b in range(B)], axis=0)
    mean_loo = loo.mean(axis=0)
    se = np.sqrt((B - 1.0) / B * ((loo - mean_loo) ** 2).sum(axis=0))
    return full, se


def dyadic_band_indices(L, bands=(64, 128, 256, 512, 1024, 2048, 4096, 8192)):
    """Positive modes m >= 1 with wavelength L/m in [b, 2b), i.e., L/(2b) < m <= L/b."""
    m = np.arange(1, L // 2 + 1)
    lam = L / m
    out = {}
    for b in bands:
        idx = np.where((lam >= b) & (lam < 2 * b))[0]
        if len(idx) > 0:
            out[b] = idx + 1  # index into full S[0..L/2]
    return out


def analyze_ring_group(prefixes, bands=(64, 128, 256, 512, 1024, 2048, 4096, 8192)):
    """Analyze a set of independent replicas at identical (model, eps, L, mu)."""
    runs = [load_run(p) for p in prefixes]
    L = runs[0]["L"]
    mu = runs[0]["meta"]["mu"]
    assert all(r["L"] == L for r in runs)
    bidx = dyadic_band_indices(L, bands)
    active_bands = sorted(bidx.keys())

    # Per-replica additive sums: [R_sum (K), count (1), J_sum (4)]
    K = L // 2 + 1
    rep_R = np.stack([np.concatenate([r["R"].sum(axis=0), [r["J"][:, 0].sum()]]) for r in runs], axis=0)
    rep_J = np.stack([r["J"].sum(axis=0) for r in runs], axis=0)

    def stat_fn(s):
        R = s[:-1] / s[-1]
        S = spectrum_from_R(R, L)
        V = V_from_R(R, L)
        n_arr = np.arange(1, L // 2 + 1, dtype=np.float64)
        Q = V * L / (n_arr * (L - n_arr))
        r0 = R[0]
        r1 = R[1]
        c1_ratio = r1 / r0 if r0 > 0 else 0.0
        raw_bands = [S[bidx[b]].mean() for b in active_bands]
        norm_bands = [S[bidx[b]].mean() / r0 if r0 > 0 else 0.0 for b in active_bands]
        # Low-frequency plateaus: m in [1, 16] and ultra-low m in [1, 4] (wavelength >= L/4)
        m_low = np.arange(1, min(17, L // 2 + 1))
        m_ulow = np.arange(1, min(5, L // 2 + 1))
        sigma2_low = S[m_low].mean()
        sigma2_low_norm = sigma2_low / r0 if r0 > 0 else 0.0
        sigma2_ulow = S[m_ulow].mean()
        sigma2_ulow_norm = sigma2_ulow / r0 if r0 > 0 else 0.0
        # Linear fit S(q) = s0 + A * q^2 on m in [1, 16] to separate plateau from q^2 coboundary background
        q_fit = 2.0 * np.pi * m_low / L
        x_fit = q_fit ** 2
        y_fit = S[m_low]
        xm, ym = x_fit.mean(), y_fit.mean()
        slope_q2 = ((x_fit - xm) * (y_fit - ym)).sum() / max(1e-30, ((x_fit - xm) ** 2).sum())
        sigma2_extrap = ym - slope_q2 * xm
        # Also Q at L/16 and L/8
        q_l16 = Q[L // 16 - 1]
        q_l8 = Q[L // 8 - 1]
        return np.array([
            r0, r1, c1_ratio, sigma2_low, sigma2_low_norm, q_l16, q_l8,
            sigma2_ulow, sigma2_ulow_norm, sigma2_extrap, slope_q2
        ] + raw_bands + norm_bands)

    est, se = replica_jackknife(rep_R, stat_fn)

    def J_fn(s):
        c, sj, sj2, sij = s
        mJ = sj / c
        return np.array([mJ, sj2 / c - mJ * mJ, sij / c - mu * mJ])

    J_est, J_se = replica_jackknife(rep_J, J_fn)

    # Full spectrum and log-binned spectrum for plotting
    m_pos = np.arange(1, L // 2 + 1)
    q_pos = 2.0 * np.pi * m_pos / L
    edges = np.exp(np.arange(math.log(q_pos[0]) - 1e-9, math.log(math.pi) + 0.1, math.log(10.0) / 10.0))
    dig = np.digitize(q_pos, edges)
    bins = [np.where(dig == b)[0] for b in np.unique(dig)]
    q_c = np.array([math.exp(np.log(q_pos[b]).mean()) for b in bins])

    def Sbin_fn(s):
        R = s[:-1] / s[-1]
        S = spectrum_from_R(R, L)[1:]
        return np.array([S[b].mean() for b in bins])

    S_bin, S_bin_se = replica_jackknife(rep_R, Sbin_fn)

    # Flat vs rough comparison on sigma2_low and R(0)
    flat_idx = [i for i, r in enumerate(runs) if r["meta"]["init"] == "flat"]
    rough_idx = [i for i, r in enumerate(runs) if r["meta"]["init"] != "flat"]
    fr_diag = {}
    if flat_idx and rough_idx:
        f_est, f_se = replica_jackknife(rep_R[flat_idx], stat_fn)
        r_est, r_se = replica_jackknife(rep_R[rough_idx], stat_fn)
        diff_sig = float(f_est[3] - r_est[3])
        se_diff_sig = float(math.hypot(f_se[3], r_se[3])) if (len(flat_idx) >= 2 and len(rough_idx) >= 2) else float("nan")
        fr_diag = dict(
            n_flat=len(flat_idx), n_rough=len(rough_idx),
            flat_sigma2=float(f_est[3]), rough_sigma2=float(r_est[3]),
            diff_sigma2=diff_sig, se_diff_sigma2=se_diff_sig,
            z_flat_rough=(diff_sig / se_diff_sig) if (se_diff_sig > 0 and not math.isnan(se_diff_sig)) else float("nan"),
            flat_R0=float(f_est[0]), rough_R0=float(r_est[0]),
        )

    # Equilibration drift diagnostic: compare first half vs second half of production blocks (NB)
    half = runs[0]["meta"]["NB"] // 2
    rep_R_h1 = np.stack([np.concatenate([r["R"][:half].sum(axis=0), [r["J"][:half, 0].sum()]]) for r in runs], axis=0)
    rep_R_h2 = np.stack([np.concatenate([r["R"][half:].sum(axis=0), [r["J"][half:, 0].sum()]]) for r in runs], axis=0)
    h1_est, _ = replica_jackknife(rep_R_h1, stat_fn)
    h2_est, _ = replica_jackknife(rep_R_h2, stat_fn)
    diff_h, se_diff_h = replica_jackknife(
        np.concatenate([rep_R_h2, rep_R_h1], axis=1),
        lambda s: stat_fn(s[:K + 1])[3] - stat_fn(s[K + 1:])[3]
    )

    # Per-replica diagnostics
    unstable_total = sum(r["meta"]["unstable_rows"] for r in runs)
    mean_pass2 = float(np.mean([r["meta"]["mean_pass2_len"] for r in runs]))

    nb = len(active_bands)
    res = dict(
        model=runs[0]["meta"]["model"],
        eps=runs[0]["meta"]["eps"],
        L=L,
        mu=mu,
        n_rep=len(runs),
        Tburn=runs[0]["meta"]["Tburn"],
        Trun=runs[0]["meta"]["Trun"],
        unstable_rows=unstable_total,
        mean_pass2_len=mean_pass2,
        EJ=float(J_est[0]), EJ_se=float(J_se[0]),
        tilt_err=float(J_est[0] - mu),
        VarJ=float(J_est[1]), CovIJ=float(J_est[2]),
        R0=float(est[0]), R0_se=float(se[0]),
        R1=float(est[1]), R1_se=float(se[1]),
        C1_over_C0=float(est[2]), C1_over_C0_se=float(se[2]),
        sigma2_low=float(est[3]), sigma2_low_se=float(se[3]),
        sigma2_low_norm=float(est[4]), sigma2_low_norm_se=float(se[4]),
        Q_L16=float(est[5]), Q_L16_se=float(se[5]),
        Q_L8=float(est[6]), Q_L8_se=float(se[6]),
        sigma2_ulow=float(est[7]), sigma2_ulow_se=float(se[7]),
        sigma2_ulow_norm=float(est[8]), sigma2_ulow_norm_se=float(se[8]),
        sigma2_extrap=float(est[9]), sigma2_extrap_se=float(se[9]),
        slope_q2=float(est[10]), slope_q2_se=float(se[10]),
        bands=active_bands,
        S_raw={str(b): float(est[11 + i]) for i, b in enumerate(active_bands)},
        S_raw_se={str(b): float(se[11 + i]) for i, b in enumerate(active_bands)},
        S_norm={str(b): float(est[11 + nb + i]) for i, b in enumerate(active_bands)},
        S_norm_se={str(b): float(se[11 + nb + i]) for i, b in enumerate(active_bands)},
        flat_rough=fr_diag,
        half_drift_sigma2=float(diff_h), half_drift_se=float(se_diff_h),
        h1_sigma2=float(h1_est[3]), h2_sigma2=float(h2_est[3]),
        spec_q=q_c.tolist(),
        spec_S=S_bin.tolist(),
        spec_S_se=S_bin_se.tolist(),
    )
    return res
