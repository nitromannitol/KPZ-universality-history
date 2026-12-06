# Running log for `brownian-limit`

## 2026-12-06 — Literature audit and initial attempts

### Literature checked and saved under `../sources/`
- Re-read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `../REPORT.md`, `../../README.md`, `../../busemann_light_tails.md`, `../../kpz_threshold_numerics.md`, Section B of `../../codex-universality/REPORT.md`, and `../../busemann_ring.c`.
- Downloaded and verified seven additional papers in `../sources/` and indexed them in `../sources.md`: Alevy–Krishnan (`arXiv:2102.06337v2`), Gangopadhyay (`arXiv:2011.14686v2`), Bates–Shen (`arXiv:2608.07236v2`), Peligrad–Utev (`arXiv:math/0406606v2`), Seppäläinen (`arXiv:1709.05771v3`), Seppäläinen–Shen (`arXiv:1911.03792v4`), and Chaumont–Noack (`arXiv:1708.07187v1`).
- Literature audit confirmed that no published work proves a Brownian scaling limit or a linear lower bound $\operatorname{Var} B^\xi(0,ne_1) \ge cn$ for any non-integrable i.i.d. vertex-weight law on $\mathbb Z^2$. Mairesse–Prabhakar (2003, *Ann. Probab.* 31(4):2216–2236, not downloaded locally) establishes existence and uniqueness of ergodic fixed points for $\cdot/GI/1$ queues, not a CLT or diffusivity lower bound. Busani–Seppäläinen–Sorensen (`arXiv:2310.09284v4`, Theorem 2.3) assumes marginal Brownian convergence with positive diffusivity.

### Ideas tried and exact failure steps (recorded before moving on)

1. **Positive association / $\mathrm{MTP}_2$ of horizontal increments $(I_j)$ for log-convex or hyperexponential weights.**
   - *Goal:* Use Newman's CLT for positively associated sequences to get a functional CLT unconditionally for a log-convex non-integrable law.
   - *Exact failure step:* Computed the exact one-step joint density of $(U,V) = (W + (I-J)_+, W + (J-I)_+)$ for independent $W, I, J$: $p_{U,V}(u,v) = f_W(\min(u,v)) f_{I-J}(u-v)$. On the diagonal $u=v$, $\partial_u\partial_v \log p_{U,V}$ acquires a positive delta term proportional to $(\log f_W)'(u) + c$, which fails $\mathrm{RR}_2$ / $\mathrm{MTP}_2$ at large $u$ for hyperexponential weights; furthermore, raising $\omega_1$ increases $I'_1$ while decreasing $I'_0$. Abandoned.

2. **Inductive preservation of negative association (NA) under the one-row queueing map $\Phi(\cdot,\omega)$ (using Bates–Shen's queueing maps).**
   - *Goal:* Apply Newman (1984) and Shao (2000) to obtain an unconditional functional CLT with $\sigma_B \ge 0$ for $\mathrm{Unif}[0,1]$ or $\mathrm{Ber}(p)$.
   - *Exact failure step:* Tested the one-row queue map $Z_x = \omega_x + (Z_{x-1} - I_x)_+$, $I'_x = \omega_x + (I_x - Z_{x-1})_+$ starting from i.i.d. $I_x \sim \mathrm{Exp}(\rho)$ ($1/\rho > 1$) and constant service times $\omega_x \equiv 1$ (or narrow uniform $\omega_x \sim \mathrm{Unif}[1-\varepsilon, 1+\varepsilon]$, which is an affine image of $\mathrm{Unif}[0,1]$!). On the event $\{I'_0 > 1\} = \{I_0 > Z_{-1}\}$, we have $Z_0 = 1$ (its deterministic minimum), making $I'_1 = 1 + (I_1 - 1)_+$ strictly stochastically larger than on $\{I'_0 = 1\}$ (where $Z_0 > 1$). Hence $\operatorname{Cov}(I'_0, I'_1) > 0$ strictly after one row, even though the stationary Busemann increments of $\mathrm{Unif}[0,1]$ satisfy $C(1) < 0$. Thus $\Phi(\cdot, \omega)$ does not preserve NA. Also Bates–Shen (`arXiv:2608.07236v2`, Section 3) relies crucially on Burke's property so that $(h^*)^n(-1)$ is independent of all other transformed weights in $h^*$; without Burke, row $n$ of $h^*$ is dependent.

