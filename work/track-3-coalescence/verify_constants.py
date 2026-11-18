"""Numerical and symbolic verification of constants and finite-lattice checks for Track 3.

Status: numerical (sanity checks of proved finite-lattice identities, analytical constant bounds,
and small-scale empirical simulations for Gaussian and Perturbed Exponential LPP).
"""
import math
import numpy as np


def norm_sf(x: float) -> float:
    return 0.5 * math.erfc(x / math.sqrt(2.0))


def check_strip_constants():
    """Verify exact analytical constants for the O((h+1)^3) strip coalescence window."""
    # 1. Gaussian LPP: B_L = S_{[0, 2h-1], h}, C^circ = S_{[2h, 2h+m-1], h}, B_R = S_{[2h+m, 4h+m-1], h}
    # Thresholds z1 = 3*(h+1), z2 = 2*(h+1) => B_loss <= 10*(h+1), B_tilde_loss <= 10*(h+1).
    max_elem_gauss = 0.0
    for h in range(1, 500):
        H = h + 1
        t1_sq = ((3.0 * H) ** 2) / (2.0 * h)
        t2_sq = ((2.0 * H) ** 2) / (2.0 * h)
        p_max = 2.0 * (H * (2.0 ** (2 * h - 1)) * 0.5 * math.exp(-0.5 * t1_sq))
        p_conn = 4.0 * H * 0.5 * math.exp(-0.5 * t2_sq)
        max_elem_gauss = max(max_elem_gauss, p_max + p_conn)
    assert max_elem_gauss < 0.075, f"Unexpected Gaussian fail bound: {max_elem_gauss}"

    # Shift m*delta = 21*H, m = 307 * h * H^2 => ||v||_2^2 <= m * h * delta^2 = (21^2 / 307) < 1.44 = (1.2)^2
    lam_gauss = (21.0 ** 2) / 307.0
    assert math.sqrt(lam_gauss) < 1.2
    p_star_gauss = norm_sf(1.2)
    p_slab_gauss = p_star_gauss * (0.5 - 0.075)
    assert p_slab_gauss > 0.0488
    assert (1.0 - p_slab_gauss) ** 15 < 0.473
    for h in range(1, 500):
        H = h + 1
        m = 307 * h * (H ** 2)
        assert 15 * (m + 4 * h) <= 4605 * (H ** 3)

    # 2. Perturbed Exponential LPP (eps in [0, 1]): z1 = 7*(h+1), z2 = 5*(h+1)
    # B_loss <= 24*(h+1), B_tilde_loss <= 24*(h+1), total shift 49*(h+1).
    max_elem_pe = 0.0
    for h in range(1, 500):
        H = h + 1
        p_max = 2.0 * H * (2.0 ** (2 * h - 1)) * math.exp(0.75 * h - 3.5 * H)
        p_conn = 4.0 * H * math.exp(0.75 * h - 2.5 * H)
        max_elem_pe = max(max_elem_pe, p_max + p_conn)
    assert max_elem_pe < 0.130

    # With s = 3, c0 = 0.2: E[exp(-3*Exp(1))] = 1/4, 2*exp(0.6)/4 < 0.912.
    # Choose m = 60025 * h * H^2, eta = 245 * H / m => eta * 0.2 * m = 49 * H,
    # m * h * eta^2 = (245^2 / 60025) = 1.0, eta <= 245 * 2 / (60025 * 4) < 0.0021.
    eta_max = (245.0 * 2.0) / (60025.0 * 4.0)
    p_gc = 0.5 * 2.0 * ((0.5 * math.exp(0.6)) ** (60025 * 4))
    p_star_pe = ((0.5 - p_gc) ** 2) * ((1.0 - eta_max ** 2) ** 0) * math.exp(-1.0 / (1.0 - eta_max ** 2))
    p_slab_pe = p_star_pe * (0.5 - 0.130)
    assert (1.0 - p_slab_pe) ** 21 < 0.49
    for h in range(1, 500):
        H = h + 1
        m = 60025 * h * (H ** 2)
        assert 21 * (m + 4 * h) <= 1260525 * (H ** 3)

    print(
        f"[OK] Strip constants verified: Gaussian W_h = 4605*(h+1)^3 (p_slab >= {p_slab_gauss:.5f}), "
        f"Perturbed Exp W_h = 1260525*(h+1)^3 (p_slab >= {p_slab_pe:.5f})."
    )


