# Running log

All dates are local time (2026-12-05 / 2026-12-06). Every prediction and falsification criterion is recorded before the corresponding simulation runs.

## 2026-12-05: Literature verification and theoretical results

1. Opened and saved 25 arXiv PDFs and extracted text files under `sources/`, indexed with arXiv versions and verified locators in `sources.md`.
2. **Q1 proved results:**
   - **Theorem 1 (Non-tightness of Busemann functions below $p_c$):** Adapted the coupling method of Bates and Chatterjee (`arXiv:1810.03656v5`, Lemmas 2.2, 2.4, 2.5, 4.5, Section 4.3) to the point-to-point Busemann function $B(0, u)$ by perturbing weights only inside $A_n = \{z \in \mathbb Z_+^2 : 1 \le |z|_1 \le n - 1\}$, which is disjoint from $\{z \ge u\}$ whenever $|u|_1 \ge n$. Under $\mathbb P(w_0 = \operatorname{ess\,sup} w_0) < p_c$, this proves unconditionally that $B(0, u)$ has fluctuations of order at least $\sqrt{\log |u|_1}$, hence $\operatorname{Var} B(0, u) \ge c \log |u|_1$ whenever $B(0, u) \in L^2$, and rules out **every** stationary finite measurable coboundary representation $B(0, n e_1) = n h_1 + \psi \circ T_{n e_1} - \psi$ without any moment assumption on $\psi$.
   - **Proposition 2 (Joint coboundary equivalence and bounded-below recovery):** For any stationary $L^2$ cocycle $B$ on i.i.d. weights, Browder's theorem (`arXiv:2209.15124v1`, Section 1a, (1.1)) plus ergodicity of $T_{e_1}$ shows $\sup_n \operatorname{Var} B(0, n e_1) < \infty$ is equivalent to a joint two-dimensional $L^2$ coboundary $B(x, y) = h \cdot (y - x) + \psi_y - \psi_x$ with $\psi_0 - \mathbb E\psi_0$ measurable in $\mathcal F_{\mathbb Z_+^2}$. If $\psi_0$ is $\mathcal F_{\mathbb Z_+^2}$-measurable and bounded below, recovery alone forces $\operatorname{ess\,sup} w_0 = \min(h_1, h_2) = g(\xi)$, hence $\mathbb P(w_0 = \operatorname{ess\,sup} w_0) \ge p_c$ by `arXiv:1404.7786v4` Theorem 2.10(a).
   - **Proposition 3 (Conditional wandering upgrade):** If the selected geodesic prefix $\pi_n$ stays inside a deterministic set $V_n \subset A_n$ of size $O(n^{1+\gamma})$ ($\gamma \in (0, 1)$) with probability $\ge q_0 > 0$, then $B(0, u)$ has fluctuations at least $c n^{(1-\gamma)/2}$ and variance at least $c' n^{1-\gamma}$ for all $|u|_1 \ge n$.
   - **First-chaos obstruction to linear lower bounds:** Even in `Exp(1)` LPP, the entire first-order Hoeffding projection $\sum_z \operatorname{Var}(\mathbb E[B(0, n e_1) \mid w_z])$ is only $\Theta(n^{1/2})$, and any local column martingale up to column $n$ is bounded by $\operatorname{Var} B(0, (n, n)) = \Theta(n^{2/3})$. The linear $\Theta(n)$ variance lives at the coalescence scale $m \asymp n^{3/2}$.
