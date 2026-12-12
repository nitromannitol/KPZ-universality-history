# Ordered exits and the variation of predictions

Use independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let $L(x,y)$ omit the last vertex and $g$ denote the shape. Fix the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$ on $[0,1]$. Write $B$ for the point-to-point Busemann limit in direction $(t_*,1-t_*)$. Put
$$
 I_i=B((i,0),(i+1,0)),\quad \mu=\mathbb E I_0,\quad
 S(a,n)=\sum_{j=a}^{a+n-1}(I_j-\mu),\quad v(n)=\mathbb E S(0,n)^2\,.
$$
For integers $T,d\geq1$ let $\mathcal F_T$ consist of the weights on rows at least $T$, and $\mathcal C_d$ of the weights in columns at least $d$, using the sigma fields they generate. Let $p_T$ be the probability that the recovering paths from $(0,0)$ and $(1,0)$ first enter row $T$ at distinct vertices. All constants may depend on the chosen law and direction.

**Theorem 1.** Proved, author claim with the recorded coalescence estimate identified below. For every $T,k\geq1$ and every real $p\geq1$,
$$
 \mathbb E\big|\mathbb E[I_0-I_k\mid\mathcal F_T]\big|^p
 \leq C_p k T^{-1/4}\log^{4p+1}(2T)\,.
\tag{O1}
$$
For every $d\geq2$ and $1\leq k\leq d/2$,
$$
 \mathbb E\big|\mathbb E[I_0-I_k\mid\mathcal C_d]\big|^p
 \leq C_p k d^{-1/4}\log^{4p+5/2}(2d)\,.
\tag{O2}
$$
In particular (O2) holds with conditioning on the natural ray $\sigma(I_i:i\geq d)$. Let $c(d)=\operatorname{Cov}(I_0,I_d)$. Then
$$
 |c(d)-c(d-1)|\leq C d^{-1/4}\log^{21/2}(2d)\qquad(d\geq2)\,.
\tag{O3}
$$

**Theorem 2.** Conditional on the variance hypothesis below. Use two environments sharing every row below $T$ and with independent copies of the rows from $T$ up. Write $I_0,I'_0$ for their first increments. Suppose that for some $C_0<\infty$ and $1<\beta<2$,
$$
 v(n)\leq C_0 n^\beta\qquad(n\geq1)\,.
\tag{O4}
$$
Then for all $T\geq1$,
$$
 \mathbb E|I_0-I'_0|\leq C(C_0,\beta)\,p_T^{1-\beta/2}\,.
\tag{O5}
$$
In particular, under (O4) and the recorded rate for $p_T$,
$$
 \mathbb E|\mathbb E[I_0-\mu\mid\mathcal C_d]|
 \leq C'(C_0,\beta)\big(d^{-1/4}\log^{5/2}(2d)\big)^{1-\beta/2}
 \qquad(d\geq2)\,.
\tag{O6}
$$

The input on the law, direction and tails is [01, Theorem 1 and Corollary 2](../01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf) for differentiability. The localization estimate is [05, (B7) and (B10)](../05-slab/proof.md). For explicit powers of $T,d$ we use the uniform-law statement of R31, Theorem 3, (CE16), at a fixed differentiability direction, as recorded in [the registry, R31](../../inputs/RESULTS.md), [I2, claims 1 and 4](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md) and [the delta check, claim 4](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md). The full R31 report is absent from the snapshot. We state the exact use in Step 2. No bound from R36 is used. The proofs in terms of $p_T$ are independent of that rate.

The new comparison uses a common slab. For two terminal profiles, a difference of output heights can change even if each family of paths coalesces before the terminal row. Instead of comparing at every neighboring pair, take successive extrema of the difference and select one terminal vertex for each. The selected vertices occur in strict spatial order, and the total variation is bounded by increments of the difference of the two inputs over disjoint intervals. When one input is a translate of the other, each endpoint charge involves only the length of the translation. For two independent inputs one can still price all the disjoint intervals by a maximal inequality at each length scale.

## Proof of Theorem 1

**Step 1. A deterministic comparison, proved.** For a fixed realization on rows $0,\ldots,T-1$ put
$$
 G(x,j)=L((x,0),(j,T-1))+\omega_{(j,T-1)}\quad (j\geq x)\,.
