# Ordinary bounds at all heights without a growth assumption

Use the ordinary estimates and notation of [Theorem 23, Step 1](propagation.md) at any horizontal mean $a$ in a fixed compact subinterval of $(1/2,\infty)$. We use only the unconditional estimates through (MV15), and [17, the proof of (BX2)–(BX3)](../../results/17-variance-power/boxes.md). All constants below can be chosen uniformly on the compact interval. In particular no stationary variance estimate or curvature hypothesis is imposed.

**Theorem 24.** Author proof pending the lead's check. For every pair of integers $1\le h\le m$,
$$
 A_h\le C A_m.
 \tag{MV25}
$$
For every positive integer $m$ the estimates [17, (BX2), (BX3)](../../results/17-variance-power/boxes.md) hold with arbitrary $V\ge A_m$ in place of $A$ and with $w_m(V)$ in place of $w$. This does not require (BX1). In particular, for every integer interval $I_0$ of at most $w_m=w_m(A_m)$ consecutive starting columns,
$$
 \mathbb P\left\{\max_{i\in I_0}\sup_{y\ge i}
   \left(\frac{R_{m,i}(y)}{A_m}+c\frac{|y-i-j_m|}{w_m}\right)>z\right\}
 \le C e^{-c z}\qquad(z\ge0).
 \tag{MV26}
$$

Here is the main point. A favorable endpoint at any height $h$ can be tested by continuing for the remaining height $m-h$ with an independent ordinary maximizer. This places all such endpoints, with high probability, close to one deterministic displacement in units of $w_m$. Crossing at their median gives a deterministically chosen displacement with a mean cost bound. Concatenation then makes these displacements additive up to a uniform error. Averaging modulo $m$ removes the need for a sum of errors over scales.

## Proof

**Step 1. Ordinary continuations of a path, author proof.** Fix $m$ and set $A=A_m$, $w=w_m$. Write $J_s$ for the maximizing displacement at height $s$ from zero. We have
$$
 \sup_{1\le s\le 4m}D_s\le C A
 \tag{MV27}
$$
by [15, (AT7)](../../results/15-all-lengths/proof.md) at $4m$ and $A_{4m}\le8A$. For clarity the proof of (AT7) splits the optimum to the deterministic minimizing column at $4m$ after $s$ rows. Its score is at most the first ordinary maximum plus an independent reversed ordinary maximum from the other end. The latter is nonpositive with a uniform positive probability by the distribution function estimate of 15. The first maximum has negative part of mean at least $D_s/2$, by its nonpositive mean. Comparing the negative part of the fixed-end score with $e_{4m}+D_{4m}$ gives (MV27), including every $s<4m$. Equality of heights needs no split.

Let $z_s$ be an integer median of $J_s$, $z_0=0$, and take
$$
 c_h=j_m-z_{m-h}\qquad(1\le h\le m).
$$
For each fixed $L>0$ and $\alpha>0$ there is $C(L,\alpha)$ such that
$$
 \mathbb P\{\exists y\ge0:\ |y-c_h|>C(L,\alpha)w,\ R_{h,0}(y)\ge-L A\}
 \le\alpha\qquad(1\le h\le m).
 \tag{MV28}
$$
When $h<m$, consider a displacement on the right of this interval and select one such $y$ on its existence event, using only the first $h$ rows. Append the ordinary maximizer of height $m-h$ from the selected terminal on row $h$. Given the first rows, with probability at least $1/4$ this has displacement at least $z_{m-h}$ and reward at least $-C_1 A$, by (MV27) and the median definition for sufficiently large $C_1$. The resulting path has displacement greater than $j_m+C(L,\alpha)w$ and score at least $-(L+C_1)A$. Its existence probability is arbitrarily small by [15, (AT3)](../../results/15-all-lengths/proof.md). The same argument with displacement at most $z_{m-h}$ treats the left side. For $h=m$ use (AT3) directly.

**Step 2. A deterministic terminal near the median, author proof.** Define $k_h=z_h$ for $1\le h<m$, and $k_m=j_m$. Then
$$
 |k_h-c_h|\le C w,\qquad d_h(k_h)\le C A
 \qquad(1\le h\le m).
 \tag{MV29}
$$
The assertions at $m$ are immediate. At $h<m$ choose $L$ so large that $\mathbb P(U_{h,0}<-L A)\le1/16$ by (MV27), and use (MV28) with $\alpha=1/16$. With probability at least $7/8$ the maximizing displacement is within $C_2 w$ of $c_h$ and the maximum is at least $-L A$. The median then lies in the same interval. In each half of the interval cut at $k_h$, including the median in both halves, there exists a displacement with that score bound with probability at least $1/4$.