3. **Q2 proved reduction and literature audit:**
   - **Proposition 4 (Sufficient reduction of the two-leg lower bound):** The two-leg bound follows from two single-leg inputs without Airy profile convergence: (H1) quadratic upper contact $f(1/2) - f(1/2 + h) \le C_0 h^2$ at the diagonal, and (H2) uniform one-point lower-tail tightness $\mathbb P(G_{0, u} \ge g(u) - K_1 n^{1/3}) \ge p_1 > 0$ for $|u|_1 \in [n/2, 3n/2]$, $|u_1 - u_2| \le n^{2/3}$. Moreover, the through-site Paley-Zygmund bound requires only the tube-averaged volume bound $\mathbb E[|\{v \in D_n : G_v \ge n g(1, 1) - K n^{1/3}\}|] \ge c_0 n^{5/3}$.
   - Audited non-integrable lower-deviation literature: Ganguly and Hegde (`arXiv:2007.03594v2`, Assumptions 1–4 and Remark 1.6), Damron and Kubota (`arXiv:1406.3105v3`, Proposition 1.1), Damron, Hanson, and Sosoe (`arXiv:1401.0917v2`), Tessera (`arXiv:1410.1701v3`), Graham (`arXiv:0909.1352v3`), Auffinger, Damron, and Hanson (`arXiv:1511.03262v2`, Section 3.5). None proves $n^{1/3}$-scale non-random fluctuations or lower deviations for any non-integrable i.i.d. planar LPP law, and Ganguly-Hegde Assumption 3a additionally implies stretched-exponential weight tails and thus excludes $s^{-5}$.

---

## 2026-12-05: Pre-registered predictions for numerical falsification tests

All predictions below are written before compiling or running any simulation in this folder.

### Test 1A: Spread-atom supercritical law `bern0.8` + $\varepsilon\,U[0, 1]$

- **Models and sizes:** `bern0.8` with $\varepsilon \in \{0.0, 0.02, 0.05, 0.10, 0.20, 0.40\}$ on rings $L = 4096$ and $L = 8192$ (4 independent replicas per setting, 2 flat and 2 rough starts, whole-replica jackknife errors), diagonal slope tuned so $|\mathbb E J - \mu| < 10^{-3}$.
- **Prediction 1A-ring:** At $\varepsilon = 0$, the low-frequency spectrum vanishes ($S_{512}/\operatorname{Var} I_0 < 0.005$ at $L = 8192$, bounded window variance). For every $\varepsilon > 0$, the spectrum bends away from zero and plateaus at a strictly positive diffusivity $\sigma_B^2(\varepsilon) \approx c_{0.80}\,\varepsilon^2$ with $c_{0.80} \in [0.04, 0.18]$. Over $\varepsilon \in [0.05, 0.40]$, the log-log slope of the low-frequency spectral plateau against $\varepsilon$ lies in $[1.6, 2.3]$.
- **Falsification criterion 1A-ring:** Refuted if $\sigma_B^2(\varepsilon)$ at $\varepsilon = 0.10$ or $0.20$ is within $3$ standard errors of zero on $L = 8192$, or drops faster than $\varepsilon^{3.5}$, or decreases by more than $30\%$ when doubling $L$ from $4096$ to $8192$ at $\varepsilon \ge 0.10$.
- **Prediction 1A-shape (off-diagonal limit shape at $n = 2048$):** For $\varepsilon = 0$, $g_0(s, 1-s) = 1$ on the percolation cone $[1 - \beta_{0.80}, \beta_{0.80}]$ (second difference across $s = 0.50 \pm 0.08$ vanishes within $O(n^{-1})$). For $\varepsilon \in \{0.05, 0.10, 0.20, 0.40\}$, the finite-size second difference $-\Delta_h^2 g_\varepsilon(0.5)$ across $h = 0.08$ is strictly positive and scales linearly in $\varepsilon$ (log-log slope in $[0.8, 1.2]$).
- **Falsification criterion 1A-shape:** Refuted if $-\Delta_h^2 g_\varepsilon(0.5)$ stays consistent with zero for $\varepsilon \ge 0.10$ or scales with $\varepsilon$-exponent above $1.5$.
- **Prediction 1A-onepoint (point-to-point crossover at $n = 256, 512, 1024, 2048, 4096$):** For `bern0.8` + $\varepsilon\,U[0, 1]$ with $\varepsilon \in \{0.15, 0.30, 0.50\}$:
  - At $\varepsilon = 0.50$, the skewness turns positive (toward $+0.224$) and exceeds $+0.05$ by $n = 2048$–$4096$, while $s_n = \mathrm{sd}(T_n)/n^{1/3}$ stabilizes (drops by less than $15\%$ from $n = 1024$ to $n = 4096$).
  - At $\varepsilon = 0.30$, the skewness increases monotonically with $n$ from negative at $n = 256$ toward positive by $n = 4096$ (increasing by at least $+0.20$ from $n = 256$ to $4096$).
  - At $\varepsilon = 0.15$, the skewness rises from its negative value near $-0.27$ at $n = 1024$ toward zero at $n = 4096$ (at least less negative at $4096$ than at $512$).
