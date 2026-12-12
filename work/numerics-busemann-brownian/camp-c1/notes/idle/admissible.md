# Width-scale coalescence for admissible paths

Use the phase realization of [Proposition 3](stabilization.md) at the selected direction $t_*$, with iid uniforms $U_z$ and cocycle $B_a$ of horizontal mean $a$. A step $z\to w$ is admissible if $B_a(z,w)<1$. Its phase score is $\{U_z-U_w\}$. Thus every admissible path has sum of its phase scores exactly $B_a$ between its ends. Concatenations of admissible paths at a common vertex are admissible.

Assume [(WC1)](../../results/21-counts/growth.md) at this one mean, for $0<\alpha<1$. Put $W=w_T$ and $A=A_T$. For each $i$ write $\mathcal E_T(i)$ for the set of first entrance columns into row $T$ by admissible paths from $(i,0)$. Use $\mathcal A_T^\circ(i)$ for the analogous set of first coordinates on antidiagonal level $T$ starting at $(i,-i)$. All statements here are author arguments pending checks.

**Theorem 37.** For each fixed $D>0$, the maximum number of vertex-disjoint admissible paths from starts $0\le i\le D W$ to the indicated cut has a stretched exponential tail uniformly in $T$, for either of the two choices of starts and cut. The same holds for the number of distinct sets among $\mathcal E_T(i)$ in this range, and likewise for $\mathcal A_T^\circ(i)$. There are constants $c,C>0$ such that for every $n\ge1$,
$$
 \begin{split}
 c\min(1,n/W)&\le\mathbb P\{\mathcal E_T(0)\ne \mathcal E_T(n)\}
             \le C\min(1,n/W),\\
 c\min(1,n/W)&\le\mathbb P\{\mathcal A_T^\circ(0)\ne\mathcal A_T^\circ(n)\}
             \le C\min(1,n/W),\\
 c\min(1,n/W)&\le\mathbb P\{\kappa_T((0,0))\ne\kappa_T((n,-n))\}
             \le C\min(1,n/W).
 \end{split}\tag{IAC1}
$$
Here $\kappa_T$ is the selected clock index of [Theorem 18](clock-basins.md). In particular $p_T^\circ\asymp 1/w_T$ given (WC1). Every pair of sets that differ has different minima or different maxima. Uniformly for both types of starts, with $S_i$ denoting their actual sites,
$$
 \mathbb E\sum_{0\le i<D W}
     |Q_{S} B_a(S_i,S_{i+1})|\le C_D
 \tag{IAC2}
$$
for the cut rotation of the lower set $S$ of rows $<T$ in the first case and levels $\le T$ in the second. The same bound holds for each fixed positive moment of the sum.

The proof uses the disjoint occurrence argument of [21](../../results/21-counts/counts.md). Here the high-score events are functions of the independent phases with no coordinatewise monotonicity. I use the general disjoint occurrence theorem of [D. Reimer, Proof of the Van den Berg–Kesten Conjecture, 2000](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/proof-of-the-van-den-bergkesten-conjecture/8732DD27B55177AA737CC41A423186F2) on a finite product of finite sets.

![Entering columns and exchanging two admissible paths](admissible.svg)

## Proof

**Step 1. Comparison of free scores on independent phases.** For a path from $(i,0)$ up to first entrance at $(y,m)$ write
$$
 R^\circ(\pi)=
   \sum_{(z,w)\in\pi}\{U_z-U_w\}-a(y-i)-m\mathfrak b(a).
$$
In maxima over any finite set of starting columns and a common finite set of allowed terminal columns, the vector of free maxima at these starts can be coupled to the ordinary vector within one in every coordinate having a nonempty path family. In fact choose terminal rewards
$$
 H_y=U_{(y,m)}+\lfloor -a y-U_{(y,m)}\rfloor .
$$
Then $-ay-1<H_y\le-ay$. Computing the maximum of phase path sums plus $H_y$ gives at each parent the least number with the parent's fractional part at least the maximum of the permitted children's heights. This is the latter maximum plus a uniform translation modulo one of the fresh parent phase. Hence given the terminal rewards the recursion has the ordinary law with iid uniforms as in [(IP2)](labels.md), restricted to the permitted paths. Both the phase free score and the ordinary free score with terminal rewards $-ay$ differ from their respective values with $H_y$ by a quantity in $[0,1]$. Adding $a i-m\mathfrak b(a)$ proves the comparison. It gives probability bounds for unrestricted terminal maxima by exhausting the terminal columns.

For a starting interval of at most $w_m$ columns this implies
$$
 \begin{split}
 \mathbb P(\exists\pi:\ R^\circ(\pi)>z A_m)&\le C e^{-cz},\qquad z\ge1,\\
 \mathbb P(\exists\pi:\ R^\circ(\pi)>-A_m)&\le 1-p
                      \qquad(m\ge m_0)
 \end{split}\tag{IAC3}
