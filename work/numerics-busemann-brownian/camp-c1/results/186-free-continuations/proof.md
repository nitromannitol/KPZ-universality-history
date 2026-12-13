# Alternative starts for terminal rewards at arbitrary distances

Assume (UM1) on an open set under the weight hypotheses of [117](../117-limits/proof.md). Use the compact and moving coordinates of [161](../161-conditional-motion/proof.md), with $T$ steps, $A=A_T$, $W=A^2$, $x=(i-vt-c_*)/W$. The centered kernel $K_{s,t}(i,j)$ charges arrivals. At time $T$ take two finite lists with real offsets, with no restrictions on their stations. Maximize the centered score plus offset in each list, omitting unreachable members. The lists may coincide. The data are fixed or supplied by independent later layers. One may equally use raw scores, changing the offsets by the terminal plane. An optimal path here requires a finite value.

**Theorem.** There is $\eta>0$ with the following property for every prescribed $K_0>0$. Take large integer $M$, $T\ge C_{K_0}M$ and $1\le L\le M^\eta$. There is a deterministic set of at most $C_{K_0}M$ cuts $s$ strictly inside this slab. Except with probability at most $C_{K_0}M^{-K_0}$, every path $\gamma$ optimal from its initial station for both lists and lying in $|x|\le L$ throughout has the following property at some one of these cuts. Every station
$$
                  |r-\gamma(s)|\le c_{K_0} W/M             \tag{FS1}
$$
can reach both lists. Every optimal path from each such station to either list meets $\gamma$ between $s$ and $T$, inclusive. In particular the conclusion is simultaneous over the paths, with the lists fixed by conditioning. The constants are independent of the lists and offsets.

There are two points in the proof. First we remove the confinement assumption on competitors in [166 §6](../166-separation/proof.md) by testing the gain in moving toward a distant endpoint. Then we make many attempts along a common path while charging only an exponential number of possible sequences of coarse positions.

## 1. One slab at a fixed tolerance

First take a fixed $L=B\ge2$ and target error $\epsilon>0$. We claim the same conclusion at a fixed number of deterministic cuts and at radius $\delta W$ for some $\delta>0$, for all sufficiently large $T$.

Use the $2p_*$ cuts $s_i$ of [166 §6](../166-separation/proof.md) and [103](../103-starts/proof.md) with its following short intervals. The number can be fixed using the spatial and interval exponents there, before enlarging any windows. All $s_i$ lie between $T/4$ and $3T/4$. At these finitely many cut pairs $(0,s_i),(s_i,T)$ and at $(0,T)$ require communication and absolute centered kernels at most $C_1 A$ for both endpoints in $|x|\le B+4$. This costs at most $\epsilon/5$ by 161 and (G2) for large fixed $C_1$. Put $w=\lfloor W\rfloor$.

For a large constant $B_1>B+4$, with additional error at most $\epsilon/5$, we have simultaneously for these cuts $s=s_i$ and for $|x(r,s)|\le B+1$,
$$
   K_{s,T}(r+\sigma w,j)-K_{s,T}(r,j)> 4 C_1 A
    \quad\text{if }\sigma x(j,T)>B_1
                \text{ and }j\text{ is reachable from }r,\quad
                  \sigma\in\{-1,1\}.                       \tag{FS2}
$$
The shifted site can reach $j$ by interval order. The shift moves toward the transverse coordinate of $j$, and the distance in the station coordinate from $r$ to $j$ is at least $w$ for $\sigma=1$, or the unused part of the allowed displacement is at least $w$ for $\sigma=-1$. This follows from the velocity and window bounds.

Here is the comparison proving (FS2). Reverse by $(i,t)\mapsto(-i,T-t)$, and use arrivals in the reversed slab of $n=T-s$ steps. The station displacement and centering are unchanged. The reversed centered kernel $\widetilde K(-j,-r)$ equals $K_{s,T}(r,j)$ plus the weight at $(r,s)$ minus the weight at $(j,T)$. For the difference in (FS2) the last weight cancels exactly. All the original starting weights in the bounded windows cost at most $A$ each outside arbitrarily small error since $O_B(W)A^{-r_0}\to0$ for the weight moment $r_0>5$. This comparison may use independent extensions to start stationary fields in the reversed environment.

Take $e=d-\sigma D/A$ with $D$ large and fixed. Use the stationary field at $e$ in this reversed slab, with output at $q'=-r-\sigma w$ and the other output $q=-r$. For $\sigma=1$ require its selected ancestor for $q'$ to be at or right of $-j$ for all these $j$, and for $\sigma=-1$ at or left of $-j$. Both events hold simultaneously with arbitrarily small failure by taking $B_1$ sufficiently large after $D$. Indeed it suffices to check one extreme output per sign by the order of the selected paths. For this output the ancestor differs from $q'-nv(e)$ by a tight multiple of $W_n(e)$ by (CM1). We have
$$
            n|v(e)-v|\le C_D W,\qquad W_n(e)\le C_D W
$$
by (UM2) and (G2), comparing at height $A/D$ where the times for $e,d$ are comparable by (UM2). The reverse cone center is $-c_*-vT$ at time zero, up to $O_{B,D}(W)$.

