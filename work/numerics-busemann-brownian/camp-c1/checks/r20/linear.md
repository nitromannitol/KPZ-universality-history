# Exponential stationary tails at the first moment scale

Use the horizontal means, centered sums and ordinary scores of [Theorem 23](propagation.md). The proof uses [Theorem 24](allscales.md) and [the direction report, Theorem 17](../direction/comparison.md). The latter uses Theorem 24 and the earlier height comparison of [Lemma 25, Steps 2 and 3](width.md). No stationary lower bound is required.

**Theorem 26.** Conditional author proof pending the lead's check. Let $J\subset(1/2,\infty)$ be an open interval. Suppose for some $0<\beta<1$ and $C_0<\infty$,
$$
 \mathbb E|S_0^a(n)|\le C_0 n^\beta\qquad(a\in J,\ n\ge1).
 \tag{MV35}
$$
On each compact interval $I\subset J$ there exist positive $c,C$ with
$$
 \sup_{a\in I}\mathbb P\{|S_0^a(n)|>u n^\beta\}\le C e^{-c u}
 \qquad(0\le u\le c n^{1-\beta},\ n\ge1).
 \tag{MV36}
$$
For every $0<\lambda<1/4$ there are $c_\lambda,C_\lambda>0$ such that, for all $n\ge1$,
$$
 \sup_{a\in I}\mathbb P\{|S_0^a(n)|>u n^\beta\}
 \le C_\lambda e^{-c_\lambda u^\lambda}
 \qquad(u\ge0).
 \tag{MV37}
$$
In particular
$$
 \sup_{a\in I}\left\|\max_{1\le k\le n}|S_0^a(k)|\right\|_p
 \le C_p n^\beta\qquad(1\le p<\infty).
 \tag{MV38}
$$
The linearly interpolated processes $x\mapsto n^{-\beta}S_0^a(\lfloor nx\rfloor)$ on $[0,1]$, using interpolation between the indicated grid values, are tight in the uniform topology.

For $\beta=1/2$ this improves [Theorem 23](propagation.md). The upper bound on the first moment in (MV35) follows by Cauchy–Schwarz under the uniform linear variance bound, but the statement here does not require that stronger input. In particular [Corollary 3](contact.md) gives a disjunction. Either there is an interior strict supporting direction with unbounded variance divided by length, or every open parameter interval contains a smaller interval with all the conclusions here at $\beta=1/2$. This does not give those conclusions at the selected $t_*$ or identify a Brownian limit.

The comparison on a single slab [in Theorem 23, Step 4](propagation.md) has a useful property. The right endpoint after a positive excess, or the left endpoint after a negative excess, is determined by just the old endpoint and the ordinary comparison columns. By choosing the comparison parameters for whole classes of lengths we can count histories of classes in the iteration. This avoids counting all possible lattice translations.

## Propagation using an ordinary width bound

