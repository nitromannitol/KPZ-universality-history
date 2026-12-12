# Counting entrance columns as the starting point and mean both vary

Use the uniform vertex model and **common real weights** of [Theorem 29](separation.md). Assume [(MV42)](annuli.md) on a compact interval $J$ of horizontal means with nonempty interior. Thus for some $0<\beta<1$ and fixed $c,C>0$,
$$
 c n^\beta \le \mathbb E|B^p(0,ne_1)-p n|\le C n^\beta
 \qquad(p\in J,\ n\ge1).
 \tag{MV76}
$$
Use a compact subinterval $I$ of the interior, enlarging it slightly within the interior when needed. The hypothesis (MV76) is unproved near the selected mean. Write $K_h^p(i)$ for the first entrance column on row $h$ of the recovering path from $(i,0)$, and $M_p(W)$ for the first dyadic height with $w_h(p)\ge W$.

**Theorem 32. Conditional author proof pending check.** For some $\eta>0$, for $a\in I$, $W\ge1$, $h=M_a(W)$ and any fixed countable set $\mathcal P$ of means in $[a-\eta W^{\beta-1},a+\eta W^{\beta-1}]$, the count
$$
 Z=\#\{K_h^p(i): |i|\le W,\ i\in\mathbb Z,\ p\in\mathcal P\}
 \tag{MV77}
$$
has all positive moments bounded uniformly in $W,a,\mathcal P$. In particular the nonincreasing function $p\mapsto K_h^p(0)$ defined first at a countable dense set and extended by right limits has a uniformly bounded expected number of jumps in this window. The extension agrees with the original at each fixed mean almost surely.

For $k\ge1$ and $d>0$ sufficiently small let
$$
 E_k(p,d)=\left\{B^{p+d}(0,ke_1)\ne B^p(0,ke_1)\right\}.
$$
Then
$$
 \int_I \mathbb P(E_k(p,d))\,dp
 \le C\min\left(1,(d k^{1-\beta})^{1/(2-\beta)}\right).
 \tag{MV78}
$$
The same bound applies to a shift in the opposite direction. At fixed $k$ the support in $I$ of the random Stieltjes measure $d_p B^p(0,ke_1)$ has upper box dimension at most $(1-\beta)/(2-\beta)$ almost surely, using the right-continuous version. At $\beta=1/2$ this conditional bound gives $1/3$.

## Proof

**Step 1. Uniform scores in both slabs.** Use [(DL5)](../direction/balanced.md), so that $w_h,w_{2h}\asymp W$ and $A_h,A_{2h}\asymp W^\beta$ at $a$ by bounded ratios for doubled heights and bounded initial width. Write $z=(j_{2h},2h)$ with all ordinary parameters at $a$. Use the centered cocycle
$$
 H^p(x,y)=B^p(x,y)-a(y_1-x_1)-\mathfrak b(a)(y_2-x_2)
$$
with a common centering. Fix a small $\epsilon>0$ and let $R\ge1$. Except on probability $C_s R^{-s}$ for each fixed $s>0$, simultaneously at the two extreme means $b_\pm=a\pm\eta W^{\beta-1}$ we have
$$
 \begin{split}
 |H^{b_\pm}(0,(i,0))|&\le C R W^\beta \qquad (|i|\le W),\\
 |H^{b_\pm}(z,(y,2h))|
 &\le W^\beta\{R+(\epsilon+\eta)|y-j_{2h}|/W\}\qquad (y\in\mathbb Z).
 \end{split}\tag{MV79}
$$
Indeed use [(MV38)](linear.md) at both means on intervals of length $W$ and on increasing dyadic intervals centered at $j_{2h}$, as in the proof of [(DN11)](../direction/counts.md). More explicitly, the dyadic terms at distances in $[2^j W,2^{j+1}W]$ for the centered fluctuations cost at most $C_q(2^{j\beta}/(R+\epsilon 2^j))^q$, summing to $C_{q,\epsilon} R^{-(1-\beta)q}$. The deterministic change in centering contributes $\eta |y-j_{2h}| W^{\beta-1}$. Since both sets of increments are horizontal, monotonicity gives the same bounds simultaneously at every mean under consideration.

