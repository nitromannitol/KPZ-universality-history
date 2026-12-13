# Confinement for a full comparison slab

Use the assumptions and notation of [241](../241-slab-baseline/proof.md), including **(UM1)** and **(ST4)**. All assertions here use the actual ordinary background in either experiment, including unused weights. In forward time consider the interval $[-S,0]$ with transverse coordinate $y=i-vt$. Fix parameters
$$
  0<\eta<\chi/8,\qquad 0<\sigma<\eta/8,\qquad
  t_* M^\sigma\le S<2t_* M^\sigma\quad(S\text{ dyadic}),\qquad
       R_*=k M^\eta .
$$
A layer option in this proof is ordinary, or uses any one transition of [94, (AR2)](../94-rectangles/proof.md) at age
$$
                  t_* M^{-\sigma/2}\le s\le t_* M^{\sigma/2}
                                                               \tag{GC1}
$$
at any position with the two new weights bounded in magnitude by $C H$ for fixed $C\ge1$. Take the ordinary stationary profile at time $-S$ and apply the chosen option.

**Theorem.** Except on probability and mass $C' M^{-c}$ the following statements hold simultaneously.

1. All maximizing paths from the given profile to every terminal $|j|\le k M^{\eta/2}$, for every layer option, are in $|y|\le R_*$ on this time interval.
2. For any layer option, change the weights arbitrarily in $|y|\le R_*$, keeping the transition rule. This includes changing any marks there. Every maximizing segment between any two points in $|y|\le2R_*$ in the slab stays in $|y|\le 6R_*$. The statement concerns fixed-endpoint maximizers whenever there is a feasible path.

The event can include the actual displaced option, since its age and marks meet these bounds up to a further power error by [238](../238-relative-age/proof.md) and 232. The second statement does not bound the scores of the paths after further changes.

## 1. An unrestricted upper estimate

Use $A=A_S$, $W=W_S$ in this section and put $R_0=k M^{\chi/3}$. For every sufficiently small fixed $\delta>0$ we claim that for pieces with at least one endpoint in $|y|\le R_0/2$, throughout the slab and at all options **before** arbitrary changes,
$$
                 R(\pi)\le C A M^\delta-c_1\operatorname{diam}_y(\pi)/A .
                                                               \tag{GC2}
$$
The score uses the plane at $d$. In $|y|\le 3R_0$ this follows from (BL2) directly. We prove an exterior estimate for pieces staying in $|y|\ge R_0/2$, with one endpoint in $|y|\le R_0+2$ and diameter at least $R_0/2$. For these we claim the upper bound $-c_2\operatorname{diam}_y/A$.

