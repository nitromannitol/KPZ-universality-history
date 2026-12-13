# Positive background weights close to the actual center

Assume the full law conditions and **(UM1)** as in [218](../218-positive-frequency/proof.md), on an open set with compact uniformity. Use both measures there and write $O=(i_O,-\tau)$ for the center. Write $N=\log_2 k$, $Q=\log_2 t_*$, $W_{t_*}=k$, $T_j=2^j$ and $W_j=W_{T_j}(d)$.

**Theorem.** For every fixed $0<g_0<1/2$ there exist $\epsilon,c>0$ such that, except on probability and mass $C k^{-c}$, for $h=\lfloor Q-g_0 N\rfloor$ we have
$$
 \begin{split}
  W_i(-s)\le k^{1/2-\epsilon}\quad\text{whenever}\quad
       |s-\tau|\le C_0 T_h,\quad
           |i+vs-i_O-v\tau|\le C_0 W_h .                   \tag{CPe1}
 \end{split}
$$
Here $W_i(-s)$ is an ordinary vertex weight, including a possible unused background weight, and $C_0<\infty$ is any fixed constant. There is no hypothesis (VS1). The result does not extend by this proof to the two integrating marks or to large negative weights.

## 1. A test in the later layers

Take $g=g_0/2$ and $b>0$ sufficiently small for 218, and $\chi>0$ as small as necessary in (PF2), (TC2) of [219](../219-two-continuations/proof.md) and the estimates below. Use exact shear and keep centers satisfying (PF2) and the conclusion of 218 in the band (PF1). Require also that at some level $j$ counted there, on the strip from $T_j$ to $3T_j/2$ in local cell time, the two outgoing paths occupy two of a deterministic finite list of separated windows at the same deterministic cut. More precisely the cut and pair of windows belong to the list for the cell and the two occupied stations are in the respective windows. This is the selection in [188 §2](../188-exterior-upper/proof.md) on that strip. It is among its additional tests. At such a level all indicated stations are in bounded windows in units of $W_j$, the gap between the two listed windows has at least $c W_j$ intervening stations and the list size is bounded independently of $j,k$. The discarded probability and mass are $O(k^{-c})$ by 218 and [184](../184-natural-position/proof.md).

Call a site $(i,-s)$ as in (CPe1) a tested site if it also exceeds $U=k^{1/2-\epsilon}$. For large $k$ its age and transverse location satisfy
$$
    \tfrac12 t_* k^{-\chi/4}\le s\le 2t_* k^{\chi/4},
                   \qquad |i+vs|\le 2 k^{1+\chi},           \tag{CPe2}
$$
since $T_h=o(t_* k^{-\chi/4})$. Moreover $T_h/T_j$ and $W_h/W_j$ tend to zero uniformly by (G2). Thus for a fixed level $j$ and proposed tested site there are at most a constant number of possible cells. The listed cut at any such cell is between $T_j/2$ and $2T_j$ steps strictly **after** the tested site, since the center time error is at most $T_j/12$. It is also strictly after the actual meeting or displacement.

Fix any choice of cell and listed cut and window pair. Necessarily there are two vertex-disjoint leftmost geodesics from these windows to the respective terminals. Indeed the outgoing paths are disjoint beyond the center and are leftmost on all ordinary segments. In the ordinary case this uses the first meeting and the common tie rule. In the displaced case a meeting would force the same selected ancestor at the altered layer. Denote this necessary event by $E$. It uses only the product layers strictly **after** the listed cut. By (TC3) with a fixed enlarged window,
$$
                         \mathbb P(E)\le C k^{-c_2 b} .     \tag{CPe3}
$$
The parameters obey (TC2) with fixed factors, by (CPe2) and the cell bounds.

Put $p_U=\mathbb P(\omega>U)$ and let
$$
              S=\lceil 3 t_* k^{\chi/4}\rceil,\qquad
              B=\lceil 6 k^{1+\chi}\rceil .
$$
For each age $0\le s<S$ there are at most $B$ sites in (CPe2). For fixed $j$ the ordinary probability is therefore bounded by $C S B p_U k^{-c_2 b}$, by independence of the tested weight and $E$ and the uniform list size.

## 2. At and after the displaced source

For $s=\tau$ use [190, (BT5)](../190-both-tails/proof.md), which is uniform even given the earlier profile and all strictly later layers. More explicitly, conditional on those data and the event for the tested weight on the altered layer, the two possible positions using it as an unused weight cost at most twice the full integral of the density. For every other position the same deterministic area comparison (LM8) in [131](../131-large-marks/proof.md) holds across these positions once their own unused weights obey its lower bound. Imposing those two bounds separately in each summand costs a factor at most four, as the tested weight is elsewhere. Summing the area bounds with the kernel on dyadic shells gives a constant. Integrating with (CPe3) gives a total at most $C S B p_U k^{-c_2 b}$ for this case at fixed $j$.

For $s<\tau$ take the density $b_{s+1}$ of [178](../178-future-density/proof.md) evaluated on the last $s+1$ layers. For any deterministic choice $i_s$ of one station per age, under the law with $W_{i_s}(-s)$ conditioned to exceed $U$, for some $a>1$ we have
$$
       \left(\frac1S\sum_{s=0}^{S-1}\mathbb E_{\rm cond}
                               b_{s+1}^{a}\right)^{1/a}
                       \le C\log(2+k+S).                    \tag{CPe4}
