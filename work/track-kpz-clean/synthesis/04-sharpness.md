# What is sharp for the full field

Use the time, spatial and height units $N,\beta N^{2/3},\alpha N^{1/3}$ of [the field theorem](04-limits.md). In this section all quantifiers refer to one fixed interior direction. The field includes its arrival weight. The same statements hold for departure weights by reversal.

**Necessary tail condition, proved.** For independent identically distributed real weights, tightness of the linearly centered field in the local uniform topology with continuous limits implies
$$
 \lim_{u\to\infty}u^5\mathbb P(|\omega|>u)=0.
 \tag{SH1}
$$
In fact fix a start at the origin and consider all terminals $(i,k)$ with $N\leq k\leq 2N$, $|i-vk|\leq N^{2/3}$. The endpoints and both predecessors are feasible for large $N$ and belong to a common compact window in scaled coordinates. At each terminal the weight equals the passage value minus the maximum of the two predecessor values. Centering changes the two differences by constants. The scaled distance to either predecessor tends uniformly to zero. By equicontinuity in probability the largest absolute weight in this window divided by $N^{1/3}$ tends to zero in probability. There are at least $cN^{5/3}$ independent weights, so $N^{5/3}\mathbb P(|\omega|>N^{1/3})\to0$. Take $N=\lfloor u^3\rfloor$ and use monotonicity. This argument is for the full field. It does not impose (SH1) on convergence at a single pair.

In particular every power-law upper bound of the form $O(u^{-q})$ with $q>5$ implies (SH1). At $q=5$ the bound alone is insufficient. A law with tail $u^{-5}/\log u$ for large $u$ satisfies (SH1) but has infinite fifth moment by the tail integral. Sufficiency of (SH1) for nonsaturated directions of general LPP is not proved by this test.

**Both exponents, proved under the field theorem.** Write $X=P(0,0;1,0)$. The tail bound gives finite second moment, and $\operatorname{Var}X>0$. Otherwise the one-point laws with their parabolic correction, first on a countable dense set and then by continuity, give $P(s,x;t,y)=c(t-s)^{1/3}-(y-x)^2/(t-s)$ for some constant $c$. Composition at the midpoint forces $c=0$. Yet the resulting maximum of $B(x)-x^2$ has strictly positive mean by using the two trials $0,1$. This contradicts the zero-drift mean in (RC3). Thus the passage fluctuations have order $N^{1/3}$ in distribution. Where the normalized second moments are uniformly integrable, their variances converge to this positive variance as well.

For the midpoint maximize
$$
 Z(z)=P(0,0;1/2,z)+P(1/2,z;1,0).
$$
If $Z(0)$ were almost surely maximal, then $X$ would have the law of $2^{-1/3}(X_1+X_2)$ for independent copies $X_1,X_2$. The variances would give $\operatorname{Var}X=2^{1/3}\operatorname{Var}X$, a contradiction. Hence there exist $\epsilon>0$ and $R<\infty$ such that
$$
 \mathbb P\left(\max_{|z|\leq\epsilon} Z(z)<\max_{|z|\leq R} Z(z)\right)>0 .
$$
The strict inequality persists with probability bounded away from zero for the corresponding lattice maxima, by locally uniform convergence, rounding the common cut and taking spatial meshes tending to zero. Thus with probability bounded below every maximizing path from the origin to the rounded central endpoint is farther than $cN^{2/3}$ from its characteristic at the middle layer. The exit estimate (CL2) gives tightness of the maximum deviation divided by $N^{2/3}$. This proves sharpness of the transverse scale without uniqueness of a limiting path.

**Which directions, proved.** If the weight has finite upper endpoint $b_*$ and $f(v)=b_*$, all centered scores at the rounded characteristic pair are bounded above by a deterministic constant in raw units. At a differentiability point the slope must be zero. The nondegenerate field limit in the theorem is impossible there. Indeed if $X\leq0$ almost surely, the common parabolically corrected laws would give $P(0,x;1,y)\leq-(y-x)^2$ simultaneously. The same upper bound would hold on each unit interval of time.


By nondegeneracy there is positive probability of strict negativity at the origin. Continuity gives $\delta,p>0$ such that with probability at least $p$ the one-step diagonal is strictly negative on $[-\delta,\delta]$. By translation this holds on each of a fixed number $J$ of translates covering $[0,1]$. For integer $m$ let $Y_j$ be the maximum over the product of $[0,1]$ and $[j,j+1]$ of the duration-$m$ kernel. The parabolic upper bound gives $Y_j\leq-(|j|-1)_+^2/m$. Equality to zero forces all $m$ unit steps of a maximizing path to be stationary in space and score zero, by composition. Thus $\mathbb P(Y_j=0)\leq J(1-p)^m$ by independence. Choose $m$ so that $3J(1-p)^m<1/2$. By dominated convergence for large $t$,
$$
 \sum_{j\in\mathbb Z}\mathbb E e^{tY_j}<1.
$$
Bound the total score to the origin at time $nm$ by splitting into $n$ intervals of length $m$ and summing the exponential over all sequences of integer cells. Independence in time and spatial translation give
$$
 \exp\{t(nm)^{1/3}\mathbb EX\}
 \leq \mathbb E e^{t P(0,0;nm,0)}
 \leq \left(\sum_j\mathbb E e^{tY_j}\right)^n.
$$
This fails for large $n$. Thus $\mathbb P(X>0)>0$, which excludes a saturated direction for this limit and centering.
