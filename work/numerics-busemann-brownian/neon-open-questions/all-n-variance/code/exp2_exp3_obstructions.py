import json
import math
import numpy as np


# ============================================================
# Experiment 2A: Exponential phi-mixing of aperiodic renewal chain
# ============================================================
def run_exp2a(M=12, n_max=5000):
    E = M + 1
    P = np.zeros((E, E), dtype=np.float64)
    for a in range(M - 1):
        P[a, a + 1] = 1.0
    P[M - 1, 0] = 0.5
    P[M - 1, M] = 0.5
    P[M, 0] = 1.0

    pi = np.array([2.0 / (2 * M + 1)] * M + [1.0 / (2 * M + 1)], dtype=np.float64)
    stat_err = float(np.max(np.abs(pi @ P - pi)))

    eigvals = np.linalg.eigvals(P)
    mods = sorted([abs(ev) for ev in eigvals], reverse=True)
    lam2 = float(mods[1])

    Pn = np.eye(E, dtype=np.float64)
    tv_curve = []
    for n in range(1, n_max + 1):
        Pn = Pn @ P
        if n in [1, 10, 50, 100, 250, 500, 1000, 2000, 3000, 4000, 5000] or n % 100 == 0:
            tv = float(0.5 * np.max(np.sum(np.abs(Pn - pi[None, :]), axis=1)))
            tv_curve.append({"n": n, "max_tv": tv})

    return {
        "M": M,
        "stat_err": stat_err,
        "lambda2_mod": lam2,
        "tv_at_1000": [r["max_tv"] for r in tv_curve if r["n"] == 1000][0],
        "tv_at_3000": [r["max_tv"] for r in tv_curve if r["n"] == 3000][0],
        "tv_at_5000": tv_curve[-1]["max_tv"],
        "tv_curve": tv_curve,
    }


def exact_var_Z_renewal(n, N, L):
    """Exact variance (or tight exact closed form for large n) of S_n(Z) for renewal chain."""
    M = L * N
    # Use float carefully for huge integers (up to 2^108, well below float max 1.8e308)
    n_f = float(n)
    N_f = float(N)
    M_f = float(M)
    denom = 2.0 * M_f + 1.0

    # sin(pi / N): for large N >= 10^8, sin(pi/N) = pi/N to machine precision
    sin_pi_N = math.pi / N_f if N > 10**8 else math.sin(math.pi / N_f)

    def sin_ratio_sq(k):
        r = k % N
        if r == 0:
            return 0.0
        # sin(pi * r / N) / sin(pi / N)
        val = math.sin(math.pi * (float(r) / N_f)) / sin_pi_N
        return 0.5 * val * val

    if n <= M:
        s_full = sin_ratio_sq(n)
        p_inside = 2.0 * float(M - n + 1) / denom
        var_total = p_inside * s_full

        if n <= 10000:
            rem = 0.0
            for k1 in range(1, n):
                e1 = sin_ratio_sq(k1)
                e2_nosp = sin_ratio_sq(n - k1)
                e2_sp = sin_ratio_sq(n - k1 - 1)
                rem += (2.0 / denom) * (e1 + 0.5 * e2_nosp + 0.5 * e2_sp)
            rem += (1.0 / denom) * sin_ratio_sq(n - 1)
            return var_total + rem
        else:
            q, r = divmod(n, N)
            avg_e2 = 0.25 / (sin_pi_N * sin_pi_N)
            if r == 0:
                sum_cross = float(q) * (2.0 * N_f * avg_e2) - 0.25
                rem = (2.0 / denom) * sum_cross + (1.0 / denom) * 0.5
                return var_total + rem
            else:
                rem_approx = (2.0 * n_f / denom) * (2.0 * avg_e2)
                return var_total + rem_approx
    else:
        avg_e2 = 0.25 / (sin_pi_N * sin_pi_N)
        return 2.0 * avg_e2


def exact_l1_lower_Z_renewal(n, N, L):
    """Exact lower bound on E|S_n(Z)| from the inside-block event A_0 <= M - n."""
    M = L * N
    if n > M or (n % N == 0):
        return 0.0
    r = n % N
    N_f = float(N)
    M_f = float(M)
    sin_pi_N = math.pi / N_f if N > 10**8 else math.sin(math.pi / N_f)
    p_inside = 2.0 * float(M - n + 1) / (2.0 * M_f + 1.0)
    return p_inside * (2.0 / math.pi) * abs(math.sin(math.pi * (float(r) / N_f)) / sin_pi_N)


