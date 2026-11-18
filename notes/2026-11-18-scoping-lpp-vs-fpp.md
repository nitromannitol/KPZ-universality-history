# Scoping Note: Non-Integrable LPP Strictly Beyond `FPP-variance` and `ahlberg-hoffman`

**Date:** 2026-11-18  
**Baseline to beat (Armstrong–Bou-Rabee, Oct–Nov 2026):**
1. **`nitromannitol/ahlberg-hoffman` (Nov 2026):**
   - Qualitative **$C^1$ differentiability** of the planar FPP limit shape proved from scratch for all i.i.d. laws on $[0,\infty)$ with $\mathbb{E}[\min(t_1,t_2,t_3,t_4)^2]<\infty$ and $\mathbb{P}(t_e = r_0) < p_c(\mathbb{Z}^2)$.
   - Qualitative **strict convexity** of the planar FPP limit shape proved for all atomless i.i.d. laws on $[0,\infty)$ with $\mathbb{E}[\tau^{10000}]<\infty$ (68 pp.) and all absolutely continuous laws with an exponential moment (66 pp., Architecture Round 2).
   - All five **Ahlberg–Hoffman Section 2 theorems** (unique fixed-direction rays, coalescence, constant ray count, Busemann linearity, midpoint decay) proved under A1 and Lean-formalized (`R418 + R413`).
