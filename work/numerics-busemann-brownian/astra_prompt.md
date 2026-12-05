# Request: a research plan to decide whether KPZ universality holds for planar LPP with weights having finite moments of order > 5

You are advising a probabilist (the PI of this repository) and a numerics agent. Do not edit any file; you are in a read-only sandbox. Produce your answer as one markdown document in your final message.

## The question

Planar directed last-passage percolation on Z^2 with i.i.d. vertex weights. The physics prediction (Flory-type argument from the early 1990s, Zhang 1990; Lam, Sander, Wolf 1992; restated by Gueudre, Le Doussal, Bouchaud, Rosso, arXiv:1411.1242, and by Berger and Torri, Ann. Probab. 2019) is that KPZ scaling (chi = 1/3, xi = 2/3, Tracy-Widom and Airy statistics, Brownian Busemann functions) holds when the weight tail exponent alpha > 5 (roughly: finite fifth moment), and fails for 2 < alpha < 5, where single large weights dominate with Flory exponents xi = (1+alpha)/(2 alpha - 1), chi = 3/(2 alpha - 1). Nothing is proved for 2 < alpha; KPZ is not proved for any non-integrable law. Hambly and Martin (PTRF 137, 2007) treat alpha < 2.

Our main goal now: determine, as decisively as numerics and theory allow, whether "finite moments beyond 5 implies KPZ universality" is actually true, or whether it fails (for some laws with finite fifth moment, or for some KPZ observable), or whether the true threshold is different. We want a concrete plan.

Please address:
1. Sharpen the conjecture. What exact tail condition is the right one (finite fifth moment, lim s^5 P(w > s) = 0, tail exponent > 5, something else)? Compare with the sharp edge-universality condition for Wigner matrices (Tracy-Widom for the top eigenvalue iff lim s^4 P(|x| > s) = 0, Lee and Yin, if you are confident of that statement). Could different KPZ observables (fluctuation exponent chi, one-point Tracy-Widom law, Airy_2 process, Brownian Busemann increments, transversal exponent) have different thresholds? Is the Flory argument reliable right above alpha = 5, and what are the predicted finite-size corrections for alpha = 5 + delta? (Our rough estimate: the largest weight in the KPZ window of n^{5/3} sites is n^{5/(3 alpha)}, so the relative correction to n^{1/3} fluctuations is about n^{(5 - alpha)/(3 alpha)}, i.e. n^{-1/18} for alpha = 6, which is extremely slow. Check or correct this.)
2. Design decisive numerics. Which laws (Pareto alpha in what grid, laws with tail s^{-5} times log factors at the borderline, lognormal and Weibull as "all moments finite but heavy at accessible scales"), which observables, which system sizes, which estimators (local exponents, finite-size scaling, extrapolation in n), and what result would falsify the conjecture versus support it. How do we beat the slow corrections near alpha = 5? Ideas we have not evaluated: truncating weights at level n^beta to separate the large-weight contribution; measuring the fraction of the passage time carried by the top few weights on the geodesic; comparing point-to-point, point-to-line and stationary (Busemann) observables.
3. Theory that could settle parts rigorously or at least sharply: e.g. a proof that KPZ fails (chi > 1/3 or superdiffusive Busemann increments) for some alpha < 5; a reduction showing that for alpha > 5 large weights are irrelevant at scale n^{1/3} given localization of geodesics; anything else. Say what inputs each would need. The repository rules (AGENTS.md) list what counts as a main target and what is already proved; RULED-OUT.md lists failed approaches; check them.
4. A prioritized first-steps list with compute estimates.

## What we have (all numerical unless stated)

Code and data: `work/numerics-busemann-brownian/` (C simulators `busemann_ring.c`, `planar_p2l.c`, sampler `rng_zig.h`; Python analysis `ringlib.py`, `uniform_fss.py`, `scan_analyze.py`, `laws_figure.py`). Read `README.md`, `AGENTS.md`, `RESULTS.md`, `RULED-OUT.md`, `writing-style.md` at the repository root for project context.

