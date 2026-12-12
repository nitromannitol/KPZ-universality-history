# Natural predictions and a positive Brownian limit

Let the vertex weights on $\mathbb Z^2$ be independent and uniform on $[0,1]$. Let $L(x,y)$ maximize the sums of weights of up-right paths, omitting $y$, and let $g$ be its shape. Set $t_*$ equal to the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ over $[0,1]$. Write $B$ for the point-to-point Busemann limit of $L(x,z)-L(y,z)$ as $z$ tends to infinity in direction $(t_*,1-t_*)$. Define
$$
 I_j=B(je_1,(j+1)e_1),\quad X_j=I_j-\mathbb E I_0,\quad
 S_n=\sum_{j=0}^{n-1}X_j,\quad v(n)=\mathbb E S_n^2\,.
$$
For all lengths use one fixed choice of the two predictors
$$
 b_n^+=\left\|\mathbb E[S_n\mid\sigma(I_j:j<0)]\right\|_2,\qquad
 b_n^-=\left\|\mathbb E\left[\sum_{j=-n}^{-1}X_j\,\middle|\,\sigma(I_j:j\geq0)\right]\right\|_2\,.
$$

## Theorem 1. Conditional on the indicated projective bound

Use the direction, existence, stationarity, ergodicity and second moments from [01, Theorem 1 and Corollary 2](../main/results/01-moments/proof.md), and for the last conclusion use [04, Theorem 1, (P2)](../main/results/04-spread/proof.md). These are author claims in the supplied snapshot. The latter input is precisely
$$
 \limsup_{n\to\infty}v(n)/n^\beta=\infty
 \quad\text{for every }0\leq\beta<2/3\,.
 \tag{PR1}
$$

1. The two conditions
$$
 \sum_{n\geq1}n^{-3/2}b_n<\infty,\qquad
 \sum_{k\geq0}2^{-k/2}b_{2^k}<\infty
 \tag{PR2}
$$
are equivalent. Under either, $v(n)/n\to\sigma_B^2$ for some $0\leq\sigma_B<\infty$ and $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ converges in distribution in $D[0,1]$ with the Skorokhod $J_1$ topology to $\sigma_B W$, where $W$ is standard Brownian motion.
2. Under (PR2) write $w_n=\sqrt{v(n)/n}$ and $R(n)=\sum_{j\geq0}b_{2^j n}/\sqrt{2^j n}$. Then $R(n)$ is finite and $|w_n-\sigma_B|\leq R(n)$ for every integer $n\geq1$. In particular $\sigma_B>0$ holds if and only if $w_{2^k}>R(2^k)$ for at least one $k\geq0$.
3. Suppose that for some $C<\infty$ and $0\leq a<1/3$,
$$
 b_{2^k}\leq C2^{ak}\quad(k\geq0)\,. \tag{PR3}
$$
Then (PR2) holds and $0<\sigma_B<\infty$. For $a>0$,
$$
 |w_n-\sigma_B|\leq
 \frac{C n^{a-1/2}}{(1-2^{-a})(1-2^{a-1/2})}\quad(n\geq1)\,.
 \tag{PR4}
$$
For $a=0$ the bound is $C(1+\lfloor\log_2 n\rfloor)n^{-1/2}/(1-2^{-1/2})$.

