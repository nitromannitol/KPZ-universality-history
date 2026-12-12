# Covariances on intervals of distances without a power assumption

Let $B_a$ be the Busemann process for independent uniform $[0,1]$ weights at a horizontal mean $a>1/2$ and contact ratio $\rho$ as in [20](../../results/20-profile/proof.md). Write $I_i:=B_a((i,0),(i+1,0))$, $S(i,n):=\sum_{j=i}^{i+n-1}(I_j-a)$, $v(n):=\mathbb E S(0,n)^2$ and $C(m,n):=\operatorname{Cov}(S(0,m),S(m,n))$. Let $\nu$ be the law of $I_0$ and $\nu_d$ the law of $(I_0,I_d)$. Use the total variation norm given by the total mass of the variation measure. Let $A_h,w_h$ be the ordinary cost and width of [19](../../results/19-tilts/basic.md), and $\Lambda(n):=\Lambda_a(n)$ the cost at the first dyadic height of width at least $n$, as in [20, (PF1)](../../results/20-profile/proof.md). The claims have author status pending check.

**Theorem 1.** Proved. For integers $D\geq1$ and $\ell\geq1$ with $\ell\leq D$,
$$
 \begin{aligned}
 \sum_{d=D}^{2D}\left(
  |\operatorname{Cov}(I_0,I_d)|+\|\nu_d-\nu\otimes\nu\|_{\rm TV}
 \right)&\leq C\Lambda(D)^2/D,\\
 |v(D+\ell)-v(D)|&\leq C\ell\,\Lambda(D)^2/D,\\
 |2C(\ell,D)+v(\ell)|&\leq C\ell\,\Lambda(D)^2/D .
 \end{aligned}
 \tag{VC1}
$$
The constants are uniform on every compact interval of horizontal means in $(1/2,\infty)$.

Let $L,R$ be intervals of integers each of size at most $KD$, at distance at least $D$, with $K\geq1$ fixed. Use $I_J:=(I_i)_{i\in J}$. For each $J=L,R$ take a finite list of real functions on $\mathbb R^J$ satisfying the condition of [the variation argument, (MV66)](../moments/variation.md). Thus there are uniform coordinate Lipschitz bounds $D_i f$ with $\sum_f D_i f\leq1$ at every $i\in J$, summing over its list. Then
$$
 \begin{aligned}
 \sum_{f,g}|\operatorname{Cov}(f(I_L),g(I_R))|&\leq C_K\Lambda(D)^2,\\
 \sum_{i\in L,\ j\in R}\|\nu_{j-i}-\nu\otimes\nu\|_{\rm TV}&\leq C_K\Lambda(D)^2 .
 \end{aligned}
 \tag{VC2}
$$
For any two coupled product environments agreeing in rows $[0,h)$, $h\geq1$, let $I,I'$ denote their horizontal fields at this same mean. For every interval $J$ of at most $K w_h$ indices and every finite $q\geq1$,
$$
 \left\|\sum_{i\in J}|I_i-I'_i|\right\|_q\leq C_{K,q} A_h .
 \tag{VC3}
$$

With $\mathbb E|S(0,n)|\asymp n^\alpha$ the absolute covariance estimates also follow from [the moments report, (MV87)–(MV89)](../moments/one-mean.md) and [the diffusivity report, (ASp2) and (ASp4)](../diffusivity/shell.md). Here we use [a fixed terminal, (GR3)](../nondegeneracy/grid.md) to avoid a bound on the number of entrances. We group the heights by width as in [20, (PF1)](../../results/20-profile/proof.md). The proof uses the separation of paths of [20, (PF16)](../../results/20-profile/exits.md) and the conditional decomposition of the diffusivity report in its proof of (ASp9). Total variation of the one-edge laws is available by averaging over the independent uniform weight at the start.

![Comparison to a fixed terminal and two separated path regions](variation.svg)

On the left, the paths to the fixed terminal $y$ give a comparison for every start from $a$ through $b$. On the right, the lower $s$ rows are shared and the two tests retain disjoint sets of weights in rows $s$ through $t-1$.

## Step 1. The variation on changing the upper rows, proved