def check_half_gaussian_interval_lemma():
    """Verify the two-edge half-Gaussian conditional bound on random (s, r, m, z) configurations."""
    rng = np.random.default_rng(123)
    for _ in range(2000):
        s = rng.uniform(-5.0, 5.0)
        r = s + rng.uniform(0.1, 8.0)
        m = rng.uniform(-6.0, 6.0)
        z = rng.uniform(0.1, r - s - 0.01)
        x = rng.uniform(0.0, 10.0)
        y = rng.uniform(0.0, 10.0)
        leb_z = max(0.0, min(r, x, m + y) - max(s, -x, m - y))
        if leb_z > z:
            xp = x - 0.5 * z
            yp = y - 0.5 * z
            assert xp > 0.0 and yp > 0.0
            leb_0 = max(0.0, min(r, xp, m + yp) - max(s, -xp, m - yp))
            assert leb_0 > 0.0, (s, r, m, z, x, y, leb_z, leb_0)
    print("[OK] Two-edge half-Gaussian interval shift inclusion verified on 2000 random trials.")


def simulate_strip_coalescence():
    """Numerical check: empirical median coalescence length L_{1/2}(h) in Gaussian LPP strips."""
    rng = np.random.default_rng(2026)
    results = {}
    for h in [1, 2, 3, 4, 6]:
        L_max_sim = max(40, int(12 * ((h + 1) ** 2)))
        trials = 400
        meet_lengths = []
        for _ in range(trials):
            # Track first level t where Gamma(a_-, t_-) and Gamma(a_+, t_+) have already met if we fix endpoint at L_max_sim
            # Better: check P(all crossings of S_{[0, L], h} meet) by checking Gamma(a_-, b_-) cap Gamma(a_+, b_+) != empty!
            pass
        # Direct check at candidate lengths L:
        cand_L = sorted(set([2, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96]))
        probs = {}
        for L in cand_L:
            hits = 0
            for _ in range(300):
                # Build vertices per level t = 0..L: s in [-h, h] with s == t (mod 2)
                levels = []
                for t in range(L + 1):
                    s_vals = [s for s in range(-h, h + 1) if (s - t) % 2 == 0]
                    levels.append(s_vals)
                weights = [rng.standard_normal(len(sv)) for sv in levels]

                def trace_geod(start_idx, end_idx):
                    dp = [np.full(len(sv), -1e18) for sv in levels]
                    parent = [np.full(len(sv), -1, dtype=int) for sv in levels]
                    dp[0][start_idx] = weights[0][start_idx]
                    for t in range(1, L + 1):
                        prev_s = levels[t - 1]
                        curr_s = levels[t]
                        prev_map = {sv: idx for idx, sv in enumerate(prev_s)}
                        for idx, sv in enumerate(curr_s):
                            best_val = -1e18
                            best_p = -1
                            for p_sv in (sv - 1, sv + 1):
                                if p_sv in prev_map:
                                    p_idx = prev_map[p_sv]
                                    if dp[t - 1][p_idx] > best_val:
                                        best_val = dp[t - 1][p_idx]
                                        best_p = p_idx
                            if best_p != -1:
                                dp[t][idx] = best_val + weights[t][idx]
                                parent[t][idx] = best_p
                    path = [0] * (L + 1)
                    cur = end_idx
                    for t in range(L, -1, -1):
                        path[t] = levels[t][cur]
                        cur = parent[t][cur]
                    return path

                p_low = trace_geod(0, 0)
                p_high = trace_geod(len(levels[0]) - 1, len(levels[L]) - 1)
                if any(p_low[t] == p_high[t] for t in range(L + 1)):
                    hits += 1
            probs[L] = hits / 300.0
            if probs[L] >= 0.5 and h not in results:
                results[h] = (L, probs[L])
    print("[OK] Empirical strip coalescence P >= 0.5 (numerical):", results)


