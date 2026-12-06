# Research log: power-law lower bounds on non-random fluctuations in non-integrable planar LPP

## 2026-12-06 14:56–15:03 EST: Setup, required reading, and authorized repair

Authorized repair completed first per `PROMPT.md` ("Before you start"):
- Applied remaining issue 1 of `checks/2026-12-06-brownian-limit-delta-check-2.md` word for word to line 316 of `../brownian-limit/REPORT.md`, editing nothing else.
- Appended the entry under heading "Round 3, second delta check" to `../brownian-limit/corrections-2026-12-06.txt`.
- Verified the exact diff via `git diff work/numerics-busemann-brownian/neon-open-questions/brownian-limit/`.

Required reading completed:
- Repository root: `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `PROGRESS.md`.
- Companion reports: `../h2-only/REPORT.md`, `../power-variance/REPORT.md`, `../brownian-limit/REPORT.md` (Sections 1, 2, 4), `../REPORT.md` (Section 1.1), `../sources.md`.
- All 2026-12-06 referee reports in `checks/`: `2026-12-06-neon-theorem-1-1-referee.md`, `2026-12-06-neon-theorem-1-1-delta-check.md`, `2026-12-06-neon-theorem-1-1-delta-check-2.md`, `2026-12-06-neon-theorem-1-1-delta-check-3.md`, `2026-12-06-brownian-limit-referee.md`, `2026-12-06-brownian-limit-delta-check.md`, `2026-12-06-brownian-limit-delta-check-2.md`, `2026-12-06-h2-only-part-1-referee.md`.
- Unrefereed track reference checked: `work/track-2-shape-moduli/wandering-and-lower-bounds.md` (R11 and R12).
- Literature checked in `../sources/`: `hassler.txt`, `nakajima.txt`, `adh_50years.txt` (Section 3.5.1, Theorems 3.19 and 3.21).

Initial triage of routes before deep mathematical attack:
1. Direct doubling route with symmetric middle-antidiagonal waypoints $v_\pm = u \pm r(e_1-e_2)$:
   - Gives exact inequality $D(v_+)+D(v_-) \ge \frac{1}{2}\mathbb E|X_+ - X_-| - (2g(u)-g(v_+)-g(v_-))$, where $X_+ - X_- = (G'_{0,v_+} - G'_{0,v_-}) + (G'_{v_+,2u} - G'_{v_-,2u})$ is a symmetrized profile increment.
   - Backward-cone disjointness: $A_r(v_+) := \{z \le v_+ : 1 \le |v_+ - z|_1 \le 2r - 1\}$ is disjoint from $\{z \le v_-\}$. Perturbing $A_r(v_+)$ by Bates-Chatterjee level weights already gives $\sqrt{\log r}$ fluctuation of $G'_{0,v_+} - G'_{0,v_-}$, which at an Alexandrov direction balances against $\Lambda r^2 / n$ at $r \asymp \sqrt{n}(\log n)^{1/4}$ to give $D(v_+)+D(v_-) \ge c\sqrt{\log n}$, matching Hassler's FPP rate in directed LPP without Mermin-Wagner or the BKS midpoint theorem.
   - To upgrade from $\sqrt{\log r}$ to a power of $r$, confining the last $2r$ steps of $\gamma_{0,v_+}$ inside $A_r(v_+)$ using lower quadratic contact at $v_+$ yields $c_* W^2 / r \le n^\chi$, so $W \asymp r^{1/2} n^{\chi/2}$ and Bates-Chatterjee gain $t \asymp r^{1/4} n^{-\chi/4}$. Comparing $t \gg r^2 / n$ with $t \gg 1$ requires $n^\chi \ll r \ll n^{(4-\chi)/7}$, which has a nonempty window if and only if $\chi < 1/2$. At unconditional $\chi = 1/2$, both conditions collide at $r = n^{1/2}$ with gain $O(1)$.
2. Subadditive i.i.d. block-concatenation route (ADH 2015, eq. (3.21)):
   - In directed LPP, $G'_{0,Mu} - \mathbb E G'_{0,Mu} \ge \sum_{i=1}^M (X_i - \mathbb E X_i) - M D(u)$ with exact i.i.d. summands $X_i \stackrel{d}{=} G'_{0,u}$.
   - However, beating upper fluctuation scale $N^{\chi_{\mathrm{up}}}$ with lower scale $\sqrt{M} K^{\chi_{\mathrm{low}}}$ forces $M \gg K^{(\chi_{\mathrm{up}}-\chi_{\mathrm{low}})/(1/2-\chi_{\mathrm{up}})}$, which yields positive exponent on $D(K)$ only when $2\chi_{\mathrm{low}}(1-\chi_{\mathrm{up}}) > \chi_{\mathrm{up}}$ (e.g. when $\chi_{\mathrm{low}} = \chi_{\mathrm{up}} < 1/2$ as in ADH Theorem 3.19, failing when $\chi_{\mathrm{up}} = 1/2$).
3. Critical oriented percolation law $\mathrm{Ber}(p_c)$ at the diagonal: $g(n,n)=2n$, but $2n - \mathbb E G'_{0,(n,n)}$ is expected to be $O(\log n)$, not a power of $n$.
4. Next ideas to investigate in depth:
   - Check whether the Hassler / Nakajima midpoint-avoidance perturbation works in directed LPP, and whether we can combine midpoint avoidance with geodesic confinement or Busemann cocycles to beat $\sqrt{\log n}$.
   - Check the exact interplay between two-scale Busemann fluctuations (Theorem 2 of `../power-variance/REPORT.md`), Alexandrov points, and non-random fluctuations: can we prove a power-law lower bound on $D(u)$ (or on a weighted/averaged set of directions, or for all large $n$ in some direction, or for a cleverly chosen bounded non-integrable law, or in the near-axis regime, or via finite-volume profile increments / anti-diagonal averaging)?
   - Check the Busemann line-exit identity directly for $D_m(k)$ without assuming $C^{1,\alpha}$ at $t_* \in \mathcal E_{\mathrm{curv}}(F)$! Wait: what happens if we sum or average the line-exit identity, or use finite-volume / tilted comparisons, or test whether an ACTUAL LPP shape function can defeat RO-1/RO-2?
   - Check whether any bounded non-integrable law (such as a perturbation of a flat/integrable/1D/block model, or a bounded law with a special structure, or near-axis directions $t_n \to 0$) admits an unconditional power-law non-random fluctuation lower bound.
   - Check whether an unconditional power-law lower bound holds on a dense or positive-measure set of directions, or for $\max_{|k - \rho m| \le r_0 m} D_m(k)$, or for a single fixed direction at all large $n$ under a strictly weaker hypothesis than any on disk.

## 2026-12-06 15:03–15:39 EST: Proofs of Theorems 1–4, failed routes, and self-audit catches

### Failed / abandoned routes (with exact breakdown steps)
1. **Direct two-waypoint doubling with backward-cone perturbation at unconditional $\chi = 1/2$:**
   - Setup: for $v_+ = (\lfloor n t_* \rfloor, n - \lfloor n t_* \rfloor)$, $u = v_+ - r(e_1 - e_2)$, $v_- = v_+ - 2r(e_1 - e_2)$, backward cone $A_r(v_+) = \{z \le v_+ : 1 \le |v_+ - z|_1 \le 2r - 1\}$ is disjoint from $\{z \le v_-\}$ and $\{|z|_1 \ge n\}$.
   - Breakdown: confining the last $2r - 1$ steps of $\gamma_{0, v_+}^{\mathrm{left}}$ inside $A_r(v_+)$ at upper fluctuation scale $n^\chi$ gives tube width $W \asymp r^{1/2} n^{\chi/2}$ (when $r \le n^{2\chi}/\log n$), volume $|V| \asymp r^{3/2} n^{\chi/2}$, and uniform Bates-Chatterjee gain $\tau \asymp r^{1/4} n^{-\chi/4}$. Requiring BOTH $\tau \gg 1$ and $\tau \gg \Lambda r^2 / n$ gives $n^\chi \ll r \ll n^{(4-\chi)/7}$, which is nonempty if and only if $\chi < 1/2$. At unconditional $\chi = 1/2$, both bounds collide at $r = n^{1/2}$ with gain $O(1)$. Recorded as Theorem 4, Obstruction 1.
   - Positive consequence: if subdiffusive concentration $\chi < 1/2$ holds around the mean in a cone around $t_* \in \mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(F)$ plus $C^{1,1}$ upper contact at $t_*$, the same route closes for EVERY large $n$ with NO variance lower bound $\underline{\chi}_2$ (unlike ADH Theorem 3.19) and NO upper bound on $D(z)$ (using a dichotomy on $D(v_+)$ vs $n^{\widetilde\chi}$ and unconditional `PV4` concentration on the backward segment $G'_{z, v_+}$). Recorded as Theorem 3, Part 2.
2. **Single-layer point-to-line $L_m$ with tilted split at $a = (R^*, N_0)$:**
   - Breakdown: tilting two disjoint tubes of length $K$ separated by $S \asymp K^{3/4}$ directly within a single layer of length $K$ incurs shape curvature cost $S^2 / K \asymp K^{1/2} \gg K^{1/8}$. Fixed by embedding the two disjoint tubes as the MIDDLE layer of a 3-layer geometry $0 \to a_j \to b_j \to W$ of total length $2 N_0 + L_K$, pushing the $S_K^2 / N_0$ cost to the outer scale $N_0 \gg K^{9/4}$!
3. **Busemann monotonicity transfer $B^{\xi_1} \le B^{\xi_*} \le B^{\xi_2}$ from $\mathcal E_{\mathrm{curv}}(F)$ to a nearby Alexandrov point $\xi_1$:**
   - Breakdown: $\big|\mathbb E|S_L(\xi_1)| - \mathbb E|S_L(\xi_*)|\big| \le 2 L |\mu_1(\xi_*) - \mu_1(\xi_1)|$ pays the slope jump WITHOUT an extra factor of $|t_1 - t_*|$. On the super-thin Cantor staircase $f_{\mathrm{st}}$ of `../power-variance/REPORT.md` Theorem 4(3), at the alternating-binary point $t_* \in \mathcal E_{\mathrm{curv}}(f_{\mathrm{st}})$, both one-sided slope jumps satisfy $|\mu_1(t_*) - \mu_1(t_1)| \ge c / \log_2(1/\delta)$, forcing $\delta \le 2^{-c_1 L^{1-\gamma}}$ and collapsing `(BL13)` in BOTH regimes $L/m < 2\delta$ and $L/m \ge 2\delta$ to at most $C(\log_2(4m))^{\gamma/(1-\gamma)}$. Recorded as Theorem 4, Obstruction 3.
   - Breakthrough bypass: our 3-layer thin-tube construction avoids Busemann transfer completely! Instead it uses the Vitali weak-$(1,1)$ open maximal function on $\nu = -df'_+$ to pick a differentiability point $t \in \mathcal G_K \subset (t_K + \frac{1}{4}\delta_K, t_K + \frac{3}{4}\delta_K)$ with $C^{1,1}$ upper contact constant $\Lambda_K = 12 C_0 / \delta_K$ on $(t - \delta_K/4, t + \delta_K/4)$, paying only the supporting-hyperplane tilt cost $\ell_t(d_K) - g(d_K) \le \frac{3}{4} L_K C_0 \delta_K$ (WITH the extra factor of $\delta_K$!).
4. **Taking $M \gg 2$ parallel tubes in Theorem 1 to cancel $D(d_K)$:**
   - Attempt: tilt $V_K$ by $\theta = \alpha / \sqrt{|V_K|}$ with $\alpha \gg 1$ and $M \asymp e^{\alpha^2}$ parallel tubes.
   - Breakdown: to beat the unconditional upper bound $D(d_K) \le C_1 \sqrt{K \log K}$ with gain $\alpha K^{1/8}(\log K)^{-1/8}$ requires $\alpha \asymp K^{3/8}(\log K)^{5/8}$, forcing $M = \exp(c K^{3/4}(\log K)^{5/4})$ and $N_0 \ge M^2$, so $K \asymp (\log N_0)^{4/3}$ and gain $\asymp (\log N_0)^{2/3}$, strictly worse than the single-scale $\log N_0$ from planted width-1 corridors in Theorem 2 Part 1. For power-law $K$, $M = 2$ optimizes the two-scale power exponent at $1/18$.
5. **All-scale comparison between bounded non-integrable $F$ and an integrable law ($\mathrm{Exp}(\lambda)$, $\mathrm{Geom}(q)$):**
   - Breakdown: for every bounded $F$ on $[a, b]$ and every unbounded-above $E$ with $F \le_{\mathrm{st}} E$, quantile coupling + 1D Chebyshev association on $\mathbf 1_{\{v \in \gamma_{0,z}^{\mathrm{left}}(\omega)\}}$ and $(E^{-1}(U_v) - b)_+$ gives $g_E(\xi) - g_F(\xi) \ge |\xi|_1 \mathbb E[(E - b)_+] > 0$ (e.g. $\lambda^{-1} e^{-\lambda b}$ for $\mathrm{Exp}(\lambda)$), while $E \le_{\mathrm{st}} F$ is impossible. Recorded as Theorem 4, Obstruction 4(b).

### Key self-audit catches before writing final code/report
1. **Vitali interval endpoint bug caught:** $A = t_*/4, B = 1 - t_*/4$ fails when $t_* > 4/5$; fixed to $r_* := \frac{1}{4}\min(t_*, 1 - t_*)$, $A := r_*$, $B := 1 - r_*$, guaranteeing $0 < A < t_* < B < 1$ for every $t_* \in (0, 1)$.
2. **Eliminated JRS (`arXiv:2611.33433v1`) and GRS-C v4 (`arXiv:1404.7786v4`) from Theorems 1, 2(1), 2(2), 3, and 4:**
   - Theorem 1 uses ONLY Martin (`arXiv:math/0301055v4`), Bates-Chatterjee (`arXiv:1810.03656v5`), Chatterjee (`arXiv:1706.04290v3`), and ADH (`arXiv:1511.03262v2`, eq. (3.18)), with a 10-line self-contained two-sided entropy concentration proof giving $\mathbb P(|G'_{0,z} - \mathbb E G'_{0,z}| \ge t) \le 2 e^{-t^2 / (8 M_0^2 |z|_1)}$ for all $t \ge 0$ and a self-contained dyadic recursion for $-\Phi^*(K) \le C_1\sqrt{K\log(2K)}$.
   - Theorem 2 Parts 1 and 2 prove $f(1/2) < M_0$ in 3 lines from Bates-Chatterjee Lemma 4.5 (2021) instead of relying on GRS-C v4 Theorem 2.10(a) (which is cross-referenced only), and fix the off-diagonal corridor direction to $d_{k,m} = (\lfloor 2m k/n \rfloor, 2m - \lfloor 2m k/n \rfloor)$ plus exact multiplicity $\le 2$ of $k \mapsto r_k, r_k'$ when averaging over $k$.
   - Theorem 2 Part 3 (exact-direction divergence $D(\lfloor n\xi \rfloor) \to +\infty$): unconditional without JRS at every $\xi \in \operatorname{ri} U$ with $\underline{\xi}, \xi, \overline{\xi} \in \mathcal D$ (in particular every $\xi \in \mathcal E$), and at EVERY $\xi \in \operatorname{ri} U$ (including the exact diagonal $(n, n)$ and discrete $\mathrm{Ber}(1/2)$) when combined with JRS (`arXiv:2611.33433v1`, Theorem 2.1, version 1 of 24 Nov 2026).
   - Theorem 3 Part 1(a): fixed the $\alpha < 1$ denominator from $8 + 24\alpha + 15\alpha^2$ to the exact $8 + 23\alpha + 16\alpha^2$ (both equal $47$ at $\alpha = 1$), and eliminated JRS from Theorem 3 Part 1(a) completely via `cocycles.pdf` Theorem 3.1(i) (since $t_* \in \mathcal E_{\mathrm{curv}}^{\mathrm{sup}}$ + $C^{1,\alpha}$ upper contact $\implies \xi_* \in \mathcal E$) and dyadic-rational convergence in `PV16` via Martin Proposition 2.1(i).
   - Theorem 3 Part 1(b): caught that evaluating directly at $t = t_*$ with $d_K$ incurs $K^{(3-\alpha)/4} \gg K^{1/8}$; assuming $f \in C^{1,\alpha}(I)$ on an open interval $I \ni t_*$ allows evaluating at $t = t_K$ with zero linear-tilt error, yielding $N^{\frac{\alpha}{5+6\alpha}}(\log N)^{-\frac{1+\alpha}{5+6\alpha}}$ ($N^{1/11}(\log N)^{-2/11}$ at $\alpha = 1$), strictly beating $1/18$ for all $\alpha > 5/12$.
   - Theorem 3 Part 2: caught that $G'_{z, v_+}$ on the backward cone $A_r(v_+)$ can point outside the cone around $t_*$; replaced cone concentration on $G'_{z, v_+}$ with unconditional bounded-weight concentration (`PV4`, $O(\sqrt{r \log n})$), producing the exact continuous transition at $\chi = 4/15$ between $n^{\frac{1 - 2\chi}{7}}$ (for $\chi \in (4/15, 1/2)$, no log!) and $n^{1/15}(\log n)^{-2/15}$ (for $\chi \in (0, 4/15]$).
   - Bates-Chatterjee Lemma 4.5 index check: in Theorem 3 Part 2, reversing coordinates $w = v_+ - z$ turns the suffix of $\gamma_{0, v_+}^{\mathrm{left}}$ in $A_{r_n}(v_+)$ into a directed path starting at $w_0 = 0$, matching Lemma 4.5 directly. Also caught OCR typo on p. 19 of `bates_chatterjee.txt` ($\varepsilon_v = \alpha/(|v|_1 \sqrt{\log m})$ vs mis-OCR'd $\sqrt{|v|_1 \log m}$).

---

## 2026-12-06 15:40 EST: Pre-registered numerical predictions (logged BEFORE coding/running)

All computations will run locally on `suna` with at most 8 cores under `nice -n 10`, binaries in `.build/`.

### Experiment 1: Direct finite-volume checks on $\mathrm{Unif}[0,1]$ and $\mathrm{Ber}(1/2)$ (`code/lpp_nonrandom.c` + `code/run_exp1.py` $\to$ `data/exp1_lpp.json`)
- **RNG validation:** $10^7$ draws each for $\mathrm{Unif}[0,1]$ (expected mean $0.5$, variance $1/12 \approx 0.0833333$) and $\mathrm{Ber}(1/2)$ (expected mean $0.5$, variance $0.25$).
  - *Prediction:* $|z| < 3.5$ for mean and variance of both samplers.
  - *Falsification threshold:* $|z| \ge 4.0$ stops the run to audit the RNG.
- **Experiment 1A (Exact doubling gain and calibrated non-random fluctuations):**
  - Grid: $n \in \{64, 128, 256, 512, 1024\}$ for $\mathrm{Unif}[0,1]$ and $\mathrm{Ber}(1/2)$ at the diagonal $(n, n)$, computing BOTH:
    1. Exact uncalibrated doubling lower bound $\widehat\Delta_{\mathrm{dbl}}(n) := \frac{1}{2}(\widehat{\mathbb E} G'_{0, (2n, 2n)} - 2 \widehat{\mathbb E} G'_{0, (n, n)})$ (note $\Delta_{\mathrm{dbl}}(n) \le D(n, n)$ unconditionally, zero calibration bias!),
    2. Calibrated $\widehat D(n, n) := \hat g(1, 1) n - \widehat{\mathbb E} G'_{0, (n, n)}$ using reference constants from `../h2-only/REPORT.md` Table 1 ($\hat g_{\mathrm{unif}}(1,1) = 1.49802 \pm 0.00012$, $\hat g_{\mathrm{bern}}(1,1) = 1.81896 \pm 0.00024$),
    3. Sample sizes: $M_n = 4000, 3000, 2000, 1200, 600$ at $n = 64, 128, 256, 512, 1024$ (each sample computes $G'_{0,(2n,2n)}$ and the two disjoint halves $G'_{0,(n,n)}$ and $G'_{(n,n),(2n,2n)}$ on the same grid for variance-reduced paired estimation of $\Delta_{\mathrm{dbl}}(n) = \frac{1}{2}\mathbb E[G'_{0,(2n,2n)} - G'_{0,(n,n)} - G'_{(n,n),(2n,2n)}]$!).
  - *Predictions:*
    - $\widehat\Delta_{\mathrm{dbl}}(n) > 0$ at every $n$ for both laws, growing as a power of $n$ with fitted log-log slope in $[0.25, 0.42]$ (KPZ prediction $1/3$), and ratio $\widehat\Delta_{\mathrm{dbl}}(n) / n^{1/3}$ stabilizing in $[0.12, 0.45]$ for $\mathrm{Unif}[0,1]$ and $[0.15, 0.65]$ for $\mathrm{Ber}(1/2)$.
    - $\widehat D(n, n) / n^{1/3}$ positive and stable in $[0.55, 1.30]$ for $\mathrm{Unif}[0,1]$ and $[0.80, 2.20]$ for $\mathrm{Ber}(1/2)$, with $\widehat\Delta_{\mathrm{dbl}}(n) \le \widehat D(n, n)$ within $2\sigma$ at every $n$ (in KPZ scaling, $\Delta_{\mathrm{dbl}}(n) \approx (1 - 2^{-2/3}) D(n,n) \approx 0.370 D(n,n)$).
  - *Falsification threshold:* $\widehat\Delta_{\mathrm{dbl}}(n) \le 0$ at any $n \ge 64$, or fitted log-log slope of $\widehat\Delta_{\mathrm{dbl}}(n)$ outside $[0.15, 0.55]$, or $\widehat\Delta_{\mathrm{dbl}}(n) > \widehat D(n, n) + 3\mathrm{SE}$.
- **Experiment 1B (Direct 3-layer thin-tube check for Theorem 1):**
  - Grid: $K \in \{64, 128, 256, 512\}$ on $\mathrm{Unif}[0,1]$ and $\mathrm{Ber}(1/2)$ at $d_K = (K, K)$ ($L_K = 2K$), tube width $W_K = \lceil 2.0 K^{3/4} \rceil$ (for $|z_1 - \frac{1}{2}|z|_1| \le W_K$). Sample sizes $M_K = 3000, 2000, 1200, 800$ independent pairs $(Y_1, Y_2)$ and tube-restricted $(Y_1^{\mathrm{tube}}, Y_2^{\mathrm{tube}})$.
  - Measurements:
    1. Tube escape probability $\widehat{\mathbb P}(\Gamma_{0, (K, K)}^{\mathrm{left}} \setminus \{(K,K)\} \not\subset V_K)$ and truncation loss $\widehat{\mathbb E}[G'_{0, (K,K)} - Y_1^{\mathrm{tube}}]$,
    2. Independent pair fluctuation gain $\widehat G_{\mathrm{pair}}(K) := \frac{1}{2} \widehat{\mathbb E}|Y_1^{\mathrm{tube}} - Y_2^{\mathrm{tube}}|$ vs full $\frac{1}{2}\widehat{\mathbb E}|G'_{1} - G'_{2}|$.
  - *Predictions:*
    - Escape probability $< 0.05$ at all $K$ and decreasing with $K$ (since true wandering is $O(K^{2/3}) \ll 2 K^{3/4}$), and truncation loss $< 0.01 \cdot \widehat G_{\mathrm{pair}}(K)$ for all $K \ge 128$.
    - $\widehat G_{\mathrm{pair}}(K)$ grows monotonically with $K$ with log-log slope in $[0.25, 0.42]$ (KPZ $1/3$, far above the proved unconditional lower bound exponent $1/8 = 0.125$).
  - *Falsification threshold:* truncation loss exceeding $10\%$ of $\widehat G_{\mathrm{pair}}(K)$ at $K = 512$, or $\widehat G_{\mathrm{pair}}(K)$ failing to grow monotonically with $K$.
- **Experiment 1C (Midpoint hitting and ball avoidance for Theorem 2 Part 3):**
  - Grid: $n \in \{64, 128, 256, 512, 1024\}$ on BOTH $\mathrm{Unif}[0,1]$ and discrete $\mathrm{Ber}(1/2)$ on $[-n, n]^2$ (shifted to $[0, 2n]^2$ with midpoint $(n, n)$), measuring:
    1. $\widehat p_0(n) := \widehat{\mathbb P}((n, n) \in \gamma_{0, (2n, 2n)}^{\mathrm{left}})$,
    2. $\widehat p_{A_m}(n) := \widehat{\mathbb P}(\gamma_{0, (2n, 2n)}^{\mathrm{left}} \cap ((n, n) + A_m) \neq \emptyset)$ for $m \in \{2, 4, 8\}$ where $A_m = \{z \in \mathbb Z_{\ge 0}^2 : 1 \le |z|_1 \le m\}$.
    Sample sizes: $M_n = 4000, 3000, 2000, 1200, 600$ (collected in the exact same sweep as Experiment 1A by backtracking $\gamma_{0,(2n,2n)}^{\mathrm{left}}$!).
  - *Predictions:*
    - $\widehat p_0(n)$ decays monotonically toward $0$ as a power law near $n^{-2/3}$ (fitted log-log slope in $[-0.85, -0.45]$ for both $\mathrm{Unif}[0,1]$ and discrete $\mathrm{Ber}(1/2)$), confirming qualitative midpoint avoidance even for discrete weights with ties.
    - For fixed $m \in \{2, 4, 8\}$, $\widehat p_{A_m}(n)$ also decays monotonically toward $0$, dropping below $1/8 = 0.125$ at $n = 1024$ for $m = 2, 4$ (and even $m = 8$).
  - *Falsification threshold:* $\widehat p_0(n)$ failing to decrease from $n = 64$ to $n = 1024$, or $\widehat p_{A_2}(1024) \ge 0.25$ for either law.

### Experiment 2: Exact analytic checks of Vitali, Obstruction 2, Obstruction 3, and Obstruction 4 (`code/verify_analytic.py` $\to$ `data/exp2_analytic.json`)
- **Experiment 2A (Vitali lemma on the finite-depth super-thin Cantor staircase of `PV22` vs Obstruction 3):**
  - Construct the exact piecewise-affine concave function $f_D$ from depth-$D$ super-thin Cantor measure ($D = 5$, $\ell_k = 4^{-2^k}$ rescaled on $[1/4, 1/2]$ with $t_*$ at the alternating binary code $(0, 1, 0, 1, 0)$).
  - Verify for $\delta \in \{10^{-2}, 10^{-3}, 10^{-4}, 10^{-5}\}$:
    1. Exact Vitali good set $\mathcal G(\delta) \subset (t_* + \frac{1}{4}\delta, t_* + \frac{3}{4}\delta)$ has Lebesgue fraction $\ge 1/4$ (Theorem 1 prediction: $\ge 1/4$ unconditionally!),
    2. For sampled $t \in \mathcal G(\delta)$, the $C^{1,1}$ upper-contact ratio $\max_{|s-t| < \delta/4} (f_D(t) + f'_D(t)(s-t) - f_D(s)) / (s-t)^2 \le 12 C_0 / \delta$,
    3. Meanwhile at $t_*$ itself, Obstruction 3's one-sided slope jump $|\mu_1(t_*) - \mu_1(t_* \pm \delta)| \cdot \log_2(1/\delta)$ stays bounded away from $0$ across depth scales $h_k$ ($k = 1, \dots, 5$).
  - *Falsification threshold:* any violation of $\mathrm{Leb}(\mathcal G)/\delta \ge 1/4$ or quadratic ratio $> 12 C_0 / \delta$, or slope-jump bound failing.
- **Experiment 2B (Exact DP verification of Obstruction 2's subadditive envelope $D_{\mathrm{res}}(n)$):**
  - Compute exact $D_{\mathrm{res}}(n)$ by dynamic programming for $1 \le n \le 6000$ on a concrete resonance grid $N_1 = 64, N_2 = 4096$ (separation factor $4096 = 64^2$, checking $N_1^{3/2} = 512$ to $N_2 = 4096$) with $c(N_r) = 1 + \log N_r$ and $c(m) = 2 m^{1/3}$ otherwise, plus analytic verification on the theorem's exact grid $N_r = 16^{10^r}$ ($r = 1, 2, 3$).
  - *Predictions:*
    - Exact subadditivity $D_{\mathrm{res}}(a + b) \le D_{\mathrm{res}}(a) + D_{\mathrm{res}}(b)$ holds for all tested pairs $(a, b)$ with $a + b \le 6000$ (zero violations).
    - $D_{\mathrm{res}}(n) \ge 1 + \log n$ for every $1 \le n \le 6000$, with exact drops $D_{\mathrm{res}}(64) = 1 + \log 64 \approx 5.1589$ and $D_{\mathrm{res}}(4096) = 1 + \log 4096 \approx 9.3178$.
    - For every $n \in [512, 4095]$, $D_{\mathrm{res}}(n) \ge \frac{1}{2} n^{1/3}$, and on the exact grid $N_r = 16^{10^r}$ every tested $N \in [N_1, N_3^{3/2}]$ satisfies $\max(D_{\mathrm{res}}(K), D_{\mathrm{res}}(N)) \ge \frac{1}{2} K^{1/3}$ for $K = \lfloor N^{4/9} \rfloor$.
  - *Falsification threshold:* any single violation of subadditivity, of $D_{\mathrm{res}}(n) \ge 1 + \log n$, or of the gap lower bound $\frac{1}{2} n^{1/3}$.
- **Experiment 2C (Obstruction 4(b) strict monotonicity gap & Theorem 2 $\mathrm{Unif}[0,1]$ MGF bound):**
  - Evaluate the exact optimal rate $\lambda_*$ minimizing $g_{\mathrm{Exp}(\lambda)}(1/2, 1/2) = 2 / \lambda$ subject to $\mathrm{Unif}[0,1] \le_{\mathrm{st}} \mathrm{Exp}(\lambda)$ (wait: $\mathrm{Unif}[0,1] \le_{\mathrm{st}} \mathrm{Exp}(\lambda) \iff 1 - x \le e^{-\lambda x}$ on $[0, 1] \iff \lambda \le 1$, optimal at $\lambda = 1$ where $g_{\mathrm{Exp}(1)}(1/2, 1/2) = 2$, $g_{\mathrm{Unif}}(1/2,1/2) \approx 0.74901$, gap $\approx 1.251 \ge e^{-1} \approx 0.36788$!), AND $\mathrm{Ber}(1/2) \le_{\mathrm{st}} \mathrm{Exp}(\lambda)$ ($\frac{1}{2} \le e^{-\lambda} \iff \lambda \le \log 2$, at $\lambda = \log 2$ we get $g_{\mathrm{Exp}(\log 2)}(1/2,1/2) = 2/\log 2 \approx 2.8854$, $g_{\mathrm{Ber}(1/2)}(1/2,1/2) \approx 0.90948$, gap $\approx 1.976 \ge \frac{1}{2\log 2} \approx 0.72135$!).
  - Also verify the exact elementary MGF upper bound for $\mathrm{Unif}[0,1]$: $\inf_{t > 0} \frac{1}{t}\log(2(e^t - 1)/t) < 0.822 < 1$ (and at $t = 4$, $\frac{1}{4}\log((e^4 - 1)/2) = 0.82349 < 0.83 < 1$).
  - *Falsification threshold:* any numerical contradiction of the exact inequalities.

## 2026-12-06 15:40–15:55 EST: Numerical execution, figure inspection, final REPORT.md and audit

- Compiled `code/lpp_nonrandom.c` into `.build/lpp_nonrandom` with zero warnings (`gcc -O3 -march=native -fopenmp -Wall -Wextra`).
- Ran Experiment 1 (`code/run_exp1.py` $\to$ `data/exp1_lpp.json`, 11.79 s wall time under `nice -n 10`, 8 threads) and Experiment 2 (`code/verify_analytic.py` $\to$ `data/exp2_analytic.json`, ~1.2 s).
- **Pre-registered check outcomes:**
  - RNG checks passed ($|z| \le 1.26$ on $10^7$ draws for both $\mathrm{Unif}[0,1]$ and $\mathrm{Ber}(1/2)$); zero assertion failures across all runs.
  - Exp 1A: exact doubling bound $\widehat\Delta_{\mathrm{dbl}}(n)$ slopes $0.3589$ ($\mathrm{Unif}[0,1]$) and $0.3722$ ($\mathrm{Ber}(1/2)$), both inside pre-registered $[0.25, 0.42]$; $\widehat D_{\mathrm{cal}}(n,n)/n^{1/3}$ flat on $[0.619, 0.663]$ and $[0.987, 1.018]$; $\widehat\Delta_{\mathrm{dbl}}/\widehat D_{\mathrm{cal}} \approx 0.36$–$0.41$ matching $1 - 2^{-2/3} \approx 0.370$.
  - Exp 1B: pre-registered $W_K = \lceil 2.0 K^{3/4} \rceil$ had $0$ escapes (noting $2W_K \ge K$ for $K \le 256$ and $2W_{512} = 432 < 512$), pair-gain slopes $0.3145$ and $0.2990$ (inside $[0.25, 0.42]$). Added secondary tight tube $W_K^{\mathrm{tight}} = \lceil 0.5 K^{3/4} \rceil$, where escape dropped monotonically from $0.0673 \to 0.0275$ ($\mathrm{Unif}[0,1]$) and $0.0847 \to 0.0288$ ($\mathrm{Ber}(1/2)$) with loss/gain $\le 0.011$ at $K = 512$.
  - Exp 1C: $\widehat p_0(n)$ decayed monotonically from $0.0500 \to 0.0117$ (slope $-0.5721$) for $\mathrm{Unif}[0,1]$ and from $0.0455 \to 0.0017$ (slope $-1.1137$, influenced by $1/600$ discrete count at $n = 1024$; $\widehat p_{A_2}$ slope $-0.8859$) for $\mathrm{Ber}(1/2)$; $\widehat p_{A_4}(1024) = 0.0417$ and $0.0250$, both well below $1/8$.
  - Exp 2A–2C: zero violations across Vitali checks on depth-$5$ super-thin Cantor staircase $f_5$ ($\operatorname{Leb}(\mathcal G_\delta)/\delta = 0.50 \ge 0.25$, max quad ratio $\le 0.0155 \Lambda_\delta$, max tilt error $\le 0.0121 C_0\delta$), Obstruction 3 ($\nu \cdot \log_2(1/h_k) \ge 2.0625$ through $k=5$), Obstruction 2 exact DP ($0$ subadditivity violations across $9 \times 10^6$ pairs, exact resonance drops at $64$ and $4096$, gap ratio $4.000 \ge 1$), Obstruction 4(b) strict monotonicity gaps, and $\mathrm{Unif}[0,1]$ MGF bound ($0.82209 < 1$ at $t = 4$).
- Generated and visually inspected `figures/fig1_lpp_nonrandom.png` and `figures/fig2_analytic_obstructions.png` (polished legends for zero overlap), created `reproduce.sh`, and extended `../sources.md` with newly checked locators in `adh_50years.pdf`, `bates_chatterjee.pdf`, and `geodesics.pdf`.
- Wrote complete `REPORT.md` (32 unique tags `(NF1)`–`(NF32)`, all references verified, zero style-audit violations after final pass, caught and fixed a missing minus sign in $f(t_2) - f(t) \ge -f'_-(t_2)(t - t_2)$ in Lemma 2.1(1) and the $h \ge 4h_2$ integral factor $m \cdot \frac{h}{2}$ in Obstruction 3).
- Disk footprint of `nonrandom-fluct/`: ~620 KB (well under 5 GB limit).

## 2026-12-06 15:52–16:02 EST: Supervisor task — Round 2 referee C2 repairs to `../h2-only/REPORT.md`

- Applied all 22 issues of `checks/2026-12-06-h2-only-part-2-referee.md` to `../h2-only/REPORT.md` and appended full item-by-item log under `Round 2, referee C2` in `../h2-only/corrections-2026-12-06.txt`.
- Issue 1: restated Theorem 4(2) for strictly stationary ergodic bounded sequences (removing "$L_{\mathrm{blk}}$-dependent" and "mixing" across Verdict, Section 5, Section 6/Table 2, and Section 7).
- Issue 2: moved Theorem 4(4) out of Theorem 4 into `Remark 5.1` labelled heuristic (retaining the proved single-scale statement for `(HO23)` from Step 2, deleting the unconstructed superdiffusive example, applying C2's exact wording for the $e^{3K/4}$ cutoff, Issue 21's exact box-coupling probability $(1 - e^{-K})^{2m^2 + 3m + 1}$, and "analogous to `RO-3` and `RO-8`").
- Issue 5: downloaded and checked `arXiv:0804.1848v1` (Durieu) into `../sources/durieu_0804.1848.{pdf,txt}` and added it to `../sources.md`; extended `peligrad_utev.pdf` locators in `../sources.md` for Issue 3; verified `na_weakdep_1702.01092.txt` and `na_maximal_0610511.txt`; checked accessibility of Newman (1984) (Imperva interstitial on Project Euclid) and Su, Zhao, and Wang (1997) (Springer paywall) without bypassing either, marking both explicitly as "not checked directly" in `../h2-only/REPORT.md` line 91.
- Verified clean diff on `../h2-only/` and returned to `nonrandom-fluct/` (which is already complete and verified).
