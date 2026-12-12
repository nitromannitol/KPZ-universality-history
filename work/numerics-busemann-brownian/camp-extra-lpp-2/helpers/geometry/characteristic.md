# A two-sided characteristic variance estimate

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let $t$ be the smallest maximizer of $g(u,1-u)+(u-1/2)^2$ and $B$ the point-to-point Busemann limit for $(t,1-t)$. Put
$$
 \rho=\frac{t}{1-t},\qquad \mu_i=\mathbb E B(0,e_i),\qquad
 \bar B(v,w)=B(v,w)-\mu\cdot(w-v),\qquad
 v(n)=\mathbb E\bar B(0,ne_1)^2 .
$$
Use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) including the differentiability input there, the fixed-aperture path bound [the corner note, Theorem 3, (DC12)](../../main/notes/corner/REPORT.md), and [the first-moment estimates, (FM2)](../influence/maximal.md) with its author inputs [the diffusivity note, (AD4)–(AD5)](../../main/notes/diffusivity/REPORT.md). These are used at their recorded scopes.

**Theorem 1.** Author derivation conditional on $v(r)\leq C_0r$ for every integer $r\geq1$ and the indicated inputs. For every $n\geq1$,
$$
 \left\|\bar B(0,(\lfloor\rho n\rfloor,n))\right\|_2
    \leq C n^{1/3}\log^{10/3}(2n). \tag{CH1}
$$
The same holds with the ceiling in the endpoint. Consequently the horizontal and vertical standard deviations at lengths $\lfloor\rho n\rfloor,n$ differ by at most the right side of (CH1). In particular the vertical variance is also at most linear.

The proof uses log-concavity of the distribution function of the ordinary free maximum to control the negative part. For the positive part we give a general argument on signed sums.

## A lemma on stationary sums

**Lemma 2.** Let $(Z_j)_{j\geq1}$ be a stationary square-integrable sequence with $S_n=\sum_{i=1}^n Z_i$ and $\mathbb E|S_n|/n\to0$. Define
$$
 E_n^\pm=n^{-1}\mathbb E[(S_n^\pm)^2],\qquad
 x^\pm=\max(\pm x,0).
$$
Then
$$
 E_n^+\leq 2\sum_{j\geq0}\sqrt{E_{2^j n}^+ E_{2^j n}^-}. \tag{CH2}
$$
Interchanging the signs gives the other version. In particular, if $E_n^+\leq C\log^b(2n)$ and $E_n^-\leq C n^{-\delta}\log^a(2n)$ for $a,b\geq0$, $\delta>0$, then $E_n^+\leq C' n^{-\delta}\log^a(2n)$ as well.

**Proof.** Fix $n$ and take $2^L$ consecutive blocks of length $n$. At each leaf of their dyadic tree place a nonnegative number equal to the positive part of that block sum. For every node keep a vector of numbers on its leaves, all nonnegative, dominated coordinatewise by the initial leaf values, and with sum equal to the positive part of that node's signed block sum.

For the induction let $x,y$ be the signed sums of the children. Concatenate the two vectors and reduce their coordinates until their sum is $(x+y)^+$. This is possible since the available sum is $x^++y^+$. No reduction is necessary unless the signs differ. When $x>0>y$, at most $y^-$ is removed and every coordinate before removal is at most $x^+$. Since $a^2-(a-d)^2\leq2ad$ for $0\leq d\leq a$, the total decrease in the sum of squares at this node is at most
$$
 2(x^+y^-+y^+x^-).
$$
This includes the other sign ordering. The choices may for instance be made by removing from left to right.

For a node with children of length $r$ the expected decrease is therefore at most $4r\sqrt{E_r^+E_r^-}$ by Cauchy–Schwarz and stationarity. Divide by the total length $2^L n$ and sum over the $2^L n/(2r)$ such nodes. This gives the summand of (CH2) for $r=2^j n$, $0\leq j<L$.

