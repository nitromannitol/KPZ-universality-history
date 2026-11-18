# numerical sanity check of exact algebraic identities for Track 1A
import numpy as np

rng = np.random.default_rng(20261118)

def lpp_grid(w, p, q):
    # inclusive LPP from p=(p1,p2) to q=(q1,q2) on grid w[x1, x2]
    dx = q[0] - p[0]
    dy = q[1] - p[1]
    assert dx >= 0 and dy >= 0
    dp = np.zeros((dx + 1, dy + 1))
    dp[0, 0] = w[p[0], p[1]]
    for i in range(1, dx + 1):
        dp[i, 0] = dp[i - 1, 0] + w[p[0] + i, p[1]]
    for j in range(1, dy + 1):
        dp[0, j] = dp[0, j - 1] + w[p[0], p[1] + j]
    for i in range(1, dx + 1):
        for j in range(1, dy + 1):
            dp[i, j] = max(dp[i - 1, j], dp[i, j - 1]) + w[p[0] + i, p[1] + j]
    return dp[dx, dy]

# 1. Verify exact two-endpoint formula: Z_tilde = min((xi - alpha)_+, (eta - beta)_+, w_gap)
max_err_Z = 0.0
for _ in range(500):
    n, k = 6, 5
    grid = rng.standard_normal((n + 2, k + 3))
    Z_true = (
        lpp_grid(grid, (0, 0), (n, k))
        + lpp_grid(grid, (0, 1), (n, k + 1))
        - lpp_grid(grid, (0, 0), (n, k + 1))
        - lpp_grid(grid, (0, 1), (n, k))
    )
    assert Z_true >= -1e-12
    p1, p2 = (1, 0), (0, 1)
    q1, q2 = (n, k), (n - 1, k + 1)
    # L^circ excludes endpoints p_i and q_j
    A11 = lpp_grid(grid, p1, q1) - grid[p1] - grid[q1]
    A12 = lpp_grid(grid, p1, q2) - grid[p1] - grid[q2]
    A21 = lpp_grid(grid, p2, q1) - grid[p2] - grid[q1]
    A22 = lpp_grid(grid, p2, q2) - grid[p2] - grid[q2]
    xi = grid[p1] - grid[p2]
    eta = grid[q2] - grid[q1]
    alpha = A21 - A11
    beta = A21 - A22
    w_gap = A11 + A22 - A12 - A21
    assert w_gap >= -1e-12
    Z_formula = min(max(xi - alpha, 0.0), max(eta - beta, 0.0), w_gap)
    max_err_Z = max(max_err_Z, abs(Z_true - Z_formula))

print(f"Max error in two-endpoint Z_{'{n,k}'} identity over 500 Gaussian trials: {max_err_Z:.3e}")

