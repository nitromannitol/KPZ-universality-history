# A horizontal translation of the upper profile

Work with independent uniform $[0,1]$ weights, the direction $\xi=(t,1-t)$ where $t$ is the least maximizer of $f(s)+(s-1/2)^2$ for $f(s)=g(s,1-s)$, and the Busemann limit $B$ with initial weight counted. Put $I_i=B((i,0),(i+1,0))$, $\mu=\mathbb E I_0$ and $S(a,b)=\sum_{j=a}^{a+b-1}(I_j-\mu)$. The horizontal translation of the whole field by $r$ columns is denoted by $\tau^r$. For $h\geq1$, $n\geq1$ and $x\in\mathbb Z$, let $Y_h(x,n)$ be the difference of two maxima
$$
 Y_h(x,n)=\max_{j\geq x}\{G_h(x,j)+a_j\}
       -\max_{j\geq x}\{G_h(x,j)+a_{j+n}\}\,,
 \tag{YM1}
$$
where $G_h(x,j)$ is the maximum passage value from $(x,0)$ to $(j,h-1)$ including both endpoints, and $a_j=B((j,h),(0,h))$. Define $Y_0(x,n)=S(x,n)+n\mu$.

**Theorem 1. Proved at author level.** For each fixed $x,y\in\mathbb Z$ and $m,n\geq1$,
$$
 \lim_{h\to\infty}\mathbb E[S(x,m)Y_h(y,n)]=0\,.
 \tag{YM2}
$$
No rate in $h$ is asserted for this limit.

Use $W$ for the weights on row $h$, let $b_j=B((j,h+1),(0,h+1))$, and for an arbitrary row $w$ put
$$
 F_x^d(w)=\max_{j\geq x}\{G_{h+1}(x,j;w)+b_{j+d}\}\qquad(d\geq0)\,.
$$
Here $G_{h+1}(x,j;w)$ uses $w$ on row $h$ and the original weights below. Write $\tau^d W=(W_{i+d})_{i\in\mathbb Z}$. Let $\operatorname{Cov}_W$ denote conditional covariance given all weights outside row $h$.

**Corollary 2. Proved at author level.** For every $m,n\geq1$, with $C(m,n)=\mathbb E[S(0,m)S(m,n)]$,
$$
 C(m,n)=\sum_{h=0}^{\infty}\mathbb E\operatorname{Cov}_W\left(
 F_0^0(W)-F_m^0(W),\ F_m^n(W)-F_m^n(\tau^n W)
 \right)\,.
 \tag{YM3}
$$
Convergence refers to partial sums in increasing height order. For $h=0$ the summand is bounded below by a finite constant independent of the lengths.

The inputs are [01, Theorem 1, Corollary 2 and Step 1](../../main/results/01-moments/proof.md), [05, (B1), (B6) and (B9)](../../main/results/05-slab/proof.md) and [07, (O7) to (O10)](../../main/results/07-variation/proof.md). Differentiability uses [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). The coalescence input is R31, Theorem 3, (CE16) as recorded in the [registry](../../inputs/RESULTS.md), the [coalescence check](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md) and the [delta check](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md).

The mark $Y_h$ is nonnegative, has mean $n\mu$ and becomes almost invariant under moderate translations. Its second moment estimate grows with $h$. We therefore estimate the moving averages of the original increments against this mark by moving first to two fixed nearby directions where upper quadratic contact gives a polynomial rate. The mark remains at the specified direction throughout the comparison.

## Proof of Theorem 1

**Step 1. Bounds for the mark, proved.** For each fixed $q>3$ write $\ell_h=\log(2h)$. By (YM1), $Y_h(y,n)$ is the sum of $n$ translated copies of the mark for $n=1$, with translations $U_h^j$ for $0\leq j<n$, where $U_h$ shifts rows at least $h$ by one column as in [the translation estimate](proof.md). This telescoping uses a common additive normalization for the profile. The mark for $n=1$ is nonnegative by $a_j\geq a_{j+1}$. By [05, (B9)](../../main/results/05-slab/proof.md), after subtracting $a_y$ and $a_{y+1}$ respectively from the two maxima, both terms have the same marginal law, a sum of $h$ vertical Busemann increments. Consequently
$$
 Y_h(y,n)\geq0,\qquad \mathbb E Y_h(y,n)=n\mu\,.
 \tag{YM4}
$$
By [the proof of (EX4)](proof.md), $\|Y_h(y,1)\|_2\leq C_q\ell_h^q$. The mark difference $Y_h(y,1)-Y_h(y+r,1)$ is $(1-U_h)S(y,r)$. Thus [(EX5)](proof.md), the triangle inequality, and $Y_h(y+r,n)=\tau^r Y_h(y,n)$ give
$$
 \|Y_h(y,n)\|_2\leq C_q n\ell_h^q,\qquad
 \|(1-\tau^r)Y_h(y,n)\|_2\leq C_q n\ell_h^q(rh^{-1/4}\ell_h)^{1/2}
 \quad(r\geq1)\,.
 \tag{YM5}
$$