Use the notation $R_i^h(y)$ of [19](../../results/19-tilts/basic.md) for the centered ordinary reward from $(i,0)$ to $(y,h-1)$ including both endpoints, and write $\mathfrak b(a)$ for the vertical mean. For a fixed column $y$, $i\leq y$, put
$$
 d_i:=B_a((i,0),(y,h))-a(y-i)-\mathfrak b(a)h-R_i^h(y)\geq0 .
$$
On each integer interval $[u,v]\subseteq(-\infty,y]$,
$$
 \sum_{i=u}^{v-1}|d_{i+1}-d_i|\leq d_u+d_v.
 \tag{VC4}
$$
Indeed let $K(i)$ be the first column of entry of the recovering path into row $h$. Its monotonicity follows from planarity and common recovery after meeting. If $i<j$ and $K(j)\leq y$, then cross the path from $i$ to $y$ with the recovering prefix from $j$ to $K(j)$ and exchange tails. Each path includes its step into row $h$ and omits the final vertex. The new path from $i$ to $K(j)$ has weight at most its cocycle value, giving $d_j\leq d_i$. If $K(i)\geq y$, the other exchange gives $d_i\leq d_j$. This is the comparison in [the proof of (GR3)](../nondegeneracy/grid.md). The sequence decreases and then increases in the weak sense, allowing either sign at a single transition. Nonnegativity gives (VC4).

For every displacement $y-i$ with $-\mathbb E R_i^h(y)\leq2A_h$ one has
$$
 \|d_i\|_q\leq C_q A_h \qquad(1\leq q<\infty).
 \tag{VC5}
$$
In fact the ordinary reward at this displacement has positive part bounded by $(U_i^h)^+$, with mean at most $A_h$. Its first absolute moment is thus at most $4A_h$. The negative tail in [19, (TU4)](../../results/19-tilts/basic.md) bounds the negative part in $q$th norm by $C_q A_h$. The centered cocycle at displacement $j_h$ has $q$th norm at most $C_q A_h$ by [20, (PF16)](../../results/20-profile/exits.md). All the stated displacements form an interval of length $w_h$ including $j_h$, by convexity in [19, Step 1](../../results/19-tilts/basic.md). Moving the cocycle endpoint by at most $w_h$ therefore costs at most $C_q A_h$ by [20, (PF2) and (PF4)](../../results/20-profile/proof.md). These bounds and $d_i\geq0$ prove (VC5).

When $v-u\leq w_h-1$ choose $y$ so all the displacements on $[u,v]$ meet this mean bound. In the second environment use the same $y$ and the same ordinary rewards, by agreement on the first $h$ rows. Subtracting the two formulas for $d_i-d_{i+1}$ gives
$$
 I_i-I_i'=(d_i-d_{i+1})-(d_i'-d_{i+1}').
$$
Consequently the sum of the absolute differences from $u$ through $v-1$ has norm at most $C_q A_h$ by (VC4) and (VC5). Partition $J$ into at most $2K+2$ pieces of this kind if $w_h\geq2$. For $w_h=1$ use the unit moments from [01, (M1)](../../results/01-moments/proof.md) and $A_h\geq1/4$ from [19, (TU1)](../../results/19-tilts/basic.md). This proves (VC3). The argument works also for couplings depending on the lower rows since the estimates for the individual deficits use only the marginal laws.

## Step 2. Row projections, proved

Let $\mathcal F_s$ be generated by all weights in rows at least $s$, with $s\geq0$. For one of the lists on $J=L,R$ let
$$
 U_s(J):=(\mathbb E[f(I_J)\mid\mathcal F_s]-\mathbb E f(I_J))_f,
 \qquad \|U_s(J)\|:=\sum_f |(U_s(J))_f|.
$$
We also use the following alternative throughout the argument,
$$
 U_s(J):=(\mathcal L(I_i\mid\mathcal F_s)-\nu)_{i\in J},
 \qquad \|U_s(J)\|:=\sum_{i\in J}\| (U_s(J))_i\|_{\rm TV}.
$$
The latter coordinates are finite signed measures. Conditional laws here are probability kernels obtained by integrating out the lower rows. Inequalities for them follow by integration against measurable functions bounded by one and taking total variation. Equivalently one can use a countable generating algebra of finite unions of rational intervals in all total variation norms.

