# A width comparison under a first moment hypothesis at one slope

Use independent uniform weights on $[0,1]$ and a fixed deterministic horizontal mean $a>1/2$. Use $B_a$ at any contact, and the notation of [19](../19-tilts/basic.md) and [20](../20-profile/proof.md). In particular
$$
 S_n=B_a(0,ne_1)-a n,\quad
 \mathfrak b(a)=\sup_{x\ge0}\{g(x,1)-a x\}.
$$
In $m$ rows $R_i^m(y)$ denotes the reward from $(i,0)$ to $(y,m-1)$ including both vertices, less $a(y-i)+m\mathfrak b(a)$. Write
$$
 U_i^m=\max_y R_i^m(y),\quad D_m=\mathbb E|U_0^m|,\quad
 a_m(d)=-\mathbb E R_0^m(d),\quad
 A_m=\min_d a_m(d)+D_m,\quad w_m=\#\{d:a_m(d)\le 2 A_m\}.
$$
Let $\rho$ be a contact ratio for $a$ and $j_m$ the least minimizer of $a_m$.

**Proposition 1. Conditional author claim.** Suppose for some $0<\alpha<1$, $c_0,C_0>0$ that
$$
 c_0 n^\alpha\le\mathbb E|S_n|\le C_0 n^\alpha
 \qquad(n\ge1).
 \tag{WC1}
$$
There are $C,c,\eta>0$ such that for $N\ge m\ge1$,
$$
 A_m\asymp w_m^\alpha,\qquad
 c (N/m)^\eta\le w_N/w_m\le C N/m .
 \tag{WC2}
$$
At every fixed $R,F>0$ there is $p>0$ such that for all sufficiently large $m$ and intervals $J$ of at most $R w_m$ consecutive integers,
$$
 \mathbb P\{\max_{x\in J} U_x^m\le -F A_m\}\ge p.
 \tag{WC3}
$$
The constants may be chosen uniformly on compact mean intervals for fixed constants in (WC1), requiring (WC1) only at the individual mean to which a conclusion is applied.

We use the negative slabs of [the direction helper](../../checks/r21/barriers.md) and the earlier comparison from [the width argument](../../checks/r21/comparison.md). We detail the dependence on previous proofs. The upper bound $C N/m$ in (WC2) will suffice.

## Proof

**Step 1. Choosing an earlier comparison.** By (PF2), (PF4), (PF14) in 20, $\Lambda_a(n)\asymp n^\alpha$ and $A_m\asymp w_m^\alpha$. Thus $w_m\to\infty$ uniformly by $A_m^2 w_m\ge c m$ in (TU1). We have $A_h\le C A_m$ for $h\le m$ and $w_N/w_m\le C N/m$ by (TU1),(TU15). The first dyadic $s\le m$ with $A_s\ge\delta A_m$ exists for all sufficiently small fixed $\delta$ and sufficiently large $m$. Indeed use the largest dyadic at most $m$ and the upper bound for $w_N/w_m$. By doubling (TU6),
$$
 \delta A_m\le A_s\le4\delta A_m,\qquad
 w_s\asymp\delta^{1/\alpha} w_m.
 \tag{WC4}
$$
By decreasing $\delta$ we can ensure $s\le m/2$.

For sufficiently small fixed $\delta$, there is $l\in\{s,m\}$ with $D_l\ge c A_m$. To see this, take an integer median $y$ of the free optimal displacement for height $m$. Its distance from $j_m$ is at most $C w_m$, and with probability at least $7/8$ the displacement is within $C w_m$ of $j_m$, by (TU2), (TU4). The probability of finding a score at least $-8D_m$ in this window on either specified side of $y$, including $y$, is at least $1/4$. Use the event for the right side, and reverse the event for the left side about the endpoint at column $y$. These are increasing events of the slab weights, each with that same probability bound. Harris's inequality followed by crossing, as in [19, (TU10)](../19-tilts/basic.md), gives
$$
 \mathbb P\{R_0^m(y)+\max_{0\le i\le 2C w_m} U_i^m\ge-16 D_m\}\ge1/16.
$$

On each of $C_\delta$ intervals of length at most $w_s$ covering this maximum, prepend $s$ independent rows to the maximizing start there, from a fixed column chosen so that all the displacements have mean cost at most $2 A_s$. These displacements exist by convexity of $a_s$. Each preceding score has negative part of expectation at most $2 A_s+D_s$ by comparison with the free maximum. Thus given the original slab, with probability at least $1/2$ the additional score is at least $-8 A_s$. For $u>0$ the probability that the maximum on that interval exceeds $8 A_s+u$ is at most $2D_{s+m}/u$. Take $u=C'_\delta D_{s+m}$ with $C'_\delta$ large enough that the probability summed over the intervals is below $1/32$. By (TU4) at the remaining probability $1/32$,
$$
 A_m\le C (D_m+A_s)+C''_\delta D_{s+m}.