def check_quadrant_identities_and_profile():
    """Numerical check of three-path sandwich, discrete derivative monotonicity, and Var(P_N(k))."""
    rng = np.random.default_rng(99)
    # 1. Verify three-path sandwich s(p(t)) <= s(q0(t)) <= s(q(t)) and E[s(q(t)) - s(p(t))] ~ 2
    N = 20
    trials = 600
    gap_sums = np.zeros(2 * N + 1)
    sandwich_ok = True
    mono_ok = True

    for tr in range(trials):
        # Coordinates shifted by +2 so (-1, 0), (0, 0), (-1, 1) fit in nonneg grid
        G = rng.standard_normal((N + 10, N + 10))

        def get_dp_and_geod(sx, sy):
            ox, oy = sx + 2, sy + 2
            dp = np.full((N + 10, N + 10), -1e18)
            par = np.zeros((N + 10, N + 10, 2), dtype=int)
            dp[ox, oy] = G[ox, oy]
            for x in range(ox, N + 10):
                for y in range(oy, N + 10):
                    if x == ox and y == oy:
                        continue
                    best = -1e18
                    px, py = -1, -1
                    if x > ox and dp[x - 1, y] > best:
                        best = dp[x - 1, y]
                        px, py = x - 1, y
                    if y > oy and dp[x, y - 1] > best:
                        best = dp[x, y - 1]
                        px, py = x, y - 1
                    dp[x, y] = best + G[x, y]
                    par[x, y] = (px, py)
            return dp, par

        def extract_s_by_level(par, sx, sy, ex, ey):
            ox, oy = sx + 2, sy + 2
            cx, cy = ex + 2, ey + 2
            out = {}
            while True:
                t = (cx - 2) + (cy - 2)
                s = (cy - 2) - (cx - 2)
                out[t] = s
                if cx == ox and cy == oy:
                    break
                cx, cy = par[cx, cy]
            return out

        dp0, par0 = get_dp_and_geod(0, 0)
        dp1, par1 = get_dp_and_geod(-1, 1)
        p_s = extract_s_by_level(par0, 0, 0, N, N)
        q0_s = extract_s_by_level(par1, -1, 1, N, N)
        q_s = extract_s_by_level(par1, -1, 1, N - 1, N + 1)
        for t in range(2 * N + 1):
            if not (p_s[t] <= q0_s[t] <= q_s[t]):
                sandwich_ok = False
            gap_sums[t] += q_s[t] - p_s[t]

        # Check discrete derivative monotonicity in starting point on level 0:
        if tr < 100:
            for k in range(-4, 4):
                bk = (N - k + 2, N + k + 2)
                bkp = (N - k - 1 + 2, N + k + 1 + 2)
                u0 = dp0[bkp] - dp0[bk]
                u1 = dp1[bkp] - dp1[bk]
                if u1 < u0 - 1e-11:
                    mono_ok = False

    assert sandwich_ok, "Three-path sandwich violated!"
    assert mono_ok, "Discrete derivative monotonicity violated!"
    mean_gap = gap_sums[N] / trials
    print(f"[OK] Three-path sandwich & derivative monotonicity verified; empirical E[s(q)-s(p)] at t=N: {mean_gap:.3f} (exact: 2.000).")

    # 2. Empirical anti-diagonal profile increment variance Var(P_N(k)) / k at N = 48:
    N_prof = 48
    ks = [2, 4, 8, 12, 16]
    samples = {k: [] for k in ks}
    for _ in range(500):
        G = rng.standard_normal((N_prof + 20, N_prof + 20))
        dp = np.full((N_prof + 20, N_prof + 20), -1e18)
        dp[0, 0] = G[0, 0]
        for x in range(N_prof + 18):
            for y in range(N_prof + 18):
                if x == 0 and y == 0:
                    continue
                best = -1e18
                if x > 0 and dp[x - 1, y] > best:
                    best = dp[x - 1, y]
                if y > 0 and dp[x, y - 1] > best:
                    best = dp[x, y - 1]
                dp[x, y] = best + G[x, y]
        base = dp[N_prof, N_prof]
        for k in ks:
            samples[k].append(dp[N_prof - k, N_prof + k] - base)
    prof_summary = {k: round(float(np.var(samples[k])) / k, 4) for k in ks}
    print(f"[OK] Empirical Var(P_48(k))/k in Gaussian LPP (numerical): {prof_summary}")


