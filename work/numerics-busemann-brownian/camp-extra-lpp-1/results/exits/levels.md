# Moving a block of deleted antidiagonal levels

Let $\omega$ have independent uniform $[0,1]$ coordinates on $\mathbb Z^2$, let $g$ be the shape for last passage with the final weight omitted and let $t$ be the least maximizer of $g(s,1-s)+(s-1/2)^2$. Write $B$ for the Busemann limit in direction $(t,1-t)$, $I_x=B(xe_1,(x+1)e_1)$, $\mu=\mathbb E I_0$ and $S(x,m)=\sum_{i=x}^{x+m-1}(I_i-\mu)$. Let $v(m)=\mathbb E S(0,m)^2$ and $C(m,n)=\mathbb E[S(0,m)S(m,n)]$.

Use coordinates $z(r,j)=(r-j,j)$, so $r$ is the level. Write $W_r(j)=\omega_{z(r,j)}$ and $a_r(j)=B(z(r,j),0)$. For integers $x\leq r$ let $L_{x,r}(j)$ be the maximum weight from $xe_1$ to $z(r,j)$ omitting the last weight, for $0\leq j\leq r-x$. For integers $n\geq1$ define
$$
 Z_r(x,n)=a_x(0)-\max_{0\leq j\leq r-x}\{L_{x,r}(j)+a_{r+n}(j)\}\,.
 \tag{DL1}
$$
The first term is the same maximum with $a_r$ in place of $a_{r+n}$ by recovery. The second deletes levels $r,\ldots,r+n-1$ by making a horizontal displacement $ne_1$ without collecting weights. In particular $Z_x(x,n)=S(x,n)+n\mu$.

For $r\geq m$ and $m,n\geq1$ put $U=W_r$, $V=W_{r+n}$, and write $\mathcal E$ for all weights outside these two levels. Introduce
$$
 \begin{aligned}
 b_j&=B(z(r+n+1,j),z(r+n+1,0)),\\
 G(w)&=\max_{0\leq j\leq r-m}\{L_{m,r}(j)+w(j)+\max(b_j,b_{j+1})\}\,,\\
 F_x(U,V)&=B(xe_1,z(r+n+1,0))\qquad (x=0,m)\,.
 \end{aligned}
$$
In the definition of $F_x$ use the ordinary maximum to level $r+n+1$ with boundary values $b_j$. The remaining arguments of these functions are $\mathcal E$-measurable. Let
$$
 d_x(r;m,n)=\mathbb E\operatorname{Cov}(F_x(U,V),G(U)-G(V)\mid\mathcal E)\,,\qquad
 D(r;m,n)=d_0(r;m,n)-d_m(r;m,n)\,.
$$

**Theorem 1. Proved at author level.** The following statements hold.

1. For every fixed choice of integers $m,n\geq1$, $x,y$, the marks in (DL1) satisfy
$$
 Z_r(y,n)\geq0,\qquad \mathbb E Z_r(y,n)=n\mu,\qquad
 \lim_{r\to\infty}\mathbb E[S(x,m)Z_r(y,n)]=0\,.
 \tag{DL2}
$$
There is a constant $c>0$ depending only on the law and the direction such that for all $T,n\geq1$,
$$
 \frac1T\sum_{r=T}^{2T-1}\operatorname{Var} Z_r(0,n)\geq c\,.
 \tag{DL3}
$$
2. For every $m,n\geq1$ and integer $H\geq m$,
$$
 \begin{aligned}
 C(m,n)&=\sum_{r=m}^{H-1}D(r;m,n)+\mathbb E[S(0,m)Z_H(m,n)]\,,\\
 v(m+n)-v(m)&=\operatorname{Var} Z_H(m,n)+
 2\sum_{r=m}^{H-1}d_0(r;m,n)+2\mathbb E[S(0,m)Z_H(m,n)]\,.
 \end{aligned}
 \tag{DL4}
