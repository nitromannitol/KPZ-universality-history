# Cross covariance at a down-right corner

Let $B$ be the cocycle of [01, Corollary 2](../../results/01-moments/proof.md) for i.i.d. uniform $[0,1]$ weights at the direction in (M2). Put $H_n=B(0,ne_1)$, $V_k=B(0,ke_2)$ and $H^-_m=B(-me_1,0)$. Centered versions are denoted by bars. The target is one finite $A$ and $0\leq\gamma<1/4$ with
$$
\mathbb E[\bar H^-_m\bar H_n]\geq -A(m+n)^\gamma\qquad(m,n\geq 1)\,.
\tag{DC1}
$$
This is [R37, Section 9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) after translation, under the selected law and direction. The estimate is open. All statements below are author claims.

## A conditional expectation

Proved. Let $G_m(k)$ be the maximum weight including both endpoints of a path from $-me_1$ to $-e_1+ke_2$. Let $\mathcal Q$ be the sigma algebra of weights on $\mathbb Z_{\geq0}^2$. Then
$$
H^-_m=\max_{k\geq0}(G_m(k)-V_k),\qquad
\mathbb E[\bar H^-_m\bar H_n]=\mathbb E[\bar H_n\,\Phi_m(V)],\qquad
\Phi_m(v):=\mathbb E_G\sup_{k\geq0}(G_m(k)-v_k)\,.
\tag{DC2}
$$
Here $\mathbb E_G$ acts only on the west strip. The second formula uses finite expectations at the sampled $V$. For deterministic profiles $v$ the supremum and expectation can be extended real.

Proof, proved. Every path entering column zero at $(0,k)$ gives a lower bound on $H^-_m$ by domination and additivity. Starting at $-me_1$ and choosing recovering steps gives equality at its first entrance. Such an entrance exists almost surely. Indeed the estimate (M1) in [01](../../results/01-moments/proof.md) and countable translation exclude infinite vertical runs starting anywhere, and a path staying in those $m$ columns forever would have such a run. The vertical prefixes and $H_n$ are $\mathcal Q$-measurable by the point-to-point limit. The strip is independent of $\mathcal Q$. Conditioning and using the second moments of 01 gives (DC2).

What remains. A lower bound on the second expectation in (DC2) of order $-O((m+n)^\gamma)$ with one fixed $\gamma<1/4$ is missing. The effect of optimization over $k$ is part of that estimate.

## The two strip kernels

Proved. Let $V^-_k=B(-ke_2,0)$ and $\Psi_k$ be the transpose of $\Phi_k$ from (DC2). Then
$$
\operatorname{Cov}(H_m,V_k)=\operatorname{Cov}(\Phi_m(V),\Psi_k(H))\,.
\tag{DC3}
$$
Indeed $H^-_m-V^-_k=B(-me_1,-ke_2)$ has the same law as $H_m-V_k=B(ke_2,me_1)$ by translation. Both pairs also have the same marginal laws. Equating variances of their differences gives equality of covariances. Conditional on $\mathcal Q$ the negative-arm sums $H^-_m$ and $V^-_k$ are independent by (DC2) and its transpose, since the two strips use disjoint fresh weights. Their conditional means depend only on $V$ and $H$, respectively.

The full law of the difference is available here. In particular the characteristic function of $H_m-V_k$ equals the expectation of the product of the west and south conditional characteristic functions at opposite arguments. This does not assert equality of the joint laws of the two pairs.

## A one-sided coupling criterion

Let $\mu_1=\mathbb E H_1>0$. Denote by $\mathbb P^*$ the law with density $H_1/\mu_1$ relative to $\mathbb P$. Couple $V$ in its original law and $V^*$ in its law under $\mathbb P^*$. For integer $r\geq0$ let
$$
 d_k=V_k^*-V_k,\qquad D_r=\sup_{l\geq k\geq r}(d_l-d_k)\,.
$$
This tests only increases of the difference of the two profiles. No bound on its total variation or its decreases is required.

**Proposition 1.** Conditional on the coupling estimate below. Suppose that $a>3/4$ and $C<\infty$ have the following property. For each $r\geq1$ there exists a coupling such that
$$
\mathbb E D_r\leq C r^{-a}\,.
\tag{DC4}
$$
Then (DC1) holds for every $\gamma$ in $(\max(0,1-a),1/4)$. The coupling may vary with $r$.

