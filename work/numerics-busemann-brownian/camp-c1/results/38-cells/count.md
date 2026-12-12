# Moments of the number of ancestors

Use the stationary ordered two-clock process of [35](../35-order/ancestors.md), and the cost of [Lemma 2](flat.md). Here all coordinates can be terminals. Let $N_s(J)$ be the number of distinct ancestors at age $s$ of those terminal sites with stations in $J$.

**Theorem 3.** For each fixed $D<\infty$ and $1\le u<\infty$, for any interval $J$ of at most $1+D W(s)$ deterministic consecutive stations,
$$
 \|N_s(J)\|_u\le C_{D,u}.
 \tag{CE4}
$$

**Proof.** We follow the subdivision of [33, counts](../33-growth/counts.md) in clock time. Put $n=W(s)$, translate the interval to start at station zero, and take $k$ large with $k\le2(1+Dn)$. Divide the duration $s$ into $L=\lceil k^{1/4}\rceil$ equal slabs of duration $h=s/L$. Put $R=k^{1/32}$. By (SG1), $w=W(h)\ge c n/L$, and $h$ tends to infinity uniformly as $k$ grows, by (SW1). All constants below may depend on $D$.

With probability at least $1-C_q(L+1)R^{-q}$, at each age $a$ among $0,h,\ldots,s$, every traced site is at a station $j$ with $|j+va|\le C_D R n$. This follows from the two extreme bounding departure paths, using one extra station for first phases, by (OR5), $W(a)\le Cn$ and physical order. Also, with the same type of probability bound, at all these times and sites **throughout** those windows the differences
$$
 H_l(-a)-D_0(0)+ra+\lambda j,\qquad j=j(l),
$$
have absolute value at most $C_D R\sqrt n$. At station nearest $-va$ this follows by the characteristic bound (ST1) with the sharper right side $C_u\sqrt{W(a)}$ in each $u$-norm, by (SW18) and the inversion of [30](../30-stations/transport.md) as explained for (AV5) in [37](../37-avoidance/excursions.md). Across the window the first estimate of (ST1) and dyadic summation give norm at most $C_{D,u}\sqrt{R n}$ for the spatial centered maximum. First phases add at most one. Use moments of order at least $2q$ in the union bound. These estimates include age zero.

Each sweep path minimizes at every substitution. Hence its charged cost on each slab is the difference of the displayed centered heights at the two ends, and the same holds across the whole interval. On the good events each slab cost is thus at least $-C R\sqrt n$, and each whole cost is at most $C R\sqrt n$. Call a slab good for a path if the cost there is at most $\sqrt w$. If a path has $g$ such slabs, then
$$
 (L-g)\sqrt w-CgR\sqrt n\le C R\sqrt n .
$$
Since $w\ge c n/L$ and $\sqrt L/R\to\infty$, this forces $g\ge c\sqrt L/R$.

If $N_s(J)\ge k$, select one path for each of $k$ distinct ancestors. They are disjoint at all instants since paths that meet remain together. Some slab is good for at least $c k/(R\sqrt L)$ of them. The deterministic terminal window of that slab is covered by at most $C R L$ intervals of at most $w+1$ stations. Thus one interval has at least $c k/(R^2 L^{3/2})\ge k^{1/2}$ disjoint good paths for large $k$. Lemma 2 bounds the probability of this for any specified slab and interval by $(1-b_2)^{\lfloor k^{1/2}\rfloor}$. This bound concerns only its clocks, regardless of how the paths were selected. Take a union bound over the at most $C R L^2$ choices and add the two earlier errors. Taking $q$ arbitrarily large gives every inverse power tail uniformly in $s$, proving (CE4). $\square$

