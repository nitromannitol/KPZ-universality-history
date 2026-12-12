# Variance and one-sided change of slope

Use the field and shape in [Proposition 1](REPORT.md), so that $f$ is differentiable on $(0,1)$ by [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). For deterministic $0<t<1$, put $\xi(t)=(t,1-t)$, $\mu=\nabla g(\xi(t))$, $\rho=t/(1-t)$ and
$$
 S_k^t=B^t(0,ke_1)-k\mu_1,\qquad v_t(k)=\mathbb E(S_k^t)^2,\qquad
 b_t(h)=\min\{f'(t-h)-f'(t),f'(t)-f'(t+h)\}
$$
for integers $k$ and $0<h<\min(t,1-t)$. Here $B^t$ is the point-to-point limit in direction $\xi(t)$. In this note $d\in(0,1/2)$ and $t\in[d,1-d]$. The moment bounds in [01, (M1)](../../results/01-moments/proof.md) are uniform there. No simultaneous assertion over all directions is needed.

**Theorem 2.** Author proof pending the lead's check. Let $1\leq \beta<\sqrt 2$ and $C_0<\infty$. There are $C<\infty$ and $h_0>0$ depending only on $d,\beta,C_0$ such that if $v_t(n)\leq C_0 n^\beta$ for every positive integer $n$, then
$$
 b_t(h)\leq C h^{(2-\beta^2)/(2\beta)}\log^{3\beta-1/2}(2/h)
 \qquad(0<h\leq h_0)\,.
 \tag{MC1}
$$
The direction $t$ need not have a lower curvature bound. In particular at the fixed $t_*$, failure of (MC1) at $\beta=1$ with every constant implies $\limsup_{n\to\infty} v_{t_*}(n)/n=\infty$.

For $\beta=1$ with lower quadratic contact the bound is [AD3, Proposition 1](../diffusivity/REPORT.md). We use the tilted comparison in that proof and change the last quantile in the estimate of the ordinary maximum. This also makes the estimate uniform for all interior $t$ in the indicated compact interval.

## Proof of Theorem 2

**Step 1. Uniform bounds on a slab, author proof.** Use [03, Steps 1 and 2](../../results/03-exits/proof.md) with height $T\geq 1$. Let $R(k)$ be the weight of the best path from $0$ to $(k,T)$ ending vertically and omitting the last vertex, minus $\mu_1 k+\mu_2 T$. Set $U=\max_{k\geq 0}R(k)$ with maximizing column $J$. Put $k_0=\lfloor\rho T\rfloor$, $F(k)=B^t((k_0,T),(k,T))-\mu_1(k-k_0)$ and $H=\max_{k\geq0}(R(k)-F(k))$ with maximizing column $K$. Each maximum over $k$ is over nonnegative integers. The top profile $F$ is independent of the slab by the point-to-point limit. Recovery and additivity identify $H=B^t(0,(k_0,T))-\mu_1 k_0-\mu_2T$ and $K$ with the first entrance at row $T$. Write
$$
 \Delta_T(k)=\mu_1 k+\mu_2 T-g(k,T),\quad
 Y=1+\mathbb E|K-\rho T|+\mathbb E|J-\rho T|,\quad
 Z=\mathbb E|F(K)|,\quad D=1+Z+\mathbb E|U|\,.
$$
Here $\Delta_T$ is defined for all real $k\geq0$. The mean vector is continuous and bounded on the compact interval and both components exceed $1/2$ by a common positive amount. This follows by the strict supporting-line inequality from [Proposition 1, Step 1](REPORT.md) and continuity. Consequently there are $c_d>0$ and $C_d<\infty$ such that $\Delta_T(k)\geq c_d(k+T)$ when $k\geq C_d T$, by continuity of $g$ at $e_1$. These constants replace the sole use of quadratic curvature in 03, Steps 1 and 2. In particular by (M3) there is an exponential tail for $J$ above a sufficiently large multiple of $T$. The same bound holds for maximizers after adding $\pm\lambda(k-\rho T)$ to $R(k)$, uniformly for $0<\lambda<c_d/2$ after increasing the multiple if necessary.

By [05, Step 1, (B6) to (B8)](../../results/05-slab/proof.md), $\mathbb E K^p\leq C(d,p) T^p$ for every real $p\geq1$. That proof chooses its auxiliary directions only in terms of $d$ in (M4), so the bound is uniform. We have
$$
 Y\leq C_d T,\qquad \mathbb E U^2\leq C_d T\log(2T)\,.
 \tag{MC2}
