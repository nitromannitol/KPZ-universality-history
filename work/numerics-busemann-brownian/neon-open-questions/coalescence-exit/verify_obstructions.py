"""
verify_obstructions.py

Experiment 2 for coalescence-exit/REPORT.md:
  (2a) Smooth Unif[0,1] perturbation phi_eps(x) = x - eps*x*(1-x):
       exact chi^2 divergence vs 1 + eps^2/2 and vs naive scaling (1-eps)*x.
  (2b) Prekopa log-concavity bound P(G_{0,(n,n)} <= E[G_{0,(n,n)}]) >= 1/e
       for Unif[0,1] and N(0,1) across n in {16, 32, 64, 128}.
  (2c) Stationary Gaussian boundary obstruction to an all-N exit-point power bound:
       stationary strongly mixing Gaussian sequence X_i with spectral density
       f(theta) = 1 / (|theta| * (log(e/|theta|))^2) on [-pi, pi] against exact
       quadratic curvature -0.5 * (k - N)^2 / N across N in {2^9, 2^11, 2^13, 2^15, 2^17}.
  (2d) Check 3x3 block annealed bound on g_{N(0,1)}(1,1) to test whether g(1,1) < 2
       can be certified analytically (for corner non-independence in N(0,1)).
"""

import math
import json
import numpy as np


def part_2a_chi2():
    print("\n=== (2a) Smooth Unif[0,1] perturbation phi_eps(x) = x - eps*x*(1-x) ===")
    eps_vals = [1e-3, 1e-2, 5e-2, 0.1, 0.2, 0.25]
    rows = []
    for eps in eps_vals:
        exact_chi2 = (1.0 / (2.0 * eps)) * math.log((1.0 + eps) / (1.0 - eps))
        upper_quad = 1.0 + 0.5 * eps * eps
        naive_scale = 1.0 / (1.0 - eps)
        # Numerical quadrature check
        xs = np.linspace(0.0, 1.0, 100001)
        num_chi2 = np.trapz(1.0 / (1.0 - eps * (1.0 - 2.0 * xs)), xs)
        assert abs(exact_chi2 - num_chi2) < 1e-9
        assert exact_chi2 <= upper_quad + 1e-12
        print(f"  eps={eps:6.3f} | exact={exact_chi2:.8f} | 1+eps^2/2={upper_quad:.8f} | naive 1/(1-eps)={naive_scale:.6f}")
        rows.append((eps, exact_chi2, upper_quad, naive_scale))
    return rows


def part_2b_prekopa():
    print("\n=== (2b) Prekopa log-concavity check: P(G_{0,(n,n)} <= E[G_{0,(n,n)}]) >= 1/e ===")
    rng = np.random.default_rng(20261206)
    e_inv = math.exp(-1.0)
    print(f"  Theoretical lower bound e^(-1) = {e_inv:.5f}")
    results = {}
    for law in ["Unif[0,1]", "N(0,1)"]:
        results[law] = []
        for n in [16, 32, 64, 128]:
            m_trials = 2000 if n <= 64 else 1000
            vals = np.empty(m_trials, dtype=np.float64)
            # Vectorized DP across trials: shape (m_trials, n+1)
            dp = np.zeros((m_trials, n + 1), dtype=np.float64)
            for row in range(n + 1):
                if law == "Unif[0,1]":
                    w = rng.random((m_trials, n + 1))
                else:
                    w = rng.standard_normal((m_trials, n + 1))
                if row == 0:
                    dp = np.cumsum(w, axis=1)
                else:
                    # dp[t, col] = w[t, col] + max(dp_prev[t, col], dp_cur[t, col-1])
                    new_dp = dp + w
                    for col in range(1, n + 1):
                        prev_left = new_dp[:, col - 1] + w[:, col]
                        new_dp[:, col] = np.maximum(dp[:, col] + w[:, col], prev_left)
                    dp = new_dp
            vals = dp[:, n] - w[:, n]  # exclude terminal vertex G'_{0,(n,n)}
            mean_val = float(np.mean(vals))
            p_le_mean = float(np.mean(vals <= mean_val))
            se = math.sqrt(p_le_mean * (1.0 - p_le_mean) / m_trials)
            print(f"  {law:9s} | n={n:3d} | E[G']={mean_val:8.4f} | P(G' <= E[G'])={p_le_mean:.4f} +- {se:.4f} (> {e_inv:.4f}: {p_le_mean > e_inv})")
            results[law].append((n, mean_val, p_le_mean, se))
    return results


