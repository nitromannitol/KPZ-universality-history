# The directed landscape for one-dimensional growth

These drafts were written by AI models on 17 and 18 December 2026. No person has checked any proof in them. [STATUS.md](STATUS.md) records their sources and checks.

| Draft | Pages | Claim |
|---|---|---|
| [Planar last passage with general weights](manuscript/general/lpp.pdf) | 58 | Vertex LPP converges to the directed landscape for general weight laws |
| [Local growth and the KPZ fixed point](manuscript/unified/unified.pdf) | 49 | One conditional theorem for ordered local height evolutions, checked for five model families |
| [The common proof](manuscript/common/growth.pdf) | 23 | Four properties of stationary heights give the directed landscape for LPP, polymers, first passage and Burgers |
| [The common proof with weaker moments](manuscript/tails/growth.pdf) | 27 | The same with moments of order $\rho>3$ |
| [Stationary heights and the scale of KPZ growth](manuscript/scale/scale.pdf) | 25 | A common theorem for local ordered height models that derives the scales |
| [An equilibrium criterion](manuscript/evolution/evolution.pdf) | 11 | Identifies limiting height evolutions from equilibrium properties |
| [A variance criterion](manuscript/variance/variance.pdf) | 13 | The same with a single variance estimate |
| [Moving a set of starting points](manuscript/moves/moves.pdf) | 11 | One finite comparison formula for five models |

Below the two main drafts come the other drafts and the six rounds that shortened the LPP proof.

**[Local growth and the KPZ fixed point, 49 pages](manuscript/unified/unified.pdf)** · [Standalone LaTeX](manuscript/unified/unified.tex) · [Which models does it cover?](synthesis/general-03.md)

Theorem 1.1 on page 2 gives a conditional theorem for ordered local height evolutions. The common proof takes pages 1–20. Starting with the rates or equations, the draft gives model proofs for asymmetric exclusion, a class of totally asymmetric zero range processes, simultaneous updates from two parents, nonlinear interacting Brownian heights and the stochastic heat equation. Section 17 gives joint convergence from point sources to the directed landscape and exhibits a case where the result for continuous data holds and a point source fails. Sections 18–22 give additional tests for curvature, forcing and the equilibrium row. The [model list](synthesis/scope.md) includes open cases.

These are AI-generated, unrefereed proofs. The general theorem uses DOV for the reference evolution and DZ for the joint coupling.

Theorem 12.2 on page 23 starts with a random update and two independent variables. The test in (12.3) bounds the mean of the exponential of the output at one intermediate slope given the outputs at two other slopes. The identity in (12.7) gives the stationary row. Together they imply positive curvature and the joint limit. Page 24 gives examples with integer and real heights.

The [alternative proof of Section 10](synthesis/coupling.md) derives the joint coupling from DOV alone, given the one-profile result of Sections 5–9. The PDF retains the shorter proof using DZ.

For models preserving order of increments, a [test of just two profiles at one point](synthesis/one-point.md) can replace the maximum estimate on a growing box.

[Physical hypotheses](synthesis/physics.md) · [A static test using two-point functions](synthesis/response.md) · [Why exact order needs another look](synthesis/order.md)

[Conditioning on two heights](synthesis/interpolation.md) gives a shorter common proof of the comparison of maxima for exclusion, zero range and simultaneous updates.

[Spatially correlated Gaussian forcing](synthesis/correlated.md) gives a conditional extension and a matching obstruction for positive power-law correlations.

[Tests using growth from planes](synthesis/planes.md) give a conditional version without prescribing any equilibrium law. The [guide to the extensions](synthesis/general-04.md) covers directed polymers, undirected first passage, internal states and time jumps.

## The directed landscape for planar last passage

**[Read the 58-page LPP proof](manuscript/general/lpp.pdf)** · [Standalone LaTeX](manuscript/general/lpp.tex) · [Hypotheses and reading guide](synthesis/general.md)

Theorem 1.1 on page 1 starts with i.i.d. vertex weights. It gives convergence of the full field of passage times to the directed landscape, locally uniformly for positive time differences. It also gives strict curvature, directional Busemann limits and GUE Tracy–Widom fluctuations. The proof derives the Brownian limit of the stationary increments and includes identification of the limiting field. It uses standard analysis and probability. It requires no theorem from DOV, DV or DZ.

The theorem covers every nonconstant bounded law, including Bernoulli, at each fixed interior speed where the shape is strictly below the upper endpoint. The two tail inequalities in (1.2) also cover Gaussian and perturbed exponential weights. Section 19 explains why the restriction on directions is necessary. The optimal tail hypotheses remain open.

The [original theorem](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L91-L127) has more restrictive hypotheses. For a shorter version with additional assumptions on the weights, see the [52-page proof](manuscript/round-06/lpp.pdf).

All the papers here are AI-generated, unrefereed drafts. The [working record](STATUS.md) describes their sources and checks.

## What carries over to the other models?