$$
The series of the $D(r;m,n)$ in increasing height order therefore converges to $C(m,n)$. With $C_1$ a fixed constant, for all $r\geq m$,
$$
 |D(r;m,n)|\leq C_1 \min\{1,m(1+r-m)^{-1/3}\}\,.
 \tag{DL5}
$$
These summands have the signed comparison
$$
 D(r;m,n)=\tfrac12\mathbb E[
 (F_0(U,V)-F_m(U,V)-F_0(V,U)+F_m(V,U))(G(U)-G(V))]\,.
 \tag{DL6}
$$
For every $n$ the first difference in this product is bounded in magnitude by four and $|G(U)-G(V)|\leq1$.

The input on moments and directions is [01, Theorem 1, Corollary 2 and Step 1](../../main/results/01-moments/proof.md), with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). The order argument is that of [07, (O7)](../../main/results/07-variation/proof.md). The explicit power in (DL5) uses [the cubic occupation bound, (TC1)](../triple/sharp.md). With only R31 as recorded in 07, Step 2, the proof gives $(1+r-m)^{-1/4}\log(2+r-m)$ in place of $(1+r-m)^{-1/3}$ in (DL5), with all other conclusions unchanged.

Moving the interval of deleted levels by one position changes the second maximum only by the exchange of the two independent levels $U,V$. This gives a bounded signed expression for each move. The mark is slow to change across nearby starting points by the ordered-exit argument. Its covariance with a single horizontal increment is slow to change across nearby levels as well, because the exchanged levels have no effect on the derivative of the increment once its two paths have met.

## Proof

**Step 1. The moments and an exchange, proved.** The increments $a_r(j)-a_{r+n}(j)$ are nonnegative horizontal sums, so $Z_r(y,n)\geq0$. Subtracting $a_r(0)$ in the first maximum and $a_{r+n}(0)$ in the second gives two variables of the same law, since the terminal differences have the same distribution and are independent of levels below $r$. Hence $\mathbb E Z_r(y,n)=n\mu$. By comparison at the maximizing column in the first maximum, for every $q>3$,
$$
 \|Z_r(y,n)\|_2\leq C_q n\log^q(2+r-y)\,.
 \tag{DL7}
$$
Indeed $Z_r$ is bounded by the largest of $r-y+1$ horizontal block sums of length $n$. Bound this maximum by the sum of $n$ maxima of single increments and apply a union bound with (M1) of 01 at exponent $1/q$. Integrating the resulting tail above a sufficiently large multiple of $\log^q(2+r-y)$ proves (DL7).

At the last step before level $r+n+1$, the path in the second maximum of (DL1) for $x=m$ uses $V_j$ after the skip. In the formula for $Z_{r+1}$ it uses $U_j$ before the skip, with the same two successor values. Consequently
$$
 Z_r(m,n)=F_m(U,V)-G(V),\qquad
 Z_{r+1}(m,n)=F_m(U,V)-G(U)\,.
 \tag{DL8}
$$
Here and below $U_j=U(j)$, $V_j=V(j)$. In particular their difference has conditional mean zero given $\mathcal E$ and magnitude at most one. Exchanging $U,V$ in an ordinary maximum changes each path score by at most two since only two levels are altered.

**Step 2. A bound for the change of a covariance, proved.** Let $x$ be any fixed integer and $r\geq x+1$. If two paths from $xe_1,(x+1)e_1$ have not met by level $r$, then the paths from $xe_1+e_2,(x+1)e_1$ have not met there. Thus their probability of no meeting is at most $C(1+r-x)^{-1/3}$ by (TC1), after enlarging the constant at distance one.

Resample levels $r,r+n$ independently to get an increment $I_x'$. We claim that
$$
 \mathbb E|I_x-I_x'|\leq C(1+r-x)^{-1/3}\,.
 \tag{DL9}