3. **Zero-inflated geometric weights for a non-integrable Burke property.**
   - *Goal:* Find a non-integrable discrete i.i.d. law with independent horizontal and vertical Busemann increments.
   - *Exact failure step:* Solving $(I_0, J_0)$ independence in closed form for $\mathbb P(\omega=0) = 1-\alpha$, $\mathbb P(\omega=k) = \alpha (1-r) r^{k-1}$ ($k \ge 1$) forces either $r = \alpha$ (ordinary geometric on $\mathbb Z_{\ge 0}$) or $\alpha = 1$ (ordinary geometric on $\mathbb Z_{\ge 1}$). Consistent with Chaumont–Noack (`arXiv:1708.07187v1`, Theorems 1.2 and 1.4) for positive-temperature polymers.

4. **Martingale approximation / Wu physical dependence / Efron–Stein / diagonal-strip $M$-dependence in $\omega$-coordinates.**
   - *Goal:* Establish the functional CLT via standard mixing or martingale theorems with respect to the column filtration $\mathcal F_n = \sigma(\omega_z : z_1 \ge n, z_2 \ge 0)$ or the row Markov filtration, or via finite-strip $M$-dependence using geodesic coalescence.
   - *Exact failure step:* Proved rigorously that ALL of these fail EVEN in integrable $\mathrm{Exp}(1)$ weights where $(I_j)$ are i.i.d.! Specifically:
     - In $\mathcal F_n$, $\|S_n - \mathbb E[S_n \mid \mathcal F_n]\|_2 \le \|B(0,(n,n)) - \mathbb E B(0,(n,n))\|_2 \le \sqrt{C} n^{1/3}$ (`arXiv:1709.05771v3`, Remark 5.5, eq. (5.16)), forcing $\|\mathbb E[S_n \mid \mathcal F_n]\|_2 \ge \sqrt{n}$ for large $n$ and logarithmic divergence of Maxwell–Woodroofe $\sum n^{-3/2} \|\mathbb E[S_n \mid \mathcal F_n]\|_2 = \infty$.
     - By a 3-line telescoping martingale projection bound, this immediately forces Wu's physical dependence series on i.i.d. columns to diverge: $\sum_{k=0}^\infty \delta_2(k) = \infty$ in $\mathrm{Exp}(1)$.
     - Column-wise Efron–Stein gives $O(\mathbb E T_{\mathrm{coal}}(n)) = O(n^{3/2}) \gg 4n$, and diagonal-strip $M$-dependence approximation error is $\eta(M) \asymp M^{-1/2}$ from the $t^{-2/3}$ coalescence tail (`arXiv:1911.03792v4`, Corollary 2.4(i)), which fails to be summable across blocks.

5. **Fixed-$\varepsilon$ perturbation around $\mathrm{Exp}(1)$ ($\omega^\varepsilon = \omega^0 + \varepsilon V$) via Banach fixed point on the queue operator or Radon–Nikodym coupling.**
   - *Goal:* Prove the target theorem unconditionally for $\mathrm{Exp}(1) + \varepsilon V$ with small fixed $\varepsilon > 0$.
   - *Exact failure step:* (a) The linearized row-to-row Markov operator $D\mathcal T_0$ around the product exponential measure has continuous spectrum up to $1$ (relaxation time $L^{3/2}$ on wavelength $L$), so $(I - D\mathcal T_0)^{-1}$ is unbounded and no uniform contraction holds as $L \to \infty$. (b) On the coalescence region of size $n \times n^{3/2}$ (area $n^{5/2}$), the KL divergence between $\omega^\varepsilon$ and $\omega^0$ is $\Theta(\varepsilon^2 n^{5/2}) \to \infty$ for every fixed $\varepsilon > 0$.

6. **Near-axis expansion $\xi = (1-\alpha, \alpha)$ as $\alpha \downarrow 0$ via $I_j = \omega_{(j,0)} + E_j$.**
   - *Goal:* Bound $\operatorname{Var}(R_n) = \operatorname{Var}(S_n - W_n) \ll n$ for small fixed $\alpha > 0$.
   - *Exact failure step:* Checked via Stein's lemma in $\mathcal N(0,1)$ LPP (and directly in $\mathrm{Exp}(1)$): for $0 \le k < n$, $\operatorname{Cov}(B^\xi(0,ne_1), \omega_{(k,0)}) = \mathbb P((k,0) \in \Gamma_0^\xi)$, whose sum over $k$ is $\mathbb E[T_0] = O_\alpha(1)$ independent of $n$. Hence $W_n$ and $S_n$ become asymptotically orthogonal as $n \to \infty$ for every fixed $\alpha > 0$, so $\operatorname{Var}(R_n) = \operatorname{Var}(S_n) + n - O_\alpha(1) \ge n$.

