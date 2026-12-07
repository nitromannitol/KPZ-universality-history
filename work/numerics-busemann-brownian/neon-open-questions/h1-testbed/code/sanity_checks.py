#!/usr/bin/env python3
"""Pre-registered numerical sanity checks for h1-testbed Theorems 1 to 4."""
import math
import numpy as np


def dp_lpp(w):
    """Compute inclusive LPP table G[(0,0),(x,y)] and leftmost parent."""
    nx, ny = w.shape
    g = np.empty_like(w)
    g[0, 0] = w[0, 0]
    for x in range(1, nx):
        g[x, 0] = g[x - 1, 0] + w[x, 0]
    for y in range(1, ny):
        g[0, y] = g[0, y - 1] + w[0, y]
    for x in range(1, nx):
        for y in range(1, ny):
            a = g[x - 1, y]
            b = g[x, y - 1]
            g[x, y] = w[x, y] + (a if a >= b else b)
    return g


def leftmost_geodesic(w, x0, y0):
    """Leftmost maximizing up-right path from (x0,y0) to (nx-1,ny-1)."""
    sub = w[x0:, y0:]
    # Run DP backward from top-right to get remaining weights
    nx, ny = sub.shape
    rem = np.empty_like(sub)
    rem[nx - 1, ny - 1] = sub[nx - 1, ny - 1]
    for x in range(nx - 2, -1, -1):
        rem[x, ny - 1] = sub[x, ny - 1] + rem[x + 1, ny - 1]
    for y in range(ny - 2, -1, -1):
        rem[nx - 1, y] = sub[nx - 1, y] + rem[nx - 1, y + 1]
    for x in range(nx - 2, -1, -1):
        for y in range(ny - 2, -1, -1):
            a = rem[x + 1, y]
            b = rem[x, y + 1]
            rem[x, y] = sub[x, y] + (a if a > b else b)
    path = [(x0, y0)]
    x, y = 0, 0
    while x < nx - 1 or y < ny - 1:
        if x == nx - 1:
            y += 1
        elif y == ny - 1:
            x += 1
        else:
            # Leftmost: prefer up (+e2) on ties, right (+e1) only if strictly larger
            if rem[x + 1, y] > rem[x, y + 1]:
                x += 1
            else:
                y += 1
        path.append((x0 + x, y0 + y))
    return path, rem[0, 0]


def test1_sandwich():
    rng = np.random.default_rng(20261207)
    N = 16
    kp = 7
    laws = {
        "Unif[0,1]": lambda s: rng.random(s),
        "N(0,1)": lambda s: rng.standard_normal(s),
        "Exp(1)+0.5N(0,1)": lambda s: rng.exponential(1.0, s) + 0.5 * rng.standard_normal(s),
    }
    print("=== Test 1: Monotone exit-height sandwich & column upper bound ===")
    for name, draw in laws.items():
        mono_viol = 0
        order_viol = 0
        sand_viol = 0
        col_viol = 0
        for _ in range(200):
            w = draw((N + 1, N + 1))
            g0 = dp_lpp(w[:kp, :])
            g1 = dp_lpp(w[1:kp, :])
            fk = g0[kp - 1, :] - g1[kp - 2, :]
            if np.any(np.diff(fk) < -1e-11):
                mono_viol += 1
            p0, val0 = leftmost_geodesic(w, 0, 0)
            p1, val1 = leftmost_geodesic(w, 1, 0)
            b_inc = val0 - val1
            y0 = min(y for x, y in p0 if x == kp)
            y1 = min(y for x, y in p1 if x == kp)
            if y1 > y0:
                order_viol += 1
            if not (fk[y1] - 1e-11 <= b_inc <= fk[y0] + 1e-11):
                sand_viol += 1
            tau1 = max(y for x, y in p0 if x == 0)
            col_ub = w[0, tau1] + np.sum(w[0, :tau1] - w[1, :tau1])
            if b_inc > col_ub + 1e-11:
                col_viol += 1
        print(f"  {name:18s}: mono_viol={mono_viol}, order_viol={order_viol}, "
              f"sand_viol={sand_viol}, col_viol={col_viol}")