$$
The first constant is independent of $\delta$. Since $D_{s+m}\le2(D_s+D_m)$ by concatenation and nonpositive mean, (WC4) proves the choice of $l$ by absorption.

**Step 2. A simultaneous event.** Use the direct comparison of [the nondegeneracy helper, Step 2](../../checks/r21/tails.md). At the chosen $l$, $A_l\asymp A_m$, $w_l\asymp w_m$. By (TU3) the negative part of $U_0^l$ has expectation at least $D_l/2\ge c A_m$. Its second norm is at most $C A_m$ by (TU4). Thus with fixed $\zeta,p>0$,
$$
 \mathbb P\{U_0^l\le -2\zeta A_m\}\ge2p.
 \tag{WC5}
$$
Apply (WC4) with $l$ in place of $m$ and a sufficiently small fixed parameter. This supplies $u\le l/2$ with $3 A_u\le p\zeta A_m$ and $w_u\ge c w_m$. Put $h=l-u$. For each interval of at most $w_u$ columns, prepend $u$ rows to a maximizing start for $U_i^h$. As in Step 1 the connection fails to score at least $-\zeta A_m$ with probability at most $p$. Hence on an event of probability at least $p$ both (WC5) at the deterministic earlier start and this lower bound on the connection hold. There the maximum for the given interval is at most $-\zeta A_m$. Harris's inequality over a bounded number of intervals for these decreasing events gives
$$
 \mathbb P\{\max_{x\in J} U_x^h\le-\zeta A_m\}\ge p_R>0,\qquad
 |J|\le R w_m,\quad 1\le h\le m .
 \tag{WC6}
$$
Here $h$ was selected for $m$, $\zeta>0$ is independent of $R$ and $p_R$ can depend on $R$. Infinite families in Harris's inequality may be exhausted by finite ones.

**Step 3. Growth from negative slabs.** Suppose $N/m\to\infty$ and $A_N/A_m\le F$ with fixed $F$. Necessarily $m\to\infty$ and $w_N\le C_F w_m$. By (TU2),(TU4) at $N$, with probability at least $3/4$ the maximizing path from zero has score at least $-R A_N$ and stays within $R w_N$ of slope $\rho$ for a fixed large $R$. Use (WC6) to mark successive disjoint groups of $B$ complete slabs of height $h$. The mark requires that in each of these slabs all paths from starts in this deterministic tube score at most $-\zeta A_m$. The marks are independent with probabilities bounded below for each fixed $B$ by (WC6) and $w_N\le C_F w_m$.

For each group bound the exterior score by the free maximum in all preceding rows from zero plus that in all following rows from any column of the tube at their first row. Take a zero contribution for an empty part. By (TU2) at height $N$ and a bounded cover of the initial columns, the probability this sum exceeds $z A_N$ is at most $C_R e^{-c z}$, independently of the mark of the group. Choose $B$ so large that this probability at $z=B\zeta/F-R$ is below $1/16$. On the event for the maximizing path, every marked group has exterior score at least $z A_N$, since the scores add on first entrances at the successive rows. If $M$ is the mark count, $\mathbb E M\to\infty$ and $\operatorname{Var} M\le\mathbb E M$, so $M\ge\mathbb E M/2$ with probability tending to one. But the expected number of marks with that exterior score is at most $\mathbb E M/16$, a contradiction. This excludes the displayed sequence. Hence for some integer $K\ge2$ one has $A_{K m}\ge 2 A_m$ for every $m$. Iteration and (TU1) give the lower power in (WC2).

**Step 4. Completing a prescribed height.** To prove (WC3), choose $R'$ large so that with probability at least $1/2$ all paths from the given interval leaving the tube of radius $R'w_m$ about slope $\rho$ from its first column score at most $-F A_m$, by (TU2). This is a decreasing event. For fixed large $K$ put $s=\lfloor m/K\rfloor$ and take $h$ from (WC6) at height $s$. That estimate at one start implies $A_h\ge c A_s$, so $h\ge c s$ by (WC2). In each of $q=\lfloor m/h\rfloor$ slabs the tube starts have width at most $C(K,R')w_s$. Require (WC6) there. In any remaining rows require an upper bound $C(R') A_m$ for all paths from the allowed starts, with probability at least $1/2$ by (TU2) at $m$. Since $K\le q\le C K$, all these decreasing events have intersection of probability bounded below by Harris's inequality, including the event for paths leaving the tube. Confined paths have score at most
$$
 -K\zeta A_s+C(R') A_m \le \{-c K^{1-\alpha}+C(R')\} A_m
$$
by (WC2). Taking $K$ large gives (WC3). $\square$

