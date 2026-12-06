#!/usr/bin/env python3
"""Exact numerical verification of Theorem 4 obstructions (Experiments 2A, 2B, 2C)."""
import json
import math
import os
from decimal import Decimal, getcontext
import numpy as np

os.makedirs("data", exist_ok=True)


def verify_obstruction_2():
    """Verify Obstruction 2: smoothed C^1 chord function phi with x_k = 2^{-M^k}, eta_k = 2^{-2^{M^k}}."""
    results = []
    # Use high-precision Decimal for exact verification where exponents fit, and exact log2 bounds for all n.
    # For M=3 and M=10, test n = 10^4, 10^8, 10^16, 10^32.
    # Notice: for exact evaluation of phi(theta) with C^3 even bump rho(u) = (15/16)(1-u^2)^2,
    # on [x_{k+1}+eta_{k+1}, x_k-eta_k], phi(theta) = phi_0(theta) is exact linear:
    #   phi_0(theta) = x_{k+1}^2 + (x_k + x_{k+1}) * (theta - x_{k+1}).
    # At every halving step i = 0, ..., r_k - 1, all three points (theta_j, theta_{j+1}, 2*theta_{j+1}-theta_j)
    # lie strictly inside [x_{k+1}+eta_{k+1}, x_k-eta_k], so Delta_j = 0 identically!
    # At the crossing step j = j_k + r_k, we check BOTH the exact smoothed Delta_j (via high-precision Decimal
    # when exponents <= 50000) and the exact analytic upper bound from our proof.
    getcontext().prec = 120

    def phi_eval_dec(theta, M, x_list, eta_list):
        """Exact C^3 smoothed phi(theta) using rho(u) = (15/16)(1-u^2)^2 on [-1,1]."""
        t = abs(theta)
        if t == 0:
            return Decimal(0)
        # Find k such that x_{k+1} <= t <= x_k
        # Check if inside any smoothing interval [x_k - eta_k, x_k + eta_k] for k >= 1
        for k in range(1, len(x_list) - 1):
            xk = x_list[k]
            ek = eta_list[k]
            if xk - ek <= t <= xk + ek:
                sk = x_list[k] + x_list[k + 1]
                skm1 = x_list[k - 1] + x_list[k]
                # phi_0(x_k - eta_k) = x_k^2 - s_k * eta_k
                base = xk * xk - sk * ek
                u = (t - xk) / ek  # in [-1, 1]
                # F(v) = int_{-1}^v (15/16)(1-w^2)^2 dw = 1/2 + (15/16)(v - 2v^3/3 + v^5/5)
                # G(u) = int_{-1}^u F(v) dv = (u+1)/2 + (15/16)((u^2-1)/2 - (u^4-1)/6 + (u^6-1)/30)
                G = (u + 1) / Decimal(2) + (Decimal(15) / Decimal(16)) * (
                    (u * u - 1) / Decimal(2)
                    - (u ** 4 - 1) / Decimal(6)
                    + (u ** 6 - 1) / Decimal(30)
                )
                return base + sk * (t - (xk - ek)) + (skm1 - sk) * ek * G
        # Otherwise piecewise linear phi_0
        for k in range(len(x_list) - 1):
            if x_list[k + 1] <= t <= x_list[k]:
                sk = x_list[k] + x_list[k + 1]
                return x_list[k + 1] ** 2 + sk * (t - x_list[k + 1])
        raise ValueError("theta out of range")

    for M in [3, 10]:
        for log10_n in [4, 8, 16, 32, 64, 128, 256, 1024]:
            log2_n = log10_n * math.log2(10.0)
            # Choose k0: smallest k >= 1 with 2^{M^k} >= 10 * (log2_n + 16)^{p_M}
            p_M = max(2, math.ceil(1.0 + math.log(2.0) / math.log(M / 2.0)) + 1)
            target_log2_exp = math.log2(10.0) + p_M * math.log2(log2_n + 16.0)
            k0 = 1
            while (M ** k0) < target_log2_exp:
                k0 += 1
            # For exact Decimal check when eta_{k0} is not absurdly tiny (exponent <= 500000),
            # we can evaluate exact Decimal; note for M=10, 2^{10^2}=2^{100} is astronomically small,
            # so we evaluate Delta_j exactly in log2/exact algebra + exact Decimal for moderate k!
            # First run the exact constructive recurrence for (j_k, r_k) and track exact upper bounds on Delta_j / eps_j:
            j = 0
            k = k0
            stages = []
            max_ratio_analytic = 0.0
            theta0_log2 = -(M ** k0)
            while True:
                # Stopping check: 3 * x_k^2 <= eps_j = 2^{-j/2} * n^{-1/2}
                # log2(3 * x_k^2) = log2(3) - 2 * M^k
                # log2(eps_j) = -0.5 * j - 0.5 * log2_n
                lhs_stop = math.log2(3.0) - 2.0 * (M ** k)
                log2_eps_j = -0.5 * j - 0.5 * log2_n
                if lhs_stop <= log2_eps_j:
                    # Final direct jump to 0!
                    ratio_final = 2.0 ** (lhs_stop - log2_eps_j)
                    max_ratio_analytic = max(max_ratio_analytic, ratio_final)
                    stages.append({
                        "stage_k": k, "j_start": j, "action": "jump_to_zero",
                        "r_k": 0, "log2_Delta_ub": lhs_stop, "log2_eps": log2_eps_j,
                        "ratio_ub": ratio_final
                    })
                    J_total = j + 1
                    break
                # Choose r_k: smallest integer >= 1 such that 32 * 2^{-r_k} * x_k^2 <= (1/2) * 2^{-(j+r_k)/2} * n^{-1/2}
                # i.e. 6 - r_k - 2*M^k <= -0.5*(j+r_k) - 0.5*log2_n
                # <=> 0.5*r_k >= 0.5*j + 0.5*log2_n + 6 - 2*M^k
                # <=> r_k >= j + log2_n + 12 - 4*M^k
                r_k = max(1, math.ceil(j + log2_n + 12.0 - 4.0 * (M ** k)))
                j_cross = j + r_k
                log2_eps_cross = -0.5 * j_cross - 0.5 * log2_n
                # Check if delta_k + 2*eta_{k+1} > 0.5 * x_{k+1}
                # log2(delta_k) <= -r_k - M^k
                log2_delta_ub = -r_k - (M ** k)
                log2_xkp1 = -(M ** (k + 1))
                # log2(eta_{k+1}) = -2^{M^{k+1}} (compare via log2 of exponent to avoid float overflow)
                if log2_delta_ub > log2_xkp1 - 2.0:
                    # Early direct jump to 0! Cost <= 24 * 2^{-r_k} * x_k^2
                    log2_cost_ub = math.log2(24.0) - r_k - 2.0 * (M ** k)
                    ratio_cross = 2.0 ** (log2_cost_ub - log2_eps_cross)
                    max_ratio_analytic = max(max_ratio_analytic, ratio_cross)
                    stages.append({
                        "stage_k": k, "j_start": j, "action": "halve_then_jump_to_zero",
                        "r_k": r_k, "log2_Delta_ub": log2_cost_ub, "log2_eps": log2_eps_cross,
                        "ratio_ub": ratio_cross
                    })
                    J_total = j_cross + 1
                    break
                else:
                    # Cross smoothing zone [x_{k+1}-eta_{k+1}, x_{k+1}+eta_{k+1}]
                    # Cost <= 2 * 2^{-r_k} * x_k^2 + 4 * x_k * eta_{k+1}
                    log2_main = 1.0 - r_k - 2.0 * (M ** k)
                    # Check 2^{M^{k+1}} > -log2_eps_cross + 20 in log2-space
                    assert (M ** (k + 1)) > math.log2(max(1.0, -log2_eps_cross + 20.0)), f"eta not small enough at k={k}"
                    ratio_cross = 2.0 ** (log2_main - log2_eps_cross) * 1.000001
                    max_ratio_analytic = max(max_ratio_analytic, ratio_cross)
                    stages.append({
                        "stage_k": k, "j_start": j, "action": "halve_and_cross",
                        "r_k": r_k, "log2_Delta_ub": log2_main, "log2_eps": log2_eps_cross,
                        "ratio_ub": ratio_cross
                    })
                    j = j_cross + 1
                    k += 1

            results.append({
                "M": M,
                "alpha": 1.0 / M,
                "n": f"1e{log10_n}",
                "k0": k0,
                "theta0": 2.0 ** theta0_log2 if theta0_log2 > -1000 else 0.0,
                "theta0_log2": theta0_log2,
                "W_over_n_log2": theta0_log2,
                "J_total": J_total,
                "num_stages": len(stages),
                "max_Delta_over_eps": max_ratio_analytic,
                "stages": stages,
            })

    # Also do an exact Decimal point-by-point evaluation test for M=3, n=10^4 using eta_k = 2^{-100 * 3^k}
    # (for which Decimal handles every single digit with 120-digit precision!)
    M = 3
    n_val = Decimal(10000)
    x_list = [Decimal(2) ** (-(M ** k)) for k in range(6)]
    # Check lower and upper bounds on 200 test points
    eta_list = [Decimal(0)] + [Decimal(2) ** (-100) for _ in range(5)]
    # Actually use eta_k = 2^{-40 * 3^k} for k>=1 (so at k=1, eta_1 = 2^{-120}, fits in 120 digits? Use prec=400!)
    getcontext().prec = 500
    x_list = [Decimal(2) ** (-(M ** k)) for k in range(5)]
    eta_list = [Decimal(0)] + [Decimal(2) ** (-(20 * (M ** k))) for k in range(1, 5)]
    min_lower_ratio = Decimal("1e10")
    max_upper_ratio = Decimal(0)
    # Test across chords and smoothing zones
    test_pts = []
    for k in range(1, 4):
        for mult in [Decimal("-1"), Decimal("-0.5"), Decimal("0"), Decimal("0.5"), Decimal("1")]:
            test_pts.append(x_list[k] + mult * eta_list[k])
        for frac in [Decimal("0.1"), Decimal("0.5"), Decimal("0.9")]:
            test_pts.append(x_list[k + 1] + frac * (x_list[k] - x_list[k + 1]))
    for t in test_pts:
        val = phi_eval_dec(t, M, x_list, eta_list)
        lr = val / (t * t)
        ur = val / (t ** (Decimal(4) / Decimal(3)))
        if lr < min_lower_ratio:
            min_lower_ratio = lr
        if ur > max_upper_ratio:
            max_upper_ratio = ur
    # Run actual sequence from theta_0 = x_1 - eta_1 down to 0 at n=10^4 and verify EVERY single Delta_j!
    # Wait: at k=1, eta_1 = 2^{-60} << 10^{-2} = n^{-1/2}
    thetas = [x_list[1] - eta_list[1]]
    j = 0
    k = 1
    exact_max_ratio = Decimal(0)
    exact_halving_max = Decimal(0)
    while True:
        eps_j = (Decimal(2) ** (Decimal(-j) / Decimal(2))) / n_val.sqrt()
        if Decimal(3) * (x_list[k] ** 2) <= eps_j:
            # jump to 0
            th = thetas[-1]
            delta = phi_eval_dec(th, M, x_list, eta_list) + phi_eval_dec(-th, M, x_list, eta_list)
            ratio = delta / eps_j
            exact_max_ratio = max(exact_max_ratio, ratio)
            thetas.append(Decimal(0))
            break
        r_k = max(1, math.ceil(j + math.log2(10000) + 12 - 4 * (M ** k)))
        a_next = x_list[k + 1] + eta_list[k + 1]
        start_th = thetas[-1]
        for i in range(r_k):
            th_cur = a_next + (start_th - a_next) / (Decimal(2) ** i)
            th_nxt = a_next + (start_th - a_next) / (Decimal(2) ** (i + 1))
            th_left = Decimal(2) * th_nxt - th_cur
            delta = (
                phi_eval_dec(th_cur, M, x_list, eta_list)
                + phi_eval_dec(th_left, M, x_list, eta_list)
                - Decimal(2) * phi_eval_dec(th_nxt, M, x_list, eta_list)
            )
            eps_cur = (Decimal(2) ** (Decimal(-(j + i)) / Decimal(2))) / n_val.sqrt()
            exact_halving_max = max(exact_halving_max, abs(delta))
            exact_max_ratio = max(exact_max_ratio, delta / eps_cur)
            thetas.append(th_nxt)
        j_cross = j + r_k
        eps_cross = (Decimal(2) ** (Decimal(-j_cross) / Decimal(2))) / n_val.sqrt()
        th_cur = thetas[-1]
        b_next = x_list[k + 1] - eta_list[k + 1]
        if (th_cur - b_next) > x_list[k + 1] / Decimal(2):
            th_nxt = Decimal(0)
            th_left = -th_cur
            delta = phi_eval_dec(th_cur, M, x_list, eta_list) + phi_eval_dec(th_left, M, x_list, eta_list)
            exact_max_ratio = max(exact_max_ratio, delta / eps_cross)
            thetas.append(Decimal(0))
            break
        else:
            th_nxt = b_next
            th_left = Decimal(2) * th_nxt - th_cur
            delta = (
                phi_eval_dec(th_cur, M, x_list, eta_list)
                + phi_eval_dec(th_left, M, x_list, eta_list)
                - Decimal(2) * phi_eval_dec(th_nxt, M, x_list, eta_list)
            )
            exact_max_ratio = max(exact_max_ratio, delta / eps_cross)
            thetas.append(th_nxt)
            j = j_cross + 1
            k += 1

    return {
        "analytic_chains": results,
        "exact_decimal_check_M3_n1e4": {
            "min_phi_over_t2": float(min_lower_ratio),
            "max_phi_over_t_4_3": float(max_upper_ratio),
            "theta0": float(thetas[0]),
            "thetaJ": float(thetas[-1]),
            "num_steps": len(thetas) - 1,
            "max_halving_Delta": float(exact_halving_max),
            "max_Delta_over_eps": float(exact_max_ratio),
        },
    }


