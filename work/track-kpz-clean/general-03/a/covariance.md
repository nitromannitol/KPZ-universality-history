# A covariance test at equal adjacent intervals

In the lattice case of [Theorem Q](curvature.md) set $\eta_i=X(i)-X(i-1)$. For each integer $m\geq2$ write $A=(\eta_{-m+1},\dots,\eta_0)$ and $B=(\eta_1,\dots,\eta_m)$. Let $\Sigma$ denote the sum of the coordinates.

**Corollary, proved conditional on Theorem 1.1 of [the scale draft](../../manuscript/scale/scale.tex).** In place of the independent row split (QR1) suppose for every $m$ and all bounded functions $f,g$ that are one-Lipschitz in the sum of absolute coordinate differences,
$$
 |\operatorname{Cov}(f(A),g(B))|\leq C m(\log m)^{-1-\delta},\qquad\delta>0.
 \tag{CV1}
$$
Then the conclusions of Theorem Q hold. One can replace the Brownian limit by $\limsup_m D_m>0$ with $D_m=\mathbb E X(m)^2/m$. If all covariances between bounded increasing functions on the two blocks have one sign for each $m$, then (CV1) requires only
$$
 |\operatorname{Cov}(\Sigma A,\Sigma B)|\leq C m(\log m)^{-1-\delta}.
 \tag{CV2}
$$
The sign hypothesis concerns two increasing functions. The last check in the rows manuscript uses only an increasing function and a single increment.

**Proved step 1. Tests of the assumptions.** For the sign assertion, $\Sigma\pm f$ and $\Sigma\pm g$ are increasing on their respective blocks. Apply the sign to these four pairs using truncation. Add the two inequalities of matching signs, then the two of opposite signs, to get $|\operatorname{Cov}(f,g)|\leq|\operatorname{Cov}(\Sigma A,\Sigma B)|$. Conversely (CV1) includes the sums by truncation. A sufficient test on individual covariances, under the same sign hypothesis, is
$$
 \frac1m\sum_{j=1}^{2m} \min(j,2m-j)|\operatorname{Cov}(\eta_0,\eta_j)|
 \leq C(\log m)^{-1-\delta}
$$
by counting pairs. This holds for every bound $C(1+j)^{-1-\epsilon}$ with fixed $\epsilon>0$.

Under (CV1) all spatial limits have independent increments. Indeed bounded Lipschitz tests on finite lists of normalized internal increments to the left and right of a cut have Lipschitz constants $O(1/\sqrt m)$ in the two respective blocks, taking their common length a fixed large multiple of the spatial scale. Thus the covariance vanishes, and translation gives the assertion at every fixed cut. As in Theorem Q the limits are Brownian by the spatial moments. Condition (CV2) gives $|D_{2m}-D_m|\leq C(\log m)^{-1-\delta}$, sufficient for uniqueness of the rate by dyadic summation and rescaling.

**Proved step 2. Local Lipschitz tests for changes.** Use the notation of Theorem Q, distinguishing the two blocks $A,B$ from its function $A(T,L)$. Fix the cuts used there, either $\pm L/2$ or $\pm L$ rounded to sites. For each terminal change $U(x)$ or the corresponding change over $2T$ required in that proof, $x$ is at least $L/3$ from both cuts. We construct an approximation depending only on the increments inside its block in $[-4L,4L]$ and the retained noise for that block, with the noise restrictions independent across blocks and independent of the row. It is bounded by $B_*=RS$ and one-Lipschitz in the sum of absolute differences of these increments. For all $k\geq1$ the first norm error is at most
$$
 C_k S(R^{-k}+S^{-\eta})
 \tag{CV3}
$$
for some fixed $\eta>0$. Here and below $1\ll R\leq S^{1/4}$.

Use the radius $L/5$ cylinder of Theorem Q, extra rows and mean margins as there. Require each centered trajectory in the cylinder to stay within $L/(100S)$ of its own tilted mean from its pin, including the collars. Require the maximum error at that terminal to be at most $S^{1-\eta}$ for every integer base shift between zero and $S^2+1$. Take $\eta=(1-3\alpha)/4$ as in Theorem Q. These events fail with probability $O_k(R^{-k})$ for every $k$, by the box estimate and a union bound over the shifts with arbitrarily high moments. Include the bound $|U(x)|\leq B_*$, or the analogous bound for the other duration, by the change moments. In two such good experiments sharing the retained noise, the auxiliary collars in either one dominate the central trajectory of the other. The discrepancy of the central bases after pinning at $x$ is at most the sum of absolute differences of their increments on the block, and at most $2L/(100S)<S^2$ by the good event. Comparing in both directions gives, with $H,H'$ denoting the two changes and $z,z'$ their block increment vectors,
$$
 |H-H'|\leq\|z-z'\|_1+C S^{1-\eta}.
$$
Integer rounding is included in the last term.

For fixed retained noise take the conditional subprobability law of $(z',H')$ restricted to the good event. Use as the test at $z$ the essential infimum of $H'+\|z-z'\|_1$ under that subprobability, clipped to $[-B_*,B_*]$, with zero used for an empty measure. It is measurable, since the event that this infimum is below a rational threshold is positivity of the corresponding conditional integral. It is one-Lipschitz. In almost every good sample the test is at most $H$ because the sample belongs to the support of its conditional subprobability. It is at least $H-CS^{1-\eta}$ by the pair comparison. The latter only needs the comparison almost surely under two conditionally independent samples. On the complement use the change moments and the clipping bound. This proves (CV3).

**Proved step 3. Canceling products.** In (QR3) and the comparison of the two radii of Theorem Q, partition the original row increments at the two cuts. Clip each internal sum to $[-B_*,B_*]$, costing $O_k(S R^{-k})$ in every fixed norm by moments at scale $S\sqrt R$. Use the approximations of step 2 for the changes and differences of two such approximations for $V$. Replacement in a product of three factors costs at most
$$
 C_k S^3(R^{-k}+R^2 S^{-\eta})
$$
by replacing the internal sums first and using clipping for the changes before applying (CV3). Indeed a change larger than $B_*$ also has arbitrarily small inverse-power tails in $R$.

Condition on the retained noises, which are independent of the row. Each monomial in the expansion is a product of three bounded factors, each belonging to just one of the blocks and one-Lipschitz in that block. Split at the first cut and then the second. For each split use (CV1) at length $\lceil 20L\rceil$, ignoring unused coordinates. A product of $r$ factors has Lipschitz constant at most $r B_*^{r-1}$. The error of the two splits is at most
$$
 C B_* L (\log L)^{-1-\delta}
 \leq C' S^3 R^2(\log S)^{-1-\delta}.
$$
When one side is constant in the row the covariance is zero. Average over the noises. The resulting product-block expectation uses three independent rows and independent retained noises. Undo the approximations on those independent experiments by the same cost. The exact cancellations in Step 3 of Theorem Q now apply. This proves its comparison (QR2) with right side
$$
 C_k S^3\left(R^{-k}+R^2 S^{-\eta}+R^2(\log S)^{-1-\delta}\right).
$$
The same $R_T=(\log S)^{\min(1,\delta/8)}$ gives the claimed curvature by Step 4 there.
