# An upper bound with an arbitrary incoming path

Use the moment and top-atom hypotheses of [117](../117-limits/proof.md) and **(UM1)** on an open set of slopes. Work on a compact subset as in [186](../186-free-continuations/proof.md). Take a product slab of $T$ steps with $A=A_T$, $W=W_T=A^2$, and moving coordinates $x=(i-vt-c_*)/W$. Fix $B\ge2$ and $0<c_0<1/2$. At time $T$ take two nonempty finite lists $L,R$ of stations in $|x|\le B$, with
$$
           \max L<\min R,\qquad \min R-\max L-1\ge W/B .
$$
Give them arbitrary real offsets fixed independently of the slab. Use raw scores with the offsets added on the final cut. Let $b$ be an integer in $[c_0T,(1-c_0)T]$.

Consider the ordinary slab and also the sum of displaced experiments as in [162](../162-translated-lists/proof.md), with only sources at steps $b+1,\ldots,T$. In both cases ask for existence of a **single** station $y$ at time zero satisfying all the following.

* Both list maxima from $y$ are finite. There is a path $\gamma$ on $[0,b]$ in $|x|\le B$ that is a common prefix of some maximizing paths for the two lists.
* For a displacement, every optimizer from $y$ to the first list uses the left mark, and every optimizer to the second uses the right mark.
* The raw difference $X$ of the second and first maxima from $y$ belongs to a prescribed Borel set $I$.

Write $P_*(I)$ for the ordinary probability of existence. Write $V_*(I)$ for the sum over sources of the integrated probability of existence, with the two-variable density (AR1) of [94](../94-rectangles/proof.md) and with both unused weights still sampled. In particular for each experiment the station may be found after the whole array and all marks are given. There is no summation over choices of $y$.

**Theorem.** For large $T$, all real $z$ and $0<\epsilon\le1$,
$$
 \begin{split}
             P_*(\mathbb R)+V_*(\mathbb R)&\le C_{B,c_0},\\
   P_*([z-\epsilon A,z+\epsilon A])+V_*([z-\epsilon A,z+\epsilon A])
                        &\le C_{B,c_0}(\epsilon+W^{-\kappa}).
 \end{split}                                                  \tag{IP1}
$$
Here $\kappa>0$ is independent of $B,c_0$. The total bound in the first line is at most $C(B/c_0)^P$ with a fixed $P$, for $T\ge C(B/c_0)^P$. One may use the same upper bounds for paths with arbitrary common incoming heights at time zero as long as the maximizing conditions hold for these data and the two selected optimizers agree on $[0,b]$ inside the prescribed window. Indeed then restrict to the station of the selected paths at time zero. Every optimizer from that station extends to a maximizer with the incoming data, and the initial height cancels from the difference.

## 1. A sequence of tests

Let $D>0$ be a desired error power. Use
$$
        J=\lceil C_D\log(2T)\rceil,\qquad
        t_0=0,\qquad t_i-t_{i-1}=n_i=\lfloor b/(4i^2)\rfloor,
                              \quad 1\le i\le J .
$$
The last time is below $b/2$. All durations are at least $b/(8i^2)$ for $T$ sufficiently large. By (G2) the path window in the units of interval $i$ has radius at most $C (B/c_0)i^2$ about its nominal moving line. On this interval apply [186, (FS1)](../186-free-continuations/proof.md) with error exponent one, at
$$
                       M_i=\lceil (C (B/c_0)i)^{P_1}\rceil
$$
with constants sufficiently large. This meets the window and duration hypotheses for $T\ge C_D(B/c_0)^{P_2}$, increasing the powers to cover the logarithms. Require conditional failure probability at most $1/2$. For the terminal lists at the end of this interval take the actual optimum continuations to $L,R$ with the offsets, using all later transitions, with infeasible stations omitted. The altered layer if present is strictly later, so these rewards are fixed conditionally on all later ordinary weights and the displacement parameters. They are finite lists, since the cones through one altered layer have finite width. Empty lists need no test.

For either choice of experiment, and for each fixed source and pair of integrating coordinates in the displaced case, the probability of the first $i-1$ failures given the weights strictly after $t_{i-1}$ is at most $2^{1-i}$. Integrate the earliest test first. The failure of all $J$ tests costs $2^{-J}$. A successful source requires a mark in the backward cone of the left list in the subsequent ordinary layers, so there are at most $C T(T+BW+1)$ sources to count. The area integral is the weight variance. Thus the combined error from all failures is $O_D(T^{-D})$ for large enough $C_D$, since we may impose $B\le T$.

## 2. From any common path to a deterministic average

