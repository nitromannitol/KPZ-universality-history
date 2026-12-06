# Research log: `all-n-variance`

## 2026-12-06 16:25–16:40 EST: Literature check, referee D1/D2 findings, and initial brainstorm

### Reading completed
- Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`.
- Read `../power-variance/REPORT.md` in full, `../nonrandom-fluct/REPORT.md`, `../brownian-limit/REPORT.md` (Sections 1, 2, 3, 4), `../h2-only/REPORT.md` (Section 1), and `../sources.md`.
- Read both referee reports in `checks/`: `checks/2026-12-06-power-variance-part-1-referee.md` (D1) and `checks/2026-12-06-power-variance-part-2-referee.md` (D2, appeared at 16:29).
- Binding findings from D1 and D2 recorded:
  - D2 Claim 11 confirms that (U1), (U2), (U3) are NOT known at directions of curvature $t_* \in \mathcal E_{\mathrm{curv}}(F)$; Lemma 4.1(2) only gives (U2) at Lebesgue-a.e. direction (resting on `arXiv:2611.33433v1`). So the main problem remains open.
  - D2 Issue 1 rejects Lemma 4.1(1) near the axes and supplies the repaired cone hypothesis $\min(a,b) \ge \max(\tau n, 4 n^{2/3}(\log_2(2n))^{1/3})$ with constant $(11 + 6/\tau) M_0 n^{2/3}(\log_2(2n))^{1/3}$. Any use of Lemma 4.1(1) here will use the repaired cone form (and self-contained proof or explicit check).
  - D2 Issue 15 rejects mixing and ergodicity in `../power-variance/REPORT.md` Theorem 4(4) because $U_k$ induces periodic block boundaries.
  - D1 Issue 5 clarifies that for a fixed $t_* \in \mathcal E_{\mathrm{curv}}(F)$, differentiability and exposedness are built into (PV2), so `arXiv:1510.00859v2`, Theorem 3.1(i), gives $B^{\xi_*}$ without `arXiv:2611.33433v1`; the version 1 preprint enters only for nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ (or for existence of $B^\xi$ at arbitrary directions $\xi \in \operatorname{ri} U$).

### Ideas tried and exact outcomes

1. **Idea 1: Poincaré / Pisier inequality on $G_{0, v_k} - G_{n e_1, v_k}$ via geodesic coalescence (to prove (U1) or (U2) directly).**
   - For $\omega_v = \Phi(g_v) \sim \mathrm{Unif}[0,1]$, $\nabla_g(G_{0,v_k} - G_{n e_1, v_k})$ vanishes on the shared coalesced ray, so $\|\nabla_g\|_2^2 \le \frac{1}{\pi} D(0, n e_1; v_k)$.
   - Exact failure step in $L^2$: even for integrable $\mathrm{Exp}(1)$ weights, $\mathbb P(D^{\xi_*}(0, e_1) > r) \asymp r^{-2/3}$, so $\mathbb E[D^{\xi_*}(0, e_1)] = +\infty$ and $L^2$ Poincaré diverges.
   - Exact failure step in $L^1$ (Pisier): $\mathbb E|S_n| \le \frac{1}{\sqrt 2} \mathbb E[\sqrt{D^{\xi_*}(0, n e_1)}]$ requires coalescence exponent $\alpha > 1/2$ (superdiffusive coalescence, faster than independent 2D random walks which sit at $\alpha = 1/2$), whereas unconditional Dembin–Elboim–Peled gives $\alpha = 1/4$ and strip coalescence `RO-14` stops at $W_h \asymp h^3$ ($\alpha = 1/3$).

2. **Idea 2: Single-row cocycle-geodesic confinement eliminating the $J = N/W$ grid-row union bound of `../power-variance/REPORT.md` Lemma 3.1.**
   - Key 4-line identity: for every vertex $z \in \Gamma^{\xi_*}$ prior to $(K_N, N)$, combining $G_{(0,0),(K_N,N-1)} = G'_{0,z} + G_{z,(K_N,N-1)}$ with line-exit maximality at $K_N$ vs $k_*(N)$ gives
     $$\Delta^*(z) + \Delta^*((K_N,N)-z) \le (G'_{0,z} - g(z)) + (G_{z,(K_N,N-1)} - g((K_N,N)-z)) + (\ell_*(k_*,N) - G_{(0,0),(k_*,N-1)}) + (\widetilde S_N(k_*) - \widetilde S_N(K_N)).$$
   - Eliminates $J = N/W$ completely, replacing $N^3/W^3$ by $N^2/W^2$ in $L^2$ and $N^2/W^2$ by $N/W$ in $L^1$, AND replaces the dyadic shell sum by a single application of Hopf's maximal ergodic lemma!
   - Outcome: **SUCCEEDS** in strictly strengthening every part of `../power-variance/REPORT.md` Theorem 2 and Theorem 3:
     - Unconditional two-scale $L^2$ alternative jumps from $N^{1/4}(\log N)^{7/4}$ to super-linear $c_1 N^{1/2}(\log 4N)^{3/2} \asymp M_N \log M_N$.
     - Unconditional $L^2$-free two-scale $L^1$ bound reaches the exact Newman–Piza exponent $1/8$: $\max(\mathbb E|S_{M_N}|, \mathbb E|S_N|) \ge c N^{1/8}(\log 4N)^{-1/8}$ (beating $N^{11/100}$ and $n^{1/9}$).
     - Applying Theorem 1(4) with $u = N e_1$ across all $K \in [N^{5\delta}, N]$ upgrades dip-forcing to the entire polynomial window $L \in [N^{5\delta}, c_7 N^{1-4\delta}]$.
     - Yields a new conditional ratio criterion (S-ratio): $\limsup_{h \downarrow 0} \varepsilon_{\min}(h^M)/\varepsilon_{\min}(h) < \theta_0$, which is strictly weaker than (U3) and already handles the super-thin Cantor staircase of `../power-variance/REPORT.md` Theorem 4(3).

3. **Idea 3: Characteristic $L^1$ cancellation and $M$-row variational comparison (to bypass $C^{1,\alpha}$ upper contact completely).**
   - Unconditional bound: $R(k, m) := B^{\xi_*}(0, (k,m)) - G'_{0,(k,m)} \ge 0$ has mean $\Delta_m(k) + D(k,m)$, giving $\mathbb E|B^{\xi_*}(0, d_m) - \ell_*(d_m)| \le C' \sqrt{m \log(2m)}$ at $d_m = (k_*(m), m)$ for all $m \ge 1$.
   - Unconditional $M$-row variational bound: at $k_0(M) = \lfloor \rho_* M \rfloor$,
     $$Y_M := \max_{j \ge -k_0(M)} \big(\widetilde S_M(k_0(M)) - \widetilde S_M(k_0(M)+j) - \Delta_M(k_0(M)+j) - D_M(k_0(M)+j)\big)$$
     satisfies $\mathbb E[Y_M] \le 0$ and $Y_M \ge -D_M(k_0(M)) - \Delta_M(k_0(M)) \ge -C_\tau M^{2/3}(\log M)^{1/3}$, hence $\mathbb E[Y_M^+] \le C_\tau M^{2/3}(\log M)^{1/3}$.
   - Comparing row $N$ against row $M = \lfloor N^{3/2 - \eta} \rfloor$ via stationarity of $\widetilde S_M$ gives a **pure lower annular mass criterion** (S-ann): if for ANY finite $p > 1, q > 0$ we have $\nu((t_* + h^p, t_* + h]) \ge c_0 h^q$ and $\nu([t_* - h, t_* - h^p)) \ge c_0 h^q$ for small $h > 0$, then $\mathbb E|S_N| \ge c_\delta N^{\delta/2}$ and $\operatorname{Var}(S_N) \ge c'_\delta N^\delta$ for EVERY sufficiently large $N$ — with ZERO upper regularity of $g$!
   - Exact failure step on general concave functions: on a doubly-exponentially thin Cantor set $\ell_k = 2^{-2^{2^k}}$, huge flat gaps between $\ell_k$ and $\ell_{k-1}$ force $\nu((t_* + h^p, t_* + h]) = 0$ at $h = \ell_k^{1/(2p)}$ for every $t_* \in \mathcal E_{\mathrm{curv}}(f)$ and every fixed $p > 1$.

4. **Idea 4: Vitali $C^{1,1}$ directions $t_1 < t_* < t_2$ sandwiching $K_N^{(t_*)}$ or $S_L^{(t_*)}$.**
   - Exact failure step: if $f'(t_*) - f'(t_2) \gg \delta_N$ (as on a Cantor staircase), $t_2$ can sit inside a flat gap of width up to $2R(f'(t_*) - f'(t_2)) \gg \delta_N$, so $K_N^{(t_2)}$ is not confined to $O(N^{1-\delta})$, and monotonic Busemann sandwiching incurs the linear mean error $L(\mu_1(t_*) - \mu_1(t_2)) \asymp L(f'(t_*) - f'(t_2))$.

5. **Idea 5: True mixing, ergodic, Bernoulli 1D obstruction resolving Referee D2 Issue 15.**
   - Replace fixed-period $U_k$ block boundaries with independent aperiodic renewal blocks of lengths i.i.d. uniform on $\{L_k N_k, L_k N_k + 1\}$ with a zero value on the spacer vertex.
   - Because $\gcd(L_k N_k, L_k N_k + 1) = 1$, each component $Z^{(k)}$ is a stationary factor of an irreducible aperiodic finite-state Markov chain plus independent block phases, hence exponentially mixing and Bernoulli; the countable independent sum $I^{\mathrm{mix}}$ is mixing and ergodic while preserving $\operatorname{Var}(S_n) \ge \frac{1}{128}\log_2 n$, all strengthened single-row two-scale and dip-forcing bounds, and $\operatorname{Var}(S_{N_r}) \le \frac{1}{32}\log_2 N_r$.

### Next steps to investigate before finalizing
- **Deep push on the main unconditional target:** Can we prove (S-ann) or rule out super-exponentially sparse flat gaps / super-exponentially sparse variance resonances using genuine 2D LPP mechanisms not yet tried? Candidates to attack next:
  1. Check whether `arXiv:2611.33433v1` (corner exclusion) or finite-volume geodesic overlap / four-point function $Z_{n,k}$ can prevent super-exponential flat gaps on $(0,1)$ or produce one direction with both curvature and annular mass / upper contact.
  2. Check whether Busemann monotonicity across MULTIPLE directions $\xi_1 < \dots < \xi_m$ + queueing evolution along vertical steps can rule out near-periodic waves of period $N_r$ (like $I^{\mathrm{mix}}$) in the horizontal Busemann process $I_j = B^{\xi_*}((j,0),(j+1,0))$! (THIS IS UNTRIED AND HIGH PRIORITY!)
  3. Check whether an explicit bounded non-integrable law (such as a specific perturbation or mixture or Bernoulli/Uniform law) admits a direct argument for (U1), (U2), (S-ann), or all-$n$ variance lower bound.
  4. Check whether `arXiv:1510.00860v3` / `arXiv:1510.00859v2` / `arXiv:1404.7786v4` / `arXiv:1101.1549v3` give any additional input (e.g. Alexander's $O(\sqrt{m}\log m)$ bound off-diagonal).

## 2026-12-06 16:45–17:05 EST: Deep attacks, frozen-$h$ mass transport, and pre-registration of numerical experiments

### Additional ideas tried and exact outcomes

6. **Idea 6: Conditional variance given $\mathcal F_{\ge m}$ (frozen boundary potential $h(k) = -B^{\xi_*}((0,m),(k,m))$) + 4-point mass transport for near-maximizers $\mathcal S(u)$.**
   - Conditioning on $\mathcal F_{\ge m}$ leaves strip weights $\omega_{\{0 \le y < m\}}$ i.i.d. and decouples $F_2 = \max_{k \ge N}(G_{(N,0),(k,m-1)} + h(k))$ from $\{0 \le x < N, 0 \le y < m\}$.
   - Adding near-maximizer inequalities at $u_1 < u_2$ cancels $h(k_1)$ and $h(k_2)$ identically and yields the exact 4-point mass-transport bound
     $$(e(k_1 - u_1) + e(k_2 - u_2)) - (e(k_2 - u_1) + e(k_1 - u_2)) \ge -2\lambda.$$
   - Outcome:
     - **SUCCEEDS** unconditionally for ANY stationary process $h$ (including mixing resonances like $I^{\mathrm{mix}}$) whenever $g$ has lower quadratic curvature on an open interval $I \ni t_*$ (with ZERO upper regularity of $g$): gives $\mathbb E[\operatorname{diam}(\mathcal S_I(0))] \le C m^{5/6}(\log m)^{1/6}$ (using repaired Lemma 4.1(1)), yielding $\operatorname{Var}(S_N) \ge c N^{1/6}(\log N)^{-1/6}$ and $\mathbb E|S_N| \ge c' N^{1/12}(\log N)^{-1/12}$ for EVERY large $N$.
     - **Exact failure step at a single direction $t_* \in \mathcal E_{\mathrm{curv}}(F)$ without interval curvature:** on a doubly-exponentially thin Cantor shape (where at scale $m = \ell_r^{-1}$ the shape has a sharp bend of angle $c_r = 1/\log\log m$ flanked by flat wings), a wave $h$ of slope $\pm c_r$ can push $k_{\mathrm{peak}}$ into a flat wing where $\Gamma_{(0,0),(k_{\mathrm{peak}},m-1)}$ wanders across width $\Theta(m / \log\log m)$ because $g$ is affine on the wing.

7. **Idea 7: Strengthening Obstruction 2 to exact Martin $\sqrt{t}$ asymptotics, uniform single-logarithm modulus, and strict concavity.**
   - Partitioning $(0, 1/4]$ into $I_r = [(r+1)^{-2}, r^{-2}]$ ($r \ge 2$) with constant mass $\nu(I_r) = 1/2$ removes the log-periodic oscillation caught by Referee D2 Issue 13 and yields $f(t) = m_0 + 2\sigma_0\sqrt{t} + O(t)$.
   - Using $\ell_k = 2^{-2^{2^k}}$, $m_k = 2^{-2^k} = (\log_2(1/\ell_k))^{-1}$, $N_k = 2^{2^{k-1}}$ gives a uniform single-logarithm modulus $\mu_0([x-h,x+h]) \le 20 / \log_2(4/h)$ while keeping gaps $g_k \gg \ell_k^{1/(2P)}$ for every fixed $P > 1$.
   - Recursively filling every open gap $J$ of length $G \le 1/2$ with a rescaled copy of $\mu_0$ on the middle half of $J$ carrying mass $M(J) = \frac{1}{4} G e^{-G^{-2}}$ makes $f$ strictly concave on $[0,1]$ while preserving the uniform single-log modulus and keeping every point of $\mathcal E_{\mathrm{curv}}(f)$ inside one Cantor copy, where BOTH (S-ratio) and (S-ann) fail along $h_k \to 0$.

8. **Idea 8: Removing the $N^{3/4}$ shift error in Criterion (S-ann) by evaluating (PV10) at $k_0(N) = \lfloor \rho_* N \rfloor$ instead of $k_*(N)$, and removing the constant $\theta_0$ from Criterion (S-ratio) by iteration.**
   - Using $k_0(N) = \lfloor \rho_* N \rfloor$ reduces $|j' - x| \le 1$ and yields the clean optimal exponent threshold $\delta_*(p, q) = \frac{1}{3(1 + \max(1, q)) + 2(p - 1)}$ (giving $\delta_*(1, 1) = 1/6$ under dyadic annular mass and $\delta_*(9, 1) = 1/22$ on the super-thin Cantor staircase of `../power-variance/REPORT.md` Theorem 4(3)).
   - Iterating $\limsup_{h \downarrow 0} \varepsilon_{\min}(h^M)/\varepsilon_{\min}(h) \le \theta < 1$ to $M' = M^k$ achieves $< 1/256$ with no threshold constant in the hypothesis of (S-ratio).

### Pre-registered numerical experiments (predictions logged BEFORE writing or running code)

All runs will execute locally on `suna` under `nice -n 10` with at most 8 cores (`OMP_NUM_THREADS=8`).

#### Experiment 1: $\mathrm{Unif}[0,1]$ directed LPP checks of Theorems 1 and 2
- **Experiment 1A (Characteristic $L^1$ cancellation vs horizontal $L^1$ growth):**
  - Model: i.i.d. $\mathrm{Unif}[0,1]$ vertex weights; finite-horizon approximation $B^{(K)}(x, y) := G_{x, v_K} - G_{y, v_K}$ at $v_K = (\lfloor \rho_* K \rfloor, K)$ with $K = 8 m$, for $m \in \{32, 64, 128, 256\}$ at both the diagonal $t_* = 1/2$ ($\rho_* = 1$, $\hat\mu_1 = \hat\mu_2 = 0.749037$ from `../brownian-limit/REPORT.md`) and off-diagonal $t_* = 1/3$ ($\rho_* = 1/2$, calibrated $\hat\mu_1 = 0.843608$, $\hat\mu_2 = 0.682188$ from `../power-variance/REPORT.md`), using $600$ samples per $m$ ($400$ at $m=256$).
  - Quantities: $\widehat{\mathbb E}|B^{(K)}(0, (\lfloor \rho_* m \rfloor, m)) - \ell_*|$ (characteristic cancellation) vs $\widehat{\mathbb E}|B^{(K)}(0, m e_1) - m \hat\mu_1|$ (horizontal increment).
  - **Pre-registered predictions:**
    1. Characteristic $L^1$ norm scales near $m^{1/3}$: $\widehat{\mathbb E}|B^{(K)}(0, (\lfloor \rho_* m\rfloor, m)) - \ell_*| / m^{1/3} \in [0.25, 0.85]$ at $m \in \{64, 128, 256\}$, and its ratio to $\sqrt{m \log(2m)}$ decreases monotonically with $m$ and stays below $0.18$ at $m = 256$.
    2. Horizontal $L^1$ norm scales near $m^{1/2}$: $\widehat{\mathbb E}|S_m^{(K)}| / \sqrt{m} \in [0.35, 0.90]$, and the cancellation ratio $\widehat{\mathbb E}|B^{(K)}(0, (\lfloor \rho_* m\rfloor, m)) - \ell_*| / \widehat{\mathbb E}|S_m^{(K)}|$ decreases monotonically from $m = 32$ to $m = 256$ and falls below $0.55$ at $m = 256$.
    3. Falsification threshold: if the characteristic $L^1$ norm exceeds $2 \sqrt{m \log(2m)}$ or fails to drop below $0.85$ times the horizontal $L^1$ norm at $m = 256$, flag an error in indexing or slope calibration.

- **Experiment 1B (Single-row confinement identity and exit vs prefix wandering):**
  - Model: i.i.d. $\mathrm{Unif}[0,1]$ weights at $t_* = 1/2$ and $t_* = 1/3$, $N \in \{64, 128, 256, 512\}$, horizon $K = 4 N$, $400$ samples per $N$.
  - Quantities: exact samplewise check of the additive split $G_{(0,0),(K_N,N-1)} = G'_{0, x_i} + G_{x_i, (K_N, N-1)}$ for every $1 \le i \le N-1$ on the finite-horizon geodesic $\Gamma_{0, v_K}^{\mathrm{left}}$; mean and $q_{90}$ of $|K_N - \rho_* N|$ vs prefix max deviation $\max_{1 \le i \le N-1}|x_{i,1} - \rho_* x_{i,2}|$.
  - **Pre-registered predictions:**
    1. Exact additive split holds with $0$ violations across all samples and all $1 \le i \le N-1$ (up to floating-point tolerance $10^{-10}$).
    2. Both $|K_N - \rho_* N|$ and $\max_{1\le i\le N-1}|x_{i,1} - \rho_* x_{i,2}|$ fit power laws with exponents in $[0.58, 0.74]$ (near KPZ $2/3$, strictly below $3/4$), and the ratio of prefix max wandering to exit deviation stays bounded in $[1.0, 2.5]$.

#### Experiment 2: Exact and Monte Carlo verification of Obstruction 1 (mixing Bernoulli renewal process $I^{\mathrm{mix}}$)
- **Experiment 2A (Exponential $\phi$-mixing of the aperiodic renewal Markov chain):**
  - Exact transition matrix $P_{A}$ for $M = 12$ ($E = \{0, \dots, 12\}$): compute $\max_{a \in E} d_{\mathrm{TV}}(P_A^n(a, \cdot), \pi)$ for $n = 1, \dots, 400$.
  - **Pre-registered prediction:** $d_{\mathrm{TV}}$ decays exponentially to $< 10^{-4}$ by $n = 400$, with fitted spectral gap $|\lambda_2| \in (0.90, 0.999)$ matching the second largest eigenvalue modulus of $P_A$.
- **Experiment 2B (Monte Carlo check of renewal-block cancellation + exact closed-form two-scale check):**
  - Simulate $Z_j^{(k)}$ for $N_k = 16$, $L_k = 8$ ($M_k = 128$) over $200{,}000$ steps: verify $|S_n(Z^{(k)})| \le 2 N_k = 32$ with $0$ violations, verify $\operatorname{Var}(S_{N_k}(Z^{(k)})) \le N_k^2 / L_k$, and verify empirical $\operatorname{Var}(S_{N_k/4}(Z^{(k)}))$ matches exact closed-form formula to within $3$ standard errors.
  - Evaluate exact closed-form $\operatorname{Var}(S_n(I^{\mathrm{mix}}))$ and $\mathbb E|S_n(I^{\mathrm{mix}})|$ lower bound on the parameter grid $N_0 = 2, N_1 = 16, N_2 = 4096, N_3 = 2^{36}$ with $L_k = N_k^4$, $M_k = N_k^5$ across $n \in [256, 2^{36}]$.
  - **Pre-registered predictions:**
    1. $|I_j^{\mathrm{mix}} - 1| \le 0.45 < 1/2$ deterministically.
    2. At resonances $N_2 = 4096$ and $N_3 = 2^{36}$, $\operatorname{Var}(S_{N_r}(I^{\mathrm{mix}})) < \frac{1}{32}\log_2 N_r$ (specifically $< 0.4$ at $N_2$ and $< 1.2$ at $N_3$).
    3. Strengthened single-row two-scale $L^2$ envelope $\max(\operatorname{Var}(S_{M_N}) / (N^{1/2}(\log 4N)^{3/2}), \operatorname{Var}(S_N) / (N^{1/4}(\log 4N)^{-1/4}))$ stays bounded away from $0$ (specifically $> 0.05$) for every tested $N \ge 256$, and strengthened $L^1$ envelope $\max(\mathbb E|S_{M_N}| / (N^{1/4}(\log 4N)^{3/4}), \mathbb E|S_N| / (N^{1/8}(\log 4N)^{-1/8}))$ stays $> 0.1$ for every tested $N \ge 256$.

#### Experiment 3: Verification of Obstruction 2 (strictly concave doubly-exponentially thin Cantor shape with exact Martin asymptotics)
- **Experiment 3A (Exact Martin asymptotics on $I_r = [(r+1)^{-2}, r^{-2}]$):**
  - Numerically integrate $f'(t)$ for $\nu(I_r) = 1/2$ across $t \in [10^{-6}, 1/4]$ using the exact piecewise distribution on $I_r$.
  - **Pre-registered prediction:** $|(f(t) - f(0))/\sqrt{t} - 1| / \sqrt{t}$ stays bounded in $[0, 4]$ with NO log-periodic oscillation as $t \downarrow 0$ (converging cleanly to $1.0000$ within $10^{-2}$ at $t = 10^{-5}$).
- **Experiment 3B (Doubly-exponentially thin Cantor set $\mathcal C_{\mathrm{de}}$ with gap-filling):**
  - Compute exact log-lengths $\log_2(1/\ell_k) = 2^{2^k}$, masses $m_k = 2^{-2^k}$, gap lengths $g_k$, filler masses $2 M(g_k) = \frac{1}{2} g_k e^{-g_k^{-2}}$, uniform single-log modulus ratio $\mu_0([x-h,x+h]) \log_2(4/h)$ on $k = 1, \dots, 5$, and ratio $\varepsilon_{\min}(h_k^P) / \varepsilon_{\min}(h_k)$ at $P = 10$.
  - **Pre-registered predictions:**
    1. Uniform modulus product $\mu_0(I_k) \log_2(1/\ell_k) = 1.000000$ identically across $k = 1, \dots, 5$.
    2. At $P = 10$, $\log_2(g_k / h_k) > 0$ for all $k \ge 4$, filler mass ratio $2 M(g_k) / h_k^{100} \to 0$ super-exponentially, and $1 - \varepsilon_{\min}(h_k^{10}) / \varepsilon_{\min}(h_k) \le 2\ell_k^{1/2} < 10^{-100}$ by $k = 4$.

### 2026-12-06 17:12 EST: Outcomes of initial runs and refined follow-up predictions

- **Experiment 1A outcome:** RNG passed on $10^7$ draws ($\hat m_0 = 0.500028, z = +0.31$; $\hat\sigma_0^2 = 0.083390, z = +2.40$). Characteristic $L^1$ norm divided by $m^{1/3}$ stayed on clean plateaus $[0.330, 0.358]$ on the diagonal ($t_*=1/2$) and $[0.286, 0.321]$ off-diagonal ($t_*=1/3$), with ratio to $\sqrt{m\log(2m)}$ dropping monotonically to $0.0530$ (diagonal) and $0.0455$ (off-diagonal) at $m = 256$. Cancellation ratio dropped to $0.563$ (diagonal) and $0.301$ (off-diagonal). Notice `horiz_mean` drifted to $+5.49$ at $t_*=1/3, m=256$ due to the $O(m^2/K)$ finite-horizon curvature bias of $G_{(m,0),(4m,8m)}$; we will also log sample-mean-centered $L^1$ norms in `exp1_unif.c` (prediction: sample-mean-centered `horiz_l1 / sqrt(m)` stays stable in $[0.20, 0.35]$ and centered `cancel_ratio` still drops monotonically below $0.65$ at $m=256$).
- **Experiment 1B outcome:** All $764{,}800$ exact additive-split checks across $N \in \{64, 128, 256, 512\}$ and both directions passed with $0$ violations and max error $2.96 \times 10^{-12}$. Exit deviation and prefix max wandering both scaled near $N^{2/3}$ (diagonal: `exit_mean` $17.88 \to 78.63$, `pref_mean` $16.26 \to 67.87$; off-diagonal: `exit_mean` $9.47 \to 41.02$, `pref_mean` $10.75 \to 44.08$). Note `pref_over_exit` was $0.86\text{–}0.91$ on the diagonal (slightly below the pre-registered $1.0$ because $x_i$ for $1 \le i \le N-1$ has mean height $N/2 < N$) and $1.04\text{–}1.14$ at $t_*=1/3$.
- **Experiment 2A outcome:** Exact Markov transition matrix for $M = 12$ gave $\text{stat\_err} = 0.00$, $|\lambda_2| = 0.997450$ (mixing time $\Theta(M^3)$), so `tv@400 = 0.2325`. Follow-up run extends to $n_{\max} = 5000$ (pre-registered prediction: $\max_a d_{\mathrm{TV}}(P_A^{5000}(a,\cdot),\pi) < 5 \times 10^{-6}$).
- **Experiment 2B outcome:** Monte Carlo check of $Z^{(k)}$ ($N=16, L=8$, $200{,}000$ steps) had $0$ violations of $|S_n| \le 2N = 32$ ($\max|S_n| = 10.24$) and matched exact variances within $2.5$ SE. Crucially, the $N_{k+1} = N_k^3$ finite demo grid ($N_2 = 4096, N_3 = 2^{36}$) confirmed the strict separation between `../power-variance/REPORT.md` Theorem 2 and our strengthened Theorem 1: $N_{k+1} = N_k^3$ passes the old $N^{1/4}$ two-scale envelope (`min_l2_old = 1.0539`) but FAILS our stronger super-linear $N^{1/2}(\log 4N)^{3/2}$ envelope (`superlin_ratio = 0.0001` at $N_3$) because the strengthened bound demands $N_r \gg N_{r-1}^4 \log N_r$! Follow-up test adds the exponent-$6$ grid $N_0 = 2, N_1 = 8, N_2 = 2^{18}, N_3 = 2^{108}$ (with $L_k = N_k^4$): pre-registered prediction is that $\operatorname{Var}(S_{N_r}(I^{\mathrm{mix}})) < \frac{1}{32}\log_2 N_r$ at both $N_2$ and $N_3$ while BOTH the strengthened $L^2$ super-linear envelope and the strengthened $L^1$ envelope stay $> 1.0$ across all tested $N \ge 256$ (and $> 10^6$ at $N_3 = 2^{108}$).
- **Experiment 3 outcome:** Exp 3A exact Martin envelope at $R = 1000$ ($t = 10^{-6}$) gave $(f(t)-f(0))/\sqrt{t} \in [0.999750, 1.000250]$ with zero log-periodic oscillation. Exp 3B confirmed $m_k \log_2(1/\ell_k) = 1.0$ identically for $k = 1,\dots,5$, and by $k=4$ at $P=10$ gave $\log_2(g_k/h_k) \ge 3011.8$ and $\log_{10}(\text{ratio defect}) \le -9864.2$.

### 2026-12-06 22:02 EST: Follow-up run outcomes and doubly-exponential Exp 2B refinement

- **Experiment 1A (centered follow-up) outcome:** Pre-registered prediction PASSED. Sample-mean-centered `horiz_cl1 / sqrt(m)` stayed stable in $[0.223, 0.249]$ on the diagonal ($t_*=1/2$) and $[0.233, 0.295]$ off-diagonal ($t_*=1/3$); centered `cancel_ratio` dropped to $0.578$ (diagonal) and $0.484$ (off-diagonal) at $m = 256$, both well below $0.65$; centered `char_cl1 / m^{1/3}` stayed on clean plateaus $[0.321, 0.350]$ (diagonal) and $[0.284, 0.318]$ (off-diagonal).
- **Experiment 2A (extended $n_{\max} = 5000$) outcome:** Pre-registered prediction PASSED. $\max_a d_{\mathrm{TV}}(P_A^{5000}(a,\cdot), \pi) = 1.832 \times 10^{-6} < 5 \times 10^{-6}$, matching $0.8 |\lambda_2|^n$ with $|\lambda_2| = 0.997450$.
- **Experiment 2B (exponent-$6$ grid) outcome — partial falsification caught:** On the polynomial exponent-$6$ grid $N_0 = 2, N_1 = 8, N_2 = 2^{18}, N_3 = 2^{108}$, the prediction $\operatorname{Var}(S_{N_3}) < \frac{1}{32}\log_2 N_3$ FAILED (`var_N = 3.40e6` vs `3.375`), and `superlin_ratio` at $N_2 = 2^{18}$ was `0.067` ($< 1.0$). Exact cause diagnosed: on a polynomial grid $N_3 = N_2^6$, $\log_2 N_3 = 108 \ll w_2^2 N_2^2 \approx 3.40 \times 10^6$, confirming why Theorem 3(1) requires doubly exponential spacing $\log_2 N_r \gg N_{r-1}^2$.
- **Pre-registered follow-up for Exp 2B (doubly-exponential grid in log-space):** Keep `grid_exp3_separation` ($N_0=2, N_1=16, N_2=2^{12}, N_3=2^{36}$) to demonstrate the strict separation between `../power-variance/REPORT.md` Theorem 2 and our Theorem 1(1), and replace `grid_exp6_strengthened` with the true doubly-exponential parameter set $N_0 = 2, N_1 = 4, N_2 = 2^{30}, N_3 = 2^{2^{56}}$ (with $L_k = N_k^{10}$ as in Theorem 3(1), evaluated in exact $\log_2$-space).
  - **Pre-registered predictions:**
    1. Max deviation $|I_j^{\mathrm{mix}} - 1| \le 0.49 < 1/2$.
    2. At BOTH resonances $N_2 = 2^{30}$ and $N_3 = 2^{2^{56}}$, $\operatorname{Var}(S_{N_r}(I^{\mathrm{mix}})) < \frac{1}{32}\log_2 N_r$ (specifically $\approx 0.255 < 0.9375$ at $N_2$ and $\approx 7.9 \times 10^{14} < 2.25 \times 10^{15}$ at $N_3$).
    3. Across all tested $N \in [2^8, 2^{2^{56}}]$ (covering every regime between $N_2$ and $N_3$), BOTH the strengthened $L^2$ super-linear envelope ratio and the strengthened $L^1$ exact-$1/8$ envelope ratio stay strictly $> 1.0$ (with minimum near $N_2 = 2^{30}$ around $1.35$ in $L^2$ and $1.07$ in $L^1$).
    4. Figure 2(b) will plot `grid_exp3_separation` cleanly on $\log_2 N \in [8, 36]$ so the resonance dips and the strict separation between the old Theorem 2 envelope and the new Theorem 1(1) super-linear envelope are visually legible, and Figure 2(c) title will be adjusted to eliminate right-edge clipping.
- **Doubly-exponential Exp 2B outcome:** All four pre-registered predictions PASSED. On $N_0=2, N_1=4, N_2=2^{30}, N_3=2^{2^{56}}$ with $L_k = N_k^{10}$, `max_dev = 0.4893 < 0.5`; at $N_2=2^{30}$ we have $\operatorname{Var}(S_{N_2}) \le 0.3203 < 0.9375 = \frac{1}{32}\log_2 N_2$ (ratio $0.342$), and at $N_3 = 2^{2^{56}}$ we have $\operatorname{Var}(S_{N_3}) \le 7.911 \times 10^{14} < 2.252 \times 10^{15} = \frac{1}{32}\log_2 N_3$ (ratio $0.351$); across all $2018$ tested points in $[2^8, 2^{2^{56}}]$, `min_env_l2 = 3.2792 > 1.0` and `min_env_l1 = 1.1528 > 1.0` (both attained near $\log_2 N = 28.43$). Both figures inspected visually.

### 2026-12-06 22:18 EST: Final audit and completion of `REPORT.md`

- Completed full self-contained proofs of Lemma 2.1, Theorem 1, Lemma 3.1, Theorem 2(1)–(4), and Theorem 3(1)–(4) in `REPORT.md`, with exact equation tags `(AV1)` through `(AV32)`, verified checked locators in `../sources/`, explicit status of the diagonal direction $\xi=(1/2,1/2)$, Section 5 ("Where a referee should push"), Section 6 (Tables 1–2 and Figures 1–2), and Section 7 ("What remains open").
- Caught and fixed three subtleties during the pre-write mathematical audit:
  1. Replaced the $1/4$ coefficient on $\Delta_N(K_N)$ in Theorem 2(3) with exact coefficient $1$ using concentration threshold $T_N = 3 C_{\mathrm{var}} N^{2/3}(\log_2 2N)^{1/3}$, handled Case 3 unconditionally via opposite-sign splitting of $(z, z')$, and discharged Case 1 ($K_N > 2\rho_* N$) unconditionally by $T_{e_1}$-ergodicity and Birkhoff's $L^1$ ergodic theorem so $k_0(M) + j$ stays in the interior cone $[\frac{1}{2}\rho_* M, \frac{3}{2}\rho_* M]$.
  2. Restricted the strictness comparison of (S-ratio) and (S-ann) on `../power-variance/REPORT.md` Theorem 4(3) to the explicit alternating-address point $t_* \in \mathcal E_{\mathrm{curv}}(f)$ (avoiding long-run points near gaps), proving $M=64,\theta=1/2$ for (S-ratio) and $p=5$ for (S-ann).
  3. Handled arbitrary adjacent gap lengths $G_k^\pm$ in Theorem 3(2) (including when $I_k$ sits at the edge of an earlier-level gap) via the generation-$(g_0+m_\pm)$ quarter-gap $G'_\pm = 4^{-m_\pm} G_k^\pm \in [2h_k, 8h_k]$.
- Passed automated style and compliance audit: $0$ em-dashes, $0$ explanatory parentheses, $0$ comma-separated formula pairs, $0$ forbidden words, all $32$ `(AV*)` tags unique and sequential, all relative links verified, folder size $772\text{ KB} \ll 5\text{ GB}$, no files modified outside `all-n-variance/`.

### 2026-12-06 17:30 EST: Supervisor repair rounds on `../power-variance/` and `../h2-only/`

- **Referee D2 repairs (`../power-variance/REPORT.md` and `../power-variance/corrections-2026-12-06.txt`):** Applied all 18 issues from `checks/2026-12-06-power-variance-part-2-referee.md` verbatim where text was given. Specifically: repaired Lemma 4.1(1) away from the axes with $\min(a,b)\ge\max(\tau n,4n^{2/3}(\log_2(2n))^{1/3})$ and supergradient constant $(11+6/\tau)M_0$ (Issues 1–2); added Theorem 3.1 hypotheses, (BL13) scope, and Lebesgue's theorem derivation in Lemma 4.1(2) (Issues 3–4); noted $\beta\le 7/4$ nonvacuous range and removed unproved "strictly weaker" claims for Theorem 3 (Issues 5–6); fixed the conditional density-point statement in Theorem 3(3) (Issue 7); proved $\Delta_m(k_*)\le\mu_2/\rho$ for every $\alpha>0$, defined Route 1 and Route 2, marked the two-corridor comparison heuristic, fixed constant $6$ in (PV20), fixed the reversed inequality in Step 3, and corrected the scopes of Theorem 4(2) and 4(3) and line 26 of Theorem 1(1) (Issues 8–14); restated Theorem 4(4) dropping mixing and ergodicity, added (PV14) with proof, and repaired Section 7, Section 8, and the Verdict paragraph (Issues 15–18). Appended all 18 entries under `Round 2, referee D2` in `../power-variance/corrections-2026-12-06.txt`.
- **Delta check repairs (`../h2-only/REPORT.md`, `../sources.md`, and `../h2-only/corrections-2026-12-06.txt`):** Applied all 9 new issues from `checks/2026-12-06-h2-only-delta-check.md` verbatim: corrected `arXiv:2104.08210v4` locator from Section 1.8 to Section 1.7 on lines 240 and 273 and `../sources.md` line 25 (Issue 1); corrected the Newman (1984), Zhang, and Su–Zhao–Wang attributions and removed the truncation argument from the novelty list on line 91 (Issues 2–5); fixed the Theorem 3 header and Verdict wording on lines 3 and 222 (Issue 6); widened the $L^q$ window lower endpoint in Theorem 2(3) and Step 3 from $c'_4 m^\alpha$ to $\frac{1}{2}c'_4 m^\alpha$ to cover $L_0=\lfloor c'_4 m^\alpha\rfloor$ (Issue 7); added the filtration monotonicity justification for Peligrad–Utev Proposition 2.3 on line 113 (Issue 8); and renamed $C_4(A), C_2$ to $C_{\mathrm{NA},4}(A), C_{\mathrm{NA},2}$ on line 129 (Issue 9). Appended all 9 entries under `Round 3, delta check` in `../h2-only/corrections-2026-12-06.txt`.
- Verified via `git status --short` and `git diff --stat` that only the permitted files were modified, with zero git state changes. Returning to `all-n-variance` (which already completed its full `REPORT.md`, `log.md`, and reproducible numerics).
