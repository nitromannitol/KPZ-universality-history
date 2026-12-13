# The change under replacement of the moderate weights in a local tube

Assume **(UM1)** and the weight hypotheses of [161](../161-conditional-motion/proof.md). Use its compact uniformity, arrival scores $R_d$ and velocity $v=v(d)$ at the compact of labels. All uses of nearby labels are inside a fixed enlargement within the open set of (UM1). We prove an estimate at short duration $h$ with an error parameter $M\ge2$. Write
$$
              F=A_h(d),\qquad w=F^2,\qquad y=i-vt-c_* .
$$
Take any slab of $h$ layers, any real $c_*$, and any deterministic set of sites in $|y|\le Qw$ of the counted layers, with $Q\ge1$ fixed. In a product array retain the weights outside the set. Inside the set reveal which weights lie in $[-D F,D F]$, $D\ge1$ fixed, and reveal and retain all other weights. Replace the weights in the indicated interval by new independent samples of their conditional law there. The old and new arrays have the same marginal product law and the joint law is symmetric. A constant multiple of $F$ comparable in either direction is permitted in the threshold, by taking the corresponding $D$ in a fixed compact subset of $(0,\infty)$.

**Theorem.** For each $N<\infty$, there exist $P,C<\infty$ such that for $h\ge C M^P$, outside probability $C M^{-N}$, the following holds simultaneously in both orders. Given a path through any portion of this slab with
$$
            R_d(\pi')\ge-F^{5/4}
                       \qquad\text{on every subpiece }\pi',
                                                              \tag{RP1}
$$
there is a path in the other array between the same endpoints with score at least
$$
                   R_d(\pi)-C F(\log(2M))^P .              \tag{RP2}
$$
In a longer slab only (RP1) for subpieces of the intersection with the tested slab is needed. The path outside that intersection can be retained intact. The power $P$ need not depend on the fixed $Q,D$.

The short-piece estimates in this proof have errors either arbitrarily small powers of $M^{-1}$, with at most logarithmic costs in $M$, or a fixed negative power of $F$. We can convert the latter to any specified power of $M^{-1}$ by the duration hypothesis, since (G2) of [139](../139-one-moment/proof.md) gives
$$
            c h^{1/4}\le F,\qquad F^2\le C h^{1-\xi}.
$$
We write $L_M$ for a fixed power of $\log(2M)$ including a constant that may increase at successive estimates. In all proof estimates we can use $N+2$ in place of $N$.

## 1. Very short pieces

With failure probability $O(F^{-c})$, the two best scores between every reachable pair with duration at most $F^{3/2}$ and both endpoints in $|y|\le (Q+1)w$ differ by at most $C F$. This assertion does not require (RP1).

Here are details including the effect of a rare large difference. Write the pair of weights at each vertex as $(X_z,X'_z)$. They are exchangeable, independent across vertices, with
$$
       U_z=|X_z-X'_z|\le2DF,\qquad
       \mathbb P(U_z>u)\le C(1+u)^{-r},\qquad r>5 .
$$
Swap each pair independently with probability $1/2$. The unconditional joint law is unchanged. Choose $\delta>0$ small so that $9-2r(1-\delta)<0$. Except with error $O(F^{-c})$, no directed path of the indicated length sees two sites with $U_z>F^{1-\delta}$. In fact there are $O(h w)=O(F^6)$ possible first sites with a nonzero difference and $O(F^3)$ sites in the forward cone up to that duration. Use independence at distinct sites. Set both entries of every such large pair equal to its first original entry before swapping. This changes the maximum score in either resulting array by at most $2D F$ on the event just proved.

For the remaining pairs, with failure probability $O(F^{-c})$, simultaneously on all such paths,
$$
                   \sum U_z^2\mathbf1_{\{U_z\le F^{1-\delta}\}}
                                        \le C F^{2-c'}       \tag{RP3}
$$
for some $c'>0$. Indeed in any square of side $n=\lceil 2F^{3/2}\rceil$ the probability that a chain has $j$ distinct sites of $U_z>u$ is at most $(C n u^{-r/2}/j)^{2j}$ for $u\ge1$ and $1\le j\le 2n+1$, by the two weakly ordered coordinate lists as in [134 §2](../134-ordinary/proof.md). One can enlarge $C$ to account for boundaries. Take all squares based at possible path starts in lattice coordinates, a polynomial number in $F$. At each dyadic $1\le u\le F^{1-\delta}$ impose count at most $C_1(nu^{-r/2}+\log(2F))$, taking $C_1$ large. Summing the corresponding square contributions costs at most $C(n+F^{2-2\delta}\log(2F))$, which proves (RP3) including small values.

Conditional on the pairs before swapping, each modified maximum is a maximum of affine functions of the independent fair bits, with coefficient norm bounded by the square root of (RP3). The two modified maxima for any given endpoints have the same conditional median by complementation. The binary estimate (SQ5) of 134 with threshold $F$ gives failure at most $C\exp(-c F^{c'})$ per pair. There are at most polynomially many pairs. Return the removed differences and use the swap invariance to obtain the assertion.

## 2. Scales at the slope of a link

For a duration $t\le h$ and endpoints in $|y|\le Q' w$ with $Q'$ fixed, write $u$ for the ratio of the station displacement to $t$. Thus $|u-v|t\le2 Q'w$. Choose a small fixed $\epsilon>0$ so that every $|u-v|\le2\epsilon$ has its label $e=f'(u)$ in the chosen enlargement, with $v(e)=u$ and bounded away from the axes. We use here the differentiability of [117](../117-limits/proof.md) and strict concavity from [149](../149-strict/proof.md), or 139 locally. Reduce $\epsilon$ further as needed. For such $e$, uniformly at $1\le l\le t$,
$$
       c(h/l)^{-C} w\le W_l(e)\le C (h/l)^{-\gamma} w       \tag{RP4}
$$
for some $\gamma>0$. At a fixed $l$ we may cover the possible velocities by at most $C(h/l)^C$ representatives $e'$ in the same enlargement for which
$$
                  |v(e')-v(e)|\,l\le W_l(e')/16 .           \tag{RP5}
$$
The same bounds (RP4) at $l$ hold at the representatives.

To see this it suffices to consider all $|u-v|\le\min(2\epsilon,2 Q'w/l)$. Write $H=h/l$. If $l\le C_2 w$, then $H\ge c h^\xi$, and (G2) gives $W_l(e)\le C w^{1-\xi}$ and $W_l(e)\ge c$. These give (RP4) since $H\le h$ and $w\ge c\sqrt h$. For larger $l$ choose $s\ge1/F$ by
$$
                m(d,s)=C_3 w/l=C_3 H m(d,1/F).
$$
Take $C_3$ sufficiently large depending on $Q'$ and $C_2$ sufficiently large after $C_3$. This keeps $s$ small. The mass on each half of the interval of radius $s$ is at least $c m(d,s)$ by (UM2) applied at the midpoints. Hence $|e-d|\le s$ for all considered labels. Now $m(e,s)\asymp m(d,s)$ by (UM2), and
$$
              c H^{1/\beta}\le F s\le C H^{1/\alpha}
$$
using the exponents of (UM2). The time at height $1/s$ for $e$ is $s^{-2}/m(e,s)\asymp l/(F s)^2$. Comparing to $l$ by (G2) gives
$$
           c (F s)^{-2(1-\xi)} w\le W_l(e)
                                 \le C(F s)^{-2\xi} w ,
$$
with comparable times included by the constants. This proves (RP4). A mesh in the velocity interval at spacing a small constant times $H^{-C} w/l$ gives (RP5) by its lower bound, choosing representatives in the interval. The construction works also for $|u-v|l\le C_4 w$ with different fixed constants, and with a factor two in either duration by (G2).

## 3. An upper bound apart from a sparse set of positive weights

Let $D_1>D+1$ be fixed. Call a counted vertex exceptional if
$$
                    \omega_z>D_1 F\sqrt{1+|y_z|/w} .        \tag{RP6}
$$
All such sites are unchanged under the replacement and the two exceptional sets coincide. Except with probability $O(M^{-N})$ there are at most $C_N\log(2M)$ of these sites in the entire slab, even with no transverse restriction. Indeed the sum of their probabilities is bounded by (PP1) of [145](../145-power-passage/proof.md) and summing $(1+|j|)^{-(4+\alpha)/2}$ over the strips $j\le y/w<j+1$. Use independence.

Here is the upper estimate in a single array. Outside probability $O(M^{-N})+O(F^{-c})$, any path between endpoints in $|y|\le Q'w$, of duration $t>F^{3/2}$, avoiding exceptional **arrivals**, satisfies
$$
 \begin{cases}
    \sum\omega_z\le t f(u)+F L_M, & |u-v|\le\epsilon ,\\
    R_d(\pi)<-F^{5/4},             & |u-v|>\epsilon .
 \end{cases}                                                   \tag{RP7}
$$
The sum is over the path's arrivals. No restriction on its intermediate positions is assumed.

We use the proof of (GT4) of [164](../164-grid-travel/proof.md). In a slab of length $l$ in the frame at $e'$ with $a=A_l(e')$, a prescribed initial bin of width $a^2$ has a crossing count $N_b$ with $\mathbb P(N_b\ge n)\le 2^{-n}$. For every piece starting in that bin and **every** $B\ge1$ one has
$$
 R_{e'}(\pi)+c a^{-1}\operatorname{diam}_{e'}\pi
      \le C a+(C a+B)N_b+\sum_{z\in\pi}(\omega_z-B)^+ .    \tag{RP8}
$$
Here the diameter is in station units relative to velocity $v(e')$. This uses the original fixed crossing threshold in normalized units, paying $B$ at each last step and the remaining excess separately. Thus the count is independent of the choice of $B$ in the inequality.

For $|u-v|>\epsilon$ the time satisfies $t\le 2Q'w/\epsilon$. Every site of the path therefore has $|y|\le Cw$. Choose either $e'=d-\delta_0$ or $e'=d+\delta_0$ so that
$$
      R_{e'}(\pi)\ge R_d(\pi)+(\delta_0\epsilon/2)t
$$
by $b'=-v$ and uniform continuity, taking $\delta_0>0$ small. Use (RP8) at length $t$ and $B=C F$ with the constant large enough to remove the excess on paths avoiding (RP6). Use the actual starting bin. A union over all times and starting sites here is polynomial in $F$. Thus $N_b\le C\log(2F)$ suffices with error $O(F^{-c})$. Since $a\le C F$ by (G2), this gives the strict second inequality of (RP7) for large $F$.

For the first inequality put $l$ equal to the largest power of two at most $t$, $H=h/l$. Cover time by $O(H)$ intervals of length $4l$ starting at multiples of $l$ relative to the slab start, so that every such piece lies in one. We may add independent layers outside the slab. Take the representatives of (RP5) at $l$, reducing the mesh by a fixed factor so that
$$
              |e-e'|\le 1/A_l(e') .
$$
Indeed $W_l(e')/l=m(e',1/A_l(e'))$ and each half interval has a fixed positive fraction of that mass by (UM2). The difference of the plane value at $e'$ and $t f(u)$ for the endpoint displacement is between zero and
$$
            |u-v(e')|\,t\,|e-e'|\le C A_l(e') .             \tag{RP9}
$$
Use (RP8) at length $4l$ with $a=A_{4l}(e')\asymp A_l(e')$. At each time window and representative, all candidate starts for this representative are covered in $C H^C$ bins since $|v(e')-v|l\le Cw$ and (RP4) holds. Thus simultaneously
$$
               N_b\le C_N\log(2MH)
$$
outside probability $O(M^{-N})$ after summation over all dyadic $l$.

We also need the following counts, uniform over the time windows. Set $J=1+\log H$. In the original slab portion of each of these windows the number of sites with
$$
                  \omega_z> F J^{-2}\sqrt{1+|y_z|/w}        \tag{RP10}
$$
is at most $C_N\log(2M)$, except with probability $O(M^{-N})$ summed over all scales. To check this, for $q\ge1$ use $hw\,\mathbb P(\omega>q F)\le C q^{-4-\alpha}$ from (PP1). For $J^{-2}\le q\le1$ this bound is replaced by $C q^{-4-\beta}$ by applying (PP1) at height $qF$ and using (UM2) on the volume ratio, as in (FM11) of [160](../160-four-plus/proof.md). The heights are large since $J\le1+\log h$ and $F\ge c h^{1/4}$. Summing in unit strips of $y/w$ now gives expectation at most $C H^{-1}J^C\le C' H^{-1/2}$. For a sum of independent indicators of total mean $\mu$ the probability of at least $k$ is at most $\mu^k/k!$ by the factorial moment. Use $k=\lceil C_N\log(2M)\rceil$ and sum over $O(H)$ windows at every scale. This proves the count.

For the path under consideration put $S=1+\max|y|/w$ and in (RP8) take $B=F J^{-2}\sqrt S$. On a path avoiding the exceptional sites every term in the excess is at most $D_1 F\sqrt S$ and the number of nonzero terms is bounded by (RP10). Moreover
$$
     a\log(2MH)\le C F \log(2M),\qquad
     B\log(2MH)\le C F\sqrt S\log(2M)
$$
by (RP4). If $S$ exceeds a large fixed constant then $\operatorname{diam}_{e'}\pi\ge c S w$ since the start is bounded in $w$ units and $|v(e')-v|t\le Cw$. In that case the negative contribution from the diameter is at least $c' S F$ in magnitude. Maximizing $C\sqrt S\log(2M)-c' S$ costs at most $C\log^2(2M)$. With (RP9) this proves the first line of (RP7).

## 4. A lower bound at arbitrary cuts

We claim that in a single array, except with probability $O(M^{-N})+O(F^{-c})$, all pairs of duration $t>F^{3/2}$ in $|y|\le Q'w$ with $|u-v|\le\epsilon$ and last weight at least $-D F$ admit a path with
$$
                         \sum\omega_z\ge t f(u)-F L_M .      \tag{RP11}
$$
We must allow the time endpoints to be chosen from the array. Single very negative arrivals are handled explicitly.

Write $l_0$ for a power of two in $[h^{1-\delta_1},2h^{1-\delta_1})$, taking $\delta_1\in(0,1/10)$ sufficiently small below. Consider first all standard dyadic subintervals of the slab of length $l\ge l_0$ using the lattice of times relative to its initial cut. For each representative $e'$ in (RP5) test the confined lower estimate (CL1) of [146](../146-confined-lower/proof.md) for all pairs of endpoints at those cuts within one unit of a line of velocity $v(e')$, in $W_l(e')$ units. Use a deterministic grid of initial transverse positions with spacing $W_l(e')/4$ covering $|y|\le (Q'+2)w$. Use the representatives for this enlarged spatial bound. The total number of tests at length $l$ is at most $C H^{C_*}$ for $H=h/l$ by (RP4)–(RP5). With
$$
         a=A_l(e'),\qquad z=C_N(\log(2M H))^{C_5},
$$
the probability of any one test costing more than $z a$ below its plane is at most
$$
                  C\exp(-c z^\theta)+C a^{-\tau}
$$
for fixed $\theta,\tau>0$. The first errors sum to $O(M^{-N})$ after increasing the constants. The second sum is $O(h^{-c})$ since $a\ge c l^{1/4}$ and we may take $C_*\delta_1<\tau(1-\delta_1)/8$. On success these tests suffice for rounded endpoints of any straight line of velocity $u$ as in (RP11), restricted to any such dyadic subinterval. The velocity error times length is at most $W_l(e')/16$ and rounding is absorbed. Relative to the plane at $e=f'(u)$ the score on such a link is at least $-C-z a$, since the plane at $e'$ evaluated on the unrounded displacement is at least $l f(u)$ and both labels are bounded. Finally the sum of these costs over any decomposition with at most two links per length is at most $F L_M$ by (RP4) and a geometric sum.

### Shorter end connections

We next prove the following simultaneous statement, allowing $|y|\le (Q'+2)w$, $|u-v|\le2\epsilon$ and $F^{3/2}<t\le 4l_0$. The conclusion of (RP11) holds at cost $C F$, with error $O(F^{-c})$, again provided the last weight is at least $-D F$. There are at most $C F^{12}$ candidate endpoint pairs. For each pair we build a fixed number $m$ of independent interior routes. Their endpoint bridges will be handled by a common event.

For this pair take the exact $e=f'(u)$. The largest possible $A_t(e)$ here is at most $C F h^{-\gamma\delta_1/2}$ by (RP4), with fixed factors absorbed. Fix a large integer $B$ independently of $F$ after the number of routes is chosen. Between times $B$ and $t-B$ measured from the first endpoint use the following cuts. At each end take $r=B,2B,4B,\ldots,L$, with $L$ the largest of these at most $t/4$, measured inward from that end. This is possible for all sufficiently large $F$. In the interior of each route the cuts are the indicated times in increasing order. Each link has length $r$ between consecutive distances $r,2r$ or has length in $[2L,6L)$ on the central interval. In the latter case use $r=L$.

At a cut at distance $r$ from its nearer endpoint, let the station on route $j$, $1\le j\le m$, be the station on the line from the first endpoint at velocity $u$ plus
$$
                             10j W_r(e)
$$
rounded to the nearest integer. Inside a link interpolate the **unrounded** offsets linearly. At all its cuts the lines of different routes are separated by at least $10 W_r(e)$, with $r$ as assigned to the link. Subdivide each link into $q$ intervals of the two roundings of equal length, with $q$ large fixed depending on $m$ and the constants in (G2) and (CL1), and round the indicated stations. For each such interval of length $n$ invoke (CL1) centered at the unrounded initial position of its line, with velocity $u$. The offset variation there is at most $C_m W_r(e)/q\le W_n(e)/4$, by $W_r(e)/W_n(e)\le C q^{1-\xi}$. Also $B_* W_n(e)\le W_r(e)$ by $W_n(e)/W_r(e)\le C q^{-\xi}$, where $B_*$ is the confinement constant in (CL1). Choose $q$ for both conditions and then $B$ large for all roundings and duration thresholds. The tests cover the required endpoint pairs, and at every counted time the testing strips of distinct routes are disjoint. This uses the separation of the interpolated lines and the bound on offset variation. All interior tests for different routes are therefore independent.

For each test allow negative centered cost $F/\log^2(2h)$. A route uses $O_q(\log(2h))$ tests. The normalized threshold tends to infinity at least as a positive power of $h$, since $A_n(e)\le C A_t(e)$. By the bounded $r_{\rm wt}$ moment in (CL1), where $r_{\rm wt}>5$ is the weight moment order, the probability of any failure on a particular route is at most $C_{m,B} F^{-c_6}$ with $c_6>0$ independent of $m,B$. This uses a union bound and (RP4). Choose $m$ so large that $(m-2)c_6>16$. Thus with failure probability $O(F^{-c})$, every pair under consideration has at least three successful interior routes, by independence and the union over pairs. Route success supplies centered cost at most $C F$ below the plane at $e$ across the interior, by addition. The notation $r$ for the cut distance in this construction is unrelated to $r_{\rm wt}$.

It remains to connect for the first and last $B$ steps each. Increase $B$ in the construction if needed so that all prescribed bridge displacements in station units are strictly between $0$ and $B$, since $W_B(e)=o(B)$ uniformly and the velocities lie in a compact subinterval of $(0,1)$. With error at most $C_B F^{6-2r_{\rm wt}}$, every box of radius $3B$ around either possible endpoint has at most one site with weight less than $-F$. Indeed the union uses at most $C_B h w$ possible first sites and boundedly many choices of a second one within distance $6B$. Here and below one can ignore sites off the slab. A bridge can reach its prescribed target avoiding a single such site in its interior. The two paths with all station increments first and all station increments last are internally disjoint. If a bridge junction itself has such a weight, discard that route, at most one for each end since the junctions are distinct. The initial endpoint is uncharged and the final endpoint has weight at least $-D F$. Hence one of the successful routes admits both bridges at total centered cost at most $C_B(1+D)F$ below the plane. There is no conditioning of the interior probabilities on the good boxes. This proves the shorter connection assertion.

### Joining

For $t>4l_0$ choose the first standard grid point of spacing $l_0$ at distance at least $l_0$ from the first cut, and the last one at distance at least $l_0$ from the final cut. The two outer lengths belong to $[l_0,2l_0)$, with $l_0>F^{3/2}$ for large $h$. At both intermediate cuts use the station on the original straight line rounded to the nearest integer. At all such grid points in the enlarged window require weights at least $-F$, except with probability at most
$$
                  C(h/l_0)w F^{-r_{\rm wt}}
                                \le C h^{\delta_1} F^{2-r_{\rm wt}}
                                = O(F^{-c}).
$$
Here $r_{\rm wt}=r$ of the hypotheses. The middle grid interval can be empty. Decompose it into maximal standard dyadic intervals, with at most two of each length, and use the first estimates of this section on the rounded line. Use the shorter connection assertion on both outer intervals. Rounding changes their velocities by $O(1/l_0)$ and therefore their shape predictions relative to the original plane by at most a constant, by the bounded slopes there. This proves (RP11), including $t\le4l_0$ by the shorter assertion itself.

## 5. The replacement

Impose (RP7) and (RP11) in both arrays with $Q'=Q+1$ and, for the lower estimate, $D$ enlarged to at least one. Also impose §1 and the count for (RP6). Split the arrivals of the given path into consecutive groups between visits to exceptional vertices, keeping the exceptional steps unchanged. In each such group that contains at least one arrival with changed weight take the interval from just before the first changed arrival to and including the last changed arrival. Its endpoints lie in $|y|\le(Q+1)w$, since a step has transverse displacement at most one. The last arrival has weight at least $-D F$ in both arrays. The initial station is not charged in this comparison.

For lengths at most $F^{3/2}$ optimize in the other array and apply §1, paying $C F$. Otherwise (RP1) and the second line of (RP7) force $|u-v|\le\epsilon$. Apply the first line of (RP7) to the original segment and (RP11) to its endpoints in the other array. Subtract the same plane at $d$ from both scores. The cost is at most $F L_M$ even if the new path uses some exceptional sites inside the interval. The remaining steps have unchanged weights and can be retained. There are at most $1+C_N\log(2M)$ groups to pay for. This proves (RP2), with the errors stated above. The argument is simultaneous over all paths because every input estimate either holds for all of the specified endpoints or holds for all paths in its test. $\square$
