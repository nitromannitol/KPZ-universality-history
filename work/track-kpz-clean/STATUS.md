# Working record

This track contains AI-generated mathematical drafts. None is marked REFEREED. Each occurrence of proved under hypotheses means a derivation in this draft. The applications to the named random models remain conditional on all the indicated inputs and on the correctness of the arguments. The release and history texts are working sources. No claim of human verification or of a new Lean verification is made.

- The source for the LPP theorem is [KPZ-universality at da25e8f](https://github.com/nitromannitol/KPZ-universality/tree/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp).
- The sources for alternative proofs are [KPZ-universality-history at fbcb42f](https://github.com/nitromannitol/KPZ-universality-history/tree/fbcb42f661cd549cc745d9839349a4045c7695a6), in particular [the short unified text](../../unified/kpz-unified-short.tex) and [the comparison papers](../../agents/astra-universality/results).
- The theorem statement and external hypotheses of the original Lean project are in [Paper.lean](../../Lean/LPP/Paper.lean).

Each round has three independent GPT-6.3 Astra drafts at xhigh reasoning effort, followed by an exchange of drafts. The coordinator checks the dependencies, contributes an additional argument and assembles the next version. Only selected arguments are included in the branch. Independent work times are UTC on 17 December 2026 unless a different date is given.
## Round 1

| Assignment | Independent start | Independent close | Elapsed |
| --- | --- | --- | --- |
| A, separation and stationary comparison | 19:48:38 | 20:01:21 | 12m43s |
| B, curvature and tightness | 19:48:45 | 19:59:35 | 10m50s |
| C, identification | 19:48:53 | 19:59:33 | 10m40s |

The coordinator supplied the argument from independent low events, the two tangents and the comparison of sublevels. The three authors exchanged drafts and checked how to join the arguments. Their comparisons gave the direct construction of nearby velocities and a common choice of the two trials in the curvature argument. The assembled version uses only the fixed-accuracy estimate for exact geodesics. It retains the formula for the two refined densities in §10.7, the exponential one-pair bound and the separate proof of (5.1).

The optional redraw estimates at finer scales and the alternative proof using only time layers are outside this version. The mathematical status is conditional on the estimates identified in the assembled argument. The source proofs of those estimates have not been independently verified here.