def stationary_exp_box(rng, nx, ny):
    """Exact stationary Exp(1) cocycle on [0,nx]x[0,ny] at xi=(1/2,1/2).
    Returns h[x,y] = B((x,y),(x+1,y)) for 0<=x<nx, 0<=y<=ny,
    and v[x,y] = B((x,y),(x,y+1)) for 0<=x<=nx, 0<=y<ny.
    """
    w = rng.exponential(1.0, (nx, ny))
    h = np.empty((nx, ny + 1))
    v = np.empty((nx + 1, ny))
    # North boundary (y=ny) and East boundary (x=nx): i.i.d. Exp(1/2) (mean 2)
    h[:, ny] = rng.exponential(2.0, nx)
    v[nx, :] = rng.exponential(2.0, ny)
    # Propagate southwest: exact Burke recursion
    for x in range(nx - 1, -1, -1):
        for y in range(ny - 1, -1, -1):
            bt = h[x, y + 1]
            br = v[x + 1, y]
            wx = w[x, y]
            if bt >= br:
                h[x, y] = wx + (bt - br)
                v[x, y] = wx
            else:
                h[x, y] = wx
                v[x, y] = wx + (br - bt)
    return w, h, v


def test2_trapezoid():
    rng = np.random.default_rng(20261208)
    print("\n=== Test 2: Exact stationary Exp(1) trapezoid & quadrant (H1') ===")
    print(f"  Theory: sqrt(2/pi)={math.sqrt(2/math.pi):.4f}, "
          f"sqrt(8/(pi*e))={math.sqrt(8/(math.pi*math.e)):.4f}, alpha_lim=0.2500")
    for L, nsamp in [(16, 2000), (64, 1500), (256, 600)]:
        U = np.empty(nsamp)
        V = np.empty(nsamp)
        W = np.empty(nsamp)
        R = np.empty(nsamp)
        for s in range(nsamp):
            # Box of size 2L x 2L: origin of box is (-2L, 0), so
            # A=(-2L,0)->(0,0), B=(-L,0)->(L,0), (0,0)->(2L,0), C=(0,L)->(2L,L), D=(0,2L)->(2L,2L)
            _, h, v = stationary_exp_box(rng, 2 * L, 2 * L)
            # U_{0,L} = B((-2L,0),(-L,0)) - 2L = sum_{x=0}^{L-1} h[x, 0] - 2L
            U[s] = np.sum(h[:L, 0]) - 2.0 * L
            # V_{0,L} = B((0,L),(0,2L)) - 2L = sum_{y=L}^{2L-1} v[2L, y] - 2L
            V[s] = np.sum(v[2 * L, L:2 * L]) - 2.0 * L
            # Triangle for S~_L = B((-L,0),(0,0)) - 2L = sum_{x=L}^{2L-1} h[x, 0] - 2L
            # W_L = B((0,0),(0,L)) - 2L = sum_{y=0}^{L-1} v[2L, y] - 2L
            # R~_L = S~_L + W_L = B((-L,0),(0,L)) - 4L
            S_tilde = np.sum(h[L:2 * L, 0]) - 2.0 * L
            W_L = np.sum(v[2 * L, :L]) - 2.0 * L
            W[s] = W_L
            R[s] = S_tilde + W_L
        corr = np.corrcoef(U, -V)[0, 1]
        pA = np.mean(U > 0)
        pB = np.mean(-V > 0)
        pAB = np.mean((U > 0) & (-V > 0))
        alpha_est = pAB - pA * pB
        sig = 2.0 * math.sqrt(L)
        l1_ratio = np.mean(np.abs(W) / sig)
        sq_ratio = np.mean(np.abs((W / sig) ** 2 - 1.0))
        var_R_scaled = np.var(R) / (L ** (2.0 / 3.0))
        print(f"  L={L:3d} (n={nsamp:4d}): Corr(U,-V)={corr:.4f}, alpha={alpha_est:.4f}, "
              f"E|W/sig|={l1_ratio:.4f}, E|W^2/sig^2-1|={sq_ratio:.4f}, "
              f"Var(R~)/L^(2/3)={var_R_scaled:.3f}")


def trace_cocycle_geo(h, v, x0, y0, nx, ny):
    pts = set()
    x, y = x0, y0
    while x < nx and y < ny:
        pts.add((x, y))
        if h[x, y] < v[x, y]:
            x += 1
        else:
            y += 1
    return pts


