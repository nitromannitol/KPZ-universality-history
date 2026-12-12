# Review status

Primary author proofs with [my whole-proof check](whole-proof-check.md) on 12 December UTC. Pending independent review.

1. [Theorem 1](gap.md) extends 25 to $l=o(m)$ uniformly in the other block length. It uses a finite extension of the last two rows to test a small gap.
2. [Theorem 2](separation.md) controls translated covariances at all cutoffs $l\le\lambda m$ for fixed $\lambda<1/\rho$. The polylogarithmic bound (WE7) needs a square-root first moment upper bound.
3. [Theorem 3](full.md) handles the full strip using a characteristic increment and the spatial variation estimate (VC3) of the sign helper from [the previous check](../../checks/helper-10b.md). Its bound (WE11) has no first moment assumption. The logarithmic factor is multiplied by the width.
4. [Corollary 4](tests.md) transfers (AD1), the dyadic sufficient condition for positive variance and the finite tests to the down-right corner. These are reductions. The required sign of the horizontal-vertical covariance, (B4) and the functional limit remain open.

The estimates use the strip representation of the [corner report](../../notes/corner/REPORT.md) proved in 25. No use is made of the unreviewed cell calculations or of a sign for the full strip.
