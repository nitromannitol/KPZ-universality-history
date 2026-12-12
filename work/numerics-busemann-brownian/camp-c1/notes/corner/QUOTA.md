# Quota transition at 03:32 UTC, 12 December

(B4) and the Brownian statement remain open. The primary author estimate [Theorem 11, (CS46)](cells.md) bounds the integrated negative threshold covariance loss at one common cut $s\in[T,2T)$ for all lengths at most $K<T$. Its right side is
$$
 C K^{2-\eta}\Lambda_a(K)^3 p_T\Lambda_a(\lceil 1/p_T\rceil)\log^B(2T)/T .
$$
This has no first moment hypothesis. [Theorem 12, (CS57)](cell-width.md) under (WC1) at the selected slope replaces that cost by $C_\epsilon T^\epsilon K^{1+\alpha} w_T^{\alpha-1} M_a(K)/T$. The first open step is the covariance sign of the predictors before the cut, to within $C K^\gamma$ for fixed $\gamma<1/4$. See [REPORT.md](REPORT.md), [fixed-check.md](fixed-check.md), [cells-check.md](cells-check.md), [fixed-author.sha256](fixed-author.sha256), [cells-author.sha256](cells-author.sha256). These are author checks pending lead review.

The last saved draft [separated-ranks.md](separated-ranks.md) is **unchecked**. It extends (CS40) to two disjoint intervals of horizontal means near the chosen mean. The intersection of two ordered regions contains every ray between the two inner means, and its occupancy can be tested with just one of the two pairs of heights. The local mixed difference estimate (CS64) is insufficient to determine the diagonal covariance. The next item would be to check this draft and replace the marked duration in it under (WC1) by the fresh-slab removal of (CS59) for any two intervals straddling the selected mean. The ray of the selected mean then stays in the intersection. Bounds at label gaps comparable to $\Lambda(K)/K$ still require comparison to the product of the two means with a small signed error. No independent verdict or complete proof.

