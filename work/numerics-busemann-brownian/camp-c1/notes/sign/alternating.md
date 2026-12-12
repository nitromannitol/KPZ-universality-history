# Comparing upper profiles at the exits of the other profile

Use the independent uniform weights, direction $t$ and centering of [the finite slab comparison](clipping.md). Write $S(a,n)=B((a,0),(a+n,0))-\mu_1 n$, $v(n)=\mathbb E S(0,n)^2$ and
$$
 F(l)=\mathbb E\max_{0\leq i\leq l}[-S(0,i)]\qquad(l=0,1,\ldots)\,.
$$
The maximum includes the value zero. Let $\mathcal F_T$ be the sigma field of all weights on rows at heights at least $T$. Use a second copy of the field with the same weights in the slab of rows $0,\ldots,T-1$ and independent weights in $\mathcal F_T$. Use primes for its row sums. For the first field let $K(x)$ be the first column on row $T$ of the recovering path from $(x,0)$ and let $J(x)$ be the maximizing absolute column for the ordinary maximum $U_x^T$ in the slab. Define
$$
 D=K(1)-K(0),\quad D^o=J(1)-J(0),\quad p_T=\mathbb P(D>0),\quad p_T^o=\mathbb P(D^o>0)\,.
$$
These are horizontal first entrances throughout.

**Theorem 1.** Proved at author level, pending check. For every integer $T\geq1$,
$$
\begin{aligned}
 \mathbb E |S(0,1)-S'(0,1)|&\leq 4\mathbb E F(D),\\
 \mathbb E |S(0,1)-U_0^T+U_1^T|&\leq 2\mathbb E F(D^o)\,.
\end{aligned}
\tag{AL1}
$$
For every positive integer $L$,
$$
 \mathbb E F(D)\leq (p_T+1/L)F(L),\qquad
 \mathbb E F(D^o)\leq (p_T^o+1/L)F(L)\,.
\tag{AL2}
$$
For every $n\geq1$,
$$
 \mathbb E\max_{0\leq k\leq n} |\mathbb E[S(0,k)\mid\mathcal F_T]|
 \leq 4n \mathbb E F(D)\,.
\tag{AL3}
$$

**Corollary 2.** Conditional on $v(l)\leq C_0 l^\beta$ for every positive integer $l$ with $2/3\leq\beta\leq1$ and $C_0<\infty$. If $\beta<1$, let $a_\beta<a<1/2$ and $\omega=a/(2-a)$ be as in [the finite slab comparison, Corollary 2](clipping.md). Then
$$
\begin{aligned}
 \mathbb E F(D)&\leq C T^{-(1-a)/(1+\beta)},\\
 \mathbb E F(D^o)&\leq C T^{-(1-a)(1-2\omega)}\,.
\end{aligned}
\tag{AL4}
$$
If $\beta=1$, then
$$
 \mathbb E F(D)\leq C T^{-1/4}\log(2T),\qquad
 \mathbb E F(D^o)\leq C T^{-1/6}\log^{13/3}(2T)\,.
\tag{AL5}
$$
Let $\mathcal C_d$ be the sigma field of all weights in columns at least $d$. For $d\geq2$, $1\leq n\leq d/2$ one has
$$
 \mathbb E\max_{0\leq k\leq n} |\mathbb E[S(0,k)\mid\mathcal C_d]|
 \leq
 \begin{cases}
 C n d^{-(1-a)/(1+\beta)},&\beta<1,\\
 C n d^{-1/4}\log(2d),&\beta=1\,.
 \end{cases}
\tag{AL6}
$$
The same bound holds with any sub-sigma field of $\mathcal C_d$, including the natural ray of horizontal increments at columns at least $d$. The constants can depend on the law, direction, $C_0,\beta$ and on $a$ when used.

The order of the selected exits comes from [07, Step 1, (O7)](../../results/07-variation/proof.md). The power estimates use the stationary bound [11, (BA14)](../../results/11-basins/occupancy.md) and the ordinary estimates [in the deterministic case, (OB3) and (OB4)](ordinary.md). The column truncation in (AL6) uses the stationary comparison of [05, Steps 2 and 5](../../results/05-slab/proof.md) with [09, Theorem 1, (L1)](../../results/09-labels/proof.md). All stationary inputs use [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md).

