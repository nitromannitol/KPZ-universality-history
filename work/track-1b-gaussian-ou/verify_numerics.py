import numpy as np

def lpp_grid(w):
    """Inclusive LPP from (0,0) to all (i,j) on grid w of shape (nx, ny)."""
    nx, ny = w.shape
    dp = np.empty_like(w)
    dp[0, 0] = w[0, 0]
    for i in range(1, nx):
        dp[i, 0] = dp[i - 1, 0] + w[i, 0]
    for j in range(1, ny):
        dp[0, j] = dp[0, j - 1] + w[0, j]
    for i in range(1, nx):
        for j in range(1, ny):
            a = dp[i - 1, j]
            b = dp[i, j - 1]
            dp[i, j] = w[i, j] + (a if a > b else b)
    return dp

def geodesic_mask(w, u, v):
    """Return boolean mask of unique geodesic from u=(u0,u1) to v=(v0,v1)."""
    sub = w[u[0]:v[0]+1, u[1]:v[1]+1]
    dp = lpp_grid(sub)
    mask = np.zeros_like(w, dtype=bool)
    i, j = v[0] - u[0], v[1] - u[1]
    mask[u[0] + i, u[1] + j] = True
    while i > 0 or j > 0:
        if i == 0:
            j -= 1
        elif j == 0:
            i -= 1
        else:
            if dp[i - 1, j] > dp[i, j - 1]:
                i -= 1
            else:
                j -= 1
        mask[u[0] + i, u[1] + j] = True
    return dp[-1, -1], mask

if __name__ == "__main__":
    rng = np.random.default_rng(20261118)
    print("=== Numerical Check 1: Adjacent Busemann Difference D(n,n) = L((0,1),(n,n)) - L((1,0),(n,n)) ===")
    for n in [20, 50, 100]:
        diffs = []
        samples = 800
        for _ in range(samples):
            w = rng.standard_normal((n + 1, n + 1))
            # Reverse DP from (n,n) backwards so we get L(u, (n,n)) for all u in one pass
            rev = lpp_grid(w[::-1, ::-1])[::-1, ::-1]
            d = rev[0, 1] - rev[1, 0]
            diffs.append(d)
        diffs = np.array(diffs)
        print(f"n={n:3d}: E|D|={np.mean(np.abs(diffs)):.4f}, E[D^2]={np.mean(diffs**2):.4f}")

    print("\n=== Numerical Check 2: Anti-diagonal Average Energies E_{n,m}, H_{n,m}, Var F_{n,m} ===")
    for n, m in [(30, 3), (50, 4), (80, 5)]:
        samples = 600
        size = n + 2 * m + 1
        F_vals = []
        L0_vals = []
        grad_sum = np.zeros((size, size))
        E_samples = []
        for _ in range(samples):
            w = rng.standard_normal((size, size))
            grad = np.zeros((size, size))
            vals = []
            for j in range(-m, m + 1):
                u = (m + j, m - j)
                v = (m + n + j, m + n - j)
                val, mask = geodesic_mask(w, u, v)
                vals.append(val)
                grad += mask / (2 * m + 1)
                if j == 0:
                    L0_vals.append(val)
            F_vals.append(np.mean(vals))
            E_samples.append(np.sum(grad**2))
            grad_sum += grad
        mean_grad = grad_sum / samples
        E_est = np.mean(E_samples)
        H_est = np.sum(mean_grad**2)
        var_F = np.var(F_vals, ddof=1)
        var_L0 = np.var(L0_vals, ddof=1)
        print(f"n={n:2d}, m={m}: Var(L0)={var_L0:.3f}, Var(F)={var_F:.3f}, E={E_est:.2f} (lb={(2*n+1)/(2*m+1):.2f}, ub={2*n+1}), H={H_est:.3f} (ub={(2*n+1)/(2*m+1):.2f}), sqrt(EH)={np.sqrt(E_est*H_est):.3f}")

    print("\n=== Numerical Check 3: Exact Layer-Harmonic First-Chaos & Density Lower Bound ===")
    for n in [20, 50, 100]:
        hn = 2 * np.sum(1.0 / np.arange(1, n + 1)) + 1.0 / (n + 1)
        print(f"n={n:3d}: exact Gaussian convolution variance = 2*H_n + 1/(n+1) = {hn:.4f} > 2*log(n+1) = {2*np.log(n+1):.4f}")