**Step 2. Averages at two nearby directions, proved.** By the differentiability theorem in 01, $f'$ is monotone and continuous on $(0,1)$. It has a finite derivative almost everywhere. Choose $s_-<t<s_+$ as close to $t$ as desired where that derivative exists and is finite. For each such $s$ put $I_i^s=B_s((i,0),(i+1,0))$ and $\mu_s=\mathbb E I_0^s$. Use the joint order at these three deterministic directions, [GRS, Theorem 5.2](https://arxiv.org/pdf/1510.00859v2) and the point-to-point identifications in 01. Then almost surely at all integer sites,
$$
 I_i^{s_+}\leq I_i\leq I_i^{s_-}\,.
 \tag{YM6}
$$
The means $\mu_s=f(s)+(1-s)f'(s)$ tend to $\mu$ as $s\to t$. By [01, Step 1](../../main/results/01-moments/proof.md) with the axes interchanged, for $M\geq1$,
$$
 \left\|M^{-1}\sum_{i=0}^{M-1}(I_i^s-\mu_s)\right\|_1
 \leq C_s M^{-1/3}\sqrt{\log(2M)}\,.
$$
Indeed at $s$ the tangent error for the shape on the unit segment is bounded by $C_s|u-s|^2$ near $s$, by integrating the finite derivative bound. Compare passage values at the vertex with horizontal coordinate $\lfloor s k\rfloor$ on level $k=\lceil M^{4/3}\rceil$ and at that vertex plus $M e_1$, using the domination by the cocycle and the passage estimate (M3) as in 01. The fourth norm of the average is bounded by $\|I_0^s-\mu_s\|_4<\infty$ by (M1). Interpolation gives
$$
 \left\|M^{-1}\sum_{i=0}^{M-1}(I_i^s-\mu_s)\right\|_2
 \leq C'_s M^{-1/9}\log^{1/6}(2M)\,.
 \tag{YM7}
$$

**Step 3. Squeezing the average, proved.** It suffices by addition to use $m=1$. Let $M=\lfloor h^{1/8}\rfloor$. By stationarity, Cauchy–Schwarz and (YM5),
$$
 \left|\mathbb E[I_xY_h(y,n)]-
 \mathbb E\left[\left(M^{-1}\sum_{i=0}^{M-1}I_{x+i}\right)Y_h(y,n)\right]\right|
 \leq C_q n\ell_h^{q+1/2} h^{-1/16}\,.
$$
For $s=s_-,s_+$, (YM7) and (YM5) show that
$$
 \left|\mathbb E\left[\left(M^{-1}\sum_{i=0}^{M-1}I_{x+i}^s\right)Y_h(y,n)\right]-\mu_s n\mu\right|
 \leq C_{q,s} n\ell_h^q M^{-1/9}\log^{1/6}(2M)\,.
$$
Both right sides tend to zero. By (YM4) and (YM6) the first mixed moment is squeezed in the limit between $\mu_{s_+}n\mu$ and $\mu_{s_-}n\mu$. Taking the auxiliary directions to $t$ proves (YM2).

## Proof of Corollary 2

**Step 1. Adjacent heights, proved.** By the stopped maximum identity in 05 each $F_x^d(W)$ is square integrable, since it differs by $b_{x+d}$ from a variable having the law of a sum of $h+1$ vertical increments. The same holds for $F_x^d(\tau^d W)$. The two expressions have identical conditional laws given the weights outside row $h$. Also
$$
 Y_{h+1}(m,n)=F_m^0(W)-F_m^n(W),\qquad
 Y_h(m,n)=F_m^0(W)-F_m^n(\tau^n W)\,.
$$
For the latter equality, write the boundary heights at row $h$ relative to $(0,h+1)$. The height at $(j+n,h)$ is the maximum over $i\geq j$ of $\sum_{l=j}^i W_{l+n}+b_{i+n}$ by [08, (S4)](../../main/results/08-sign/proof.md). Concatenating the lower prefix at column $j$ gives the shifted expression. At $h=0$ the boundary is already the starting row. The common change of additive constant cancels.

Multiply the difference by $S(0,m)=F_0^0(W)-F_m^0(W)-m\mu$ and condition on all rows other than $h$. The preceding equality in conditional laws shows that the result in expectation is the summand of (YM3). The terms telescope from $Y_0(m,n)$ to $Y_{H+1}(m,n)$ for any last height $H$. Apply (YM2).

**Step 2. The initial row, proved.** At $h=0$, $F_m^n(\tau^n W)=F_{m+n}^0(W)$. The summand is the sum of the averaged conditional covariance in [08, (S1) and (S3)](../../main/results/08-sign/proof.md) and
$$
 \mathbb E\operatorname{Cov}_W(F_0^0(W)-F_m^0(W),F_m^n(W)-F_m^0(W))\,.
$$
Each individual maximum in this expression has mean conditional variance $k_1(0)\leq C$ by [05, (B1)](../../main/results/05-slab/proof.md), since subtracting the top height leaves a vertical increment with a stationary top input and fresh row. Thus the displayed expression has magnitude at most $4k_1(0)$ by Cauchy–Schwarz. The remaining averaged conditional covariance is bounded below by (S3). No pointwise conditional lower bound is used.

## Remaining estimate

A lower bound $-A(m+n)^\gamma$ on the sum over $h\geq1$ in (YM3) for one $\gamma<1/4$ and all $m,n\geq1$ would give (B4). The argument above gives convergence of that sum. A suitable signed estimate remains open.