By domination $H^p(0,z)\ge R_0^{2h}(j_{2h})\ge-C R W^\beta$ for all $p$ except on an exponentially small probability in $R$, by [15, (AT5)](../../results/15-all-lengths/proof.md) and the first norm bound $3 A_{2h}$ for that ordinary reward. Hence the score at $a$ along every path in (MV77) from $(i,0)$ up to its first entrance $(y,2h)$ is
$$
 H^p((i,0),(y,2h))
 \ge -C R W^\beta-(\epsilon+\eta)W^{\beta-1}|y-j_{2h}|.
$$
On the other hand by [(TU2)](../../results/19-tilts/basic.md) the score is at most
$$
 C' R W^\beta - c W^{\beta-1}
     \max_{(x,r)} |x-r j_{2h}/(2h)|
$$
except on an exponentially small probability in $R$. Cover the possible starts by a bounded number of intervals of at most $w_{2h}$ columns. The vertical last step can be included by boundedness of $j_{2h}/(2h)$. Choose $\epsilon,\eta$ so that $\epsilon+\eta<c/2$, taking $\eta$ small enough to keep all labels in the allowed interior. We obtain confinement within $C R W$ of the indicated line and a lower score bound $-C R W^\beta$ simultaneously for all these paths.

Each path also has a score at least $-C R W^\beta$ on **each** of the two $h$-slabs, with the same type of error probability. To see this, each half has upper score at most $C R W^\beta$ by a fresh use of (TU2), covering the starts on rows zero and $h$ by at most $C R$ deterministic intervals of width $w_h$. Subtract this upper bound from the full lower bound. Slab scores omit the upper entrance weight and include the lower one.

**Step 2. Counts.** For each fixed large integer $l$ put $R=l^\delta$ for $0<\delta<\min(1/16,(1-\beta)/8)$. In either of the two slabs in Step 1 the probability of $l$ vertex-disjoint paths satisfying these confinement and score bounds is smaller than $C_s l^{-s}$ for every $s>0$. This is the disjoint occurrence part of [(DN12)](../direction/counts.md), applied to the collection of high paths, with the following details to specify the uniformity.

