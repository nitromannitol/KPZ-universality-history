# Several possible starting times on a common maximizing path

## 1. A statement local to one time interval

Use the bounded laws and compact sets of nonzero slopes of [96](../96-geometry/proof.md). Write $T,W,A,x,K$ as there. Take ordinary independent layers $(0,T]$ and at the final cut two nonempty finite lists in $|x|\le B$ with arbitrary real offsets, where $B\ge2$. No order or separation is required of these lists. For $a=1,2$ denote the lists by $J_a$ and their offsets by $q^a_j$. At a site $r$ of an earlier cut $s$ call a continuation optimal for $a$ if it attains
$$
 V_a(s,r)=\max_{j\in J_a}\{K_{s,T}(r,j)+q^a_j\}.
$$
The lists and offsets may be determined by independent later layers, in which case they are fixed by conditioning.

Choose a positive integer $p$ so large that $p\theta\alpha>1$, where $\theta$ is the spatial exponent of (G4) in 96 and $\alpha$ the upper interval exponent of (S1) in [99](../99-intervals/proof.md). Use $2p$ deterministic starts $s_i$ and short intervals $[s_i,u_i]$, $1\le i\le2p$, inside $[T/4,3T/4]$, in time order, with lengths and gaps at least $c_pT$ for some fixed $c_p>0$. For instance divide the middle half into $4p$ equal pieces and take the odd ones with inward rounding. All exponents here are independent of the fixed window sizes.

**Theorem 1.** For every $\eta>0$ there exists $\delta>0$ such that for all sufficiently large $T$ the following holds outside probability $\eta$, uniformly over the stated data. Consider any path $\gamma$ starting at some $y$ at time zero, lying in $|x|\le B$, optimal for both lists. At some $i$ the following holds simultaneously for $a=1,2$.

For **every** $r$ with $|r-\gamma(s_i)|\le\delta W$, every optimal continuation for $a$ from $(r,s_i)$ that stays in $|x|\le B$ throughout $[s_i,T]$ meets $\gamma$ on $[s_i,u_i]$.

The assertion remains valid on intervals of any fixed comparable length with the given scales, with constants adjusted for the comparison bounds and the choice of the starts. In this statement 'meeting' means sharing a vertex, including at the two ends of the specified interval. We need the confinement assumption only for alternative paths that are to be excluded. The starting site $y$ and the entire common path may be selected after inspection of the layers. The assertion is conditional on any fixed choice of the two terminal potentials. It does not claim the same event simultaneously for all choices made using the tested layers.

## 2. Separated intervals and independent replacements

If the conclusion fails, for some $\gamma$ and at each $i$ there is a competing optimal path from such an $r$, staying in the specified window and disjoint from $\gamma$ on $[s_i,u_i]$. At least $p$ of these alternatives use one and the same list. First we prepare tests for the $2p$ time intervals without using any terminal potentials.

Except on probability at most $\eta/5$, any disjoint pair of geodesics crossing one of these intervals in the window has, on that interval, a separation at some time greater than $\lambda W$, for a fixed $\lambda>0$. Indeed (G4) gives the required common lower score bound on them at a cost that can be made arbitrarily small, and (Q1) in [100](../100-separation/proof.md) then applies by comparability of the scales and a finite union. Decrease $\lambda$ to be less than one. By (G3)–(G4), except on another event of probability at most $\eta/5$, their oscillations in $x$ on subintervals of length at most $2hT$ are at most $\lambda/1000$ once $h>0$ is sufficiently small. To see this, bound the two pieces complementary to a subinterval from above, giving a common lower bound on that subinterval, then use (G3) to bound its diameter. Fix also a constant $C_0$ for the upper and spatial Hölder estimates and lower bounds of (G4) for the full array on $|x|\le B+2$, lengths at least $c_p T/2$, losing at most $\eta/5$.

