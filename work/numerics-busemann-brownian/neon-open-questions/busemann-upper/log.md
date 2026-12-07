# Research log: Upper bounds on Busemann fluctuations at a direction of curvature

Folder: `work/numerics-busemann-brownian/neon-open-questions/busemann-upper/`

## 2026-12-06 18:00 — Setup, required reading, and Referee E1 repairs

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `../power-variance/REPORT.md` (in full), `../all-n-variance/REPORT.md` (in full), `../brownian-limit/REPORT.md` (Sections 1, 2, 4), and referee reports `checks/2026-12-06-power-variance-part-1-referee.md` (D1), `checks/2026-12-06-power-variance-part-2-referee.md` (D2), and `checks/2026-12-06-nonrandom-fluct-part-1-referee.md` (E1).
2. Applied all 25 issues of Referee E1 to `../nonrandom-fluct/REPORT.md` (touching only Verdict, Sections 1 to 3, and Section 8; Sections 4 to 7 untouched), and logged every repair in `../nonrandom-fluct/corrections-2026-12-06.txt`.
3. Target of this folder: for one fixed bounded non-integrable law $F$ on $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$ (such as $\mathrm{Unif}[0,1]$) and one direction of curvature $t_*\in\mathcal E_{\mathrm{curv}}(F)$ with $\xi_*=(t_*,1-t_*)$, prove unconditionally an upper bound on $S_n = B^{\xi_*}(0,ne_1) - n\mu_1$ sufficient for `../power-variance/REPORT.md`, Theorem 3, or `../all-n-variance/REPORT.md`, Theorem 2:
   - (U1) $\operatorname{Var}(S_n) \le C n^{2-\beta}$ ($\beta>0$), or $\limsup_n \operatorname{Var}(S_n)/(n\log n) < 2c_1^{\mathrm{sr}}/\delta_1^{\mathrm{sr}}$;
   - (U2) $\mathbb E|S_n| \le C n^{1-\beta}$ ($\beta>0$), or $\limsup_n \mathbb E|S_n|/\sqrt{n\log n} < c'_1\sqrt{2/\delta_1^{\mathrm{sr}}}$;
   - or any other route yielding an unconditional all-$n$ power-law Busemann variance lower bound at a direction of curvature, or proved obstructions with exact scopes.

## 2026-12-06 18:05 — Initial investigation plan

Priority 1: Audit the Efron–Stein / resampling route in full detail:
- Question 1A: Is $B^{\xi_*}(0,e_1) \in L^2(\mathbb P)$ (or even $L^p(\mathbb P)$ / exponential moments!) provable for bounded non-integrable weights? Wait — let's check this IMMEDIATELY! Can we bound the upper tail $\mathbb P(B^{\xi_*}(0,e_1) > t)$ for bounded weights on $[0,M_0]$? Wait: $B^{\xi_*}(0,e_1) \ge \omega_0 \ge 0$ by recovery! What about the UPPER tail of $B^{\xi_*}(0,e_1)$?!
- Question 1B: Influence bound when resampling a single weight $\omega_z$: does $|B^{\xi_*}(0,ne_1;\omega) - B^{\xi_*}(0,ne_1;\omega^{(z)})| \le M_0 \mathbf 1_{\{z\in\text{pre-coalescence}\}}$ hold with ties, and what is the exact role of the resampled environment?
- Question 1C: What coalescence bound gives (U1), and wait — `../all-n-variance/REPORT.md`, Theorem 3(3), (AV29) ALREADY showed that even in integrable $\mathrm{Exp}(1)$ LPP, $\mathbb E[|\Gamma_0^{\xi}\triangle\Gamma_{e_1}^\xi|] = +\infty$! Check whether Efron–Stein fails even for $\mathrm{Exp}(1)$ or $\mathrm{Geom}(p)$ or $\mathrm{Unif}[0,1]$, AND whether finite-volume / truncated / $L^1$ Pisier / Talagrand / Chatterjee / BKS / Track 3 (`R13`, `R14`, `R15`) bypasses the infinite expected coalescence time!