- **Falsification criterion 1A-onepoint:** Refuted if skewness at $\varepsilon = 0.50$ stays negative at $n = 4096$, or if skewness at $\varepsilon = 0.30$ becomes more negative from $n = 1024$ to $4096$, or if $s_n$ at $\varepsilon = 0.50$ continues to fall like $n^{-1/3}$.

### Test 1B: Spread-atom critical laws ($p_* = 0.70548522$)

- **Models:**
  1. `bern(p_*) + eps * U[0, 1]` with $\varepsilon \in \{0.02, 0.05, 0.10, 0.20\}$ on $L = 4096$ and $L = 8192$ (4 replicas each).
  2. Explicit spread-atom Section-B-type density `secb6`: $w = 1 - \varepsilon V$ with probability $p_*$ ($V \sim U[0, 1]$), and $w = 1 - W^6$ with probability $1 - p_*$ ($W \sim U[0, 1]$), for $\varepsilon \in \{0.0, 0.02, 0.05, 0.10, 0.20\}$ on $L = 4096$ and $L = 8192$.
- **Prediction 1B:**
  - For `bern(p_*) + eps * U[0, 1]`, the low-frequency spectrum $S^{(\varepsilon)}(q)$ lifts off the linear-in-$q$ critical curve to a strictly positive plateau $\sigma_B^2(\varepsilon) > 0$ that increases monotonically with $\varepsilon$ and scales as a power $\varepsilon^\gamma$ with $\gamma \in [0.8, 2.2]$. At $\varepsilon = 0.10$ and $0.20$, $S_{512} / \operatorname{Var} I_0$ and $S_{1024} / \operatorname{Var} I_0$ agree within $20\%$ on $L = 8192$.
  - For `secb6`, at $\varepsilon = 0$ the spectrum is even lower than critical Bernoulli($p_*$) (reflecting the steep deficit decay near $1$); for $\varepsilon \ge 0.05$, spreading the atom on $[1 - \varepsilon, 1]$ produces a strictly positive plateau $\sigma_B^2(\varepsilon)$ increasing monotonically with $\varepsilon$.
- **Falsification criterion 1B:** Refuted if for either family at $\varepsilon = 0.10$ or $0.20$ on $L = 8192$, the ratio $S_{1024}/S_{256}$ remains below $0.40$ (consistent with linear decay $S(q) \propto q$ toward zero) and decreases further when doubling $L$ from $4096$ to $8192$.

### Test 1C: Other finite-moment laws without a top atom

- **Models on $L = 4096$ (and $L = 8192$ for any borderline case), 4 replicas each:**
  1. `powtop10` ($w = 1 - U^{10}$) and `powtop20` ($w = 1 - U^{20}$): strictly log-convex unbounded densities on $(0, 1)$ with zero atom at $1$ yet $\mathbb P(w > 0.95) = 0.741 > p_c$ (`powtop10`) and $\mathbb P(w > 0.99) = 0.794 > p_c$ (`powtop20`).
  2. `powtop2` ($w = 1 - U^2$): mild strictly log-convex density on $(0, 1)$.
  3. `bimod_rare` ($U[0, 1] + 10 B_{0.02}$): bimodal smooth bounded density with rare high peak, neither log-concave nor log-convex.
  4. `bimod_sym` ($0.5 U[0, 0.2] + 0.5 U[0.8, 1.0]$): symmetric bimodal bounded density with $p = 0.50 < p_c$.
  5. `pois1` ($\mathrm{Poisson}(1)$): non-integrable unbounded lattice law with all moments finite and no top atom.