$$
by (TU2) and (WC3) with negative threshold $-2A_m$, since $A_m$ grows by (WC2). The existence of $j$ vertex-disjoint such paths in the second line has probability at most $(1-p)^j$. Indeed first restrict to finitely many columns, and require paths whose strict score inequality is certified by the first $b$ binary digits of the phases at their vertices. These events are on a finite product with arbitrary disjoint witnesses, using separate vertex sets that include both endpoints of the paths. Apply Reimer's theorem repeatedly, since disjoint witnesses for $j$ paths supply disjoint witnesses for one and the remaining $j-1$. Let $b\to\infty$ and then exhaust columns. Every finite witnessing path eventually certifies the strict inequality, as no pair of neighboring phases tie almost surely. This applies to the events without a monotonicity assumption on the phase scores.

**Step 2. Single-start confinement.** For any $1\le m\le T$ and $R\ge1$,
$$
 \mathbb P\{\exists y\in\mathcal E_m(i): |y-i-\rho m|>R W\}
      \le C e^{-cR^\nu}
 \tag{IAC4}
$$
for some $\nu>0$. Indeed by [(IP1)](labels.md), conditionally on the upper profile the set is coupled in law to a subset of the ordinary entrances with real deficit at most one. The proof of [(PF16)](../../results/20-profile/exits.md) bounds the latter displacements by $R w_m$ except on probability $C e^{-c R^\nu}$. Specifically, an entrance of deficit $\le1$ has ordinary centered score plus its upper profile at least the reference score to $j_m$ minus one. Apply (TU2) to the centered path, (PF17) to the profile and (TU4) to this reference, as in (PF16), using $A_m\ge1/4$. Then $w_m\le C W$ by (WC2). The sets are finite by (IP1).

For $0\le i\le D W$ all entrance sets at each fixed height lie between the leftmost entrance from the first start and the rightmost entrance from the last start. Any reversal forces a meeting by planarity, and exchanging suffixes gives access to the more extreme endpoint. Consequently at any prescribed list of $l$ heights $\le T$, all such entrances are within $C_D R W$ of $\rho m$ at their respective heights, except on probability $C l e^{-c R^\nu}$.