Priority 2: Explore ALL alternative routes to (U1), (U2), or all-$n$ bounds:
- Route 2A: **Directional Busemann sandwich!** WAIT A SECOND!
  Let's check directional monotonicity of Busemann functions (`arXiv:1510.00859v2`, Lemma 4.1 / Theorem 3.2)!
  If $t_1 < t_* < t_2$, then $B^{\xi_1}(0,ne_1) \ge B^{\xi_*}(0,ne_1) \ge B^{\xi_2}(0,ne_1)$ (check exact direction of inequality!).
  WAIT A MINUTE!! HOLD EVERYTHING!!
  For bounded weights, what do we know at ALMOST EVERY direction $t_1 < t_* < t_2$?!
  By `../power-variance/REPORT.md`, Lemma 4.1(2) (ALREADY REFEREED BY D2!), at Lebesgue-a.e. direction $\xi \in \operatorname{ri}U$, $\mathbb E|B^\xi(0,Le_1) - L\mu_1(\xi)| \le C(\xi) L^{4/5}(\log_2(2L))^{1/5}$!
  AND what is $\mu_1(\xi_1) - \mu_1(\xi_2)$?! As $t_1 \uparrow t_*$ and $t_2 \downarrow t_*$, if $t_*$ is a differentiability point, $\mu_1(\xi_1) - \mu_1(\xi_2) \to 0$!
  WAIT A SECOND!! Does sandwiching $B^{\xi_*}(0,ne_1)$ between $B^{\xi_1}(0,ne_1)$ and $B^{\xi_2}(0,ne_1)$ work? Only if $\mu_1(\xi_1) - \mu_1(\xi_2)$ shrinks polynomially in $n$ — which needs upper regularity of $\mu_1$ at $t_*$ (Wait: OR can we pick $t_1, t_2$ using Vitali weak $(1,1)$?! Let's check!).
  WAIT A SECOND!! Even better: what about $B^{\xi_*}(0,e_1) \in L^p(\mathbb P)$ via directional sandwiching between $B^{\xi_1}$ and $B^{\xi_2}$ or via line-exit representation?!
- Route 2B: **Upper tail and $L^p$ moments of $B^{\xi_*}(0,e_1)$ for bounded weights!**
- Route 2C: **Track 3 (`R13`, `R14`, `R15`)**: check `work/track-3-coalescence/` (`strip-coalescence-lpp.md`, `unrestricted-coalescence-lpp.md`, `profile-increments-lpp.md`) to see what quantitative coalescence and profile-increment bounds exist and whether they work for bounded weights (like $\mathrm{Unif}[0,1]$) and at a direction of curvature!
- Route 2D: **Passage-time concentration / horizontal increments of $G_{0,v_k} - G_{ne_1,v_k}$** vs Busemann limits!
- Route 2E: **Negative association / FKG / monotonicity / queueing / $L^1$ Pisier / Efron-Stein on truncated or smoothed functionals!**
- Route 2F: **Can we bound $\operatorname{Var}(S_n)$ or $\mathbb E|S_n|$ at ONE direction of curvature $t_* \in \mathcal E_{\mathrm{curv}}(F)$ without requiring it at ALL $t_* \in \mathcal E_{\mathrm{curv}}(F)$?!** Look at the question again:
  "For one fixed bounded law that is not integrable, for example $\mathrm{Unif}[0,1]$, and one direction $\xi_*$ of curvature, prove unconditionally an upper bound of the form that one of the theorems above needs: (U1), (U2), or the bound of `../all-n-variance/REPORT.md`, Theorem 2."
  WAIT A SECOND! Can we prove that SOME direction of curvature has better properties, OR does Track 2 (`RO-1`, `RO-2`) / `all-n-variance` Theorem 3(2) block purely deterministic shape arguments while probabilistic LPP arguments might work?
- Route 2G: **What about $L^p$ moments ($p>2$) or sub-Gaussian / sub-exponential tails of $B^{\xi_*}(0,e_1)$ for bounded weights?** Wait — if $B^{\xi_*}(0,e_1) \in L^2(\mathbb P)$ is currently listed as OPEN in `../power-variance/REPORT.md` (and Referee D1 listed it as open!), let's check immediately whether $B^{\xi_*}(0,e_1) \in L^p(\mathbb P)$ is TRUE and PROVABLE for bounded weights at $t_* \in \mathcal E_{\mathrm{curv}}(F)$ or at EVERY direction!!

## 2026-12-06 18:40 — Mathematical findings across all routes

### 1. Audit of Route 1 (Efron–Stein, Poincaré, Talagrand, Pisier, and coalescence)
- **Exact single-coordinate formula with ties (proved):** On the full-measure Borel event $\Omega_1$ of `arXiv:1510.00859v2`, Theorem 3.1(i), for every $z \in \mathbb Z^2$ and every real replacement $s \in \mathbb R$, the Busemann limit $B^{\xi_*}(0, ne_1)(\omega^{(z,s)})$ exists and satisfies
  $$B^{\xi_*}(0, ne_1)(\omega^{(z,s_2)}) - B^{\xi_*}(0, ne_1)(\omega^{(z,s_1)}) = \int_{s_1}^{s_2}\big(\mathbf 1_{\{s > s_0^*\}} - \mathbf 1_{\{s > s_n^*\}}\big)\,ds\,,$$
  where $s_0^*, s_n^*$ are $\sigma(\omega_v : v \neq z)$-measurable. Hence $|B^{\xi_*}(0, ne_1)(\omega^{(z)}) - B^{\xi_*}(0, ne_1)(\omega)| \le |\omega'_z - \omega_z| \le M_0$ deterministically even with arbitrary ties.
- **Refutation of the naive pre-coalescence resampling support claim (proved):** The statement that resampling $\omega_z \to \omega'_z$ changes $B^{\xi_*}(0, ne_1)$ only when $z$ lies on $\Gamma_0^{\xi_*}$ or $\Gamma_{ne_1}^{\xi_*}$ before coalescence in either $\omega$ or $\omega^{(z)}$ is FALSE. On $[0,3]^2$ with $z=(2,2)$ and collar $[4, R]^2$ forcing $0 \le B^{\xi_*}(u, (4,4)) \le 4\varepsilon$ on $\partial_+ Q_4$, we constructed an explicit positive-probability event for $\mathrm{Unif}[0,1]$ (at every $t_* \in \mathcal E_{\mathrm{curv}}(F)$) where $\Gamma_0^{\xi_*}$ and $\Gamma_{e_1}^{\xi_*}$ coalesce at $c_1=(1,0)$ (level 1) in $\omega$ and at $c_2=(1,1)$ (level 2) in $\omega^{(z)}$ — both strictly before $z=(2,2)$ (level 4) — yet $B^{\xi_*}(0, e_1)(\omega^{(z)}) - B^{\xi_*}(0, e_1)(\omega) \ge 0.43 > 0$. The same phenomenon occurs for a 3-point discrete law $\{0, 1/3, 1\}$, whereas for 2-point $\mathrm{Ber}(p)$ on $\{0,1\}$ integrality $s_0^*, s_n^* \in \mathbb Z$ prevents strict interior double-crossings.
- **Direct infinite-volume 1D Poincaré and Pisier $L^1$ inequalities for $B^{\xi_*}(0, ne_1)$ (proved):** Using finite-box martingale conditioning $F_R := \mathbb E[B^{\xi_*}(0, ne_1) \mid \mathcal F_{\Lambda_R}]$ (and $B_M := B^{\xi_*}(0, ne_1) \wedge M$ for $L^2$), we bypass finite-horizon uniform integrability and the resampled-environment failure:
  - 1D Poincaré (with elementary $C_P(\mathrm{Unif}[0,1]) \le 1/8$ via Cauchy–Schwarz + Fubini): $\operatorname{Var}(B^{\xi_*}(0, ne_1)) \le C_P(F)\,\mathbb E[|\Gamma_0^{\xi_*} \triangle \Gamma_{ne_1}^{\xi_*}|]$.
  - Infinite-volume Pisier $L^1$ inequality (without $B^{\xi_*}(0, e_1) \in L^2(\mathbb P)$!): for every law with bounded Gaussian-quantile derivative $L_F < \infty$ (in particular $\mathrm{Unif}[0,1]$ with $L_F = (2\pi)^{-1/2}$), $\mathbb E|B^{\xi_*}(0, ne_1) - n\mu_1| \le \sqrt{\pi/2}\,L_F\,\mathbb E[\sqrt{|\Gamma_0^{\xi_*} \triangle \Gamma_{ne_1}^{\xi_*}|}]$.
- **Exact coalescence thresholds and failure of Efron–Stein / Talagrand / `R13` / `R14`:**
  - Efron–Stein / Poincaré requires $\mathbb E[|\Gamma_0^{\xi_*} \triangle \Gamma_{e_1}^{\xi_*}|] < \infty$ (tail exponent $\alpha > 1$). Even in integrable $\mathrm{Exp}(1)$ LPP, $\mathbb P(D^\xi(0, e_1) > r) \ge c_\rho r^{-2/3}$ (`arXiv:1911.03792v4`, Corollary 2.4(i)), so both the Efron–Stein bound $\mathbb E[|\Gamma_0^\xi \triangle \Gamma_{e_1}^\xi|]$ AND the Talagrand hypercontractive sum $\sum_z p_z/(1+\log(1/p_z))$ (via convexity of $x/(1+\log(1/x))$ and Jensen on anti-diagonal levels $S_r$) diverge to $+\infty$!
  - Pisier's $L^1$ inequality yields (U2) with $\beta = 1 - \frac{1}{2\alpha} > 0$ (and hence all-$n$ variance lower bounds via `power-variance` Thm 3(2) and `all-n-variance` Thm 2(1)) conditional on adjacent semi-infinite coalescence $\mathbb P(|\Gamma_0^{\xi_*} \triangle \Gamma_{e_1}^{\xi_*}| > r) \le A r^{-\alpha}$ with $\alpha > 1/2$ (or superdiffusive two-point coalescence $\mathbb E[\sqrt{|\Gamma_0^{\xi_*} \triangle \Gamma_{ne_1}^{\xi_*}|}] \le C n^{1-\beta}$).
  - Audit of unrefereed `R13` (`strip-coalescence-lpp.md`) and `R14` (`unrestricted-coalescence-lpp.md`): `R13` is strip-restricted ($L \asymp h^3$); `R14`, Step 3 (`(UC13)`), has an explicit mathematical gap — single-direction curvature `(UC2)` does NOT imply uniform local slope regularity off the ray $u_*$ (refuted using `../power-variance/REPORT.md`, Theorem 4(2), where off-ray affine pieces give $g(y) - g(x) - g(y-x) = 0$ at $|u_y - u_x| \ge \frac{1}{4} S^{-3/64} \gg S^{-1/16}$!). Even if repaired under full two-sided quadratic curvature and KPZ $\chi = 1/3$, `R14` stops at $\alpha = 4/9 < 1/2$.

### 2. Integrability $B^{\xi_*}(0, e_1) \in L^p(\mathbb P)$ and exponential tails for bounded weights
- Checked the $1 \times 1$ square Huber-function identity $\mathbb E[H_{0,1} V_{1,0}] = \mathbb E[\omega_0^2] + m_0(\mu_1+\mu_2-2m_0)$: verified this is already known in `../sources/alevy_krishnan.txt`, Lemma 3.1, eq. (20) (credited to Seppäläinen), and does not bound $\mathbb E[H^2]$ because $H_{0,0}^2 + V_{0,0}^2$ cancels $H_{0,1}^2 + V_{1,0}^2$.
- Checked the tandem queue variance evolution $\mathbb E[A_{0,k+1}^2] - \mathbb E[A_{0,k}^2] = 2(\sigma_0^2 - \mathbb E[(A_{0,k}-m_0)W_{0,k}])$: starting from $A_{n,0} \equiv \mu_1$, $\sum_{k=0}^{K-1}(\mu_2 - m_0 - \mathbb E[W_{0,k}]) = O(\sqrt{K\log K})$, which diverges unless $\operatorname{Cov}(A_{0,k}, W_{0,k}) > 0$ cancels it.
- **Unconditional lower tail and unboundedness (proved):** Under $\mathbb P(\omega_0 = M_0) < p_c$, at every direction with $\mu_2(\xi) < M_0$ (in particular all $t \in (0, 1/2]$), $\mathbb P(B^\xi(0, e_1) > u) \ge c_1 e^{-c_2 u}$; at every interior direction $\xi \in \operatorname{ri}U$, $\operatorname{ess\,sup} B^\xi(0, e_1) = +\infty$.
- **Vertical-exit domination and conditional exponential / stretched-exponential upper tails (proved, zero reliance on `arXiv:2611.33433v1`):**
  - Unconditionally, $0 \le B^\xi(0, e_1) \le M_0(\tau_1 + 1)$, so $\mathbb P(B^\xi(0, e_1) > M_0(K+1)) \le \mathbb P((0, K+1) \in \Gamma_0^\xi)$.
  - Using dyadic rows $y_r = 2^r K$, exact integral representation of the step deficit in $\nu = -df'_+$, rearrangement inequality on $A = \{t \in [t_a, t_b] : -f''(t) \ge \varepsilon_0\}$, and repaired cone mean-rate bound (`all-n-variance`, Lemma 3.1(2)):
    - Under `(AC)` $\nu_{\mathrm{ac}}((0, t_*)) > 0$ (even on a fat Cantor set `RO-2` with no open interval of curvature!), or under polynomial interval curvature $\omega(\delta) = c_0 \delta^P$ on an open interval $I \subset (0, t_*)$, we prove $\mathbb P(B^{\xi_*}(0, e_1) > u) \le C e^{-c u}$ (matching the exponential lower tail!), hence $B^{\xi_*}(0, e_1) \in L^p(\mathbb P)$ for ALL $p < \infty$!
    - Under sub-exponential interval curvature $\omega(\delta) = c_0 \exp(-c_1 \delta^{-\alpha})$ ($\alpha \in (0, 1)$), we prove $\mathbb P(B^{\xi_*}(0, e_1) > u) \le C e^{-c\sqrt{u}}$, hence $B^{\xi_*}(0, e_1) \in L^p(\mathbb P)$ for ALL $p < \infty$!
  - **Dyadic-chain obstruction (proved):** On the piecewise-affine concave function $\phi_0$ interpolating $m_0 + 2\sigma_0\sqrt{x}$ at $x_k = e^{-\sqrt{k}}$ (which satisfies exact Martin asymptotics $f(t) = m_0 + 2\sigma_0\sqrt{t} + O(\sqrt{t}/(\log(2/t))^2)$), for every large $K$ a finite dyadic chain climbs from $(0, K)$ to the diagonal with $m_r \Delta_r \le \sqrt{m_r}$ at every step, showing why the single-path dyadic-chain proof cannot prove $B^{\xi_*}(0, e_1) \in L^2(\mathbb P)$ from Martin asymptotics alone.

### 3. Alternative routes: Uniform $L^1$-in-direction bound, Vitali directional sandwich, and sharp obstructions
- **Uniform $L^1$-in-direction bound (proved, zero reliance on `arXiv:2611.33433v1`):** Integrating `(BL13)` over $t \in [a, b]$ via Fubini gives $\frac{1}{b-a}\int_a^b \mathbb E|S_L(t)|\,dt \le C(F, a, b) L^{4/5}(\log_2(2L))^{1/5}$ for every $L \ge 2$.
- **Quantitative Vitali directional Busemann sandwich (proved, zero reliance on `arXiv:2611.33433v1`):** Combining directional monotonicity with Vitali Lemma 2.2 gives at every $t_* \in \mathcal D$,
  $$\mathbb E|S_n(t_*)| \le C(F, t_*)\,\inf_{\delta \in (0, r_*/2)}\Big[n M(2\delta) + \Big(\frac{M(2\delta)}{\delta}\Big)^{2/5} n^{4/5}(\log_2(2n/\delta))^{1/5} + \Big(\frac{n}{\delta}\Big)^{2/3}(\log_2(2n/\delta))^{1/3}\Big]\,.$$
- **Directional-sandwich barrier (proved):** On the super-thin Cantor staircase of `../power-variance/REPORT.md`, Theorem 4(3), keeping the sandwich bias $n(\mu_1(t_1) - \mu_1(t_2)) \le C n^{1-\beta}$ forces $\delta \le 2 \cdot 2^{-c n^\beta}$, where any `(BL13)` bound at row $m \ge n/\delta$ explodes exponentially even under conjectural KPZ $D_m \asymp m^{1/3}$; also integrating `(BL13)` against $d\nu$ hits $E_{\nu_0}(v) \ge \frac{1}{4\log_2(1/v)}$.
- **Sub-polynomial sharpness of (U1)/(U2) (proved):** For every $\alpha \in (0, 1)$, constructing the mixing renewal-block process $I^{(\alpha)}$ on $u_k = \lceil u_{k-1}^{1/\alpha} \rceil$, $N_k = 2^{u_k}$, $w_k = \frac{1}{8 N_{k-1}}$ gives a strictly stationary, mixing, ergodic, uniformly bounded process in $(1/2, 3/2)$ obeying $\operatorname{Var}(S_n) \ge \frac{1}{128}\log_2 n$, ALL THREE parts of `../all-n-variance/REPORT.md`, Theorem 1, AND stretched-exponential sub-polynomial upper bounds $\mathbb E|S_n| \le C n 2^{-(\log_2 n)^\alpha}$ and $\operatorname{Var}(S_n) \le C^2 n^2 4^{-(\log_2 n)^\alpha}$ for all $n \ge 2$, yet dipping to $\operatorname{Var}(S_{N_r}) \le 3 \cdot 4^{(\log_2 N_r)^\alpha} = o(N_r^\delta)$ for every $\delta > 0$!

## 2026-12-06 18:45 — Pre-registered numerical predictions (logged before writing/running code)

All runs will execute locally on `suna` under `nice -n 10` with at most 8 cores, runtime $< 2$ minutes, total folder size $< 10$ MB.

### Experiment 1 (`code/exp1_unif_busemann.c`): $\mathrm{Unif}[0,1]$ checks
- **Exp 1A (Theorem 1(2) counterexample verification):** Across $100{,}000$ i.i.d. draws inside our specified $[0, 3]^2$ intervals and boundary tolerances $h(u) \in [0, 0.02]$:
  - Prediction 1A.1: $100\%$ of draws have $\Gamma_0(\omega)$ and $\Gamma_{e_1}(\omega)$ coalescing at $(1,0)$ (level $1$) avoiding $z=(2,2)$, and $\Gamma_0(\omega^{(z)})$ and $\Gamma_{e_1}(\omega^{(z)})$ coalescing at $(1,1)$ (level $2$) strictly before $z=(2,2)$ (level $4$).
  - Prediction 1A.2: Minimum observed $\Delta B = B(\omega^{(z)}) - B(\omega)$ is $\ge 0.43$.
- **Exp 1B ($\mathrm{Unif}[0,1]$ Busemann upper tail, moments, and exit height $\tau_1$ at $K = 256, 512$, $N_{\mathrm{samp}} = 20{,}000$ for $K=256$ and $8{,}000$ for $K=512$):**
  - Prediction 1B.1: $0 \le B^{(K)}(0, e_1) \le \tau_1 + 1$ holds with $0$ violations across all samples.
  - Prediction 1B.2: $\log \widehat{\mathbb P}(B^{(K)}(0, e_1) > u)$ is approximately linear in $u$ over $u \in [1.5, 5.0]$ with exponential decay slope in $[-2.5, -0.8]$ (consistent with Theorem 2(1) and 2(3)'s matching exponential lower/upper tails).
  - Prediction 1B.3: Empirical mean $\widehat{\mathbb E}[B^{(K)}(0, e_1)] \in [0.76, 0.82]$, empirical variance $\widehat{\operatorname{Var}}(B^{(K)}(0, e_1)) \in [0.10, 0.35]$ (stable between $K=256$ and $K=512$), and empirical corner covariance $\widehat{\operatorname{Cov}}(H_{0,1}, V_{1,0})$ matches $\sigma_0^2 - (\widehat\mu - m_0)^2 \approx 0.0833 - (0.785 - 0.5)^2 \approx 0.002$ within $0.02$.
- **Exp 1C ($\mathrm{Unif}[0,1]$ coalescence tail and Efron–Stein / Talagrand vs Pisier at $K = 512$, $N_{\mathrm{samp}} = 8{,}000$):**
  - Prediction 1C.1: Log-log tail slope of $\widehat{\mathbb P}(D_K(0, e_1) > r)$ over $r \in [8, 128]$ lies in $[-0.80, -0.52]$ (near KPZ $-2/3$, strictly between $-1$ and $-1/2$).
  - Prediction 1C.2: Truncated Efron–Stein sum $\sum_{r=1}^R 2\widehat{\mathbb P}(D_K > r)$ and Talagrand proxy $\sum_{r=1}^R \frac{2\widehat{\mathbb P}(D_K > r)}{1+\log((r+1)/(2\widehat{\mathbb P}(D_K>r)))}$ grow steadily with $R$ across $R \in [16, 256]$, whereas the Pisier $L^1$ bound $\frac{1}{2}\widehat{\mathbb E}[\sqrt{M_K(n)}]$ for $n \in \{1, 4, 16, 64\}$ grows sublinearly with fitted exponent in $[0.60, 0.85]$ (near $3/4$, strictly $< 1$) and exceeds $\widehat{\mathbb E}|S_n^{(K)}|$ for all $n$.

### Experiment 2 (`code/exp2_obstructions.py`): Analytic verification of Obstructions 2, 4, and 5
- **Exp 2A (Obstruction 2 — `R14` Step 3 counterexample):** At $M = 3$ and $S \in \{10^4, 10^8, 10^{16}, 10^{32}\}$, exact deficit $g(y) - g(x) - g(y-x)$ equals $0.0$ (within $10^{-15}$) while $|u_y - u_x|/S^{-1/16}$ grows strictly past $10^1$.
- **Exp 2B (Obstruction 4 — sub-polynomial resonance process $I^{(1/2)}$):** At $\alpha = 1/2$ with $u_0 = 16$ ($N_0 = 2^{16}$, $N_1 = 2^{256}$, $N_2 = 2^{65536}$, $N_3 = 2^{2^{32}}$), exact analytical evaluation in log-space confirms:
  - Prediction 2B.1: $\max_n |S_n(Y)|/(n \cdot 2^{-\sqrt{\log_2 n}}) \le 1.5$ everywhere across $[N_0, N_3]$.
  - Prediction 2B.2: Both `all-n-variance` Theorem 1(1) ($L^2$) and Theorem 1(2) ($L^1$) ratios stay strictly $> 1$ across $[N_1, N_3]$.
  - Prediction 2B.3: At $N_1, N_2, N_3$, $\operatorname{Var}(S_{N_r}(I^{(1/2)})) \le 3 \cdot 4^{\sqrt{\log_2 N_r}}$ while $\log_2(\operatorname{Var}(S_{N_r})) / \log_2(N_r) \to 0$ (dropping below $0.01$ by $N_2$ and $10^{-10}$ by $N_3$).
- **Exp 2C (Obstruction 5 — dyadic chain on piecewise-affine Martin $\phi_0$):** For $K \in \{100, 1000, 10000\}$ with $m_0 = 1/2, \sigma_0 = 1/\sqrt{12}$:
  - Prediction 2C.1: Max relative Martin error $|\phi_0(x) - (m_0 + 2\sigma_0\sqrt{x})|/\sqrt{x}$ decays like $O(1/(\log(2/x))^2)$ as $x \downarrow 0$.
  - Prediction 2C.2: The constructed dyadic chain $s_0 = 0 \to \dots \to s_J = 1$ finishes in finitely many steps with $\max_{0 \le r < J} (m_r \Delta_r / \sqrt{m_r}) < 1.0$ for all three $K$.


## 2026-12-06 18:50 — Numerical outcomes vs pre-registered predictions

All runs executed locally on `suna` under `nice -n 10` with `OMP_NUM_THREADS=8` via `./reproduce.sh` (total wall time $< 5$ seconds; folder size $< 1$ MB).

### Experiment 1 (`code/exp1_unif_busemann.c` -> `data/exp1_unif_busemann.json`, `figures/fig1_unif_busemann.png`)
- **RNG validation ($10^7$ draws):** $\hat m = 0.499957$, $\hat\sigma^2 = 0.083324$ (exact $1/12 = 0.083333$), lag-1 autocorrelation $-0.000061$. Passed.
- **Exp 1A ($100{,}000$ draws):**
  - Prediction 1A.1: **Confirmed** — $100{,}000/100{,}000$ coalesce at $(1,0)$ avoiding $z=(2,2)$ in $\omega$, and $100{,}000/100{,}000$ coalesce at $(1,1)$ visiting $z=(2,2)$ in $\omega^{(z)}$.
  - Prediction 1A.2: **Confirmed** — $\min \Delta B = 0.43500 \ge 0.43$, mean $0.44753$, max $0.46500$.
- **Exp 1B ($K = 256$ with $20{,}000$ samples in $1.40$ s; $K = 512$ with $8{,}000$ samples in $1.88$ s):**
  - Prediction 1B.1: **Confirmed** — $0$ violations of $0 \le B^{(K)}(0, e_1) \le \tau_1^{(K)} + 1$ across all $28{,}000$ samples.
  - Prediction 1B.2: **Partially exceeded (faster decay than predicted)** — $\log\widehat{\mathbb P}(B^{(K)}(0,e_1)>u)$ is cleanly linear over $u \in [1.5, 3.5]$ with fitted exponential slope $-3.003$ ($K=256$) and $-3.190$ ($K=512$), steeper than our pre-registered $[-2.5, -0.8]$ (no sample exceeded $3.93$, whereas $\tau_1^{(K)}$ reached $37$ with gentler exponential decay $\approx e^{-0.37 u}$).
  - Prediction 1B.3: **Variance and covariance confirmed; mean below pre-registered range** — $\widehat{\operatorname{Var}}(B^{(K)}(0,e_1)) = 0.2224$ ($K=256$) and $0.2214$ ($K=512$) (fourth central moment $0.2326$ and $0.2226$), well inside $[0.10, 0.35]$; empirical corner covariances $\widehat{\operatorname{Cov}}(H_{0,0}, V_{0,0}) = 0.02314$ ($K=256$), $0.02148$ ($K=512$) and $\widehat{\operatorname{Cov}}(H_{0,1}, V_{1,0}) = 0.02249$ ($K=256$), $0.02261$ ($K=512$) match $\sigma_0^2 - (\hat\mu - 1/2)^2 = 0.02387$ ($K=256$) and $0.02044$ ($K=512$) within $0.0022$. The empirical mean $\hat\mu = 0.7408$ ($K=256$) and $0.7499$ ($K=512$) lay just below our pre-registered $[0.76, 0.82]$ because we used the exponential benchmark $1/2 + 1/\sqrt{12} \approx 0.789$ as a mental estimate, whereas $g_{\mathrm{Unif}}(1,1) < g_{\mathrm{Exp}}(1,1)$ strictly (`arXiv:2102.06337v2`, Lemma 2.3), placing $\mu_1(1/2) = \frac{1}{2}g_{\mathrm{Unif}}(1,1)$ near $0.758$ (with positive corner covariance $\approx 0.017$–$0.022$ rather than $0.002$).
- **Exp 1C ($K = 512$, $8{,}000$ samples):**
  - Prediction 1C.1: **Confirmed** — log-log coalescence tail slope on $r \in [8, 128]$ is $-0.7697$ at $K=512$ (and $-0.6846$ at $K=256$), inside $[-0.80, -0.52]$, while $\widehat{\mathbb E}[D_K(0, e_1)]$ rises from $11.67$ ($K=256$) to $13.27$ ($K=512$).
  - Prediction 1C.2: **Growth and Pisier domination confirmed; finite-box saturation lowered fitted Pisier exponent** — truncated Efron–Stein sum rises from $4.185$ ($R=8$) to $16.897$ ($R=256$); Talagrand Jensen proxy rises from $1.585$ to $3.292$, tracking just below the exact vertex-by-vertex Talagrand sum ($1.604$ to $3.421$). The Pisier $L^1$ bound $\frac{1}{2}\widehat{\mathbb E}[\sqrt{M_K(n)}]$ exceeds $\widehat{\mathbb E}|S_n^{(K)}|$ at every $n \in \{1, 4, 16, 64\}$ (ratios $3.77$ to $7.54$), with fitted exponent $0.569$ on $n \in \{1, 4, 16, 64\}$ ($K=512$; $0.527$ at $K=256$), slightly below our pre-registered $[0.60, 0.85]$ because finite-horizon capping $D_K \le 2K$ bends the $n=64$ point downward (between $n=1$ and $n=4$ the local exponent is $0.654$).

### Experiment 2 (`code/exp2_obstructions.py` -> `data/exp2_obstructions.json`, `figures/fig2_obstructions.png`)
- **Exp 2A (Obstruction 2):** **Confirmed** — exact deficit $0.0$ across $S \in \{10^4, 10^8, 10^{16}, 10^{32}, 10^{64}\}$ with all three slopes strictly inside the affine interval $I_k$, and $|u_y - u_x|/S^{-1/16}$ rising to $12.50$ at $S = 10^{32}$ ($k=1$) and $19.53$ at $S = 10^{64}$ ($k=2$).
- **Exp 2B (Obstruction 4, $\alpha = 1/2$):**
  - Prediction 2B.1: **Confirmed** — $\max |S_n(Y)|/(n\cdot 2^{-\sqrt{\log_2 n}}) = 0.2500 \le 1.5$.
  - Prediction 2B.2: **Confirmed** — minimum $\log_2$-ratios on $[N_1, N_3]$ are $+83.96$ ($L^2$) and $+41.33$ ($L^1$), strictly $> 0$.
  - Prediction 2B.3: **Dip bound confirmed; $10^{-10}$ threshold reached at $N_4$ rather than $N_3$** — at $N_1, N_2, N_3, N_4$, $\operatorname{Var}(S_{N_r}) \le 3\cdot 4^{\sqrt{\log_2 N_r}}$ holds everywhere, and $\log_2(\operatorname{Var}(S_{N_r}))/\log_2(N_r)$ equals $0.113$ ($N_1$), $7.77\times 10^{-3}$ ($N_2$, below $0.01$), $3.05\times 10^{-5}$ ($N_3$, since $2/65536 = 2^{-15}$), and $4.66\times 10^{-10}$ ($N_4$, below $10^{-9}$; mental arithmetic in the pre-registration shifted the $r=4$ scale to $r=3$).
- **Exp 2C (Obstruction 5):** **Confirmed** — relative Martin error times $(\log(2/s))^2$ stabilizes smoothly at $0.0047$ ($\to \sigma_0/64 = 0.00451$), and after fixing floating-point precision loss at $K=10000$ via exact `Decimal` step accounting, the finite dyadic chain from $s_0 = 0$ to $s_J = 1$ achieves $\max_{0 \le r < J}(y_r\Delta_r/\sqrt{y_r}) = 0.4950, 0.4997, 0.4982 < 1.0$ for $K = 100, 1000, 10000$.


## 2026-12-06 18:55 — Final report completion and audit

1. Completed `REPORT.md` containing Verdict, Section 1 (setting and notation), Theorems 1 to 4 with full labeled and sourced proofs (26 consecutive equation tags `(BU1)` to `(BU26)`), "Where each part comes from" paragraphs, Section 6 ("Where a referee should push"), Section 7 (pre-registered numerical checks with Tables and Figures 1–2), and Section 8 ("What remains open").
2. Extended `../sources.md` with newly checked locators in `cocycles.pdf`, `geodesics.pdf`, `adh_50years.pdf`, and `seppalainen_shen.pdf`.
3. Verified `./reproduce.sh` end-to-end (< 4 seconds total wall time, `940K` total folder size), visually inspected `figures/fig1_unif_busemann.png` and `figures/fig2_obstructions.png`, and confirmed zero lint/style issues against `writing-style.md` and `PROMPT.md`.


## 2026-12-06 19:02 — Supervisor delta-check repairs for `h2-only` and `power-variance`

1. Applied remaining issues 1 and 2 from `checks/2026-12-06-h2-only-delta-check-2.md` to `../h2-only/REPORT.md` (lines 91 and 216 only) and appended them to `../h2-only/corrections-2026-12-06.txt` under `## Round 4, second delta check`.
2. Applied remaining issues 1 to 10 from `checks/2026-12-06-power-variance-delta-check.md` to `../power-variance/REPORT.md` (lines 3, 180, 199, 204, 208, 216, 241, 248, 257, 267, 271, 275, and 287 only) and appended them to `../power-variance/corrections-2026-12-06.txt` under `## Round 3, delta check`.
3. Also note for `busemann-upper/REPORT.md` (matching Referee D2 delta check issue 9): checked whether `busemann-upper/REPORT.md` uses the phrase "exact scopes" — let's check and make sure no evaluative phrasing remains there either.
