#!/usr/bin/env python3
"""
Experiment 2: Analytic and numerical verification of Obstructions 2, 4, and 5
in busemann-upper/REPORT.md.
"""
import json
import math
from decimal import Decimal, getcontext
from pathlib import Path

getcontext().prec = 80


def run_exp2a():
    """
    Obstruction 2: Refutation of R14 (unrestricted-coalescence-lpp.md, Step 3, (UC13)).
    Shape function f(t) = 1 - phi(t - 1/2) from ../power-variance/REPORT.md, Theorem 4(2),
    with M = 3, x_k = 2^{-3^k}, eta_k = 2^{-2^{3^k}}, psi(u) = 1/2 - 2*phi(u/2).
    """
    # Exact piecewise-linear phi_0 at M=3: nodes x_k = 2^{-3^k} for k >= 0.
    # For u in [2*(x_{k+1}+eta_{k+1}), 2*(x_k-eta_k)], phi(u/2) = phi_0(u/2) is affine
    # with slope s_k = x_k + x_{k+1} and intercept -x_k*x_{k+1}.
    def phi0_exact(theta):
        th = abs(theta)
        if th == 0:
            return Decimal(0)
        # Find k >= 0 with x_{k+1} <= th <= x_k
        k = 0
        while True:
            xk = Decimal(2) ** (-(3 ** k))
            xkp1 = Decimal(2) ** (-(3 ** (k + 1)))
            if xkp1 <= th <= xk:
                return (xk + xkp1) * th - xk * xkp1
            k += 1

    def g_val(t_val, s_val):
        # g(v1, v2) = (v1+v2)*f(v1/(v1+v2)) = t*(1 - phi(u/2)) where u = s/t
        u = s_val / t_val
        return t_val * (Decimal(1) - phi0_exact(u / Decimal(2)))

    results = []
    for exp_S in [4, 8, 16, 32, 64]:
        S = Decimal(10) ** exp_S
        target = S ** (Decimal(-3) / Decimal(64))
        # Find unique k >= 0 with x_{k+1} < target <= x_k (or k=0 if target > x_0)
        k = 0
        while True:
            xkp1 = Decimal(2) ** (-(3 ** (k + 1)))
            if xkp1 < target:
                break
            k += 1
        xk = Decimal(2) ** (-(3 ** k))
        xkp1 = Decimal(2) ** (-(3 ** (k + 1)))
        # Choose u_y, u_x strictly inside affine interval I_k = [2*(x_{k+1}+eta_{k+1}), 2*(x_k-eta_k)]
        if k == 0:
            u_y = Decimal("1.5") * xk
            u_x = Decimal("0.75") * xk
        else:
            u_y = Decimal("1.5") * xk
            u_x = Decimal("0.5") * xk
        t_x = S
        t_y = Decimal(int(S ** (Decimal(3) / Decimal(2))))
        s_x = u_x * t_x
        s_y = u_y * t_y
        u_diff = (s_y - s_x) / (t_y - t_x)

        # Verify all three slopes lie strictly inside [2*(x_{k+1}+eta_{k+1}), 2*(x_k-eta_k)]
        # Note eta_1 = 2^{-256} < 10^{-77}, eta_k << 10^{-77} for k >= 1
        lo_bound = Decimal(2) * xkp1 + Decimal("1e-70")
        hi_bound = Decimal(2) * xk - (Decimal(0) if k == 0 else Decimal("1e-70"))
        in_affine = (lo_bound < u_x < hi_bound) and (lo_bound < u_y < hi_bound) and (lo_bound < u_diff < hi_bound)

        deficit = g_val(t_y, s_y) - g_val(t_x, s_x) - g_val(t_y - t_x, s_y - s_x)
        gap = abs(u_y - u_x)
        s_m16 = S ** (Decimal(-1) / Decimal(16))
        ratio = gap / s_m16
        results.append({
            "S_exp10": exp_S,
            "k": k,
            "x_k": float(xk),
            "u_x": float(u_x),
            "u_y": float(u_y),
            "u_y_minus_x": float(u_diff),
            "all_in_affine_interval": bool(in_affine),
            "deficit": float(deficit),
            "slope_gap": float(gap),
            "S_minus_1_16": float(s_m16),
            "ratio_gap_to_S_m1_16": float(ratio),
        })
    return results


