# numerical check of near-axis Gaussian LPP shape remainder g(1, t) - 2*sqrt(t)
import numpy as np

rng = np.random.default_rng(42)

def estimate_gauss_lpp(n, k, trials=400):
    # Compute E[L((0,0), (n, k))] for N(0,1) vertex weights
    vals = np.empty(trials)
    for tr in range(trials):
        w = rng.standard_normal((k + 1, n + 1))
        dp = np.zeros(n + 1)
        dp[0] = w[0, 0]
        for j in range(1, n + 1):
            dp[j] = dp[j - 1] + w[0, j]
        for r in range(1, k + 1):
            dp[0] = dp[0] + w[r, 0]
            for j in range(1, n + 1):
                if dp[j - 1] > dp[j]:
                    dp[j] = dp[j - 1] + w[r, j]
                else:
                    dp[j] = dp[j] + w[r, j]
        vals[tr] = dp[n]
    return vals.mean(), vals.std() / np.sqrt(trials)

print("t       | n     | k   | E[L]/n   | 2*sqrt(t) | (E[L]/n - 2*sqrt(t))/t | / (t*sqrt(log(1/t)))")
for t in [0.2, 0.1, 0.05, 0.02, 0.01, 0.005, 0.002]:
    k = 40
    n = int(round(k / t))
    mean_L, se_L = estimate_gauss_lpp(n, k, trials=300)
    # Note finite-k GUE correction: E[L^BM_{k+1}(n)]/n ~ 2*sqrt((k+1)/n) - 1.771 * (k+1)**(-1/6) / sqrt(n)
    bm_approx = 2.0 * np.sqrt((k + 1) / n) - 1.7710868 * ((k + 1) ** (-1.0 / 6.0)) / np.sqrt(n)
    diff = mean_L / n - bm_approx
    print(f"{t:7.4f} | {n:5d} | {k:3d} | {mean_L/n:8.5f} | {bm_approx:9.5f} | {diff/t:22.4f} | {diff/(t*np.sqrt(np.log(1/t))):20.4f} +/- {se_L/(n*t):6.4f}")
