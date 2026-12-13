# Counts of available tests when the largest and smallest weights are retained

Use the compact and arriving convention of [167](../167-sideways/proof.md), in particular **(UM1)**. Keep its global cutoff $U$ from (SW1), with fixed $1/3<a<1/2$, $K_0=4$ and $b>0$. Fix $H>1$. Use the subdivision of [164](../164-grid-travel/proof.md) into $M$ consecutive intervals of lengths $h=\lfloor T/M\rfloor$ and $h+1$. Use
$$
     A=A_T,\quad W=A^2,\quad F=A_h,\quad w=F^2,\quad
       f_0=F/A,\qquad c M^\xi\le f_0^{-2}\le C M^{1-\xi}.
$$
Take integer $M$ large, $T\ge2M$. Bins have unit width in $(i-vt-c_*)/w$ and integer left endpoints. Write $d_j$ for the diameter in those units of a path portion in interval $j$. A piece meeting only part of the slab is divided using its own endpoints and the subdivision cuts in its interior. Its bin list $b_0,\ldots,b_m$ uses those cuts, with the two endpoints included. Set $S=\sum d_j$, summing over the resulting $m\le M$ parts.

## 1. Travel and the cutoff

**Lemma 1.** Fix $J,C_0\ge1$. Outside probability $O_N(M^{-N})$ for every fixed $N$, on $U\le H+1$ every piece $\pi$ touching $|x|\le J$ at some site and satisfying
$$
              R_d(\pi)/A\ge-C_0-b|\Delta x(\pi)|            \tag{AV1}
$$
obeys
$$
          S+\sum_j |b_j-b_{j-1}|+\sum_j R_d(\pi_j)^+/F
                                                       \le C_1 M. \tag{AV2}
$$
Here the sums use the parts of this piece in order. The constant $C_1$ is independent of $N$. The assertion bounds the probability of a violation on the indicated event. It does not condition the weights on that event.

**Proof.** We detail the improvement of (GT1)–(GT2) for this purpose. Use cells $(j,k)$ of interval and bin as in 164 and the crossing variables $U_{j,k}$ there, with uniform exponential tails. For any large fixed $D_0$, for every subpiece starting in bin $k$ of interval $j$,
$$
  R_d(\pi_j)/F+c_0 d_j
       \le U_{j,k}+\sum_{z\in\pi_j}(\omega_z/F-D_0)^+ .     \tag{AV3}
$$
These $U_{j,k}$ differ from the full cutoff $U$. The summed excess $L_{j,k}$ on each cell has $\rho$ moment at most $e_{D_0}\to0$ for some $\rho>4$ by (GT5).

Consider a dyadic multiple $n=2^l M$, $l\ge0$. For connected sets of at most $n$ cells containing $(0,0)$ the contributing vertices satisfy $|x|\le C(1+n f_0^2)$. If $U\le H+1$, single-step paths in (SW1) imply at each such vertex
$$
 \omega_z/F\le C_H f_0^{-1}(1+n f_0^2)^a\le C'_H n^{1/2}.
                                                              \tag{AV4}
$$
The bounded plane cost is included. Here $f_0^{-1}\le C\sqrt n$ and $a<1/2$. For a fixed cell the number of vertices above $D_0 F$ has bounded mean by (PP1) of [145](../145-power-passage/proof.md) and is a sum of independent indicators. Outside probability $O_N(n^{-N})$ every cell in the radius-$n$ grid ball has at most $n^{1/8}$ such vertices, since the factorial tail pays for $C n^2$ choices. Thus on $U\le H+1$ we can impose
$$
                       L_{j,k}\le n^{3/4}
$$
there for large $M$.