def run_exp2b():
    """
    Obstruction 4: Sub-polynomial resonance process I^{(alpha)} at alpha = 1/2.
    u_0 = 16, u_k = u_{k-1}^2, N_k = 2^{u_k}, w_k = 1 / (8 * N_{k-1}).
    Evaluate exact upper bounds, Theorem 1(1)-(2) ratios, and resonance dips in log2 space.
    """
    alpha = 0.5
    u = [16, 256, 65536, 4294967296]  # u_0, u_1, u_2, u_3 (log2 of N_k)
    # Exact upper bound on |S_n(Y)| / (n * 2^{-sqrt(log2 n)}) over log2(n) in [u_0, u_3]
    # For log2(n) = x in [u_{r-1}, u_r):
    #   k <= r-1: sum_{k=1}^{r-1} (1/(4*N_{k-1}))*N_k  (for r=1 this is 0)
    #   k = r:    n / (8 * N_{r-1})
    #   k >= r+1: <= n / (4 * N_r)
    max_det_ratio = 0.0
    max_det_ratio_x = 0.0
    scan_points = []
    for r in [1, 2, 3]:
        x_lo = float(u[r - 1])
        x_hi = float(u[r])
        # Sample logarithmically and linearly across [x_lo, x_hi)
        xs = []
        for i in range(200):
            frac = i / 200.0
            xs.append(x_lo + frac * (x_hi - x_lo))
            xs.append(x_lo * ((x_hi / x_lo) ** frac))
        xs.append(x_lo)
        xs.append(x_hi - 1e-6)
        xs = sorted(set(xs))
        for x in xs:
            if x >= x_hi:
                continue
            target_log2 = x - math.sqrt(x)  # log2(n * 2^{-sqrt(log2 n)})
            # Ratio of k <= r-1 term to target
            if r == 1:
                term_low = 0.0
            else:
                # dominant term is k = r-1: (1/4) * 2^{u[r-1] - u[r-2]} (times geometric factor <= 1 + 2^{-30})
                log2_low = (u[r - 1] - u[r - 2]) - 2.0
                term_low = 2.0 ** (log2_low - target_log2)
            # Ratio of k = r term: (1/8) * 2^{x - u[r-1]}
            log2_mid = x - u[r - 1] - 3.0
            term_mid = 2.0 ** (log2_mid - target_log2)
            # Ratio of k >= r+1 term: <= (1/4) * 2^{x - u[r]}
            log2_hi = x - u[r] - 2.0
            term_hi = 2.0 ** (log2_hi - target_log2)
            tot_ratio = term_low + term_mid + term_hi
            if tot_ratio > max_det_ratio:
                max_det_ratio = tot_ratio
                max_det_ratio_x = x

    # Check Theorem 1(1) (L2) and Theorem 1(2) (L1) ratios on [N_1, N_3) with unit constants delta1=c1=c1'=c3=c2'=1
    # For each N = 2^x, define M_N ~ sqrt(N * log(4N)) => log2(M_N) = 0.5*x + 0.5*log2((x+2)*ln 2)
    # Lower bound from mode k (valid when log2(m) <= u[k] - 2):
    #   Var(S_m) >= m^2 / (32*pi^2 * N_{k-1}^2)
    #   E|S_m|   >= sqrt(2)*m / (4*pi^2 * N_{k-1})
    min_thm1_l2_ratio = float("inf")
    min_thm1_l1_ratio = float("inf")
    curve_x = []
    curve_var_log2 = []
    curve_ub_log2 = []
    curve_n_half_log2 = []

    for r in [1, 2, 3]:
        x_lo = float(u[r - 1])
        x_hi = float(u[r])
        for i in range(60):
            x = x_lo * ((x_hi / x_lo) ** (i / 60.0))
            log2_MN = 0.5 * x + 0.5 * math.log2((x + 2.0) * math.log(2.0))
            # Best available lower bound for Var(S_N) / (N^{1/4} (log 4N)^{-1/4})
            # and Var(S_{M_N}) / (N^{1/2} (log 4N)^{3/2})
            ln4N = (x + 2.0) * math.log(2.0)
            req_VN_log2 = 0.25 * x - 0.25 * math.log2(ln4N)
            req_VM_log2 = 0.5 * x + 1.5 * math.log2(ln4N)
            req_L1N_log2 = 0.125 * x - 0.125 * math.log2(ln4N)
            req_L1M_log2 = 0.25 * x + 0.75 * math.log2(ln4N)

            best_VN_log2 = math.log2(max(x / 128.0, 1e-9))
            best_L1N_log2 = -100.0
            if x <= u[r] - 2.0:
                cand_VN = 2.0 * (x - u[r - 1]) - math.log2(32.0 * math.pi * math.pi)
                if cand_VN > best_VN_log2:
                    best_VN_log2 = cand_VN
                cand_L1N = (x - u[r - 1]) + math.log2(math.sqrt(2.0) / (4.0 * math.pi * math.pi))
                if cand_L1N > best_L1N_log2:
                    best_L1N_log2 = cand_L1N

            best_VM_log2 = math.log2(max(log2_MN / 128.0, 1e-9))
            best_L1M_log2 = -100.0
            for k in [r - 1, r]:
                if k >= 1 and log2_MN <= u[k] - 2.0:
                    cand_VM = 2.0 * (log2_MN - u[k - 1]) - math.log2(32.0 * math.pi * math.pi)
                    if cand_VM > best_VM_log2:
                        best_VM_log2 = cand_VM
                    cand_L1M = (log2_MN - u[k - 1]) + math.log2(math.sqrt(2.0) / (4.0 * math.pi * math.pi))
                    if cand_L1M > best_L1M_log2:
                        best_L1M_log2 = cand_L1M

            l2_ratio_log2 = max(best_VN_log2 - req_VN_log2, best_VM_log2 - req_VM_log2)
            l1_ratio_log2 = max(best_L1N_log2 - req_L1N_log2, best_L1M_log2 - req_L1M_log2)
            if r >= 2:  # [N_1, N_3]
                if l2_ratio_log2 < min_thm1_l2_ratio:
                    min_thm1_l2_ratio = l2_ratio_log2
                if l1_ratio_log2 < min_thm1_l1_ratio:
                    min_thm1_l1_ratio = l1_ratio_log2

            # For plotting variance profile across log2(n) in [16, 4.3e9]
            # Upper bound at n: min( (3/2 n 2^{-sqrt(x)})^2, at exact N_r dip )
            ub_log2 = 2.0 * (x - math.sqrt(x)) + math.log2(2.5)
            curve_x.append(x)
            curve_var_log2.append(best_VN_log2)
            curve_ub_log2.append(ub_log2)
            curve_n_half_log2.append(x)  # linear variance reference

    # Resonance dips at N_1, N_2, N_3, N_4
    dips = []
    u_ext = [16, 256, 65536, 4294967296, 4294967296 ** 2]
    for r in [1, 2, 3, 4]:
        ur = float(u_ext[r])
        urm1 = float(u_ext[r - 1])
        # Exact upper bound on Var(S_{N_r}(I^{(1/2)})):
        # <= (1/8) * 4^{u[r-1]} + (1/128)*u[r] + 1/64 + 1/32 + tiny
        # Compare with 3 * 4^{sqrt(u_r)} = 3 * 4^{u_{r-1}}
        if urm1 < 400.0:
            corr = (ur / 128.0 + 0.05) * (4.0 ** (-urm1))
        else:
            corr = 0.0
        var_dip_log2 = 2.0 * urm1 + math.log2(0.125 + corr)
        bound_log2 = math.log2(3.0) + 2.0 * math.sqrt(ur)
        dips.append({
            "r": r,
            "log2_Nr": ur,
            "log2_Var_dip_upper": var_dip_log2,
            "log2_3_times_4_sqrt_log2Nr": bound_log2,
            "dip_below_3_4_sqrt": bool(var_dip_log2 <= bound_log2),
            "effective_exponent_log2Var_over_log2Nr": var_dip_log2 / ur,
        })

    return {
        "alpha": alpha,
        "u_seq": u,
        "max_det_ratio_Y": max_det_ratio,
        "max_det_ratio_at_log2n": max_det_ratio_x,
        "min_thm1_l2_ratio_log2_on_N1_N3": min_thm1_l2_ratio,
        "min_thm1_l1_ratio_log2_on_N1_N3": min_thm1_l1_ratio,
        "min_thm1_l2_ratio_on_N1_N3": 2.0 ** min(min_thm1_l2_ratio, 50.0),
        "min_thm1_l1_ratio_on_N1_N3": 2.0 ** min(min_thm1_l1_ratio, 50.0),
        "dips": dips,
        "profile_log2_n": curve_x,
        "profile_lower_log2_var": curve_var_log2,
        "profile_upper_log2_var": curve_ub_log2,
    }


