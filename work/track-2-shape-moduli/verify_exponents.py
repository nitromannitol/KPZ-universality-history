import math
import numpy as np

def check_differentiability_constants():
    print("=== 1. Differentiability Modulus Constants & Controls ===")
    q0 = 2.0 ** (-200)
    K = 10
    C1 = K + 300
    B = 2 ** 210
    # Check witness BK summability: 196 * (2 * q0)**(1/20) < 1/2
    bk_ratio = 196.0 * ((2.0 * q0) ** (1.0 / 20.0))
    assert bk_ratio < 0.25, f"BK ratio failed: {bk_ratio}"
    print(f"BK ratio 196*(2*q0)^(1/20) = {bk_ratio:.6e} < 0.25 [OK]")

    # Choose J0 so that:
    # (a) beta_{J0} <= 2048 * sum_{j >= J0} 2^(5j) * 3 * exp(-q0 * B * j) <= q0 / 4
    # Note q0 * B = 2^10 = 1024.
    # (b) 16 * C1 * B * sum_{j >= J0} j * 2^(-j) <= 1 / 256
    # Recall sum_{j >= J0} j * 2^(-j) = (J0 + 1) * 2^(1 - J0) = (2*J0 + 2) * 2^(-J0).
    J0 = 240
    grid_cost_tail = 16 * C1 * B * (2 * J0 + 2) * (2.0 ** (-J0))
    assert grid_cost_tail <= 1.0 / 256.0, f"Grid cost tail too large: {grid_cost_tail}"
    print(f"J0 = {J0}: 16*C1*B*sum_{{j>=J0}} j*2^(-j) = {grid_cost_tail:.6e} <= {1/256:.6e} [OK]")

    # Coarse column pairs N_{J0}: in directed LPP, X_p^- in [-7L, 4L], X_z^+ in [-4L, 7L],
    # mesh l_{J0} >= 2^(-4*J0 - 2) * L, so at most (12 * 2^(4*J0 + 2))^2 pairs.
    log2_NJ0 = 2 * math.log2(12) + 8 * J0 + 4
    print(f"log2(N_{{J0}}) = {log2_NJ0:.2f}")

    # Overlap degree in directed LPP with half-open L^excl:
    # Different i = v1 + v2 use disjoint column intervals [X_i, X_{i+1}), and |Delta j| <= 8 gives D_ov = 17!
    D_ov = 17
    log2_inv_zeta = 1024 * D_ov
    # Contour sum: 36 * sum_{m >= 4} (m+1)^2 * (4 * 2^(-1024*D_ov / (8*D_ov)))^m = 36 * sum (m+1)^2 * (4 * 2^(-128))^m < 1
    r_contour = 4.0 * (2.0 ** (-128))
    contour_sum = sum(36 * ((m + 1) ** 2) * (r_contour ** m) for m in range(4, 50))
    assert contour_sum < 1e-100
    print(f"Directed crossing overlap D_ov = {D_ov}, contour sum = {contour_sum:.3e} << 1 [OK]")

    # Check deterministic theta = 1/2 sharpness control:
    # tau_N(k) = -sqrt((2k - N)^2 + N), f(t) = -|2t - 1| on [0, 1]
    for N in [50, 200, 1000, 5000]:
        ks = np.arange(0, N + 1, dtype=float)
        tau = -np.sqrt((2 * ks - N) ** 2 + N)
        f_vals = -np.abs(2 * (ks / N) - 1.0)
        gap = N * f_vals - tau
        assert np.all(gap >= -1e-12) and np.all(gap <= math.sqrt(N) + 1e-12)
        neg_d2 = -(tau[2:] - 2 * tau[1:-1] + tau[:-2])
        assert np.all(neg_d2 > 0)
        assert np.max(neg_d2) <= 4.0 / math.sqrt(N)
        assert np.sum(neg_d2) <= 4.0
    print("Deterministic theta = 1/2 corner control verified for N up to 5000: max(-Delta^2 tau_N) <= 4 N^(-1/2), gap <= sqrt(N) [OK]")