Divide each $[s_i,u_i]$ into intervals with lengths between $hT/2$ and $2hT$, with integer endpoints for large $T$. Take $h$ small enough for this and the oscillation bound above. Make a fixed grid on $[-B-1,B+1]$ of spacing at most $\lambda/1000$ with $O_B(1/\lambda)$ sites. For each short interval and each such center consider the window of radius $\lambda/50$ in $x$ and the tube of radius $3\lambda/50$. A separated pair as above stays throughout some short interval in two windows with centers at distance at least $\lambda/2$. Both windows include the relevant path positions at its two cuts. The two tubes are disjoint. We use only intervals and windows from these finite choices.

For each window on each short interval make a full array on that interval by retaining the original weights in its tube and using a separate independent copy outside. Only the counted layers enter. For the chosen window require equality on the two window cuts, at **all** pairs of sites there, between the ordinary full kernel, the tube-restricted kernel and the newly completed full kernel. The failure probability is at most
$$
             C\exp\{-c(\lambda h^{-\xi_1})^{\theta_1}\}
 \tag{B1}
$$
for some $\xi_1,\theta_1>0$ once $h$ is small. In both full arrays launch selected stationary paths backwards from transverse locations $\pm2\lambda/50$ relative to the center at the final cut. By [96, §3](../96-geometry/proof.md) and (G2), each remains within $\lambda/100$ of its line except at the stated cost (decrease the displacement tolerance slightly for rounding). Use independent extensions as needed. Between sites in the two cut windows, a maximizing path making an excursion beyond a ray meets it at both ends of such an excursion. Replacing between meetings by the ray gives the same score. This yields a maximizing path within the tube in each full array, even with ties. The tube kernels are identical there, proving (B1). As there are $O_{B,p,\lambda}(1/h)$ choices, decrease $h$ so all equalities hold at additional cost at most $\eta/5$, and fix it. All constants below may depend on these choices. We use this simultaneous event to obtain implications and apply independence **without** conditioning on the event.

## 3. Tests at successive departures

Fix the repeated list $a$, the $p$ chosen indices and one short interval with two windows at each, recording which window is used by $\gamma$. Relabel these short intervals as $[b_l,e_l]$, $1\le l\le p$, in increasing order, and the corresponding windows as $I_l$ for $\gamma$ and $I'_l$ for its competitor. Write $t_l$ for the original $s_i$ belonging to the $l$th choice. Thus $t_l\le b_l$ and $t_l-e_{l-1}\ge c_p T$ with $e_0=0$. The gaps between the short intervals are called gaps below, including those at the two ends of $[0,T]$.

For a prescribed initial site $y$ define the following maxima, composing kernels by maximizing over intermediate sites and adding the indicated terminal offsets.
* $U_0(y)$ uses the completed full kernels for $I_j$ on all $p$ intervals, with both endpoints of each interval in its window, the original full gap kernels in between and the final list $a$.
* $U_l(y)$ uses the same restrictions and completed kernels on the intervals before $l$. On interval $l$ it uses the completed kernel for $I'_l$ with both endpoints there. After $e_l$ it uses the **original unrestricted** kernel to the final list $a$. Gaps before interval $l$ are ordinary full kernels.

All relevant pairs in the compositions communicate at large $T$. On the equality event of §2 each of these values is at most $V_a(0,y)$. In the indicated failure of Theorem 1 at $y$, the first value attains it by using $\gamma$. At the $l$th departure, let $r$ be the competing start at time $t_l$, with $|r-\gamma(t_l)|\le\delta W$, $\delta\le1$. From the station of $\gamma$ at $e_{l-1}$ continue optimally to $r$, then follow its competing path. Keep the prefix through $e_{l-1}$ unchanged. The loss on the changed link is at most $C_0 A\delta^\theta$ by (G4) since the old link was maximizing and has duration at least $c_p T$. The new continuation from $r$ is optimal for $a$, so is within $C_0 A\delta^\theta$ from below of the value from $\gamma(t_l)$ by (G4) to the original final site of $\gamma$. The new path satisfies the two window constraints at the $l$th interval even when $b_l=t_l$. Consequently
$$
       0\le U_0(y)-U_l(y)\le 2 C_0 A\delta^\theta\qquad(1\le l\le p).
 \tag{B2}
