# Confinement from actual and arbitrary origins on shorter bands

Assume the general law, **(UM1)** and **(ST4)** at the tested length $k$ and label $d$, with the notation of [242](../242-global-locality/proof.md) and [240](../240-short-pieces/proof.md). Use both experiments as in 242, putting
$$
   M=\log_2 k,\quad N=\log_2 M,\quad Q=\log_2 t_*,\quad
                  0<b<g<\chi/16 .
$$
Take $0<\eta<\xi b/16$ and $0<\sigma<\eta/8$ for (GC1), $S$ and $R_*$ of 242. Use the dyadic notation $T_j,W_j,A_j,R_j$ of [216](../216-side-comparisons/proof.md). The band consists of all integers
$$
                         Q-gN\le j\le Q-bN .                 \tag{LC1}
$$
We consider ordinary path segments whose initial point $O'$ in the direction of travel, either physical orientation, satisfies
$$
   |y_{O'}|\le 2 R_*,\quad
      t_* M^{-\sigma/2}/2\le -t_{O'}\le 2 t_* M^{\sigma/2}.
                                                               \tag{LC2}
$$
Require their duration to be between $t_* M^{-\sigma/2}/4$ and $S$, their positions in $|y|\le 6R_*$, and that they are leftmost maximizing between any two of their vertices in the ordinary graph. In particular these are the ordinary portions to either side of a changed transition if selected by the lower parent rule and satisfying the stated bounds.

**Theorem.** Except on probability and mass $C M^{-c}$ we have the following conclusions for these paths, with bounds uniform over a compact set as usual.

1. For every prescribed $\epsilon>0$, at all $j$ in (LC1), **every** such path at every $O'$ satisfies
$$
              |y(t)-y_{O'}|\le C M^\epsilon W_j
                              \quad (|t-t_{O'}|\le 10T_j) .   \tag{LC3}
$$
Here $y(t)$ denotes transverse coordinate at physical time $t$ on the path.
2. Given any $\delta>0$, at all but $\delta N$ of the indices, for the actual meeting or displaced center $O$ the same estimate holds with a fixed $B_0 W_j$ on the right, for all the indicated paths starting at the actual vertex, its marks or their common parent. In particular (EU1) of [188](../188-exterior-upper/proof.md) and its extension back to local time $-4T_j$ hold there for cells with the usual time and transverse errors. The fixed-width conclusion can include the two additional tests of [234](../234-uniform-sides/proof.md) for (EU2), on deterministic cell grids of the usual spacings, including the principal grids below with a vanishing shear error in local units.

The first statement is for each fixed $\epsilon$, and the second for each fixed $\delta$. They can be used together for any fixed finite number of parameter choices. All estimates concern original ordinary weights, with no change of the underlying paths across a marked transition.

## 1. Side tests for a finite time range

Put $m=\lfloor Q-2gN\rfloor$. Cover (LC2) by reference rectangles of the form (VC1) of [217](../217-volume-count/proof.md) at index $m$, using a grid with spacings $T_m/4,W_m/4$ in time and transverse position. There are only polynomially many in $M$ since $W_m\ge c k M^{-2g}$. Each lattice vertex has a choice with room for all shifts by at most two in either original coordinate. Take a deterministic choice for each. Write $(t_0,y_0)$ for the reference coordinates. For each direction of travel use the earlier reference point in travel time as in 217, offset by $2T_m$ and rounded. The tests below use extensions of the ordinary background to all times, as in 235.

Use signs and the two orientations in 216, denoting its sign by $\sigma'$ and travel orientation by $e$. Write $y'$ for its signed transverse displacement from that reference, with time in the following display measured from the reference in the direction of travel. Use exactly the constants $a,\lambda$, labels $d_l$ and speeds $q_l$ of (SX1) with
$$
    L\le l\le l_j=\lceil\log_2(S/T_j)\rceil+2,\qquad
    D=2^l,\quad u=aD^{1-\lambda}W_j,\qquad
                          j\text{ in (LC1)} .
$$
Here $L$ is sufficiently large, either fixed or $\lceil\epsilon' N\rceil$ with $0<\epsilon'<\min(\epsilon,b/4)$ in part 1. The last time $4 D T_j$ for $l=l_j$ is enough to cover the entire path relative to the reference. Use as the side domain
$$
          y'\ge u/2,\qquad |y|\le k M^{\chi/2} .             \tag{LC4}
$$
Test for a path on $[0,4D T_j]$ with $|y'-q_l t-u|\le u/8$, leftmost maximizing among paths in (LC4) between its own endpoints. The word leftmost always refers to physical station order. The desired tube has room in the upper restriction of (LC4), since
$$
                D W_j\le C S R_j\le C k M^{g+\sigma}
                                        =o(k M^{\chi/2}).
$$
All tested times lie within $C S$ of zero in physical time. Throughout (LC4) on these times we may take all upper weights at most $2H$ outside a power error in $M$ by 240 part 1. For the extension after the terminal time use the ordinary product bound at the same scales, directly from (ST4), since the extension is independent in both experiments.

If every test at $j$ succeeds for one reference, (VC4)'s path comparison gives
$$
                  |y(t)-y_{O'}|\le C 2^L W_j                 \tag{LC5}
$$
during the first $10 T_j$ for every allowed start in its rectangle. We check the changes to that argument. The available path duration is much larger than $10 T_j$ by the gap $b-\sigma/2>0$. For the endpoint condition,
$$
           R_j\, t_* M^{-\sigma/2}
                  \ge c k M^{\xi b-\sigma/2}\gg R_*          \tag{LC6}
$$
by (G2), so no signed endpoint can be higher than the corresponding comparison there. At the actual start each comparison lies strictly above the path in its signed coordinate by the large intercept. A strict excursion above a comparison would force the path to stay above up to the first of their endpoints. Indeed an excursion returning to a meeting has two meetings surrounding a strict difference. For the part strictly above between meetings the path is in (LC4), using also the assumed physical window. It is then leftmost in this restriction between the meetings, as is the tested comparison by splicing. This is impossible. Order cannot reverse without a meeting for ordinary steps. At $4DT_j$ the next comparison is strictly below the present one by (SX1) and the choice of $a$, so the excursion would propagate to the actual endpoint. This proves the assertion from the first comparison on both sides, as in 217. No infinite sequence of tests is required.

## 2. Product errors for a given reference

Put $w=W_{4D T_j}(d_l)$, $F=\sqrt w$. By 216 §2,
$$
   c W_j\le w\le C D^{1-\xi}W_j,\qquad
       u/w\ge c D^{\xi-\lambda},\qquad H=o(F).               \tag{LC7}
$$
Indeed the time at height $A_j$ for $d_l$ is comparable with $T_j$ and $A_j\ge c A_* M^{-g/2}$. As in 216 take disjoint parallel trial strips in the desired tube, displaced by at most $u/64$, of fixed radius $B_*w$ around each line and spaced by $(2B_*+4)w$. Use all those in that range with a fixed grid of shifts. There are at least $c u/w$ choices for large $L$. At the rounded endpoints test for the lower score $-C_4 F$ centered at $d_l$ and confined to this strip. The individual product success probabilities are at least $1/2$ by (CL1) of [146](../146-confined-lower/proof.md), using physical forward time, and these tests are independent. Failure of all gives product probability $C\exp(-c D^{\xi-\lambda})$.

If some trial works and the comparison fails, there exists a path in (LC4) starting and ending at the trial endpoints, with tilted score at least $-C_4F$, and with tilted transverse diameter at least $u/16$. Take a leftmost optimizer in the restriction for the successful pair to see this. On our upper cutoff the path uses only weights at most $2H$. Assign its diameter to the small range below $2D W_j$, or to $P W_j$ through $2P W_j$ with $P=2^z D$, $z\ge1$. In the small range set $z=0,P=D$. Then all its sites are at
$$
       u/2\le y'\le C P W_j,\qquad
    \text{tilted diameter}\ \ge c P D^{-\lambda} W_j .
$$
Use as the error event the existence of any such path with its own upper cutoff. The probability in product law is at most $C\exp(-c P^{\theta_1})$ for some $\theta_1>0$. In fact (GT4) of 164 at $d_l$ has no positive excess on the path by (LC7), and its penalty in $w$ units is at least $c P D^{\xi-\lambda-1}\ge c P^{\xi-\lambda}$. There are at most $C(1+u/w)$ starting bins for the prescribed trials. These error events and the failed trials at $z=0$ depend only on the sites in the stated transverse interval up to a constant enlargement of its upper bound.

## 3. All but a small fraction for the true center

Use a fixed large $L$. At a prescribed reference, for each $l,z$ the error events of §2 across $j$ are independent in at most $C(l+z+1)$ residue classes. Indeed their distances in transverse coordinate from $y_0$ are between $c 2^{(1-\lambda)l}W_j$ and $C 2^{l+z} W_j$, using also the rounding error. Apply (G2). One may union over the signs and orientations at a given index. Thus by the proof of (VC9) of 217 the probability that errors occur at more than $\delta N/2$ indices is at most $C_D M^{-D}$ for any prescribed $D$, by taking $L$ sufficiently large. To recall the summation, allocate proportions $c\delta/(1+l+z)^4$ to each pair $l,z$, summing to less than $\delta/2$. Exponential Markov in one residue class with parameter a small constant times $2^{\theta_1(l+z)}$ pays for the corresponding count divided by the number of classes. The logarithm of the moment cost is at most $C N\exp(-c 2^{\theta_1(l+z)})$ after decreasing $\theta_1$ also for the trial failures. Increasing $L$ makes the resulting bounds summable at any required rate.

Use (HW5) with $D$ there a fixed sufficiently large multiple of $\log_2 M$, rounded up, and with its center restriction exponent $C_1=\sigma/4$. At each proposed finer pass in (HW4), there are at most a bounded number of reference rectangles needed for all origins within two of its cell's possible centers. All the error supports for each such reference are outside its fresh box by the transverse lower bound, since the fresh width is $o(W_m)$ and $W_m=o(W_j)$ uniformly. The sum over these deterministic references at the proposed cell is still smaller than any required power of $M^{-1}$ by the preceding choice. Thus (HW5) proves the desired count of indices with (LC5) on the retained event, since a larger count of original failures would imply the corresponding exterior errors for every proposed pass. Use (RA1) and 242 for the locations and path durations. In particular the incoming path from the common parent can be taken back to time $-S$ and the outgoing ones to time zero. Their positions are controlled by 242, and the earlier path is leftmost between its vertices by the ordinary tie rule. The actual displacement lies in (GC1) on the retained event. Cell rounding and the shifts of the origins by one step are absorbed in $B_0$. This gives the claimed confinement in the two experiments.

For the optional tests (US1), fix the radius sufficiently large after this confinement constant. For one proposed finer cell of (HW4), at each band index the points of that cell meet a bounded number of the prescribed observation cells. This uses the time and transverse mesh sizes and the small change of shear across the finer time length. The supports of both tests are exterior to the proposed finer box. For the transverse annulus they lie at distances between $(D'/2-1)W_j$ and $(D'+1)W_j$ from the finer center for fresh radius $D'$. For the time slab the distances are between $c T_j$ and $C T_j$. Using each family separately they are disjoint in a bounded number of residue classes by (G2), independently of $D'$ large. Sum over the bounded number of candidates at each index. Since the fixed product failure probability can be made arbitrarily small in 234, a subset bound in the classes again gives any prescribed power of $M^{-1}$ for more than $\delta N/2$ additional losses. Apply the same transfer. All constants defining (HW5) here concern its own fixed tests, independent of the choices for the additional tests.

## 4. The wider bound at every origin

For (LC3) take $L=\lceil\epsilon' N\rceil$. At a single reference the probabilities in §2 are now smaller than every inverse power of $M$, also summed over indices and the auxiliary scales. For references far from the true center some of those tests could use weights inside a proposed finer cell. We give the modification proving the same assertion uniformly.

In this section $D$ denotes the depth in (HW5), while $D_l=2^l$ in the side comparisons. Set $q=\lfloor Q\rfloor$ and $D=\lceil P_0\log_2 M\rceil$ for a sufficiently large fixed $P_0$, greater than $P$ for the short pieces in 240. For a proposed pass in (HW4) discard from the trial list all strips touching its fresh box. At most one strip is lost for each $j,l$ and sign and orientation. In fact during the tiny time interval of that box the drift of the trial relative to the original moving frame is at most $C R_j T_{q-3D}=o(W_j)$, and the box has width $o(W_j)$ by (G2). The gap between successive strips is at least $2w\ge c W_j$. The remaining trial events are exterior and independent in product law, with at least $c u/w$ trials remaining after reducing $c$. Their simultaneous failure is still smaller than every inverse power of $M$.

For the upper test split a candidate optimizing path at the entire time projection of the proposed box. The two outer ordinary pieces are in its exterior. Under product law require for **every** such exterior piece in (LC4) with weights at most $2H$,
$$
             R_{d_l}(\pi)/F\le M^{\delta_1}-
                            c_5\operatorname{diam}_{d_l}(\pi)/w ,
                                                               \tag{LC8}
$$
where $\operatorname{diam}_{d_l}$ is the diameter of $i-v(d_l)t$ without scaling, and $0<\delta_1<\epsilon'(\xi-\lambda)/2$. Use (GT4) with slab length $4D_l T_j$ where $D_l=2^l$. Only polynomially many in $M$ starting bins are needed. The transverse range in this tilted frame differs from the range of (LC4) by at most $C D_l W_j$, and $w\ge c k M^{-g}$. The cutoff is below $F$ by (LC7). Just as in 241 §1 this is an exterior test since we test existence of violations only on the given time portions. Its product failure probability is smaller than every inverse power of $M$.

The intervening time piece has length less than $h_0$ from 240, and the portion in that proposed box's time projection is at positive ages on the retained range. By (SPb) of 240 its $d$-centered score is at most $E-c_6\operatorname{diam}_y/F_0$, where $E=A_* M^{-\chi/2}$ and $F_0=A_{h_0}$. To change to $d_l$ use convexity of $b(\cdot)$ and $b'(d)=-v$, which give
$$
        R_{d_l}\le R_d+|d_l-d|\operatorname{diam}_y .
$$
Here $|d_l-d|\le2/A_j=o(1/F_0)$. The tilted diameter exceeds the original one by at most $C R_j h_0=o(W_j)$, and $E=o(F)$. Thus the intervening piece satisfies the bound of (LC8) with a possibly smaller fixed $c_5$, since $F_0\le C F$ and $w=F^2$. This uses the simultaneous original-array assertion of 240 with no extra summation over hidden fillings.

The three inequalities imply that a path at tilted score at least $-C_4 F$ has diameter at most $C M^{\delta_1}w$, which is strictly below $u/16$ by (LC7) for all these $l$. Hence the remaining trial and the upper bounds imply the comparison. All product failures in this modification may be summed over the polynomial family of references, indices and scales at the proposed cell. Applying (HW5) proves (LC3) via (LC5). This completes the proof. $\square$