**[Stationary heights and the scale of KPZ growth, 25 pages](manuscript/scale/scale.pdf)** · [Standalone LaTeX](manuscript/scale/scale.tex) · [Assumptions, models and proof guide](synthesis/general-02.md)

Theorem 1.1 gives a common proof for local ordered height models. It requires control of the error in evolving a maximum, nearby stationary states, moment bounds along rows, a Brownian limit at one slope and a lower bound on the departure of the mean growth rate from linearity along one sequence. It derives the scales, which can include a slowly varying factor. It gives joint convergence to the evolution by one directed landscape for continuous inputs with a linear bound. Sections 12–13 give proofs from the rates for asymmetric exclusion, including a varying symmetric part, and a class of zero range processes. Section 14 checks the estimate on evolving maxima for some nonlinear updates and viscous equations. Their remaining hypotheses are separate.

[A variance criterion for the KPZ fixed point, 13 pages](manuscript/variance/variance.pdf) · [Standalone LaTeX](manuscript/variance/variance.tex)

This alternative classification of limiting transitions replaces the half-line independence estimate below by monotone dependence of the heights at just two times and a single variance estimate. It permits a zero time multiplier. All three papers in this section use DOV for the reference law and DZ for the coupled conclusion.

**[An equilibrium criterion for the KPZ fixed point, 11 pages](manuscript/evolution/evolution.pdf)** · [Standalone LaTeX](manuscript/evolution/evolution.tex) · [Proposed scope and model list](synthesis/scope.md)

Theorem 1.1 classifies limiting height evolutions. Assume an ordered, translation invariant Markov evolution continuous in the initial profile. Its spatial increments preserve Brownian motion. The expected height at one point is submodular in the starting profile. In equilibrium the changes in height far from a spatial cut must decouple across it at a scale $t^\gamma$ with $\gamma>1/2$, as specified in (1.2). The conclusion is the KPZ fixed point up to deterministic translations and a time multiplier. The multiplier can vanish, giving a deterministic evolution. The proof recovers the three constants and uses only DOV as a specialized input. Corollary 6.1 uses DZ to couple several starting profiles. The Edwards–Wilkinson example shows why the strict threshold matters.

This is a conditional identification theorem. For general microscopic models the remaining questions include tightness, equilibrium, spatial separation and nondegeneracy. See [the first general round](synthesis/general-01.md) for the proof strategy and the specific work that remains.

[Moving a set of starting points, 11 pages](manuscript/moves/moves.pdf) · [Standalone LaTeX](manuscript/moves/moves.tex) · [Exact finite checks](verification/check_moves.py)

**Finite comparison.** One formula applies to vertex LPP, directed polymers, first passage in open strips, Poisson forcing of Burgers on a mesh and ballistic deposition. It expresses the change in an expected maximum as the contribution of one randomly chosen interval, up to the explicit errors in Theorem 1.1. Lemma 5.1 controls dependence across scales. Theorem 6.2 gives a quantitative Brownian comparison under uniform estimates. Verifying those estimates from the individual growth rules is ongoing.

[Notes for the other proof groups](synthesis/parallel.md) cover the current work on the displacement comparison, including the finite polymer calculation and the question about conditioning on the exterior of a box.

[The common proof, 23 pages](manuscript/common/growth.pdf) · [Standalone LaTeX](manuscript/common/growth.tex) · [Hypotheses and connection with LPP](synthesis/common.md)

**Conditional theorem.** For vertex LPP, directed polymers, planar first passage, Poisson forcing of Burgers and Brownian last passage, assume the following properties of stationary heights.

1. The heights exist and satisfy the growth rule for slopes near the chosen slope.
2. Their mean growth rate has a quadratic expansion with strictly positive quadratic coefficient at the chosen slope.
3. Centered increments along a row satisfy uniform moment bounds of order $\rho>15/2$ on the square-root scale, with the local oscillation bound in (1.3).
4. At the chosen slope the centered row converges under diffusive scaling to a Brownian motion of positive variance rate.

Theorem 1.1 on page 2 gives the directed landscape limit, $N^{1/3}$ fluctuations with the GUE Tracy–Widom one-point law, and $N^{2/3}$ wandering. It also gives joint convergence with the stationary evolution. The proof compares scores in disjoint strips to bound fluctuations in time by differences in space. Varying the stationary slope controls the probability of leaving a strip.

The [LPP proof](manuscript/general/lpp.pdf) derives the hypotheses through Section 13. The common paper verifies them for Brownian last passage. Their verification for directed polymers, planar first passage and Poisson forcing is separate work.

[The 27-page proof with weaker moment assumptions](manuscript/tails/growth.pdf) · [Standalone LaTeX](manuscript/tails/growth.tex) · [The estimates and the tail question](synthesis/tails.md)

This version uses $\rho>3$ together with the necessary tail test on individual weights or edges. The remaining hypotheses are the same.

## The six rounds of the LPP proof

[How we went from 201 pages to 58](synthesis/method.md) describes the assignments, the independent comparisons and the choices made after each round.

### Round 6