Fix $s\geq1$ and compare two upper fields, each with the product law, using the same independent first $s$ rows. Write $U_s,U_s'$ for the two lists of projections. In either version
$$
 \|U_s(J)-U_s'(J)\|\leq 2\mathbb E_{\rm lower}
      \sum_{i\in J}|I_i-I_i'| .
 \tag{VC6}
$$
For functions this follows with factor one by the condition on the coordinate Lipschitz bounds. For the measures, conditional on both upper fields and all lower weights except $\omega_{(i,0)}$, the two increments have the form $\omega_{(i,0)}+D_i$ and $\omega_{(i,0)}+D_i'$ with the shifts fixed. This follows by recovery as in [06, (I5)](../../results/06-idle/proof.md). Two translates of the unit uniform have total variation distance at most $2|D_i-D_i'|$. Average over the remaining lower coordinates to get (VC6). This argument uses no continuity of the tested functions for the second version.

If $|J|\leq K w_s$, integrating over an independent upper copy, using (VC6) and Jensen, gives
$$
 \big\|\,\|U_s(J)\|\,\big\|_q\leq C_{K,q}A_s .
 \tag{VC7}
$$
For $s=0$ and a bounded number of indices this norm is bounded by a constant, using the unit moments and comparison to the vector of means in the first version, and total variation at most two per coordinate in the second.

## Step 3. Resampling a part of the intermediate rows, proved

Let $m(W)$ be the first dyadic height with $w_{m(W)}\geq W$ as in (PF1). Then $W\leq w_{m(W)}\leq C W$ by [20, Step 1](../../results/20-profile/proof.md). For dyadic $W=1,2,4,\ldots$ take $t=m(W)$, $s=m(W/2)$ when $W>1$, and take $s=0$, $t=m(1)=1$ when $W=1$. These successive heights are nondecreasing, and equal heights give a zero term. Let
$$
 V(J):=U_s(J)-U_t(J).
$$
For an interval $J$ of at most $K W$ sites, the norm of $V(J)$ has $q$th norm at most $C_{q,K}\Lambda(W)$, by (VC7), $A_s\leq C A_t$ for $1\leq s\leq t$ from (TU1), and $A_t=\Lambda(W)$.

For $R_0\geq4$ retain only $\mathcal F_t$ and the weights in rows $s\leq j<t$ with
$$
 \min_{i\in J}|x-i-\rho j|\leq R_0 W.
$$
Let $\widetilde V(J)$ be the conditional expectation of $V(J)$ given the retained data. Then for some $c,\eta>0$,
$$
 \big\|\,\|V(J)-\widetilde V(J)\|\,\big\|_2
 \leq C_K \Lambda(W)e^{-c R_0^\eta}.
 \tag{VC8}
$$

Indeed replace the discarded intermediate weights by independent ones and keep the same first $s$ rows in the two environments. In both fields require the paths from the least index of $J$ and from one past the largest index of $J$ to stay inside the displayed region up to first entry in row $t$, on the rows $s,\ldots,t-1$. The failure probability is at most $C e^{-c R_0^\eta}$ by [20, (PF16)](../../results/20-profile/exits.md), since $w_t\leq C W$ and we may enlarge constants for bounded $R_0$. The two extreme paths bound all paths from the intermediate starts by planarity. In each row the entrances and the last columns visited are both ordered, since after meeting the paths agree. Thus on success the maximizing scores to the common upper boundary agree for all these starts by testing each maximizing path in the other environment. In particular all $I_i$ on $J$ agree.

For $s\geq1$, (VC6) bounds the difference of the two $U_s$ after integration over the lower rows. Before this integration the sum of absolute increment differences vanishes on success and has fourth norm at most $C_K A_s$ by (VC3). Use Cauchy–Schwarz on its square times the failure indicator and conditional Jensen. The term $U_t$ has not changed. Integrating over the replacement variables gives (VC8). If $s=0$, there are at most $K$ sites. For the functions use unit fourth moments, and for the measures use the bound two per site with zero difference on success. This proves (VC8) also for this pair of heights.

## Step 4. The two lists, proved