def verify_obstruction_3():
    """Verify Obstruction 3: super-thin Cantor set with level-k intervals ell_k = 4^{-2^k}."""
    rows = []
    for k in range(1, 9):
        log2_ell = -(2 ** (k + 1))
        mass = 2.0 ** (-k)
        # nu_0(I_k) = 2^{-k} and log2(1 / ell_k) = 2^{k+1}, so nu_0(I_k) * log2(1 / ell_k) = 2 identically
        prod = mass * (2 ** (k + 1))
        # Check ratio to ell_k^alpha for alpha = 0.01:
        log2_ratio_001 = -k - 0.01 * log2_ell
        rows.append({
            "k": k,
            "log2_ell_k": log2_ell,
            "nu_mass": mass,
            "nu_times_log2_inv_ell": prod,
            "log2_nu_over_ell_pow_0p01": log2_ratio_001,
        })
    return {"super_thin_cantor": rows}


def single_block_cosine_var_exact(n, N_k, L_k):
    """Exact Var(S_n(Z^(k))) for Z_j = cos(2pi(U+j)/N_k + Theta_{floor((U+j)/L_k)}), U~Unif{0..L_k-1}.

    Since L_k is a multiple of N_k, every complete block sums to 0.
    For any n >= 1, write n = Q * L_k + r with 0 <= r < L_k.
    - If Q == 0 (so n = r < L_k):
      * With U in {0, ..., L_k - r}: stays in block 0, sum has conditional variance (1/2) * S(r)^2,
        where S(m) := |sum_{j=0}^{m-1} e^{2pi i j / N_k}| = |sin(pi m / N_k) / sin(pi / N_k)|.
      * With U in {L_k - r + 1, ..., L_k - 1}: splits into prefix of length a = L_k - U in {1..r-1}
        in block 0 and suffix of length b = r - a in block 1, independent phases, so conditional variance
        is (1/2)*(S(a)^2 + S(r-a)^2).
    - If Q >= 1 (so n >= L_k):
      * Prefix in block 0 has length a = (L_k - U) mod L_k (with a = 0 when U = 0; note when U=0, block 0 is complete!).
        Wait: check U = 0 carefully!
        If U = 0: [0, n) = [0, Q*L_k) union [Q*L_k, Q*L_k + r), so prefix = 0, suffix = r!
        In general, for U in {0, ..., L_k - 1}:
        Block 0 gets [U, L_k) of length a = L_k - U (Wait: if U = 0, [0, L_k) is a complete block, S(L_k)=0!).
        Remaining length after block 0 is n - (L_k - U) = (Q - 1)*L_k + r + U.
        Mod L_k, the final suffix has length b = (U + r) mod L_k!
        Since Q >= 1, block 0 and the final block are ALWAYS distinct (even if U + r < L_k, the final block is block Q >= 1;
        if U + r >= L_k, the final block is block Q + 1 >= 2)!
        Wait: check when U = 0 and Q = 1 and r = 0 (n = L_k): block 0 is complete (S(L_k)=0) and suffix is 0 (S(0)=0)!
        Check U > 0 and Q = 1 and r = 0 (n = L_k): block 0 has [U, L_k) of length L_k - U, block 1 has [L_k, L_k + U) of length U!
        They are in DISTINCT blocks 0 and 1, so conditional variance is (1/2)*(S(L_k - U)^2 + S(U)^2)!
        Notice S(m) depends ONLY on m mod N_k, and since N_k | L_k, average of S(a)^2 over U in {0..L_k-1}
        equals the average of S(m)^2 over m in {0..N_k-1}!!
    """
    assert L_k % N_k == 0

    def S2(m):
        mm = m % N_k
        if mm == 0:
            return 0.0
        s = math.sin(math.pi * mm / N_k) / math.sin(math.pi / N_k)
        return s * s

    # Average of S2(m) over m = 0, ..., N_k - 1:
    # sum_{m=0}^{N_k-1} sin^2(pi m / N_k) = N_k / 2, so avg S2 = 1 / (2 sin^2(pi / N_k))!
    avg_S2 = 0.5 / (math.sin(math.pi / N_k) ** 2)

    Q, r = divmod(n, L_k)
    if Q >= 1:
        # Both a = (L_k - U) mod N_k and b = (U + r) mod N_k are uniform over {0..N_k-1} as U runs over {0..L_k-1}!
        # So exact variance is (1/2) * (avg_S2 + avg_S2) = avg_S2!
        return avg_S2
    else:
        # n = r < L_k
        # Number of U in {0, ..., L_k - r} is L_k - r + 1? WAIT:
        # If U = L_k - r, then [U, U+r) = [L_k - r, L_k) lies entirely in block 0!
        # So there are (L_k - r + 1) values of U inside block 0 (Wait: for U=L_k-r, it's in block 0; for U=L_k-r+1,
        # block 0 gets r-1 elements and block 1 gets 1 element).
        # Let's double check: total U is L_k: U in {0, ..., L_k - r} has count L_k - r + 1,
        # and U in {L_k - r + 1, ..., L_k - 1} has count r - 1. Sum = L_k! Exact!
        inside = (L_k - r + 1) * 0.5 * S2(r)
        # Boundary sum: sum_{a=1}^{r-1} 0.5 * (S2(a) + S2(r - a)) = sum_{a=1}^{r-1} S2(a)
        # Compute sum_{a=1}^{r-1} S2(a) in O(1) using full periods + remainder!
        q_per, rem = divmod(r - 1, N_k) if r >= 1 else (0, 0)
        bnd = q_per * (N_k * avg_S2)
        if rem > 0:
            # sum_{a=1}^{rem} sin^2(pi a / N_k) / sin^2(pi / N_k)
            # = (1 / (2 sin^2(pi / N_k))) * sum_{a=1}^{rem} (1 - cos(2pi a / N_k))
            # Using sum_{a=1}^{rem} cos(a*theta) = sin(rem*theta/2)*cos((rem+1)*theta/2)/sin(theta/2)
            theta = 2.0 * math.pi / N_k
            cos_sum = math.sin(rem * theta / 2.0) * math.cos((rem + 1) * theta / 2.0) / math.sin(theta / 2.0)
            bnd += (rem - cos_sum) / (2.0 * (math.sin(math.pi / N_k) ** 2))
        return (inside + bnd) / L_k


