# Round 6 A
Start 2026-12-17 21:30:03 UTC. Earliest finish 22:07:00 UTC. Independent work finished 2026-12-17 22:07:03 UTC. Ready for comparison on request.

Independent proposal in proposal.md, lines 1–680 for the replacement of §§2–8 and lines 681–810 for the signed calculation, upper endpoint, priced maxima and dependencies. The claims marked proved are local proofs, pending independent review. No DOV, DV or DZ input was used. The initial clock check was at 21:30:03 UTC, so the ten minute minimum expired at 21:40:03 UTC. The later deadline set by the coordinator is 22:07:00 UTC.

**Proved in the proposal.** A stationary field comes from averaging the launch over depth, with the other axis controlled by truncation of the launch to order the vertical displacement and a dyadic bound on horizontal differences. The selected free optimizer gives the tube covariance by Jensen on its raw score. This precedes the stationary upper bound, differentiability and the insertion. Insertion only needs neighboring bracketing slopes at this stage. The width power from below follows from independent losses on the segments of one good geodesic. The lower tail and the high event both follow from the same disjoint witness bound. This bound also handles the disjoint paths in the counting argument. One pair of stationary comparison paths suffices for the spatial and age estimates. The age bound also holds with the factor $\log^{1+3/\kappa}(2+n)/\sqrt{W_n}$.

**Proved improvement to the low event.** Leaving the opposite end free gives a cost exponential in the length of one prescribed interval in width units, by applying the middle-window argument over boundedly many destinations and the diameter estimate over the rest. It gives (LC9) with exponent $8$ in place of $13$ before the two powers. There is a further consequence once the powers are available. If $W_T/W_h\le C(T/h)^\beta$ with $0<\beta\le1$, take $N=K R^{4/(2-\beta)}$, $m=\lfloor T/N\rfloor$, $B=\lfloor T/(Rm)\rfloor$ for $T\ge C N$. Then $BA_m/A_T\ge c N^{1-\beta/2}/R$ and $B(1+RW_T/W_m)\le C N^{1+\beta}$. Choosing $K$ large gives the same bound with power $4(1+\beta)/(2-\beta)$ and height threshold $C R^{4/(2-\beta)}$. This uses only the argument in (LC9) after the indicated width bound has been proved.

**Scope.** The geometric and stationary arguments use neither continuity nor log-concavity. The tie rule is rightmost, and the velocity set excludes saturation. The signed alternative uses the residual tail hypotheses in Appendix A. Appendix C is the only use of a continuous log-concave distribution function. The conclusions stop before the general measure comparison and strict excess. The argument that the limiting variance rate exceeds $d^2$ still needs that comparison.

**Numerical checks only.** On 5,000 signed integer two-source trials with ties, 3,107 left and 1,893 right, the revelation map had distinct images and the two trial inequalities held. On 64 finite two-site tests the direct edge integrals agreed with the signed area formula or obeyed the shifted inequality, with 22 nonzero masses and 14 positive triangle cases. For 324 parameter choices and signed finite laws, comparing the average oriented area with the integral in (HR3) gave discrepancies below $10^{-8}$. These tests do not enter the proofs.

**Integration in the next draft.** The 38 display tags here are distinct, every alphanumeric equation call in this note resolves, and no display tag conflicts with the existing later part of the round 5 copy. The five tags omitted from the older §§2–8 are H3 through H6 and TR6. None is called from the rest of that copy. The main text is about 11,900 words, compared with 13,100 before. The three appendices and scope notes add roughly 3,200 words.

For the numbered references used later in that copy the correspondences with the released LPP sections are as follows.

| Released formulas | Location here |
| --- | --- |
| (4.1), (4.3) | (LC1), (LC3) |
| (4.5) | (TR4) with $a=0$ |
| (4.7)–(4.9) | Stationary identity after (TR7), lines 555–565 |
| (7.1) | (LC11) |
| (7.2) | (ST4) including the accompanying uniform score bound |
| (7.3) | (LC5) in the contact frame by (LC6) |
| (7.8) | (LC9) with radius doubled to cover the starting interval |
| (7.10) | (P3) |
| (7.12) | Additive rectangles, line 655 |
| (7.14) | (P2) |

The barrier estimates (8.6) and (8.7) belong to the material starting after this replacement.

For (7.3) cover the strip of radius one by at most three windows in (LC5) and enlarge the constant for $0\le z\le1$. For the confinement statement following (7.2), (LC11) bounds the diameter of every path of score at least $-D A$ starting in $|x|\le R$ by $C(D+X\log(2+R))$ in moving units. For geodesics use the random simultaneous lower bound accompanying (ST4) in place of $D$. Both applications have the required stretched exponential tails. These consequences hold at every height.

## Comparison

Comparison started 2026-12-17 22:07:43 UTC. Earliest finish at 22:24:43 UTC under the seventeen minute instruction.

Comparison in comparison.md. Checked the 1,848-line assembled copy, B and C, the selection and review notes, the prescribed-arrivals supplement and the weak-tails alternative at the interfaces. The local checks and proposed changes are in §§1–7 and §9. The direct comparison for arbitrary bounded perturbations is in §8, including the shorter Gaussian argument found by the coordinator and the independent proof with the original auxiliary variable. The dependencies on B and C are explicit in §10. The short list of changes is in §11. Pandoc parsed 691 math expressions with no unmatched dollar signs. All ten local file targets exist. No independent certification of the full paper is claimed.

Comparison finished 2026-12-17 22:24:46 UTC. Ready for the coordinator's next instruction.
