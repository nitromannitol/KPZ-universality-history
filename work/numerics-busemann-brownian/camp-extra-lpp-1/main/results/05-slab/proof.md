# The part of the adjacent covariance generated in a finite slab

Take i.i.d. uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let $L(x,y)$ omit the last weight, $g$ be the shape and $t_*$ be the smallest maximizer on $[0,1]$ of $g(t,1-t)+(t-1/2)^2$. Write $B(x,y)=\lim_z[L(x,z)-L(y,z)]$ in direction $(t_*,1-t_*)$, and $\mu_i=\mathbb E B(0,e_i)$. For $a\in\mathbb Z$, $n\geq1$ write $S(a,n)=B(ae_1,(a+n)e_1)-n\mu_1$. Set
$$
C(m,n)=\mathbb E[S(0,m)S(m,n)]\,.
$$
For each integer $T\geq1$ let $\mathcal F_T$ be the sigma field of weights on rows at least $T$. Define
$$
\begin{aligned}
V_T(x)&=B((x,0),(x,T))-T\mu_2,\qquad
D_T(x)=V_T(x)-\mathbb E[V_T(x)\mid\mathcal F_T],\\
k_T(d)&=\mathbb E[D_T(0)D_T(d)],\\
A_T(a,n)&=\mathbb E[S(a,n)\mid\mathcal F_T],\qquad
C_T(m,n)=\mathbb E[A_T(0,m)A_T(m,n)]\,.
\end{aligned}
$$
All constants below may depend on the law and the chosen direction. A subscript $\epsilon$ also permits dependence on $\epsilon$.

**Theorem 1.** Proved, author claim. There exist $c,C>0$ such that for every $T\geq1$ and all integers $d\geq0$,
$$
c\log(2T)\leq k_T(0)\leq CT,\qquad
0\leq k_T(d)\leq k_T(0)\,.
\tag{B1}
$$
For every $\epsilon>0$ there are $c_\epsilon,C_\epsilon>0$ such that
$$
 k_T(d)\leq C_\epsilon\exp\{-c_\epsilon d^{\epsilon/(6(1+\epsilon))}\}
\qquad (d\geq T^{1+\epsilon})\,.
\tag{B2}
$$
For all integers $m,n,T\geq1$,
$$
 C(m,n)=C_T(m,n)-k_T(0)+k_T(m)+k_T(n)-k_T(m+n)\,.
\tag{B3}
$$

**Corollary 2.** Proved, author claim. For every $0\leq\gamma<1/4$, set $T=\lceil(m+n)^\gamma\rceil$. The existence of $A<\infty$ with
$$
 C(m,n)\geq-A(m+n)^\gamma\qquad(m,n\geq1)
\tag{B4}
$$
is equivalent to the same estimate for $C_T$ with a possibly different constant. For every fixed $\epsilon>0$ there is $T_\epsilon<\infty$ such that
$$
 C(m,n)-C_T(m,n)\leq-\tfrac12 c\log(2T)
\quad\text{if }T\geq T_\epsilon\text{ and }\min(m,n)\geq T^{1+\epsilon}\,.
\tag{B5}
$$