Use the event for the right half directly. Reverse the event for the left half by a rotation through $\pi$ about the midpoint of $(0,0)$ and $(k_h,h-1)$ in the slab. The reversed path ends at column $k_h$ and starts at some column in $[0,2C_2 w]$. Both events are increasing and have probability at least $1/4$. With probability at least $1/16$ both hold by Harris's inequality. The two paths then meet by their starting and ending orders. Exchanging their remaining parts gives
$$
 R_{h,0}(k_h)+\max_{0\le i\le2C_2 w}U_{h,i}\ \ge\ -2L A .
$$
To bound the second term in probability partition the indicated starting range into at most $2C_2+2$ integer intervals of at most $w$ consecutive starts. For each interval choose a deterministic starting point one slab of height $m$ below it, so every column in the interval is reachable with a displacement of mean cost at most $2A$. This is possible by the convexity interval defining $w$. Select a maximizer of $U_{h,i}$ over the interval, using the original slab. Conditional on this choice, the optimal connection from the deterministic point in the independent prepended slab has expected negative part at most $3A$ by its mean and the bound on $D_m$. It costs at most $6A$ with probability at least $1/2$. Consequently the probability that the maximum over the interval exceeds $(6+T)A$ is at most $2D_{m+h}/(TA)$, by comparison with the ordinary maximum from the deterministic point. Sum over the intervals and use (MV27). With $T$ a sufficiently large fixed constant, the exceptional probability is at most $1/32$.

We have proved $\mathbb P(R_{h,0}(k_h)\ge-C_3 A)\ge1/32$. By [15, (AT28)](../../results/15-all-lengths/proof.md), or its distribution-function argument, $d_h(k_h)\le C(C_3 A+D_h)\le C A$. This proves (MV29). In particular $e_h\le C A$, so (MV27) implies (MV25).

**Step 3. Averaging displacements, author proof.** Put $k_0=0$, with zero cost. For $h,s\ge0$ and $h+s\le m$, concatenating the two deterministic displacements gives $d_{h+s}(k_h+k_s)\le C A$ by (MV29). Since the positive part of the cost-centered reward is bounded by the positive part of the ordinary maximum, its negative part has expected value at most $C' A$ by (MV27). Thus there is probability at least $1/2$ of a reward at least $-2C' A$ at this displacement. By (MV28) with $\alpha=1/4$, it lies within $C w$ of $c_{h+s}$, except for $h+s=0$ where the conclusion below is immediate. Together with (MV29) this proves
$$
 |k_h+k_s-k_{h+s}|\le C w\qquad(h+s\le m).
$$
Define $v=j_m/m$ and $p_h=k_h-hv$, so $p_0=p_m=0$. If $0\le h,s<m$ and $h+s\ge m$, use the preceding estimate for the pairs $(h+s-m,m-s)$ and $(m-s,s)$ to get
$$
 |p_h+p_s-p_{h+s-m}|\le 2C w.
$$
Together the two estimates give $|p_h+p_s-p_{(h+s)\bmod m}|\le2Cw$ for every such $h,s$. Average over $s=0,\ldots,m-1$ to obtain $|p_h|\le2Cw$. For $m<h\le2m$ set $k_h=j_m+k_{h-m}$ by concatenation. We have proved
$$
 |k_h-hv|\le C w,\qquad
 \mathbb E|R_{h,0}(k_h)|\le C A\qquad(1\le h\le2m).
 \tag{MV30}
$$
The moment estimate follows by (MV29) and (MV27) as above, using the concatenation for $h>m$.

**Step 4. The tube estimates, author proof using 17.** In [17, Step 1, (BX6)](../../results/17-variance-power/boxes.md), replace the construction through (BX6) by (MV30). This holds also with $V\ge A$ and $w_m(V)\ge w$ on the right. The connections from and to the outer rows in that step use $K$ displacements of cost at most $2V+a$ at height $m$, and one remaining displacement of height at most $2m$ given by (MV30). Thus their expected negative parts are at most $C V$ directly. This replaces the second use of the geometric series in that step. For (BX7), $M=(2K+2)m$ with $2K+2$ a fixed power of two still has $D_M+e_M\le C V$ and the width and displacement comparisons there by successive doublings, exactly as in the parameter argument of 17. These doublings do not require $m$ itself to be dyadic.

This supplies all the hypotheses for Steps 2–5 of that proof. The disjoint occurrence estimate for the two selected paths, the stopping bound (ST1), the transverse traversal argument and the exponential sum over disjoint traversals use only the connections, (BX7), (AT3) with the larger parameters and the bounded means. In particular they are uniform over the means in the fixed compact interval, by the checks of [Theorem 23, Step 1](propagation.md). We obtain (BX2) and (BX3) as claimed. In (BX3) take the center of the starting interval $I_0$ as $b$ and use the terminal vertex $(y,m-1)$ for its displacement term. The adjustment in that term after division by $w_m$ is uniformly bounded since $|i-b|\le w_m$, $v\le C$ and $w_m\ge1$. This proves (MV26).