**[Read the 52-page LPP draft](manuscript/round-06/lpp.pdf)** · [Standalone LaTeX source](manuscript/round-06/lpp.tex) · [Guide to the proof and hypotheses](synthesis/06-assembly.md)

Page 1 states the proposed theorem and its corollary. They cover uniform weights, Gaussian weights and exponential weights with arbitrary independent bounded perturbations. The conclusion includes convergence of the full field to the directed landscape, the GUE Tracy–Widom limit, local regularity and strict curvature of the shape, and directional Busemann limits. The two appendices treat negative weights and mixtures. The proof includes the identification step, with no specialized theorem from DOV, DV or DZ assumed. It uses standard analysis and probability, including Brownian motion and Itô calculus.

Section 18 distinguishes the sharp powers from the question of optimal assumptions. The proof of necessity of a vanishing fifth tail concerns convergence of the field. Sufficiency at all nonsaturated directions remains open in this argument.

This is an AI-generated, unrefereed working draft. The paper is a proposed proof and has not received human mathematical verification. The earlier rounds below record intermediate arguments and alternatives.

### Round 5

[Read the combined 68-page draft](manuscript/round-05/candidate.pdf) · [Download the LaTeX](manuscript/round-05/candidate.tex) · [Read the guide to the hypotheses](synthesis/05-assembly.md)

The first page gives the statement and the normalization. The lattice argument occupies §§2–17. Section 18 checks the estimates needed for the remainder of the proof. Sections 19–24 construct and identify the limit, including its joint law and the GUE normalization. Section 25 gives necessary conditions. In this version the weights have a continuous log-concave distribution function on a bounded interval. There is no integrability requirement on the density beyond having mass one.

The separate [53-page supplement on the hypotheses](manuscript/round-05/hypotheses.pdf) ([source](manuscript/round-05/hypotheses.tex)) gives the proposed extensions to Gaussian and perturbed exponential weights and to bounded laws with atoms away from saturation. Pages 41–53 separate the necessary fifth-power condition from two remaining probability estimates under general tails.

This is a working paper for discussion. Some local references still use the numbering of the longer manuscript, with the correspondence on pp. 50–51. The arguments have not received independent mathematical verification.

### Round 4

[From a stationary profile to the directed landscape](manuscript/round-04/candidate.pdf) · [LaTeX](manuscript/round-04/candidate.tex) · [How to join the two arguments](synthesis/04-assembly.md)

The new 18-page section starts from three lattice estimates and gives a direct comparison with Brownian last passage, the finite GUE identity, the joint law and the [sharpness statements](synthesis/04-sharpness.md). It replaces the identification in the 58-page paper, which still supplies the earlier lattice arguments. The guide includes a shorter alternative using two reference theorems.

### Round 3

[Read the 58-page PDF](manuscript/round-03/candidate.pdf) · [LaTeX](manuscript/round-03/candidate.tex) · [Outline and dependencies](synthesis/03-assembly.md)

The third version brings the LPP arguments into one working paper. Its main additions are a common integration identity, a proof of positive scores from one long trial and a simpler comparison between the two terminal choices. The proof of identification uses three external results. Some cross-references still point to the numbering of the source paper.

### Round 2

Start with [the argument in time layers](synthesis/02-assembly.md). It supersedes the first version where specified there.

1. [Time layers](synthesis/02-layers.md) derive both width powers, path estimates and tails from two preliminary inputs. A finite Gaussian argument gives the upper side of the support estimate.
2. [Comparison at a split](synthesis/02-comparison.md) uses two prices visible outside a box. Their difference controls both the ordinary meeting probability and the interval on which the two routes exchange order. There is no terminal height bin.
3. [Strict excess](synthesis/02-excess.md) compares a shifted pair of weights using a single bounded part of an arrival density.
4. [The last endpoint](synthesis/02-endpoint.md) derives quantitative Brownian approximation for LPP and FPP and gives the continuum calculation for Burgers. The inputs to the three applications are distinct.

The final curvature and identification arguments are those from round 1 with the new inputs. The largest retained parts of the LPP proof are the two translation arguments, the repeated estimates on spatial scales and the construction that forces a meeting inside a box.

### Round 1

Start with [the assembled argument](synthesis/01-assembly.md). It gives a conditional proof by replacement of specified parts of the released text. Four notes supply the replacements in proof order.

1. [Scales before curvature](synthesis/01-scales.md) uses a lower variance bound and independent events on slabs to give power estimates at every height. The final argument prescribes the nearby velocities explicitly.
2. [Separation and comparison](synthesis/01-separation.md) counts middle segments of exact geodesics and compares two ordinary conditional expectations against a common scalar.
3. [Curvature](synthesis/01-curvature.md) compares the two tilt sizes in the same random kernel.
4. [Identification](synthesis/01-identification.md) transfers one stationary law by a second terminal test and then compares the limiting kernels.

The largest retained inputs concern the construction and resampling of pairs of paths in §§8–10 and the two-site translation calculation. Strict excess of the variance rate over the squared slope uses the separate lower bound (5.1).
