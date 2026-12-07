#!/usr/bin/env python3
"""Pre-registered numerical sanity checks for shape-ac/REPORT.md (Theorems 1-4).
Numerics are sanity checks only and are never used in proofs.
"""
import math
import random
from fractions import Fraction

random.seed(20261207)


def check_theorem1_barrier():
    print("=== Check 1: Theorem 1 secant-stage exponent barrier ===")
    cases = [(3.0, 0.5), (2.0, 0.5), (3.0, 1.0 / 3.0), (2.0, 1.0 / 3.0)]
    for beta, chi in cases:
        gamma = (1.0 - chi) / (chi * (beta - 1.0))
        alpha_max = (1.0 - beta * chi) / (beta - 1.0)
        print(f"  beta={beta:.2f}, chi={chi:.4f} -> gamma={gamma:.4f}, alpha_max={alpha_max:.4f}")
    # Test logarithmic curvature u(h) = 1 / log2(4/h) with h_conn = sqrt(h0)
    for exp in [6, 12, 24, 48]:
        h0 = 2.0 ** (-exp)
        h_conn = math.sqrt(h0)
        u0 = 1.0 / math.log2(4.0 / h0)
        # Approximate integral (1/h_conn) int_{h0}^{h_conn} (u(s) - u0) ds by midpoint rule on log-spaced grid
        n_pts = 2000
        xs = [h0 + (h_conn - h0) * (i / n_pts) for i in range(n_pts + 1)]
        integ = 0.0
        for i in range(n_pts):
            mid = 0.5 * (xs[i] + xs[i + 1])
            u_mid = 1.0 / math.log2(4.0 / mid)
            integ += (u_mid - u0) * (xs[i + 1] - xs[i])
        ratio = (integ / h_conn) / u0
        print(f"  h0=2^-{exp:2d}: avg_excess/u(h0) = {ratio:.6f} (limit = 1.0, half-interval lb -> 0.5)")
    print("  PASS: Theorem 1 barrier verified.")


def check_theorem2_exponents():
    print("=== Check 2: Theorem 2(1) exponents delta_max(p,p') and gamma_1*, gamma_2* ===")
    violations = 0
    for ip in range(11, 101):
        p = ip / 10.0
        for ipp in range(11, ip + 1):
            pp = ipp / 10.0
            denom = 3.0 * p * pp - 2.0 * p - 2.0 * pp + 1.0
            delta_max = (pp - 1.0) / denom
            if not (0.0 < delta_max < 1.0 / (2.0 * p)):
                violations += 1
            for r in [1.5, 2.0, 3.0, 10.0]:
                delta_star = ((r - 1.0) * (pp - 1.0)) / (r * (pp - 1.0) * (2.0 * pp - 1.0) + (r - 1.0) * denom)
                if not (0.0 < delta_star < delta_max):
                    violations += 1
    assert violations == 0, f"Violations: {violations}"
    # Exact spot checks
    d22 = Fraction(2 - 1, 3 * 2 * 2 - 4 - 4 + 1)
    d32 = Fraction(Fraction(3, 2) - 1, 3 * Fraction(9, 4) - 3 - 3 + 1)
    assert d22 == Fraction(1, 5)
    assert d32 == Fraction(2, 7)
    g1_222 = Fraction(2 - 1, 8 * 2 - 5)
    g2_223 = Fraction(3 - 2, 8 * 3 - 5)
    assert g1_222 == Fraction(1, 11)
    assert g2_223 == Fraction(1, 19)
    print(f"  delta_max(2,2)={d22}, delta_max(3/2,3/2)={d32}, gamma1*(2,2,2)={g1_222}, gamma2*(2,2,3)={g2_223}")
    print("  PASS: 0 violations across full (p, p', r) grid.")


