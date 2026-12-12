# A lower bound on the ordinary width from stationary moments

Use the compact set of horizontal means and notation of [Theorem 24](allscales.md). We will use its unconditional ordinary estimates at every height. Here the mean $a$ is fixed and the moment bound need hold only at this mean.

**Lemma 25.** Conditional author proof pending the lead's check. Fix $q>2$ and $1/2\le\theta_0<1-1/q$. Suppose for some $M\ge1$ and $1/2\le\theta\le\theta_0$ that
$$
 \|S_0^a(n)\|_q\le M n^\theta\qquad(n\ge1).
 \tag{MV31}
$$
Then at every positive integer height $m$,
$$
 A_m\le C M w_m^\theta.
 \tag{MV32}
$$
The constant depends on $q,\theta_0$ and the fixed compact range of means, and is independent of $M,\theta$ in the stated ranges.

The proof compares two translated ordinary maxima by the stationary profile as in [04, Step 2](../../results/04-spread/proof.md). It uses an error that can be made any fixed fraction of the cost $A_m$. To absorb that error we use the median crossing in [15, Step 2](../../results/15-all-lengths/proof.md) with a height chosen by its width.

## Proof

**Step 1. Ordinary absolute mean, author proof under (MV31).** For each $\epsilon>0$ there is $C_\epsilon$ such that uniformly in $m$,
$$
 D_m\le \epsilon A_m+C_\epsilon M w_m^\theta .
 \tag{MV33}
$$
Suppress $m$ by writing $A=A_m$, $w=w_m$, $j=j_m$ and $U=U_{m,0}$. We may take $A>M w^\theta$ as otherwise $D_m\le A$ suffices. Define
$$
 P(y)=B_a((j,m),(y,m))-a(y-j),\quad
 H=\max_{y\ge0}\{R_{m,0}(y)-P(y)\},\quad
 Y=1+\mathbb E|K-j|+\mathbb E|J_m-j|,\quad
 Z=\mathbb E|P(K)|,
$$
where $K$ and $J_m$ maximize $H$ and $U$, respectively. The three quantities $Y,Z,H$ are integrable in the required sense by unit moments and the entrance and ordinary tails as in [Theorem 23, Step 2](propagation.md). The upper bound (MV26) on $R_{m,0}(y)$, applied at both maximizers and compared with $R_{m,0}(j)$, gives $Y\le C w(1+Z/A)$ as in (MV19).

For $L\ge1$ binary subdivision gives
$$
 \left\|\max_{|y-j|\le L}|P(y)|\right\|_q\le C M L^\theta.
$$
A prefix uses at most one dyadic piece at each size. The maximum of the pieces of length $l$ in a dyadic rounding of the interval has norm at most $C M(L/l)^{1/q} l^\theta$ by (MV31) and stationarity. The sum is geometric since $\theta-1/q\ge1/2-1/q>0$. The same argument holds on the negative side by stationarity for each piece. Applying Hölder on dyadic annuli and using Markov's inequality for $|K-j|$ gives
$$
 Z\le C M\sum_{L\ge1,\ L\text{ dyadic}}
        L^\theta\min(1,Y/L)^{1-1/q}
 \le C' M Y^\theta,
$$
where $\theta_0<1-1/q$ gives uniformity. Thus
$$
 Y/w\le C(1+(Y/w)^\theta),\qquad
 Y\le C' w,\qquad Z\le C'' M w^\theta.
$$
The first inequality uses $A>M w^\theta$.

Write $H_d,U_d$ for horizontal translates of $H,U$ by $d$ columns. We have $\mathbb E H=0$, $|\mathbb E U|\le Z$ and $\mathbb E|H-U|\le2Z$ as in Step 2 of Theorem 23, and $\|H-H_d\|_q\le2M d^\theta$ by additivity. Consequently
$$
 \mathbb E|U-U_d|\le 4Z+2M d^\theta .
$$
For any $p\in(0,1/4)$ let $W(p)$ be the difference between the $1-p$ and $p$ quantiles of $U$. The disjoint occurrence calculation of [04, Step 2, (P10)](../../results/04-spread/proof.md) gives
$$
 \mathbb P\{U>x,\ U_d>x\}\le \mathbb P(U>x)^2+2Y/d .