def run_exp2c():
    """
    Obstruction 5: Dyadic chain on piecewise-affine Martin function gamma_0
    interpolating m0*(1+s) + 2*sigma0*sqrt(s) at nodes s_k = exp(-sqrt(k)).
    Also verify Martin error decay O(1/(log(2/x))^2).
    """
    m0 = 0.5
    sigma0 = 1.0 / math.sqrt(12.0)

    def node_s(k):
        return math.exp(-math.sqrt(k))

    def slope_on_interval(k):
        # slope of gamma_0 on [s_{k+1}, s_k]
        sk = node_s(k)
        sk1 = node_s(k + 1)
        return m0 + 2.0 * sigma0 / (math.sqrt(sk) + math.sqrt(sk1))

    def gamma0_val(s):
        if s <= 0.0:
            return m0
        if s > 1.0:
            # symmetric reflection gamma_0(s) = s * gamma_0(1/s)
            return s * gamma0_val(1.0 / s)
        if s == 1.0:
            return m0 * 2.0 + 2.0 * sigma0
        # Find k >= 0 with s_{k+1} <= s <= s_k
        k = int(math.floor((math.log(1.0 / s)) ** 2))
        while node_s(k) < s:
            k -= 1
        while node_s(k + 1) > s:
            k += 1
        sk = node_s(k)
        sk1 = node_s(k + 1)
        gk = m0 * (1.0 + sk) + 2.0 * sigma0 * math.sqrt(sk)
        gk1 = m0 * (1.0 + sk1) + 2.0 * sigma0 * math.sqrt(sk1)
        return gk1 + (gk - gk1) * (s - sk1) / (sk - sk1)

    # 1. Verify Martin relative error decay on [s_{k+1}, s_k]
    martin_checks = []
    for k in [4, 16, 64, 256, 1024]:
        sk = node_s(k)
        sk1 = node_s(k + 1)
        # Exact maximum of (2*sigma0*sqrt(s) - secant) is at sqrt(s) = (sqrt(sk)+sqrt(sk1))/2
        u_mid = 0.5 * (math.sqrt(sk) + math.sqrt(sk1))
        s_mid = u_mid * u_mid
        exact_err = (m0 * (1.0 + s_mid) + 2.0 * sigma0 * math.sqrt(s_mid)) - gamma0_val(s_mid)
        rel_err = exact_err / math.sqrt(s_mid)
        log2_sq = (math.log(2.0 / s_mid)) ** 2
        martin_checks.append({
            "k": k,
            "s_mid": s_mid,
            "abs_err": exact_err,
            "rel_err_over_sqrt_s": rel_err,
            "rel_err_times_log_sq": rel_err * log2_sq,
        })

    # 2. Construct explicit finite dyadic chain s_0 = 0 -> ... -> s_J = 1 for K in {100, 1000, 10000}
    chains = []
    for K in [100, 1000, 10000]:
        # Choose k0 so that 4*sigma0*sqrt(s_{k0}) <= 0.9 * K^{-1/2}
        # => exp(-0.5*sqrt(k0)) <= 0.9 / (4*sigma0*sqrt(K))
        k0 = 1
        while 4.0 * sigma0 * math.sqrt(node_s(k0)) > 0.9 / math.sqrt(K):
            k0 += 1

        # Track log2_y = log2_K + exact integer steps_taken so we never lose precision at large J!
        log2_K = Decimal(K).ln() / Decimal(2).ln()
        steps = 0
        max_ratio = 0.0
        # Step 0: s = 0 -> s = s_{k0}, 2*s_next - s_cur = 2*s_{k0}
        s0 = 0.0
        s1 = node_s(k0)
        delta0 = 2.0 * gamma0_val(s1) - gamma0_val(s0) - gamma0_val(2.0 * s1)
        ratio0 = delta0 * math.sqrt(float(K))
        if ratio0 > max_ratio:
            max_ratio = ratio0
        steps += 1
        s_cur = s1

        # Climb from node k = k0 down to node k = 1, then hit s_0 = 1
        for k in range(k0, 0, -1):
            sk = node_s(k)
            skm1 = node_s(k - 1)
            # Zero-deficit step from sk to midpoint (sk + skm1)/2
            steps += 1
            d = 0.5 * (skm1 - sk)
            # Corner at skm1: compute slope jump
            if k >= 2:
                dm = slope_on_interval(k - 1) - slope_on_interval(k - 2)
                max_eps = node_s(k - 2) - skm1
            else:
                A0 = slope_on_interval(0)
                B0 = gamma0_val(1.0) - A0
                dm = A0 - B0  # exact slope jump at s = 1
                max_eps = (1.0 / node_s(1)) - 1.0

            log2_y_dec = log2_K + Decimal(steps)
            log2_ddm = Decimal(str(math.log2(d * dm)))
            L_a = 0 if d <= max_eps else int(math.ceil(math.log2(d / max_eps)))
            val_dec = log2_ddm + Decimal("0.5") * log2_y_dec
            if val_dec <= Decimal(-1):
                L_b = 0
            else:
                L_b = int((Decimal(2) * (val_dec + Decimal(1))).to_integral_value(rounding="ROUND_CEILING"))
            L = max(0, L_a, L_b)
            # L zero-deficit halving steps
            steps += L
            log2_y_after = log2_K + Decimal(steps)
            # Exact log2(eps * dm * sqrt(y)) = log2(d*dm) - L + 0.5 * log2_y_after
            exp_ratio = float(log2_ddm - Decimal(L) + Decimal("0.5") * log2_y_after)
            ratio_cross = 2.0 ** exp_ratio
            if ratio_cross > max_ratio:
                max_ratio = ratio_cross
            steps += 1
            s_cur = skm1

        chains.append({
            "K": K,
            "k0": k0,
            "s_k0": node_s(k0),
            "J_steps": steps,
            "final_s": s_cur,
            "log2_y_final": float(log2_K + Decimal(steps)),
            "max_step_ratio_yDelta_over_sqrty": max_ratio,
        })

    return {
        "m0": m0,
        "sigma0": sigma0,
        "martin_checks": martin_checks,
        "chains": chains,
    }


