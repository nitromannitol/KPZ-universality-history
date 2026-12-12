# Transferring predictor powers between two paths

Use the selected uniform model, $b_n^-=\|G(n,0)\|_2$ and $G(i,l)$ of [correctors](correctors.md). The same conditioning ray is used for
$$
 b_n^\square=\|G(n,n)\|_2.
$$
The signed antidiagonal predictor $b_n^{A,-}$ of [Theorem 6](antidiagonal.md) is at most $b_n^\square$ by [Proposition 23, Step 2](paths.md). In this comparison the antidiagonal predictor conditions on just its future signed increments. The square symbol here indicates a deterministic NW displacement with two equal components observed from the horizontal ray.

## Lemma 29. Weak maximal moments

Author claim. Along the horizontal line in either orientation, or the antidiagonal in either orientation, suppose the dyadic natural predictor satisfies $b_{2^k}\leq C 2^{k a}$ for some $0\leq a<1/2$. Set $p=4(1-a)$. Then the maximum of absolute centered partial sums through length $n$ on that line, in either spatial direction, has weak $p$ norm at most $C_a\sqrt n$.

**Proof.** Use the orientation in which the prediction of the next block is given the preceding natural observations. Write $Y_i$ for the increments, $\mathcal G_i=\sigma(Y_j:j<i)$, $Y(j,h)=\sum_{r=j}^{j+h-1}Y_r$, $C(j,h)=\mathbb E[Y(j,h)\mid\mathcal G_j]$. For each $r>p$ and dyadic $h$,
$$
 \|C(j,h)\|_2\leq C h^a,\qquad
 \mathbb E|C(j,h)|^r\leq C_r h^{r-2+2a}.
 \tag{W8}
$$
Indeed on $|C|\leq2h$ use the second moment. On the complement the absolute predictor is bounded by twice the conditional expectation of $|Y(j,h)|\mathbf1_{\{|Y(j,h)|>h\}}$. Its $r$th moment is bounded uniformly by Jensen, [09, (L1)](../../results/09-labels/proof.md), the corresponding antidiagonal estimate (E4) of [Theorem 14](envelope.md) and the linear norm bound from unit moments.

Take $n$ a power of two. Decompose $Y(0,n)$ as in [Theorem 6, Step 4](antidiagonal.md), using the sums of the differences
$$
 C(2ih,h)+C((2i+1)h,h)-C(2ih,2h)
$$
at each dyadic $1\leq h<n$, the sum of $Y_i-C(i,1)$ and the last $C(0,n)$. Each difference sum is a martingale sum over $i$ in the corresponding dyadic block filtration. Its second norm and $r$-norm are bounded respectively by
$$
 C\sqrt n\,h^{a-1/2},\qquad
 C_r\sqrt n\, h^{1/2-2(1-a)/r}
$$
by (W8) and the martingale estimate proved in Theorem 6. The additional first and last terms satisfy the same bounds with $h=1,n$ respectively.

For $x\geq\sqrt n$ take $h_0=x^2/n$. The sum of the terms at $h\geq h_0$ has second norm at most $C\sqrt n\,h_0^{a-1/2}$ by geometric summation. The smaller terms have $r$-norm at most $C_r\sqrt n\,h_0^{1/2-p/(2r)}$ since $r>p$. Markov's inequality at $x/2$ on each group gives
$$
 \mathbb P\{|Y(0,n)|>x\}\leq C_a(\sqrt n/x)^p .
$$
For the maximum, round up to dyadic $N<2n$ and use the aligned intervals of each dyadic length $h\leq N$. Their maximum absolute sum has weak $p$ norm at most $C_a (N/h)^{1/p}\sqrt h$ by a union bound. These norms sum to at most $C'_a\sqrt N$ since $p>2$. For clarity, summing weak norms costs one factor $p/(p-1)$ for the entire sum. On any event of probability $q>0$, integrating the lesser of $q$ and the weak tail bounds each integral of the absolute value by $[p/(p-1)] q^{1-1/p}$ times its weak norm. Apply this to the event that the sum of the absolute values exceeds a fixed threshold. A prefix uses at most one interval of each length, proving the bound for the maximum. By stationarity the opposite direction uses the same single-interval estimates, proving the lemma. $\square$

## Theorem 30. Powers for the two deterministic endpoints