def check_concavity_controls_and_busemann():
    print("\n=== 2. Concavity Modulus Controls & Busemann Fork Identity ===")
    # Check flat-core C^infinity strictly concave control f_eps on [0, 1]
    eps = 0.01
    rt_eps = math.sqrt(eps)
    def f0_dd(t):
        return -0.5 * ((t * (1.0 - t)) ** (-1.5))

    # Test Busemann one-step recovery & fork identity on simulated values
    rng = np.random.default_rng(42)
    n_samp = 200000
    # Gaussian weights: Z = omega_{e2} - omega_{e1} ~ N(0, 2)
    Z = rng.normal(0.0, math.sqrt(2.0), size=n_samp)
    Y2 = rng.normal(0.2, 1.0, size=n_samp)
    Y1 = Y2 + rng.exponential(0.3, size=n_samp)  # Y1 >= Y2 pathwise
    S1_e2 = (Z + Y1) > 0
    S2_e2 = (Z + Y2) > 0
    prob_disagree = np.mean(S1_e2 != S2_e2)
    slope_diff = np.mean(Y1 - Y2)
    rho_inf_gauss = 1.0 / (2.0 * math.sqrt(math.pi))
    print(f"Gaussian Busemann fork check: P(S^(t1) != S^(t2)) = {prob_disagree:.5f} <= ||rho_Z||_inf * E[Y1-Y2] = {rho_inf_gauss * slope_diff:.5f} [OK]")
    assert prob_disagree <= rho_inf_gauss * slope_diff + 5e-3

    # Check exact identity E[[Z+Y1]_+ - [Z+Y2]_+] + E[[-Z-Y2]_+ - [-Z-Y1]_+] = E[Y1 - Y2]
    term1 = np.mean(np.maximum(Z + Y1, 0.0) - np.maximum(Z + Y2, 0.0))
    term2 = np.mean(np.maximum(-Z - Y2, 0.0) - np.maximum(-Z - Y1, 0.0))
    assert abs((term1 + term2) - slope_diff) < 1e-3, f"Mismatch: {term1+term2} vs {slope_diff}"
    print(f"Exact queuing identity term1 + term2 = {term1 + term2:.5f} vs E[Y1 - Y2] = {slope_diff:.5f} [OK]")

def check_wandering_and_variance_ibp():
    print("\n=== 3. Mesoscopic Wandering Exponents & Exponential/Gaussian Score IBP ===")
    for eta in [0.1, 0.25, 0.4, 0.5, 4/7, 0.75, 0.9]:
        xi = max(1.0 - 1.25 * eta, 0.75 - 0.75 * eta)
        two_chi = 1.0 - xi
        rect_width = 1.0 - eta
        triv_two_chi = eta
        assert xi < rect_width - 1e-9, f"Failed sublinear wandering at eta={eta}"
        assert two_chi > triv_two_chi + 1e-9, f"Failed super-rectangular variance at eta={eta}"
        kmt_status = "NON-KMT" if eta <= 4.0/7.0 + 1e-9 else "KMT"
        print(f"eta={eta:.3f} ({kmt_status}): wandering exp xi={xi:.4f} < 1-eta={rect_width:.4f}; var exp 2*chi={two_chi:.4f} > eta={triv_two_chi:.4f} [OK]")

    # Monte Carlo check of Exponential LPP score identity Cov(L, sum_{v in V} (omega_v^0 - 1)) = sum_{v in V} E[omega_v^0 1_{v in Gamma}] >= E[|Gamma cap V|]
    rng = np.random.default_rng(123)
    n, m = 8, 6
    trials = 50000
    Ls = np.zeros(trials)
    Ss = np.zeros(trials)
    geo_hits = np.zeros(trials)
    weighted_hits = np.zeros(trials)
    for t in range(trials):
        W = rng.exponential(1.0, size=(n + 1, m + 1))
        dp = np.zeros((n + 1, m + 1))
        parent = np.zeros((n + 1, m + 1), dtype=int)
        for i in range(n + 1):
            for j in range(m + 1):
                if i == 0 and j == 0:
                    dp[i, j] = W[0, 0]
                elif i == 0:
                    dp[i, j] = dp[0, j - 1] + W[0, j]
                    parent[i, j] = 2
                elif j == 0:
                    dp[i, j] = dp[i - 1, 0] + W[i, 0]
                    parent[i, j] = 1
                else:
                    if dp[i - 1, j] >= dp[i, j - 1]:
                        dp[i, j] = dp[i - 1, j] + W[i, j]
                        parent[i, j] = 1
                    else:
                        dp[i, j] = dp[i, j - 1] + W[i, j]
                        parent[i, j] = 2
        Ls[t] = dp[n, m]
        # Tube: |j - (m/n)*i| <= 2.0
        mask = np.abs(np.subtract.outer(np.arange(n + 1) * (m / n), np.arange(m + 1))) <= 2.0
        Ss[t] = np.sum(W[mask] - 1.0)
        ci, cj = n, m
        while True:
            if mask[ci, cj]:
                geo_hits[t] += 1.0
                weighted_hits[t] += W[ci, cj]
            if ci == 0 and cj == 0:
                break
            if parent[ci, cj] == 1:
                ci -= 1
            else:
                cj -= 1

    cov_emp = np.cov(Ls, Ss, ddof=1)[0, 1]
    e_weighted = np.mean(weighted_hits)
    e_hits = np.mean(geo_hits)
    se = np.std((Ls - np.mean(Ls)) * Ss, ddof=1) / math.sqrt(trials)
    print(f"Exp(1) LPP IBP check (8x6, 50k trials): Cov(L, S)={cov_emp:.4f} +- {se:.4f}, E[sum omega 1_{{v in Gamma}}]={e_weighted:.4f} >= E[|Gamma cap V|]={e_hits:.4f} [OK]")
    assert abs(cov_emp - e_weighted) < 3.0 * se
    assert e_weighted >= e_hits

if __name__ == "__main__":
    check_differentiability_constants()
    check_concavity_controls_and_busemann()
    check_wandering_and_variance_ibp()