$$
There is no need for this competitor to use any of the later windows.

Take a grid of at most $C_B/\delta$ initial sites within $|x|\le B+1$, including a site $y'$ within $\delta W$ of each eligible $y$ for large $T$ at fixed $\delta$. Changing the input from $y$ to $y'$ in any $U_l$ costs at most $C_0 A\delta^\theta$, by using the first gap of duration at least $c_p T$, in both directions. Thus the event implies
$$
                |U_l(y')-U_0(y')|\le 4 C_0 A\delta^\theta
                    \qquad(1\le l\le p).
 \tag{B3}
$$

Fix the grid site and all the discrete choices. The completed array for $I'_l$ uses the original weights of its tube on $(b_l,e_l]$ and its own replacement variables. Integrate these variables together, in the order $l=1,\ldots,p$. At step $l$, $U_0$ and all $U_j$ with $j>l$ are measurable without these variables. In fact they use the other completed array on this interval with original weights only in the disjoint tube for $I_l$. The gaps exclude the counted layers of the short interval. The offsets on the two windows of the $l$th test supplied by the prefix and suffix of $U_l$ are also fixed in this conditioning. Hence its conditional probability in (B3) is at most $C_1\delta^{\alpha\theta}$ by (S1), at the fixed short duration with scales comparable up to constants depending on $h$. This holds for sufficiently small fixed $\delta$ and sufficiently large $T$, uniformly over the offsets and interval center. In particular it also holds when the suffix uses original weights in the **later** competing tubes. Successive integration gives an upper bound $(C_1\delta^{\alpha\theta})^p$ for (B3). This order of integration matters.

The number of choices before gridding is bounded independently of $\delta$. With the grid, the bound is $C_2\delta^{p\alpha\theta-1}$. Take $\delta$ sufficiently small to make it at most $\eta/5$ and then take $T$ large. Combining with §2 proves Theorem 1. The failed assertion in the original array does not involve auxiliary completions, so the bound on the joint space gives the desired marginal bound.

## 4. What is preserved at a mark

Suppose a later experiment applies the displaced update of 94 strictly after this interval. Fix two lists with offsets at a still later cut. At time $T$ form the two potentials by optimizing from each station to the corresponding later list, including all intervening transitions and offsets, with a common plane subtraction. They can be restricted to a window by omitting sites outside. Suppose the following hold.
1. A common maximizing path $\gamma$ on $[0,T]$ lies in the window and is part of maximizers for both later lists with the given earlier data.
2. All maximizing paths for the later lists with those earlier data use the prescribed left and right marks respectively.
3. From every seed to be tested at the times $s_i$ within distance $\delta W$ of $\gamma(s_i)$, all optimizers to either later list remain in the window until $T$. The two potentials include their stations there and $\gamma(T)$.

On the event of Theorem 1, take its indicated $i$. Every maximizing continuation from each of the specified seeds meets $\gamma$ before the mark. In fact its path through $T$ maximizes for the corresponding potential on the first interval. At a meeting, exchange the continuation onto $\gamma$ with its original earlier data. Both tails are maximizing for the same later list from the meeting station, so this gives another optimizer with those data. By item 2, the new optimizing continuation must use the same mark. Thus the two lists succeed for every one of these single seeds. With a successful mark the difference of the two maxima does not depend on the seed. They have identical incoming maximum at the altered pair, and their difference is the difference of the two integration variables plus the difference of the two optimal rewards from the marked sites to the lists, excluding the marked layer. This reasoning also applies to a tied optimum with several possible earlier paths.

A similar exchange with just one list gives the same maximizing continuation property for any condition that holds for all of its maximizers and concerns only layers **after** the meeting. No conclusion that a prescribed tie-breaking choice persists under every change of the seed is needed here.