# 2. Verify exact queuing exit-point derivative dI_{0,m}/dI_{r,0} = 1_{xi_m(-1) < r <= xi_m(0)}
max_err_deriv = 0.0
for _ in range(300):
    R_left = 12
    m = 5
    # r indexed from -R_left+1 .. 0
    I0 = rng.exponential(scale=2.0, size=R_left)  # indices r = -R_left+1 .. 0 mapped to 0 .. R_left-1
    bulk = rng.exponential(scale=1.0, size=(R_left + 1, m + 1))  # columns -R_left .. 0, rows 1 .. m

    def solve_halfplane(I_arr):
        # S_0(k) for k in -R_left .. 0: S_0(0)=0, S_0(k) = -sum_{r=k+1}^0 I_{r,0}
        S0 = np.zeros(R_left + 1)
        for d in range(1, R_left + 1):
            # k = -d, r = -d+1 .. 0 -> indices R_left - d .. R_left - 1
            S0[R_left - d] = -np.sum(I_arr[R_left - d :])
        # L(x, j) for x in -R_left .. 0 (idx 0..R_left), j in 1..m
        dp = np.zeros((R_left + 1, m + 1))
        for idx in range(R_left + 1):
            dp[idx, 0] = S0[idx]
        for j in range(1, m + 1):
            dp[0, j] = dp[0, j - 1] + bulk[0, j]
            for idx in range(1, R_left + 1):
                dp[idx, j] = max(dp[idx - 1, j], dp[idx, j - 1]) + bulk[idx, j]
        # Also compute exit point xi_m(x) by maximizing S0(k) + L_bulk((k,1), (x,m))
        exits = {}
        for x in [-1, 0]:
            x_idx = R_left + x
            best_val = -1e100
            best_k = None
            for k_idx in range(x_idx + 1):
                # L_bulk from (k_idx, 1) to (x_idx, m)
                sub = bulk[k_idx : x_idx + 1, 1 : m + 1]
                dx = x_idx - k_idx
                dy = m - 1
                bdp = np.zeros((dx + 1, dy + 1))
                bdp[0, 0] = sub[0, 0]
                for ii in range(1, dx + 1):
                    bdp[ii, 0] = bdp[ii - 1, 0] + sub[ii, 0]
                for jj in range(1, dy + 1):
                    bdp[0, jj] = bdp[0, jj - 1] + sub[0, jj]
                for ii in range(1, dx + 1):
                    for jj in range(1, dy + 1):
                        bdp[ii, jj] = max(bdp[ii - 1, jj], bdp[ii, jj - 1]) + sub[ii, jj]
                val = S0[k_idx] + bdp[dx, dy]
                if val > best_val:
                    best_val = val
                    best_k = k_idx - R_left
            assert abs(best_val - dp[x_idx, m]) < 1e-10
            exits[x] = best_k
        I_0m = dp[R_left, m] - dp[R_left - 1, m]
        return I_0m, exits[-1], exits[0]

    base_val, xi_minus1, xi_0 = solve_halfplane(I0)
    assert xi_minus1 <= xi_0
    eps_fd = 1e-7
    for idx in range(R_left):
        r = idx - R_left + 1  # r in -R_left+1 .. 0
        I_pert = I0.copy()
        I_pert[idx] += eps_fd
        pert_val, xi_m1_p, xi_0_p = solve_halfplane(I_pert)
        if xi_m1_p == xi_minus1 and xi_0_p == xi_0:
            fd = (pert_val - base_val) / eps_fd
            ind = 1.0 if (xi_minus1 < r <= xi_0) else 0.0
            max_err_deriv = max(max_err_deriv, abs(fd - ind))

print(f"Max error in queuing sensitivity identity over 300 trials: {max_err_deriv:.3e}")

# 3. Verify stochastic domination P(w^0 + 1_{w^0 <= eps} > x) <= min(1, exp(-(x - 5*eps)))
xs = np.linspace(-0.5, 2.5, 3000)
for eps in [0.01, 0.05, 0.1, 0.2, 0.4]:
    # Exact tail of W* = Exp(1) + 1_{Exp(1) <= eps}
    tail_W = np.zeros_like(xs)
    for idx, x in enumerate(xs):
        if x <= 0:
            tail_W[idx] = 1.0
        elif x <= eps:
            tail_W[idx] = 1.0
        elif x < 1.0:
            tail_W[idx] = (1.0 - np.exp(-eps)) + np.exp(-x)
        elif x <= 1.0 + eps:
            tail_W[idx] = (np.exp(-(x - 1.0)) - np.exp(-eps)) + np.exp(-x)
        else:
            tail_W[idx] = np.exp(-x)
    dom_tail = np.minimum(1.0, np.exp(-(xs - 5.0 * eps)))
    assert np.all(tail_W <= dom_tail + 1e-15), f"Failed at eps={eps}"
print("Verified exact tail domination P(Exp(1) + 1_{Exp(1)<=eps} > x) <= min(1, exp(-(x - 5*eps))) for all x!")