Suppose the required path exists and test $i$ passes. Its restriction to this interval is optimal to both induced lists from its own start. Consequently there is some cut $s$ in a deterministic set $\mathcal S_i$ of at most $C M_i$ cuts in $(t_{i-1},t_i)$ such that every station $r$ within $c W_{n_i}/M_i$ of $\gamma(s)$ reaches both original lists and every optimizer from $r$ to either original list meets $\gamma$ no later than $t_i$. This follows from optimality of each prefix to the corresponding induced reward.

All these stations give the same difference as $y$. In fact take a meeting vertex of the first-list optimizer from $r$ with $\gamma$. At this vertex the two optimal continuations differ by $X$, since the common prefix from $y$ may be used for both. Keeping the prefix from $r$ and optimizing to the second list gives difference at least $X$ at $r$. Use a second-list optimizer for the reverse bound. In the displaced case every such optimizer uses the correct mark. Its tail from the meeting can be attached to the original prefix from $y$ without changing that list's optimum. The mark is strictly after the meeting. These assertions need no uniqueness or transfer of a particular tie-breaking rule.

Put $\mathcal P_s=\{r:|x(r,s)|\le B+2\}$. The stations just obtained, reducing $c$ as necessary, are in this interval and form at least a fraction
$$
              \lambda_i=\frac{c' c_0}{B i^2 M_i}           \tag{IP2}
$$
of it by (G2). The center is itself a station and the number within any given radius is at least that radius. At a fixed $s$, for each $r\in\mathcal P_s$ use the event that this **prescribed seed** gives the condition on $X$ and, when applicable, success for the same marks. This event uses only weights strictly after $s$. Thus existence with first passing test $i$ is bounded in indicator by
$$
  \mathbf1_{\{\text{first }i-1\text{ tests fail}\}}
       \lambda_i^{-1}\sum_{s\in\mathcal S_i}
       \frac1{\#\mathcal P_s}\sum_{r\in\mathcal P_s}
                      \mathbf1_{\{\text{seed }r\text{ works at }s\}} .
                                                                  \tag{IP3}
$$
We have removed the condition on the $i$th test on the right. In expectation the first indicator can now be replaced for an upper bound by $2^{1-i}$ by §1, using $s>t_{i-1}$.

For each $s$ take the ordinary average and the displaced average with these prescribed seeds. One may extend the nonnegative displaced integral to all sources after $s$. The slab length $T-s$ is between $T/2$ and $T$, and the list and seed windows obey the hypotheses of [162, (TL1)](../162-translated-lists/proof.md) with $B$ enlarged by a fixed factor. For the full line each combined average is at most $C_B$, and for the specified interval at most $C_B(\epsilon+W^{-\kappa})$. Since
$$
                      \sum_{i\le J} 2^{1-i}
                            \lambda_i^{-1}\#\mathcal S_i
                                   \le C (B/c_0)^P ,
$$
the two bounds of (IP1) follow, taking $D$ large enough for the all-failure term. The argument also allows additional restrictions on the weights strictly after $b$ or on the displacement parameters alone. In that case keep the identical restrictions on the seed events in (IP3) and on the all-failure term if desired, without extending the source range past those restrictions.

## 3. Constants for the total mass

For the first line only, we check the dependence of (TL1) in $B$. The ordinary bound is one. In the seed proof in [162 §3](../162-translated-lists/proof.md), use the linear test with the difference of the two deterministic list maxima for a slope-$d$ affine profile subtracted. For $T\ge C B^P$ all needed communications hold, even with one forced stay. Write $U\ge1$ for one plus the maximum absolute centered kernel in units of $A$ over the enlarged windows and the neighboring seed and output stations. It has second norm at most $C B^P$ by 161. The test on the original and translated profiles is bounded in absolute value by $C U A$, using bounded $d$ for the one-site changes. The same bound holds on the initial image path from each seed by monotonicity, and the sum of the oscillations of the test on these paths over the consecutive seed interval is at most $C U A$ by the same monotonicity in the seed.

In (A3)–(A4) of [102](../102-seeds/proof.md) the centered gap sum is bounded by $2 U A$, the variation at a gap station on one initial image is at most $C U A$ and the centered seed kernel in the summation by parts is at most $U A$. Thus the centered gap term, the cost of freezing the test along each initial image, and the remaining summation by parts cost altogether at most
$$
              C\,\mathbb E[U^2] A^2
                       ((\#G)^{-1}+(\#\mathcal P_s)^{-1}),
$$
where $G$ is the unused interval between the terminal lists. The change in the linear test multiplied by $d$ costs at most $C(1+\mathbb E[U] A/\#\mathcal P_s)$ in expectation by translation and telescoping the maximum on the left list over the seeds. These are all the terms by the unbounded version in 162. The two denominators are at least $W/(C B)$ and $A^2=W$. This proves the claimed polynomial dependence after (IP3). $\square$