$$
For the upper tail of $U$, use nonnegativity of the deficit and (M3) over $k\leq C_d'T$, with the exponential tail of $J$ beyond this range. More explicitly, the squared positive part of the restricted maximum has integral at most $C T\log(2T)$ by integrating $\min(1,C T e^{-c x^2/T})$ against $2x\,dx$. On $J>C_d'T$ the maximum is at most $J+T$, whose second moment on that event is uniformly bounded. For the negative tail use $U\geq R(k_0)$. The shape at $(k_0,T-1)$ is within a bounded distance of $\mu_1 k_0+\mu_2 T$ by homogeneity and local Lipschitz continuity of $g$ in the interior for sufficiently large $T$. The lower estimate in (M3) and its concentration inequality give (MC2).

The independent-slab inequality (E5) and the stationary comparison (E8) of 03 now apply. In particular $|\mathbb E U|\leq Z$, $\mathbb E|U-H|\leq 2Z$, and $\mathbb E|R(K)|\leq D$.

**Step 2. Controlling the ordinary width, author proof.** Put $L=\log(2T)$. By dyadic subdivision and the variance hypothesis,
$$
 \left\|\max_{|i|\leq l}|S_i^t|\right\|_2\leq C(d,\beta,C_0) l^{\beta/2}\log(2l)
 \qquad (l\geq 1)\,.
 \tag{MC3}
$$
Indeed at length $q$ among dyadic intervals of a dyadic rounding of $l$ there are at most $2l/q$ intervals. The squared maximum of their sums is bounded by the sum of the squares and a prefix uses at most one at each length. The same reasoning applies to negative indices.

Fix $D_0=C_d' T L^6$ with sufficiently large $C_d'$. On $|K-\rho T|>D_0$, Cauchy–Schwarz and [05, (B7)](../../results/05-slab/proof.md) give $\mathbb E[|F(K)|\mathbf1_{\{|K-\rho T|>D_0\}}]\leq C_d$. In detail, (MC3) at radius $2l+1$ controls the cost on $l<|K-\rho T|\leq2l$, $l=2^jD_0$. The probability there is at most $C T(l+1)\exp(-c(l/T)^{1/6})$. Increasing $C_d'$ makes the sum over $j\geq0$ of the norm times the square root of the probability bounded because $(l/T)^{1/6}=2^{j/6}(C_d')^{1/6} L$. On the dyadic annuli below $D_0$ use their actual probabilities $p_l$. Their contribution is at most
$$
 C L\sum_l l^{(\beta-1)/2}\sqrt{lp_l}
 \leq C L^{3/2} D_0^{(\beta-1)/2}\sqrt Y\,,
$$
by $\sum_l lp_l\leq Y$ and Cauchy–Schwarz. The bounded central interval costs a constant. Thus $Z\leq C\sqrt Y T^{(\beta-1)/2}L^{3\beta-3/2}$.

For $0<p\leq1/2$ let $w(p)=Q(1-p)-Q(p)$ for the lower quantiles of $U$. By the two disjoint occurrence comparisons in [04, Step 2, from (P10) to the inequality for the quantile width](../../results/04-spread/proof.md),
$$
 p\{w(3p/4)-w(p)\}
 \leq C Z+C p^{(1-\beta)/2}Y^{\beta/2}\,.
$$
Indeed the comparison distance is $\lceil32Y/p\rceil$, the probability of equal terminal columns is at most $2Y/\lceil32Y/p\rceil$, and the error for the translated stationary values on either disagreement event is bounded by $2\sqrt{p v_t(\lceil32Y/p\rceil)}$. These steps use neither an upper bound of one on $\beta$ nor (P1).

Set $p_j=(3/4)^j/2$ and stop at the first $p_j\leq Y/T$. The unestimated integral of $w$ below $p_j$ is bounded by $2\sqrt{p_j\mathbb E U^2}\leq C\sqrt{YL}$, including when $j=0$. In the other terms $p_i>Y/T$, so $p_i^{(1-\beta)/2}Y^{\beta/2}\leq \sqrt Y T^{(\beta-1)/2}$. As in 04, the integral above $p_j$ is bounded by the sum of the preceding width inequalities, with at most $C L$ terms. Since $\int_0^{1/2} w=\mathbb E|U-Q(1/2)|$ and $|\mathbb E U|\leq Z$, this proves
$$
 D\leq C\sqrt Y T^{(\beta-1)/2}L^{3\beta-1/2}\,.
 \tag{MC4}
$$

**Step 3. Applying the two tilts, author proof.** If $b=b_t(h)>0$, then the two supporting lines at $t\pm h$ give
$$
 \Delta_T(k)\geq \tfrac12(1-t)b|k-\rho T|-b h(1+\rho)T
 \qquad(k\geq0)
$$
for small $h$ as in [AD3, Step 4](../diffusivity/REPORT.md). By uniform continuity of $f'$ on $[d/2,1-d/2]$, $\lambda=\tfrac12(1-t)b<c_d/2$ for $h$ sufficiently small uniformly in $t$. Hence (AD4) in that proof gives $Y\leq 1+C_d(D/b+hT)$. The proof of (AD4) only uses (E5), integrability of the two tilted maxima and positive association of the ordinary slab weights, all valid here by Step 1. Substitute (MC4) and absorb half of $Y$ to obtain
$$
 Y\leq C\{1+b^{-2} T^{\beta-1}\log^{6\beta-1}(2T)+hT\}\,.
 \tag{MC5}