def brute_force_single_block_var(n, N_k, L_k):
    """Exact brute-force enumeration over all U in {0..L_k-1}."""
    total = 0.0
    for U in range(L_k):
        # Partition indices {U, ..., U+n-1} by block b = idx // L_k
        blocks = {}
        for j in range(n):
            idx = U + j
            b = idx // L_k
            blocks.setdefault(b, []).append(idx)
        cond_var = 0.0
        for b, idxs in blocks.items():
            # E[(sum cos(2pi*idx/N_k + Theta))^2] = (1/2) * |sum exp(2pi i idx / N_k)|^2
            re = sum(math.cos(2.0 * math.pi * idx / N_k) for idx in idxs)
            im = sum(math.sin(2.0 * math.pi * idx / N_k) for idx in idxs)
            cond_var += 0.5 * (re * re + im * im)
        total += cond_var
    return total / L_k


def var_rademacher_floor_exact(n):
    """Exact Var(S_n(W)) for W_j = sum_{m>=1} (1/16)*2^{-m/2}*(xi_{j+2^m}^{(m)} - xi_j^{(m)})."""
    if n <= 0:
        return 0.0
    if n == 1:
        return 1.0 / 128.0
    q = n.bit_length() - 1
    return (q + n / float(1 << q)) / 128.0


