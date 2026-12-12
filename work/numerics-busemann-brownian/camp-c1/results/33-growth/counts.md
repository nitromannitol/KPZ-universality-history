# Counts of distinct stationary entrances

Use [Theorems 1](growth.md) and [2](shape.md) and the recovering paths of [32](../32-scale/match.md) at any label $p$ in a compact subinterval of $(m_0,\infty)$. For such a path from $(i,0)$ let $K_m(i)$ be the first entrance column on row $m$.

**Theorem 4.** For all fixed $D>0$ and $1\le u<\infty$, uniformly in the stated labels,
$$
 \left\|\#\{K_m(i):0\le i\le D w_m\}\right\|_u\le C_{D,u},\qquad
 P(K_m(0)\ne K_m(l))\asymp \min(1,l/w_m)\quad(l\ge1).
 \tag{SG15}
$$
The same count bound holds for any deterministic starting interval of length at most $D w_m$, on any fixed row with first entrance $m$ rows above.

The argument is the count of [21, Proposition 2](../21-counts/counts.md). The needed uniform input is now (SW18) together with (SG1)–(SG2).

**Proof.** Write $w=w_m,A=A_m,\rho=\rho(p)$ and consider the stated interval of starts. With probability at least $1-C_s R^{-s}$ for every $s\ge1$ and $R\ge1$, all the paths through their first entrances lie in $|x-\rho r|\le C_D R w$ and have scores at least $-C_D R A$. For the trajectories use the two extreme paths and (SW18). On each row the leftmost entry of the first path and rightmost visited site of the last bound the others up to first entrance on row $m$, by uniqueness after meeting and planarity. For the scores use (SW19). The maximum over the starts of the absolute $F_i$ has norm of every fixed order at most a constant times $A$ by (SW18), (SW11), (SW17) and (SW20). The maximum of $|H(K_m(i))|$ has the same bound by (SW20) on dyadic ranges of the endpoint spread, using Hölder and the trajectory estimate. This proves the simultaneous assertion.

For $k$ large with $k\le D w+1$, take $L=\lceil k^{1/4}\rceil$, $R=k^{1/32}$ and divide the $m$ rows into $L$ consecutive slabs of heights $h$ or $h+1$ with $h=\lfloor m/L\rfloor$. Since $w\le C m$, $h\to\infty$ uniformly as $k\to\infty$. For a slab of height $h'$ use (SG1) to obtain
$$
 w/w_{h'}\le C L,\qquad A_{h'}\asymp A_h,\qquad A/A_h\le C\sqrt L .
$$
Cover the deterministic allowed interval of starting columns in that slab by at most $C_D R L$ intervals of at most $w_{h'}$ consecutive columns. By (SW12) and the union bound, except for probability at most $C_D R L^2 e^{-c k^{1/8}}$, all scores through slabs from these intervals are at most $k^{1/8} A_{h'}$.

When there are $k$ distinct entrances choose one path for each. They are vertex-disjoint through rows $[0,m)$ since a meeting would force the same subsequent steps. Divide each of the paths at first entrances, so the scores add exactly. If $l$ of its slab scores are greater than $-A_{h'}$, on the indicated good events
$$
 -C_D R\sqrt L\le C l k^{1/8}-c(L-l).
$$
As $R\sqrt L=o(L)$ this requires $l\ge c' L k^{-1/8}$. Thus some slab has at least $c' k^{7/8}$ high segments, and within one of its covering intervals there are at least $c_D k^{7/8}/(R L)\ge k^{1/2}$ for large $k$. For each specified interval the probability of one such path is bounded above by $1-\beta$ by (SG2) with unit parameters. The disjoint occurrence argument of [32, paths, Step 2](../32-scale/paths.md) bounds the probability for $\lceil k^{1/2}\rceil$ disjoint paths by $(1-\beta)^{\lceil k^{1/2}\rceil}$. A union over the $C_D R L^2$ possible intervals and the earlier errors gives an arbitrarily large inverse power in $k$ by taking $s$ large. This proves the count estimate.

As a function of $i$, $K_m(i)$ is nondecreasing. Thus for $w$ consecutive steps the number of distinct values is one plus the number of strict changes. Translation and the first bound give $P(K_m(0)\ne K_m(1))\le C/w$. Subdivide longer intervals to get the upper bound. For the other direction (SW18) puts the probability of distinct entrances at least $1/2$ at all separations above $C w$ for a fixed sufficiently large $C$. Subdivide $l\lceil C w/l\rceil$ into parts of length $l$ and use the union bound in the other direction. This proves (SG15). $\square$

