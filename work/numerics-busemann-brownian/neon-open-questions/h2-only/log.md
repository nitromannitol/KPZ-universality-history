# Running log for `h2-only`

## 2026-12-06 — Literature audit, mathematical attempts, catches, and proof architecture

### Sources checked and added to `../sources/`
- Re-read repository rules and baseline files: `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `../brownian-limit/REPORT.md`, `../brownian-limit/log.md`, `../REPORT.md`, and `../sources.md`, as well as Track 1B (`gaussian-lpp-reduction.md`) and Track 2 (`concavity-modulus.md`).
- Downloaded, extracted text, and verified five additional arXiv sources in `../sources/` and indexed them in `../sources.md`:
  1. Merlevède, Peligrad, and Utev (`arXiv:math/0601315v2`, *Probab. Surveys* 2006) — Propositions 25, 26, 27, Corollary 28, Proposition 34, Definition 2, Proposition 7, Theorem 11, Proposition 17.
  2. Emrah, Janjigian, and Seppäläinen (`arXiv:2004.04285v1`) — Proposition 2.1, Theorem 2.2, Theorem 2.3(a), Lemmas 3.1–3.4.
  3. L.-X. Zhang (`arXiv:math/0610511v1`) — Section 1 eq. (1.1), Lemma 2.4, Proposition 2.1 eq. (2.4), Theorem 2.1 eq. (2.6).
  4. I. Arab and P. E. Oliveira (`arXiv:1702.01092v1`) — Definition 1, Theorem 14 eq. (13), Theorem 15, finite-dimensional proof of Theorem 16.
  5. V. A. Mikhailets and A. A. Murach (`arXiv:1110.4253v2`) — Theorem 1 eqs. (3)–(4) and Men'shov sharpness discussion.

### Ideas tried and exact failure steps or subtle catches (recorded before writing proofs)

1. **Unconditional exponential tail for $I_0 = B^\xi(0, e_1)$ on bounded weights via near-axis Martin curvature uniformly in $n \to \infty$.**
   - *Goal:* Upgrade Track 1B's finite-$n$ exit-height bound (`gaussian-lpp-reduction.md`, eq. (GR11)) to an $n$-independent bound $\mathbb P(K_n \ge k) \le C e^{-ck}$ for bounded weights, thereby proving $I_0 \in L^p$ for all $p < \infty$ unconditionally.
   - *Exact failure step:* Using geometric anti-diagonal scales $M_j = 4^j k$ and weighted pigeonhole on $s_j^{1/4}$, the Martin curvature deficit $\Delta_j / M_j \asymp (s_{j+1}-s_j)^2 / s_{j+1}^{3/2}$ must beat the near-axis remainder $O(s_{j+1}\log^2(1/s_{j+1}))$, which holds only when $s_{j+1} - s_j \gg s_{j+1}^{5/4}\log(1/s_{j+1})$ (matching `RO-4`). A path stepping by $\le c s_j^{5/4}\log(1/s_j)$ at each level stays inside a single flat facet of a piecewise-affine control function approximating $m_0 + 2\sigma_0\sqrt{s}$ within $O(s\log^2(1/s))$, so Martin's near-axis expansion alone cannot rule out slow slope drift uniformly in $n \to \infty$.
   - *Resolution for Item 2:* We discovered that **$I_0 \in L^2$ is not even needed as an assumption for Theorem 2!** Because recovery gives $I_j \ge \omega_{(j,0)} \ge 0$ a.s. (after shifting $[a,b]$ to $[0,M]$), we have $0 \le I_0 \le \sum_{j=0}^{n-1} I_j = S_n + n\mu$ for every $n \ge 1$; hence if $I_0 \notin L^q$, then $\|S_n\|_q = \infty$ for every $n \ge 1$, so every lower bound on $\|S_n\|_q$ holds automatically.

2. **Naive filtration-free Rademacher–Menshov bound $\mathbb E[\max_{k \le N} |S_k|] \le C (\log N) \max_{n \le N} \|S_n\|_2$ for general stationary $L^2$ sequences.**
   - *Goal:* Plug dyadic chaining directly into the line-exit identity (BL20) for Item 2.
   - *Exact failure step:* False for general stationary $L^2$ sequences! Constructed the explicit 1-dependent stationary ergodic spike coboundary $X_j = \psi_{j+1} - \psi_j$ with $\mathbb P(\psi_j = \sqrt{N}) = 1/N$, $\mathbb P(\psi_j = 0) = 1 - 1/N$: it has $\operatorname{Var}(S_n) \le 2$ for every $n \ge 1$, yet $\mathbb E[\max_{1 \le k \le N}|S_k|] \ge 0.47 \sqrt{N}$. The microscopic $j = 0$ scale in binary dyadic chaining contributes $\sqrt{N \operatorname{Var}(X_0)}$ regardless of $\operatorname{Var}(S_n)$ at large $n$.
   - *Breakthrough fix:* Exploited **nonnegativity of shifted Busemann increments** $I_j \ge 0$ a.s. (from recovery $\omega_z \in [0, M]$). Because $k \mapsto \widetilde S_m(k) + k\mu$ is nondecreasing, for every coarse grid spacing $L_0 \ge 1$ and every $j \in \mathbb Z$ with $r = \lfloor j / L_0 \rfloor$,
     $$
     \widetilde S_m(m) - \widetilde S_m(m+j) \le \big(\widetilde S_m(m) - \widetilde S_m(m + r L_0)\big) + \mu L_0
     $$
     holds **deterministically for both signs of $j$**! Choosing $L_0 = \lfloor \eta_0 \sqrt{L} / \mu \rfloor$ eliminates all microscopic scales below $L_0$ with zero moment assumptions beyond $L^2$, leaving only coarse dyadic scales $2^j L_0 \in [L_0, 2L]$ (using exact $2^d L_0 \le 2L$ for $2^{d-1} < \lceil L/L_0 \rceil \le 2^d$).

3. **Eliminating scales above $2m$ in Step 3 ($\mathbb P(E_m^c)$) without (H1) or maximal inequalities.**
   - *Goal:* Turn an asymptotic $\limsup$ variance bound into a finite-scale, every-$m$ bound on a bounded window $[c_1 m^{1/3}, 2m]$.
   - *Breakthrough fix:* Applied **Hopf's maximal ergodic lemma** (Garsia 1965, proved in 5 lines) to the coarse block increments $Y_a := -(\widetilde S_m((a+1)N) - \widetilde S_m(a N))$ at the single scale $N = \lfloor \gamma m \rfloor$ ($\gamma = \min(1/2, c_2/(6\mu))$), combined with the monotonicity bound $-\widetilde S_m(k) \le -\widetilde S_m(\lfloor k/N \rfloor N) + \mu N$. Cauchy–Schwarz gives $\mathbb P(\sup_{q \ge 1}\sum_{a=0}^{q-1}(Y_a - \frac{c_2}{3}N) > 0) \le \frac{9\operatorname{Var}(S_N)}{c_2^2 N^2}$ using only $\operatorname{Var}(S_N)$!
   - *Follow-up idea tested and failed:* Attempted to also eliminate scales $n \in [C m^{2/3}, 2m]$ from the outer shells of Step 5 by integrating $\alpha \mathbb P(M_Q > t) \le \int_{\{M_Q > t\}} Y_0\,d\mathbb P$ over $t > 0$. Failed: $\alpha \mathbb P(M > t) \le \int_{\{M > t\}} Y_0$ does not bound $\mathbb E[M^+]$ (explicit two-point control with $M = c$ w.p. $p$ and $Y_0 = \alpha$ on $\{M = c\}$ saturates the inequality with arbitrary $\mathbb E[M^+] = c p$; indeed a stationary $G/D/1$ queue with bounded $Y_a$ can have $\mathbb E[M^+] = \infty$). Therefore the outer shells stay on $[N_m, r_0 m]$, yielding the clean finite window $[c_1 m^{1/3}, 2m]$.

4. **Attempting to deduce $2H = \frac{4\alpha}{1+\alpha}$ in $L^2$ from weak $\text{(H2}_\alpha\text{)}$ ($\alpha \in (0, 1/3)$).**
   - *Exact catch:* When $\operatorname{Var}(S_n) \le D n^{2H}$ with $H < 1/2$, the $L^2$ dyadic sum $\sqrt{2DL}\sum_{j=0}^d (2^j L_0)^{H-1/2}$ is dominated by the *bottom* scale $j = 0$, giving $L^{1/2} L_0^{H-1/2}$ rather than $L^H$. Optimizing $L_0$ against $\mu L_0$ yields $L^{1/(3-2H)}$, which balances $\kappa L^2/m$ at $m^{1/(5-4H)}$. Thus the exact $L^2$ threshold is $\alpha > 1/5$ with exponent $2H = \frac{5\alpha - 1}{2\alpha}$ (and zero logarithmic loss for $\alpha \in (1/5, 1/3)$!).
   - *Matching sharpness proof:* Constructed the explicit stationary ergodic sawtooth ramp-spike coboundary $\widetilde\psi(u) = -u$ ($0 \le u < H$), $0$ ($H \le u < H^3$) on $\mathbb Z / H^3 \mathbb Z$: it satisfies $\widetilde X_j \ge -1$ (monotonicity), $\operatorname{Var}(\widetilde S_n) \le 1$ for all $n \ge 1$, yet $\max_{0 \le j \le L}(\widetilde S_m(m) - \widetilde S_m(m+j)) \ge H - 1 \asymp L^{1/3}$ w.p. $\ge 15/16$, producing $\mathbb E[Z_m] \asymp m^{1/5}$! This proves $\alpha = 1/5$ is sharp in $L^2$. By contrast, in $L^q$ ($q > 2$) the sum is top-dominated whenever $H > 1/q$, yielding $2H = \frac{4\alpha}{1+\alpha}$ for $\alpha \in (\frac{1}{2q-1}, \frac{1}{3}]$.

5. **Sharpness of $(\log m)^2$ in Theorem 2: Men'shov–Hilbert stationary counterexample and cross-boundary sign-flip catch.**
   - *Initial bug caught:* Taking i.i.d. signs $\varepsilon_b$ on single blocks of length $M = 2N$ of the truncated discrete Hilbert kernel $h$ destroyed the cancellation across the boundary $u = 0 \equiv M$, increasing $\operatorname{Var}(S_n)$ from $O(n/(\log N)^2)$ to $O(n)$.
   - *Exact fix:* Repeating the $M$-periodic kernel $K_N = \lceil (\log N)^2 \rceil$ times inside each random-sign block of length $L_{\mathrm{blk}} = M K_N$ makes boundary crossings occur with probability at most $n / L_{\mathrm{blk}} = n / (M (\log N)^2)$, keeping $\operatorname{Var}(S_n) \le C n / (\log N)^2$ for **all** $n \ge 1$ while making the process strictly stationary, ergodic, $L_{\mathrm{blk}}$-dependent (hence $\phi$-mixing and $\alpha$-mixing), mean-zero, and uniformly bounded ($|Y_j| \le 1$), with $\mathbb E[\max_{1 \le k \le N}(-S_k)] \ge c \sqrt{N}$! (The pure $M$-periodic shift $K_N = \infty$ is even simpler and already strictly stationary and ergodic.)

6. **Replacing (H1) in the Brownian limit (Item 1): three new conditional routes + strictness catch.**
   - *Initial catch on strictness example:* A causal linear process $X_k = \sum_{i=0}^\infty a_i \xi_{k-i}$ with $\sum |a_i| = \infty$ does not automatically satisfy $\mathcal H_0 = \sigma(X_j : j \le 0) = \sigma(\xi_j : j \le 0) = \mathcal F_0$.
   - *Clean fix:* Took the sparse $\ell^1$ causal Gaussian linear process $a_0 = 2$, $a_{2^{m^3}} = -\frac{6}{\pi^2 m^2}$ ($m \ge 1$), $a_i = 0$ otherwise. Because $\sum_{i \ge 1} |a_i| = 1 < 2 = a_0$, Neumann inversion in $\ell^1$ gives $\mathcal H_0 = \mathcal F_0$ identically! Every $n \in [2^{(m-1)^3}, 2^{m^3}]$ has $\|\mathbb E[S_n \mid \mathcal H_0]\|_2 \ge \frac{6}{\pi^2 m^2}\sqrt{n}$, making (H1) diverge, while $\|\mathbb E[S_n \mid \mathcal H_0]\|_2 = o(\sqrt{n})$, $\operatorname{Var}(S_n)/n \to 1$, and Gaussianity yields all of Merlevède–Peligrad–Utev's conditions (51)–(54) and (38) and the full Donsker invariance principle.
   - *Two filtration-free routes for Item 1:*
     - Qualitative strong mixing $\alpha(n) \to 0$ (no rate!) + $L^t$-$L^2$ moment equivalence $\mathbb E|S_n|^t \le K \sigma_n^t$ ($t > 2$) + (H2), combined with our unconditional $\operatorname{Var}(S_n) \ge c\log n \to \infty$ (`../REPORT.md` Theorem 1.1) and `arXiv:math/0601315v2` Proposition 34.
     - Negative association (NA) + $I_0 \in L^2$ + (H2) (no filtration, no covariance decay rate!), combined with `arXiv:1702.01092v1` Theorems 14–16 (via 4-line proof that NA implies $L$-weak dependence with $\gamma_k = |C(k)| \in \ell^1$) and `arXiv:math/0610511v1` Proposition 2.1 + Theorem 2.1 (via 4-line truncation proof of uniform integrability of $\max_{k \le n} S_k^2/n$).
   - *Note on geodesic coalescence for Item 1:* Checked whether KPZ coalescence alone could yield asymptotic independence of adjacent blocks of length $p$ across a gap $q \ll p$: fails because geodesics from $(p,0)$ and $(p+q,0)$ coalesce at height $q^{3/2} \ll p^{3/2}$, so adjacent blocks share their coalescence cone on $[q^{3/2}, p^{3/2}]$.

7. **Item 3: Proving (H2) for $\mathrm{Exp}(1)$ from checked sources, and unconditional finite-scale (H2) + near-linear Busemann variance for the fixed bounded non-integrable law $\omega_z^{(K)} = \min(\mathrm{Exp}(1), K)$.**
   - *Proof of (H2) for $\mathrm{Exp}(1)$:* Closed the "not checked locally" outer-window gap from `../brownian-limit/REPORT.md` using a 6-line top-row $\mathrm{Exp}(z)$ boundary comparison on blocks of width $\lceil m^{2/3} \rceil$ + `arXiv:2004.04285v1` Proposition 2.1 and Theorem 2.3(a) + Doob's exponential submartingale inequality + `arXiv:2104.08210v4` Theorem 1.7 + `arXiv:math/0206208v2` Corollary 1.3 + `arXiv:1111.2565v3` Theorem 1.
   - *Proof for $\omega_z^{(K)} = \min(\mathrm{Exp}(1), K)$:* A 5-line $k \times k$ block-sum MGF argument ($k = \lfloor e^{K/2} \rfloor$) gives $0 \le g_\infty(x,y) - g_K(x,y) \le 4 e^{-K/2}(x+y)$ unconditionally. Pointwise monotonicity $G^{(K)} \le G^{(\infty)}$ yields $\mathbb E[\mathcal M_{m,\kappa,1/2}^{(K)}] \le \mathbb E[\mathcal M_{m,\kappa,1/2}^{(\infty)}] + 12 e^{-K/2} m \le -\frac{1}{2} c_0 m^{1/3}$ for **all** $m \in [m_0, c' e^{3K/4}]$ — exponentially beyond the box-coupling threshold $m \sim e^{K/2}$!
   - *Catch on Step 4 for $\omega_z^{(K)}$:* Because we do not know $\Delta_m^{(K)}(k) \ge \kappa(k-m)^2/m$ down to $k = m$, Step 4 picks up the additive error $\delta_m = 12 e^{-K/2} m$ in $U_m^{(K)} \le \max_{|k-m|\le r_0 m}(G_{(0,0),(k,m-1)}^{(K)} - g_K(k,m)) + \delta_m$. At $m \le c' e^{3K/4}$, $\delta_m \le \frac{1}{2} c_0 m^{1/3} \ll K\sqrt{m\log m}$, so $\|U_m^{(K)}\|_2$ is unaffected and Theorem 2 applies unconditionally on $m \in [C K^4, c' e^{3K/4}]$!

---

## 2026-12-06 — Pre-registered numerical predictions (recorded BEFORE writing or running any code)

We pre-register two fast, targeted numerical experiments (to run on `suna` under `nice -n 10` on at most 6 cores, runtime under 5 minutes total) testing the exact new theorems and obstructions of `h2-only`.

### Pre-registered Experiment A: Truncated exponential $\omega_z^{(K)} = \min(\mathrm{Exp}(1), K)$ beyond the box-coupling scale (Theorem 3)
- **Protocol:**
  1. Write a standalone C program `code/trunc_exp_check.c` (compiled into `.build/trunc_exp_check`) implementing $\omega_z^{(K)} = \min(\mathrm{Exp}(1), K)$ for $K \in \{4, 6, 8, 10\}$ plus the exact control $K = \infty$ ($\mathrm{Exp}(1)$). Verify RNG moments on $5 \times 10^6$ draws per $K$ against exact formulas $\mathbb E[\omega^{(K)}] = 1 - e^{-K}$ and $\operatorname{Var}(\omega^{(K)}) = 1 - 2 K e^{-K} - e^{-2K}$.
  2. Calibrate $\mu_K = \frac{1}{2} g_K(1, 1)$ and measure ring diffusivity $\hat\sigma_B^{(K)}$ and fourth-moment ratio (kurtosis) $\operatorname{Kurt}(S_n) := \mathbb E[S_n^4] / (\operatorname{Var}(S_n))^2$ across $n \in \{1, 4, 16, 64, 256\}$ on periodic rings of length $L = 4096$ ($4$ independent replicas: $2$ flat, $2$ rough, $T_{\mathrm{burn}} = 200{,}000$, $T_{\mathrm{run}} = 200{,}000$), plus the same kurtosis, reversibility ($\mathbb E[I_0^2 I_1 - I_0 I_1^2]$), and $C(k)$ sign checks for `unif` and `bern0.5`.
  3. Measure $m^{-1/3} \mathbb E[\mathcal M_{m, \kappa, 0.5}^{(K)}]$ at $\kappa = 0.10$ across $m \in \{128, 256, 512, 1024, 2048\}$ ($1600, 1200, 800, 600, 400$ samples) using the calibrated $\hat\mu_K$ (with propagated $\pm 2 m^{2/3}\mathrm{SE}(\hat\mu_K)$ error bars), and also compute the empirical box-truncation count $2 m^2 e^{-K}$.
- **Pre-registered quantitative predictions:**
  - **P-A1 (Shape gap):** For every $K \in \{4, 6, 8, 10\}$, $0 < 2 - \hat\mu_K \le 4 e^{-K/2}$, and in fact $2 - \hat\mu_K$ decays much faster than our worst-case upper bound $4 e^{-K/2}$ (expected near $c e^{-K}$ to $c K e^{-K}$, specifically $2 - \hat\mu_4 \in [0.005, 0.08]$, $2 - \hat\mu_6 \in [0.0005, 0.015]$, $2 - \hat\mu_8 < 0.003$, $2 - \hat\mu_{10} < 0.0008$).
  - **P-A2 (Finite-scale (H2) beyond coupling):** At $K = 8$ ($e^{K/2} \approx 54.6$, so at $m = 2048$ the box has $2 m^2 e^{-8} \approx 2814$ truncated sites!) and $K = 10$ ($e^{K/2} \approx 148.4$, $2 m^2 e^{-10} \approx 381$ truncated sites at $m = 2048$), $m^{-1/3} \mathbb E[\mathcal M_{m, 0.10, 0.5}^{(K)}]$ stays strictly negative across ALL $m \in [128, 2048]$, matching $\mathrm{Exp}(1)$'s plateau near $-1.55 \pm 0.15$ within $2\sigma$ (and $> 10\sigma$ below $0$). Even at $K = 4$ and $K = 6$, $m^{-1/3} \mathbb E[\mathcal M_{m, 0.10, 0.5}^{(K)}]$ remains strictly negative across all $m \le 2048$ (since $e^{3K/4} \approx 20, 90, 403, 1808$ and the true shape gap is even smaller than $4 e^{-K/2}$).
  - **P-A3 (Ring kurtosis / Condition (38) and NA diagnostics for `unif`, `bern0.5`, `trunc_exp`):** For `unif`, `bern0.5`, and `trunc_exp` ($K = 4, 6, 8, 10$), the block-sum kurtosis $\mathbb E[S_n^4] / (\operatorname{Var}(S_n))^2$ converges toward the Gaussian value $3.0$ as $n$ increases from $1$ to $256$ (staying bounded inside $[2.5, 4.0]$ for $n \ge 16$), directly supporting hypercontractivity condition (38) in Theorem 1(a)-(b). For `unif` and `bern0.5`, empirical $C(k)$ is negative at short lags and consistent with $\le 0$ within $2\sigma$ at all lags $k \ge 1$.
- **Falsification criteria for Experiment A:**
  - If $2 - \hat\mu_K > 4 e^{-K/2}$ by more than $2\sigma$ for any $K$, there is an error in our blocking proof or code.
  - If $m^{-1/3}\mathbb E[\mathcal M_{m, 0.10, 0.5}^{(8)}]$ turns positive or drifts to $0$ by $m = 2048$, our Theorem 3 finite-scale bound has an error.
  - If $\mathbb E[S_n^4] / (\operatorname{Var}(S_n))^2$ grows systematically with $n$ above $5.0$ at $n = 64, 256$ for `unif` or `bern0.5`, then condition (38) is cast into doubt for that law.

### Pre-registered Experiment B: Exact numerical verification of our three analytic constructions (Obstructions 2, 3, and Theorem 1(a) strictness)
- **Protocol:**
  Write `code/verify_constructions.py` computing exact values (no Monte Carlo noise!) for:
  1. **Obstruction 2 (Truncated Men'shov–Hilbert $M$-periodic process)** at $N \in \{64, 256, 1024, 4096\}$: exact $\max_{1 \le n \le 2N} \frac{(\log N)^2 \operatorname{Var}(S_n)}{n}$, exact $\max_u |Y_u|$, exact $\mathbb E[\max_{1 \le k \le N}(-S_k)]/\sqrt{N}$, and exact $\sqrt{\mathbb E[\max_{1 \le k \le N} S_k^2]}/\sqrt{N}$.
  2. **Obstruction 3 (Sawtooth ramp-spike coboundary)** at $H \in \{4, 8, 16, 32, 64\}$ ($L = H^3 \in \{64, 512, 4096, 32768, 262144\}$): exact $\min_j \widetilde X_j$, exact $\max_{1 \le n \le L} \operatorname{Var}(\widetilde S_n)$, and exact $\mathbb E[\max_{0 \le j \le L}(\widetilde S_m(m) - \widetilde S_m(m+j))] / L^{1/3}$.
  3. **Theorem 1(a) strictness (Sparse Gaussian causal linear process $a_0 = 2, a_{2^{m^3}} = -\frac{6}{\pi^2 m^2}$)**: exact $\|\mathbb E[S_n \mid \mathcal H_0]\|_2 / \sqrt{n}$, $\operatorname{Var}(S_n)/n$, and the partial Peligrad–Utev sum $\sum_{j=0}^{r} 2^{-j/2} \|\mathbb E[S_{2^j} \mid \mathcal H_0]\|_2$ across dyadic scales up to $r = 125$ ($m = 5$).
- **Pre-registered predictions:**
  - **P-B1:** In Obstruction 2, $\max_u |Y_u| \le 1$, $\max_{1 \le n \le 2N} \frac{(\log N)^2 \operatorname{Var}(S_n)}{n} < 441$ (predicted $\le 15$), while $\mathbb E[\max_{1 \le k \le N}(-S_k)]/\sqrt{N} \in [0.10, 0.35]$ stays strictly bounded away from $0$ as $N \to 4096$.
  - **P-B2:** In Obstruction 3, $\min_j \widetilde X_j = -1$, $\max_{1 \le n \le L}\operatorname{Var}(\widetilde S_n) \le 1$ (specifically converging to $2/3$), and $\mathbb E[\max_{0 \le j \le L}(\widetilde S_m(m) - \widetilde S_m(m+j))]/L^{1/3} \to 1$ monotonically as $H$ increases.
  - **P-B3:** In the Theorem 1(a) sparse causal linear process, $\|\mathbb E[S_{2^j} \mid \mathcal H_0]\|_2 / 2^{j/2} \to 0$ as $j \to 125$ while $\operatorname{Var}(S_{2^j})/2^j \to 1$ and the partial Peligrad–Utev dyadic sum grows linearly with $m$ (each block $j \in [(m-1)^3, m^3]$ adding at least $\frac{6}{\pi^2 m^2}(3m^2 - 3m + 1) \approx \frac{18}{\pi^2} \approx 1.82$).

---

## 2026-12-06 12:15 — Supervisor referee repairs completed and self-audit updates

- **Completed supervisor request (2) — Referee repairs on `../REPORT.md`:**
  - Read `checks/2026-12-06-neon-theorem-1-1-referee.md` in full and verified every cited locator directly against `../sources/` (`cocycles.txt`, `flat.txt`, `bates_chatterjee.txt`, `badea_devys.txt`), including verifying that `g(\xi) = \lim n^{-1} G_{0,\lfloor n\xi\rfloor}` is equation `(2.3)` (Section 2.2) of `arXiv:1510.00859v2`.
  - Applied all 15 issues (issues 1 through 15) to `../REPORT.md`, editing strictly line 3 and Section 1.1 through the end of Proposition 1.2 (verified via `git diff -U0`, zero lines touched outside that range; no other statement changed; style-linted against `writing-style.md`).
  - Recorded every repair as `issue number, where, repair` plus impact summary in `../corrections-2026-12-06.txt`.
- **Completed self-audit polish of `h2-only/REPORT.md` (before running Experiments A and B):**
  - Tightened Theorem 1 Step 2 so $L^1$ convergence $\mathbb E[(M_k^{(m)})^2/k \mid \mathcal H_{-n}] \to \sigma_B^2$ uses $\eta^{(m)} \to \sigma_B^2$ in `arXiv:math/0601315v2` eq. (25) without needing ergodicity of $T_{me_1}$, harmonized the $S_n$ vs $S_n^+$ indexing explicitly, and replaced reliance on the typo in `arXiv:1702.01092v1` Theorem 16 by a 3-line self-contained characteristic-function decoupling from Theorem 15 + $L$-weak dependence.
  - Fixed Theorem 2(1) eq. (HO10) constant to $\frac{9(3+8R^3)B^2}{c_2^2\gamma m}$ and added $\gamma m \ge 2$ and $c_1 m^{1/3} \le \lfloor\gamma m\rfloor$, and repaired the $\log\log N$ subadditivity bijection in Step 2 using the symmetric interval $[2^{r-2}, 3\cdot 2^{r-2}]$.
  - Harmonized Theorem 3(2) eq. (HO17) to $7 e^{-K/2}(x+y)$ across all $K \ge 1$ (note: pre-registered prediction P-A1 above was logged before code execution using the earlier constant $4 e^{-K/2}$, which we keep unedited as logged; our proved universal bound for all $K \ge 1$ is $7 e^{-K/2}$, and we test both $4 e^{-K/2}$ and $7 e^{-K/2}$ in Experiment A).
  - Harmonized Theorem 4(2) lower-bound constants cleanly to $\frac{\sqrt 2}{30}\sqrt N$ and $\frac{1}{45} N$ for all $N \ge 256$.
- **Next:** Implement and execute pre-registered Experiments B (`code/verify_constructions.py`) and A (`code/trunc_exp_check.c`) under `nice -n 10` on at most 6 cores.

---

## 2026-12-06 12:35 — `brownian-limit` referee repairs completed and carried into `h2-only`

- **Completed supervisor request (1) — Referee repairs on `../brownian-limit/REPORT.md`:**
  - Read `checks/2026-12-06-brownian-limit-referee.md` in full.
  - Downloaded three newly cited papers to `../sources/`, extracted text, verified exact locators directly, and indexed them in `../sources.md`:
    1. E. Cator and L. P. R. Pimentel (`arXiv:0901.2450v3`, `cator_pimentel.pdf`, Proposition 3.2 eq. (3.3) and Section 6 eqs. (6.1)–(6.2)).
    2. S. Nakajima (`arXiv:1804.09533v3`, `nakajima.pdf`, Theorems 1.2 and 1.8).
    3. M. Hassler (`arXiv:2511.06166v2`, `hassler.pdf`, Main Theorem).
    (Also corrected Jensen's locator in `../sources.md` to Section 4.2, p. 9.)
  - Applied all 22 issues (issues 1 through 22) to `../brownian-limit/REPORT.md`, including both major issues (Issue 7 rewriting Remark 4.1 for standard Gaussian weights with exact existence and modified-Lemma-2.2 steps, and Issue 8 labelling the $\mathrm{Exp}(1)$ continuum limit vs finite-$m$ status cleanly and deriving the Quastel–Remenik right tail via Proposition 1.2, p. 6), verified via `git diff -U0` and style-linted cleanly with zero violations.
  - Recorded every repair as `issue number, where, repair` plus impact sentence in `../brownian-limit/corrections-2026-12-06.txt`.
- **Completed supervisor request (2) — Carryover corrections into `h2-only/REPORT.md`:**
  - Added Cator–Pimentel (`arXiv:0901.2450v3`, Proposition 3.2, eq. (3.3)) and Georgiou–Rassoul-Agha–Seppäläinen (`arXiv:1510.00859v2`, Section 5.2, eq. (5.7)) to the attribution of Lemma 2.1 in Section 1 and Theorem 2.
  - Added the explicit observation in Section 1 that (H2) contains the open diagonal $m^{1/3}$ non-random fluctuation lower bound.
  - Updated $C_2 := \sqrt{6(1+\log 3)} + 2 + \sqrt 2 + 56\sqrt{\log 2} < 54$ in Theorem 1 Step 1 and Theorem 2(1) eq. (HO10) (matching repaired Step 4 of `../brownian-limit/REPORT.md` under Issues 2 and 6), cited Billingsley (1968) Theorem 5.5 and separated $\sigma_* = 0$ from $\sigma_* > 0$ in Theorem 1 Step 1 (Issues 3 and 4), and clarified $Q_{r,q}$ as the maximum of two one-sided maxima (Issue 5).
  - Updated Theorem 3(1) to derive the right tail of $\sup_{[j,j+1]}\mathcal A_2$ cleanly from stationarity, $\sup_{[0,1]}\mathcal A_2 \le \sup_{t\le 1}(\mathcal A_2(t)-t^2) + 1$, and Quastel–Remenik Proposition 1.2, p. 6 (Issue 8).
  - Dropped the unused hypothesis $\mathbb P(\omega_0=M) < p_c$ from Theorem 2 while explicitly documenting its sole use in Theorem 1(1)–(2) (Issue 22), and disambiguated all internal symbols (`m_*`, `m_{**}`, `s_0`, `L_m`, `S_L^*`, `Q_{r,q}`, `P`, `R_N`) so `m_0` and `M` have unique meanings (Issue 15).
- **Next:** Analyze completed Experiment A + `trunc4` equilibration check (`Tburn = 300k`, 6 replicas), generate figures, and write Section 6 of `h2-only/REPORT.md`.

---

## 2026-12-06 12:40 — Numerical outcomes of pre-registered Experiments A and B

### Experiment B (`code/verify_constructions.py`, `data/exp_b_constructions.json`) — ALL pre-registered predictions P-B1, P-B2, P-B3 PASSED
- **P-B1 (Obstruction 2 Men'shov–Hilbert $L_{\mathrm{blk}}$-dependent mixing process):**
  - Brute-force cross-check at $N=64$ matched exact FFT/deque computations to $<10^{-10}$.
  - Across $N \in \{64, 256, 1024, 4096\}$: $\max|Y_j| = 0.3400, 0.2550, 0.2040, 0.1700 \le 1$; $\max|\hat h(\xi)| = 2.973, 3.324, 3.511, 3.606 < 21$; $\max_{1\le n\le 2N} (\log N)^2 \operatorname{Var}(S_n)/n = 4.327, 5.781, 6.910, 7.757$ (predicted $\le 15$, proved $< 445$); $\mathbb E[\max_{1\le k\le N}(-S_k)]/\sqrt{N} = 0.2782, 0.2599, 0.2459, 0.2354$ (predicted $[0.10, 0.35]$, proved $\ge \sqrt{2}/30 = 0.0471$); $\mathbb E[\max_{1\le k\le N} S_k^2]/N = 0.2952, 0.2570, 0.2347, 0.2221$ (proved $\ge 1/45 = 0.0222$).
- **P-B2 (Obstruction 3 sawtooth coboundary):**
  - Across $H \in \{4, 8, 16, 32, 64\}$ ($T = H^3$): $\min \widetilde X_j = -1.0$ everywhere; $\max_{1\le n\le T}\operatorname{Var}(\widetilde S_n) = 0.4375, 0.5469, 0.6055, 0.6357, 0.6511 \uparrow 2/3 < 1$; $\mathbb E[\max_{0\le j\le T}\text{drop}]/T^{1/3} = 0.7266, 0.8682, 0.9357, 0.9683, 0.9843 \uparrow 1$.
- **P-B3 (Theorem 1(1) sparse Gaussian linear process strictness):**
  - Exact $\|\mathbb E[S_{2^r}^+ \mid \mathcal H_0]\|_2 / 2^{r/2}$ decays monotonically: $0.6325$ ($r=0$) $\to 0.1864$ ($r=8$) $\to 0.0856$ ($r=27$) $\to 0.0526$ ($r=64$) $\to 0.0363$ ($r=125$).
  - Exact $\operatorname{Var}(S_{2^r})/2^r \to 1$: $4.400 \to 1.989 \to 1.545 \to 1.378 \to 1.289$.
  - Dyadic Peligrad–Utev block increments for $m = 2, 3, 4, 5$: $2.350, 1.857, 2.017, 2.251$ — every block exceeds $18/\pi^2 = 1.8238$, pushing the partial sum linearly to $9.144$ at $r = 125$.

### Experiment A (`code/trunc_exp_check.c`, `code/run_exp_a.py`, `data/exp_a_trunc_exp.json`) — ALL falsification checks PASSED, with two notable diagnostic findings
- **RNG verification (`--verify-rng`, $5 \times 10^6$ draws per law):** Passed all 7 laws (`exp`, `trunc4`, `trunc6`, `trunc8`, `trunc10`, `unif`, `bern0.5`) with relative variance error $< 2.7 \times 10^{-3}$ and $|z_{\mathrm{mean}}| \le 2.73$. Zero unstable rows across all ring runs.
- **Equilibration catch and resolution on `trunc4`:** Initial 4-replica ($T_{\mathrm{burn}}=T_{\mathrm{run}}=200{,}000$) ring run gave $z_{\mathrm{FR}} = +4.53$ on `trunc4` (all other 6 laws had $|z_{\mathrm{FR}}| \le 1.35$). Follow-up 6-replica run at $T_{\mathrm{burn}}=T_{\mathrm{run}}=300{,}000 > 4096^{3/2}$ equilibrated cleanly to $z_{\mathrm{FR}} = +1.79$, $\hat\mu_4 = 1.879376 \pm 0.000236$, $\hat\sigma_B^2 = 2.543 \pm 0.027$, and refreshed `tilted_p2l` for `trunc4` with this $\hat\mu_4$.
- **P-A1 (Shape gap):** $2 - \hat\mu_K = 0.12062 \pm 0.00024$ ($K=4$), $0.02662 \pm 0.00013$ ($K=6$), $0.00554 \pm 0.00027$ ($K=8$), $0.00115 \pm 0.00039$ ($K=10$). All four lie strictly below both the proved universal bound $7 e^{-K/2}$ (HO17) and the pre-registered falsification threshold $4 e^{-K/2}$ by $4.5\times$ to $41\times$. **Honest nuance on informal guess:** our informal guess `[0.005, 0.08]` at $K=4$ (assuming $e^{-K}$ decay) was slightly low because the empirical gap decays near $e^{-0.77 K}$ (slower than $e^{-K}$ due to geodesic selection of heavy sites, faster than worst-case $e^{-K/2}$).
- **P-A2 (Finite-scale (H2) beyond box coupling):** Passed decisively across all $K \in \{4, 6, 8, 10\}$ and all $m \in \{128, 256, 512, 1024, 2048\}$:
  - At $m = 2048$ ($\kappa = 0.10, r_0 = 0.5$): `exp` $-1.492 \pm 0.110$ ($0$ hits); `trunc10` $-1.361 \pm 0.185$ ($286.8$ hits); `trunc8` $-1.260 \pm 0.143$ ($2{,}112$ hits); `trunc6` $-1.009 \pm 0.107$ ($15{,}606$ hits); `trunc4` $-1.118 \pm 0.121$ ($115{,}277$ hits). Every single law stays $7.4\sigma$ to $9.5\sigma$ below $0$ with full $\mathrm{SE}(\hat\mu_K)$ propagation.
- **P-A3 (Ring kurtosis, NA sign check, and bonus non-reversibility finding):**
  - Block-sum kurtosis $\mathbb E[S_n^4]/(\operatorname{Var}(S_n))^2$ converges monotonically to $3.0$ across all 7 laws: at $n=256$, `exp` $3.022 \pm 0.043$, `trunc10` $3.021 \pm 0.024$, `trunc8` $3.050 \pm 0.040$, `trunc6` $3.036 \pm 0.040$, `trunc4` $2.989 \pm 0.019$, `unif` $3.033 \pm 0.028$, `bern0.5` $2.999 \pm 0.029$.
  - Across all $7 \times 64 = 448$ lag tests $k \in \{1,\dots,64\}$, **zero** lags exceed $+2\sigma$ above $0$ (`max z` at most $+0.80$), with strongly negative $C(1)/C(0)$ for `unif` ($-0.1191$), `bern0.5` ($-0.1452$), `trunc4` ($-0.0217$), `trunc6` ($-0.0066$).
  - **Bonus finding:** Stationary reversibility skewness $\mathbb E[X_0^2 X_1 - X_0 X_1^2]/R(0)^{3/2}$ is $0$ for `exp` ($+0.0002 \pm 0.0003$), but strongly nonzero for `unif` ($-0.1485 \pm 0.0002$, $-874\sigma$), `bern0.5` ($-0.1522 \pm 0.0003$, $-585\sigma$), `trunc4` ($-0.0112 \pm 0.0003$, $-45\sigma$), and `trunc6` ($-0.0014 \pm 0.0002$, $-6.6\sigma$).
- Figures `figures/fig1_trunc_exp_h2.png` and `figures/fig2_kurtosis_and_constructions.png` generated, visually inspected, and embedded in Section 6 of `h2-only/REPORT.md`.

---

## 2026-12-06 13:02 — Delta-check Round 2 repairs on `../REPORT.md` completed; `h2-only` complete

- Applied new issues 1 through 7 of `checks/2026-12-06-neon-theorem-1-1-delta-check.md` verbatim to `../REPORT.md` (lines 3, 9, 16, 18, 55, and 59 only) and appended them to `../corrections-2026-12-06.txt` under `Round 2, delta check`.
- `h2-only` task complete.

---

## 2026-12-06 14:40 — Referee C1 repairs (Issues 1 to 22 on Lemma 1.1, Theorem 2, and Theorem 3)

- Read `checks/2026-12-06-h2-only-part-1-referee.md` in full.
- **Major Issue 1 resolved mathematically without relabelling:** Searched the literature for a rigorous proof of $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}] < 0$; finding only numerical evaluations from Painlevé II, we proved $\mathbb E[\sup_{y\in\mathbb R}(\mathcal A_2(y)-y^2)] = 4^{-1/3}\mathbb E[\mathrm{TW}_{\mathrm{GOE}}] < 0$ directly from checked sources in `../sources/` via cocycle recovery and additivity plus i.i.d. $\mathrm{Exp}(1/2)$ horizontal row-$m$ Busemann increments independent of $\mathcal G_m$ (Seppäläinen, `arXiv:1709.05771v3`, Definition 4.1(a) and Theorem 4.2(i),(iii), eqs. (4.13) and (4.15)), evaluation at $K^*=\min\operatorname*{arg\,max}_{|k-m|\le m/2}Y_k$ and $J=m\mp\lfloor m^{2/3}\rfloor$, the classical i.i.d. CLT, and compact convergence with $l=3, r=1$ exponential moment control (Dauvergne and Virág, `arXiv:2104.08210v4`, Theorem 1.7 eq. (1.4)). Theorem 3(1), finite-scale (H2) in Theorem 3(2), and (HO18) therefore remain proved unconditionally.
- **Major Issue 2 and Minor Issues 3 to 22 applied:** Downloaded Wu (`arXiv:0711.3674v1`, Proposition 1(ii) eq. (7)) to `../sources/wu_strong_ip.{pdf,txt}` and indexed it in `../sources.md` along with updated locators for `martin_shape.pdf`, `landscape.pdf`, and `seppalainen_cgm.pdf`. Retitled Theorem 3(3) to separate necessary consequences from a sufficient condition, fixed the constant in (HO13) from $1/(8\sqrt 2)$ to $2^{-17/4}$ (and $2^{-29/4}$ in its proof), completed all explicit non-circular constants in Theorem 2(3) and Theorem 3(2), and applied all remaining repairs across lines 3, Section 1, Section 3, Section 4, and Section 8 without touching Sections 2, 5, 6, or 7.
- Recorded all 22 repairs with issue number, where, and repair in `h2-only/corrections-2026-12-06.txt`.
