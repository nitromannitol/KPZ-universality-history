# Planar last passage and the directed landscape

[Read the paper](../manuscript/round-06/lpp.pdf) · [LaTeX](../manuscript/round-06/lpp.tex) · [Checks and provenance](../STATUS.md)

## What the proof claims

**Proved under the stated hypotheses in the draft, unrefereed.** For i.i.d. real vertex weights in planar up-right last passage, the proposed Theorem 1.1 gives local $C^{2,\delta}$ regularity of the shape with strictly negative second derivative. At each fixed interior velocity $v$, the Busemann limits exist on one event for all starting pairs and all sequences approaching that direction. The event may depend on $v$. The asymptotic spatial variance $D$ exists and is strictly larger than $f'(v)^2$. The whole centered, interpolated field converges in law locally uniformly off the time diagonal to the directed landscape. In particular the diagonal limit is GUE Tracy–Widom.

The spatial and height scales in (1.1) use $\lambda=-f''(v)$ and $D$. The powers $2/3$ and $1/3$ are sharp in the sense of Proposition 18.1. At the characteristic pair the variance divided by $N^{2/3}$ has a finite positive limit. The largest wandering over geodesics is tight in units $N^{2/3}$ and with probability bounded below every such geodesic is displaced by at least $cN^{2/3}$ at the middle cut.

## Where to start

| Pages | Statement or argument |
| --- | --- |
| 1–3 | The theorem, normalization, two perturbation families and proof idea |
| 3–13 | Stationary rows, geometric bounds on the two scales, Busemann limits and insertion |
| 13–20 | Uniform estimates, a probability density estimate, the integral formula for a row and counts of paths |
| 20–34 | The comparison at the meeting of two paths and the strict inequality for $D$ |
| 34–39 | Brownian approximation, changes of slope, curvature, tightness and the limiting stationary law |
| 39–48 | Identification from one stationary input and one pair of inputs, Brownian last passage and the GUE density |
| 48–52 | Sharp scales, necessary hypotheses and the two appendices |

For the first reading, take uniform weights and omit both appendices. For a standard Gaussian add Appendix A. For an exponential with bounded independent noise add Appendix B. For a Gaussian with bounded independent noise use both.

The main argument has three steps.

1. Translate the input height one coordinate at a time. Comparing its motion across one update gives a moment bound on horizontal rows and an integral formula on diagonal rows. The latter has an error measure supported on two paths coming from neighboring sites.
2. Compare the law weighted by that measure to the ordinary law, observing exteriors of decreasing boxes about the two paths. Both must fit an interval of score differences fixed by the exterior. Its width appears on both sides of the comparison. This permits a power estimate even on exteriors with arbitrarily small intervals.
3. Apply the resulting Brownian approximation at two slope changes in the same slab. This determines curvature and both powers. In the limit, a Brownian initial condition identifies the transition for a single input. One coupled pair of Brownian initial conditions identifies the joint law. Brownian last passage supplies the reference law in the same normalization.

## Hypotheses and limitations

**Sufficient in the draft.** The basic condition is a nonconstant law with continuous log-concave distribution function $F$. In a translation with positive mean and $0<F(0)<1$ require $S(u+v+a)\leq C S(u)S(v)$ for $S=1-F$ and all $u,v\geq0$, with fixed $a,C\geq0$. A finite upper endpoint suffices for this last inequality. There is no $L^{1+\eta}$ density assumption. Section 1 gives an example where the density has no such integrability.

**Additional sufficient cases in the draft.** Corollary 1.2 allows an independent bounded perturbation of a nondegenerate Gaussian and an independent perturbation $V$ of a rate-$r$ exponential when $V$ is bounded below and $\mathbb E e^{rV}<\infty$. The perturbation can have atoms. The total weight here has a density. Appendix B treats mixtures for which two conditionally independent draws with the same auxiliary variable have a joint law bounded below by a positive multiple of the product law. It gives all needed product and interval estimates. The density of the maximum is bounded above after restriction to an event of arbitrarily high probability observable from the allowed sites. This is enough in §9.3.

**Necessary for the field.** The independent arrivals in a compact scaled window force $u^5\mathbb P(|Y|>u)\to0$ by the one-step recursion and continuity of a tight field. This argument uses the counted endpoint. It gives no such necessity at a single pair. At a finite upper endpoint $b_*$ a direction with $f(v)=b_*$ cannot have the proposed limit under shape centering. The sufficient hypotheses in Theorem 1.1 are not claimed optimal. The paper makes no general assertion for atomic total weights.

## External results

The proof uses standard analysis, weak convergence, martingales, Gaussian calculus, Brownian motion and Itô's formula. It uses the Brownian last-passage normalization of [Dauvergne, Ortmann and Virág](https://arxiv.org/pdf/1812.00309v7). The existence of the reference limit and the comparison with that limit are argued in §§13–17. The paper assumes no specialized theorem from DOV, Dauvergne–Virág or Dauvergne–Zhang. Section 15 adapts an argument of [Dauvergne and Zhang](https://arxiv.org/pdf/2412.13032v3), §16 gives the finite matrix calculation, and §17 derives the reference estimates. The paper includes the lattice estimates as well. Neither the 201-page LPP source nor the history compilation is a black-box assumption.

## Where review would help most

The argument is a working proof. In §9.3 the finer observation must preserve the tests for an arbitrary completion with the same meeting cell. In §§9.4–10 the common part of the sampling must be visible before the hidden weights are integrated. In §§14–15 the observations of two spatial sides include all internal increments of the Brownian input, and the switches of observation use only the data already seen. Appendix A uses two different changes of variables to compare the signed areas. Appendix B must be checked with the tube restriction imposed before the prices are chosen. These are priority points for independent mathematical verification.