$$
Use the ordinary maximum to level $r+n+1$ at each of the two starts, with all later weights kept fixed. Only finitely many coordinates in the resampled levels are reachable from these starts. At each relevant site choose two independent uniforms $P,Q$ on $[0,2]$, independently across sites. Set the weight at parameter $s\in[0,1]$ equal to $\operatorname{dist}(P+sQ,2\mathbb Z)$. At every $s$ the weights are independent uniforms on $[0,1]$, and the two endpoint fields use independent resampled coordinates because $P$ and $P+Q$ modulo two are independent. The trajectories have speed at most two. The two maxima are Lipschitz functions of $s$ with derivative bounded by four. At almost every $s$ almost surely their maximizers are unique by recovery and the continuous weights at successors, as in (TC5). If the paths have met by level $r$, the two derivatives agree, since they then use the same vertices at both varied levels. Integrate the derivative bound of eight for the difference, using Fubini and the preceding probability estimate. This proves (DL9).

For any integers $x,y$ with $r\geq\max(y,x+1)$, the version of (DL8) from start $y$ gives a bounded conditionally centered difference independent of $I'_x$ given $\mathcal E$. Hence
$$
 |\mathbb E I_x[Z_r(y,n)-Z_{r+1}(y,n)]|
 \leq C(1+r-x)^{-1/3}\,.
 \tag{DL10}
$$
Summing over $x=0,\ldots,m-1$ and using the bound of four on the exchange of $F_0-F_m$ gives (DL5) once (DL6) is observed.

**Step 3. Shifts of the starting point, proved.** For fixed $r$ and a level $l<r$, extend $Z_r$ to starting points $z(l,j)$ by the same maxima, omitting the horizontal start restriction. In the second field replace the future from level $r$ by that from level $r+n$ translated by $-ne_1$. Each of the two terminal profiles has its stationary marginal distribution up to additive constants. The joint input and the lower slab are invariant in increments under translations along the antidiagonal. The two exit maps in the indices $j$ are nondecreasing by planarity and uniqueness.

For $M+1$ consecutive starts on level $l$, the inequality (O7) of 07 applies to these two profiles. Indeed at successive alternating extrema of the difference choose the first maximizer at a high value and the second at a low value. Reversing either pair of consecutive exit indices forces an intersection and interchanging tails would contradict the strict difference. The list of selected indices is strictly increasing and drawn from the two exit ranges. Each map takes an expected $1+Mp_{r-l}$ distinct values, where $p_{s}$ is the probability of nonmeeting by $s$ steps from adjacent antidiagonal starts. Every exit index lies in the interval between the leftmost start and $r-l$ beyond the rightmost start. The input difference at each index is a nonnegative horizontal sum of length $n$.

Truncate each single increment in this sum at $L=C_q\log^q(2+r-l)$. A selected index contributes at most $2nL$ plus twice the sum of the discarded positive parts at that index. Bound the discarded parts by summing over all $M+r-l+1$ possible indices. Divide the resulting variation estimate by $M$ and send $M$ to infinity. With (M1) and (TC1) this gives
$$
 \mathbb E|Z_r(z(l,j),n)-Z_r(z(l,j+1),n)|
 \leq C_q n\log^q(2+r-l)(1+r-l)^{-1/3}\,.
 \tag{DL11}
$$
The same proof gives the second moment bound $C_q n^2\log^{2q}(2+r-l)(1+r-l)^{-1/3}$ for this difference. Indeed each mark at a single start is at most $nL$ plus an error whose second norm is at most $n(r-l+1)\|(I_0-L)^+\|_2$, which can be made at most $C_q n(2+r-l)^{-3}$ by (M1). Truncating each mark at $nL$ bounds the square of the difference of the truncations by $nL$ times the original absolute difference. The discarded errors give the stated bound after adjusting constants.

From a horizontal start $ye_1$ below the terminal level the mark lies between the two marks from its successors. This is the elementary bound for the difference of two maxima with the same two options. Hence for $k\geq1$ and $r\geq y+k+1$, by the triangle inequality and the preceding second moment estimate,
$$
 \|Z_r(y,n)-Z_r(y+k,n)\|_2
 \leq C_q n k\log^q(2+r-y)(1+r-y-k)^{-1/6}\,.
 \tag{DL12}
$$