**Step 1. Hypothesis on widths, author proof.** Take a compact interval $I'\subset J$ containing $I$ in its interior and fix $a\in I$. Write $d=\min(1,\operatorname{dist}(a,(I')^c))$. We first assume, for some $L\ge1$,
$$
 A_m(a')\le L w_m(a')^\beta
 \qquad(|a'-a|\le d/2,\ m\ge1).
 \tag{MV39}
$$
Here $A_m(a'),w_m(a')$ are the deterministic ordinary cost and width at $a'$. We claim that
$$
 \mathbb P\{|S_0^a(N)|>C_1 L t N^\beta\}
 \le C_2 e^{-c_2 t}
 \qquad
 (1\le t\le c_1 d N^{1-\beta}/L),
 \tag{MV40}
$$
where all four constants depend only on the compact range of means and $\beta$ in any fixed compact subinterval of $(0,1)$.

Fix $N,t$ in this range and let $r_j=2^j N$ for $j\ge0$. Define
$$
 h_j=C_3 L(t+j)r_j^\beta,\qquad
 \eta_j=4h_j/r_j,\qquad
 b_j=\eta_0+\sum_{i\ge j}\eta_i .
$$
Then $b_0\le C L t N^{\beta-1}$ uniformly in the stated range of $\beta$. Choose $c_1$ small enough for $b_0\le d/2$, and $C_1$ large enough for $b_0\le C_1 L t N^{\beta-1}$, after fixing $C_3$ below. For a positive excess use the parameter $a_j'=a+b_{j+1}$ for class $j$ of lengths $r_j\le n<2r_j$. For a negative excess instead use $a_j'=a-b_{j+1}$.

For each sign and each class take the least dyadic height $m$ with $w_m(a_j')\ge16r_j$. It exists since [Theorem 23, (MV14)](propagation.md) gives $w_m\ge c A_m$ and $w_m A_m^2\ge c m$, hence $w_m\ge c' m^{1/3}$. The bound $w_{2h}\le C w_h$ from (AT6) and boundedness of $w_1$ give $w_m\le C r_j$. Thus $A_m\le C L r_j^\beta$. Let $l,r$ be the extreme columns of the interval defining $w_m$, with $r-l\ge 8 r_j$.

**Step 2. A comparison for an entire class, author proof under (MV39).** For the positive sign anchor the right endpoint of an interval at any deterministic site $(x,y)$. In the slab above row $y$, including that row, require
$$
 \max_{r_j\le n<2r_j} U_{m,x-n}\le h_j,\qquad
 R_{m,x}(x+l)\ge-h_j,\qquad R_{m,x}(x+r)\ge-h_j,
 \tag{MV41}
$$
all at $a_j'$ and translated to that row. For the negative sign anchor the left endpoint at $(x,y)$ and replace $x-n$ by $x+n$ in the first inequality. For either test, (MV26) for the interval of moving starts and [15, (AT5)](../../results/15-all-lengths/proof.md) for the two comparisons give an exceptional probability at most $C e^{-4(t+j)}$ by choosing $C_3$ sufficiently large. The first absolute moments in (AT5) are at most $4 A_m$ since the two columns have mean cost at most $2A_m$. The number of columns in the first maximum is at most $w_m$, as required by (MV26).

With the positive test, a slope exceeding $a+b_j$ at any one of these lengths gives $T>2h_j$ in the notation of [Theorem 23, Step 4](propagation.md), since $n(b_j-b_{j+1})\ge4h_j$. The two comparisons from the anchored right endpoint and the upper bound from the other endpoint in (MV41) suffice for that argument. Thus the new slope exceeds $a+b_{j+1}$ on an interval of length at least $4n$, with right endpoint **exactly** $(x+r,y+m)$. With the negative test, a slope below $a-b_j$ gives a slope below $a-b_{j+1}$ on an interval at least $4n$ long with left endpoint exactly $(x+l,y+m)$. The new anchors are determined by the old ones because $a_j',m,l,r$ depend only on the sign and class with $N,t,a,L,\beta$ fixed. The new length class $k$ satisfies $k>j$ and $b_k\le b_{j+1}$.

Begin with the interval of length $N$ starting at zero. For each sign the anchor when testing class $j$ depends only on the set of earlier classes encountered. Their order must be increasing. Thus there are at most $2^j$ possible anchor sites, all deterministic. A union bound over both signs and all classes gives probability at most $C e^{-4t}$ that any required ordinary test fails.

Outside this exceptional set, failure of the claimed bound on the initial slope would give an infinite sequence of tested intervals with absolute excess above the fixed number $\eta_0>0$. At each class at most $2^{j+1}r_j$ intervals can be tested, counting both signs. For the fixed $N,t,a,L,\beta$ the sum over $j$ of the probabilities that such intervals have absolute excess above $\eta_0$ is finite by [09, (L1)](../../results/09-labels/proof.md), since the exponent there can be taken larger than three. This rules out the infinite sequence almost surely. We have proved (MV40), independently of the constants in (L1).

## Consequences for the first moment and for the variance

**Step 3. The first moment hypothesis, author proof.** Under (MV35), [the direction helper, Theorem 17, (DI2)](../direction/comparison.md) gives (MV39) at every $a\in I$, with a uniform $L$. Its parameters are the derivatives of the shape in the horizontal fraction, equivalent on compact intervals to horizontal means as checked at the start of Theorem 23. The ordinary widths and centered rewards are the same. This gives (MV36) by (MV40) and increasing $C$ at bounded $u$.

For the remaining range $u\ge c n^{1-\beta}$ use the bound $C e^{-c' n^{1-\beta}}$ at the endpoint of (MV36). Also by [01, (M1)](../../results/01-moments/proof.md) for any $0<\alpha<1/3$, a union bound over the $n$ summands gives
$$
 \mathbb P(|S_0^a(n)|>u n^\beta)
 \le C n\exp(-c_\alpha (u/n^{1-\beta})^\alpha).
$$
If $n^{1-\beta}\ge u^\lambda$ the first estimate suffices. Otherwise use the second with $\alpha(1-\lambda)>\lambda$, possible for $\lambda<1/4$. The factor $n\le u^{\lambda/(1-\beta)}$ is absorbed after adjusting constants. This proves (MV37).

The bound (MV37) gives every fixed $p$th norm bounded by $C_p n^\beta$. For $p>1/\beta$, sum the $p$th norms of the maxima of dyadic pieces in a binary subdivision as in Lemma 25, Step 1. This gives $C_p' n^\beta$ for the maximum over all prefixes. For smaller $p$ use the bound at any $p>1/\beta$. Tightness follows directly from the same maximal bounds. Partition the $n$ steps into consecutive blocks of length $\lceil n\delta\rceil$ and a terminal block. A time separation at most $\delta$ lies in at most three such blocks, including the linear interpolation pieces. The probability of a normalized oscillation larger than any fixed $\epsilon>0$ is bounded by $C_{p,\epsilon} \delta^{p\beta-1}$ for $n\ge 1/\delta$, by a union bound over the block maxima with $p>1/\beta$. All processes start at zero. This proves the asserted tightness.

### An alternative at a linear variance bound

**Step 4. Removing the dependence on (DI2) when the variance is at most linear, author proof.** Suppose $v_a(n)\le C_0 n$ on the open interval $J$. Here we show that (MV36)–(MV38) at $\beta=1/2$ also follow from Steps 1 and 2, Lemma 25 and Theorem 23 without using (DI2). Shrink $J$ if necessary so that it is bounded with closure inside $(1/2,\infty)$, still containing $I$. Put $d(a)=\min(1,\operatorname{dist}(a,J^c))$. The constants below may depend on the closure of this smaller interval and the variance constant. For $0<\tau\le1/16$ put
$$
 P_\tau=\max\left(1,\sup_{a\in J,\ n\ge1}
 d(a)^4\,\frac{\|S_0^a(n)\|_4}{n^{1/2+\tau}}\right).
$$
This number is finite for fixed $\tau$. In the iteration of [Theorem 23, Step 5](propagation.md) take $\epsilon=\tau/2$. All ordinary estimates are uniform on the closure of $J$, provided the two comparison means are in $J$ for the stationary variance assumption. Their required distance from the tested mean is at most $2 n^{-1/2+\epsilon}$ at the initial length $n$ and thereafter. Thus the tail estimate there is uniform once $n\ge C_\tau d(a)^{-3}$, since $1/(1/2-\epsilon)<3$ in this range. By the uniform eighth moments of the unit increments and Hölder on the exceptional event, $\|S_0^a(n)\|_4\le C_\tau n^{1/2+\tau}$ at these lengths. At shorter lengths use the bound $C n$, which the factor $d(a)^4$ absorbs. Neither bound requires a uniform rate in (L1).

Fix $a\in J$ and $a'$ within $d=d(a)$ divided by two of $a$. Since $d(a')\ge d/2$, interpolation between the linear variance bound and the fourth norm gives
$$
 \|S_0^{a'}(n)\|_{8/3}\le C P_\tau^{1/2} d^{-2} n^{1/2+\tau/2}.
$$
Here $3/8$ is the average of $1/2$ and $1/4$. Apply [Lemma 25](width.md) at $q=8/3$, $\theta=1/2+\tau/2$ and $\theta_0=17/32<5/8$. It gives (MV39) at $\beta=\theta$ with $L=C_4 P_\tau^{1/2}d^{-2}$, fixing $C_4\ge1$ independently of $\tau$. Steps 1 and 2 apply with this $d$ and the closure of $J$ as the compact range of means.

In (MV40) write $u_*=c_1 d N^{1-\theta}/L$ for the upper cutoff. If $u_*\ge C_5\log(2N)$, taking $C_5$ large, then
$$
 \|S_0^a(N)\|_4\le C L N^\theta .
$$
Indeed integrate (MV40) up to the cutoff, using the bound one below $t=1$. The part beyond the cutoff has fourth norm at most $C N \exp(-c_2 u_*/8)$ by Hölder and the eighth norm bound $C N$. In this case
$$
 d^4 N^{-1/2-\tau}\|S_0^a(N)\|_4\le C P_\tau^{1/2}.
$$
In the remaining case $d^3 N^{1/2-\tau/2}\le C P_\tau^{1/2}\log(2N)$. Using $\|S_0^a(N)\|_4\le C N$ gives
$$
 \begin{aligned}
 d^4 N^{-1/2-\tau}\|S_0^a(N)\|_4
 &\le C(d^3 N^{1/2-\tau/2})^{4/3}N^{-1/6-\tau/3}\\
 &\le C' P_\tau^{2/3}.
 \end{aligned}
$$
The last inequality uses boundedness of $N^{-1/6}\log^{4/3}(2N)$. Taking the supremum in both cases yields $P_\tau\le C P_\tau^{2/3}$. Since $P_\tau<\infty$, it is bounded uniformly in $\tau$. Letting $\tau$ decrease to zero gives the fourth norm estimate with exponent $1/2$. Thus on any compact subinterval of $J$ the hypotheses of Lemma 25 hold at $q=8/3$ and $\theta=1/2$ with uniform constants. We obtain (MV39) at $\beta=1/2$ as needed for the argument of Step 3.