7. **Gaussian first-chaos / OU strip-overlap lower bound for $\mathcal N(0,1)$ LPP.**
   - *Goal:* Obtain $\operatorname{Var} B^\xi(0,ne_1) \ge cn$ unconditionally in Gaussian LPP.
   - *Exact failure step:* (a) The first-chaos projection $\sum_v (\mathbb P(v\in\Gamma_0^\xi) - \mathbb P(v\in\Gamma_{ne_1}^\xi))^2$ has order $n^{(1-\xi)/\xi} = n^{1/2} \ll n$ at $\xi = 2/3$. (b) Dropping vertices with $x \ge n$ in the positive-semidefinite OU integral formula gives $\operatorname{Var} B^\xi(0,ne_1) \ge \int_0^\infty e^{-t} \mathbb E[|\Gamma_0^\xi(\omega) \cap \Gamma_0^\xi(\omega^t) \cap \{0 \le x < n\}|]\,dt$, which has KPZ order $\Theta(n^{2/3})$ (the remaining $\Theta(n)$ resides in $\{x \ge n\}$ up to coalescence at height $n^{3/2}$), and even proving $\Omega(n^\delta)$ for the overlap integral is equivalent to a power-law variance lower bound for point-to-point Gaussian LPP.

8. **One-row queue idle-time decomposition $D_n = S_n^{(w)} + U_n$ and fixed-$\lambda$ large-deviation lower bound.**
   - *Exact failure steps:* (a) Expanding $U_n$ cancels $S_n^{(w)}$ identically and returns the conservation identity $D_n = A_n + v_n - v_0$, yielding only an $O(1)$ variance lower bound. (b) An explicit multi-scale rare-spike sequence satisfies $\liminf n^{-1}\log \mathbb E[e^{\lambda S_n}] \ge c\lambda^2$ while $\operatorname{Var}(S_n) \to 0$.

9. **Heavy-tailed $\mathrm{Pareto}(\alpha)$ with $\alpha \in (3, 3.5)$ for unconditional Fallback 3 ($\operatorname{Var} B^\xi(0,ne_1) \ge cn$).**
   - *Goal:* Use a single outlier in a tube of width $n^{3/4}$ to prove $\operatorname{Var} B^\xi(0,ne_1) \ge c n^{7/(2\alpha)} \gg n$ with $\operatorname{Var} I_0 < \infty$.
   - *Exact failure steps:* Three unresolved obstacles blocked an unconditional proof: (i) $I_0 \in L^2$ is not proved for $\alpha \in (3, 3.5)$ in `cocycles.pdf` (which establishes only $I_0 \in L^1$), and bounding the lower tail of $B^\xi((1,0),(1,k))$ below $(\mathbb E\omega_0 + \delta)k$ hits the macroscopic vertical-exit event; (ii) `shape.pdf` requires $p_2 > 4$, so everywhere differentiability is not available for $\alpha \in (3, 3.5)$, and strict concavity away from flat edges is not in the checked literature so Alexandrov points might lie on flat edges of a Cantor-staircase shape; (iii) for $\alpha < 5$ the process is superdiffusive ($H = 3/(\alpha+1) > 1/2$), not Brownian.

10. **Rademacher–Menshov $L^2$ maximal bound for $\operatorname{Var}(S_r) = o(r)$ without Peligrad–Utev or $L^p$ control.**
    - *Exact failure step:* Caught a subtle error in an earlier scratchpad calculation: in the binary-tree maximal bound $\mathbb E[\max_{1\le k\le 2^d} S_k^2] \le d \sum_{j=0}^{d-1} 2^{d-j} V(2^j)$, the $j=0$ scale contributes $d \cdot 2^d V(1) = L (\log_2 L) \operatorname{Var}(I_0)$ regardless of whether $V(r) = o(r)$ for large $r$. Hence $V(r) = o(r)$ alone does not give $\mathbb E[\max_{1\le k\le L} S_k^2] = o(L)$ via Rademacher–Menshov. Fixed cleanly by working directly under Peligrad–Utev's maximal inequality (`arXiv:math/0406606v2`, Theorem 1.1), which yields uniform integrability of $\max_{1\le k\le n} S_k^2 / n$ and exact convergence to $C_{\mathrm{BM}} \sigma_B^{4/3}\kappa^{-1/3}$ with zero extra assumptions.