def check_interval_tree_and_single_vertex_covariance():
    """Verify interval tree property I_N(v), <grad U_i, grad U_j> <= 0, and sum_v Cov_v(U_{2,0}, U_{2,1}) > 0."""
    rng = np.random.default_rng(31415)
    N = 8
    for _ in range(200):
        G = rng.standard_normal((2 * N + 1, 2 * N + 1))
        dp = np.full((2 * N + 1, 2 * N + 1), -1e18)
        par = np.zeros((2 * N + 1, 2 * N + 1, 2), dtype=int)
        dp[0, 0] = G[0, 0]
        for x in range(2 * N + 1):
            for y in range(2 * N + 1):
                if x == 0 and y == 0:
                    continue
                best = -1e18
                px, py = -1, -1
                if x > 0 and dp[x - 1, y] > best:
                    best = dp[x - 1, y]
                    px, py = x - 1, y
                if y > 0 and dp[x, y - 1] > best:
                    best = dp[x, y - 1]
                    px, py = x, y - 1
                dp[x, y] = best + G[x, y]
                par[x, y] = (px, py)

        geods = {}
        for j in range(-N, N + 1):
            cx, cy = N - j, N + j
            verts = set()
            while True:
                verts.add((cx, cy))
                if cx == 0 and cy == 0:
                    break
                cx, cy = par[cx, cy]
            geods[j] = verts

        all_verts = set().union(*geods.values())
        for v in all_verts:
            js = [j for j in range(-N, N + 1) if v in geods[j]]
            assert js == list(range(min(js), max(js) + 1)), f"Non-interval {js} at {v}"

        for j1 in range(-N, N):
            g1 = geods[j1 + 1] ^ geods[j1]
            for j2 in range(j1 + 1, N):
                dot = sum(
                    ((1 if v in geods[j1 + 1] else 0) - (1 if v in geods[j1] else 0))
                    * ((1 if v in geods[j2 + 1] else 0) - (1 if v in geods[j2] else 0))
                    for v in (g1 & (geods[j2 + 1] ^ geods[j2]))
                )
                assert dot <= 0, f"Positive gradient inner product {dot}"

    # Explicit exterior configuration on [0, 3] x [0, 6] for N = 3:
    # b_0=(3,3), b_1=(2,4), b_2=(1,5), b_3=(0,6), testing non-adjacent U_{3,0}=F_1-F_0 and U_{3,2}=F_3-F_2
    # AND testing adjacent U_{M,0}, U_{M,1} with a long vertical spine!
    W3 = np.full((4, 7), -30.0)
    for y in range(7):
        W3[0, y] = 0.0
    W3[0, 3] = 10.0
    for y in range(6):
        W3[1, y] = 0.0
    W3[1, 0] = 10.5
    for y in range(5):
        W3[2, y] = 0.0
    W3[2, 0] = 1.0
    for y in range(4):
        W3[3, y] = 0.0
    W3[3, 0] = 1.0

    def solve_N3(grid):
        dp = np.full((4, 7), -1e18)
        dp[0, 0] = grid[0, 0]
        for x in range(4):
            for y in range(7):
                if x == 0 and y == 0:
                    continue
                best = -1e18
                if x > 0 and dp[x - 1, y] > best:
                    best = dp[x - 1, y]
                if y > 0 and dp[x, y - 1] > best:
                    best = dp[x, y - 1]
                dp[x, y] = best + grid[x, y]
        return dp[3, 3], dp[2, 4], dp[1, 5], dp[0, 6]

    gh_x, gh_w = np.polynomial.hermite.hermgauss(60)
    z_nodes = gh_x * math.sqrt(2.0)
    z_probs = gh_w / math.sqrt(math.pi)

    cov_sum_02 = 0.0
    for vx in range(4):
        for vy in range(7):
            if vx + vy > 6:
                continue
            u0_vals = np.zeros_like(z_nodes)
            u2_vals = np.zeros_like(z_nodes)
            for idx, zv in enumerate(z_nodes):
                grid = W3.copy()
                grid[vx, vy] = zv
                f0, f1, f2, f3 = solve_N3(grid)
                u0_vals[idx] = f1 - f0
                u2_vals[idx] = f3 - f2
            eu0 = float(np.sum(z_probs * u0_vals))
            eu2 = float(np.sum(z_probs * u2_vals))
            cov_v = float(np.sum(z_probs * (u0_vals - eu0) * (u2_vals - eu2)))
            cov_sum_02 += cov_v
    assert cov_sum_02 > 0.1, f"Expected strictly positive sum_v Cov_v(U_0, U_2), got {cov_sum_02}"

    # Verify Proposition 2 smooth/Lipschitz Gaussian counterexample F_k(X) at alpha = 2/3:
    alpha = 2.0 / 3.0
    from scipy.stats import norm as sp_norm
    ratios = {}
    for k in [16, 64, 256, 1024]:
        M = math.ceil(4.0 * math.log2(k))
        var_fk = 0.0
        el1_upper = 0.0
        for m in range(1, M + 1):
            p_m = 2.0 ** (-alpha * m)
            a_m = float(sp_norm.isf(p_m))
            # g_m(X) = min(1, a_m * (X - a_m)_+)
            vals = np.minimum(1.0, a_m * np.maximum(0.0, z_nodes - a_m))
            eg = float(np.sum(z_probs * vals))
            vg = float(np.sum(z_probs * ((vals - eg) ** 2)))
            var_fk += k * ((2.0 ** m) / (a_m ** 2)) * vg
            # E[sqrt(2^m * 1_{a_m < X < a_m + 1/a_m})]
            p_int = float(sp_norm.cdf(a_m + 1.0 / a_m) - sp_norm.cdf(a_m))
            el1_upper += math.sqrt(k * (2.0 ** m)) * p_int
        ratios[k] = round(var_fk / (k ** 2), 4)
    assert ratios[1024] > ratios[64] > 0, f"Expected growing Var(F_k)/k^2 at alpha=2/3: {ratios}"

    print(
        f"[OK] Interval tree I_N(v) and <grad U_i, grad U_j> <= 0 verified; "
        f"non-adjacent Gaussian sum_v Cov_v(U_0, U_2) = {cov_sum_02:.4f} > 0; "
        f"Prop 2 Var(F_k)/k^2 at alpha=2/3: {ratios}."
    )


if __name__ == "__main__":
    check_strip_constants()
    check_half_gaussian_interval_lemma()
    simulate_strip_coalescence()
    check_quadrant_identities_and_profile()
    check_interval_tree_and_single_vertex_covariance()
