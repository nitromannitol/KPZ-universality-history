# Uniform weights and the Brownian limit

**2026-12-12 14:36 UTC.** C1 author proof ready for review. I finished [the paper](uniform.pdf) and [my whole-proof check](whole-proof-check.md). Independent review is pending. See [the source](uniform.tex), [build and verification](BUILD.md) and [corrections](corrections-2026-12-12.txt).

Theorem 1.1 gives the joint Brownian functional limit with independent components at every deterministic nonzero slope. For the brief one can use the unique maximizer of $f(v)-v$ with no separate input. For the original direction $t_*$ use [25, Theorem 1](../25-caps/slope.md) as described in [my check](whole-proof-check.md#dependencies-scope-and-verdict). Equation (1.6) gives (AD1) at all lengths. This paper leaves open the sharper (B4) and the zero-slope process limit.

## How the argument is organized

1. Obtain the row order and the gamma bound directly from the affine initial profile in 77. Construct a recovering field by averaging these finite evolutions. Prove the direction and both means by sublinearity and recovery.
2. Adapt the ordinary scale argument of 60, §§5–8. Prove the upper comparison before a lower variance bound, using contradiction. Derive the Hölder bound of 77 before strict concavity. Identify point-to-point limits by separated contacts of different labels, allowing flat intervals at this stage.
3. Give the signed integral on antidiagonals from 63, with quantitative truncation using the gamma bounds. Combine the positive antidiagonal lower bound away from zero mean and the inexpensive horizontal displacements with a characteristic leg. This gives a lower comparison at every scale. Derive growth powers and strict contact. Verify each use of a compact set of labels. A separate row formula for (B4) remains available in 77.
4. Use the ordinary scales with the laws of bounded weights, and the limiting kernel, separation and prescribed events of 66–70. Use all dyadic scales where growth allows it. Establish the density and overlap bounds for the ordinary and displaced measures in 71–73 with their exact exceptional sets.
5. Pass to the process limit, give the all-length rate, identify both independent components and their variances, as in 74–76. Include a direction specified without numerical input. Keep separate the unresolved sharper exponent of (B4). Check the full dependency chain independently of the modular verifications, record changes and inspect the rendered pages.

The geometry and initial construction use ideas of the earlier notes. The entries below record the changes from the modular proofs in 63–77.

## Sections 1–8

The [new construction](tex/rows.tex), [upper comparison](tex/match.tex), [antidiagonal identity](tex/shift.tex), [growth](tex/growth.tex) and [contact bounds](tex/shape.tex) have local author checks [1](audit/01-start.md), [2](audit/02-scales.md) and [3](audit/03-translation.md). I used and adapted the proofs in 60, §§1, 3 and 5–8 and 63, 64, 77. The changes include the bounded-weight score derivative, finite affine initial profile, upper comparison before identification, the all-length antidiagonal lower bound and the first norm argument in Corollary 6.2 in place of record selection. See [corrections](corrections-2026-12-12.txt). The point-to-point construction has no external differentiability assumption. The direction $d=1$ needs no certificate. To apply the result to $t_*$ specifically, use [25, (MS1)](../25-caps/slope.md) with [its whole-proof check](../25-caps/whole-proof-check.md) for $t_*<1/3$.

## Sections 9–12

The [process reduction](tex/criterion.tex) follows 74 and the regularity, density and count arguments adapt 67 and 68 after the all-height comparison. See [check of the criterion](audit/04-process.md) and [the layer checks](audit/05-kernel.md). The upper support lemma in §11 uses a single distribution with a smooth logarithmic derivative instead of the approximations in 26. Proposition 9.1 is the input proved in the remaining sections. The original comparison is in 73.

## Sections 13–14

The [limiting kernels](tex/limit.tex) and [separation proof](tex/separation.tex) have a [local author check](audit/06-separation.md). These adapt 69 using the all-height clipped cost estimate. The separation is a single-scale conclusion with an arbitrarily small probability of failure, uniform at large scales.

## Sections 15–16

[Short interval estimates](tex/rewards.tex), [two routes and forced meeting](tex/routes.tex) and [author check](audit/07-routes.md) adapt 70. Subdivisions may now be chosen as integer fractions with no selection of record scales. The forced meeting is for the ordinary array.

## Section 17

[Small-scale path estimates](tex/arms.tex) and [check](audit/08-arms.md) use every dyadic scale off zero slope in the argument of 66. The same estimate works at ordinary meetings and at successful sources. All losses from summing over the polynomial range of positions and ages are included.

## Sections 18–20

[Reports](tex/reports.tex), [interval tests](tex/intervals.tex), [boundary controls](tex/boundary.tex) and [check](audit/09-observations.md) adapt 71. The fixed dyadic stride and all-height bounds remove the need for truncating radius ratios and give the square root in (20.7). The fresh probabilities precede conditioning on a report.

## Section 21

[Ordinary report density](tex/upper.tex) and [check](audit/10-upper.md) establish the upper bound at most levels. The power exponent here may be small.

## Sections 22–25

[Hidden region](tex/hidden.tex), [prefix](tex/prefix.tex), [bin test](tex/suffix.tex), [overlap](tex/overlap.tex) and [check](audit/11-overlap.md) adapt 72. Section 22.1 spells out the radius enlargement used when applying the ordinary meeting construction. See the [correction record](corrections-2026-12-12.txt) for its justification. Proposition 25.1 uses the full displaced sum over a finer cell, allowing an arbitrary upper cutoff on the ratio. Section 26 then gives a martingale for a retained measure.

## Section 26

[Stopping and martingale](tex/martingale.tex) and [check](audit/12-martingale.md) adapt 73. This supplies Proposition 9.1 and completes the argument in the [paper](uniform.pdf). I have inspected all 75 pages and checked this integration as a whole. See [the modular version](../74-uniform/proof.md) for the original result.