def exact_var_W(n):
    if n <= 1:
        return 2.0 / 256.0
    q = n.bit_length() - 1
    # Exact n / 2^q in float
    ratio = float(n) / float(1 << q) if q < 1000 else float(n >> (q - 53)) / float(1 << 53)
    return (float(q) + ratio) / 128.0


def eval_Imix_grid(Ns, exp_L=4, delta1=1.0, max_exp2=36):
    ws = [1.0 / (4.0 * float(Ns[k - 1])) for k in range(1, len(Ns))]
    max_abs_dev = sum(ws) + (math.sqrt(2.0) + 1.0) / 8.0

    def var_Imix(n):
        v = exact_var_W(n)
        for k in range(1, len(Ns)):
            v += (ws[k - 1] ** 2) * exact_var_Z_renewal(n, Ns[k], Ns[k] ** exp_L)
        return v

    def l1_lower_Imix(n):
        best = 0.0
        for k in range(1, len(Ns)):
            val = ws[k - 1] * exact_l1_lower_Z_renewal(n, Ns[k], Ns[k] ** exp_L)
            if val > best:
                best = val
        return best

    # Build grid using exact integer powers
    grid_set = set()
    for e in np.linspace(8.0, float(max_exp2), 1400):
        ei = int(math.floor(e))
        frac = e - ei
        val = int(round((2.0 ** frac) * (1 << min(ei, 50))))
        if ei > 50:
            val <<= (ei - 50)
        if val >= 256:
            grid_set.add(val)
    for base in Ns[2:]:
        for d in [-10, -2, -1, 0, 1, 2, 10]:
            if base + d >= 256:
                grid_set.add(base + d)
        grid_set.add(base // 4)
        grid_set.add(base // 2)
        grid_set.add((3 * base) // 4)
    grid = sorted(grid_set)

    min_l2_old = 1e99
    min_l2_new = 1e99
    min_l1_new = 1e99
    min_log_ratio = 1e99
    plot_pts = []

    for idx_n, N in enumerate(grid):
        log_4N = math.log(4.0) + math.log(float(N))
        log2_N = math.log2(float(N))
        # Compute M_N = floor(delta1 * sqrt(N * log(4N))) accurately as integer
        # For N up to 2^108, sqrt(N) up to 2^54 -> float precision handles integer to ~1e-16
        MN = int(math.floor(delta1 * math.sqrt(float(N) * log_4N)))
        vN = var_Imix(N)
        vMN = var_Imix(MN)
        l1N = l1_lower_Imix(N)
        l1MN = l1_lower_Imix(MN)

        log_floor = log2_N / 128.0
        min_log_ratio = min(min_log_ratio, vN / log_floor)

        scale_n14 = (float(N) ** 0.25) * (log_4N ** -0.25)
        scale_superlin = (float(N) ** 0.5) * (log_4N ** 1.5)
        env_old = max(vMN, vN) / scale_n14
        env_new = max(vMN / scale_superlin, vN / scale_n14)

        scale_l1_small = (float(N) ** 0.25) * (log_4N ** 0.75)
        scale_l1_large = (float(N) ** 0.125) * (log_4N ** -0.125)
        env_l1 = max(l1MN / scale_l1_small, l1N / scale_l1_large)

        min_l2_old = min(min_l2_old, env_old)
        min_l2_new = min(min_l2_new, env_new)
        min_l1_new = min(min_l1_new, env_l1)

        if idx_n % 7 == 0 or N in Ns[2:] or N in [x // 4 for x in Ns[2:]]:
            plot_pts.append({
                "log2_N": log2_N,
                "var_N": vN,
                "var_MN": vMN,
                "env_old_l2": env_old,
                "env_new_l2": env_new,
                "env_new_l1": env_l1,
            })

    resonances = {}
    for k in range(2, len(Ns)):
        N = Ns[k]
        log_4N = math.log(4.0) + math.log(float(N))
        log2_N = math.log2(float(N))
        MN = int(math.floor(delta1 * math.sqrt(float(N) * log_4N)))
        vN = var_Imix(N)
        vQ = var_Imix(N // 4)
        vMN = var_Imix(MN)
        resonances[f"N{k}_2p{int(round(log2_N))}"] = {
            "log2_N": log2_N,
            "var_N": vN,
            "upper_bound_log2_over_32": log2_N / 32.0,
            "var_N_over_4": vQ,
            "var_MN": vMN,
            "superlin_ratio_at_MN": vMN / ((float(N) ** 0.5) * (log_4N ** 1.5)),
            "l1_ratio_at_MN": l1_lower_Imix(MN) / ((float(N) ** 0.25) * (log_4N ** 0.75)),
        }

    return {
        "Ns_log2": [int(round(math.log2(float(x)))) for x in Ns],
        "max_abs_dev_from_1": max_abs_dev,
        "num_grid_pts": len(grid),
        "min_log_floor_ratio": min_log_ratio,
        "min_l2_env_old": min_l2_old,
        "min_l2_env_new": min_l2_new,
        "min_l1_env_new": min_l1_new,
        "resonances": resonances,
        "plot_pts": plot_pts,
    }


def eval_Imix_doubly_exp(log2_Ns, exp_L=10, delta1=1.0):
    """Exact log2-space evaluation of I^mix on a genuine doubly-exponential grid."""
    ws = [1.0 / (4.0 * (2.0 ** log2_Ns[k - 1])) for k in range(1, len(log2_Ns))]
    max_abs_dev = sum(ws) + (math.sqrt(2.0) + 1.0) / 8.0
    log2_e = math.log2(math.e)
    ln2 = math.log(2.0)

    def log2_var_lower(log2_n):
        """Lower bound on log2(Var(S_n(I^mix))) using the active term k with n <= N_k/4 plus W floor."""
        best = math.log2(log2_n / 128.0)
        for k in range(1, len(log2_Ns)):
            lk = log2_Ns[k]
            lkm1 = log2_Ns[k - 1]
            if log2_n <= lk - 2.0:
                # For 1 <= n <= N_k/4: exact sin-ratio gives >= (1/2) * (1/(16 N_{k-1}^2)) * (4 n^2 / pi^2)
                # = n^2 / (8 pi^2 N_{k-1}^2); when n << N_k, exact inside-block variance is n^2 / (32 N_{k-1}^2).
                val = 2.0 * log2_n - 2.0 * lkm1 - math.log2(8.0 * math.pi * math.pi)
                if val > best:
                    best = val
        return best

    def log2_l1_lower(log2_n):
        """Lower bound on log2(E|S_n(I^mix)|) using Jensen across independent components."""
        best = -1e99
        for k in range(1, len(log2_Ns)):
            lk = log2_Ns[k]
            lkm1 = log2_Ns[k - 1]
            if log2_n <= lk - 2.0:
                # For 1 <= n <= N_k/4: E|S_n| >= w_k * p_inside * (2/pi) * (2*sqrt(2)/pi) * n
                # with p_inside >= 1 - N_k^{-10} >= 1/2 -> >= sqrt(2)/(2 pi^2 N_{k-1}) * n
                val = log2_n - lkm1 + math.log2(math.sqrt(2.0) / (2.0 * math.pi * math.pi))
                if val > best:
                    best = val
        return best

    # Dense grid in log2(log2(N)) from log2_N = 8 up to log2_Ns[-1]
    u_grid = np.linspace(math.log2(8.0), math.log2(log2_Ns[-1]), 2000)
    l_list = [2.0 ** float(u) for u in u_grid]
    for lk in log2_Ns[2:]:
        for delta in [-4.0, -2.0, -1.0, -0.01, 0.0, 0.01, 1.0, 2.0, 4.0]:
            if 8.0 <= lk + delta <= log2_Ns[-1]:
                l_list.append(lk + delta)
    l_list = sorted(set(l_list))

    min_log2_env_l2 = 1e99
    min_log2_env_l1 = 1e99
    min_l2_at = None
    min_l1_at = None
    for lN in l_list:
        log_4N = (lN + 2.0) * ln2
        log2_log4N = math.log2(log_4N)
        lMN = math.log2(delta1) + 0.5 * (lN + log2_log4N)

        lvN = log2_var_lower(lN)
        lvMN = log2_var_lower(lMN)
        ll1N = log2_l1_lower(lN)
        ll1MN = log2_l1_lower(lMN)

        env_l2 = max(
            lvMN - (0.5 * lN + 1.5 * log2_log4N),
            lvN - (0.25 * lN - 0.25 * log2_log4N),
        )
        env_l1 = max(
            ll1MN - (0.25 * lN + 0.75 * log2_log4N),
            ll1N - (0.125 * lN - 0.125 * log2_log4N),
        )
        if env_l2 < min_log2_env_l2:
            min_log2_env_l2 = env_l2
            min_l2_at = lN
        if env_l1 < min_log2_env_l1:
            min_log2_env_l1 = env_l1
            min_l1_at = lN

    # Exact resonance upper bounds at N = N_r for r = 2, 3
    resonances = {}
    for r in range(2, len(log2_Ns)):
        lr = log2_Ns[r]
        log_4N = (lr + 2.0) * ln2
        log2_log4N = math.log2(log_4N)
        lMN = math.log2(delta1) + 0.5 * (lr + log2_log4N)

        # Var(S_{N_r}(W)) = (lr + 1) / 128 exactly (since N_r is a power of 2)
        var_W = (lr + 1.0) / 128.0
        # k < r: exact asymptotic renewal variance w_k^2 / (2 sin^2(pi / N_k))
        var_prev = 0.0
        for k in range(1, r):
            Nk = 2.0 ** log2_Ns[k]
            sin_p = math.pi / Nk if log2_Ns[k] >= 20 else math.sin(math.pi / Nk)
            var_prev += (ws[k - 1] ** 2) / (2.0 * sin_p * sin_p)
        # k = r: <= w_r^2 * 4 N_r^2 * N_r^{-exp_L} (vanishingly small)
        var_self_ub = 0.0 if lr * (exp_L - 2) > 200 else (ws[r - 1] ** 2) * 4.0 * (2.0 ** (-(exp_L - 2) * lr))
        # k > r: <= sum_{k>r} w_k^2 * (1/2) N_r^2 <= 1/16
        var_next_ub = 1.0 / 16.0 if r + 1 < len(log2_Ns) else 0.0
        var_Nr_ub = var_W + var_prev + var_self_ub + var_next_ub

        lvMN = log2_var_lower(lMN)
        ll1MN = log2_l1_lower(lMN)
        superlin_log2 = lvMN - (0.5 * lr + 1.5 * log2_log4N)
        l1_log2 = ll1MN - (0.25 * lr + 0.75 * log2_log4N)

        resonances[f"N{r}"] = {
            "log2_N": lr,
            "var_N_upper": var_Nr_ub,
            "upper_bound_log2_over_32": lr / 32.0,
            "ratio_to_log2_over_32": var_Nr_ub / (lr / 32.0),
            "log2_superlin_ratio_at_MN": superlin_log2,
            "log2_l1_ratio_at_MN": l1_log2,
        }

    return {
        "log2_Ns": log2_Ns,
        "exp_L": exp_L,
        "max_abs_dev_from_1": max_abs_dev,
        "num_grid_pts": len(l_list),
        "min_env_l2_linear": 2.0 ** min_log2_env_l2,
        "min_env_l1_linear": 2.0 ** min_log2_env_l1,
        "min_l2_at_log2_N": min_l2_at,
        "min_l1_at_log2_N": min_l1_at,
        "resonances": resonances,
    }


def run_exp2b():
    rng = np.random.default_rng(20261206)
    N_mc, L_mc = 16, 8
    M_mc = N_mc * L_mc
    steps = 200000
    probs = np.array([2.0 / (2 * M_mc + 1)] * M_mc + [1.0 / (2 * M_mc + 1)])
    age = int(rng.choice(M_mc + 1, p=probs))
    phi = float(rng.uniform(0.0, 2.0 * math.pi))
    Z = np.empty(steps, dtype=np.float64)
    for t in range(steps):
        if age < M_mc:
            Z[t] = math.cos(2.0 * math.pi * age / N_mc + phi)
        else:
            Z[t] = 0.0
        if age < M_mc - 1:
            age += 1
        elif age == M_mc - 1:
            if rng.random() < 0.5:
                age = 0
                phi = float(rng.uniform(0.0, 2.0 * math.pi))
            else:
                age = M_mc
        else:
            age = 0
            phi = float(rng.uniform(0.0, 2.0 * math.pi))

    cs = np.concatenate([[0.0], np.cumsum(Z)])
    max_sn_abs = 0.0
    viol_2N = 0
    for lag in [1, 4, 8, 16, 32, 64, 128, 129, 256, 513, 1000]:
        diffs = np.abs(cs[lag:] - cs[:-lag])
        m_val = float(np.max(diffs))
        if m_val > max_sn_abs:
            max_sn_abs = m_val
        viol_2N += int(np.sum(diffs > 2.0 * N_mc + 1e-9))

    stride = 2 * M_mc
    idx = np.arange(0, steps - N_mc, stride)
    s4 = cs[idx + 4] - cs[idx]
    s16 = cs[idx + 16] - cs[idx]
    emp_v4 = float(np.mean(s4 ** 2))
    se_v4 = float(np.std(s4 ** 2, ddof=1) / math.sqrt(len(s4)))
    ex_v4 = exact_var_Z_renewal(4, N_mc, L_mc)

    emp_v16 = float(np.mean(s16 ** 2))
    se_v16 = float(np.std(s16 ** 2, ddof=1) / math.sqrt(len(s16)))
    ex_v16 = exact_var_Z_renewal(16, N_mc, L_mc)

    grid_exp3 = eval_Imix_grid([2, 16, 4096, 1 << 36], exp_L=4, delta1=1.0, max_exp2=36)
    grid_dexp = eval_Imix_doubly_exp(log2_Ns=[1.0, 2.0, 30.0, float(1 << 56)], exp_L=10, delta1=1.0)

    return {
        "mc_check": {
            "N": N_mc, "L": L_mc, "M": M_mc, "steps": steps,
            "max_abs_Sn": max_sn_abs, "bound_2N": 2 * N_mc, "violations_2N": viol_2N,
            "emp_var_4": emp_v4, "se_var_4": se_v4, "exact_var_4": ex_v4,
            "z_var_4": (emp_v4 - ex_v4) / se_v4,
            "emp_var_16": emp_v16, "se_var_16": se_v16, "exact_var_16": ex_v16,
            "z_var_16": (emp_v16 - ex_v16) / se_v16,
        },
        "grid_exp3_separation": grid_exp3,
        "grid_doubly_exp": grid_dexp,
    }


def run_exp3():
    martin_rows = []
    for R in [2, 4, 10, 32, 100, 316, 1000]:
        t = 1.0 / (R * R)
        M_cut = max(200000, 200 * R)
        s_tail = float(np.sum(1.0 / (np.arange(R + 1, M_cut + 1, dtype=np.float64) ** 2)))
        s_tail += 1.0 / (M_cut + 0.5)
        f_low = 0.5 * (1.0 / R + s_tail)
        f_high = 0.5 * (1.0 / R + 1.0 / (R * R) + s_tail)
        r_low = f_low / math.sqrt(t)
        r_high = f_high / math.sqrt(t)
        martin_rows.append({
            "R": R,
            "t": t,
            "ratio_low": r_low,
            "ratio_high": r_high,
            "err_low_over_sqrt_t": abs(r_low - 1.0) / math.sqrt(t),
            "err_high_over_sqrt_t": abs(r_high - 1.0) / math.sqrt(t),
        })

    P = 10.0
    cantor_rows = []
    for k in range(1, 6):
        log2_inv_ell = 2 ** (2 ** k)
        log2_inv_m = 2 ** k
        mod_prod = (2.0 ** (-log2_inv_m)) * log2_inv_ell
        log2_inv_ell_prev = 0 if k == 1 else (2 ** (2 ** (k - 1)))
        log2_N_k = 2 if k == 1 else (2 ** (k - 1))
        log2_inv_gk_ub = 1 + log2_inv_ell_prev + log2_N_k
        log2_inv_hk = log2_inv_ell / (2.0 * P)
        log2_gk_over_hk_lb = log2_inv_hk - log2_inv_gk_ub
        log10_ratio_defect = -0.5 * log2_inv_ell * math.log10(2.0)
        log2_of_log2_inv_filler_lb = 2 * log2_inv_ell_prev
        log2_inv_hk100 = 100.0 * log2_inv_hk
        cantor_rows.append({
            "k": k,
            "log2_inv_ell_k": log2_inv_ell,
            "log2_inv_m_k": log2_inv_m,
            "m_k_times_log2_inv_ell_k": mod_prod,
            "log2_inv_gk_upper": log2_inv_gk_ub,
            "log2_inv_hk_P10": log2_inv_hk,
            "log2_gk_over_hk_lower": log2_gk_over_hk_lb,
            "log10_ratio_defect_upper": log10_ratio_defect,
            "log2_inv_hk_pow_100": log2_inv_hk100,
            "filler_double_log2_lower": log2_of_log2_inv_filler_lb,
        })

    return {
        "exp3a_martin": martin_rows,
        "exp3b_cantor_de": cantor_rows,
    }


if __name__ == "__main__":
    res = {
        "exp2a": run_exp2a(),
        "exp2b": run_exp2b(),
        "exp3": run_exp3(),
    }
    with open("data/exp2_exp3_obstructions.json", "w") as f:
        json.dump(res, f, indent=2)
    e2a = res["exp2a"]
    print("Exp2A: stat_err=%.2e, lam2=%.6f, tv@1000=%.3e, tv@3000=%.3e, tv@5000=%.3e" % (
        e2a["stat_err"], e2a["lambda2_mod"], e2a["tv_at_1000"], e2a["tv_at_3000"], e2a["tv_at_5000"]))
    mc = res["exp2b"]["mc_check"]
    print("Exp2B MC: max|S_n|=%.4f (<=%d, viol=%d), var4=%.4f vs %.4f (z=%.2f), var16=%.4f vs %.4f (z=%.2f)" % (
        mc["max_abs_Sn"], mc["bound_2N"], mc["violations_2N"],
        mc["emp_var_4"], mc["exact_var_4"], mc["z_var_4"],
        mc["emp_var_16"], mc["exact_var_16"], mc["z_var_16"]))
    ig = res["exp2b"]["grid_exp3_separation"]
    print("Exp2B grid_exp3_separation: max_dev=%.4f, min_log=%.4f, min_l2_old=%.4f, min_l2_new=%.4e, min_l1_new=%.4e" % (
        ig["max_abs_dev_from_1"], ig["min_log_floor_ratio"],
        ig["min_l2_env_old"], ig["min_l2_env_new"], ig["min_l1_env_new"]))
    for k, v in ig["resonances"].items():
        print("  Res %s: var_N=%.4f (<%.4f), var_N/4=%.3e, var_MN=%.3e, superlin=%.3e, l1=%.3e" % (
            k, v["var_N"], v["upper_bound_log2_over_32"], v["var_N_over_4"],
            v["var_MN"], v["superlin_ratio_at_MN"], v["l1_ratio_at_MN"]))
    dg = res["exp2b"]["grid_doubly_exp"]
    print("Exp2B grid_doubly_exp: max_dev=%.4f, min_env_l2=%.4f (at log2N=%.2f), min_env_l1=%.4f (at log2N=%.2f)" % (
        dg["max_abs_dev_from_1"], dg["min_env_l2_linear"], dg["min_l2_at_log2_N"],
        dg["min_env_l1_linear"], dg["min_l1_at_log2_N"]))
    for k, v in dg["resonances"].items():
        print("  Res %s (log2N=%.3e): var_N_ub=%.3e (<%.3e, ratio=%.3f), log2_superlin=%.3e, log2_l1=%.3e" % (
            k, v["log2_N"], v["var_N_upper"], v["upper_bound_log2_over_32"],
            v["ratio_to_log2_over_32"], v["log2_superlin_ratio_at_MN"], v["log2_l1_ratio_at_MN"]))
    print("Exp3A Martin @ R=1000 (t=1e-6): ratio in [%.6f, %.6f]" % (
        res["exp3"]["exp3a_martin"][-1]["ratio_low"], res["exp3"]["exp3a_martin"][-1]["ratio_high"]))