Choose a dyadic $W_*\leq D<2 W_*$. Decompose the centered lists into $U_{m(W_*)}$ and the successive differences $V$ for $W\leq W_*$. The covariance matrix of the lists is the sum of the expected outer products at the matching heights, by conditional centering. In the measure version this means that the matrix with entries $\nu_{j-i}-\nu\otimes\nu$ is the sum of the expected tensor products of corresponding signed measures. Indeed the identity holds first on every measurable rectangle by conditioning scalar indicators and then on the product sigma field by uniqueness. The sum over entries of either their absolute values or their variation norms is bounded at each term by the expectation of the product of list norms.

At the last height $m(W_*)$ this costs at most $C_K\Lambda(D)^2$ by (VC7) and (PF2). At a smaller width $W$ put $z:=1+D/W$. If $D\geq 16 W$ then truncate both lists as in Step 3 with $R_0=D/(4W)$. Given $\mathcal F_t$ the truncated lists are conditionally independent and centered since the retained regions of the intermediate rows are disjoint. Hence the expectation of their outer product is zero. Subtract this term. For either full list the norm has second norm at most $C_K z\Lambda(W)$. Indeed in the proof of (VC7) one can apply (VC6) first to the full list, then partition the sum of coordinate differences into intervals of at most $W$ indices to use (VC3). At $s=0$ use the same partition on the raw unit increments in the Lipschitz comparison with an independent copy, or use total variation at most two per coordinate. The corresponding error estimate from (VC8) is $C_K z\Lambda(W)e^{-c(D/W)^\eta}$. To see the latter for the full list, keep the retained region of the entire interval and repeat the proof of (VC8). The probability bound still uses just the extreme paths. The fourth norm before restriction to failure is at most $C_K z A_s$ for $s\geq1$ by partitioning the sum of the coordinate differences in (VC6). At $s=0$ use $C_K z$ in place of this bound. The functions themselves need not split over the partition.

Cauchy–Schwarz on the product differences now gives the bound
$$
 C_K z^2 \Lambda(W)^2 e^{-c(D/W)^\eta}
$$
on this width. Enlarge the constant to cover $D<16 W$, where the same estimate follows by omitting the truncation. The sum over dyadic $W\leq W_*$ is at most $C_K\Lambda(D)^2$ by (PF2) and the exponential decay in $D/W$. This proves (VC2).

## Step 5. Distances and adjacent blocks, proved

For $D\geq4$ let $L=[0,\lfloor D/2\rfloor)$ and $R=[D,3D)$ in integer coordinates. Each pair $(i,i+d)$ with $i\in L$ and $D\leq d\leq 2D$ lies in $L\times R$. The sets are at distance at least $\lfloor D/2\rfloor$, so use (VC2) with that distance parameter and a fixed $K$. Apply it to the lists of coordinate projections and to the lists of measures. Translation gives the first bound of (VC1) after division by $|L|$, and the bounded remaining distances follow by unit moments and $A_h\geq1/4$.

Write $u_j:=v(j+1)-v(j)$. For $j\geq1$ stationarity gives $u_j-u_{j-1}=2\operatorname{Cov}(I_0,I_j)$. Thus on $[D,2D]$ the oscillation of $u$ is at most $C\Lambda(D)^2/D$ by the first bound of (VC1). Its average over $[D,2D)$ equals $(v(2D)-v(D))/D$, bounded in absolute value by the same order by (PF2). Summing $u$ now proves the variance bound. The identity $2C(\ell,D)=v(D+\ell)-v(D)-v(\ell)$ gives the last assertion.

## What remains

At the selected mean, [05, (B4)](../../results/05-slab/proof.md) asks for $C(\ell,D)\geq-c(\ell+D)^\gamma$ with a fixed $\gamma<1/4$. Theorem 1 implies
$$
 |C(\ell,D)|\leq C\{\Lambda(\ell)^2+\ell\,\Lambda(D)^2/D\}\qquad(1\leq\ell\leq D).
 \tag{VC9}
$$
Under the single upper bound $v(n)\leq C n$ at every length, (PF14) gives $\Lambda(n)\leq C'\sqrt n$. Then (VC9) is at most $C''\ell$, proving the target on every range $\ell\leq(\ell+D)^\gamma$ under that hypothesis. The upper bound and the comparison for larger $\ell$ are both missing. In particular the sign of the variance derivative relative to $v(\ell)/\ell$ is uncontrolled.