$$
Take two real profiles $(a_j),(b_j)$ for which the following maxima are finite and attained at all the starts considered,
$$
 u_x=\max_{j\geq x}(G(x,j)+a_j),\qquad v_x=\max_{j\geq x}(G(x,j)+b_j)\,.
$$
Let $K_a(x),K_b(x)$ be chosen maximizing columns, and put $z_x=u_x-v_x$, $w_j=a_j-b_j$. Fix $M\geq1$. There is a strictly increasing list $j_0<\dots<j_s$ from the union of the ranges of $K_a,K_b$ on $\{0,\ldots,M\}$ such that
$$
 \sum_{x=0}^{M-1}|z_{x+1}-z_x|
 \leq\sum_{i=0}^{s-1}|w_{j_{i+1}}-w_{j_i}|\,.
\tag{O7}
$$
The list may have only one entry.

Indeed, retain the endpoints and the alternating maxima and minima after removing flat stretches and merging consecutive changes of the same sign. If $z$ is constant, take one entry. Otherwise at a high point $x$ choose $j=K_a(x)$, giving $z_x\leq w_j$, and at a low point choose $j=K_b(x)$, giving $z_x\geq w_j$. These choices give the bound on total variation. It remains to check the order.

Suppose $x<y$ and $z_x>z_y$. If $K_a(x)\geq K_b(y)$, then the two maximizing paths must intersect by planarity. In fact on each common row their sets of columns are intervals, and disjointness would preserve their strict starting order to the last row. Swapping the tails after a common vertex gives feasible paths for $v_x,u_y$ with total score $u_x+v_y$, including the two terminal profile terms. Hence $z_x\leq z_y$, a contradiction. Thus $K_a(x)<K_b(y)$. When $z_x<z_y$, exchange $a,b$. This proves (O7).

![Alternating high and low values and their selected columns](order.svg)

Three strictly alternating values of the difference use, in order, the first profile, the second and the first again. If the selected columns were reversed for consecutive starts in this list, swapping tails would contradict the strict difference of values.

**Step 2. Counting the columns, proved.** Let the first top profile be $a_j=B((j,T),(0,T))$, and take the second either from an independent copy of the upper rows, or by setting $b_j=a_{j+k}$ for a fixed positive integer $k$. Each is measurable in its upper rows and independent of the slab. In the translated case the additive normalization at the origin is immaterial. For each profile the output differences $u_x-u_{x+1}$ or $v_x-v_{x+1}$ are the horizontal increments on the bottom in the corresponding environment. The maxima are attained by first entrances and unique almost surely by [05, Step 2](../05-slab/proof.md). Each map is nondecreasing by planarity and uniqueness. Both pairs of inputs are jointly stationary under horizontal translation up to additive constants, so the same is true of the output increments and entrance displacements.

For each map the number of distinct columns from $M+1$ starts is one plus the number of changes in $M$ steps. The count of entries in (O7) thus has expected value at most
$$
 2+2Mp_T\,.
\tag{O8}
$$
Every column used is between $0$ and $M+R$, where $R$ is the maximum of the two first-entrance displacements from $M$. For each fixed $T$, $\sum_{r\geq0}\mathbb P(R\geq r)^{1/2}<\infty$ uniformly in $M$ by (B7) of 05. Only the two marginal entrance laws are needed here.

The exact input from R31 is that for the two starting vertices $(0,0),(-1,1)$ the probability of no common vertex up to step $r$ is at most $C r^{-1/4}\log(2+r)$ for $r\geq1$. The rate is for the two recovering paths in the same environment. For $T\geq2$ our paths either meet at $(1,0)$ or continue from $(0,1)$ and $(1,0)$. A meeting within $T-1$ further steps forces the same first entrance, since if one path has reached the top by then, it has just reached it via vertical steps from $(0,1)$ and the other cannot yet be at height $T$. The paths from the latter pair are a translate of the pair in R31. Bounding the event by the unconditional probability of no such meeting yields
$$
 p_T\leq C T^{-1/4}\log(2T)
\tag{O9}
$$
also for $T=1$ after changing the constant. No rate for an interpolated boundary is required.