Group the latter diameters as $B W\le\operatorname{diam}_y<2 B W$ with dyadic $B$. Thus $B\ge c M^{\chi/3-\sigma}$ since $W\le 2 k M^\sigma$. Each such piece stays within $C_3 B W$ of the zero line. By (ST5) of [232](../232-separate-tails/proof.md) we can require $\omega\le C_4\sqrt B A$ throughout this strip on these ages, simultaneously for all such $B$, outside a single error $C M^{-c}$. Indeed $H(1+C_3 B W/k)^{1/2}\le C_4\sqrt B A$. We estimate under product law, for ordinary subpieces **confined to the exterior** in that strip and using only weights below or equal to this threshold, the failure probability of
$$
                 R(\pi')\le \delta' B A
                           -c_3\operatorname{diam}_y(\pi')/A .
                                                               \tag{GC3}
$$
Here $\delta'>0$ can be fixed arbitrarily small relative to the diameter penalty. It suffices to test existence of a violating piece, an event of the given exterior weights alone. As in [237 §3](../237-shorter-localization/proof.md), (GT4) of [164](../164-grid-travel/proof.md) with a large fixed excess threshold has first term at most $\delta' B/2$ in each of the $O(B)$ starting bins except for product probability $C B e^{-c B}$. For its second term sum the normalized excess with the indicated upper truncation over the whole strip. The mean is at most $C B$ times the inverse cube of the excess threshold by (PP1) of 145. The individual bound is $C_4\sqrt B$. Exponential Markov as in 237 gives failure at most $C\exp(-c\sqrt B)$ for a sufficiently large fixed excess threshold. The sum over $B$ is smaller than any inverse power of $M$.

To transfer this event, use (HW5) of [239](../239-tiny-windows/proof.md) with $C_1=\sigma/4$ in (HW3) and $D$ a sufficiently large fixed multiple of $\log_2 M$, rounded up. Every possible fresh box there is contained in $|y|<R_0/2$ since the centers are within $k M^{\sigma/4}$ of zero in transverse coordinate and its width is at most a fixed multiple of $k$. Thus the entire tested event is exterior. This proves the asserted control at power cost, after including (HW3)'s omission and (ST5).

Split a switched exterior piece at the changed step. On both remaining subpieces use (GC3) for the original $B$, since this test had no lower diameter restriction on $\pi'$. The step itself has upper score at most $C_5\sqrt B A+C$ by the cap and option bounds. The sum of diameters loses at most two. Taking $2\delta'<c_3/4$ proves the claimed strictly negative bound, including the ordinary case.

For an unrestricted path oriented from its endpoint in $|y|\le R_0/2$ for purposes of decomposition, separate the excursions past $2R_0$ in absolute transverse position from the region $|y|\le R_0$. Specifically use the intervals outside the latter region between visits which reach beyond $2R_0$, including any such last interval ending at the other endpoint. Take the adjacent contacts with $|y|\le R_0$ as endpoints when available. All these portions meet the exterior conditions for large $k$, by the bounded step size. The remaining portions are in the inner region and there are at most one more of them than the number of these excursions. Scores are always summed in physical forward time. Half the negative diameter cost of each excursion absorbs one positive $C A M^\delta$ term, since $R_0/W\ge c M^{\chi/3-\sigma}$. Keep $\delta<\sigma$. The sum of diameters dominates the diameter of the whole piece. This proves (GC2).

## 2. Trial paths

For every moving line of transverse position $z$ in $|z|\le4R_*$ take endpoints on the nearest stations at $-S,0$. For any layer option there is a path confined to distance $C_6 W$ of that line with
$$
                         R(\pi)\ge-C A M^\delta .              \tag{GC4}
$$
In fact divide at the layer with the altered step. For the ordinary case one can use a direct link. Both ordinary portions in a division have lengths between $t_* M^{-\sigma/2}/2$ and $S$, so each is covered by (BL3) with a dyadic $h$ at most that duration and at least half of it. At the changed step take the same station before and after the step, within two of the specified line. Choose it among two adjacent possibilities with both ordinary weights at this station at the two times at least $-U$. This is possible by part 1 of [240](../240-short-pieces/proof.md) applied to the four sites. The holding step is legitimate at every option. Its arriving weight is at least $-U-C H$, including the case where it is a mark. The final weight at time zero is at least $-U$ on the fixed-cut test of 240. Apply (BL3) to the ordinary pieces and add endpoint weights, costing at worst $2U$ for these pieces. The small transverse offsets fit the windows uniformly. This proves (GC4). All the weights needed are within (BL0) of 241 up to fixed factors. The same construction with shifted $z$ uses the simultaneous assertions, so there is no count of individual lines in this cost.

## 3. The stationary input

Write $i_0$ for a station nearest $-v S$ and
$$
          Z_i=H_i(-S)-H_{i_0}(-S)-d(i-i_0).
$$
For any sufficiently small fixed $\varepsilon>0$ require
$$
        |Z_i|\le A M^\delta+
                     \varepsilon |i+v S|/A \qquad(i\in\mathbb Z).
                                                               \tag{GC5}
$$
In product probability this costs $C_\varepsilon M^{-c_4}$ for some $c_4>0$. Indeed use (FM2) of [160](../160-four-plus/proof.md) on the central radius $M^\delta W$ and the successive doubled radii outside. At distance of order $2^j M^\delta W$ the threshold is at least $c_\varepsilon 2^j M^\delta A$, whereas the maximal $p$th norm out to the larger radius costs $C(2^j M^\delta)^{1/2}A$. Summation gives the claim.

We check the transfer at this power. Use (XC3) of [235](../235-outside-cells/proof.md) with the center range (HW3) of 239 at exponent $C_1=\rho$ arbitrarily small. Take
$$
          n=\lfloor\log_2 t_* -P_1 \rho\log_2 M\rfloor,\qquad
          b=n,\qquad a=n-\lceil P_2 \rho\log_2 M\rceil .
$$
As in 239, $P_1$ sufficiently large independently of $\rho$ ensures (XC1), with $B\le C M^{(2+2P_1)\rho}$. Take $P_2$ sufficiently large independently of $\rho$ for power decay of the first term of (XC3). For $\rho<\sigma/2$ all candidate boxes are strictly later than age $S$. Thus (GC5) is an exterior event since the stationary differences at the earlier cut are functions of its weights and the past by 117. Choose $\rho$ small enough that $(2+2P_1+2P_2)\rho<c_4/2$. Both error terms then decay as powers, as does omission of (HW3) by 238. This proves (GC5) at the asserted cost.

## 4. Consequences

Consider a path to $|j|\le k M^{\eta/2}$ from the stationary input at time $-S$. Its score relative to the same plane and pin equals $Z_i+R(\pi)$ from initial station $i$. Since $|i+vS|\le |j|+\operatorname{diam}_y(\pi)$, (GC2) and (GC5) bound this by
$$
      C A M^\delta+\varepsilon |j|/A
                    -(c_1-\varepsilon)\operatorname{diam}_y(\pi)/A .
$$
The trial (GC4) with $z=j$ gives at least $-C A M^\delta-\varepsilon(|j|+1)/A$. Fix $\varepsilon<c_1/2$. For a maximizer its diameter is at most $C(W M^\delta+|j|+1)=o(R_*)$ uniformly. This proves the first assertion, also for the ordinary background considered in the displaced experiment.

For the second assertion take the trials at $z=\pm 3R_*$ and $z=\pm 4R_*$. On each side choose a trial whose entire strip is farther than ten spatial steps in transverse coordinate from the possible marked pair at its time. This is possible since $W=o(R_*)$. The trial stays entirely outside $|y|\le R_*$ and every subpiece has score at least $-C A M^\delta$ by (GC4) and subtraction of the two complementary upper estimates from (GC2). These estimates are used before the arbitrary changes. The trial remains present at the same scores in the changed graph.

Suppose a maximizing segment as in the theorem goes beyond $6R_*$ on one side. The relevant trial meets it on both sides in time of the excursion. Indeed an order exchange without meeting is impossible near the trial since at the changed step all possible edges there are ordinary or uniformly translated ordinary steps. In particular we never need this assertion between two marked children with the same two possible predecessors. Take the last meeting before and the first meeting after the indicated excursion point. Between the meetings the segment stays on the outer side and hence avoids all additional changes. By (GC2) its score is at most
$$
                      C A M^\delta - c_1 R_*/A .
$$
This is strictly worse than the trial subpiece for large $k$ since $R_*/W\gg M^\delta$. Replacement contradicts optimality. This proves both assertions. $\square$