Proof. Step 1, proved, gives a deterministic comparison of the two strip differences. Use the same west strip for the two profiles and all starts. Write $Z_b(v)=\max_k(G_b(k)-v_k)$ for positive integers $b$ and $Z_0(v)=0$ for $v_0=0$. All maxima at $V,V^*$ exist almost surely by (DC2), independence of the strip and absolute continuity of the tilted profile law. For integers $b>i\geq0$, choose an optimal exit $l$ for $Z_b(V)$ and $k$ for $Z_i(V^*)$, with $k=0$ if $i=0$. Then
$$
[Z_b(V^*)-Z_i(V^*)]-[Z_b(V)-Z_i(V)]\geq -(d_l-d_k)^+\mathbf 1_{\{l\geq k\}}\,.
\tag{DC5}
$$
For $l\geq k$ use the same exits to lower bound $Z_b(V^*)$ and $Z_i(V)$. For $l<k$ we have $i\geq1$. A path from $-be_1$ to $-e_1+le_2$ and one from $-ie_1$ to $-e_1+ke_2$ must meet. On their common columns the first enters the first such column at least as high as the second, and terminates lower. Within each column each path visits an interval of heights, and the exit height of one column is the entrance height of the next. Thus disjointness would preserve the vertical order. Exchange the two optimal tails at a meeting, counting the meeting vertex once on each path. This gives $G_b(k)+G_i(l)\geq G_b(l)+G_i(k)$. Using the exchanged endpoints for $Z_b(V^*)$ and $Z_i(V)$ proves (DC5) in this case.

Step 2, proved, excludes a very early exit for the shorter start. Fix $0<\epsilon<1$, take $i\geq1$ and put $r=\lfloor i^{1-\epsilon}\rfloor$. With $k$ as in Step 1 we have
$$
\mathbb P_{\rm coupling,strip}\{k<r\}\leq C_\epsilon e^{-c_\epsilon i^{\epsilon/10}}\,.
\tag{DC6}
$$
First use an untilted boundary. A maximizing prefix, including its last horizontal step into column zero, recovers the weight on every step by domination, additivity and equality of its weight with the cocycle. If it has $k<r$ vertical steps, then one of at most $r$ horizontal runs has length at least $i/r\geq i^\epsilon$. Its start belongs to $[-i,-1]\times[0,r-1]$. A union bound over at most $i^2$ sites and [01, (M1)](../../results/01-moments/proof.md) with $\alpha=1/10$ gives the asserted bound in the original law, even for the event that some optimal exit is below $r$. Tilting the boundary and keeping the strip independent costs at most $\|H_1\|_2/\mu_1$ times the square root of the original probability by Cauchy–Schwarz. This changes only the constants.

Step 3, proved under (DC4), sums the comparisons. For the specified $r$ and its coupling,
$$
 D_0\leq D_r+V_r^*+V_r\,.
$$
Indeed clip both endpoints of a tested interval up to $r$, and use nonnegativity of increments on each profile for the remainder. All increments on both profiles have $L^2$ norms bounded uniformly in the index by stationarity, Cauchy–Schwarz and the finite fourth moments of 01, so $\|V_r^*+V_r\|_2\leq C' r$. Fix the positive integer $m$ and let $b=m+i$. By (DC5) the expected loss in the comparison costs at most
$$
 \mathbb E D_r+\mathbb E[(V_r^*+V_r)\mathbf1_{\{k<r\}}]
 \leq C r^{-a}+C'_\epsilon r e^{-c'_\epsilon i^{\epsilon/10}}\,.
$$
Translation of the right edge at $ie_1$ to the origin, followed by (DC2), identifies the increment of covariance as
$$
 \operatorname{Cov}(H^-_m,H_{i+1}-H_i)
 =\mu_1\mathbb E\big[Z_b(V^*)-Z_i(V^*)-Z_b(V)+Z_i(V)\big]\,.
\tag{DC7}
$$
Thus for each $i\geq1$ this covariance is bounded below by $-C''_\epsilon i^{-a(1-\epsilon)}$ uniformly in $m$. For $i=0$ use (DC4) at $r=1$ and $\mathbb E D_0\leq \mathbb E D_1+\mathbb E(V_1^*+V_1)$ in (DC5). Given $\gamma$ as stated, choose $\epsilon>0$ so small that $a(1-\epsilon)>1-\gamma$. Summing the bounds from $i=0$ through $n-1$ costs at most $C'''_\gamma n^\gamma$, which implies (DC1).

First gap. Estimate (DC4) is unproved. At an exponential Burke corner the two profiles can be taken equal. At a general corner a coupling obtained by changing weights in a fixed neighborhood has no justification for the size tilt, because $H_1$ depends on the infinite quadrant.