---

### Breakthrough idea adopted: Variational Fixed-Point Duality + Internal Martingale Reduction

- Exact identity (proved in 5 lines from path decomposition and recovery): for any $m \ge 1$ and $\xi = (s, 1-s)$ where $B^\xi \in L^1$ exists,
  $$
  \widetilde V_m := B^\xi((0,0),(0,m)) - m\mu_2 = \max_{k \ge 0}\big(G_{(0,0),(k,m-1)} - \mu_1 k - \mu_2 m - \widetilde S_m(k)\big),
  $$
  where $\widetilde S_m(k) := B^\xi((0,m),(k,m)) - k\mu_1$ is independent of the $m$-row strip $\{0 \le z_2 \le m-1\}$ and $\mathbb E[\widetilde V_m] = 0$.
- **Theorem 1 (Unconditional Forward Variational Barrier, proved):** At any $C^{1,\alpha}$ upper-contact direction $\xi$ (in particular, $\alpha = 1$ at Lebesgue-almost every interior direction by Alexandrov's theorem), any diffusive $L^1$ lower bound $\liminf_{L\to\infty} L^{-1/2}\mathbb E|B^\xi(0,Le_1) - L\mu_1| \ge c_1 > 0$ — and hence the Target Theorem with any $\sigma_B > 0$ (even 1D without uniform integrability) — unconditionally forces $g(k_m, m-1) - \mathbb E G_{(0,0),(k_m, m-1)} \ge c m^{\alpha/(1+2\alpha)}$ ($= c m^{1/3}$ for $\alpha = 1$) along $k_m \in \{k_*, k_* + \lfloor \delta m^{2/3}\rfloor\}$. This proves that an unconditional solution to the Target Theorem at any Alexandrov direction must simultaneously solve the open KPZ $m^{1/3}$ non-random fluctuation lower bound problem (current state of the art: $m^{-1/2-\varepsilon}$, `arXiv:1511.03262v2`, Theorem 3.21).
- **Theorem 2 (Conditional Functional Brownian Limit with Explicit Positive Diffusivity, proved conditional on (H1) and (H2)):** For any non-degenerate bounded law $F$ on $[a, b]$ with $\mathbb P(\omega_0 = b) < p_c$ at $\xi = (1/2, 1/2)$ (with $\mu := \frac{1}{2}g(1,1)$):
  - Conditional on **(H1)** ($I_0 \in L^2$ and $\sum_{n=1}^\infty n^{-3/2} \|\mathbb E[S_n \mid \mathcal H_0]\|_2 < \infty$ in the internal filtration $\mathcal H_0 = \sigma(I_j : j \le 0)$), Peligrad–Utev (`arXiv:math/0406606v2`, Theorem 1.1) gives $n^{-1/2} S_{\lfloor nt\rfloor} \Rightarrow \sigma_B W$ in $D[0,1]$ with $\sigma_B \in [0,\infty)$ and uniform $L^2$ maximal integrability.
  - Conditional in addition on the single scalar estimate **(H2)** ($\limsup_{m\to\infty} m^{-1/3} \mathbb E[\mathcal M_{m,\kappa}] \le -c_0 < 0$ for some $\kappa > 0, r_0 \in (0, 1), c_0 > 0$, where $\mathcal M_{m,\kappa} := \max_{|k-m|\le r_0 m}(G_{(0,0),(k,m-1)} - \mu(k+m) + \frac{\kappa}{m}(k-m)^2)$), we prove automatically that $g$ has strict lower quadratic curvature $\Delta_m(k) \ge \frac{\kappa}{m}(k-m)^2$ on $|k-m|\le r_0 m$ (so $(1/2,1/2)$ cannot lie in a flat edge), and that
    $$
    \sigma_B \ge \left(\frac{c_0}{C_{\mathrm{BM}}}\right)^{3/4} \kappa^{1/4} > 0, \qquad C_{\mathrm{BM}} := \mathbb E\Big[\sup_{x \in \mathbb R}\big(W(x) - x^2\big)\Big] \le 2\big(1 + \sqrt{2/\pi}\big) < 3.60.
    $$
- **Theorem 3 (Unconditional Two-Direction Agreement Inequality, proved):** For any $\xi_1 < \xi_2$, $\max(\operatorname{Var} B^{\xi_1}(0,ne_1), \operatorname{Var} B^{\xi_2}(0,ne_1)) \ge \frac{1}{4}\frac{p_0}{1-p_0} n^2 (\mu_1(\xi_1)-\mu_1(\xi_2))^2$ with $p_0 := \mathbb P(B^{\xi_1}(0,ne_1) = B^{\xi_2}(0,ne_1)) \ge \mathbb P(\Gamma_0^{\xi_1}\cap\Gamma_{ne_1}^{\xi_2}\neq\emptyset)$.
- **Theorem 4 (Proved $\omega$-Coordinate and Queueing Obstructions, proved):** Formalizes the four obstructions above (column Maxwell–Woodroofe divergence, Wu $\delta_2(k)$ divergence, failure of NA preservation under $\Phi$, and exact zero-inflated geometric Burke rigidity).

---

## 2026-12-06 — Pre-registered numerical predictions (recorded BEFORE any code is compiled or run)

We will test BOTH conditional hypotheses **(H2)** and **(H1)**, plus the exact quantitative diffusivity lower bound $\sigma_B^{\mathrm{lb}}(\kappa) := (c_0(\kappa) / C_{\mathrm{BM}})^{3/4} \kappa^{1/4}$ and the $\omega$-coordinate vs internal-filtration contrast, on six laws:
- **`exp`** ($\mathrm{Exp}(1)$): integrable control ($\mu = 2$ exact, $\sigma_B = 2$ exact, $c_{\mathrm{curv}} = 1/4$ exact).
- **`unif`** ($\mathrm{Unif}[0,1]$): primary non-integrable bounded continuous law (satisfies all unconditional hypotheses of Theorem 2).
- **`bern0.5`** ($\mathrm{Ber}(0.5)$): non-integrable bounded discrete law ($p = 0.5 < p_c$, satisfies all unconditional hypotheses of Theorem 2).
- **`exp_unif`** ($\mathrm{Exp}(1) + 0.5\,\mathrm{Unif}[0,1]$): perturbative non-integrable law ($\mathrm{Exp}(1) + \varepsilon V$ with bounded independent $V$).
- **`bern0.8`** ($\mathrm{Ber}(0.8)$): supercritical flat-edge negative control ($\mu = 1$ exact, $\sigma_B = 0$ exact).
- **`secb6_e0`** (atom of mass $p_* = 0.70548522$ at $1$, continuous $1 - W^6$ below): critical non-flat-edge coboundary negative control ($\mu = 1$ exact, $\sigma_B = 0$ conditional on `arXiv:1404.7786v4` Theorem 2.10(b)).

### Pre-registered Experiment 1: Calibration of $\mu = \frac{1}{2}g(1,1)$ and direct test of Hypothesis (H2)

- **Protocol:**
  1. Calibrate $\mu = \frac{1}{2} g(1, 1)$ for `unif`, `bern0.5`, and `exp_unif` (and validate on `exp` against exact $\mu = 2$) using BOTH (a) point-to-point diagonal $G_{(0,0),(n,n)}/(2n)$ across $n \in \{256, 512, 1024, 2048, 4096\}$ extrapolated in $n^{-2/3}$, and (b) stationary periodic ring $\mu_L$ across $L \in \{1024, 2048, 4096\}$ extrapolated in $1/L$. For `exp`, `bern0.8`, and `secb6_e0`, exact $\mu$ is known ($2$, $1$, $1$).
  2. Compute exact parabolically tilted point-to-line maxima $\mathcal M_{m, \kappa} := \max_{|k-m|\le r_0 m}\big(G_{(0,0),(k, m-1)} - \mu(k+m) + \frac{\kappa}{m}(k-m)^2\big)$ with $r_0 = 0.5$ across $m \in \{128, 256, 512, 1024, 2048\}$ (and $m = 4096$ pilot-timed) with independent environments and multiple $\kappa$ values spanning $0$ to $0.9\,c_{\mathrm{curv}}$.
  3. Report BOTH direct $m^{-1/3} \mathbb E[\mathcal M_{m, \kappa}]$ (propagating $\pm 2 m^{2/3}\mathrm{SE}(\hat\mu)$ into the total error bar!) AND the $\mu$-invariant Richardson estimator $\widehat c_{0,\mathrm{Rich}}(m, \kappa) := \frac{\mathbb E[\mathcal M_{2m,\kappa}] - 2\mathbb E[\mathcal M_{m,\kappa}]}{(2 - 2^{1/3}) m^{1/3}}$, which is algebraically insensitive to any error $\delta\mu$.
  4. Also compute the exact Brownian constant $C_{\mathrm{BM}} := \mathbb E[\sup_{x\in\mathbb R}(W(x)-x^2)]$ via fine-grid Monte Carlo with Richardson extrapolation in step size $\Delta x \to 0$ (comparing against our proved bound $C_{\mathrm{BM}} \le 3.60$), and compare the resulting lower bound $\sigma_B^{\mathrm{lb}}(\kappa) = (c_0(\kappa)/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}$ against the ring-measured diffusivity $\hat\sigma_B$.

- **Pre-registered quantitative predictions (before running):**
  - **P1 (`exp` control):** Calibrated $\hat\mu$ matches $2.00000$ within $2\sigma$. At $\kappa = 0$, $m^{-1/3}\mathbb E[\mathcal M_{m,0}]$ converges toward $2^{2/3}\mathbb E[\mathrm{TW}_{\mathrm{GOE}}] = -1.9153$ (within $5\%$ at $m=2048$). For $\kappa \in \{0.04, 0.08, 0.12\}$, $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa}]$ stabilizes at strictly negative plateaus (more than $10\sigma$ below $0$), turning positive only once $\kappa$ approaches $c_{\mathrm{curv}} = 0.25$. The implied lower bound $\sigma_B^{\mathrm{lb}}(\kappa)$ stays strictly positive and strictly below exact $\sigma_B = 2$ (expected peak around $0.7$ to $1.4$).
  - **P2 (`unif`, `bern0.5`, `exp_unif` — non-integrable KPZ laws):** For every one of these three laws, there exists an open range $\kappa \in (0, \kappa_*(F))$ (specifically including $\kappa = 0.02, 0.04$ for `unif`; $\kappa = 0.02, 0.04$ for `bern0.5`; $\kappa = 0.05, 0.10, 0.15$ for `exp_unif`) on which BOTH direct $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa}]$ AND the $\mu$-invariant estimator $-\widehat c_{0,\mathrm{Rich}}(m,\kappa)$ stay strictly negative and stable across $m = 256$ to $2048$ (at least $5\sigma$ below $0$), giving a strictly positive lower bound $\sigma_B^{\mathrm{lb}}(\kappa) < \hat\sigma_B$ consistent with ring diffusivity.
  - **P3 (`bern0.8` flat-edge negative control):** At $\kappa = 0$, $m^{-1/3}\mathbb E[\mathcal M_{m,0}] \to 0$ (since $G_{(0,0),(m,m-1)} - 2m \ge -O(1)$). For EVERY $\kappa > 0$ tested (e.g. $\kappa = 0.01, 0.02$), $\mathbb E[\mathcal M_{m,\kappa}]$ turns strictly POSITIVE and grows linearly as $+\kappa r_0^2 m$, so $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa}] \propto +\kappa r_0^2 m^{2/3} \to +\infty$, cleanly refuting (H2).
  - **P4 (`secb6_e0` critical coboundary negative control, NO flat edge):** At $\kappa = 0$, $\mathbb E[\mathcal M_{m,0}] \ge -O(1)$, so $m^{-1/3}\mathbb E[\mathcal M_{m,0}]$ decays toward $0$ as $O(m^{-1/3})$ (remaining strictly above $-0.2$ and moving monotonically toward $0$ as $m$ doubles). For $\kappa = 0.01, 0.02$, $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa}]$ either tends to $0$ or turns positive, cleanly failing (H2).