$$

For every sufficiently large integer $T$, some $m\in[T,2T]$ has $Y_m\geq c T^{1/(1+\beta)}$, where $Y_m$ denotes $Y$ at height $m$. To verify this use the path test of [04, Step 4, proof of (P16)](../../results/04-spread/proof.md) with $N=\lfloor c_4T^{1/(1+\beta)}\rfloor$. The sole growth input from 04, (P13), for the test is $\mathbb E K_{2T+1}\leq C T$, now available from Step 1. The path count, the test against the centered weights, and the bound $v_t(N)\geq c T/N$ if all exits are concentrated apply uniformly in $t$ with constants depending on $d$. Choosing $c_4$ small enough contradicts $v_t(N)\leq C_0 N^\beta$. Thus for some such $m$ two intervals with separation at least $N$ each have probability at least $1/16$ under $K_m$. At least one is at distance at least $N/2$ from $\rho m$, which proves the claim.

Choose $T=\lfloor c_5h^{-(1+\beta)/\beta}\rfloor$ with $c_5$ small enough that for this $m$ the terms $C(1+hm)$ in (MC5) are at most half of the last lower bound for small $h$. Consequently
$$
 b^2\leq C T^{\beta-1-1/(1+\beta)}\log^{6\beta-1}(2T)\,.
$$
Substitution proves (MC1), including the trivial case $b=0$.

## Corollary 3. An interval of slopes or an exceptional direction

Author proof pending the lead's check. Fix $1\leq\beta<\sqrt2$ and any compact interval $I$ of slope labels with nonempty interior. At least one of the following two statements holds.

1. There are an open interval $J\subset I$ and a constant $C<\infty$ such that $v_t(n)\leq C n^\beta$ for every $t$ with $f'(t)\in J$ and every integer $n\geq1$. On the open interval $\{t:f'(t)\in J\}$, the function $f'$ has modulus $C h^{(2-\beta^2)/(2\beta)}\log^{3\beta-1/2}(2/h)$.
2. There is a deterministic $t$ with $f'(t)\in I$ outside every closed flat edge such that $\limsup_{n\to\infty}v_t(n)/n^\beta=\infty$. In particular this would meet the negative criterion in the [primary addendum](../../inputs/notes/2026-12-07-supervisor-addendum-primary-goal.md).

The second alternative follows whenever the derivative lacks that modulus on every such open interval. This is a disjunction. We have not selected which outcome holds for the uniform law.

**Proof, author level.** By Martin's asymptotic and concavity, $f'$ takes every real value and the preimage of $I$ is contained in a compact interior interval $[d,1-d]$. For a fixed slope $a$, the directions with $f'(t)=a$ form a closed interval, possibly a point, and $\mu_1=f(t)+(1-t)a$ is constant there. Hence the horizontal increments for any two fixed such directions agree by monotonicity and equality of the means. Write $v_a(n)$ for their common variance in this paragraph. It is continuous in $a\in I$ for each fixed $n$. Indeed $\mu_1$ is continuous in $a$ by compactness, continuity of $f'$ and constancy on the preimages. Monotonicity then gives $L^1$ continuity of horizontal increments under the coupling of [GRS, Theorem 5.2](../../sources/1510.00859v2.pdf), and interpolation with the uniform fourth moments of 01 gives $L^2$ continuity.

The sets $C_j=\{a\in I:v_a(n)\leq j n^\beta\text{ for every integer }n\geq1\}$ are closed for positive integers $j$. If some $C_j$ contains a nonempty open interval $J$, the variance bound holds there. Given $s<t$ with labels in $J$, take $u\in[s,t]$ with $f'(u)=(f'(s)+f'(t))/2$. Then $b_u(t-s)\geq (f'(s)-f'(t))/2$ for $t-s$ sufficiently small, so (MC1) proves the modulus. Enlarge the constant for the other distances. The preimage of $J$ is an open interval by continuity, monotonicity and surjectivity.

If no $C_j$ has interior, enumerate all pairs of distinct rational points of $(0,1)$. At stage $j$, also forbid the label of the $j$th pair if its two points have equal derivative. This lists every label whose preimage is nontrivial. Starting with $I$, choose a closed interval with rational endpoints, positive length at most $2^{-j}$ and contained in the interior of its predecessor, avoiding $C_j$ and the one additional forbidden label. Such an interval exists because both removed sets are closed with empty interior. A fixed enumeration of the rational intervals and first eligible choices make the construction deterministic. The common point belongs to none of the closed sets, hence yields a unique direction outside all closed affine segments. All fixed lengths have finite variance by 01. Thus the unbounded variance ratio has infinite limit superior.