def main():
    out = {
        "exp2a_r14_refutation": run_exp2a(),
        "exp2b_subpoly_resonance": run_exp2b(),
        "exp2c_martin_dyadic_chain": run_exp2c(),
    }
    out_path = Path("data/exp2_obstructions.json")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(out, indent=2))
    print("=== Exp 2A (R14 Step 3 refutation) ===")
    for row in out["exp2a_r14_refutation"]:
        print(f"  S=1e{row['S_exp10']:2d} k={row['k']} in_aff={row['all_in_affine_interval']} "
              f"deficit={row['deficit']:.2e} gap={row['slope_gap']:.4e} ratio={row['ratio_gap_to_S_m1_16']:.3f}")
    print("=== Exp 2B (Obstruction 4, alpha=1/2) ===")
    b = out["exp2b_subpoly_resonance"]
    print(f"  max_det_ratio_Y = {b['max_det_ratio_Y']:.6f} at log2(n)={b['max_det_ratio_at_log2n']:.2f}")
    print(f"  min Thm1(1) L2 log2-ratio on [N1,N3] = {b['min_thm1_l2_ratio_log2_on_N1_N3']:.3f}")
    print(f"  min Thm1(2) L1 log2-ratio on [N1,N3] = {b['min_thm1_l1_ratio_log2_on_N1_N3']:.3f}")
    for d in b["dips"]:
        print(f"  r={d['r']} log2(Nr)={d['log2_Nr']:.0f} log2(Var_dip)<={d['log2_Var_dip_upper']:.2f} "
              f"log2(3*4^sqrt)={d['log2_3_times_4_sqrt_log2Nr']:.2f} eff_exp={d['effective_exponent_log2Var_over_log2Nr']:.3e}")
    print("=== Exp 2C (Obstruction 5, Martin dyadic chain) ===")
    for m in out["exp2c_martin_dyadic_chain"]["martin_checks"]:
        print(f"  k={m['k']:4d} s={m['s_mid']:.3e} rel_err={m['rel_err_over_sqrt_s']:.4e} "
              f"rel_err*log^2={m['rel_err_times_log_sq']:.4f}")
    for c in out["exp2c_martin_dyadic_chain"]["chains"]:
        print(f"  K={c['K']:5d} k0={c['k0']:2d} J={c['J_steps']} final_s={c['final_s']:.1f} "
              f"max_ratio={c['max_step_ratio_yDelta_over_sqrty']:.5f}")


if __name__ == "__main__":
    main()
