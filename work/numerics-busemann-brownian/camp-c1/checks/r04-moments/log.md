# Working log

### 2026-12-11 22:30 UTC

The primary goal and open estimates are those in the [C1 brief](../../BRIEF.md) and [checkpoint](../../checkpoint.md). I read the listed project rules, registry, controls, progress summary, and the Dec 7 primary addendum. I will keep author arguments in this directory, with no independent verdict. The only numerical calculations will have predictions here first.

### 2026-12-11 22:31 UTC

I rechecked [01](../../results/01-moments/proof.md), [05](../../results/05-slab/proof.md), [07](../../results/07-variation/proof.md) and [the earlier check](../../checks/whole-proofs-01-04.md). I found no gap in (M1) to (M4) or the identification of the fixed recovering paths used in (O9). The underlying R31 report is absent. I checked the transfer of the estimate documented in I2, claims 1 and 4, and the delta check, claim 4. The canonical identification has a direct proof using the one-sided inequality along a single recovering path and the limit in GRS.

### 2026-12-11 22:33 UTC

A direct stronger run estimate by iterating a low vertical Busemann sum over rectangles has an obstruction. If a length-$n$ vertical cost is low, of order $(m+\eta)n$, comparison at the next recovering vertex $(r,n+s)$ gives $g(r,n+s)-g(r,s)\lesssim (m+\eta)n$ up to ordinary passage errors. In the near-axis square-root model the critical slope is $r/s\approx (\eta/\sigma)^2$ for large $s/n$. Stripping off just the horizontal mean $mr$ then leaves a possible vertical excess $2\sigma\sqrt{rs}$ of order $2\eta s$. The threshold does not iterate with constant $\eta$. This is a failure of that particular deterministic comparison. The actual run tail may still be exponential.

### 2026-12-11 22:35 UTC

New approach. Use three coupled antidiagonal slopes and the pair current of their two nonnegative discrepancies. I derived the one-step identity for the expected product of the lower species retained at site zero and upper species moving left from site one. It is the product of the two densities and the gap of the secant speeds by stationarity and mixing. Wrongly ordered pairs of species must collide quickly by the R31 bound for the middle slope. Correctly ordered pairs at the terminal time must have come from a collision, unless the corresponding two primal paths fail to coalesce. This may give a quantitative lower bound on a secant-speed gap from an upper variance hypothesis. I am checking the counting and implications.

### 2026-12-11 22:39 UTC

The lead directed me to [AD7 to AD8](../diffusivity/REPORT.md), which already prove the pair-current identity and the unsorted pair charge. For terminal sorted pairs, in the notation there, a portion of $U_i$ has ancestor $x\geq P(i)$ and one of $V_j$ ancestor $y<P(j+1)$. For $i\leq j$ they must have met unless $P(i)<P(j+1)$. This yields an upper bound on the product of the two whole discrepancies on one interval, including both possible orders. However a lower bound still needs some control on the two exterior slopes, and the limiting exponent is weaker than a direct improvement of AD3. I set this aside.

AD3 in [the diffusivity report](../diffusivity/REPORT.md) has a direction-of-curvature hypothesis that can be dropped. All it needs for far linear cost is the strict inequality of the supporting line at the axes, uniform on compact intervals by the continuity of $f'$. The same conclusion extends to $v(n)\leq C_0n^\beta$ for $1\leq\beta<\sqrt2$, with slope power $(2-\beta^2)/(2\beta)$. The dyadic search for ordinary quantiles stops at $p\asymp Y/T$ and the omitted integral costs $O(\sqrt{Y\log T})$ by (M3). In particular absence of superlinear variance on all exposed directions forces a uniform Hölder estimate for $f'$ under restriction to some open interval of tilt labels. I am writing the proofs and following up at the selected $t_*$.

### 2026-12-11 22:41 UTC

Wrote [Theorem 2 and Corollary 3](contact.md) with the uniform compact-interval modulus and nested slope interval construction. The exponents use $Y_m\gtrsim T^{1/(1+\beta)}$ and $Y_m\lesssim 1+b^{-2}T^{\beta-1}\log^{6\beta-1}(2T)+hT$. The gain disappears at $\beta=\sqrt2$. These are conditional statements and do not settle either branch. There has been no numerical work here.

### 2026-12-11 22:48 UTC

[Theorem 4, (MC6) to (MC10)](meeting.md) gives the horizontal identity for the residual mixed adjacent covariance. The new point is to follow real ranks of each of the two discrepancies, preserving their order within each species. All ranks have deterministic speeds by ergodicity. The two ranks exchange their order between rows precisely at a rectangle of area $A_{z+e_1}V_{z+e_2}$ and cannot cross back. This replaces counting every meeting up to a forced time by an exact identity with the positive gap occupation under an area-biased law. The residual is an excess relative to a triangle evaluated along a straight line of slope $\lambda$. The first unsupported step is an upper bound on that excess. In the proof of (MC10) I corrected the separating line to use the differing initial antidiagonal levels of horizontal starts. I read the abstract and relevant sections of [Janjigian, Rassoul-Agha and Seppäläinen on Busemann measures](https://arxiv.org/abs/1908.09040) for background on ordered changes of label. No conclusion here relies on that paper.

### 2026-12-11 22:52 UTC

[Theorem 5](palm.md) proves the exact reduction to stationary increments of a tagged rank, as communicated to the lead. It uses the positive and negative row indices in the first-meeting formula. The covariance on a common interval gives the actual variance up to three mixed blocks whose estimate the lead is investigating. A first difficulty is that the term $D_L$ may itself be of the order of the variances of all three inputs. Cancellation with the positive correction $F E_N$ may be needed.

### 2026-12-11 22:59 UTC

[Theorem 6](tails.md) proves the area formulas and the telescope (MC19). A correction in deriving the identity by shifting $e_1$ was to change the old $V_0$ to $V_{-e_1}$ in the translated field. The mixed estimate of the lead's [09](../../results/09-labels/proof.md) applies to (MC13) and (MC18). The nonnegative term in (MC13) should be the variance of a difference of two rescaled heights up to an arbitrarily small relative error compared with the sum of their variances. Proving this will show where estimating the two terms via deterministic speeds loses the sign. A direct comparison with two trajectories of equal deterministic speeds does not control the excess, as the individual trajectories can carry the same-label dependence.

### 2026-12-11 23:07 UTC

[Theorem 7](scale.md) establishes the mean-speed calculation and its loss. I am working on a strict subsequence lower bound with exponent $2/3$ for every fixed noncharacteristic displacement of the middle or outer label. This would help identify how large the separate terms must be. A level $h(i,j)=cj-i$ for $c>\rho$ permits stopping at a tilted terminal line. An initial buffer avoids recrossing from the start, and redrawing the whole tilted slab makes the terminal profile independent at cost $O(T^\delta)$ with high probability via [09](../../results/09-labels/proof.md). The lead has recorded [10](../../results/10-endpoint/critical.md) in the meantime. I am adapting its endpoint and change-of-measure arguments to that geometry.

### 2026-12-11 23:14 UTC

[Theorem 8](tilted.md) and [the conclusion](entrance.md) give the noncharacteristic analogue of [10, critical.md](../../results/10-endpoint/critical.md). First-hit records of a positive tilted level are always horizontal row entrances. Their count transfers enough good ordinary scores for a test against narrow windows chosen separately on each row. This avoids requiring the unknown horizontal variance control from an upper bound at a different displacement. A preliminary estimate on the ordinary maximum used $L^{101/100}$ control of the stationary comparison error, enough to integrate across nonidentical ordinary quantiles without a logarithm. I will now audit the proof and its application to (MC21).