**Step 3. Translated profiles, proved.** In the translated case $w_j$ is the sum of the $k$ upper horizontal increments starting at $j$. Denote these increments by $A_i$. They are nonnegative. For $L\geq1$ let $Z_j=\sum_{i=j}^{j+k-1}(A_i-L)^+$. By (O7), each selected endpoint is used at most twice, so
$$
 \sum_{x=0}^{M-1}|z_{x+1}-z_x|
 \leq 2kL(s+1)+2\sum_{j=0}^{M+R} Z_j\,.
$$
On the exceptional range $M<j\leq M+R$, Cauchy–Schwarz bounds the expected sum by $k\|I_0\|_2\sum_{r\geq1}\mathbb P(R\geq r)^{1/2}$, finite uniformly in $M$ at fixed $T,k$. Write $I'_x=v_x-v_{x+1}$. Take expectations, divide by $M$ and send $M$ to infinity. By (O8), stationarity, and [01, (M1)](../01-moments/proof.md) with exponent $1/4$ on the increments,
$$
 \mathbb E|I_0-I'_0|
 \leq 4 k L p_T + 2k\mathbb E (I_0-L)^+
 \leq 4 k L p_T+C k e^{-cL^{1/4}}\,.
\tag{O10}
$$
Here the last bound follows by integrating the tail and reducing $c$ to absorb the polynomial. The common slab is independent of both upper profiles. The conditional means of $I_0$ and $I'_0$ given $\mathcal F_T$ are precisely the conditional means of $I_0$ and $I_k$ in the original field, by translation of the independent slab in the second mean.

Take $L=C_1\log^4(2T)$ with $C_1$ large enough to make the last exponential at most $(2T)^{-2}$. On $\max(I_0,I'_0)\leq L$ we have $|I_0-I'_0|^p\leq L^{p-1}|I_0-I'_0|$. The remaining expectation is at most $2\mathbb E[I_0^p\mathbf1_{\{I_0>L\}}]\leq C_p e^{-c' L^{1/4}}$ with $c'>0$ by (M1). Enlarge $C_1$ for this tail as well. Combining (O9), (O10) and conditional Jensen proves (O1).


**Step 4. Projection to remote columns, proved.** We give the truncation argument also for a single centered increment. Let
$$
 X_i=I_i-\mu,\qquad U_{T,i}=\mathbb E[X_i\mid\mathcal F_T]\,.
$$
For large $d$ choose $T=\lfloor d/(C_2\log^6(2d))\rfloor$ with $C_2$ sufficiently large. For every $0\leq i\leq d/2$,
$$
 \big\|\mathbb E[X_i-U_{T,i}\mid\mathcal C_d]\big\|_1\leq C d^{-3}\,.
\tag{O11}
$$
Indeed, by [05, Step 5](../05-slab/proof.md) the residual equals $D_T(i)-D_T(i+1)$, the difference of the two vertical sums after centering given $\mathcal F_T$. Restrict both first entrances to columns less than $d$ before this centering. Conditional on $\mathcal F_T$, the centered restrictions are functions only of the independent remaining weights in slab columns below $d$. They have conditional mean zero even given $\mathcal C_d$ in addition to $\mathcal F_T$. The error in $L^2$ for each restriction is at most
$$
 C T\big[C T(d+1)\exp\{-c\lfloor(d/3)/T\rfloor^{1/6}\}\big]^{1/4}
$$
by (B7), (B10) of 05 since $d-i-1\geq d/3$ for large $d$. The exponential has an arbitrarily large inverse power of $2d$ by choosing $C_2$ large. This proves (O11).

Use (O1) at $p=1$ and apply conditional Jensen to $U_{T,0}-U_{T,k}$ given $\mathcal C_d$. By (O11) the result is
$$
 \big\|\mathbb E[I_0-I_k\mid\mathcal C_d]\big\|_1\leq C k d^{-1/4}\log^{13/2}(2d)\,.
$$
To pass to $p\geq1$, truncate $I_0,I_k$ at $L=C_3\log^4(2d)$. The conditional expectation of the difference of the truncated variables is bounded by $L$ and its first absolute moment increases by at most $2\mathbb E(I_0-L)^+$. The discarded difference has conditional expectation with $p$th absolute moment at most $2^p\mathbb E[I_0^p\mathbf1_{\{I_0>L\}}]$ by Jensen and stationarity. Taking $C_3$ large as in Step 3 gives (O2), since $13/2+4(p-1)=4p+5/2$. Enlarge $C_p$ at finitely many $d$. The natural tail of increments is contained in $\mathcal C_d$ by the point-to-point limit. Jensen gives the assertion for this tail.