- **Falsification criteria for Experiment 1:**
  - If `exp` fails to stay below $2$ in $\sigma_B^{\mathrm{lb}}(\kappa)$, there is a bug in our formula or code.
  - If ANY of `unif`, `bern0.5`, `exp_unif` shows $m^{-1/3}\mathbb E[\mathcal M_{m,\kappa}]$ drifting toward $0$ or turning positive for ALL $\kappa > 0$ tested (including $\kappa = 0.005$), then (H2) is falsified for that law.
  - If `secb6_e0` stays bounded away from $0$ below $-c_0 < 0$ across $m = 128 \dots 2048$ with constant amplitude, then either our coboundary bound on `secb6_e0` has an error or $m$ is too small.

### Pre-registered Experiment 2: Direct test of Hypothesis (H1) vs $\omega$-coordinate column filtration

- **Protocol:**
  1. Using stationary periodic Busemann rings ($L = 4096$, multiple independent replicas) for `exp`, `unif`, `bern0.5`, `exp_unif`, and `secb6_e0`, compute the empirical autocovariance $R(k)$ (with finite-ring correction $C(k) = R(k) + \hat\sigma_B^2/L$) and evaluate the **internal-filtration linear predictor norm**
     $$
     \beta_{\mathrm{lin}}(n; p) := \big\|\Pi_{\mathrm{lin}}\big(S_n \mid I_0, I_{-1}, \dots, I_{-p+1}\big)\big\|_2
     $$
     for $n \in \{1, 2, 4, 8, 16, 32, 64, 128, 256, 512\}$ with $p = 512$ (plus stability check $p = 256$ vs $p = 512$), AND evaluate a **nonlinear multi-scale conditional-expectation proxy** $\beta_{\mathrm{nl}}(n)$ by regressing $S_n$ on polynomial (degree 2) features of past dyadic block sums $(S_{-1}, S_{-4}, S_{-16}, S_{-64}, S_{-256})$ using cross-validated / held-out replicas so estimation bias is strictly zero-mean!
  2. In parallel, on planar triangles of size $T = 1024$ for `exp` and `unif`, measure the **column-filtration** conditional norm $\|\mathbb E[S_n \mid \mathcal F_n]\|_2$ indirectly via our proved bound $\|S_n\|_2 - \|B(0,(n,n)) - \mathbb E B(0,(n,n))\|_2$ by measuring both $\operatorname{sd}(B(0, n e_1))$ and $\operatorname{sd}(B(0, (n, n)))$ across $n \in \{16, 32, 64, 128, 256\}$.