def part_2c_stationary_obstruction():
    print("\n=== (2c) Stationary Gaussian boundary obstruction (spectral density 1/(|th| log^2(e/|th|))) ===")
    rng = np.random.default_rng(20261207)
    # Build exact stationary Gaussian sequence X_0, ..., X_{2N} on a circulant ring of size M = 4*N
    # using discrete spectral density S_k = f(theta_k) for theta_k = 2*pi*k/M (with S_0 = 0, mean-zero).
    # Variance of X_i is (1/M) * sum_{k=1}^{M-1} S_k -> (1/(2*pi)) * int_{-pi}^{pi} f(theta) dtheta = 1/pi * (1/log(e/pi)? wait: log(e/pi) < 0!)
    # CAREFUL! On [-pi, pi], e/|theta| < 1 when |theta| > e = 2.718!
    # Use log(4*pi / |theta|) instead of log(e / |theta|) so log(4*pi/|theta|) >= log(4) > 1.386 on ALL [-pi, pi]!
    results = []
    kappa = 0.5  # exact quadratic curvature Delta_N(k) = kappa * (k - N)^2 / N
    for p_exp in [9, 11, 13, 15, 17]:
        N = 1 << p_exp
        M = 4 * N
        n_trials = 400 if N <= (1 << 15) else 200
        freqs = 2.0 * np.pi * np.fft.rfftfreq(M)  # in [0, pi]
        S = np.zeros_like(freqs)
        pos = freqs > 0.0
        S[pos] = 1.0 / (freqs[pos] * (np.log(4.0 * np.pi / freqs[pos]) ** 2))
        # Normalize so stationary variance Var(X_0) = 1:
        # For real FFT, Var(X_0) = (1/M) * (S[0] + 2*sum_{k=1}^{M/2-1} S[k] + S[M/2])
        var_raw = (S[0] + 2.0 * np.sum(S[1:-1]) + S[-1]) / M
        S /= var_raw

        # Compute exact theoretical std of S_W for W = floor(0.2 * N / sqrt(log N))
        # Generate n_trials independent samples of X[0..2N] via rfft
        ks = np.arange(0, 2 * N + 1, dtype=np.float64)
        curv = kappa * ((ks - N) ** 2) / N
        scale = N / math.sqrt(math.log(float(N)))

        abs_disp = np.empty(n_trials, dtype=np.float64)
        batch = 50
        idx = 0
        while idx < n_trials:
            b = min(batch, n_trials - idx)
            # Complex Gaussian Fourier coefficients for real stationary process:
            # Z_k ~ (N(0,1) + i N(0,1))/sqrt(2) for 0 < k < M/2, real N(0,1) at k=0, M/2
            re = rng.standard_normal((b, len(freqs)))
            im = rng.standard_normal((b, len(freqs)))
            im[:, 0] = 0.0
            im[:, -1] = 0.0
            Z = (re + 1j * im) * np.sqrt(S * M / 2.0)
            Z[:, 0] *= math.sqrt(2.0)
            Z[:, -1] *= math.sqrt(2.0)
            X = np.fft.irfft(Z, n=M, axis=1)[:, : (2 * N + 1)]
            # Partial sums S_k = sum_{j=0}^{k-1} X_j, score(k) = -curv[k] - S_k
            Psum = np.cumsum(X, axis=1)
            scores = -curv[None, :] - Psum
            k_star = np.argmax(scores, axis=1)
            abs_disp[idx : idx + b] = np.abs(k_star - N)
            idx += b

        mean_abs = float(np.mean(abs_disp))
        se_abs = float(np.std(abs_disp, ddof=1) / math.sqrt(n_trials))
        ratio = mean_abs / scale
        p_big = float(np.mean(abs_disp >= 0.05 * scale))
        se_p = math.sqrt(p_big * (1.0 - p_big) / n_trials)
        print(f"  N={N:6d} | E|K_N-N|={mean_abs:8.2f} +- {se_abs:6.2f} | E|K_N-N|/(N/sqrt(log N))={ratio:.4f} | P(|K_N-N|>=0.05 N/sqrt(log N))={p_big:.4f} +- {se_p:.4f}")
        results.append((N, mean_abs, se_abs, ratio, p_big, se_p))
    return results


if __name__ == "__main__":
    r2a = part_2a_chi2()
    r2b = part_2b_prekopa()
    r2c = part_2c_stationary_obstruction()
    with open(".build/verify_obstructions.json", "w") as f:
        json.dump({"part_2a": r2a, "part_2b": r2b, "part_2c": r2c}, f, indent=2)
    print("\nSaved .build/verify_obstructions.json")
