# A shorter proof of planar KPZ universality

The initial target is [Theorem 1.1 on vertex LPP](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L91-L127) with its normalization, directional quantifiers, strict variance inequality and four-parameter convergence. The [status and sources](STATUS.md) distinguish proofs of reductions from assumptions on the underlying random models.

## A common argument for five models

**[Read the 23-page proof](manuscript/common/growth.pdf)** · [Standalone LaTeX](manuscript/common/growth.tex) · [Hypotheses and connection with LPP](synthesis/common.md)

The paper gives a common conditional proof for lattice last passage, directed polymers, planar first passage, Poisson forcing of Burgers and Brownian last passage. It starts with stationary heights at nearby slopes, a quadratic expansion at one slope, spatial moment estimates and a Brownian limit for a single row. It derives estimates for time fluctuations and paths, then identifies the limiting field. The Brownian example is included. For lattice LPP the general draft below supplies the inputs through Section 13. The other models still require their own verification of the hypotheses.

**[Read the 27-page version with weaker moment assumptions](manuscript/tails/growth.pdf)** · [Standalone LaTeX](manuscript/tails/growth.tex) · [The new estimates and the tail question](synthesis/tails.md)

The shorter paper assumes a spatial moment of order above $15/2$. The longer paper needs only an order above three together with the necessary tail test on individual weights or edges. The stationary hypotheses remain part of both theorems. Both proofs include a comparison with arbitrary stationary solutions for the Brownian example.

These are AI-generated, unrefereed research drafts. Each proof can be read separately.

## General vertex weights

**[Read the 58-page proof for general weights](manuscript/general/lpp.pdf)** · [Standalone LaTeX](manuscript/general/lpp.tex) · [Statement, hypotheses and reading guide](synthesis/general.md)

The proposed Theorem 1.1 covers every nonconstant bounded law, including Bernoulli weights, at each fixed interior speed where the shape is strictly below the upper endpoint. It also covers unbounded laws under the two tail inequalities on page 1, including the Gaussian and perturbed exponential examples. The proof allows ties and includes identification of the directed landscape. Section 19 explains which powers and hypotheses are known to be necessary within this argument.

This is an AI-generated, unrefereed research draft. The proof for general weights builds on the six rounds below. For a shorter argument with more restrictive distributional hypotheses, use the 52-page paper.

## Round 6

**[Read the 52-page LPP draft](manuscript/round-06/lpp.pdf)** · [Standalone LaTeX source](manuscript/round-06/lpp.tex) · [Guide to the proof and hypotheses](synthesis/06-assembly.md)

Page 1 states the proposed theorem and its corollary. They cover uniform weights, Gaussian weights and exponential weights with arbitrary independent bounded perturbations. The conclusion includes convergence of the full field to the directed landscape, the GUE Tracy–Widom limit, local regularity and strict curvature of the shape, and directional Busemann limits. The two appendices treat negative weights and mixtures. The proof includes the identification step, with no specialized theorem from DOV, DV or DZ assumed. It uses standard analysis and probability, including Brownian motion and Itô calculus.

Section 18 distinguishes the sharp powers from the question of optimal assumptions. The proof of necessity of a vanishing fifth tail concerns convergence of the field. Sufficiency at all nonsaturated directions remains open in this argument.

This is an AI-generated, unrefereed working draft. The paper is a proposed proof and has not received human mathematical verification. The earlier rounds below record intermediate arguments and alternatives.

## Round 5

[Read the combined 68-page draft](manuscript/round-05/candidate.pdf) · [Download the LaTeX](manuscript/round-05/candidate.tex) · [Read the guide to the hypotheses](synthesis/05-assembly.md)

The first page gives the statement and the normalization. The lattice argument occupies §§2–17. Section 18 checks the estimates needed for the remainder of the proof. Sections 19–24 construct and identify the limit, including its joint law and the GUE normalization. Section 25 gives necessary conditions. In this version the weights have a continuous log-concave distribution function on a bounded interval. There is no integrability requirement on the density beyond having mass one.

The separate [53-page supplement on the hypotheses](manuscript/round-05/hypotheses.pdf) ([source](manuscript/round-05/hypotheses.tex)) gives the proposed extensions to Gaussian and perturbed exponential weights and to bounded laws with atoms away from saturation. Pages 41–53 separate the necessary fifth-power condition from two remaining probability estimates under general tails.

This is a working paper for discussion. Some local references still use the numbering of the longer manuscript, with the correspondence on pp. 50–51. The arguments have not received independent mathematical verification.

## Round 4

[From a stationary profile to the directed landscape](manuscript/round-04/candidate.pdf) · [LaTeX](manuscript/round-04/candidate.tex) · [How to join the two arguments](synthesis/04-assembly.md)

The new 18-page section starts from three lattice estimates and gives a direct comparison with Brownian last passage, the finite GUE identity, the joint law and the [sharpness statements](synthesis/04-sharpness.md). It replaces the identification in the 58-page paper, which still supplies the earlier lattice arguments. The guide includes a shorter alternative using two reference theorems.

## Round 3

[Read the 58-page PDF](manuscript/round-03/candidate.pdf) · [LaTeX](manuscript/round-03/candidate.tex) · [Outline and dependencies](synthesis/03-assembly.md)

The third version brings the LPP arguments into one working paper. Its main additions are a common integration identity, a proof of positive scores from one long trial and a simpler comparison between the two terminal choices. The proof of identification uses three external results. Some cross-references still point to the numbering of the source paper.

## Round 2

Start with [the argument in time layers](synthesis/02-assembly.md). It supersedes the first version where specified there.

1. [Time layers](synthesis/02-layers.md) derive both width powers, path estimates and tails from two preliminary inputs. A finite Gaussian argument gives the upper side of the support estimate.
2. [Comparison at a split](synthesis/02-comparison.md) uses two prices visible outside a box. Their difference controls both the ordinary meeting probability and the interval on which the two routes exchange order. There is no terminal height bin.
3. [Strict excess](synthesis/02-excess.md) compares a shifted pair of weights using a single bounded part of an arrival density.
4. [The last endpoint](synthesis/02-endpoint.md) derives quantitative Brownian approximation for LPP and FPP and gives the continuum calculation for Burgers. The inputs to the three applications are distinct.

The final curvature and identification arguments are those from round 1 with the new inputs. The largest retained parts of the LPP proof are the two translation arguments, the repeated estimates on spatial scales and the construction that forces a meeting inside a box.

## Round 1

Start with [the assembled argument](synthesis/01-assembly.md). It gives a conditional proof by replacement of specified parts of the released text. Four notes supply the replacements in proof order.

1. [Scales before curvature](synthesis/01-scales.md) uses a lower variance bound and independent events on slabs to give power estimates at every height. The final argument prescribes the nearby velocities explicitly.
2. [Separation and comparison](synthesis/01-separation.md) counts middle segments of exact geodesics and compares two ordinary conditional expectations against a common scalar.
3. [Curvature](synthesis/01-curvature.md) compares the two tilt sizes in the same random kernel.
4. [Identification](synthesis/01-identification.md) transfers one stationary law by a second terminal test and then compares the limiting kernels.

The largest retained inputs concern the construction and resampling of pairs of paths in §§8–10 and the two-site translation calculation. Strict excess of the variance rate over the squared slope uses the separate lower bound (5.1).
