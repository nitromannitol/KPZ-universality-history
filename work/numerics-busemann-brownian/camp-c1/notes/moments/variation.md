# Absolute spatial and angular variation of mixed covariances

Use the independent uniform model and assumptions of [Theorem 29](separation.md), in particular (MV60) with exponent $0<\beta<1$. All labels in the assertions lie in a fixed compact interval $I$ of the open interval $J$ there. Constants may depend on this choice, on the parameters in (MV60), and on $N$.

For a function $f$ of a vector let $D_i f$ be a nonnegative Lipschitz bound in its coordinate $i$, holding uniformly in the other coordinates. Given finitely many real-valued functions on the same coordinates, use the convention
$$
 \sum_{f}D_i f\le1\quad\text{for every }i.
 \tag{MV66}
$$
For example a list of functions with Lipschitz constant at most one in the sum norm, on disjoint sets of coordinates, satisfies (MV66).

**Theorem 30. Author proof pending check.** For $p\ge q$ in $I$, integer $D\ge1$, abbreviate $t=(p-q)D^{1-\beta}$. For $a\in I$ write $X^a=(I_i^a)_{-D\le i<0}$, $Y^a=(I_i^a)_{D\le i<2D}$. Then
$$
 \sum_{f,g}\left|\operatorname{Cov}\big(f(X^p),g(Y^q)\big)\right|
 \le C_N D^{2\beta}(1+t)^{-N}\qquad(N>0),
 \tag{MV67}
$$
for arbitrary lists on the respective blocks satisfying (MV66). The same bound holds for the full mixed variation on $a\ge p,\ b\le q$. More precisely take any two increasing finite lists $a_0<\cdots<a_h$ and $b_0<\cdots<b_l$ in $I$ with $a_0\ge p,\ b_l\le q$. Then
$$
 \sum_{i=1}^h\sum_{j=1}^l\sum_{f,g}\left|\operatorname{Cov}\left(
 f(X^{a_i})-f(X^{a_{i-1}}),\ g(Y^{b_j})-g(Y^{b_{j-1}})
 \right)\right|\le C_N D^{2\beta}(1+t)^{-N}.
 \tag{MV68}
$$
Both assertions also hold when the two blocks are changed to any blocks of length at most $K D$ at separation at least $D$, with constants allowed to depend on $K$.

For $C_k(a,b)=\operatorname{Cov}(I_0^a,I_k^b)$ this gives
$$
 \sum_{k=D}^{2D}|C_k(p,q)|\le C_N D^{2\beta-1}(1+t)^{-N},
 \tag{MV69}
$$
also with $|C_k(p,q)|$ replaced by the sum of absolute mixed differences of $C_k$ over any grid in that angular quadrant. For adjacent blocks, write $S^p[i,j)=\sum_{i\le x<j}(I_x^p-p)$, and use $d=p-q$. Then
$$
 \left|\operatorname{Cov}\big(S^p[-m,0),S^q[0,n)\big)\right|
 \le C\sum_{\substack{D\ \mathrm{dyadic}\\1\le D\le m+n}}
  \min(D,m,n) D^{2\beta-1}(1+d D^{1-\beta})^{-N}
 \le C'\min\{(m+n)^{2\beta}, d^{-2\beta/(1-\beta)}\}
 \tag{MV70}
$$
for each fixed $N>2\beta/(1-\beta)$. The second alternative is taken as infinity at $d=0$. These bounds remain true with the sum over $k$ of the absolute values of the separate contributions on the left, and with the sum over an angular grid as above.

In particular, under a uniform linear upper variance bound on an interval, one obtains a constant in (MV69) at each spatial dyadic scale at all its interior labels and a bound of order $d^{-2}$ in (MV70) for $d>0$. The bound at $p=q$ does not resolve [the adjacent covariance estimate (B4)](../../results/05-slab/proof.md).

## Proof