For any fixed $\eta>0$ take $D_0$ large enough in (GT5). With this last upper bound, the probability of any connected set just considered having sum of excesses greater than $\eta n$ is $O_N(n^{-N})$ for every $N$. Indeed, as in (GT6) the probability some such set has at least $k$ cells with $L_{j,k'}>z$ is at most
$$
                        (C (n/k)^2 e_{D_0} z^{-\rho})^k .
$$
Use the original independent cell variables in this estimate. It follows by recording $k$ distinct cells in order of a traversal of length at most $2n$ and counting signed increments. Put $z_l=(\eta/4)2^l$ and require count less than $\lceil c_\nu n2^{-(1+\nu)l}\rceil$ for each $z_l\le n^{3/4}$. With $0<\nu<1/4$ and $c_\nu>0$ sufficiently small this suffices by summing $2z_l$ times the unrounded bounds and paying $\eta n/4$ for smaller values. Choose $D_0$ for each parenthesized probability factor to be at most $1/2$ uniformly, using $\rho>2(1+\nu)$. All these powers are at least $c n^{1-3(1+\nu)/4}$, which proves the estimate.

For the given path form the connected set of its bin ranges on each of its intervals. Consecutive ranges share a bin on their common cut. A visited site with $|x|\le J$ has bin index of magnitude at most $1+J f_0^{-2}\le M$ for all large $M$. Connect the grid set there to $(0,0)$ at additional cost at most $2M+1$ cells. The total size is at most $6M+S$. Empty parts can be omitted. Take the first dyadic multiple $n\ge 6M+S$, so $n\le 12M+2S$. In particular the initial bin has magnitude at most $n$. The excess cost on the path is at most $\eta n$ on the good event above, using nonnegativity and summing the errors over $n$.

We also impose on every such bin list with $|b_0|\le n$ the bound
$$
          \sum_{j} U_{j,b_{\rm in}(j)}
                      \le C_2 M+\eta(n+V),\qquad
                      V=\sum_j|b_j-b_{j-1}| ,
$$
where $b_{\rm in}(j)$ is the starting bin of that part. At a fixed list the variables are independent over the successive intervals. For a small positive $\theta$ their exponential moments are bounded by $C_\theta$. Thus the failure probability for fixed $n$ is at most
$$
        C M^2(2n+1)e^{-\theta(C_2 M+\eta n)}
           \left(C_\theta\sum_{q\in\mathbb Z}e^{-\theta\eta |q|}\right)^M ,
$$
enlarging constants to be at least one. The factor $M^2$ covers position and length of the list of intervals. There is no cost for the precise end times, since (AV3) covers all subpieces. Choose $C_2$ large and sum these errors over $n$.

Adding (AV3), using nonnegative right sides, $V\le M+S$ and $\eta$ sufficiently small, gives
$$
                  \sum_j(R_d(\pi_j)/F+c_0 d_j)^+
                                     \le C M+(c_0/2)S .
$$
On the other hand (AV1) bounds the sum without positive parts below by $-C_0 f_0^{-1}+(c_0-b f_0)S$, since $|\Delta x|\le f_0^2 S$. For large $M$ this yields $S\le C M$ and then (AV2). $\square$

## 2. A conditional gain probability

Fix $B\ge1$. In one interval at a starting bin $k$ let $H_{j,k}$ assert a connection from every start in that bin to every station of each end bin with index differing by at most $B$, with centered score at least $(B+2)F$ on each connection. Require it constrained to a fixed tube
$$
             |(i-vt-c_*)/w-k|\le Q
$$
through that interval. Reveal in this tube on the counted layers the indices where $|\omega_z|>D F$ and the corresponding weights, retaining exactly these as in [168](../168-replacement/proof.md). Write $\mathcal M_{j,k}$ for the resulting information and
$$
                  p_{j,k}=\mathbb P(H_{j,k}\mid\mathcal M_{j,k}).
$$
This is also the conditional probability when additionally revealing the entire exterior of the tube, by independence.

**Lemma 2.** There is a $p_*>0$ such that for every fixed $\delta>0$ one can choose fixed $Q,D$ for which
$$
                   \mathbb P(p_{j,k}<p_*)\le\delta            \tag{AV5}
$$
for all sufficiently large $h$, uniformly over locations and both roundings.

**Proof.** Translate the bin to the origin. Use [163](../163-positive-scores/proof.md) with a fixed enlargement containing all the indicated end bins. With probability at least $p>0$ there are connections of score at least $(B+4)F$ for all pairs, confined to radius $Q_0$ in the short units. The constants absorb both duration roundings. Use $p_*=p/4$.

First choose a mesh of stations at both ends with a fixed finite number of sites, spacings at most $\epsilon_0 w$ and every specified station within that distance of a mesh site on its cut. Use the enlarged window for the mesh. Take $\epsilon_0$ sufficiently small using (CM2) of [161](../161-conditional-motion/proof.md) to make the probability that any kernel differs from its mesh approximation by more than $F$ less than $\delta p/32$. These are unrestricted kernels. By (PP2) take $Q\ge Q_0$ so large that the chance any path from the endpoint window leaving the tube has score at least $(B+2)F$ is less than $\delta p/32$. Both tests refer to a complete independent-product interval. Together their conditional failure probability given $\mathcal M_{j,k}$ is at most $p/4$ except on a set of information values of probability at most $\delta/4$, by Markov's inequality.

For the mesh gain under the revelation, begin with an auxiliary product tube of radius $Q$ with each site drawn from the law given $\omega\le D F$, independently of $\mathcal M_{j,k}$. By (PP1), the ordinary probability that some site in this tube exceeds $D F$ is at most $C_Q D^{-4-\alpha}$. Fix $D$ sufficiently large so the auxiliary probability of simultaneous mesh gains $(B+4)F$ confined to $Q_0$ is at least $3p/4$, by conditioning the original product law on no such exceedance. On that event choose a deterministic path for each mesh pair. Couple the auxiliary tube to the conditional array with the retained weights. At unrevealed sites the required law is the auxiliary one further conditioned to be at least $-D F$, hence it can be coupled above the auxiliary value by the same uniform quantile. Retained positive weights already dominate the auxiliary ones. At retained negative sites the actual value may be smaller.

Averaged over the revelation, the probability that a chosen mesh path hits a retained negative site is at most
$$
                 C_{\epsilon_0,B}(h+1)\mathbb P(\omega<-D F)
                                          \le C F^{4-r}.
$$
The choices of the auxiliary paths use only the auxiliary tube. Thus for large $h$, except on a set of revelation values of probability at most $\delta/4$, the conditional probability of a hit on the auxiliary success event is at most $p/4$. On the remaining values of the information the actual array supplies all mesh gains with conditional probability at least $p/2$. Complete by independent exterior weights, using the two preceding approximation and confinement tests. Outside the combined discarded set, all the actual connections in the larger tube thereby have probability at least $p/4$. This gives (AV5) because $H_{j,k}$ itself needs only the larger tube. The argument uses a path hit probability, without requiring a vanishing probability of any negative retained site in the tube. $\square$

## 3. Availability for an optimizer and the number of changes

Take the statistic $Y$ of 167 with $R,D_z\ge2$ as window and target bounds, and put
$$
                   Y_*=\max(Y,-D_z-2),\qquad
                   w_0=\min(1,(H+1-U)^+) .
$$
Choose a maximizing path for $Y$ with deterministic ties. Count tests only on intervals wholly in the central third of 167, and only for bins $|k|\le J_* f_0^{-2}$ for a sufficiently large fixed $J_*$. Use Lemma 2 with the choices specified below. Use a superscript $i$ for an array obtained by one replacement of 168 in the tested tube, $i=(j,k)$.

Call a test available if the maximizing path starts that interval in the given bin, its end bin differs by at most $B$, its centered score on the interval is at most $B F$, and $p_{j,k}\ge p_*$. For some $B,Q,D,J_*,c,C>0$ fixed independently of $N$, outside an error $O_N(M^{-N})$ for every $N$, when $h$ is sufficiently large and $w_0>0$,
$$
 \begin{aligned}
   &\#\{\text{available tests}\}\ge c M
                        &&\text{if }Y>-D_z-2,\\
   &\#\{i:Y_*>Y_*^i\}+\#\{i:w_0<w_0^i\}\le C M .
 \end{aligned}                                                   \tag{AV6}
$$
The counting assertion holds whatever the replacement draws within the tubes.

Indeed on $U\le H+1$, a path for $Y>-D_z-2$ has bare score at least $-(D_z+2)A$ and remains in a fixed window by (SW3). Choose $J_*$ large enough for its starting bins throughout. Also the maximizing piece for $U$ exists when $U>H$, by 167. Each strict decrease of $U$ in one replacement must affect a counted site on that same piece. Each strict decrease of $Y_*$ must affect the selected optimizer. Both types of test are in a fixed window $|x|\le J_*+2$ at large $M$ after $Q$ is fixed. If at least one such change occurs for a piece then that piece touches this window. The piece attaining $U>H$ satisfies (AV1) by (SW1), so Lemma 1 applies to both pieces when needed. In one interval the number of tube tests touching a path portion is at most $C_Q(1+d_j)$. Summation proves the count in (AV6). This reasoning includes a cutoff change when the witnessing piece has arbitrary end times or extends far outside the tested range.

To check the choices and the first assertion, use Lemma 1 first with the fixed starting window of the optimizer. By (AV2) choose $B$ so large that at most $M/16$ intervals are lost to the score or bin difference conditions. Also the number of possible bin lists allowed by (AV2) is at most $\exp(C_3 M)$ for fixed $C_3$. This follows by summing the products of $\exp(-|b_j-b_{j-1}|)$ and paying $\exp(C_1 M)$, with $O(M)$ initial bins. Choose $\delta$ so small that
$$
                       e^{C_3 M} 2^M \delta^{M/16}
                                                    \le e^{-M}.
$$
Then take $Q,D$ by Lemma 2. On a fixed list, events $p_{j,k}<p_*$ for its prescribed bins are independent over the different intervals, so by the union bound over subcollections and lists no allowed list loses $M/16$ or more intervals to this last condition, outside error $e^{-M}$. The number of central intervals is at least $M/4$ for large $M$. This leaves the claimed number of tests. The constants for Lemma 1 in the larger tested window needed for the count can be chosen separately. This verifies (AV6).

The total number of tests is at most $C M^{2-\xi}$ and they partition into a bounded number of classes, disjoint within each class, using bin indices modulo an integer greater than $2Q+3$. In particular, outside probability $O_N(M^{-N})$,
$$
         \left|\frac1M\sum_i(\mathbf1_{H_i}-p_i)\right|
                                                \le M^{-\xi/4} . \tag{AV7}
$$
Each summand has mean zero, absolute value at most one and is independent of the others within its class. Use exponential Markov with the centered moment generating function bounded by $\exp(t^2/2)$ by convexity, then sum over the bounded number of classes. All the bounds from Lemma 1 to (AV7) use constants and a minimum $h$ which can depend on the fixed data. No extra power separation of $h$ and $M$ is needed in this result.