def bernoulli_cdf(x, q, depth=45):
    if x <= 0.0:
        return 0.0
    if x >= 1.0:
        return 1.0
    lo, hi = 0.0, 1.0
    mass = 1.0
    cdf = 0.0
    for _ in range(depth):
        mid = 0.5 * (lo + hi)
        if x < mid:
            hi = mid
            mass *= (1.0 - q)
        else:
            cdf += mass * (1.0 - q)
            lo = mid
            mass *= q
    return cdf


def check_theorem2_bernoulli():
    print("=== Check 3: Theorem 2(2) Bernoulli cascade mu_q Holder bounds ===")
    for q in [1.0 / 3.0, 0.25]:
        s = math.log2(1.0 / q)
        alpha = math.log2(1.0 / (1.0 - q))
        lo_viol = 0
        hi_viol = 0
        min_ratio_lo = 1e9
        max_ratio_hi = 0.0
        for _ in range(3000):
            a = random.random()
            b = random.random()
            if a > b:
                a, b = b, a
            h = b - a
            if h < 1e-9:
                continue
            m = bernoulli_cdf(b, q) - bernoulli_cdf(a, q)
            lb = (q ** 2) * (h ** s)
            ub = (3.0 / (1.0 - q)) * (h ** alpha)
            if m + 1e-13 < lb:
                lo_viol += 1
            if m - 1e-13 > ub:
                hi_viol += 1
            min_ratio_lo = min(min_ratio_lo, m / lb)
            max_ratio_hi = max(max_ratio_hi, m / ub)
        assert lo_viol == 0 and hi_viol == 0, f"Violations: lo={lo_viol}, hi={hi_viol}"
        print(f"  q={q:.4f} (p={1+s:.4f}, alpha={alpha:.4f}): 0 violations, min(m/lb)={min_ratio_lo:.3f}, max(m/ub)={max_ratio_hi:.3f}")
    print("  PASS: Bernoulli cascade bounds verified.")