There are at most $C R W$ possible starting columns on either slab, so one may assume $l\le C R W$ and hence $h\ge c l^{1-\delta}$ by (TU1). Split the slab into $L=\lceil l^{1/4}\rceil$ parts of heights $m=\lfloor h/L\rfloor$ or $m+1$. Within any part the allowed initial columns can be covered by $C R L$ deterministic intervals of its width, by (DL5). Also $A_m\asymp A_{m+1}$ and $A_h/A_m\le C L^\beta$. By (TU2), except on probability $C R L^2 e^{-c l^{1/8}}$, every score in each such part is at most $l^{1/8}$ times its own cost. Each high path has more than $-A_{m'}$ in at least $c L l^{-1/8}$ parts of their respective heights $m'$, since the total score in units $A_m$ is at least $-C R L^\beta$ and $R L^\beta=o(L)$. Of $l$ such disjoint paths, at least $c l^{7/8}$ have such segments in a single part. At least $c l^{7/8}/(R L)\ge l^{1/2}$ are in one starting interval of that part. The probability that even one such path exists in the specified part and interval is at most $1-c_0$ by [(DK7)](../direction/barriers.md). These are increasing events and the segments are disjoint witnesses. As in the disjoint occurrence proof of (DN12), applying the product inequality to finite column and binary digit cutoffs, then passing to the limit, bounds the probability of the specified number by $(1-c_0)^{\lfloor l^{1/2}\rfloor}$. Sum over at most $C R L^2$ choices. This proves the stated bound.

Choose any finite collection with distinct entrance columns on row $h$. Order its paths by declaring one smaller than another when their vertex sets in rows $[0,h)$ are disjoint and the former lies to the left. Disjoint paths have the same order in all these rows, by the vertical connecting steps. This is a strict partial order. A chain has disjoint first segments. In an antichain any two first segments intersect. Their second segments in rows $[h,2h)$ must be disjoint, because after meeting before row $h$ the paths have different entrances on row $h$, and another meeting would give two different ordinary geodesics between the two meetings. Almost sure uniqueness holds simultaneously for all finite endpoint pairs.

If each slab has disjoint count less than $l$, both chains and antichains have length less than $l$. Grouping by the length of the longest chain ending at each element gives fewer than $l^2$ paths. Applying the estimates of Step 1 at $R=l^\delta$ and the preceding disjoint bounds in each slab therefore gives $\mathbb P(Z\ge l^2)\le C_s l^{-s}$ for every $s$. The argument on arbitrary finite subsets also handles a countable collection. This proves (MV77).

**Step 3. Changing the mean.** First take all maps on a countable dense set of means and extend by right limits. At each fixed mean the extended edge increments agree almost surely with the originals by monotonicity and convergence of both horizontal and vertical means. The same holds for the entrance column because decisions up to it use finitely many comparisons without ties. We can include the two deterministic window endpoints in the countable set. The number of jumps of the nonincreasing entrance column in the window is at most the number of distinct values there, up to harmless endpoint conventions, and has bounded mean by Step 2. The expected counting measure of jumps has no atom at any deterministic interior point by the same continuity argument on both sides.

For use here and below, at every $p$ in the window around $a$,
$$
 w_{M_a(W)}(p)\asymp W
 \tag{MV80}
$$
uniformly. Indeed use the inverse $\rho$ of $G'$ and $L_p(d)=\rho(p-d)-\rho(p+d)$ from [the balanced point proof](../direction/balanced.md). At $h'=M_p(W)$ we have $w_{h'}(p)\asymp W$ and $A_{h'}(p)/w_{h'}(p)\asymp W^{\beta-1}$. By (DL9), $L_p(W^{\beta-1})\asymp W/h'$ for sufficiently large $W$. The corresponding relation at $a$ and doubling (DL10) compare the two lengths by inclusion of intervals and thus give $h'\asymp h$. Now use (DL5). Bounded values of $W$ follow from uniform boundedness of the first height on bounded width ranges, which follows from (TU1).

Partition $I$ into intervals of length at most $\eta W^{\beta-1}/2$ with at most $C W^{1-\beta}$ pieces. In each choose the center $a$ and use $h=M_a(W)$. Suppose $d\le\eta W^{\beta-1}/2$, so the shift stays in the window from (MV77). At a deterministic $p$ in this piece, except on probability $C k/W$, the two paths from columns zero and $k$ at mean $p$ have the same entrance at row $h$ by [(DN10)](../direction/counts.md) and (MV80). If additionally neither entrance changes when the mean shifts from $p$ to $p+d$, then the increment is unchanged. Indeed both pairs recover to that common point, so their differences are the same difference of ordinary passage values. For either starting column the integral over $p$ in the piece of the change probability is at most $C d$, by Tonelli with the expected jump counting measure just obtained and translation invariance. Thus
$$
 \int_I \mathbb P(E_k(p,d))\,dp\le C(k/W+d W^{1-\beta}).
 \tag{MV81}
$$
For $d k^{1-\beta}$ small take $W=k(d k^{1-\beta})^{-1/(2-\beta)}$, for which the restriction on $d$ holds. Otherwise use the trivial bound. The negative shift is identical with the interval reversed. This proves (MV78).

For the support assertion work on a slightly larger compact interval. At grid spacing $\delta>0$, every occupied grid interval for the Stieltjes measure gives $E_k(p,4\delta)$ at all $p$ in the open grid interval immediately to its left. To include endpoints one may use closed grid intervals, with at most two counts for an atom at a shared endpoint. Thus the expected number of positive-mass intervals intersecting $I$ is at most $C_k\delta^{-1+1/(2-\beta)}$ by (MV78). Intervals meeting the support are covered by these and their immediate neighbors, taking positive-mass intervals also immediately outside $I$. On dyadic grids, Markov's inequality and summability with any positive exponent loss give the stated almost sure upper box dimension.
