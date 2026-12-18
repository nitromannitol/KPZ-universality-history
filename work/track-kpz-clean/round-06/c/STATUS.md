# Independent audit of the identification argument

The UTC clock gave 2026-12-17 21:30:17 for the start. The end of ten full minutes is 21:40:17. The coordinator requested work through at least 22:07:00 and an active period of about 37 to 55 minutes. The target submission time is 22:08 UTC or later.

This work is confined to the part from the stationary comparison through identification, the GUE convention and the corresponding tail reduction. No claim of referee status.

## Files and checks

The main replacement is [proposal.md](proposal.md). It takes the lattice hypotheses of §§1–3 as inputs. The intrinsic argument from §4 is independent of those hypotheses. The shorter alternative [external.md](external.md) uses statements of DOV and DZ, while [weak-tails.md](weak-tails.md) gives the conditional extensions at the vanishing fifth tails.

The audit checked the earlier manuscript §§16–25 and the input statements and proofs for (LC1), (LC3), (LC5), (LC11), (TR5), (TR7), (R3) and the strict excess calculation where they affect this part. The exact model and the two edge normalizations were compared with sections 1.1–1.3 of the released LPP text. The alternative was checked against the locally available versions arXiv 1812.00309v7, 2412.13032v3 and the statement of 2104.08210v4, Theorem 1.7. The main replacement invokes no result from those papers. This is an independent proposal and has no referee status.

## Findings

* **Proved conditionally on the lattice estimates.** The endpoint step is consistent, including the displacement of all earlier arguments before translation and the positive scalar remainder from the mean. Optimizing the two smoothing parameters gives the rate $3\rho/25$. Two tilts at one height work with a polylogarithmic truncation. Jensen before smoothing gives positivity by a compact secant. At the final scale comparison a fixed tilt bounds $T/A^3$ above, so a uniform upper bound on the second derivative is unnecessary.
* **Proved under the kernel assumptions.** The intrinsic comparisons survive the audit. The spatial separation estimate must control full records of the input increments along the two sides. The proof uses the original and refreshed diagonal paths and observes the input only internally. Replacing proposed runs from right to left avoids conditioning on a selected endpoint. The stationary boundary calculation uses independence from the earlier increments, which is stronger than equality of marginal Brownian laws. We supply it by the reversed walk. A single first-moment tilt gives the bound on the characteristic origin. The two stopping times in Lemma 4 handle lattice and Brownian crossings, including half-row centering.
* **Proved under weaker assumptions.** The limiting kernel only needs a linear upper penalty and a diagonal lower tail, sufficient to identify the landscape up to time scale. Composition yields the quadratic penalty and the Brownian drift current is exactly quadratic by a short-time Taylor argument. The full pair test with common exponential constants can be replaced by one subquadratic quantile, or by four fixed displacements if the pointwise expansion is known. The latter reduction changes the two anchor locations and needs no regularity of probabilities as functions of displacement.
* **Open in this argument.** Neither that quantile nor the stationary Brownian approximation is derived for every law satisfying the vanishing fifth tail. The sharp endpoint count remains a necessary condition. The conditional criteria do not establish a new unqualified class of weight laws. No assumption about the earlier measure comparison was removed.

## Assembly

For the simplest version keep the intrinsic identification with (C8), (C27) and completion of the square. Omit the derivation of (C13) from linear tails and the short-time Taylor identification if the weaker quantile route is excluded. Keep the two additions for the general version. The ordinary proof needs the rate for suprema with arbitrary offsets on the full row at nearby slopes. Only a single pinned input law is used in the limiting evolution. There is no need to invoke DV or exponential LPP for either option.

Markdown was parsed using Pandoc. Formula delimiters and tags were checked mechanically and exponents and small fixed probability constants were checked by rational arithmetic. These checks concern transcription and arithmetic only.


## Further verification

The finite tests in [weak-tails.md §8](weak-tails.md#8-four-fixed-displacements-suffice-when-the-curvature-is-given) use shifts $\pm a$ and $\pm100a/3^{2/3}$ for one fixed $a\ge1$. The negative and positive shifts have matching laws on the diagonal when ties are rounded by reflection. In that case only two prescribed positive displacements are needed. This criterion assumes (W1), convergence of one Brownian input and output, and a time calibration such as (W7). The time factor remains free without calibration.

The alternatives and changes are recorded in [corrections-2026-12-17.txt](corrections-2026-12-17.txt). I checked the local links and GitHub-style heading identifiers, including the subsection links in the mathematical notes. No current round proposals or synthesis material were consulted. No files outside this folder were changed.

## Independent submission

The UTC clock gave 2026-12-17 22:07:18 UTC at the end of the independent audit. Elapsed active time was 37 minutes 1 seconds. The next phase is comparison on the coordinator's request.
## Comparison

The comparison began at 2026-12-17 22:07:59 UTC. The requested active review runs through at least 22:24 UTC.
The comparison completed at 2026-12-17 22:24:04 UTC. I compared the independent proposals and read the bounded assembly through §18 and the signed appendix through the affine input. The review in [comparison.md](comparison.md) includes the independent-site Gaussian replacement and two new conditional reductions for the vanishing fifth tails. I checked the linked files, formula tags and balanced delimiters and parsed the note as HTML with MathJax. A plain-text conversion cannot represent several of the TeX expressions. The scope and unproved inputs are identified in the note. No referee status is claimed.
