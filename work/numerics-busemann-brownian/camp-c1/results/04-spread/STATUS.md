# Status of the subsequence estimate

2026-12-11. Author claim, pending independent audit. Theorem 1 in [proof.md](proof.md) gives the subsequence bound (P2) for exponents strictly below $2/3$. Corollary 2 is conditional. Both results are for uniform weights under (P1), which holds at the direction of [01-moments, Corollary 2](../01-moments/proof.md). Use of the preprint arXiv:2611.33433v1, Theorem 2.1, is as stated there. R37 has partial T1 review and R38 has no review. This proof relies on neither report as a theorem.

The route grew out of [03-exits](../03-exits/proof.md). Dependencies within that note are (E4) to (E8), the growth and tail bounds in Step 1, the selection argument of Step 4 and the dyadic maximal argument for (E13). The application of (E13) here uses its proof under the new parameter range, as explained at (P11). Further inputs are [02-variance, (V9), (V10) and Corollary 2](../02-variance/proof.md) and 01-moments. In the supplied records the ordinary shape bias uses [R19, Lemma 4.1(1), (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md) and [its check, item 3](../../inputs/checks/2026-12-06-power-variance-fix-check.md).

Audit points include the two lower-tail quantile events after (P10), the application of the slab displacement estimate conditional on a fixed top profile, and the opposite signs of the centered profile at the two ends of the complementary path in Step 5. The high point and its interval of contributing starts in Step 7 are chosen using the top profile. The sum of squares uses a deterministic superset of that interval. The $L^{4/3}$ estimate (P12) uses the maximum of negative centered sums on both sides. It is never applied to a maximum of positive centered sums. The unconditional, single-index variance bound suffices for the term of the opposite sign in Step 5 because the index there is chosen in the slab alone.

Reproduce the figure from [crossing.svg](crossing.svg) directly. For an old command-line Inkscape use the workspace root, create the directory checks/render, then run

~~~sh
HOME="$PWD/checks/render" inkscape -z -f "$PWD/results/04-spread/crossing.svg" -e "$PWD/checks/render/cross.png"
~~~


2026-12-11. See the [whole-proof author check](../../checks/whole-proofs-01-04.md) for the scope used in subsequent work. Independent audit remains pending.