Author claim using [Theorem 28](quadratic.md) at its stated scope. Suppose that for some $0\leq a<1/2$ either $b_{2^k}^-$ or $b_{2^k}^\square$ is bounded by $C 2^{ka}$ for all $k$. Then at every positive integer $n$ both predictors are bounded by $C' T_a(n)$ with
$$
 T_a(n)=
 \begin{cases}
 n^{1/3}, &a<1/3,\\
 n^{1/3}\sqrt{\log(2+n)}, &a=1/3,\\
 n^a, &1/3<a<1/2.
 \end{cases}
 \tag{W9}
$$
Thus for $1/3<a<1/2$ the two dyadic estimates are equivalent. Either hypothesis of this theorem implies a horizontal Brownian functional limit, positive at $a\leq1/3$ by [Corollary 15](envelope.md) using the *original* predictor estimate before (W9).

**Step 1. Profile bounds, proved conditionally.** The dyadic estimate extends to all lengths by subadditivity and binary expansion, with exponent unchanged for $a>0$ and upper bound $C\log(2+n)$ when $a=0$. For the square predictor use $G(i+j,i+j)=G(i,i)+(PR)^iG(j,j)$ by (G5). Put $p=\min\{3,4(1-a)\}$. The horizontal hypothesis gives $\|M_n\|_{p,\infty}\leq C\sqrt n$ by Lemma 29, for $M_n$ as in Theorem 27.

Under the other hypothesis, domination of the signed antidiagonal natural predictor by the square predictor and Lemma 29 give the same weak maximal estimate on the antidiagonal. Use the ordinary tilted maximum $U_N(x)$ and the stationary characteristic $H_N(x)$ in the *antidiagonal notation* (A4). They differ in absolute value by at most the antidiagonal maximum on the terminal profile through distance $N$. Hence $|\mathbb E U_N(x)|\leq C\sqrt N$, since $H_N(x)$ is centered. The bounded differences estimate in Step 5 of Theorem 6 gives all centered ordinary $r$-norms at most $C_r\sqrt N$, so $\|H_N(x)\|_{p,\infty}\leq C\sqrt N$. Apply (A9) at $m=N$ to give the same bound on each horizontal sum. The last dyadic maximum argument in Lemma 29 gives $\|M_n\|_{p,\infty}\leq C\sqrt n$ on the horizontal line too.

**Step 2. Characteristic errors, proved conditionally.** Return to the horizontal slab notation of Theorem 27 and put $z_m=\lfloor\rho m\rfloor$. Both hypotheses now give by (Q1)
$$
 \|B^c((0,0),(z_m,m))\|_{\gamma,\infty}\leq C m^{1/3},
 \qquad \gamma=3p/4.
$$
For this centered increment, denoted here by $V_m$, the contribution of $|V_m|>C_0m$ to every fixed moment is bounded uniformly. Split the increment along the two axes, use (L1) at fixed relative tolerance for the two lengths comparable to $m$, and apply Cauchy–Schwarz with the doubled moments bounded by unit moments. Integrating the weak tail up to $C_0m$ gives
$$
 \|V_m\|_2\leq C T_a(m).
$$
Indeed $\gamma>2$ at $a<1/3$, $\gamma=2$ at $a=1/3$, and $\gamma=3(1-a)$ at $a>1/3$, where the truncated second moment is $O(m^{2-2\gamma/3})$.

**Step 3. Projection, proved conditionally.** At $m=n$ additivity and projection give
$$
 b_n^\square\leq b_{n+z_n}^-+\|V_n\|_2.
$$
The characteristic increment is translated to start at $(-(n+z_n),0)$ and ends at $(-n,n)$. Conversely for $m=\lceil(1-t)n\rceil$ we have $|m+z_m-n|\leq C_t$. Start the characteristic at $(-n,0)$ and adjust its endpoint to $(-m,m)$ by at most $C_t$ horizontal increments. Thus
$$
 b_n^-\leq b_m^\square+\|V_m\|_2+C_t'.
$$
The bounds from Steps 1 and 2 prove (W9). The Brownian assertions follow from [Proposition 1](REPORT.md) and [Theorem 6](antidiagonal.md) with the cited endpoint improvement. $\square$

## Open issue

The source of the logarithm in (W9) is integration of a weak second moment at the characteristic displacement. No estimate on either of the two input predictors at a power less than $1/2$ is established here.