def test3_gradient_inner_product():
    rng = np.random.default_rng(20261209)
    print("\n=== Test 3: t=0 gradient inner product nonpositivity ===")
    nx, ny = 40, 40
    ks = [1, 2, 3, 5]
    viol = {k: 0 for k in ks}
    sums = {k: [] for k in ks}
    for _ in range(400):
        _, h, v = stationary_exp_box(rng, nx, ny)
        geos = [trace_cocycle_geo(h, v, j, 0, nx, ny) for j in range(max(ks) + 2)]
        for k in ks:
            g0_plus = geos[0] - geos[1]
            g0_minus = geos[1] - geos[0]
            gk_plus = geos[k] - geos[k + 1]
            gk_minus = geos[k + 1] - geos[k]
            # Check inner product in Q_k = {x >= k, y >= 0}
            tot = 0
            cand = (g0_plus | g0_minus) & (gk_plus | gk_minus)
            for pt in cand:
                if pt[0] < k:
                    continue
                val0 = 1 if pt in g0_plus else -1
                valk = 1 if pt in gk_plus else -1
                prod = val0 * valk
                # Check exact I(pt) == [1, k]
                in_set = [j for j in range(k + 2) if pt in geos[j]]
                expected = -1 if in_set == list(range(1, k + 1)) else 0
                if prod != expected or prod > 0:
                    viol[k] += 1
                tot += prod
            sums[k].append(tot)
    for k in ks:
        arr = np.array(sums[k], dtype=float)
        print(f"  k={k}: violations={viol[k]}, mean<g0,gk>={arr.mean():.4f}, "
              f"frac(<0)={np.mean(arr < 0):.3f}")


def strip_map(w, I_north, u_max):
    """Given strip weights w of shape (K_len, N) and north boundary I_north of length K_len,
    compute Q_u = max_{k>=u} (G_{(u,0),(k,N-1)} - sum_{j=u}^{k-1} I_north[j]) and K_N(u)
    for 0 <= u <= u_max.
    """
    K_len, N = w.shape
    pref_I = np.concatenate([[0.0], np.cumsum(I_north)])
    Q = np.empty(u_max + 1)
    K = np.empty(u_max + 1, dtype=int)
    for u in range(u_max + 1):
        # DP on [u, K_len-1] x [0, N-1]
        sub = w[u:, :]
        L = K_len - u
        # dp[j] = G_{(u,0),(u+j, row)}
        dp = np.cumsum(sub[:, 0])
        for row in range(1, N):
            ndp = np.empty(L)
            ndp[0] = dp[0] + sub[0, row]
            for j in range(1, L):
                ndp[j] = sub[j, row] + (dp[j] if dp[j] > ndp[j - 1] else ndp[j - 1])
            dp = ndp
        # Value at k = u + j: dp[j] - (pref_I[u+j] - pref_I[u])
        scores = dp - (pref_I[u:K_len] - pref_I[u])
        best_j = int(np.argmax(scores))
        Q[u] = scores[best_j]
        K[u] = u + best_j
    I_south = I_north[:u_max] + Q[:u_max] - Q[1:u_max + 1]
    return I_south, Q, K


def test4_strip_operator():
    rng = np.random.default_rng(20261210)
    print("\n=== Test 4: N-row strip derivative, Dobrushin=1, and zero spectral gap ===")
    K_len = 220
    for N in [1, 3, 5]:
        deriv_viol = 0
        cons_viol = 0
        diffs = []
        h_step = 1e-6
        for _ in range(200):
            w = rng.exponential(1.0, (K_len, N))
            I_north = rng.exponential(2.0, K_len)
            I_south, Q, K = strip_map(w, I_north, 20)
            diffs.append(K[1] - K[0])
            # Conservation on L=20
            lhs = np.sum(I_south[:20])
            rhs = np.sum(I_north[:20]) + Q[0] - Q[20]
            if abs(lhs - rhs) > 1e-10:
                cons_viol += 1
            # Check finite-difference derivative for r in [0, K[1]+3]
            r_max = min(K[1] + 4, K_len - 1)
            for r in range(r_max):
                I_pert = I_north.copy()
                I_pert[r] += h_step
                I_s2, _, _ = strip_map(w, I_pert, 1)
                fd = (I_s2[0] - I_south[0]) / h_step
                expected = 1.0 if (K[0] <= r < K[1]) else 0.0
                if abs(fd - expected) > 1e-4:
                    deriv_viol += 1
        # Check ||f_L(T^(N)) - f_L||_2 vs 2*sqrt(N/L) at L=80
        L = 80
        sq_errs = []
        for _ in range(300):
            w = rng.exponential(1.0, (K_len, N))
            I_north = rng.exponential(2.0, K_len)
            _, Q, _ = strip_map(w, I_north, L)
            err = (Q[0] - Q[L]) / (2.0 * math.sqrt(L))
            sq_errs.append(err * err)
        l2_err = math.sqrt(np.mean(sq_errs))
        bound = 2.0 * math.sqrt(N / L)
        print(f"  N={N}: deriv_viol={deriv_viol}, cons_viol={cons_viol}, "
              f"mean(K(1)-K(0))={np.mean(diffs):.3f}, ||f_L(T)-f_L||_2={l2_err:.4f} <= {bound:.4f}")


if __name__ == "__main__":
    test1_sandwich()
    test2_trapezoid()
    test3_gradient_inner_product()
    test4_strip_operator()
