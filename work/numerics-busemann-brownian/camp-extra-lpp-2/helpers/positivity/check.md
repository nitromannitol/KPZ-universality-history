# Author check log

2026-12-11 23:01 UTC. I checked the complete draft of CP1–CP17 and the critical predictor corollary using 01 as stated. I found no substantive gap. Changes now in progress include the following.

* (CP3) requires $a>3/7$ and high unit moments. The statement “nonpositive shape deficit” should say the shape lies below the supporting plane.
* (CP5) uses $2(1/q-1/p)=47/102>7/16$ and $1/q-1/2=49/102>7/16$. The weak $q$-bound gives strong moments at $101/100$. Comparison with $U-H$ bounds both signs of the stationary reward.
* (CP8) uses (CP2) only with fixed top profile, so choosing from countably many levels incurs no random direction assumption. (CP9) integrates to $L^{4/9}$ at $p=4/3$. At a noninteger $L$, rounding down increases the ratio in the proof, hence controlling integers suffices. The early draft mistakenly wrote “decreases”.
* (CP11) uses only row-future tests, so no derivative of them is taken. The second path contribution costs $O(T/b)$ from level geometry, and high/low multipliers are removed by uniform path counting. The absolute continuity of the limit is with respect to the quadrant only.
* (CP13) needs only a tight difference of entrances under resampling. Monotonicity of path entrances and the common law of the deterministic endpoint displacements give the tightness. The stationarity argument passes equality of the laws in the limit and takes moments only under the original measure, avoiding a moment claim under the new law.
* For (CP17), restrict to paths with a finite prefix followed by recovering steps, which is all that is used. This guarantees entrances at every required row. The gain in (CP15) uses exactly one visited weight at each tested level, while the expected number of deviations for all possible near-optimizers is bounded before the tilt. The sign of $S_n$ increases when the left start is favored.
* In Step 7, near-maximal alternatives on the two sides are increasing slab events. Their intersection and the event controlling $|U|$ and $J$ cost constants, independent of the chosen top profile.
* The corollary uses [Peligrad and Utev, Theorem 1.1, equations (1) and (2)](https://arxiv.org/pdf/math/0406606v2). Ergodicity makes the limiting conditional variance deterministic. The dyadic telescope has ratio $2^{-1/6}$.

Current next step is to incorporate these wording fixes and give stand-alone proofs of the reductions imported from 02–04, leaving only 01 and the invariance principle as named major dependencies.

2026-12-11 23:03 UTC. Fixed the two wording issues and included proofs of every imported reduction beyond the author statement 01 and (M3), with 02–04 and (AD4) acknowledged. Rechecked the added reductions, including the fair-bit disjoint occurrence induction, sign of the entrance test, use of integer medians, and $CP8$ absorption. The endpoint statement is an author claim.
