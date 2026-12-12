# Status of the slab covariance identity

2026-12-11. Author proof, independent audit pending. See [proof.md](proof.md). The theorem is for the selected uniform law at $t_*$. No conclusion of (B4) is claimed. The new estimates bound the mean conditional covariance inside an arbitrary finite slab. They identify the part of the estimate that cannot be settled by disjoint slab weights alone. The cited R37 and R38 results are not used as theorems.

Inputs are [01](../01-moments/proof.md), (M1), (M3), (M4), Corollary 2. See [the whole-proof check](../../checks/whole-proofs-01-04.md). The truncated arguments give separate proofs of the required versions of (V10) and (E6) from [02](../02-variance/proof.md) and [03](../03-exits/proof.md). The one-row residual kernel was also found in parallel in the projective calculation in [the helper folder](../../notes/projective/).

Check the leftward restriction in (B10), the use of a different auxiliary direction for (B8), the path weight on the last slab row in (B9), and the distinction between the expected conditional covariance and bounds holding conditionally for every upper profile. The computation of (B11) counts only levels strictly below $T$. No individual-column prediction estimate is assumed.


[Author whole-proof check](../../checks/whole-proof-05.md) complete 2026-12-11. The proof of the exit moment bound was also obtained independently within the helper calculations in [J5](../../notes/projective/REPORT.md).