For any $M>0$ the final squared sum at the root divided by $2^Ln$ has expectation at most
$$
 M\,\frac{\mathbb E|S_{2^Ln}|}{2^L n}
 +\frac1n\mathbb E[(S_n^+)^2\mathbf1_{\{S_n^+>M\}}].
$$
Indeed each final coordinate is at most its initial value and the total of the final coordinates is $S_{2^Ln}^+$. Let $L\to\infty$ and then $M\to\infty$. The normalized initial expected squared sum is $E_n^+$, proving (CH2).

The assumed upper bounds first give $E_n^+\leq C' n^{-\delta/2}\log^{(a+b)/2}(2n)$ by geometric summation. Hence $M_n=\sup_{r\geq n} E_r^+$ is finite. Using (CH2) for each $r\geq n$ gives
$$
 M_n\leq C''\sqrt{M_n}\, n^{-\delta/2}\log^{a/2}(2n).
$$
Squaring after division, or taking $M_n=0$, proves the last assertion. $\square$

## Proof of Theorem 1

**Step 1. Preliminary estimates.** Write $L_n=\log(2n)$, $k_n=\lfloor \rho n\rfloor$ and $H_n=\bar B(0,(k_n,n))$. For any row $y$, base column $a$ and $w\geq1$ put
$$
 M_w(a,y)=\max_{|i-a|\leq w}|\bar B((a,y),(i,y))|.
$$
The assumed variance bound gives
$$
 \|M_w(a,y)\|_2\leq C\sqrt{w}\log(2w). \tag{CH3}
$$
For the right half, pad the interval to dyadic length between $w$ and $2w$. Each prefix decomposes into at most one aligned dyadic interval at each length. At any fixed length $r$ the maximum of the absolute sums has squared expectation at most the sum of their second moments, at most $2 C_0 w$. Sum the norms over the lengths. The left half is identical by reversing the order of the summation and using stationarity for its interval variances.

For a path from $0$ reaching row $n$ for the first time at $(k,n)$, call its centered score the sum of its weights before that entrance minus $\mu_1 k+\mu_2 n$. Let $R_n(k)$ be the maximum of this score and $K_n$ the entrance column of the path following recovering steps. Recovery gives
$$
 H_n=R_n(K_n)-\bar B((k_n,n),(K_n,n)). \tag{CH4}
$$
Here the maximum for fixed $k$ is a passage to $(k,n-1)$ including both endpoints. By (FM2) and the accompanying estimate of the characteristic first moment,
$$
 \mathbb E|H_n|\leq C n^{1/3} L_n^{10/3}. \tag{CH5}
$$

We also have the initial upper estimate
$$
 \|H_n^+\|_2\leq C\sqrt n\, L_n. \tag{CH6}
$$
Indeed $K_n>C_1 n$ has probability at most $C_A n^{-A}$ for each $A$ by (DC12) at a deterministic level exceeding $2n/(1-t)$, with $C_1$ sufficiently large. The fourth moment norm of $H_n$ is $O(n)$ by 01 and additivity, so that event costs a bounded amount in $L^2$. On its complement the horizontal term in (CH4) is bounded using (CH3) with $w=O(n)$. For the scores, the upper deviation bound (M3) of 01 gives
$$
 \mathbb P(R_n(k)>u)\leq C\exp(-c u^2/n),\qquad
 0\leq k\leq C_1 n,\quad u\geq C .
$$
In fact the extra endpoint weight is at most one and $g(k,n-1)\leq\mu_1k+\mu_2(n-1)$ by the supporting tangent. The point-to-point passage omitting that endpoint has expectation at most its shape by superadditivity. A union bound and integration give $O(\sqrt{n L_n})$ for the $L^2$ norm of the positive part of the maximum. This proves (CH6).

**Step 2. A negative moment from the distribution function.** Write $U_n=\max_{k\geq0}R_n(k)$ and choose an ordinary maximizing column $J_n$ by the first such column. This uses only weights strictly below row $n$. The estimates (FM2) include
$$
 \mathbb E|U_n|\leq C n^{1/3} L_n^{10/3},\qquad
 \mathbb E|J_n-\rho n|\leq C n^{2/3} L_n^{5/3}.
