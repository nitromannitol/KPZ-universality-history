#!/usr/bin/env python3
"""
Exact deterministic verification of the three analytic constructions in h2-only (Experiment B):
  1. Obstruction 2 (Theorem 4 part 2): Truncated Men'shov-Hilbert periodic & L_blk-dependent process.
  2. Obstruction 3 (Theorem 4 part 3): Sawtooth ramp-spike coboundary at H = 4, 8, 16, 32, 64.
  3. Theorem 1 part 1 strictness: Sparse Gaussian causal linear process a_0 = 2, a_{2^{m^3}} = -6/(pi^2 m^2).

Saves compact JSON to h2-only/data/exp_b_constructions.json.
"""

import json
import math
import os
import numpy as np


def verify_obstruction_2():
    """Exact verification of Obstruction 2 (Theorem 4 part 2) via FFT/Parseval and exact shift sums."""
    results = []
    for N in [64, 256, 1024, 4096]:
        M = 2 * N
        R = int(math.ceil(math.sqrt(N)))
        K_N = int(math.ceil((math.log(N)) ** 2))
        L_blk = M * K_N
        scale = math.sqrt(M) / math.log(N)

        # Kernel h(u) on 0..M-1
        h = np.zeros(M, dtype=np.float64)
        for u in range(R, N):
            h[u] = 1.0 / u
        for u in range(N + 1, M - R + 1):
            h[u] = -1.0 / (M - u)

        # Exact max |Y_j|
        max_abs_Y = scale * float(np.max(np.abs(h)))

        # Exact DFT |h_hat(xi)|
        h_hat = np.fft.fft(h)
        max_abs_hhat = float(np.max(np.abs(h_hat)))

        # Exact periodic variance Var_per(S_n) for n = 1..M via circular autocorrelation of h
        # Autocovariance r_h(d) = (1/M) sum_u h(u) h((u+d) mod M) = IFFT(|h_hat|^2 / M)
        r_h = np.fft.ifft(np.abs(h_hat) ** 2).real / M
        # Cumulative sum of periodic variance: Var_per(S_n) = scale^2 * (n r_h(0) + 2 sum_{d=1}^{n-1} (n-d) r_h(d))
        # Using prefix sums of prefix sums of r_h
        pref1 = np.zeros(M + 1, dtype=np.float64)
        pref1[1:] = np.cumsum(r_h)
        # Var_per(S_n) = scale^2 * (n * r_h[0] + 2 * sum_{d=1}^{n-1} (n - d) * r_h[d])
        # Notice sum_{d=1}^{n-1} (n-d) r_h[d] = sum_{k=1}^{n-1} sum_{d=1}^k r_h[d]
        cum_d = np.cumsum(r_h[1:])  # length M-1, entry k-1 is sum_{d=1}^k r_h[d]
        var_per = np.zeros(M + 1, dtype=np.float64)
        s_cum = 0.0
        for n in range(1, M + 1):
            if n >= 2:
                s_cum += cum_d[n - 2]
            var_per[n] = (scale ** 2) * (n * r_h[0] + 2.0 * s_cum)

        # Exact variance of the L_blk-dependent mixing process for n = 1..M:
        # For a fixed n <= M:
        #   - If U + n <= L_blk (count L_blk - n + 1): U falls in block 0; as U runs over [0, L_blk - n],
        #     it covers (K_N - 1) full periods of length M, plus the partial tail [0, M - n] of the last period.
        #   - If U + n > L_blk (count n - 1): U = L_blk - a for a = 1..n-1.
        #     Then S_n(Y) = eps_0 * suffix(a) + eps_1 * prefix(n - a), where eps_0, eps_1 are independent Rademacher!
        #     So E[S_n^2 | U = L_blk - a] = scale^2 * (H_suf(a)^2 + H_pref(n - a)^2).
        # Compute prefix sums H(u) = sum_{v=0}^{u-1} h(v) for u = 0..M (note H(0) = H(M) = 0)
        H = np.zeros(M + 1, dtype=np.float64)
        H[1:] = np.cumsum(h)
        # suffix sum of length a ending at M: H(M) - H(M - a) = -H(M - a)
        # prefix sum of length b starting at 0: H(b)
        # Also compute exact sum_{u=0}^{M-n} (H(u+n) - H(u))^2 using FFT? Faster: exact for n=1..M via convolution!
        # Even better: for periodic case we already know sum_{u=0}^{M-1} (H((u+n)%M) - H(u))^2 = M * var_per[n] / scale^2!
        # And the missing tail u in [M-n+1, M-1] has only n-1 terms, which equals sum_{a=1}^{n-1} (H(n-a) - H(M-a))^2!
        # Let's double check that identity!!
        #   For u = M - a (a = 1..n-1): in periodic sum, S_n^per(u) = sum_{j=0}^{n-1} h((M-a+j)%M)
        #   = sum_{v=M-a}^{M-1} h(v) + sum_{v=0}^{n-a-1} h(v) = (H(M) - H(M-a)) + H(n-a) = H(n-a) - H(M-a).
        #   In the mixing process at U = L_blk - a: S_n^mix(U) = eps_0 * (-H(M-a)) + eps_1 * H(n-a),
        #   whose conditional second moment is H(M-a)^2 + H(n-a)^2!
        #   Compare to periodic conditional second moment (H(n-a) - H(M-a))^2 = H(M-a)^2 + H(n-a)^2 - 2 H(M-a) H(n-a)!
        #   THEREFORE:
        #     L_blk * Var_mix(S_n) = K_N * M * var_per[n] + scale^2 * sum_{a=1}^{n-1} 2 * H(M - a) * H(n - a) !!
        #   HOLD ON: check that!
        #     sum_{U=0}^{L_blk-1} E[S_n^mix(U)^2]
        #       = (K_N - 1) * M * var_per[n] + sum_{u=0}^{M-n} scale^2*(H(u+n)-H(u))^2 + sum_{a=1}^{n-1} scale^2*(H(M-a)^2 + H(n-a)^2)
        #       = K_N * M * var_per[n] - sum_{a=1}^{n-1} scale^2*(H(n-a)-H(M-a))^2 + sum_{a=1}^{n-1} scale^2*(H(M-a)^2 + H(n-a)^2)
        #       = L_blk * var_per[n] + 2 * scale^2 * sum_{a=1}^{n-1} H(M-a) * H(n-a) !!
        #   Because H(u) >= 0 everywhere, the cross term is >= 0 and computable for ALL n=1..M in ONE FFT convolution!
        H_rev = H[M - 1:0:-1]  # index a-1 -> H(M - a) for a = 1..M-1
        H_fwd = H[1:M]         # index b-1 -> H(b) for b = 1..M-1
        # conv[n-2] = sum_{a=1}^{n-1} H(M-a) * H(n-a)
        fft_len = 1 << (2 * M).bit_length()
        conv_H = np.fft.irfft(np.fft.rfft(H_rev, fft_len) * np.fft.rfft(H_fwd, fft_len), fft_len)

        var_mix = np.zeros(M + 1, dtype=np.float64)
        var_mix[1] = var_per[1]
        for n in range(2, M + 1):
            cross = 2.0 * (scale ** 2) * conv_H[n - 2]
            var_mix[n] = var_per[n] + cross / L_blk

        # Brute-force sanity check at N = 64 for n = 1, 17, 64, 128
        if N == 64:
            for n_chk in [1, 17, 64, 128]:
                s2_chk = 0.0
                for U in range(L_blk):
                    if U + n_chk <= L_blk:
                        s = 0.0
                        for j in range(n_chk):
                            s += h[(U + j) % M]
                        s2_chk += (scale * s) ** 2
                    else:
                        a = L_blk - U
                        s0 = sum(h[(U + j) % M] for j in range(a))
                        s1 = sum(h[(U + j) % M] for j in range(a, n_chk))
                        s2_chk += (scale * s0) ** 2 + (scale * s1) ** 2
                v_chk = s2_chk / L_blk
                assert abs(v_chk - var_mix[n_chk]) < 1e-10, (n_chk, v_chk, var_mix[n_chk])

        ns = np.arange(1, M + 1, dtype=np.float64)
        max_per_ratio = float(np.max((math.log(N) ** 2) * var_per[1:] / ns))
        max_mix_ratio = float(np.max((math.log(N) ** 2) * var_mix[1:] / ns))
        arg_mix = int(np.argmax((math.log(N) ** 2) * var_mix[1:] / ns)) + 1

        # Exact E[max_{1 <= k <= N} (-S_k)] and E[max_{1 <= k <= N} S_k^2] for BOTH periodic and mixing processes.
        # For u in [0, M-1] inside block 0 (U + N <= L_blk):
        #   With eps_0 = +1: S_k(u) = scale * (H_ext[u+k] - H_ext[u]), where H_ext is 2-period cumulative sum.
        #   With eps_0 = -1: S_k(u) = -scale * (H_ext[u+k] - H_ext[u]).
        #   Notice max_{1<=k<=N} (-eps_0 * (H_ext[u+k] - H_ext[u])) is:
        #     for eps_0 = +1: H_ext[u] - min_{1<=k<=N} H_ext[u+k]
        #     for eps_0 = -1: max_{1<=k<=N} H_ext[u+k] - H_ext[u]
        #   Compute sliding window min and max of H_ext over length N in O(M) using monotonic deque!
        from collections import deque
        H_ext = np.concatenate([H[:M], H[:M], H[:1]])  # length 2M + 1; H_ext[u+k] - H_ext[u] = sum_{j=0}^{k-1} h((u+j)%M)
        # Sliding min and max of H_ext[u+1 .. u+N] for u = 0..M-1
        win_min = np.zeros(M, dtype=np.float64)
        win_max = np.zeros(M, dtype=np.float64)
        dq_min, dq_max = deque(), deque()
        for idx in range(1, M + N):
            val = H_ext[idx]
            while dq_min and dq_min[-1][1] >= val:
                dq_min.pop()
            dq_min.append((idx, val))
            while dq_max and dq_max[-1][1] <= val:
                dq_max.pop()
            dq_max.append((idx, val))
            if idx >= N:
                u = idx - N
                if dq_min[0][0] <= u:
                    dq_min.popleft()
                if dq_max[0][0] <= u:
                    dq_max.popleft()
                win_min[u] = dq_min[0][1]
                win_max[u] = dq_max[0][1]

        # For periodic process (with independent global sign eps_0 in {+1, -1}):
        #   For eps_0 = +1: max(-S_k) = scale * (H[u] - win_min[u]), max(|S_k|) = scale * max(H[u]-win_min[u], win_max[u]-H[u])
        #   For eps_0 = -1: max(-S_k) = scale * (win_max[u] - H[u]), same max(|S_k|)
        m_pos = scale * (H[:M] - win_min)
        m_neg = scale * (win_max - H[:M])
        m_abs = np.maximum(np.abs(m_pos), np.abs(m_neg))
        # Note: max_{1<=k<=N}(-S_k) can be negative if S_k > 0 for all k=1..N; keep exact max_{1<=k<=N}(-S_k)!
        E_max_neg_per = 0.5 * float(np.mean(m_pos + m_neg))
        E_max_sq_per = float(np.mean(m_abs ** 2))

        # Exact mixing process expectation:
        #   U in [0, L_blk - N]: (K_N - 1) full periods + u in [0, M - N] of last period.
        #   U in [L_blk - N + 1, L_blk - 1]: N - 1 boundary positions, where block 0 runs a = L_blk - U steps
        #   and block 1 runs N - a steps; average over all 4 equally likely (eps_0, eps_1) in {+1,-1}^2!
        #   On block 0 (k = 1..a): S_k = eps_0 * scale * (H[M - a + k] - H[M - a])
        #   On block 1 (k = a+1..N): S_k = eps_0 * scale * (-H[M - a]) + eps_1 * scale * H[k - a]
        #   Notice for u = M - a (a = 1..N-1), we can track min/max on [M-a+1..M] and on [1..N-a] in O(N)!
        pref_min_0 = np.zeros(N, dtype=np.float64)  # min_{1<=b<=m} H[b]
        pref_max_0 = np.zeros(N, dtype=np.float64)  # max_{1<=b<=m} H[b]
        cmin, cmax = 1e300, -1e300
        for b in range(1, N):
            if H[b] < cmin: cmin = H[b]
            if H[b] > cmax: cmax = H[b]
            pref_min_0[b] = cmin
            pref_max_0[b] = cmax

        suf_min_M = np.zeros(N, dtype=np.float64)   # min_{M-a+1<=v<=M} H[v]
        suf_max_M = np.zeros(N, dtype=np.float64)   # max_{M-a+1<=v<=M} H[v]
        cmin, cmax = 1e300, -1e300
        for a in range(1, N):
            # v = M - a + 1 added as a grows: for a=1, v=M (H[M]=0); for a=2, v=M-1, M ...
            v = M - a + 1
            if H[v] < cmin: cmin = H[v]
            if H[v] > cmax: cmax = H[v]
            suf_min_M[a] = cmin
            suf_max_M[a] = cmax

        sum_neg_bnd = 0.0
        sum_sq_bnd = 0.0
        for a in range(1, N):
            h0 = H[M - a]
            # Part 1 (1 <= k <= a): raw values are H[v] - h0 for v in [M-a+1..M]
            p1_min = suf_min_M[a] - h0
            p1_max = suf_max_M[a] - h0
            # Part 2 (a+1 <= k <= N): raw values are eps_0*(-h0) + eps_1*H[b] for b in [1..N-a]
            p2_min_H = pref_min_0[N - a]
            p2_max_H = pref_max_0[N - a]
            for e0 in (1.0, -1.0):
                for e1 in (1.0, -1.0):
                    # min and max of S_k / scale over k=1..a
                    s1_min = e0 * p1_min if e0 > 0 else e0 * p1_max
                    s1_max = e0 * p1_max if e0 > 0 else e0 * p1_min
                    # min and max of S_k / scale over k=a+1..N
                    s2_min = e0 * (-h0) + (e1 * p2_min_H if e1 > 0 else e1 * p2_max_H)
                    s2_max = e0 * (-h0) + (e1 * p2_max_H if e1 > 0 else e1 * p2_min_H)
                    g_min = min(s1_min, s2_min)
                    g_max = max(s1_max, s2_max)
                    sum_neg_bnd += 0.25 * scale * (-g_min)
                    sum_sq_bnd += 0.25 * (scale ** 2) * (max(abs(g_min), abs(g_max)) ** 2)

        # Combine interior + boundary for exact mixing expectation
        tot_neg_mix = (K_N - 1) * M * E_max_neg_per + 0.5 * float(np.sum(m_pos[:M - N + 1] + m_neg[:M - N + 1])) + sum_neg_bnd
        tot_sq_mix = (K_N - 1) * M * E_max_sq_per + float(np.sum(m_abs[:M - N + 1] ** 2)) + sum_sq_bnd
        E_max_neg_mix = tot_neg_mix / L_blk
        E_max_sq_mix = tot_sq_mix / L_blk

        # Brute-force check at N = 64 for E_max_neg_mix and E_max_sq_mix
        if N == 64:
            bf_neg, bf_sq = 0.0, 0.0
            for U in range(L_blk):
                for e0 in (1.0, -1.0):
                    for e1 in (1.0, -1.0):
                        cur = 0.0
                        best_neg = -1e300
                        best_abs = 0.0
                        for j in range(N):
                            e = e0 if (U + j) < L_blk else e1
                            cur += scale * e * h[(U + j) % M]
                            if -cur > best_neg: best_neg = -cur
                            if abs(cur) > best_abs: best_abs = abs(cur)
                        bf_neg += 0.25 * best_neg
                        bf_sq += 0.25 * (best_abs ** 2)
            assert abs(bf_neg / L_blk - E_max_neg_mix) < 1e-10, (bf_neg / L_blk, E_max_neg_mix)
            assert abs(bf_sq / L_blk - E_max_sq_mix) < 1e-10, (bf_sq / L_blk, E_max_sq_mix)

        results.append({
            "N": N,
            "M": M,
            "R": R,
            "K_N": K_N,
            "L_blk": L_blk,
            "max_abs_Y": round(max_abs_Y, 6),
            "max_abs_hhat": round(max_abs_hhat, 6),
            "max_per_var_log2_over_n": round(max_per_ratio, 6),
            "max_mix_var_log2_over_n": round(max_mix_ratio, 6),
            "argmax_n_mix": arg_mix,
            "E_max_neg_per_over_sqrtN": round(E_max_neg_per / math.sqrt(N), 6),
            "E_max_neg_mix_over_sqrtN": round(E_max_neg_mix / math.sqrt(N), 6),
            "E_max_sq_per_over_N": round(E_max_sq_per / N, 6),
            "E_max_sq_mix_over_N": round(E_max_sq_mix / N, 6),
        })
    return results