- **Predictions 1C:**
  - `powtop10` and `powtop20` will exhibit **negative** $C(1) < 0$ despite having strictly log-convex densities everywhere on $(0, 1)$ (refuting any universal log-convex $\implies C(1) > 0$ rule for bounded-above densities!), and will have small but strictly positive spectral plateaus $\sigma_B^2 / \operatorname{Var} I_0 \in [0.005, 0.35]$ that remain stable across $L = 4096 \to 8192$.
  - `powtop2` will also have $C(1) < 0$ (bounded-support ceiling beats log-convexity!) and a positive plateau $\sigma_B^2 / \operatorname{Var} I_0 \in [0.25, 0.65]$.
  - `bimod_rare` will have positive $C(1) > 0$ and a positive finite spectral plateau $\sigma_B^2 / \operatorname{Var} I_0 \in [1.0, 2.5]$.
  - `bimod_sym` will have negative $C(1) < 0$ and a positive finite spectral plateau $\sigma_B^2 / \operatorname{Var} I_0 \in [0.30, 0.45]$.
  - `pois1` will have negative $C(1) < 0$ and a positive finite spectral plateau $\sigma_B^2 / \operatorname{Var} I_0 \in [0.60, 0.95]$.
- **Falsification criterion 1C:** Refuted if any of these five laws shows a spectrum trending toward zero (no plateau, $S_{1024}/S_{256} < 0.45$) or diverging without turnover ($D_{512} > D_{128} > 0.05$ at $L = 4096, 8192$), or if `powtop10`/`powtop20` give $C(1) > 0$.

### Test 2 (Q2): Exact two-leg lower bound for `Exp(1)`, `plog0` ($s^{-5}$), and `Pareto(5)`

- **Observable:** Forward DP $F(x, y)$ and backward DP $R(x, y)$ on $[0, n-1]^2$ for $n \in \{256, 512, 1024, 2048, 4096\}$ (with 2048 samples at $n \le 1024$, 1024 at $n = 2048$, 512 at $n = 4096$, timed first). For middle-third sites $v = (i, j) \in [\lfloor n/3 \rfloor, \lfloor 2n/3 \rfloor]^2$ with $|i - j| \le n^{2/3}$, measure:
  - $L_v^{\text{2-leg}} = F(i - 1, j) + R(i + 1, j)$ and $G_v = F(i, j) + R(i, j) - 2 w_{i, j}$,
  - $p_{\text{2-leg}}(u; K, n) = \mathbb P(L_v^{\text{2-leg}} \ge n g(1, 1) - K n^{1/3})$ binned by $u = (i - j) / n^{2/3}$,
  - tube-averaged probability $\bar p_{\text{2-leg}}(K, n)$ and $\bar p_{\text{thru}}(K, n)$,
  - mean scaled deficit $\delta(u, n) = \mathbb E[n g(1, 1) - L_v^{\text{2-leg}}] / n^{1/3}$.
- **Shape constants $g(1, 1) = 2 \mu_{\text{diag}}$:**
  - `Exp(1)`: exact $g(1, 1) = 4.000000$.
  - `plog0` (`ptail5`): calibrated from $L = 8192$ rings and cross-checked with p2p Richardson extrapolation (expected $g(1, 1) \approx 4.060$).
  - `Pareto(5)`: calibrated from $L = 8192$ rings and cross-checked with p2p Richardson extrapolation.