**Step 4. Removing the distant mark, proved.** By additivity it suffices to treat a single horizontal increment in the limit of (DL2). Fix $x,y,n$ and let $M=\lfloor r^{1/16}\rfloor$ as $r\to\infty$. For $0\leq k<M$, stationarity identifies $\mathbb E[I_{x+k} Z_r(y+k,n)]$ with $\mathbb E[I_x Z_{r-k}(y,n)]$. By (DL10) and (DL12) it follows that
$$
 \mathbb E[I_x Z_r(y,n)]
 =\mathbb E\left[\left(M^{-1}\sum_{k=0}^{M-1}I_{x+k}\right)Z_r(y,n)\right]+o(1)\,.
$$
The two error bounds here are $O(Mr^{-1/3})$ and $O_q(nM\log^q(2+r) r^{-1/6})$. Under the recorded R31 rate the exponents are $1/4$ and $1/8$ with extra logarithms, still sufficient.

Apply the same squeeze as in [(YM6) and (YM7)](mark.md). Namely, at deterministic directions $s_-<t<s_+$ arbitrarily close to $t$ where $f'$ has finite derivative, their corresponding increments satisfy $I_i^{s_+}\leq I_i\leq I_i^{s_-}$ almost surely. The second norms of their centered averages of length $M$ are at most $C_s M^{-1/9}\log^{1/6}(2M)$ by (YM7), and their means tend to $\mu$ as $s_\pm\to t$. Multiply the inequalities by the nonnegative mark. For each fixed auxiliary direction the error from replacing its average by its mean tends to zero by (DL7) and Cauchy–Schwarz. Using $\mathbb E Z_r(y,n)=n\mu$ and taking the auxiliary directions to $t$ gives the assertion.

**Step 5. Variance at the selected level, proved.** At the optimizing vertex on level $r$ of the ordinary maximum in (DL1), increase the weight by $\epsilon$ if it is at most $1-\epsilon$. The first term increases by $\epsilon$ while the deleted maximum uses no weight on the level. To see this with a fixed boundary, use level $r+n$ as reference for both terms. The selected vertex is unchanged, so this map is an injective translation on each event specifying that vertex, and these events have disjoint images. As in [(EV4)](variance.md), twice the probability that $Z_r(0,n)$ lies outside an interval of length less than $\epsilon$ is at least the probability that the selected weight is at most $1-\epsilon$.

Except with probability at most $2^{2T}2^T\epsilon^{T/2}$, every path from zero of length $2T$ has at least $T/2$ weights at most $1-\epsilon$ on levels $T,\ldots,2T-1$. This follows by counting paths and subsets of levels. Fix $\epsilon>0$ sufficiently small to make this failure probability at most $1/2$ for every $T\geq1$. Sum the preceding interval estimate over these levels with the intervals centered at $n\mu$ and of radius $\epsilon/4$. This proves (DL3) with $c=\epsilon^2/128$.

**Step 6. Summation, proved.** By (DL8), multiplying $Z_r(m,n)-Z_{r+1}(m,n)$ by $S(0,m)=F_0-F_m-m\mu$ and taking the expectation gives $D(r;m,n)$, because the difference is centered conditionally on $\mathcal E$. The exchangeability of $U,V$ given $\mathcal E$ gives (DL6). The first line of (DL4) follows by summing. The square expansion in (DL8) gives
$$
 \operatorname{Var}Z_r(m,n)-\operatorname{Var}Z_{r+1}(m,n)=2d_m(r;m,n)
$$
because $G(U)$ and $G(V)$ have the same law. Sum this identity and use $v(m+n)=v(m)+v(n)+2C(m,n)$ and $\operatorname{Var}Z_m(m,n)=v(n)$ for the second line.

## Remaining estimate

The convergence in (DL2) leaves a sum of signed comparisons between two independent levels. The missing lower bound is
$$
 \lim_{H\to\infty}\sum_{r=m}^{H-1}D(r;m,n)\geq -A(m+n)^\gamma
 \qquad (m,n\geq1)
$$
for one $A<\infty$ and one $0\leq\gamma<1/4$. The individual bound (DL5) is not summable in $r$.
