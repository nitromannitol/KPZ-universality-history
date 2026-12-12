# Application to a displaced input

Keep the assumptions of [Theorem 1](proof.md) and the orientation and array $H,W$ of [63](../63-shift/proof.md). Couple the source experiment (S1) to this array by taking $u,v$ there to be the ordinary uniforms at the two displayed sites. In this note $v$ as a velocity means $t_*$. Thus the operation changes just the maximum in the layer recursion at the sites $r\le x$, replacing $A_r$ by $A_{r+1}$. Weighting this coupling by $K$ at the two uniforms gives exactly the measure at that source before requiring the specified ancestors. In particular events for the underlying whole array can be evaluated on a single ordinary field before summing over sources.

**Corollary 2.** Fix $K_0>2,D>0$ and $\epsilon_0>0$. Consider all terminal pairs $(i,0),(j,0)$ with $|i|,|j|\le n^{K_0}$, $n\le j-i\le n^2$. For a source $(x,-s)$ in (S2) with $s\le n^{K_0}$ use the two paths from the displayed source pair to the corresponding terminals when they are selected, and a maximizing backward stationary path from each of the possible parents in layer $-s-1$ of these sites in the source calculation. For the latter paths take length $n$ (rounding $n$ to an integer as needed). In the ordinary stationary field use two paths from their first backward meeting to the terminals if the meeting age is at most $n^{K_0}$, with the single backward path from that meeting for $n$ layers. Except on an event of ordinary probability $O(n^{-D})$, for every such experiment the bound (G2) holds on all these pieces around their own starting points simultaneously, with at most $\epsilon_0 N$ exceptions among the stated record indices for each experiment. The total mass of the exceptional event in (S2), truncated to these ages, can also be made $O(n^{-D})$ by increasing the ordinary exponent before the union bound.

### Proof

Work in a polynomial box of times and station indices containing all the cones, with room for extensions of length $2n^{K_0}+2n$. The starting station of a path of length $s$ to a terminal differs from that terminal by at most $s$, so a box of radius $n^{K_0+2}$ suffices. Apply the estimates below simultaneously to all indicated starting points, endpoints and durations. Their number is polynomial with fixed exponent. All exceptional probabilities can be taken smaller than any fixed inverse power of $n$.

First the changes of height at each source layer are at most $C(\log n)^P$ in the box by the unit tails in (M1) of [01](../01-moments/proof.md) and a union bound. The change of any maximum in a later layer with consistently pinned input is at most the same, by nonexpansion. Thus any selected path to a terminal has its ordinary score including its original input height within $C'(\log n)^P$ of the ordinary output height. This is immediate also for an ordinary path.

Let $\tau\ge n/4$ be such a duration. We show that the transverse excursion of each of these paths relative to the line through the terminal, with velocity $v$, is at most $\tau^{3/4}/4$. Write $Y$ for this excursion and $y$ for the absolute deviation of the starting station from the same line at the initial time. Read backwards from the terminal with the two spatial coordinates reversed. The reward of the path minus its plane charge, denoted by $Z$, satisfies, with $A=A_\tau$ and $W=w_\tau$,
$$
 Z\le A\{C(\log n)^P-cY/W\} .
 \tag{G8}
$$
Indeed use (TU2) of [19](../19-tilts/basic.md) at height $\tau$ for paths from a fixed vertex with at most $\tau$ steps. A path counts its initial vertex in the reversed coordinates and omits its last. The discrepancy between subtracting the plane on the displacement and charging the visited rows in (TU2) is bounded by a constant, as is the change in excursion from adding the last step. The conversion from $|x-\rho r|$ on a row $r$ to the centered antidiagonal location is multiplication by $1/(1+\rho)$. These adjustments are absorbed by (E1) of 65.

For a lower bound, pin the initial layer at the integer station nearest the characteristic through the terminal. The centered height from this pin to the terminal is bounded in absolute value by $C A(\log n)^P$. Indeed its vertical displacement is $(1-v)\tau+O(1)$, the horizontal displacement differs from $\rho$ times that by $O(1)$, and (PF16) of [20](../20-profile/exits.md) and (E1) apply along with the unit tails. For every pair of sites on an initial layer at distance $l$ the centered height difference is at most $C n^{1/100}\sqrt{1+l}$, by (L1) of [64](../64-lift/proof.md), taking a large fixed moment and absorbing the logarithm before the polynomial union bound. Subtracting the input height at the path's starting station and using the initial comparison gives
$$
 Z\ge -C A(\log n)^P-C n^{1/100}\sqrt{1+y}.
 \tag{G9}
$$
All estimates use their own ordinary pin and are independent of which path is chosen.

From (L7) in 64 and (S6) of 63 we have $W\le C\tau^{2/3}\log^P(2+\tau)$ and $A\ge c\sqrt W$, as $d>1/3$ by (MS1) of 25. If $Y>\tau^{3/4}/4$ then $Y/W$ dominates every fixed logarithm and
$$
 \frac{n^{1/100}\sqrt{1+y}}{A Y/W}
 \le C n^{1/100}\sqrt{W/Y}\ \longrightarrow 0
$$
uniformly since $\tau\ge n/4$ and $1/100<1/24$. This contradicts (G8)–(G9). Thus the displacement from the line through the path's own beginning is at most $\tau^{3/4}/2\le \tau n^{-1/4}$.

The ages on source success are at least $j-i-1$ by the cones, and the ordinary meeting age is at least $j-i$. These exceed $n/4$ for large $n$. For the other path segments of length $n$ the same excursion estimate applies with their terminal at the starting site of the backward path. This proves (G1) on every piece. Apply Theorem 1 with $K=K_0+2$, reducing its loss fraction by a factor of ten to sum over the finitely many arms of a given experiment. The argument works for the full ordinary array, including for all source choices on it. Multiplication by $0\le K(u,v)\le1$ and summation over at most polynomially many possible sources gives the final assertion.

