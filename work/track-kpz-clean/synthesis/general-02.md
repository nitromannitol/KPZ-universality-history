# From stationary rows to the KPZ fixed point

[The main paper, 25 pages](../manuscript/scale/scale.pdf) · [LaTeX](../manuscript/scale/scale.tex) · [A separate criterion using one variance, 13 pages](../manuscript/variance/variance.pdf)

**Unrefereed, 18 December 2026.** The main result is Theorem 1.1 on page 2. It gives joint convergence of height trajectories from finitely many continuous initial profiles of at most linear growth, with one directed landscape for all of them. The hypotheses in Section 1 are microscopic. No facts about convergence of the height at positive times are assumed.

## What has to be supplied

- An ordered height evolution with local comparison, space and time symmetry, independence in successive intervals and independence across spatial cuts up to a bounded range.
- Stationary states at nearby slopes, with square-root moment bounds along rows, local oscillation bounds and a Brownian limit of positive variance rate $D$ on **one** initial row.
- For the mean growth rate $b$, at some finite $p>2$ one needs $\limsup_{r\downarrow0}G(r)/r^p=\infty$, where $G(r)=(b(d+r)+b(d-r))/2-b(d)$.
- Evolving a maximum of two or three test profiles introduces at most $O(N^{1/(p+1)})$ error in each fixed moment in the boxes in (1.6). It suffices to test stationary inputs and regular approximations to continuous piecewise linear inputs. The bound on a fixed test need not hold simultaneously for all the tests.

**Proved in the draft under these hypotheses.** The mean growth rate is convex near the chosen slope $d$ and differentiable there. After subtracting its tangent we get a quadratic asymptotic, normalized by $G(r)$. The equations $T=S/(D^2G(1/S))$ and $W=2S^2/D$ determine the time, height and space scales. In particular $S=T^{1/3+o(1)}$ and $W=T^{2/3+o(1)}$. A positive second derivative gives the usual constants. In general the proof allows a slowly varying factor.

## Why this works

Two copies using disjoint parts of the noise have independent height changes. Compare them to a single stationary field at two locations. The difference between those two changes is bounded by **two spatial increments**. To keep the comparison local, put a stationary profile of another slope below the base near the center and above it at one edge. Do the same at the other edge. Both extra profiles can be made to lose at the terminal. Local order and the estimate on evolving three inputs give the comparison without following any path. Applying the same calculation at a spatial cut gives independence in the limit, up to the failure probability of the two comparisons.

For a weak lower bound on $G$ we first choose radii maximizing $G(r)/r^p$ over larger radii. These give precisely the upper bound on larger slope changes needed in the preceding comparison. If $p\geq3$, Section 4 shows why we can restart with $p<3$. In a limiting map the response to Brownian drift is convex. Nonzero curvature somewhere forces at least a quadratic second difference at zero by translating the Brownian path on a bounded interval. This excludes a higher power at all sufficiently small radii. Section 4 can be skipped under a positive curvature lower bound.

For $p<3$ separation has exponent $2/(p+1)>1/2$. Sections 5–10 give the classification there, using the [one-obstacle argument](general-01.md). Section 11 uses the growth rate of tilted profiles over a long duration to fix the coefficient. The quadratic response at the chosen radii forces another chosen radius within a factor two of each small radius. This removes all subsequences. See also [the earlier argument with a supporting line](curvature.md).

## Cases verified in the paper

**Proved in the draft.** Section 12 verifies the hypotheses for nearest-neighbor asymmetric simple exclusion, including leftward jumps, and for bounded, totally asymmetric zero range rates satisfying the displayed inequality of Theorem 12.1, for instance $g(j)=j/(1+j)$. The proof follows the order of discrepancies in three coupled systems. The cost of failing to preserve a maximum is bounded by the inversions of a binary word. The argument uses deterministic or fresh inputs for a test and the original common marks for all the evolutions. Its conditional comparison of labels concerns one pair at a time. Section 13 permits an arbitrary bounded deterministic space and time dependent symmetric rate in exclusion, even varying with the scaling parameter, at fixed positive bias.

**Conditional applications.** Section 14 verifies the estimate on evolving maxima for nonlinear convex updates and viscous equations under explicit comparison and convexity assumptions. It does not establish the equilibrium hypotheses for those models. Under two quadratic bounds on $G$, error $o(N^{1/3})$ suffices.

**Open scope.** Theorem 1.1 by itself does not give the four-variable field from singular initial data. It does not construct stationary rows for a general random environment. Undirected passage, models with memory and updates with unbounded dependence range require further arguments. The [model list](scope.md) separates these questions.

## An alternative when there is no local comparison

**Conditional theorem.** [A variance criterion](../manuscript/variance/variance.pdf) · [LaTeX](../manuscript/variance/variance.tex). Here the starting point is a limiting ordered Markov transition preserving Brownian increments, with continuity and a submodular expected height as in the [earlier theorem](../manuscript/evolution/evolution.pdf). Instead of independence across half-lines, assume the monotone dependence property of the initial and later heights in hypothesis 4, and rapid decay of
$$
 \operatorname{Var}(X_t(x)-B(0))-2|x|
$$
in the characteristic frame beyond $t^\gamma$ with $\gamma>1/2$, as quantified in (1.2). Only two times enter the dependence test. The variance identity (2.2) then controls every covariance across a spatial cut. Adding independent small errors to the finite list of observations turns these bounds into a comparison for arbitrary tests of that list. A sum of covariances on each exterior interval telescopes, which justifies replacing the unobserved Brownian increments at the two ends by independent ones. The theorem gives the KPZ fixed point up to a time multiplier and vertical speed, including the degenerate multiplier zero. It leaves compactness and positivity to be checked for each model.

Both proofs use [DOV, Theorems 1.5, 1.7, 1.8, Lemma 10.2 and Corollary 10.7](https://arxiv.org/pdf/1812.00309v7) for the reference landscape and [DZ, Theorem 1.3](https://arxiv.org/pdf/2412.13032v3) for the joint coupling. No other specialized model theorem is used.