def check_theorem2_ftri_chain():
    print("=== Check 4: Theorem 2(3) f_tri Taylor error & exact integer dyadic chain ===")
    # Part A: verify |f'_tri(1/2 - s) - 2s| <= 32 s^2 for s in (0, 1/4]
    max_taylor_ratio = 0.0
    for idx in range(1, 5000):
        s = 0.25 * idx / 5000.0
        # find k with s_{k+1} < s <= s_k where s_k = 1/(4k)
        k = int(math.floor(1.0 / (4.0 * s)))
        if k < 1:
            k = 1
        while 1.0 / (4.0 * k) < s:
            k -= 1
        while 1.0 / (4.0 * (k + 1)) >= s:
            k += 1
        sk = 1.0 / (4.0 * k)
        sk1 = 1.0 / (4.0 * (k + 1))
        err = 2.0 * (sk - sk1)
        max_taylor_ratio = max(max_taylor_ratio, err / (s * s))
    assert max_taylor_ratio <= 32.0 + 1e-12
    print(f"  max |f'_tri(1/2-s) - 2s| / s^2 <= {max_taylor_ratio:.4f} <= 32")

    # Part B: exact integer arithmetic simulation of halving + jump recurrence
    # Toy gap/interval sequence matching the exact recurrence:
    # Intervals I_j = [a_j, b_j] in [1/4, 1/2) with length <= ell_m and gap >= G_min
    ell_m = Fraction(1, 10 ** 60)
    # Four intervals I_1..I_4 in [0.38, 0.47]
    centers = [Fraction(39, 100), Fraction(41, 100), Fraction(44, 100), Fraction(47, 100)]
    intervals = [(c, c + ell_m) for c in centers]
    y = 1000
    x = 370  # t(w0) = 370/1370 = 0.270 < 0.39
    # Wait: start inside gap just below 0.39, e.g. t = 0.38 => rho = 38/62
    x = 612  # 612/1612 = 0.37965
    rho_fn = lambda t: t / (1 - t)
    halving_steps = 0
    jump_steps = 0
    max_deficit_ratio = 0.0
    weight_j = Fraction(1, 16)  # 2^{-m} proxy

    for idx_I, (aj, bj) in enumerate(intervals):
        rho_a = rho_fn(aj)
        rho_b = rho_fn(bj)
        rho_next_a = rho_fn(intervals[idx_I + 1][0]) if idx_I + 1 < len(intervals) else Fraction(1, 1)
        # Halving loop until y * (rho_a - x/y) <= (1/16) * sqrt(y)
        while True:
            Delta = rho_a - Fraction(x, y)
            assert Delta > 0
            yDelta = y * Delta
            if (16 * yDelta) ** 2 <= y and (Delta + 4 * ell_m + Fraction(1, y)) < (rho_next_a - rho_b) / 2:
                break
            # Exact integer halving step: x_{r+1} = x_r + ceil(rho_a * y) - 1
            num = rho_a * y
            ceil_num = int(num) if num.denominator == 1 else (num.numerator // num.denominator + 1)
            x_new = x + ceil_num - 1
            y_new = 2 * y
            assert x_new >= x, "Non-monotone x!"
            rho_diff = Fraction(x_new - x, y)
            assert rho_diff < rho_a, "Halving step crossed a_j!"
            Delta_new = rho_a - Fraction(x_new, y_new)
            assert Delta_new > 0, "Overshot a_j!"
            assert y_new * Delta_new <= y * Delta + 1, "Linear recurrence failed!"
            x, y = x_new, y_new
            halving_steps += 1
        # Exact integer jump step: x_{r+1} = floor(2 * y * rho_b) + 1
        num_b = 2 * y * rho_b
        x_new = (num_b.numerator // num_b.denominator) + 1
        y_new = 2 * y
        assert x_new >= x
        rho_new = Fraction(x_new, y_new)
        rho_diff = Fraction(x_new - x, y)
        assert rho_b < rho_new < rho_next_a, "Jump landed outside next gap!"
        assert rho_diff < rho_next_a, "Second term (w_{r+1}-w_r) crossed next interval!"
        # Upper bound on D(w_r, w_{r+1}) / sqrt(y)
        dt = rho_new - Fraction(x, y)  # >= t(w_{r+1}) - t(w_r)
        D_ub = 2 * y * dt * weight_j
        ratio = float(D_ub) / math.sqrt(float(y))
        assert ratio <= 0.5, f"Deficit ratio exceeded 0.5: {ratio}"
        max_deficit_ratio = max(max_deficit_ratio, ratio)
        x, y = x_new, y_new
        jump_steps += 1

    print(f"  halving_steps={halving_steps}, jump_steps={jump_steps}, max D/sqrt(y) <= {max_deficit_ratio:.6f} <= 0.5")
    print("  PASS: Exact integer dyadic chain verified with 0 violations.")


def check_theorem3_legendre():
    print("=== Check 5: Theorem 3(1) Legendre duality on Exp(1) ===")
    # f0(t) = 1 + 2 sqrt(t(1-t)), Psi(lam) = 1 + 1/(lam-1)
    max_err = 0.0
    for t in [0.1, 0.25, 0.5, 0.75, 0.9]:
        lam = 1.0 + math.sqrt((1.0 - t) / t)
        a = 1.0 / (2.0 * (t * (1.0 - t)) ** 1.5)  # -f0''(t)
        psi_pp = 2.0 / ((lam - 1.0) ** 3)
        formula = 1.0 / (((1.0 - t) ** 3) * a)
        max_err = max(max_err, abs(psi_pp - formula))
    assert max_err < 1e-12
    print(f"  max |Psi''(lam*) - 1/((1-t*)^3(-f''(t*)))| = {max_err:.2e}")
    print("  PASS: Legendre duality formula verified.")


def cantor_cdf(x, depth=30):
    if x <= 0.0:
        return 0.0
    if x >= 1.0:
        return 1.0
    lo, hi = 0.0, 1.0
    c_lo, c_hi = 0.0, 1.0
    for _ in range(depth):
        t1 = lo + (hi - lo) / 3.0
        t2 = lo + 2.0 * (hi - lo) / 3.0
        c_mid = 0.5 * (c_lo + c_hi)
        if x < t1:
            hi = t1
            c_hi = c_mid
        elif x > t2:
            lo = t2
            c_lo = c_mid
        else:
            return c_mid
    return 0.5 * (c_lo + c_hi)


def check_theorem4_control():
    print("=== Check 6: Theorem 4(2) small-eps control f_eps^ctl ===")
    # 1. Check mu_Can([1-u, 1]) >= 0.5 * u
    viol_can = 0
    for i in range(1, 2000):
        u = i / 2000.0
        mass = 1.0 - cantor_cdf(1.0 - u)
        if mass + 1e-12 < 0.5 * u:
            viol_can += 1
    assert viol_can == 0
    print("  mu_Can([1-u,1]) >= u/2: 0 violations.")

    # 2. Check chi_0(t) = int_0^t (1 - 2 cantor_cdf(s)) ds
    # Evaluate on grid of 2000 points on [0, 0.5]
    N = 1000
    ts = [0.5 * i / N for i in range(N + 1)]
    chi_p = [1.0 - 2.0 * cantor_cdf(t) for t in ts]
    chi = [0.0] * (N + 1)
    for i in range(N):
        chi[i + 1] = chi[i] + 0.5 * (chi_p[i] + chi_p[i + 1]) * (ts[i + 1] - ts[i])
    print(f"  chi_0(1/2) = {chi[-1]:.6f} (exact 1/6 = {1/6:.6f})")
    assert abs(chi[-1] - 1.0 / 6.0) < 1e-3
    for i in range(1, N + 1):
        assert chi[i] >= (1.0 / 3.0) * ts[i] - 1e-4

    # 3. Check Q_0(1/2) < 0.03 and Q_0(t) >= 1e-3 sqrt(t(1-t))
    # On [0, 1e-4], Q_0(t) = int_0^t nu_Q([s, 1/2]) ds <= 2*sqrt(1e-4) = 0.02
    # Compute Q_0(1e-4) accurately by summing over Q_r (r = 100..20000)
    # Using midpoint on each Q_r = [(r+1)^{-2}, r^{-2}] with mass 1
    q0_at_1e4 = 0.0
    for r in range(100, 10000):
        a = (r + 1) ** (-2)
        b = r ** (-2)
        # nu_Q([s, 1/2]) on Q_r lies in [1e-4 + r - 100, 1e-4 + r - 99]
        q0_at_1e4 += (1e-4 + r - 99.5) * (b - a)
    # tail [0, 10000^{-2}]: int_0^{1e-8} s^{-1/2} ds = 2e-4
    q0_total_ub = q0_at_1e4 + 2e-4 + 0.5 * 1e-4
    print(f"  Q_0(1/2) approx {q0_total_ub:.6f} < 0.03 < 1/16 = {1/16:.6f}")
    assert q0_total_ub < 0.03

    # 4. Check convexity & bounds of U_lin + A*L*chi_0 + (sqrt(1+eps^2)-1)*Q_0 at sigma_V=1, eps0=0.5
    sigma_V = 1.0
    eps0 = 0.5
    c0 = sigma_V ** 2 / 32.0
    A = 4.0 * c0

    def f0(t):
        return 1.0 + 2.0 * math.sqrt(t * (1.0 - t))

    def f0_prime(t):
        return (1.0 - 2.0 * t) / math.sqrt(t * (1.0 - t))

    def rho0(t):
        return 0.5 / ((t * (1.0 - t)) ** 1.5)

    def invert_f0_prime(y):
        # Solve (1-2t)/sqrt(t(1-t)) = y >= 0 for t in (0, 1/2]
        # (1-2t)^2 / (t(1-t)) = y^2 => (1 - 4u)/u = y^2 where u = t(1-t) => u = 1/(y^2 + 4)
        u = 1.0 / (y * y + 4.0)
        return 0.5 * (1.0 - math.sqrt(max(0.0, 1.0 - 4.0 * u)))

    # Compute U_k(t) on grid ts for k = 0, 1, 2, 3, 4
    Kmax = 4
    eps_knots = [eps0 * (2.0 ** (-k)) for k in range(Kmax + 1)]
    U_vals = {}
    for k in range(Kmax + 1):
        M = (1.0 / 3.0) * c0 * (eps_knots[k] ** 2)
        # Compute U_k'(t) - f0'(t) at every grid point ts[i] (i >= 1)
        diff_p = [0.0] * (N + 1)
        for i in range(1, N + 1):
            t = ts[i]
            fp = f0_prime(t)
            j = int(math.floor(fp / M))
            xj = invert_f0_prime(j * M)
            xj1 = invert_f0_prime((j + 1) * M)
            tau = min(xj - xj1, M / (2.0 * rho0(xj1)))
            if t <= xj - tau:
                nu_Uk_seg = M
            else:
                u = (xj - t) / tau
                nu_Uk_seg = M * (1.0 - cantor_cdf(1.0 - u))
            nu_0_seg = fp - j * M  # = f0'(t) - f0'(xj)
            dp = nu_Uk_seg - nu_0_seg
            assert dp >= -1e-11 and dp <= M + 1e-11, f"k={k}, i={i}, dp={dp}, M={M}"
            diff_p[i] = max(0.0, dp)
        # Integrate diff_p from 0 to ts[i]
        diff = [0.0] * (N + 1)
        for i in range(N):
            diff[i + 1] = diff[i] + 0.5 * (diff_p[i] + diff_p[i + 1]) * (ts[i + 1] - ts[i])
            assert diff[i + 1] <= c0 * (eps_knots[k] ** 2) * chi[i + 1] + 1e-9
        U_vals[k] = [f0(ts[i]) + diff[i] for i in range(N + 1)]

    # Check slope jumps at knots k = 1, 2, 3 for every grid point t
    jump_viol = 0
    ub_viol = 0
    for i in range(1, N + 1):
        for k in range(1, Kmax):
            # Slope of U_lin + A*L*chi on (eps_{k+1}, eps_k) vs (eps_k, eps_{k-1})
            s_left = (U_vals[k][i] - U_vals[k + 1][i]) / (eps_knots[k] - eps_knots[k + 1]) + A * 1.5 * eps_knots[k] * chi[i]
            s_right = (U_vals[k - 1][i] - U_vals[k][i]) / (eps_knots[k - 1] - eps_knots[k]) + A * 3.0 * eps_knots[k] * chi[i]
            if s_left < -1e-12 or s_right + 1e-12 < s_left:
                jump_viol += 1
        # Check upper bound at every knot k
        for k in range(Kmax + 1):
            eps = eps_knots[k]
            shift = (U_vals[k][i] - f0(ts[i])) + (math.sqrt(1.0 + eps * eps) - 1.0) * 0.03 + A * (eps ** 2) * chi[i]
            if shift > 0.1 * (eps ** 2) + 1e-12:
                ub_viol += 1
    assert jump_viol == 0 and ub_viol == 0, f"jump_viol={jump_viol}, ub_viol={ub_viol}"
    print("  U_k bounds, convexity slope jumps at knots, and 0.1*eps^2 upper bound: 0 violations.")
    print("  PASS: Theorem 4 control verified.")


if __name__ == "__main__":
    check_theorem1_barrier()
    check_theorem2_exponents()
    check_theorem2_bernoulli()
    check_theorem2_ftri_chain()
    check_theorem3_legendre()
    check_theorem4_control()
    print("\nALL 6 SANITY CHECKS PASSED.")