def verify_obstruction_3():
    """Exact verification of Obstruction 3 (Theorem 4 part 3): sawtooth ramp-spike coboundary."""
    results = []
    for H in [4, 8, 16, 32, 64]:
        T = H ** 3
        # psi(u) = -u for 0 <= u <= H-1, 0 for H <= u <= T-1
        u = np.arange(T, dtype=np.float64)
        psi = np.where(u < H, -u, 0.0)
        # X_u = psi((u+1)%T) - psi(u)
        X = np.roll(psi, -1) - psi
        min_X = float(np.min(X))
        max_X = float(np.max(X))
        # Exact Var(S_n) = Var(psi(U+n) - psi(U)) for all n = 1..T via FFT autocorrelation of psi
        mean_psi = float(np.mean(psi))
        psi_c = psi - mean_psi
        pf = np.fft.rfft(psi_c)
        r_psi = np.fft.irfft(np.abs(pf) ** 2, n=T) / T
        var_Sn = 2.0 * (r_psi[0] - r_psi)  # Var(S_n) for n = 0..T-1
        max_var_Sn = float(np.max(var_Sn[1:]))
        # Exact E[max_{0 <= j <= L} (S_m(m) - S_m(m+j))] for L >= T:
        # S_m(m) - S_m(m+j) = psi(U+m) - psi(U+m+j). Since j runs over a full period,
        # min_{0 <= j <= L} psi(U+m+j) = -(H - 1) for every U!
        # Hence max_{0 <= j <= L} (S_m(m) - S_m(m+j)) = psi(U+m) + (H - 1), whose exact mean is mean_psi + (H - 1)!
        E_max_drop = mean_psi + (H - 1)
        # Direct verification at H = 4, 8
        if H <= 8:
            direct = 0.0
            for U0 in range(T):
                vals = [psi[U0] - psi[(U0 + j) % T] for j in range(T + 1)]
                direct += max(vals)
            assert abs(direct / T - E_max_drop) < 1e-12
        results.append({
            "H": H,
            "L_eq_T": T,
            "min_X": min_X,
            "max_X": max_X,
            "max_var_Sn": round(max_var_Sn, 6),
            "E_max_drop_over_L13": round(E_max_drop / (T ** (1.0 / 3.0)), 6),
            "lower_bound_15_16_H_minus_1_over_L13": round((15.0 / 16.0) * (H - 1) / H, 6),
        })
    return results


