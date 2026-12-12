# Transfer across a geodesic in another direction

Use the uniform model, fixed strict supporting labels $0<t<q<1$, and a path $\pi$ at $t$ from zero. Its vertex at step $j$ is $\pi_j$. For an independent copy $\widehat B_q$ of a cocycle at $q$ and a weight field $W$ having path $\pi$, define a profile on the horizontal axis by
$$
 \begin{aligned}
 Z(-m)&=\sup_{j\geq0}\{L_W(-m e_1,\pi_j)+\widehat B_q(\pi_j,0)\}&& (m\geq1),\\
 Z(i)&=\widehat B_q(i e_1,0)&& (i\geq0).
 \end{aligned} \tag{MP28}
$$
Here the whole field $W$ is independent of $\widehat B_q$. The ordinary last-passage times in (MP28) omit the last vertex as usual.

**Theorem 19.** Author proof pending the lead's check. The suprema in (MP28) are attained and finite almost surely. There is a coupling of $(W,\widehat B_q)$ with a stationary Busemann field $B_q$ having the original law at $q$ such that for every $p\geq1$, $\epsilon>0$, $A>0$ and integers $N\geq2,r\geq0$,
$$
 \begin{aligned}
 \left\|\max_{1\le m\le N}|Z(-m)-B_q(-m e_1,0)|\right\|_p
   &\le C_{p,\epsilon} N^\epsilon,\\
 \left\|\sup_{i,j\geq r}|Z(i)-Z(j)-B_q(i e_1,j e_1)|\right\|_p
   &\le C_{p,A}(1+r)^{-A}.
 \end{aligned}\tag{MP29}
$$
Constants can depend on $t,q$. The comparison on the left uses an independent full field on the right of the random path. The right profiles in (MP28) remain correlated with the boundary values used for the maxima. In particular (MP29) gives no independence of the two half-lines.

## Proof

**Step 1. Two sides of the path, author proof.** Begin with one common product field $W^0$ giving $\pi$ and $B_q$. As in the proof of [Theorem 16](green.md), call a site at level $j\geq0$ left if its horizontal coordinate is strictly less than that of $\pi_j$ and right if it is strictly greater. At negative levels the split is between columns $-1$ and $0$, with the negative columns assigned to the left. Given the state $\mathcal P=\mathcal P_0^t$, the left and right weight collections are independent. This follows by exactly the finite-list argument of Step 1 there, using the two side collections in the excursion factorization of [the corner report, proof of (DC26)](../corner/REPORT.md). Weights on $\pi$ are in the state.

The quantities $L_{W^0}(-m e_1,\pi_j)$ are determined by the state and the left weights. In fact at level zero any path from $-m e_1$ is weakly to the left of $0$ if it has reached that level. Once an ordinary maximizing path to $\pi_j$ meets $\pi$, its remaining segment must agree with $\pi$ by uniqueness between their meetings. Before the first meeting it lies on the left. Conversely the whole list of $B_q(\pi_j,0)$ and $B_q(i e_1,0)$ for $i,j\geq0$ is determined by the state and the right weights. For the latter assertion take a sequence of deterministic targets tending in direction $q$. Eventually these targets are strictly to the right of $\pi$ at their own levels by directedness. Each of the indicated starting points lies weakly to the right of $\pi$ at its level. A maximizing path to any such target cannot visit the strict left, since two visits to $\pi$ with a different segment between them would then be necessary. Thus the finite maxima may be computed on the right and the path itself. Take their differences and limits simultaneously at all the indicated starts.

For every $m\geq1$ the original field satisfies
$$
 B_q(-m e_1,0)=\sup_{j\geq0}
   \{L_{W^0}(-m e_1,\pi_j)+B_q(\pi_j,0)\}.
 \tag{MP30}
$$
Domination and additivity give the upper bound on every term. The recovering $q$ path from $-m e_1$ starts on the left and eventually lies strictly to the right at common levels by $q>t$. Its first meeting with $\pi$ thus supplies equality.

**Step 2. Independent bulk and boundary, author proof.** Couple $\widehat B_q$ to the state and the right list of Step 1 by [Theorem 18](transport.md). More precisely, use the conditional law of $\widehat B_q$ given the state and that list alone in the coupling of Theorem 18. Sample it with extra independent randomness given those data on the original field $W^0$. The joint law of the state, right list and $\widehat B_q$ is unchanged, so (MP18) applies to the right list at all its entries in the radius-$N$ ball and (MP19) applies to all its horizontal differences in the ray. This use of (MP18) at random endpoints only requires the state to identify the endpoints and the list to supply their values.

Given the state, the new family is independent of the left weights by Step 1. Its law given the state is its original marginal by Theorem 18. It is therefore independent of the state and the left weights jointly. Retain these latter data and now sample $W$ from the conditional law of $W^0$ given those data, using independent randomness. The result is a product field independent of $\widehat B_q$, with the same $\pi$ and the same ordinary values in (MP30). The original $B_q$ in (MP30) is retained in the coupling, even though the right weights of the new bulk were sampled afresh.

**Step 3. The range of the maxima, author proof.** There are $c>0,C_0<\infty$ such that for each $j\geq1$, except with probability $O_A(j^{-A})$ for each $A>0$, simultaneously for $1\leq m\leq j/C_0$,
$$
 L_W(-m e_1,\pi_j)+B_q(\pi_j,0)\leq-cj,\qquad
 L_W(-m e_1,\pi_j)+\widehat B_q(\pi_j,0)\leq-cj.
 \tag{MP31}
$$
Indeed $\mu(q)\cdot(t,1-t)>g(t,1-t)$ by strict support at $q$. By continuity this gives $\mu(q)\cdot z-g(z+m e_1)\geq 3cj$ for $z$ of level $j$ in a fixed small cone about $t$ and $m\leq j/C_0$, taking $C_0$ sufficiently large. By [09, (L1)](../../results/09-labels/proof.md) the path is in that cone except for the indicated probability. On the whole cone at that level, $B_q(0,z)$ and $\widehat B_q(0,z)$ are within $cj$ of $\mu(q)\cdot z$ except with probability of the same order by the two axis estimates in (L1) and a union bound. Both coordinates are of order $j$ by the choice of cone. The ordinary upper bounds follow by [01, (M3)](../../results/01-moments/proof.md) and a further union bound. No independent choice of the path endpoint is used in these comparisons.

Each supremum is at least zero by taking $j=0$, and every term is bounded above by $m+j$ since the weights are bounded by one and the two cocycles are nonnegative on up-right pairs. Thus (MP31) proves attainment and finiteness, and restricting either maximum to $0\leq j\leq C_0N$ for all $m\leq N$ has error of order $O_{p,A}(N^{-A})$ in the $L^p$ norm of the largest change. Indeed sum the bounds $N+j$ times the exceptional probability to the power $1/p$ over $j>C_0N$, increasing the exponent. On this restricted list the maximum is one-Lipschitz in the maximum norm on the boundary values. Step 2 and (MP18) give the first line of (MP29). The second follows from (MP19) in Step 2.