- **Predictions 2:**
  - For `Exp(1)`, $\delta(u, n)$ converges to $c_0 + 1.04\,u^2$ with $c_0 \approx 7.1$, and $\bar p_{\text{2-leg}}(K=10, n) \in [0.75, 0.90]$ stays flat across $n = 256$ to $4096$.
  - For `plog0` ($s^{-5}$), $\delta(u, n)$ is well fit by $c_0 + c_2 u^2$ with $c_0 \in [6.5, 9.0]$ and $c_2 \in [0.85, 1.35]$ stable in $n$, and $\bar p_{\text{2-leg}}(K=10, n) > 0.55$ stays bounded away from zero with no downward trend across $n = 256$ to $4096$.
  - For `Pareto(5)`, $\bar p_{\text{2-leg}}(K=6, n) > 0.40$ stays bounded away from zero across $n = 256$ to $4096$, with $\delta(u, n)$ quadratic in $u$.
- **Falsification criterion 2:** Refuted if $\bar p_{\text{2-leg}}(K, n)$ decreases monotonically by more than $0.15$ from $n = 256$ to $n = 4096$ for `plog0` ($K = 10$) or `Pareto(5)` ($K = 6$), or if $\delta(0, n)$ grows with $n$ faster than $n^{0.05}$.

---

## 2026-12-06: Validation controls and $L = 4096$ ring outcomes

1. **Sampler validation (`code/test_samplers.c`):** All 10 new/extended weight laws (`bern0.8_eps0.2`, `secb6_eps0.1`, `powtop2`, `powtop10`, `powtop20`, `bimod_rare`, `bimod_sym`, `pois1`, `ptail5`, `pareto5`) checked on $5\times 10^6$ draws each against exact analytical mean and variance. All passed with $|z| \le 1.58$.
2. **`Exp(1)` controls:**
   - Ring ($L = 4096$, 6 replicas, $T_{\text{burn}} = 65536$, $T_{\text{run}} = 196608$): $R(0) = 3.9983$ (exact $4$), $C(1)/C(0) = 0.0000$, $\hat\sigma_B^2 = 3.991 \pm 0.032$, $\mathbb E[J] - \mu = -1.09\times 10^{-3}$, zero unstable rows.
   - `p2p_ext square` ($n = 256$): `max_trace_relerr` $= 2.5\times 10^{-15}$.
   - `p2p_ext twoleg` ($n = 256$, $g = 4.0$): `max_fr_err` $= 2.3\times 10^{-15}$, `max_order_viol` $= 2.3\times 10^{-13}$, $\delta(u, 256) \approx 7.09 + 1.05\,u^2$ (exact theoretical curvature $\frac{3}{2}\ln 2 = 1.03972$).