def verify_thm1_strictness():
    """Exact verification of Theorem 1 part 1 sparse Gaussian causal linear process up to j = 125 (m = 5)."""
    # a_0 = 2, a_{M_m} = -w_m with w_m = 6/(pi^2 m^2), M_m = 2^{m^3} for m >= 1.
    # For n = 2^r, exact ||E[S_n^+ | H_0]||_2^2 = sum_{j=0}^\infty (b_j - b_{n+j})^2,
    # where b_j - b_{n+j} = sum_{m=1}^\infty w_m 1_{j < M_m <= j + n} = sum_{m=1}^\infty w_m 1_{[max(0, M_m - n), M_m - 1]}(j).
    # Notice the intervals I_m(n) = [max(0, M_m - n), M_m - 1] have integer endpoints!
    # For m <= 25, w_m decays as m^{-2} and sum_{m > 25} w_m < 0.025; we truncate at M_MAX = 2000 for tail < 1e-12
    # using exact closed form for the tail m >= m_big where M_m - n > M_{m-1} (intervals are PAIRWISE DISJOINT!).
    # Wait: check when I_m(n) and I_{m'}(n) can overlap for n <= 2^{125}:
    # For m >= 6, M_6 = 2^{216} >> 2^{125} = n, so EVERY interval I_m(n) for m >= 6 is [M_m - n, M_m - 1],
    # and M_m - n > M_{m-1} holds for EVERY m >= 6! Thus all m >= 6 intervals are PAIRWISE DISJOINT of length n,
    # contributing EXACTLY n * sum_{m=6}^\infty w_m^2 = n * (36/pi^4) * (pi^4/90 - sum_{m=1}^5 1/m^4)!!
    pi2 = math.pi ** 2
    pi4 = math.pi ** 4
    w = {m: 6.0 / (pi2 * m * m) for m in range(1, 7)}
    M_val = {m: (1 << (m ** 3)) for m in range(1, 7)}
    # Exact sum_{m=6}^\infty w_m^2 = (36 / pi^4) * (zeta(4) - sum_{m=1}^5 m^{-4})
    tail_w2 = (36.0 / pi4) * (pi4 / 90.0 - sum(1.0 / (m ** 4) for m in range(1, 6)))
    # Exact b_k for k in [M_{m-1}, M_m - 1]: b_k = 2 - sum_{s=1}^{m-1} w_s (constant on each gap!)
    # Check sum_{k=0}^{n-1} b_k^2 exactly for any integer n <= 2^{125}!
    rows = []
    pu_dyadic_sum = 0.0
    block_sums = {}
    for r in range(0, 126):
        n = 1 << r
        # Active intervals for m = 1..5: [max(0, M_m - n), M_m) (half-open integer intervals)
        pts = set()
        ivs = []
        for m in range(1, 6):
            lo = max(0, M_val[m] - n)
            hi = M_val[m]
            ivs.append((lo, hi, w[m]))
            pts.add(lo)
            pts.add(hi)
        pts = sorted(pts)
        # Integrate piecewise constant (sum w_m)^2 over elementary subintervals
        proj_sq = n * tail_w2  # exact disjoint tail m >= 6
        for i in range(len(pts) - 1):
            a, b = pts[i], pts[i + 1]
            if b <= a:
                continue
            val = 0.0
            for lo, hi, wm in ivs:
                if lo <= a and b <= hi:
                    val += wm
            proj_sq += (b - a) * (val ** 2)

        # Exact sum_{k=0}^{n-1} b_k^2
        # b_k = 2 for k < M_1; 2 - w_1 for M_1 <= k < M_2; ...
        b_sq_sum = 0.0
        cur_b = 2.0
        prev_k = 0
        for m in range(1, 6):
            next_k = min(n, M_val[m])
            if next_k > prev_k:
                b_sq_sum += (next_k - prev_k) * (cur_b ** 2)
                prev_k = next_k
            cur_b -= w[m]
        if n > prev_k:
            b_sq_sum += (n - prev_k) * (cur_b ** 2)

        var_Sn = b_sq_sum + proj_sq
        norm_proj = math.sqrt(proj_sq)
        ratio_proj = norm_proj / math.sqrt(n)
        var_over_n = var_Sn / n
        pu_dyadic_sum += ratio_proj  # note: sum_{n=1}^\infty n^{-3/2} ||E[S_n|H_0]||_2 ~ (log 2) * sum_r 2^{-r/2} ||E[S_{2^r}|H_0]||_2

        # Track block increments for m = 1..5: r in [(m-1)^3, m^3 - 1]
        for m_blk in range(1, 6):
            if ((m_blk - 1) ** 3) <= r < (m_blk ** 3):
                block_sums[m_blk] = block_sums.get(m_blk, 0.0) + ratio_proj

        if r in [0, 1, 2, 4, 8, 12, 16, 27, 36, 48, 64, 80, 100, 125]:
            rows.append({
                "r": r,
                "log2_n": r,
                "proj_norm_over_sqrt_n": round(ratio_proj, 6),
                "var_Sn_over_n": round(var_over_n, 6),
                "pu_dyadic_partial_sum": round(pu_dyadic_sum, 6),
            })

    return {
        "dyadic_checkpoints": rows,
        "block_dyadic_increments_by_m": {str(k): round(v, 6) for k, v in sorted(block_sums.items())},
        "theoretical_block_lower_bound_18_over_pi2": round(18.0 / (math.pi ** 2), 6),
        "pu_dyadic_sum_r0_to_125": round(pu_dyadic_sum, 6),
    }


def main():
    out_dir = "work/numerics-busemann-brownian/neon-open-questions/h2-only/data"
    os.makedirs(out_dir, exist_ok=True)
    obs2 = verify_obstruction_2()
    obs3 = verify_obstruction_3()
    strict1 = verify_thm1_strictness()
    payload = {
        "obstruction_2_menshov_hilbert": obs2,
        "obstruction_3_sawtooth": obs3,
        "theorem_1a_sparse_linear_strictness": strict1,
    }
    out_path = os.path.join(out_dir, "exp_b_constructions.json")
    with open(out_path, "w") as f:
        json.dump(payload, f, indent=2)
    print(json.dumps(payload, indent=2))
    print(f"\nSaved to {out_path}")


if __name__ == "__main__":
    main()