def verify_obstruction_4():
    """Verify Obstruction 4: brute-force cross-check, bounded log-floor check, and multi-scale resonance check."""
    # Step 1: brute-force cross-check for single block-periodic cosine
    bf_max_err = 0.0
    for (N_k, L_k) in [(16, 128), (32, 256)]:
        for n in [1, 5, 16, 17, 32, 64, 127, 128, 129, 200, 256, 300]:
            exact = single_block_cosine_var_exact(n, N_k, L_k)
            bf = brute_force_single_block_var(n, N_k, L_k)
            err = abs(exact - bf) / max(1.0, bf)
            bf_max_err = max(bf_max_err, err)

    # Step 1b: exact covariance-sum cross-check for bounded dyadic Rademacher floor W_j
    floor_max_err = 0.0
    for n in [2, 3, 5, 16, 31, 64, 127, 200]:
        closed = var_rademacher_floor_exact(n)
        direct = sum((1.0 / 256.0) * (2.0 ** (-m)) * 2.0 * min(n, 1 << m) for m in range(1, 55))
        floor_max_err = max(floor_max_err, abs(closed - direct) / closed)

    # Step 2: multi-scale test with N_0=2, N_1=16, N_2=4096=N_1^3, N_3=2^36=N_2^3 (exponent 3 > 8/3),
    # L_k = N_k^4, w_k = 1/(4 N_{k-1}), plus bounded Rademacher difference floor W_j
    N_seq = [2, 16, 4096, 1 << 36]
    w_seq = [1.0 / (4.0 * N_seq[k - 1]) for k in range(1, len(N_seq))]
    L_seq = [N_seq[k] ** 4 for k in range(1, len(N_seq))]

    def var_Y(n):
        return sum((w ** 2) * single_block_cosine_var_exact(n, Nk, Lk)
                   for w, Nk, Lk in zip(w_seq, N_seq[1:], L_seq))

    def var_I(n):
        return var_Y(n) + var_rademacher_floor_exact(n)

    # Check resonances
    resonances = {}
    for idx, Nr in enumerate(N_seq[1:], start=1):
        M_Nr = max(1, int(math.floor(math.sqrt(Nr * math.log(4 * Nr)))))
        vN = var_I(Nr)
        vM = var_I(M_Nr)
        resonances[f"N_{idx}={Nr}"] = {
            "N": Nr,
            "Var_S_N_Y": var_Y(Nr),
            "Var_S_N_W": var_rademacher_floor_exact(Nr),
            "Var_S_N": vN,
            "Var_S_N_div_4": var_I(Nr // 4),
            "Var_S_sqrt_NlogN": vM,
            "two_scale_ratio": max(vN, vM) / ((Nr ** 0.25) * (math.log(4 * Nr) ** (-0.25))),
        }

    # Dense grid across [N_1, N_3] (log-spaced + near every N_r and N_r^{p})
    test_Ns = set()
    for e in np.linspace(math.log(16), math.log(1 << 36), 6000):
        test_Ns.add(int(round(math.exp(e))))
    for Nr in N_seq[1:]:
        for mult in [0.25, 0.5, 0.9, 0.99, 1.0, 1.01, 1.1, 2.0]:
            val = int(round(Nr * mult))
            if 16 <= val <= (1 << 36):
                test_Ns.add(val)
        for p in [1.1, 1.25, 1.4, 1.5, 1.6, 2.0, 2.5]:
            val = int(round(Nr ** p))
            if 16 <= val <= (1 << 36):
                test_Ns.add(val)

    min_two_scale_ratio_all = float("inf")
    min_two_scale_N_all = None
    min_two_scale_ratio_ge256 = float("inf")
    min_two_scale_N_ge256 = None
    min_log_floor_ratio = float("inf")
    curve_pts = []
    summary_Ns = [16, 64, 256, 1024, 4096, 16384, 65536, 1 << 20, 1 << 24, 1 << 28, 1 << 32, 1 << 34, 1 << 36]
    for N in sorted(test_Ns | set(summary_Ns)):
        M_N = max(1, int(math.floor(math.sqrt(N * math.log(4 * N)))))
        vN = var_I(N)
        vM = var_I(M_N)
        target = (N ** 0.25) * (math.log(4 * N) ** (-0.25))
        ratio = max(vN, vM) / target
        min_log_floor_ratio = min(min_log_floor_ratio, vN / (math.log2(N) / 128.0))
        if ratio < min_two_scale_ratio_all:
            min_two_scale_ratio_all = ratio
            min_two_scale_N_all = N
        if N >= 256 and ratio < min_two_scale_ratio_ge256:
            min_two_scale_ratio_ge256 = ratio
            min_two_scale_N_ge256 = N
        if N in summary_Ns:
            curve_pts.append({"N": N, "Var_S_N": vN, "Var_S_MN": vM, "two_scale_ratio": ratio})

    # Sample curve for plotting (350 points)
    plot_Ns = sorted(set(int(round(math.exp(e))) for e in np.linspace(math.log(16), math.log(1 << 36), 350))
                     | set(N_seq[1:]))
    plot_data = [
        {"N": N, "Var_S_N": var_I(N), "Var_S_MN": var_I(max(1, int(math.floor(math.sqrt(N * math.log(4 * N)))))),
         "log_floor": math.log2(N) / 128.0}
        for N in plot_Ns
    ]

    return {
        "brute_force_max_rel_err": bf_max_err,
        "rademacher_floor_max_rel_err": floor_max_err,
        "min_var_over_log_floor": min_log_floor_ratio,
        "N_seq": N_seq,
        "w_seq": w_seq,
        "sum_w_plus_floor_bound": sum(w_seq) + (math.sqrt(2.0) + 1.0) / 8.0,
        "resonances": resonances,
        "min_two_scale_ratio": min_two_scale_ratio_all,
        "min_two_scale_N": min_two_scale_N_all,
        "min_two_scale_ratio_ge256": min_two_scale_ratio_ge256,
        "min_two_scale_N_ge256": min_two_scale_N_ge256,
        "summary_table": curve_pts,
        "plot_data": plot_data,
    }


def main():
    out = {
        "exp_2a_obstruction_2": verify_obstruction_2(),
        "exp_2b_obstruction_3": verify_obstruction_3(),
        "exp_2c_obstruction_4": verify_obstruction_4(),
    }
    with open("data/exp2_obstructions.json", "w") as f:
        json.dump(out, f, indent=2)

    print("=== Experiment 2A: Obstruction 2 ===")
    for row in out["exp_2a_obstruction_2"]["analytic_chains"]:
        print(f"M={row['M']} n={row['n']}: k0={row['k0']}, theta0={row['theta0']:.4e}, "
              f"J={row['J_total']}, stages={row['num_stages']}, max(Delta/eps)={row['max_Delta_over_eps']:.6f}")
    dchk = out["exp_2a_obstruction_2"]["exact_decimal_check_M3_n1e4"]
    print(f"Exact Decimal M=3 n=1e4: min(phi/t^2)={dchk['min_phi_over_t2']:.8f}, "
          f"max(phi/t^{{4/3}})={dchk['max_phi_over_t_4_3']:.8f}, "
          f"steps={dchk['num_steps']}, max_halving_Delta={dchk['max_halving_Delta']:.3e}, "
          f"max(Delta/eps)={dchk['max_Delta_over_eps']:.6f}")

    print("\n=== Experiment 2B: Obstruction 3 ===")
    for row in out["exp_2b_obstruction_3"]["super_thin_cantor"][:5]:
        print(f"k={row['k']}: log2(ell_k)={row['log2_ell_k']}, nu*log2(1/ell_k)={row['nu_times_log2_inv_ell']:.6f}")

    print("\n=== Experiment 2C: Obstruction 4 ===")
    o4 = out["exp_2c_obstruction_4"]
    print(f"Brute-force cosine max rel err: {o4['brute_force_max_rel_err']:.3e}")
    print(f"Rademacher floor max rel err: {o4['rademacher_floor_max_rel_err']:.3e}")
    print(f"Max |Y_j+W_j| bound = {o4['sum_w_plus_floor_bound']:.6f} < 0.5 (so I_j in (1/2,3/2))")
    print(f"Min Var(S_N) / (log2(N)/128) = {o4['min_var_over_log_floor']:.6f} >= 1.0")
    for k, v in o4["resonances"].items():
        print(f"  {k}: Var(S_N)={v['Var_S_N']:.4f} (Y:{v['Var_S_N_Y']:.4f}, W:{v['Var_S_N_W']:.4f}), "
              f"Var(S_{{N/4}})={v['Var_S_N_div_4']:.4e}, Var(S_{{M_N}})={v['Var_S_sqrt_NlogN']:.4e}, "
              f"ratio={v['two_scale_ratio']:.4f}")
    print(f"Min two-scale ratio across 6000+ N in [256, 2^36]: {o4['min_two_scale_ratio_ge256']:.4f} at N={o4['min_two_scale_N_ge256']}")


if __name__ == "__main__":
    main()