3. **$L = 4096$ ring batch outcomes (150 jobs, 6 replicas per model, 3 flat + 3 rough, zero unstable rows across all 150 runs):**
   - **Test 1A (`bern0.8` + $\varepsilon U[0,1]$):** At $\varepsilon = 0$, pure coboundary decay $S(q) \propto q^2$ from $S_{64} = 3.13\times 10^{-3}$ down to $S_{2048} = 5.21\times 10^{-6}$. For $\varepsilon \in \{0.02, 0.05, 0.10, 0.20, 0.40\}$, clean plateaus emerge with $S_{2048} = 1.02\times 10^{-4}, 6.74\times 10^{-4}, 2.23\times 10^{-3}, 9.99\times 10^{-3}, 4.06\times 10^{-2}$, matching $S_\varepsilon(q) \approx S_0(q) + c_{0.80}\varepsilon^2$ with $c_{0.80} \approx 0.25$ (slightly above the pre-registered bracket $[0.04, 0.18]$, exponent right on $2.0$).
   - **Test 1B-ii (`secb6` spread over $[1-\varepsilon, 1]$):** At $\varepsilon = 0$, pure coboundary decay $S(q) \propto q^2$ down to $S_{2048} = 2.44\times 10^{-7}$ (confirming the zero-diffusivity construction of Section B of `codex-universality`). For $\varepsilon \in \{0.02, 0.05, 0.10, 0.20\}$, clean positive plateaus emerge at $S_{1024} = 7.62\times 10^{-5}, 4.12\times 10^{-4}, 1.50\times 10^{-3}, 5.17\times 10^{-3}$, scaling roughly as $0.15\,\varepsilon^2$.
   - **Test 1B-i (`bernpc` + $\varepsilon U[0,1]$):** At $\varepsilon = 0$, $S_b$ halves on every octave ($3.91\times 10^{-2} \to 1.95\times 10^{-2} \to 9.83\times 10^{-3} \to 5.11\times 10^{-3} \to 2.70\times 10^{-3} \to 1.50\times 10^{-3}$), matching $S_0(q) \propto q^{1.0}$ (non-coboundary critical spectrum!). For $\varepsilon > 0$, $S_\varepsilon(q) - S_0(q)$ lifts to a positive plateau scaling sub-quadratically in $\varepsilon$ ($\sim \varepsilon^{1.35}$), reflecting competition between the $\varepsilon$ spread and the diverging critical correlation length.
   - **Test 1C (`powtop`, `bimod`, `pois1`):**
     - `powtop2`, `powtop10`, `powtop20` all have strictly log-convex densities everywhere on $(0,1)$ with zero atom at $1$, yet give strongly negative $C(1)/C(0) = -0.197, -0.426, -0.464$, falsifying any universal "log-convex $\implies C(1) > 0$" rule.
     - `powtop2` plateaus at $6.17\times 10^{-2}$ ($\sigma_B^2/R(0) = 0.290$, inside $[0.25, 0.65]$); `powtop10` plateaus at $S_{2048} = 1.30\times 10^{-4}$ ($\sigma_B^2/R(0) = 0.0017$, smaller than our pre-registered lower bound $0.005$!); `powtop20` decays almost like $q^2$ down to $S_{2048} = 3.63\times 10^{-7}$ (tripping the $L = 4096$ pre-registered $S_{1024}/S_{256} < 0.45$ criterion because $p_c^{20} \approx 9.3\times 10^{-4}$ sets an effective spread $\varepsilon_{\text{eff}} \sim 10^{-3}$ and expected plateau $\sim 10^{-7}$!).
     - `bimod_rare` ($C(1)/C(0) = +0.024$, $\sigma_B^2/R(0) = 1.125$), `bimod_sym` ($-0.139$, $0.401$), and `pois1` ($-0.047$, $0.767$) all hit every pre-registered prediction.
   - **Q2 calibrated $g(1,1) = \mu + \mathbb E[J(\mu)]$ from $L = 4096$ rings:** `ptail5` (`plog0`): $4.02472 \pm 0.00048$ (vs $4.02496$ in `codex-universality`; lower than our initial guess $4.060$); `pareto5`: $3.19223 \pm 0.00021$.
4. **Pre-registered follow-up prediction for $L = 8192$ (`powtop20` and `bernpc`):**
   - For `powtop20`, because $P(w \ge 1 - \delta) = \delta^{1/20}$ crosses $p_c$ at $\delta_* = p_c^{20} = 9.33\times 10^{-4}$, we predict that $S(q)$ bends sharply off the $q^2$ curve onto a positive plateau $\hat\sigma_B^2 \in [5\times 10^{-8}, 5\times 10^{-7}]$ on $L = 8192$ ($S_{4096}$ and $m = 1, 2$ modes, plus an $L = 16384$ follow-up if $S_{4096}$ has not fully leveled off).
   - For `bernpc` at $\varepsilon = 0$, $S_{4096}$ at $L = 8192$ will continue dropping by a factor $\approx 2$ (to $\approx 7.5\times 10^{-4}$), whereas for $\varepsilon \ge 0.05$, $S_{4096}$ will level onto a positive plateau within $15\%$ of $S_{2048}$.