In (O7) an upper profile is read at columns selected using the profile itself. To get (AL1), keep the two signs of the comparison separate. For the first profile each low point uses a column from the other path family. Decompose the interval to an adjacent high point into the gaps of this other family, including a possible final part of a gap. The entire list of gaps is independent of the first profile, so only the first moment of its maximum on a deterministic interval is required.

## Proof of Theorem 1

**Step 1. An ordered list with signs, proved.** Write $a_j=-B((0,T),(j,T))+\mu_1 j$ for the first centered upper profile. Let $b_j$ be an independent copy from the primed upper rows or let $b_j=0$ for all $j$. Use the centered slab rewards $R_x^T(j)$ from [the finite slab comparison](clipping.md) and set
$$
 H_x^a=\max_{j\geq x}\{R_x^T(j)+a_j\},\qquad
 H_x^b=\max_{j\geq x}\{R_x^T(j)+b_j\},\qquad z_x=H_x^a-H_x^b\,.
$$
Write $K_a(x),K_b(x)$ for their absolute maximizing columns. Recovery gives $H_x^a-H_{x+1}^a=S(x,1)$ and the analogous identity in the primed case. In the zero case $H_x^b=U_x^T$. The maps of maximizing columns are nondecreasing by planarity. The fixed-height displacements have all moments by [05, (B7)](../../results/05-slab/proof.md) and [the deterministic case, (OB5)](ordinary.md).

On $0,\ldots,M$ retain successive extrema of $z$ and the two endpoints, with repetitions along a flat part removed. When $z$ is constant the variation is zero and no list is needed. Otherwise the list alternates between high and low points. At a high point $x$ choose column $K_a(x)$ and at a low point choose $K_b(x)$. These selected columns are strictly increasing by [07, proof of (O7)](../../results/07-variation/proof.md). Indeed for two successive extrema the paths in reversed terminal order would meet and exchanging their tails would contradict the strict height difference between the extrema.

The total variation $\sum_{x=0}^{M-1}|z_{x+1}-z_x|$ is the sum over adjacent extrema of the high value minus the low value. For selected high and low columns $j_h,j_l$, the corresponding summand is at most
$$
 (a_{j_h}-a_{j_l})+(b_{j_l}-b_{j_h})\,.
\tag{AL7}
$$
In fact at a high point use $K_a$ as a candidate for both maxima to bound $z$ from above, and at a low point use $K_b$ to bound it from below.

**Step 2. Charges on the other list of exits, proved.** For the first difference in (AL7) use the full list of columns $K_b(0),\ldots,K_b(M)$, retaining distinct columns. Its consecutive nonempty gaps are exactly the intervals with endpoints $K_b(x)<K_b(x+1)$, $0\leq x<M$. Decompose the difference from $j_l$ to $j_h$ at all intervening columns of this list. Within a gap $[q,r]$, motion to the right starts at $q$ because $j_l$ is itself on the list. The contribution is at most
$$
 \max_{q\leq i\leq r} a_i-a_q\,.
$$
Motion to the left gives the same bound with $a_r$ subtracted. Since the intervals between selected columns have disjoint interiors, each gap is used at most once in each orientation. The bounds are nonnegative. They may thus be summed over all full-list gaps, including those reached only partway.

![A high point between columns of the other exit list](gaps.svg)

The upper dots mark the full list of columns selected by the other family. The two arrows from the selected low points end at a selected high point. The middle gap is charged once from each end.

At the ends of the list, portions outside $[K_b(0),K_b(M)]$ have total absolute contribution bounded by
$$
 2\max_{0\leq i\leq Q_0}|a_i-a_0|
 +2\max_{0\leq i\leq Q_M}|a_{M+i}-a_M|\,,
 \qquad Q_x=\max(K_a(x),K_b(x))-x\,.
$$
Indeed there can be at most one exterior portion on each side, always attached to an end of the full list, by strict ordering and alternation. All left exterior columns are nonnegative and at most $K_b(0)$, and all right exterior columns lie between $M$ and $\max(K_a(M),K_b(M))$. The expectation is bounded by a finite constant depending only on $T$. To see this, sum the absolute unit increments up to each random radius and use Cauchy–Schwarz on the indicators of reaching those increments, with the finite fourth moment of $Q_x$ and the second moment in [01](../../results/01-moments/proof.md).

The list $K_b$ is independent of $a$. For each fixed gap $[q,r]$ both displayed charges have mean $F(r-q)$ by stationarity and the zero mean of $a_r-a_q$. Thus the expectation of the total first difference in (AL7) is bounded by
$$
 2 M\,\mathbb E F(K_b(1)-K_b(0))+C(T)\,.