Finally $c(d)-c(d-1)=\mathbb E[(I_0-I_1)I_d]$. Truncate $I_d$ at $L=C_4\log^4(2d)$. Use (O2) at $p=1$ on the truncated part and Cauchy–Schwarz with (M1) on the tail, choosing $C_4$ large enough for error $O(d^{-2})$. This proves (O3).

## Proof of Theorem 2

**Step 1. Maxima of input sums, proved under (O4).** In the case of independent upper profiles the differences $w_j-w_{j+r}$ are differences of two centered sums of length $r$. For each integer $l\geq1$ and every $q\geq0$ put
$$
 Y_{q,l}=2\max_{0\leq r\leq 3l}|w_{ql+r}-w_{ql}|\,.
$$
We have $\|Y_{q,l}\|_2\leq C(C_0,\beta) l^{\beta/2}$. Round $3l$ up to a power of two $L$. Partition the interval of length $L$ into aligned dyadic intervals of length $j$ for each power of two $1\leq j\leq L$. The largest absolute change over those $L/j$ intervals has norm at most $2\sqrt{C_0 L}j^{(\beta-1)/2}$ by summing the squared changes in expectation. Each prefix uses at most one of each length. The sum of these bounds is at most $C(C_0,\beta)L^{\beta/2}$ since $\beta>1$.

**Step 2. Charging disjoint intervals, proved under (O4).** In (O7) clip the selected columns at $M$, allowing repetitions. The error in the resulting bound is at most the total variation of $w$ on $[M,M+R]$, since the intervals being clipped are disjoint except at their ends. Its expectation is bounded uniformly in $M$ for fixed $T$ by the Cauchy–Schwarz estimate in Step 3 of Theorem 1 with the two input increments and the tail of $R$.

Group the nonempty clipped intervals by their lengths in $[l,2l)$ for $l=1,2,4,\ldots$ through $M$. There is at most one left endpoint of such an interval in each $[ql,(q+1)l)$, and the cost of that interval is at most $Y_{q,l}$. Let $N_l$ be the number of these intervals. By (O8),
$$
 \mathbb E N_l\leq\min(2M/l,\,2+2Mp_T)\,.
$$
No independence of the costs and the choice of intervals is needed. By Cauchy–Schwarz over the cells and the randomness the expected cost at this scale divided by $M$ is at most
$$
 M^{-1}\left(\sum_{0\leq q<M/l}\mathbb E Y_{q,l}^2\right)^{1/2}
       (\mathbb E N_l)^{1/2}
 \leq C(C_0,\beta)\min\{l^{\beta/2-1},(p_T+1/M)^{1/2}l^{(\beta-1)/2}\}\,.
$$
The first exponent is negative and the last is positive. Splitting the dyadic sum at $l=(p_T+1/M)^{-1}$ therefore bounds it by $C'(C_0,\beta)(p_T+1/M)^{1-\beta/2}$, also when the split is below one. Let $M$ tend to infinity. Stationarity on the left of (O7) gives (O5).

**Step 3. Prediction, proved under (O4) and the recorded coalescence estimate.** Since $I'_0$ uses independent upper rows and a slab independent of $\mathcal F_T$, one has $\mathbb E[I'_0\mid\mathcal F_T]=\mu$. Hence $\|U_{T,0}\|_1\leq\mathbb E|I_0-I'_0|$. Use (O11) with $i=0$, (O5) and (O9), then enlarge constants at bounded $d$ to obtain (O6).

## What remains

The estimate sought in [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) is
$$
 \mathbb E[S(0,m)S(m,n)]\geq-A(m+n)^\gamma
 \qquad(m,n\geq1)
$$
for some $A<\infty$ and some $0\leq\gamma<1/4$. Neither (O1) nor (O2) estimates the undifferenced prediction with this accuracy. Summing (O3) over $d$ does not even yield a decaying bound on $c(d)$. The hypothesis (O4) is unproved here at the selected $t_*$, and the rate (O6) even with that hypothesis is insufficient for the stated covariance inequality.