**Step 1. A single rectangle of means.** Let $[u,u']$ and $[v',v]$ be two intervals in a common slightly larger compact interval in $J$, with $u\ge v$. Consider any finite partitions of these intervals and the two lists $F,G$ satisfying (MV66). The sum of absolute values of all differences $f(X^{a_i})-f(X^{a_{i-1}})$ over $i$ and $f$ is at most
$$
 Z=\sum_{x=-D}^{-1}(I_x^{u'}-I_x^u).
$$
Indeed increments are ordered in the mean, and the sum over $f$ of the single-coordinate Lipschitz bounds is at most one. The same bound holds on the right with a corresponding $Z'$. By (MV38) of [Theorem 26](linear.md), for each finite $k\ge1$,
$$
 \|Z\|_k\le (u'-u)D+C_k D^\beta,\qquad
 \|Z'\|_k\le (v-v')D+C_k D^\beta.
 \tag{MV71}
$$
We also permit a single fixed label in place of the partition of either interval, with $u=u'$ or $v=v'$. In this case use the constant vector of that label as reference for each function and subtract its deterministic function value. The sum of absolute values of such centered functions is at most $\sum_x |I_x^u-u|$ and hence bounded by $C_k D$ in $k$th norm, uniformly by [01](../../results/01-moments/proof.md) or (MV38).

Couple the two families to independent copies using [Theorem 29](separation.md) at $u,v$. When $u=v$ just use independent copies with no agreement required. The expectation of the product of the two copied differences is the product of their expectations. To bound the sum of absolute covariances, sum the absolute changes of the products on the disagreement event. Use (MV71) for both original and copied families with fourth norms and apply Hölder to that event with second norm. With two partitions the result is
$$
 C_N D^{2\beta}
 (1+(u'-u)D^{1-\beta})(1+(v-v')D^{1-\beta})
 (1+(u-v)D^{1-\beta})^{-N}.
 \tag{MV72}
$$
For each replacement by a single fixed label use $D^{1-\beta}$ in place of the corresponding length factor in parentheses. The same proof works with the indicated changes of blocks, changing the constants.

**Step 2. Summing rectangles.** Fix $\delta>0$ smaller than half the distance of $I$ from the complement of the larger compact interval. Put $s=D^{\beta-1}$. To prove (MV68), insert additional partition points at $p, p+s,p+2s,p+4s,\ldots$ and $q,q-s,q-2s,q-4s,\ldots$ whenever these points lie in the intervals being partitioned, and use the original endpoints of the partitions. Refinement increases the bound obtained by summing absolute values. Index the new ranges by $i,j\ge0$, with index zero for distances in $[0,s]$ from $p$ on the left or $q$ on the right and index $i\ge1$ for distances in $[2^{i-1}s,2^i s]$. Truncated ranges are allowed. On one pair of ranges (MV72) costs at most
$$
 C_M D^{2\beta} 2^{i+j}(1+t+2^i+2^j)^{-M}.
$$
Here a constant depending on $M$ absorbs the additive terms for ranges of index zero. Sum over $i,j$ with $M>N+3$ to obtain (MV68).

For (MV67) telescope from $p$ up to $p+\delta$ and from $q$ down to $q-\delta$. Differences on both sides were just bounded, using the slightly larger compact interval for the extended grid. Any term with a single fixed label $p+\delta$ or $q-\delta$ has separation at least $\delta$ in the mean. One may use (MV72) on the full intervals without dyadic subdivision for those terms, paying at most
$$
 C_M D^2(1+\delta D^{1-\beta})^{-M}.
$$
This fits the asserted bound for sufficiently large $M$, since $t\le C D^{1-\beta}$. This proves (MV67).

**Step 3. Passing to single spatial lags.** Take the coordinate functions as the lists on both sides. By translation invariance the sum in (MV67) counts $|C_k(p,q)|$ once for every pair at lag $k$. For $D\ge8$ let the last starting index on the left be $-1$ and the first on the right be $\lfloor D/2\rfloor$, taking length $2D$ on each side. Each $D\le k\le2D$ is counted at least $D/2$ times. Apply the version with changed block sizes at scale $\lfloor D/2\rfloor$ to obtain (MV69). For $D<8$ use uniform moments. The same argument using (MV68) gives the grid version, using monotonicity and (MV71) for small $D$. At lag $k$ in (MV70) at most $\min(k,m,n)$ pairs contribute. Sum (MV69) over the indicated dyadic scales for the first bound, then sum the geometric series split at $d^{-1/(1-\beta)}$ for the second.
