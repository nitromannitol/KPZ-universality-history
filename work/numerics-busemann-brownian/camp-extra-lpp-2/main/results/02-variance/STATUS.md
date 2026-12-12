# Status of the all-length lower bound

2026-12-11. Author claim, pending independent audit. See [proof.md](proof.md). Theorem 1 improves the two-scale conclusion of [R19, Theorem 2(1)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md) for uniform weights by comparing whole blocks and testing two translated geodesics with a common set of independent weights. The congruence condition on the comparison column in Step 1 and the time change in Step 3 are the two uses of the tested length. In Corollary 2 the lower bound relaxes the sufficient exponent in [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) from below $1/4$ to below $1/3$. Corollary 2 is conditional and restates the iteration with its proof. R37 has a [partial T1 check](../../inputs/checks/2026-12-07-homogenization-lower-referee.md).

Dependencies include [01-moments](../01-moments/proof.md) for square integrability and the selected direction. For the bound at a given direction satisfying (V1), it suffices instead to work in the case $v(N)<\infty$, which implies $I_0\in L^2$ by positivity. The GRS geodesic result or horizontal ergodicity and the strict mean excess then exclude infinite horizontal runs. The choice of $t$ uses the unrefereed preprint as in 01-moments. No numerical evidence enters the proof.

Check the bound (V4) for the far regime, the uniformity and order of quantifiers in (V5) to (V8), the possibility of equal maxima that differ only at the final edge, translation of the level in (V11), and the total error from atypical levels. The new bound addresses the nondegeneracy step. The open estimates from BRIEF.md remain targets.


2026-12-11. See the [whole-proof author check](../../checks/whole-proofs-01-04.md) for the scope used in subsequent work. Independent audit remains pending.