This checks [the projective note, Proposition 1, (J1)–(J2)](../main/notes/projective/REPORT.md) with the exact natural fields and records the finite-scale error. The probabilistic theorem used is [Peligrad and Utev, Theorem 1.1, (1)–(2), pp. 1–2 of version 2](https://arxiv.org/pdf/math/0406606v2). No assertion from R37 or R38 is needed. The uniform law has sixth moment $1/7$ and top mass zero. The chosen direction is interior and outside all closed flat edges at the scope of 01, which uses the version 1 differentiability preprint specified there. Its tangent deficit is at least the squared displacement by maximality and differentiation, so it meets the coefficient-one hypothesis of 04.

### Proof

**Step 1. Summability, proved.** Let $Z_i=X_{i-1}$ for $b^+$ and $Z_i=X_{-i}$ for $b^-$. Put $\mathcal F_j=\sigma(Z_i:i\leq j)$ and $A_n=\sum_{i=1}^n Z_i$. Thus $b_n=\|\mathbb E[A_n\mid\mathcal F_0]\|_2$ and $\mathbb E A_n^2=v(n)$. Since $\mathcal F_0\subseteq\mathcal F_m$, the tower property and stationarity give $b_{m+n}\leq b_m+b_n$. Set $b_0=0$. Binary decomposition gives $b_n\leq\sum_{k\leq\lfloor\log_2 n\rfloor} b_{2^k}$. Summing with weights $n^{-3/2}$ and reversing the order bounds the first series by three times the second. Conversely, for $N=2^k$,
$$
 Nb_N\leq\sum_{i=0}^{N-1}(b_i+b_{N-i})\leq 2\sum_{i=1}^N b_i\,.
$$
Multiply by $N^{-3/2}$ and sum over $k$. The sum of $2^{-3k/2}$ over $2^k\geq i$ is at most $i^{-3/2}/(1-2^{-3/2})$, giving the other direction. If a forward convention includes $X_0$ in the predicting field and in $S_n$, stationarity and the triangle inequality bound that norm between $b_{n-1}^+-\|X_0\|_2$ and $b_{n-1}^++\|X_0\|_2$. This gives the same summability condition.

**Step 2. Functional convergence, proved under (PR2) and 01.** The sequence $Z$ is a centered stationary square-integrable factor of the horizontal independent-column shift or its inverse. In particular its invariant sigma field is trivial. In Theorem 1.1 of Peligrad and Utev the predicting field ends at zero and the sum starts at one, as above. Its condition (1) is (PR2). Its convergence and (2) give the functional limit of $A$ and the variance limit with the same deterministic nonnegative variance.

For the reversed choice, $(S_j)_{0\leq j\leq n}$ has the law of $(A_n-A_{n-j})_{0\leq j\leq n}$ by stationarity. Polygonal interpolation intertwines this transformation with $u\mapsto u(1)-u(1-\cdot)$, continuous in uniform norm and preserving Brownian law. The distance of the scaled interpolation from the step function tends to zero in probability, since for each $\epsilon>0$,
$$
 \mathbb P\Big(\max_{1\leq i\leq n}|Z_i|>\epsilon\sqrt n\Big)
 \leq \epsilon^{-2}\mathbb E[Z_1^2\mathbf1_{\{|Z_1|>\epsilon\sqrt n\}}]\longrightarrow0\,.
$$
Convergence in $J_1$ to a continuous function implies uniform convergence, so the transformation gives the asserted functional limit.

**Step 3. Variance error and positivity, proved under the stated inputs.** The first block $A_n$ is $\mathcal F_n$-measurable, and stationarity gives
$$
 |w_{2n}^2-w_n^2|
 =n^{-1}|\mathbb E[A_n(A_{2n}-A_n)]|
 \leq w_n b_n/\sqrt n\,.
$$
When $w_n=0$ also $w_{2n}=0$. Otherwise divide by $w_n+w_{2n}$ to obtain $|w_{2n}-w_n|\leq b_n/\sqrt n$. Under (PR2) telescoping now gives the stated error. Indeed if $n=\sum_{k\in D}2^k$ then $R(n)\leq\sum_{k\in D}\sqrt{2^k/n}\,R(2^k)$ by subadditivity. Each dyadic tail is finite and tends to zero as $k\to\infty$, giving the positive-variance criterion.

Under (PR3) the dyadic series converges. For $a>0$ binary decomposition bounds $b_n$ by $C n^a/(1-2^{-a})$, giving (PR4). For $a=0$ each $2^j n$ has the same number of nonzero binary digits as $n$, giving the other stated error. Zero variance would imply $v(n)=O(n^{2a})$ if $a>0$, or $v(n)=O((1+\log n)^2)$ if $a=0$. Either is impossible by (PR1), choosing $2a<\beta<2/3$. This uses only a subsequence lower bound. $\square$

## Proposition 2. Scope of the exponent, proved

There is a stationary ergodic bounded sequence of nonnegative variables $I_j$ with i.i.d. uniform fractional parts for which (PR1) and (PR2) hold, $b_n^-\asymp n^{1/3}$, and $v(n)/n\to0$. This concerns an abstract process. It does not decide either predictor for LPP.

### Proof

**Step 1. A natural filtration, proved.** Let $U_j$ be i.i.d. uniform on $[0,1]$ for $j\in\mathbb Z$, put $d=1/6$, $c_k=(k+1)^{-d}$ for $k\geq0$, and $p_k=c_{k-1}-c_k$ for $k\geq1$. These positive numbers sum to one. Set
$$
 I_j=1+U_j-\sum_{k\geq1}p_k U_{j+k}\,.
$$
Then $U_j\leq I_j\leq2$, the process is an ergodic factor and $\mathbb E I_j=1$. Conditional on all $U_i$ with $i>j$, the fractional part of $I_j$ is uniform. Descending through a finite interval proves independence of all fractional parts.

In fact $\sigma(I_j:j\geq0)=\sigma(U_j:j\geq0)$ up to completion. For $Z_j=U_j-1/2$ use the shift $S Z_j=Z_{j+1}$ on functions of the uniforms and put $P=\sum_{k\geq1}p_k S^k$. Then $X_j=(1-P)Z_j$. For $j\geq0$, the variable $\sum_{r=0}^{m-1}P^r X_j=Z_j-P^m Z_j$ is measurable in the increment ray. Orthogonality and Parseval give
$$
 \|P^m Z_j\|_2^2=\frac1{12}\int_{-\pi}^\pi
 \left|\sum_{k\geq1}p_ke^{ik\theta}\right|^{2m}\frac{d\theta}{2\pi}\longrightarrow0\,.
$$
Indeed the integrand is bounded by one and tends to zero away from zero since $p_1,p_2>0$. This proves the equality.

**Step 2. Projection and size, proved.** Telescoping the coefficients of $Z_j$ gives
$$
 \sum_{j=-n}^{-1}X_j
 =\sum_{r=0}^{n-1} c_r Z_{-n+r}
 +\sum_{r\geq0}(c_{n+r}-c_r)Z_r\,.
$$
The second sum is exactly the natural reversed prediction. Hence
$$
 12(b_n^-)^2=\sum_{r\geq0}(c_r-c_{n+r})^2,\qquad
 12v(n)=12(b_n^-)^2+\sum_{r=0}^{n-1}c_r^2\,.
$$
For $r<n$, $c_r-c_{n+r}\geq(1-2^{-d})c_r$. For $r\geq n$, the mean value theorem gives $c_r-c_{n+r}\leq dn(r+1)^{-d-1}$. Comparison to integrals gives both sums of order $n^{1-2d}=n^{2/3}$. The claims follow. $\square$

## Open estimate

For the specified LPP law and direction it remains to prove (PR3) or (PR2). The bounded process in Proposition 2 verifies that an argument deducing positive variance from (PR2) and (PR1) alone, even with fresh uniform fractional parts, needs further structure.
