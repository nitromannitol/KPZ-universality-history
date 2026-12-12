# Simultaneously high scores on a set of displacements

Use the selected uniform model and record heights of [the cost estimates (NY1)–(NY5)](record-cost.md). In particular $W=w_H$ and $A=A_H$. For $z\in\mathbb Z$ use the tube
$$
 |x-z-\rho s|\le R W,\qquad 0\le s\le H
$$
including first entrance in row $H$. As in [19](../../results/19-tilts/basic.md), the last weight counted is in row $H-1$.

**Proposition 2. Author claim pending checks.** For each fixed $D,F\ge1$ there are $R,p>0$ such that at every sufficiently large record $H$ the following increasing event $E_z$ has probability at least $p$, uniformly in $z$. For every $i\in[z,z+W)\cap\mathbb Z$ and every integer $d\ge0$ with $H\psi_a(d/H)\le D A$ there is a path in the tube from $(i,0)$ to first entrance at $(i+d,H)$ of centered score at least $F A$.
$$
 \inf_{z\in\mathbb Z}\mathbb P(E_z)\ge p .
 \tag{NY11}
$$

The input for the high score is the upper-support conclusion of [the quantile theorem, Theorem 28, (IGQ2)](../idle/gaussian-quantile.md). Below we use it at finitely many deterministic pairs of endpoints. Two short connecting intervals of rows handle the remaining endpoints. The slope bound in (NY3) ensures room to move both ends of a displacement while keeping its shape cost bounded.

## Proof

**Step 1. A deterministic pair of endpoints.** For each fixed $D',F'>0$ and each integer $m\in[H/2,H]$, every integer $d\ge0$ with $m\psi_a(d/m)\le D' A$ satisfies
$$
 \mathbb P\{R_0^m(d)>F' A\}\ge p(D',F')>0 .
 \tag{NY12}
$$
Indeed $m$ inherits the record bound with a fixed larger constant and $A_m\asymp A$. The variables $R_0^m(d)/A$ are tight by (NY3) and $\mathbb E|R_0^m(d)|\le a_m(d)+2D_m$. Every weak limit along records tending to infinity has unbounded lower support by (NY5) at height $m$ and $R_0^m(d)\le U_0^m$, using the upper limit inequality on closed rays. Such a limit is nonconstant. Each variable is a maximum of finitely many affine functions of independent uniforms and satisfies (IGQ1) with constant $1/A\to0$ by (NY1). By (IGQ2) every such limit has unbounded upper support. Failure of (NY12) along a sequence with probabilities tending to zero would contradict this by the lower limit inequality on the open ray above $F'$.

**Step 2. Connecting an interval to one terminal.** Fix a small constant $\lambda>0$. Let $r=2^J$ be the largest power of two at most $\lambda W$. There are deterministic integers $s,d_0$ with
$$
 s\le C\lambda H,\qquad |d_0-\rho s|\le C\lambda W
 \tag{NY13}
$$
such that, on an event of probability at least $1/2$, all starts $i=0,\ldots,r-1$ have a path with $s$ rows to the same column $d_0$ and score at least $-C_1 A$. The constants here can be fixed for all sufficiently small $\lambda$.

For each $\ell=2^j$ with $1\le j\le J$ take $h_\ell=m(\ell)$ and let $d_\ell$ be the first displacement in the consecutive interval of mean costs at most $2 A_{h_\ell}$. This interval has at least $\ell$ integers and $w_{h_\ell}\asymp\ell$ by (PF1) and bounded doubling. We have $h_\ell\le H$ for small enough $\lambda$ as in Step 1 of (NY5). By (TU1), (TU15), (NY2),
$$
 h_\ell\le C(\ell/W)H,\qquad
 |d_\ell-\rho h_\ell|\le C\ell,\qquad
 A_{h_\ell}\le B(\ell/W)^\alpha A .
 \tag{NY14}
$$
Use successive groups of $h_\ell$ rows in order of increasing $\ell$. After the preceding groups, each consecutive dyadic block of $\ell/2$ starts already has one common target. Its column is the leftmost starting column of that block plus a shift common to all such blocks. The two targets for the halves of a block of $\ell$ differ by $\ell/2$. Merge them by taking displacements $d_\ell+\ell/2$ and $d_\ell$ respectively through the next group. Both are in the chosen cost interval. This constructs the scheme, starting with singletons. The final height is $s=\sum_\ell h_\ell$ and the displacement from zero is $d_0=\sum_\ell(d_\ell+\ell/2)$, proving (NY13).

![Connections from both sets of endpoints](record-high.svg)

The two groups of short connections leave one prescribed pair in the middle. The upper group uses the same construction in reverse order.

Each required connection at scale $\ell$ has expected absolute score at most $4 A_{h_\ell}$, so the probability its best score is below $-C_2(1+J-j)A_{h_\ell}$ is at most $C e^{-c C_2(1+J-j)}$ by (TU4). There are $2r/\ell$ such connections. Taking $C_2$ large makes the total error at most $1/2$. The thresholds sum along each route to at most $C_1 A$ by (NY14) and the convergence of $\sum_{k\ge0}(1+k)2^{-\alpha k}$. This proves the claimed simultaneous estimate.

**Step 3. All relevant pairs.** Partition the starts into intervals of $r$ consecutive integers, enlarging the last interval if needed. For the terminal columns do the same within the total possible range, of length at most $C_D W$ by (TU13). Take one pair of these intervals which contains an allowed pair $(i,y)$ with $d=y-i$. Write $u$ for the first column of the starting interval and $v$ for the last column of the terminal interval. Use Step 2 from the starting interval to $u+d_0$ through the first $s$ rows and its half-turn from $v-d_0$ to the terminal interval in the last $s$ rows. Reversing the order of all counted vertices preserves the path score and the two displacement choices, since the last vertical step is excluded from the weight sum. The prescribed middle pair has
$$
 m=H-2s,\qquad d'=v-u-2d_0,\qquad
 |d'/m-d/H|\le C_D\lambda W/H .
$$
For the last bound use $|d-\rho H|\le C_D W$ and (NY13). Choose $\lambda$ small so $m\ge H/2$ and $m\psi_a(d'/m)\le(D+1)A$, using the interval of radius $\epsilon W/H$ in Step 4 of the proof of (NY3). In particular $d'\ge0$.

By (NY12) with $F'=F+2 C_1$ in the middle and Step 2 in the independent outer groups, the probability that all pairs of endpoints in these two intervals have a path of score at least $F A$ is bounded below by a fixed positive constant. We used the same pair of intermediate columns for all of them. The desired event before imposing the tube constraint follows by intersecting over the bounded number of interval pairs containing at least one required pair, using Harris's inequality for these increasing events. All probabilities are uniform for large enough records. Finally by (TU2), the probability of even one path of score at least $F A$ from the specified starts deviating by more than $R W$ from the line based at $z$ is at most $C e^{-c R}$ for sufficiently large $R$, since changing the base to $z$ costs at most $W$ and including the vertical entrance costs at most $\rho$. Choose $R$ so the error is less than half the preceding lower bound. This gives (NY11). $\square$