For the full height $T$, all these admissible paths have centered phase scores at least $-C_D R A$ except on probability $C e^{-c R^{\nu'}}$. In fact their phase score equals $B_a$ between their endpoints. With reference $(j_T,T)$ the centered variable from zero is bounded by (PF16), the centered starting profile by (PF2) and (WC2), and the upper centered profile on the event of confinement by the same bound on an interval of length $C_D R W$. For the two-sided version of (PF2) on an interval $[0,n]$ use $S_i^a=S_n^a+H_{i-n}^a\circ T_{n e_1}$, where the last operator translates the origin to $n e_1$. The profile there has scale at most $C_D R^\alpha A$, so the stretched exponential bound at threshold $R A$ follows since $\alpha<1$. This uses the stationary profile bound of [20](../../results/20-profile/proof.md).

**Step 3. Counting disjoint paths between rows.** Suppose there are $l$ vertex-disjoint admissible paths from these horizontal starts, so $l\le 1+D W$. Consider large $l$ and take $R=l^\delta$, $L=\lceil l^{1/4}\rceil$, with $0<\delta<\min(1/16,(1-\alpha)/8)$. Divide the $T$ rows into $L$ slabs of heights $m_j$ equal to $m=\lfloor T/L\rfloor$ or $m+1$. As $W\le C T$, all heights tend uniformly to infinity with $l$. By Step 2, except on probability $C L e^{-c R^{\nu'}}$ after reducing $\nu'$, each first entrance to a subslab and to the final row is within $C_D R W$ of the corresponding deterministic center, and the total scores are at least $-C_D R A$. By (WC2), $W/w_{m_j}\le C L$, $A/A_m\le C L^\alpha$ and $A_{m_j}\asymp A_m$.

Cover the allowed starting columns at each subslab by at most $C_D R L$ intervals of at most $w_{m_j}$ columns. By the first line of (IAC3) except on probability $C_D R L^2 e^{-c l^{1/8}}$ all phase scores in each subslab beginning in its intervals are at most $l^{1/8} A_{m_j}$. Each full admissible path has phase scores adding exactly through the successive entrances. If it has $r$ segments of scores strictly above $-A_{m_j}$, this gives
$$
 -C_D R L^\alpha A_m\le C r l^{1/8} A_m-c(L-r) A_m .
$$
Since $R L^\alpha=o(L)$, we have $r\ge c' L l^{-1/8}$. Some subslab has at least $c' l^{7/8}$ of these high segments, hence one starting interval has at least $c'_D l^{7/8}/(R L)\ge l^{1/2}$. They are vertex-disjoint. Apply the second part of (IAC3) with the disjoint bound and sum over at most $C_D R L^2$ intervals. This proves a stretched exponential tail for the horizontal disjoint count.

**Step 4. Antidiagonal cuts.** We explain the transfer to antidiagonal starts $(i,-i)$, $0\le i\le D W$. A finite admissible path can be extended to any higher row by taking the recovering path at its last point. Those paths reach all rows almost surely by [05](../../results/05-slab/proof.md) and translation. Choose $T'=\lfloor T/(2(1+\rho))\rfloor$. For large $T$, all admissible paths under consideration have first entrances to rows $0$ and $T'$ with columns respectively in $[0,C_D W]$ and $[0,T-T']$ except on probability $C e^{-cT^\sigma}$ for a fixed $\sigma>0$.

For the row-zero bound, the rightmost column is bounded by the rightmost possible first entrance from the last start by planarity and exchange. For $i_*=\lfloor D W\rfloor>0$ its displacement has the bound (IAC4) at its own width $w_{i_*}$ with center $\rho i_*$. Since $w_j\le C j^{3/4}\log(2j)^{1/4}$ by [Theorem 34](late.md) and $W\ge c T^\eta$ by (WC2), we have $W/w_{i_*}\ge c_D T^{\sigma'}$ for some $\sigma'>0$ at large $T$. For the row-$T'$ bound use the same last start and height $T'+i_*$, with $w_{T'+i_*}\le C W$. The gap from $i_*+\rho(T'+i_*)$ to $T-T'$ is at least $T/3$ for sufficiently large $T$, and $T/W$ has a positive power lower bound. These arguments include a path with a long consecutive horizontal run, since one can always extend it before testing the first entrance.

Hence on this event the antidiagonal paths to level $T$ all cross both rows up to and including their first entrances. In fact an extension reaching row $T'$ by level $T$ reaches it on the given prefix. Truncate to the pieces between these rows. Disjoint paths remain disjoint. Since $w_{T'}\asymp W$ by (WC2), Step 3 applies. The exceptional probability can be absorbed in the claimed tail using $l\le1+D W\le C_D T$. Bounded heights follow by enlarging constants.

For a single start on an antidiagonal, all admissible terminal positions are within $C R W$ of the characteristic center $i+t_*T$ except on probability $C e^{-cR^\sigma}$. To verify this, translate to $i=0$. For $R W\ge T$ there is nothing to show. Otherwise take rows
$$
 m_-=\max(0,\lfloor T/(1+\rho)-R W\rfloor),
 \qquad m_+=\lceil T/(1+\rho)+R W\rceil .
$$
Use (IAC4) at the two positive heights with width at most $C W$ by (WC2); at row zero use the starting point. With errors of the claimed size their first entrance levels bracket $T$, since the errors in displacement can be taken at most $(1+\rho)RW/2$. Thus every path at level $T$ has second coordinate between $m_-$ and $m_+$ and satisfies the bound on its first coordinate.

**Step 5. Sets and changes.** For either start and cut convention let $A_i$ be its finite nonempty set of admissible terminal indices. Both $\min A_i$ and $\max A_i$ are nondecreasing in $i$. More precisely for $i<j$, if $b\in A_i$, $c\in A_j$ and $b>c$, then paths realizing that pair meet, so $b,c\in A_i\cap A_j$. For horizontal starts this includes the case when the path from the earlier start has reached row $T$ before the other's starting level, since in that case it cannot end strictly farther right.

For each distinct value of $\min A_i$ choose one realizing path. These paths are pairwise disjoint, since a meeting would give access to the smaller minimum from the start of the larger one. The same is true for distinct maxima. If two sets have identical minima and maxima, the exchange property forces them to coincide, by testing each interior point against the appropriate extreme of the other set. Thus the number of distinct sets is at most the sum of the two disjoint counts, and the number of changes between consecutive starts is the number of distinct sets minus one. By translation the probability that one pair of consecutive sets differs is at most $C/W$. A union over $n$ consecutive pairs gives the upper bounds for both sets in (IAC1). The clock index depends only on the set and the terminal weights by (IBS3), proving its upper bound.

For the lower bounds, at start distance $\ge C W$ the sets are disjoint with probability at least $1/2$ by (IAC4) and the single-start bound in Step 4. This applies also to the two clock indices. Subdivide a distance $n\lceil C W/n\rceil$ into equal lengths $n$ and use translation and a union bound to give each lower bound in (IAC1).

**Step 6. Rotations.** In the antidiagonal case the projected increment is the difference of the two clocks by (IC1). It vanishes whenever the two sets coincide and has absolute value at most one. For horizontal first entrances, the clock is the least crossing increment among all admissible paths by [Proposition 4, Step 3](cuts.md). The crossing edge into a given terminal is the same vertical edge for every path, so the minimum also depends only on its terminal set and the common edge weights. The bound follows from the same counting argument and a possible extra endpoint. This proves (IAC2).

## Scope

These estimates concern vertex-disjoint admissible paths and the number of different sets. A single set can contain several terminals. A clock change on a macroscopic interval is still possible with order-one probability, and (IAC2) does not give the covariance of the unprojected increments.