2. **`nitromannitol/FPP-variance` (Oct 31–Nov 5, 2026, Lean-formalized):**
   - `IsotropicVariance`: Unconditional $\mathbb{E}[\exp(|T(0,x)-\mu|x||/(C|x|^{(1-\varepsilon)/2}))]\le 2$ and $\operatorname{Var} T(0,x) \le C|x|^{1-\varepsilon}$ for rotationally invariant continuum FPP on $\mathbb{R}^d$ ($d \ge 2$).
   - `CurvatureVariance`: Conditional $\mathbb{E}[\exp(|T(0,x)-\mu(x)|/(C|x|^{(1-\varepsilon)/2}))]\le 2$ and $\operatorname{Var} T(0,x) \le C|x|^{1-\varepsilon}$ on $\mathbb{Z}^d$ ($d \ge 2$) in any direction $\xi$ satisfying **`(Curv)`**:
     $$\bigl|\mu(\xi + h) - \mu(\xi) - \ell_H(h) - q_H(h)\bigr| \le \Lambda |h|^{2+\delta} \quad (q_H(h) \ge \lambda |h|^2,\ |h| \le r)$$
     (or, in $d=2$, two-sided quadratic contact $c h^2 \le \varphi(t+h) - \varphi(t) - \varphi'(t)h \le C h^2$ on an open interval of slopes).

**Therefore:** Merely proving qualitative $C^1$, qualitative strict concavity, qualitative geodesic coalescence/midpoint decay, or conditional `(Curv) => Var <= n^{1-eps}` in non-integrable LPP would **only match** what is already proved in FPP. Every target in this folder must go **strictly beyond** those results.

---

## 1. What Remains Completely Open in FPP (Even After Both Repos)

| Open problem on $\mathbb{Z}^2$ | Best unconditional FPP status |
| --- | --- |
| **Unconditional variance power saving** $\operatorname{Var} T(0, nx) \le C n^{1-\varepsilon}$ | Open for *every* lattice law; best is $O(n/\log n)$. |
| **`(Curv)` / two-sided quadratic curvature** in *even one* direction | Open for *every* lattice law (`CurvatureVariance`, p. 2: *"No direction is known to satisfy (Curv) for any law of the weights"*). |
| **Polynomial lower convexity modulus** $\ge c |h|^p$ ($p < \infty$) | Best known is $\exp(-|h|^{-P})$ (`FPP` Result 26). Consequently, sublinear power wandering $O(n^\xi)$ ($\xi < 1$, Result 29) and power variance lower bounds $\operatorname{Var} T_n \ge c n^\delta$ along a prescribed axis (`Result 42`, stuck at $(\log n)^{1+1/P}$) remain open. |
| **Hölder $C^{1,\alpha}$ upper differentiability modulus** $\le C |h|^{1+\alpha}$ ($\alpha > 0$) | Best known is $|h|(\log\log(1/|h|))^{-1/130}$ (`FPP` Result 33). |
| **Coalescence exponent $> 1/2$** & profile-increment variance saving | Stuck at $O(r^{-1/4}\log^6 r)$ (`FPP` Result 31); $> 1/2$ yields $\operatorname{Var}(T(0,(n,k))-T(0,(n,0))) \le C k^{2-\theta}$ (`Result 28`). |

---

## 2. Structural Advantages of Non-Integrable LPP Testbeds Over FPP

We focus on two testbeds on $\mathbb{Z}^2$:
- **Testbed A (Perturbative):** $\omega_v^\varepsilon = \omega_v^0 + \varepsilon V_v$ with $\omega_v^0 \sim \mathrm{Exp}(1)$ (or Geometric) and $V_v$ bounded or $\mathcal{N}(0,1)$.
- **Testbed B (Gaussian):** $\omega_v \sim \mathcal{N}(0,1)$ i.i.d. on $\mathbb{Z}^2$.

What these testbeds have that lattice FPP completely lacks:
1. **A genuine solvable anchor at $\varepsilon = 0$ where `(Curv)` and KPZ exponents hold explicitly (Testbed A):** At $\varepsilon = 0$, $g_0(1,t) = (1+\sqrt{t})^2$ satisfies `(Curv)` in every interior direction ($g_0''(1,1) = -1/2$), with known $n^{2/3}$ variance, $n^{2/3}$ wandering, and $r^{-2/3}$ coalescence. Lattice FPP has **no** solvable lattice law to perturb from.
2. **Near-axis $\sqrt{t}$ curvature anchor (Testbed B & general LPP):** Martin (2004) / KMT coupling to Brownian LPP gives $g(1,t) = 2\sqrt{t} + O(t\log(1/t))$ as $t \downarrow 0$ for $\mathcal{N}(0,1)$ weights, proving quadratic curvature $\asymp t^{-3/2}h^2$ down to angular scale $h \gtrsim t^{5/4}\sqrt{\log(1/t)}$.
3. **Full-lattice pointwise switching positivity:** On all of $\mathbb{Z}^2$, the anti-diagonal four-point difference $Z_{N,k} \ge 0$ pointwise, giving $-\Delta^2 \tau_{N-1}(k) = \mathbb{E}[Z_{N,k}] \ge 0$ and $\sum_k \mathbb{E}[Z_{N,k}] = O(1)$ without the sign-cancellation and strip-monotonicity obstructions of FPP (`FPP` Results 80, 82; `obstruction-8.md`).
4. **Pure $\{0,1\}$ Gaussian gradient + discrete ordered coalescing geodesics (Testbed B):** $\partial_{\omega_v} L(u,w) = \mathbf{1}_{\{v \in \Gamma(u,w)\}}$ with layer sum $1$, and up-right geodesics on $\mathbb{Z}^2$ are samplewise ordered and merge on discrete vertices—removing both continuum-FPP obstructions in `FPP` `input-audit.md` (backtracks and uncountably many non-merging smooth orbits).

---

## 3. Candidate Targets Strictly Beyond Both Repos

### Target 1: Unconditional $\operatorname{Var} L(0, nx) \le C n^{1-\varepsilon}$ on $\mathbb{Z}^2$ Outside the Integrable Class
Two distinct ways to get there:
- **1A (Prove `(Curv)` or interval quadratic curvature in at least one direction, then invoke the directed `CurvatureVariance` machine):**
  - *In Perturbed Exponential LPP ($\omega_v = \mathrm{Exp}(1) + \varepsilon V_v$):* Can we show that for small fixed $\varepsilon > 0$, $g_\varepsilon(1, t)$ retains two-sided quadratic curvature on *some* open interval $I \subset (0,\infty)$ (or `(Curv)` at *some* $t_0$), e.g., via Busemann/queuing regularity of $t \mapsto \mathbb{E}[B_\varepsilon^{(t)}(e_2)]$ or controlling $\sup_{k \in I\cdot N} \mathbb{E}[Z_{N,k}^\varepsilon] \le C/N$ ($C^{1,1}$ upper bound, which rules out Cantor staircases and forces $-g_\varepsilon'' \in L^\infty$ with positive curvature on a positive-measure set, since $|g_\varepsilon - g_0| \le 2\varepsilon$ guarantees $g_\varepsilon$ cannot be globally affine)?
  - *In Gaussian LPP:* Push KMT / near-axis Brownian LPP approximation or full-lattice $Z_{N,k}$ bounds below the $h \sim t^{5/4}$ barrier.
- **1B (Direct variance contraction / OU-Nash interpolation in Gaussian or Perturbed LPP without `(Curv)`):**
  - *In Gaussian LPP:* Prove the short-time OU gradient / square-root interpolation inequality $\operatorname{Var} F_{n,m} \le C \sqrt{\mathcal{E}_{n,m}\mathcal{H}_{n,m}}$ at $m = n^{6/11}$ (`FPP` Results 58, 60, 61) using discrete planar ordering and coalescing directed trees.
  - *In Perturbed Exponential LPP:* Bootstrap a multiscale induction directly from $\varepsilon = 0$? *(Caution: at fixed $\varepsilon > 0$ and $n \to \infty$, naive perturbation breaks past $n \sim \varepsilon^{-c}$ unless paired with a renormalization/contraction step that does not rely on unknown asymptotic curvature at $h \ll \sqrt{\varepsilon}$.)*

### Target 2: Quantitative Polynomial Shape Moduli ($|h|^p$ Concavity / $C^{1,\alpha}$ Differentiability) & Power-Law Diagonal Variance Lower Bound / $n^\xi$ Wandering ($\xi < 1$)
- Even if $p = 2, \alpha = 1$ (`(Curv)`) is hard, proving **any finite polynomial concavity modulus** $g(\xi) + \nabla g(\xi)\cdot h - g(\xi+h) \ge c |h|^p$ ($p < \infty$) or **$C^{1,\alpha}$ upper modulus** $\le C |h|^{1+\alpha}$ ($\alpha > 0$) for Gaussian or perturbed LPP beats $\exp(-|h|^{-P})$ and $(\log\log(1/|h|))^{-1/130}$ in FPP, and immediately implies sublinear power wandering $n^\xi$ ($\xi < 1$) and power-law diagonal variance lower bounds $\operatorname{Var} L(0,(n,n)) \ge c n^\delta$.

### Target 3: Coalescence Exponent $> 1/2$ & Profile-Increment Variance Power Saving
- Beat `FPP` Result 31's $O(r^{-1/4}\log^6 r)$ coalescence bound past the $r^{-1/2}$ threshold in Gaussian or perturbed LPP using planar monotonicity of the directed geodesic tree and queuing cocycles, yielding $\operatorname{Var}(L(0,(n,k)) - L(0,(n,0))) \le C k^{2-\theta}$.