- **Pre-registered quantitative predictions (before running):**
  - **P5 (`exp` control):** $\beta_{\mathrm{lin}}(n) \approx 0$ (consistent with $0$ within jackknife error bars) and $\beta_{\mathrm{nl}}(n) \approx 0$, whereas the column-filtration lower bound $\|S_n\|_2 - \|B(0,(n,n)) - \mathbb E B(0,(n,n))\|_2$ grows cleanly as $\approx 2 n^{1/2} - c n^{1/3}$ (matching $\Theta(n^{1/2})$).
  - **P6 (`unif`, `bern0.5`, `exp_unif`):** Because $C(k) \approx -A k^{-2}$ for log-concave / bounded laws, $\beta_{\mathrm{lin}}(n)$ saturates at a finite $O(1)$ plateau (specifically $\beta_{\mathrm{lin}}(n) / \sqrt{\operatorname{Var} I_0} \in [0.1, 0.8]$ across $n = 16$ to $256$, growing slower than $n^{0.15}$!), and the held-out nonlinear proxy $\beta_{\mathrm{nl}}(n)$ stays within $20\%$ of $\beta_{\mathrm{lin}}(n)$ (no hidden nonlinear explosion!). Consequently the partial Maxwell–Woodroofe sum $\sum_{n=1}^N n^{-3/2} \beta(n)$ converges rapidly (tail decaying as $N^{-1/2}$), in stark contrast to the column-filtration norm growing as $\Theta(n^{1/2})$.
  - **P7 (`secb6_e0`):** Since $S_n$ is a coboundary $S_n = \psi_n - \psi_0$, $\beta_{\mathrm{lin}}(n)$ ALSO saturates at $O(1)$ (near $\sqrt{\operatorname{Var}(\psi_0)}$), illustrating empirically why (H1) alone gives $\sigma_B \ge 0$ and cannot distinguish $\sigma_B > 0$ from $\sigma_B = 0$ without (H2)!
- **Falsification criteria for Experiment 2:**
  - If for `unif`, `bern0.5`, or `exp_unif`, either $\beta_{\mathrm{lin}}(n)$ or the held-out nonlinear proxy $\beta_{\mathrm{nl}}(n)$ grows with fitted log-log slope $\ge 0.45$ over $n \in [16, 256]$, then (H1) is cast into doubt for that law.