$$
We can suppose $p_U>0$. This is the norm estimate in [182 §2](../182-later-peaks/proof.md), conditioning only the one tested site at the indicated age separately in each summand. Indeed (LP4) gives the variation and shift moments for a raised value, independent of how high. Subtracting the affine input value in the leading term of (FDen4) gives (CPe4) at half their order. The events $E$ at this age use layers strictly after it and still have the product bound (CPe3). Apply Hölder in (CPe4) including the uniform average over $s$. Enumerate the $B$ possible sites per age, filling gaps arbitrarily with an empty necessary event. Use the union of the bounded number of necessary events for each site. The contribution in this case at fixed $j$ is at most
$$
               C S B p_U\log(2+k+S)\, k^{-c_2 b(1-1/a)}.   \tag{CPe5}
$$

## 3. Before the displaced source

Suppose $\tau<s$. There is a single selected common prefix from the tested age through the parent of the two marks. Separate two cases.

**The selected paths do not visit the tested site.** Conditioning on the tested weight being above $U$, replace it by an independent weight with the law given $\omega\le u_0$ for a fixed $u_0$ with positive lower probability and $u_0<U$. The two selected paths keep their heights, using a pin before the change. Every other path can only decrease in value. In particular the displacement is still successful, since any new optimizer must already have been an optimizer. The later event $E$ stays unchanged. To see this comparison with infinite input, use the common stationary profile immediately before the tested layer and evolve through the subsequent layers, including the common prescribed displacement. This profile is independent of the weight being changed.

Set $m_s=s-\lfloor T_j/4\rfloor$. For the choices being counted, $0\le m_s\le\tau$ by $s-\tau\le C_0T_h$, and $E$ is determined by the last $m_s$ layers, since its cut is at least $T_j/2$ steps after the tested site. The replacement distribution has density at most a constant times product. Drop all restrictions except $\tau\ge m_s$, success and $E$, after replacement. Thus the mass for this site and choice is at most
$$
                         C p_U\,\mathbb E[b_{m_s}\mathbf1_E].
$$
The maps $s\mapsto m_s$ are injective at fixed $j$. By (FDen1) of 178 the average of $b_{m_s}^a$ in the same range of $s$, with denominator $S$, is at most $C\log^a(2+k)$, reducing $a>1$ if necessary. Hence this part satisfies (CPe5) as well, by the same enumeration.

**The selected paths visit the tested site.** Fix $s$ and a candidate cell and list choice at $j$. Now start the process at the single seed $i$ at time $-s$, until the listed cut. Use the two listed windows as terminal lists, with raw offsets the ordinary continuations to the respective original terminals from these windows, omitting the weight at the listed cut. They are finite for the cells in use, since by (G2) we may take $\chi$ so small that $k^{1+\chi}=o(t_* k^{-\chi/4})$, and the velocities are in a compact interior interval. The two selected tails from the tested site are optimal to these lists with the prescribed offsets. Every maximizing path from this seed for each list must use the designated mark. Indeed a competitor can be attached to the old path up to the tested site and completed using its offset. A strictly better value contradicts optimality, and a tied path using a different choice contradicts the original success. The prescribed layer lies strictly after the seed and before the listed cut.

Thus we can sum at this $s$ and choice over all possible tested $i$ in a transverse window of width $C W_j$ about the cell, dropping the old prefix and all other requirements except the high weight, the new two-list success and $E$. The number of cells at fixed $s$ to be considered is at most $C B/W_j$. Indeed their times are within $T_j/12+C_0 T_h$ of $-s$ and their transverse coordinates in a strip of width $C B$. Enlarge each seed window to a deterministic interval of size between $W_j$ and $C'W_j$ containing all the indicated stations. For each seed its own weight before the first charged layer supplies the factor $p_U$ independently. Given the layers after the listed cut, the offsets and $E$ are fixed. The seed version of [162, (TL1)](../162-translated-lists/proof.md) bounds the sum of two-list success masses over these seeds by $C W_j$. In fact the duration is in $[T_j/2,2T_j]$, all the seeds and lists are in fixed windows in $W_j$ units and the intervening list gap is at least $c W_j$. The bound includes the sum over all displaced layers and locations in this slab. The value assigned to a single seed does not affect the success test. Multiplying by the probability in (CPe3) and summing gives at most $C S B p_U k^{-c_2 b}$ in this case.

## 4. Conclusion

By [145 §1](../145-power-passage/proof.md) and the spread bounds (UM2) of 139,
$$
          t_* k\,p_U\le C k^{(4+\beta)\epsilon}.
$$
Indeed $t_* k=k^2/m(d,k^{-1/2})$ and $m(d,k^{-1/2+\epsilon})/m(d,k^{-1/2})\le C k^{\beta\epsilon}$. The sum over the $O(N)$ possible levels and all the cases above is bounded by
$$
             C (\log k)^2 k^{5\chi/4+(4+\beta)\epsilon
                                      -c_2 b(1-1/a)} .
$$
The constants $c_2>0$ and $a>1$ are independent of $\chi,\epsilon$. Choose $\chi$ sufficiently small for this and all earlier restrictions, then $\epsilon$ sufficiently small. Restoring the initial exceptional sets proves (CPe1). $\square$

The seed average in §3 applies to visits to a high **ordinary** site strictly earlier than a successful source. The two integrating coordinates on the source layer have a different joint measure. No product tail bound for those coordinates at the threshold in (CPe1) was used.