$$
The common terminal event is bounded by twice the first displacement error from $j$ divided by $d$. With distinct terminals the paths are disjoint by uniqueness. Thus at $d=\lceil32Y/p\rceil$ the two disagreement events just after (P10) each have probability at least $p/16$. The corresponding quantile gaps are bounded by $16\mathbb E|U-U_d|/p$. Use the same argument for each of a fixed finite number of steps from $1/2$ down to $p_0=(3/4)^k/2$ to conclude
$$
 W(p_0)\le C_{p_0} M w^\theta.
$$
Here $p_0$ may be arbitrarily small, fixed independently of the heights. The disagreement estimate also holds for $p\in[1/4,1/2]$ as used in those steps, by the same numerical bounds in 04.

By (MV26) for the positive part and (AT5) of 15 for the negative part, $\|U\|_2\le C A$. A median has absolute value at most $2A$. Except on a set of probability at most $2p_0$ the distance from the median is at most $W(p_0)$. Hence the first absolute moment about a median is at most $C_{p_0}M w^\theta+C\sqrt{p_0} A$. Use $|\mathbb E U|\le Z$ and take $p_0$ sufficiently small depending on $\epsilon$ to get (MV33).

**Step 2. Crossing with an arbitrary shorter slab, author proof.** At any $1\le s\le m$ the median construction of [15, (AT8)](../../results/15-all-lengths/proof.md) gives, with absolute constants independent of the ratio of heights,
$$
 A_m\le C A_s+C(1+w_m/w_s)(D_m+D_s).
 \tag{MV34}
$$
For clarity, the median $k$ of $J_m$ lies within $C w_m$ of $j_m$ by (AT3), and in each of the two halves of this interval cut at $k$ there is a reward at least $-C_1 D_m$ with probability at least $1/4$. Indeed take $C_1$ sufficiently large, use Markov for $|U|$ and (AT3) with $C_1 D_m\le C_1 A_m$. Reverse the left event as in [Theorem 24, Step 2](allscales.md) and exchange tails to get, with probability at least $1/16$,
$$
 R_{m,0}(k)+\max_{0\le i\le C_2 w_m}U_{m,i}\ \ge\ -2 C_1 D_m.
$$
Cover these starts by at most $C(1+w_m/w_s)$ intervals of $w_s$ consecutive starts. Prepending an independent slab of height $s$ to each interval as in Theorem 24 gives an upper bound $6 A_s+u$ for this maximum except on probability at most $C(1+w_m/w_s)D_{m+s}/u$. Take $u$ a sufficiently large fixed multiple of $(1+w_m/w_s)D_{m+s}$. Apply (AT28) of 15 at $k$ with probability at least $1/32$ and bound $e_m\le d_m(k)$. The inequality $D_{m+s}\le2(D_m+D_s)$ follows by concatenating ordinary maximizers in independent slabs to bound the negative part, then using the nonpositive mean. This proves (MV34).

**Step 3. The largest ratio, author proof under (MV31).** Fix an arbitrary upper height bound and take $m$ maximizing
$$
 A_m/(M w_m^\theta)
$$
among all positive integer heights through that bound. We may assume $w_m$ and $A_m$ exceed any fixed constants needed below. Indeed $w_m\ge c A_m$ by (MV14), and either upper restriction makes the ratio bounded.

Take a fixed $\delta>0$ sufficiently small. There is a dyadic $h\le m$ with $A_h\ge\delta A_m$. In fact for the largest dyadic $h\le m$, $A_m\le C A_{2h}\le 4C A_h$ by (MV25) and (AT6). Choose the **first** such dyadic $h$. Then $A_h\le4\delta A_m$ by (AT6), since the case $h=1$ is excluded by $A_m$ large. Maximality of the ratio gives
$$
 w_h\ge \delta^{1/\theta} w_m\ge \delta^2 w_m .
$$
Let $s\le h$ be the first dyadic height with $w_s\ge\delta^2 w_m$. Since $w_1$ is uniformly bounded by the uniform large-column cost estimate, we may assume $s>1$. By the width doubling bound of (AT6) and the choice of $h$,
$$
 \delta^2 w_m\le w_s\le C\delta^2 w_m,\qquad A_s\le4\delta A_m .
$$
Insert this height in (MV34), choosing $\delta$ so that the $C A_s$ term costs at most $A_m/4$. Then use (MV33) at $m,s$ with $\epsilon$ small enough, depending only on $\delta$ and the uniform constants, so that the terms from $\epsilon(A_m+A_s)$ cost at most another $A_m/4$. The remaining terms are at most $C' M w_m^\theta$. This proves (MV32) at the largest ratio, hence at every height since the upper height bound was arbitrary.