$$
In particular these variables are finite almost surely. The distribution function $F(u)=\mathbb P(U_n\leq u)$ is log-concave. Indeed first cap $k$ at a finite integer. The sublevel set is an intersection of half-spaces in the weights and $u$, since all path scores are affine. Restricting the weights to their unit cube still gives a convex set. Integrating out a weight preserves log-concavity, as follows. At two parameter values take the sections $f_0,f_1$ in that variable with positive integrals $c_0,c_1$. Map quantiles of $f_0/c_0$ to corresponding quantiles of $f_1/c_1$ by the increasing function $S$. On the interiors of the support intervals the densities are positive and continuous and $S'=f_0 c_1/(c_0 f_1(S))$. At interpolated parameters with proportion $\theta\in(0,1)$ the section at $(1-\theta)x+\theta S(x)$ is at least $f_0(x)^{1-\theta}f_1(S(x))^\theta$. The derivative of this change of variable is at least $(S')^\theta$ by weighted arithmetic-geometric mean. Integration gives a lower bound $c_0^{1-\theta}c_1^\theta$. When either integral is zero the claim is immediate. Iteration proves log-concavity for the finite maximum, and the pointwise limit of these distribution functions as the cap increases gives the claim. This is the same section argument as in [the comparison in the exit count, Step 3](../influence/weighted.md).

Set $M=4\mathbb E|U_n|$. If $M>0$ then $F(-M)\leq1/4$ and $F(M)\geq3/4$. Concavity of $\log F$ implies $F(-(2j+1)M)\leq 3^{-j}/4$ for $j\geq0$, also valid if $F(-M)=0$. Thus $\|U_n^-\|_2\leq C\mathbb E|U_n|$, with $M=0$ immediate. By domination,
$$
 H_n\geq U_n-\bar B((k_n,n),(J_n,n)).
$$
Conditional on $J_n$, the second term on the right has second moment $v(|J_n-k_n|)$ by independence of the upper rows and translation, using $v(0)=0$. Hence
$$
 \|H_n^-\|_2\leq C\left(\mathbb E|U_n|+\sqrt{\mathbb E|J_n-k_n|}\right)
 \leq C n^{1/3}L_n^{10/3}. \tag{CH7}
$$

**Step 3. Returning to both signs.** Take an independent uniform variable $U$ on $[0,1)$ and $z_j=(\lfloor \rho j+U\rfloor,j)$ for every integer $j$. Then $Z_j=\bar B(z_{j-1},z_j)$ is a stationary sequence. For a shift by $l$ the new intercept is the fractional part of $U+\rho l$, still uniform, and conditional on $U$ the translated environment by $z_l$ has its original law. The sum to $n$ differs from $H_n$ by at most one centered horizontal edge in $L^2$ and hence has the same bounds (CH5)–(CH7) after increasing constants. In particular its mean absolute value divided by $n$ tends to zero. Lemma 2 applies with $a=20/3$, $b=2$, $\delta=1/3$, giving the same bound as (CH7) for the positive part. A single horizontal edge takes us back to either deterministic endpoint. This proves (CH1).

Finally $\bar B((-k_n,0),(0,n))$ has the same law as $H_n$ and is the sum of centered horizontal and vertical blocks with respective lengths $k_n,n$. The reverse triangle inequality proves the standard deviation comparison. $\square$

## Relevance to the natural predictor

For $\mathcal H=\sigma(B((i,0),(i+1,0)):i\geq0)$ put $h_m=\mathbb E[\bar B((-m,0),0)\mid\mathcal H]$ and $j_n=\mathbb E[\bar B(0,(0,n))\mid\mathcal H]$. Projection contracts in $L^2$, so at this scope
$$
 \|h_{\lfloor\rho n\rfloor}+j_n\|_2\leq C n^{1/3}\log^{10/3}(2n).
$$
This comparison leaves the common leading term open. The hypothesis $v(n)\leq C_0n$ has not been proved here.
