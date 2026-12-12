# Status of the moment bound

2026-12-11. Author claim, pending independent audit. The proof is in [proof.md](proof.md). The object is the ordinary i.i.d. planar vertex model. This addresses the missing second moment in the snapshot and the admissibility of the selected direction. It leaves the R37 covariance bound and the Brownian limit open.

The supplied references are [R19](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md), especially Lemma 4.1(1), [the check of the quadrant estimate](../../inputs/checks/2026-12-06-power-variance-fix-check.md) item 3, and [the check of the R29 obstruction](../../inputs/checks/2026-12-06-busemann-upper-delta-check.md) item 2. R29's report itself is absent from the snapshot. Neither R37 nor R38 is used as an established theorem. R37 §10 and [the T1 partial check](../../inputs/checks/2026-12-07-homogenization-lower-referee.md) identify the gaps. R38 Lemma 1.1 supplies the idea for the independence test, which is verified directly in the proof.

Audit points include the sign in the monotonic comparison, the transition across the cutoff in Step 3, the independence used for the block coupling, and the use of the preprint solely to identify the chosen direction and the full family of limits. The auxiliary direction can be in a flat segment. The proof of finite moments does not need the strong approximation if one uses the polynomial horizon argument.

2026-12-11. See the [whole-proof author check](../../checks/whole-proofs-01-04.md) for the scope used in subsequent work. Independent audit remains pending.
