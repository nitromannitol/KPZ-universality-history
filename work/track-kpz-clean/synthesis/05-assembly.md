# What is known about the hypotheses in the working proof

[The 68-page LPP argument](../manuscript/round-05/candidate.pdf) · [LaTeX](../manuscript/round-05/candidate.tex) · [The 53-page supplement](../manuscript/round-05/hypotheses.pdf) · [LaTeX](../manuscript/round-05/hypotheses.tex)

These are unrefereed research drafts. The first paper contains the short argument. The supplement gives alternatives at different levels of generality. Reading the first paper does not require the supplement. The decimal references to the earlier text in the first paper are cross-indexed in §18. The section numbers inside an individual argument in the supplement are local to that argument.

## The simple case

**Conditional on the working proof.** Take independent copies of a weight whose distribution function $F$ is continuous and log-concave on a bounded interval of support. A positive affine change reduces that interval to $[0,1]$. The argument on pp. 1–51 gives a locally Hölder continuous negative second derivative of the shape, directional Busemann limits for each fixed interior velocity, a variance rate strictly greater than the squared slope, and the estimates for the scaled field. The argument on pp. 52–67 identifies the entire directed landscape limit using Brownian last passage. It includes the matrix law and the existence of the GUE edge limit with the normalization in the statement. The proof proposes to avoid the three specialized input theorems in the previous draft. The shorter route using two of them is still available in the [fourth guide](04-assembly.md).

The condition is on $F$, and no $L^{1+\eta}$ estimate for the density is needed. For instance $F(x)=(1-\log x)^{-1}$ for $0<x\leq1$ is allowed, as shown on p. 1. The purpose of log-concavity is to prove estimates for low scores and for probabilities of short intervals by taking secants of a single concave function.

## Enlargements

**Conditional on the indicated replacements and the unchanged parts of the first paper.** The [joining argument](05-join.md) on pp. 1–4 of the supplement specifies the changes for the following cases.

| Weight law | Directions | Proof to use |
|---|---|---|
| Continuous log-concave $F$ with the upper-tail bound (U1), including a Gaussian | Every interior direction | The signed horizontal estimate on pp. 4–7 and the changes on pp. 7–10, with the short paper |
| Exponential plus an independent bounded or Gaussian perturbation of any fixed size | Every interior direction | The signed estimate, the general scales on pp. 10–24 and the interval argument on pp. 37–41 with the indicated parts of pp. 24–37 |
| Every nonconstant bounded law, including Bernoulli | Interior directions $v$ with $f(v)<\operatorname{ess\,sup}Y$ | The bounded horizontal proof, general scales and full comparison on pp. 24–37 |
| Signed laws with the two tail bounds (HR1), allowing atoms | The same nonsaturated directions | The signed estimate, general scales and full comparison, with the modifications on pp. 1–4 and 9–10 |

The [horizontal estimate](05-rows.md) controls the change of a row under an ordered translation. The [two-sided calculation](05-unbounded.md) treats the other appearances of boundedness, including the signed two-site measure. The [scale proof](05-scales.md) uses disjoint sets of sites witnessing large losses. Applied twice, the same inequality bounds lower tails and gives a positive score with positive probability. The [general comparison](05-comparison.md) uses a common rule at ties and probabilities of intervals at fixed resolution. The [shorter comparison](05-density.md) looks at the winning arrival in a sampled layer to obtain estimates down to arbitrary interval lengths. It includes several sufficient criteria in the presence of a singular component.

## Sharpness and the missing implication

**Proved reductions.** For the field that counts the terminal vertex, tightness in the topology of locally uniform convergence to continuous functions requires
$$
 \lim_{u\to\infty}u^5\mathbb P(|Y|>u)=0 .
$$
Indeed the recursion reads off every weight by taking differences of nearby values of the field. There are order $N^{5/3}$ independent weights in a fixed rescaled space-time rectangle. This also explains why a finite fifth moment is stronger than this necessary condition. The last two pages of the short paper prove this necessity, exclude directions attaining the largest possible weight, and give the nondegeneracy argument for the two exponents.

The [last part of the supplement](05-tails.md), pp. 41–53, reduces convergence at a fixed velocity to a corrected one-point estimate at every fixed transverse shift, the input and output Brownian laws on one time interval, and the negative fifth-tail condition. It gives a transfer from clipped laws and a pointwise curvature expansion under the estimates stated there. Its probability bound (FT1) forces the corresponding positive tail condition.

**Open here.** For a general law satisfying the displayed limit and a nonsaturated direction, the one-point estimate and the input and output Brownian laws have not been deduced from that limit. The reduction does not prove that the tail condition by itself suffices. No conclusion for omitted endpoints is implicit in this test.