Consequently the reversed stationary path to $q'$ meets every path from $-j$ to $q$, since for $\sigma=1$ its end is smaller and its start weakly larger, and for $\sigma=-1$ the reverse orders hold. Exchange between a reversed geodesic and that stationary path. With $Z_e$ the stationary profile centered at its own plane, we get
$$
   \widetilde K(-j,q')-\widetilde K(-j,q)
        \ge Z_e(q',n)-Z_e(q,n)+(e-d)(q'-q).
$$
Indeed the two exchanged paths are candidates for the fixed-input kernel to $q'$ and the stationary value to $q$. The tilt term is $D w/A$. The maximum absolute centered profile difference on this window is at most $C_2 A$ up to arbitrarily small error by (FM2) of [160](../160-four-plus/proof.md), with $C_2$ independent of $D$ since $T$ can be taken large for each fixed $D$. Take $D/2>4 C_1+C_2+2$ and then $B_1$ as above. Combining the estimates at the finitely many cuts proves (FS2), with the errors chosen to sum to the stated amount. The inequality (FS2) is a test of the given slab kernels alone.

Suppose $\gamma$ as in the claim starts from $y$, ends at $b$, and $r$ is within $W$ of $\gamma(s)$. Work with either list and write $p_j$ for its offsets. The value at $r$ is at least $p_b-C_1 A$ by communication. If a distant $j$ as in (FS2) attains this value, the route from $y$ through $r+\sigma w$ to $j$ has value greater than
$$
             -C_1 A+(p_b-C_1 A)+4C_1 A>p_b+C_1 A ,
$$
contradicting optimality at $y$. Thus all optimizers from $r$ have their endpoints in $|x|\le B_1$. By (CM6)–(CM7) or by the upper diameter and kernel lower bounds in 161, with additional failure at most $\epsilon/5$ all these geodesics between the indicated bounded endpoints on the finitely many intervals stay within $|x|\le B_2$ for some fixed $B_2>B_1$. Now restrict both lists to $|x|\le B_1$, ignoring an empty list since then the indicated $\gamma$ does not exist. The original $\gamma$ still maximizes, and all continuations in question are optimizers for the restricted data. Apply 166 §6 with the window $B_2$ at error at most $\epsilon/5$. It gives the claim with $\delta\le1$. The constants for binding the competitors were chosen using only the fixed cuts, and the restriction of the lists is independent of the slab.

## 2. Many attempts

First use the full duration $T$ and partition it into $M$ intervals as in [164](../164-grid-travel/proof.md), with short width $w_0=W_{\lfloor T/M\rfloor}$. For each cut use unit bins in $(i-vt-c_*)/w_0$. Write $d_j$ for the transverse diameter on piece $j$ in these units and $b_j$ for the bin at the end of piece $j$, including $b_0$ initially. There are $C_3,c_3,\eta_0>0$ such that when $L\le M^{\eta_0}$, $T\ge C_3 M$, all geodesics with both ends in $|x|\le L$ satisfy
$$
               \sum_{j=1}^M (d_j+|b_j-b_{j-1}|)\le C_3 M \tag{FS3}
$$
except with probability at most $C_3 M^{-c_3}$. In fact by (CL8) of [146](../146-confined-lower/proof.md) the maximum negative cost divided by $A$ on the endpoint windows has $r_0$ norm at most $C L^P$ for $T\ge C L^P$. Take $\eta_0$ sufficiently small so that the chance this exceeds $M^{\xi/8}$ is bounded by a negative power using Markov. Use (GT2) of 164 with the initial window covered by $C(L+1)$ unit windows in the original $W$ units, translating the bin origin by multiples of $w_0$ if needed. The error per window is $C M^{-2-c}$, and the sum still gives a negative power. This proves (FS3).

Every path optimizing to a list is a geodesic for its attained endpoints. The number of possible bin lists under (FS3) and $|x|\le L$ initially is at most $\exp(C_4 M)$ for a constant $C_4$. There are polynomially many initial bins by (G2). Sum the counts of nonnegative jump lengths of total at most $C_3 M$ and the at most $2^M$ sign choices. At least half the intervals have $d_j\le 2C_3$. On each such interval the path lies in a fixed window about its starting bin, in units of the respective short duration and allowing the two roundings.

Fix one bin list. On each short interval use the test of §1 at that window, with the terminal lists obtained by optimizing the original two rewards through all later intervals, omitting impossible stations. These lists are finite since the starting lists are finite and the cones have finite depth. The path maximizes from its starting station on this interval for both new rewards by concatenation. The failure probability of the test conditional on the layers after this interval is at most any chosen $\epsilon>0$, provided $T/M$ is sufficiently large. The tests themselves are taken as the actual conclusion in §1, so they need no auxiliary stationary arrays. An empty terminal list causes no failure.

For a given subset of failed tests the joint bound is $\epsilon$ to its cardinality, by integrating from the earliest designated interval onward. Thus failure on at least half the intervals in some bin list costs at most $\exp(C_4 M)2^M\epsilon^{M/2}$, exponentially small by fixing $\epsilon$ sufficiently small. No conditioning on (FS3), or on actual bin choices or small diameters, is used in this estimate. Outside the exceptions, each eligible path therefore has a short interval of bounded diameter with a passing test. Each optimizer for an original list from any alternative start at its indicated cut must optimize to the new reward on this interval, so it meets the common path. The radius there is at least $c W/M$ by (G2), and there are at most $CM$ cuts. This gives the theorem with error $C M^{-c_3}$, reducing $c_3$ if necessary.

## 3. Any fixed error power

Split the original duration into a fixed number $l$ of consecutive subintervals with lengths differing by at most one, with $lc_3>K_0$. Apply §2 on each of them with the same $M$, enlarging $C_{K_0}$ to meet the required duration threshold. The ratio of the full width to a subinterval width is bounded by a constant depending on $l$ by (G2). Thus $L\le M^{\eta_0/2}$ in the original units meets the requirement of §2 in the local units for all large $M$. Again the rewards are the optima from the end of that subinterval through later data. If any subinterval test succeeds it suffices for every eligible full path. The chance all fail is at most $(C M^{-c_3})^l$, by the same order of conditioning. Combining their deterministic cuts and reducing the constant in the radius by the fixed width ratio proves (FS1) with $\eta=\eta_0/2$. $\square$