The direction, integrability and run estimates are from [01-moments, Theorem 1 and Corollary 2](../01-moments/proof.md), with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint](https://arxiv.org/pdf/2611.33433v1). The path derivative is the single-start version of [02-variance, (V9) to (V10)](../02-variance/proof.md). The passage representation uses [03-exits, (E6)](../03-exits/proof.md). The target (B4) is the estimate of [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), with the partial review status in [the registry](../../inputs/PROGRESS.md). This proof takes no estimate from R37 or R38.

The fluctuations after conditioning on the rows above the slab enter the block sums only at their endpoints. The middle endpoint contributes its conditional variance with a minus sign. Two endpoints at distance much larger than $T$ have a small mean conditional covariance because the corresponding prefixes can be restricted to disjoint sets of weights. To bound the variance from above we estimate the length of an optimal prefix. For the lower bound we test against independent weights on the first $T$ antidiagonal levels.

## Proof of Theorem 1

**Step 1. Exit moments, proved.** Let $K_T$ be the first column at which a recovering path from zero enters row $T$. Count the level of a vertex $(i,j)$ in the first quadrant as $i+j$. Each such path reaches every higher row almost surely by the finite-run estimate [01, (M1)](../01-moments/proof.md) applied at countably many vertices. For every real $p\geq1$,
$$
\mathbb E K_T^p\leq C_p T^p\,.
\tag{B6}
$$
In fact for integers $u\geq T$,
$$
\mathbb P(K_T\geq u)\leq C T(u+1)\exp\{-c\lfloor u/T\rfloor^{1/6}\}\,.
\tag{B7}
$$
Among the first $u$ horizontal steps there must be a run of length at least $\lfloor u/T\rfloor$ on one of the $T$ slab rows. This gives (B7) by (M1) and a union bound over starts in $[0,u]\times[0,T-1]$. In particular for each fixed $b>0$ the tail for $u\geq T^{1+b}$ is bounded by $C_b\exp(-c_b u^{b/(6(1+b))})$, since $T\leq u^{1/(1+b)}$ and the polynomial factor is absorbed by the exponential.

We also have for $u\geq C_1 T$,
$$
\mathbb P(K_T\geq u)\leq C u^{-1/3}\sqrt{\log(2u)}\,.
\tag{B8}
$$
Use the horizontal version of [01, (M4)](../01-moments/proof.md) with some $\eta>0$. By continuity of $g$ at $(1,0)$ and $g(1,0)=1/2$, choose $C_1\geq1$ such that $g(u,y)\leq(1/2+\eta/2)u$ for $0\leq y<T$ in this range. By [01, (M3)](../01-moments/proof.md), except with probability $C e^{-c u}$ all such $L(0,(u,y))$ are at most $(1/2+\eta)u$. On $\{K_T\geq u\}$ one of these vertices is on the recovering path. By nonnegative increments and recovery this implies
$$
 B(0,ue_1)\leq B(0,(u,y))=L(0,(u,y))\,.
$$
Estimate (M4) proves (B8). Fix $b=1/(6p)$, use (B8) from $C_1T$ to $T^{1+b}$, and (B7) above $T^{1+b}$. The middle range contributes at most $C_p T^{p(1+b)-1/3}\sqrt{\log(2T)}\leq C_p' T^p$ to the moment, by bounding the value there by the upper cutoff and using the probability at the lower cutoff. The last range has uniformly bounded contribution by the stretched exponential. This proves (B6).

**Step 2. The maximum in the slab, proved.** For $r\geq0$ define
$$
G_x(r)=L((x,0),(x+r,T-1))+\omega_{(x+r,T-1)},\quad
H_x(r)=B((x,T),(x+r,T))\,.
$$
By the point-to-point limit $H_x$ is $\mathcal F_T$-measurable. By domination and the first entrance of a recovering path,
$$
 V_T(x)+T\mu_2=\max_{r\geq0}\{G_x(r)-H_x(r)\}\,.
\tag{B9}
$$
The reward includes the last vertex before a vertical step to row $T$, so every weight used in $G_x$ is independent of $\mathcal F_T$. Conditional on the upper rows, this maximum has a unique path almost surely. Any distinct pair of prefixes has different counted vertex sets and a difference containing an independent continuous slab weight with nonzero coefficient. Use the countable union over pairs. Every maximizing path recovers each weight along it by additivity, as the nonnegative excesses sum to zero. The number of slab vertices on the maximizing path from zero is $T+K_T$.

For $d\geq1$ let $V_T^{<d}(x)$ be the value in (B9) restricted to $r<d$, still subtracting $T\mu_2$. This is a function of the fixed boundary and a finite rectangle. It agrees with $V_T(x)$ if the maximizing displacement is less than $d$. Both uncentered values are nonnegative by taking $r=0$, and $V_T(x)+T\mu_2$ has $L^4$ norm at most $T\|B(0,e_2)\|_4$. Therefore
$$
 \|V_T(x)-V_T^{<d}(x)\|_2\leq C T\mathbb P(K_T\geq d)^{1/4}\,.
\tag{B10}
$$

**Step 3. Upper bound and localization, proved.** For independent uniform weights, tensorization of variance bounds the conditional variance in the slab of a Lipschitz function of a finite number of them by the sum of the conditional expectations of its squared partial derivatives. In one variable use $\tfrac12\int_0^1\int_0^1(f(u)-f(v))^2\,du\,dv\leq \int_0^1|f'(s)|^2\,ds$ by Cauchy–Schwarz. The product variance inequality follows by successive conditioning and Jensen's inequality. The derivatives of $V_T^{<d}(0)$ are the indicators of the unique maximizing path, since it is a finite maximum of affine functions. If $K_T<d$, then this path has length $T+K_T$ counted in slab vertices. Otherwise its length is at most $T+d-1\leq T+K_T$. Averaging gives
$$
 \mathbb E\operatorname{Var}(V_T^{<d}(0)\mid\mathcal F_T)
 \leq T+\mathbb E K_T\leq C T\,.
$$
Let $d$ increase using (B10). This proves the upper bound at zero in (B1).

Given the upper rows, the two restricted maxima from any two starts are increasing functions of independent slab weights and hence have nonnegative covariance. For a finite product this follows by successively conditioning and using the nonnegative covariance of two increasing functions of one variable. Take the limit using (B10) to obtain $k_T(d)\geq0$. The upper bound by $k_T(0)$ follows by Cauchy–Schwarz and translation invariance. For $d\geq1$, $V_T^{<d}(0)$ and $V_T(d)$ are conditionally independent given $\mathcal F_T$, since the first uses slab columns $0,\ldots,d-1$ and the second only slab columns at least $d$. Subtract this zero mean conditional covariance, use (B10), Cauchy–Schwarz and $k_T(0)\leq CT$ to obtain
$$
 k_T(d)\leq C T^{3/2}\mathbb P(K_T\geq d)^{1/4}\,.
$$
Estimate (B7) proves (B2).


**Step 4. Lower bound, proved.** For $T\geq2$ test against
$$
 Z_T=\sum_{r=0}^{T-1}\frac{1}{r+1}
       \sum_{i=0}^r(2\omega_{(i,r-i)}-1)\,.
$$
This test is independent of $\mathcal F_T$, has mean zero and has variance $\tfrac13\sum_{r=0}^{T-1}(r+1)^{-1}$. Let $P_r$ be the vertex of the recovering path from zero at level $r$ and put $\phi(u)=u(1-u)$. Integration by parts in one uniform weight, using $-\phi'(u)=2u-1$ and $\phi(0)=\phi(1)=0$, gives
$$
 \mathbb E[D_T(0)Z_T]
 =\sum_{r=0}^{T-1}\frac{\mathbb E\phi(\omega_{P_r})}{r+1}\,.
\tag{B11}
$$
Indeed first use $V_T^{<d}(0)$ with the finite maximum in Step 3. Every path to row $T$ visits each of these levels once below row $T$. Let $d$ increase using (B10) on the left and eventual agreement of the path and boundedness on the right.

For every sufficiently large integer $s$ the expected sum of $\phi(\omega_{P_r})$ over $s\leq r<2s$ is at least $s/2048$. There are at most $(s+1)2^s$ segments of $s$ vertices starting at level $s$ in the quadrant. For a fixed one the probability that at least half its weights are outside $[1/256,255/256]$ is at most $2^s(1/128)^{s/2}$. The product tends to zero, and on the complementary event at least $s/2$ of its weights have $\phi\geq 1/512$, simultaneously for all segments. Thus each sufficiently large dyadic $s$ with $2s\leq T$ gives a fixed positive contribution to (B11). Cauchy–Schwarz now implies $k_T(0)\geq c\log(2T)$ for all sufficiently large $T$. For smaller $T$ the independent initial weight in (B9) gives $k_T(0)\geq1/12$.

**Step 5. Adjacent blocks, proved.** By additivity,
$$
 S(a,n)=V_T(a)-V_T(a+n)+H_a(n)-n\mu_1\,.
$$
The last two terms are measurable in $\mathcal F_T$. Thus the orthogonal residual is $D_T(a)-D_T(a+n)$. Orthogonality to the two predictors and expansion of the product of the residuals prove (B3).

## Proof of Corollary 2

Proved. By (B1) and (B3) the absolute difference of $C$ and $C_T$ is at most $2k_T(0)\leq 2CT$. For the indicated ceiling $T\leq2(m+n)^\gamma$. This gives the equivalence. When both lengths are at least $T^{1+\epsilon}$, (B2) makes $k_T(m)+k_T(n)=o(1)$ uniformly. Use (B1) and (B3) to get (B5).

## What remains

We need a lower bound for the predictor term for some $0\leq\gamma<1/4$ and all $m,n\geq1$,
$$
 \mathbb E[A_T(0,m)A_T(m,n)]\geq-C'(m+n)^\gamma,\qquad
 T=\lceil(m+n)^\gamma\rceil\,.
$$
The top profile in (B9) is shared by the two predictors. Disjointness of truncated slab weights in Step 3 controls the residuals only. The negative term in (B5) shows that simply discarding the residuals would miss a growing term. The near-superadditivity required by R37 and the Brownian limit both remain open.

