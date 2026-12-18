# Independent round 3 B

Start UTC 2026-12-18 01:49:18.
## Independent period

I read the root instructions and records, the general-03 brief, synthesis/general-02.md, synthesis/scope.md, the full manuscript/scale/scale.tex and relevant earlier notes, especially general-02/b/proposal.md. I worked only in this directory, with no exchange of current drafts. The [proposal](proposal.md) gives the hypotheses, proof and counterexamples. The [short version](insert.md) is intended for adaptation at the end of the manuscript.

**Status.** This is an unrefereed proposed proof conditional on the continuous theorem and the stationary estimates in the scale manuscript. The two particle applications use its hypotheses and calculations in Sections 12 and 13. The new lower estimate for the infinite source is in Section 3, Steps 3 to 5 of the proposal. It removes the old assumption (CP15) on the data. The conditional label construction for the maximum uses only the two relevant outer paths at a time. The further comparison of one excess label with a single discrepancy is a separate rate calculation and does not condition on the event of particle order.

**Checks of dependencies.** The use of (1.6) in the extension is at a prescribed start and on a fixed list, under the stated uniformity over regular raw slopes. All polynomial unions are at tolerance at least a multiple of $S_H$ at $H\geq n^{1/8}$ or the corresponding smaller fixed power for the lower-tail variant. The stationary estimates can be used at all large scales after (1.7) by the doubling argument in Section 2. The proof does not assert the per-test version for a mere $o(H^{1/3})$ with no power to spare. Simultaneous pathwise bounds suffice.

I checked the limiting map comparisons and the occupation and conditional probability arguments in the scale draft. In particular the recovery by ordered approximations in Section 10 uses the marginal fixed point law at each bounded approximant, and the extension from rational times is allowed by DZ, Remark 1.4. The reference uses DOV, Theorems 1.5, 1.7 and 1.8, Lemma 10.2 and Corollary 10.7 as cited. I checked the statements in verification/papers. The reference bounds are needed directly here only for simultaneous parabolic control through Corollary 10.7. I did not perform a fresh independent referee review of the identification theorem.

**Scope.** The extra argument works for a deterministic small cone with no new moment assumption. A singular source whose start is outside the regular test class needs a separate short-time comparison. The last example in the proposal repurposes the right-attempt update to show exactly why. The positive-temperature criterion alone does not verify the stationary hypotheses for stochastic PDEs.

The short proof is 2498 words. I checked the display references, inline and display math delimiters and relative links after editing. The two versions keep the proof of the infinite-source comparison separate from the simpler comparison for finite cones.
Independent period finished 2026-12-18 02:14:21 UTC. Ready for the separate exchange when requested.
Comparison start UTC 2026-12-18 02:14:53.

## Comparison period

**Status, conditional and unrefereed.** I read the rows manuscript, A's and C's current proofs including their supplementary notes and the coordinator's drift note. The [comparison](comparison.md) contains a shorter crossing proof, a check of the three-row conditioning, and a local comparison for the point-source proof. Section 7 gives one implementation for the particles, Brownian drifts, and white noise. The comparison error is relative to the current scale $S_H$, so the original power bound remains sufficient. The zero range proof permits a sum of independent-entry rows with arbitrary dependence between rows by Hölder.

**New results, conditional on the indicated continuous theorem and stationary estimates.** For the Brownian diffusions, the reciprocal integral (BC1) is necessary and sufficient for isolated point sources. Divergence also gives a counterexample with finite input heights and the prescribed hypograph and upper control. Sections 3 and 4 give the gap comparison and verification under (BC4), including both drift notes and several other examples. For white noise I checked the kernel and drift estimates and gave a direct deduction from (SH4) using the local comparison, including the log-mass version with a linear exterior bound. The sharper separate weighted results of C are useful beyond this conclusion.

The check of the other arguments is a comparison of unrefereed proofs. I did not verify every dependency as a separate referee.


Comparison finished 2026-12-18 02:31:05 UTC. The file to use is [comparison.md](comparison.md), especially Sections 1, 3, 4 and 7.