$$
For the second difference in (AL7) exchange the families and reverse the choice of high and low columns. In the zero case this difference vanishes. Divide by $M$ and let $M$ increase to infinity, using stationarity of the output increments to obtain (AL1).

**Step 3. Gap lengths and conditional means, proved.** By stationarity of the displacements, $\mathbb E D=\mathbb E D^o=1$. Splitting a centered sum at length $l$ shows $F(l+k)\leq F(l)+F(k)$ for $l,k\geq0$. Indeed each maximum includes zero and the expected maximum in the translated portion equals $F(k)$. Monotonicity in the length gives
$$
 F(l)\leq (\mathbf1_{\{l>0\}}+l/L)F(L)\,.
$$
This proves (AL2). Since $S'(0,k)$ is independent of $\mathcal F_T$ and centered, conditional Jensen, the triangle inequality over the $n$ unit increments and (AL1) give (AL3).

## Proof of Corollary 2

**Step 4. Substitution of the coalescence bounds, proved under the variance assumption.** For $T\geq2$, the horizontal change probability is bounded by the noncoalescence probability of the antidiagonal pair from $(0,1),(1,0)$ after $T-1$ steps, by the geometric comparison in [07, Step 2](../../results/07-variation/proof.md). Thus [11, (BA14)](../../results/11-basins/occupancy.md) gives $p_T\leq C T^{-1/(1+\beta)}$ also at $T=1$ by increasing the constant. For $\beta<1$, [the maximum bound in Step 5 of the finite slab comparison](clipping.md) gives $F(l)\leq C l^a$. Apply (AL2) with $L=\lceil T^{1/(1+\beta)}\rceil$ and then with $L=\lceil T^{1-2\omega}\rceil$ using [the ordinary bound, (OB3)](ordinary.md). This gives (AL4).

For $\beta=1$, one has $F(l)\leq C\sqrt l\log(2l)$. Indeed on extending to the next power of two, each prefix decomposes into at most one dyadic block at each scale. At a fixed scale the maximum absolute block sum has second moment bounded by the sum of the block second moments, at most $C l$. Sum the second norms over the scales. Apply (AL2) with $L=\lceil\sqrt T\rceil$ and then with $L=\lceil T^{1/3}/\log^{20/3}(2T)\rceil$ using [the ordinary bound, (OB4)](ordinary.md). This gives (AL5) after adjusting constants on a bounded range of $T$.

**Step 5. Remote columns, proved under the same assumption.** For large $d$ take $T=\lfloor c d\rfloor$ with a fixed small $c$ satisfying $c(\rho+1)<1/4$. For $0\leq i\leq n$ the vertical height $B((i,0),(i,T))$ equals the maximum in [05, (B9)](../../results/05-slab/proof.md). Restrict that problem to first entrance columns strictly below $d$. The maximum is unchanged unless $K(i)\geq d$. This event implies that by the time the path makes $\lceil d/2\rceil$ horizontal steps it has used at most $T$ vertical steps. Equivalently, it crosses some antidiagonal at distance of order $d$ from the start at a horizontal proportion bounded away from $t$. By [09, (L1)](../../results/09-labels/proof.md) and a union bound its probability is $O_A(d^{-A})$ for every $A>0$. Each maximum lies between zero and the original vertical height, of second norm at most $C T$ by [01](../../results/01-moments/proof.md). Cauchy–Schwarz therefore bounds the first norm of the error by $O_A(d^{-A})$ for every $A>0$.

Conditional on $\mathcal F_T$, the restricted maxima use only fresh slab weights in columns below $d$. Their residuals after subtracting their conditional means are centered even given $\mathcal F_T\vee\mathcal C_d$ by independence. By additivity the residual of $S(0,k)$ after subtracting $\mathbb E[S(0,k)\mid\mathcal F_T]$ is the difference of the two vertical residuals at $0,k$. Conditioning on $\mathcal C_d$ and bounding the maximum over $k$ by the sum of the errors therefore costs $O_A(n d^{-A})$ in first norm. Apply conditional Jensen to the remaining predictions and use (AL3)–(AL5) at this $T$. The sub-sigma-field version follows by a further conditional expectation.

## What remains

Open. The bounds in (AL1) involve absolute values. They give no comparison of the signs of two neighboring predictions. The estimate [in the covariance bounds, (SG3)](REPORT.md) remains open.