Method. Horizontal Busemann increments I_j = B((j,0),(j+1,0)) in the diagonal direction are simulated as the stationary state of the LPP row recursion (equivalently the fixed point of a single-server queue with i.i.d. service times, Mairesse-Prabhakar 2003) on a ring Z_L with conserved sum L mu; mu is tuned by bisection so the mean vertical increment equals mu (diagonal direction). Diagnostics: covariance C(k), spectral density S(q) at q = 2 pi m / L (m >= 1, unaffected by the ring constraint), long-run variance sigma^2 = S(0+), effective Hurst exponent H_eff from the log-slope of S(q) (Var(S_n) ~ n^{2H}, n ~ 1/q), window-sum moments. Exp(1) control reproduces the exact Dirichlet (i.i.d. conditioned on the sum) law to 4 digits. A planar point-to-line triangle simulation (T up to 32768) agrees with the ring C(k) up to a constant offset that shrinks with T. Compute: one 24-core Linux machine and a 12-core Mac. Cost: ring L = 4096 for 5e6 rows takes about 8 minutes on one core for heavy-tailed laws; L = 16384 for 1.2e7 rows about 1 hour.

Findings.
- Light / log-concave laws (U[0,1], N(0,1), Exp+N(0,1), Gamma(2), Gamma(4)) and Bernoulli: negative increment correlations, C(k) ~ A k^{-2} (uniform: exponent 1.98 +- 0.01 at L = 16384), S(q) has a finite plateau (uniform: sigma^2/Var I_0 = 0.482 +- 0.001), collapse across L = 1024, 4096, 16384, Gaussian window statistics. Looks Brownian with sigma^2 != Var I_0.
- Log-convex densities (Gamma(1/2), Gamma(1/4), hyperexponential, Pareto, Weibull(1/2)): positive correlations. Exp(1): exactly zero (Burke). The sign tracks log-concavity of the bulk of the density, not tail weight (all Gamma laws have exponential tails, sign flips at k = 1).
- Effective Hurst exponent H_eff at L = 4096, windows n ~ 12, 38, 125, 363:
  - Pareto(6): 0.551, 0.543, 0.516, 0.48(4)  (levels off; sigma^2/Var I_0 ~ 1.54)
  - Pareto(10): levels off, sigma^2/Var I_0 ~ 1.21
  - Weibull(1/2) (E^2): levels off, ~ 1.67
  - lognormal e^{sigma Z}: sigma = 0.5 flat (~1.0); sigma = 0.75: 0.541, 0.528, 0.532, 0.45(5); sigma = 1: 0.586, 0.576, 0.544(12), 0.51(3); sigma = 1.25: 0.621, 0.624, 0.620, 0.58(2). The scale where S(q) rises fastest moves to smaller q as sigma grows (q ~ 0.05, 0.02, 0.007 for sigma = 0.75, 1, 1.25), roughly like a crossover scale growing as exp(2 sigma^2).
  - Pareto(4.5): 0.584, 0.588, 0.585(12), 0.58(3): constant, i.e. superdiffusive Busemann increments over a factor 30 in scale. Flory prediction H = chi/xi = 3/(1+alpha) = 0.545; a first-order Hoeffding (ANOVA) heuristic with KPZ geometry gives (7 - alpha)/4 = 0.625 and with Flory geometry 3/(1+alpha). Measured 0.585 lies between.
- Running now: Pareto(4.5) and lognormal(sigma = 1) at L = 16384 (reaching n ~ 2000); uniform at L = 32768 and 65536.

Heuristic (ours, unverified): what matters at scale k is the local tail exponent alpha_loc(x) = -d log P(w > x)/d log x evaluated at the largest weight among the ~k^{5/2} sites that control increments k apart; for lognormal this is about sqrt(2 ln N)/sigma, which is near 5 at our scales for sigma = 1.

Attached images: `figures/fig8_laws.png` (left: C(1)/C(0) for 17 laws grouped by density shape; right: S(q)/Var I_0 at L = 1024 and 4096 for heavy-tailed laws) and `figures/fss1_spectrum_unif.png` (uniform spectrum collapse across L).

## Output format

A markdown plan with sections: (A) sharpened conjecture(s) and what exactly would count as a counterexample; (B) theory: threshold reliability, corrections near alpha = 5, candidate rigorous statements with required inputs; (C) numerical program: laws, observables, sizes, estimators, compute estimates, decision criteria; (D) prioritized first steps for the next 48 hours of compute. Label every claim as proved (with a checked reference), heuristic, or numerical. Do not invent references; if unsure of a citation, say so.
