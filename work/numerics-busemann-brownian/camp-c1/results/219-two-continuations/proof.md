# Two disjoint continuations from a prescribed small window

Use (UM1) of [139](../139-one-moment/proof.md) on an open set and the full weight assumptions of [117](../117-limits/proof.md), with compact uniformity. Use ordinary independent layers in the arriving coordinates. For the next proposition write $W=W_m(d)$ at integer duration $m$, $v=v(d)$, and use transverse coordinate $y=i-vt$.

**Proposition.** Fix an interval $I$ of physical stations on a deterministic initial cut with integer extreme stations at distance $K\ge1$. Write $y_0$ for the transverse position of the left extreme. Use $\mathcal R=W/K$. For some $\delta,c>0$ and large $\mathcal R$, except with probability at most $C\mathcal R^{-c}$ there is a common vertex on all leftmost geodesics from the sites of $I$ to all sites on the cut $m$ steps later with
$$
                          |y-y_0|\le W\mathcal R^\delta .    \tag{TC1}
$$
All these pairs communicate. The exceptional event of two such vertex-disjoint paths can be tested just on the layers strictly later than the initial cut up to and including the final cut.

The proof uses the meeting part of [181 §§1–3](../181-old-age/proof.md), since additivity of a matrix alone would give less control of leftmost choices in the presence of ties. First take the reversed formulation with $I$ at the final cut, a window as in (TC1) on the earlier cut and $y_0$ the transverse coordinate of the left extreme at the final cut. Translate the left extreme to station and time zero. With $D=\mathcal R^\rho$ as in 181 take the two stationary geodesics with labels $d-D/\sqrt W$ at station zero and $d+D/\sqrt W$ at $K$. That proof gives the following simultaneous bounds, at cost $C\mathcal R^{-c}$.
* Their stations at the earlier cut straddle the full window in (TC1), in the order of their final stations, by (OA3) and the following straddling estimate.
* They meet between the cuts. Indeed 181 uses the scale family (OA4), and (OA6) on a separating pair of windows to bound the no-meeting probability by this power.

We can reduce $\delta$ so all pairs communicate by (G2). The two selected path segments are leftmost between their own endpoints by the lower parent rule and splicing. For two leftmost geodesics with ordered endpoints at both cuts, their station order holds throughout. Otherwise a strictly reversed interval would have meetings on its two sides, since steps are zero or one. Leftmost choices between the meetings are identical. Thus every leftmost segment in the windows is sandwiched between the two indicated segments and contains their meeting vertex.

Now reverse time by $(i,t)\mapsto (i-t,-t)$. The graph again has steps zero and one, station order on each cut is preserved, and $y$ is unchanged at velocity $1-v$. Changing the charge from departure to arrival after reversal adds only endpoint terms for each fixed pair. Therefore leftmost geodesics transform to leftmost geodesics. The reflected label $-d$ has velocity $1-v$ and the same widths by axis symmetry. It satisfies (UM1) locally with the same constants by the same symmetry, since reflection reverses the order along an antidiagonal and negates its slope. The preceding reversed formulation at this label proves the proposition. Although the proof uses auxiliary stationary fields, a failure of the claimed meeting is decided by the finite kernels and choices between fixed endpoints, giving the stated layer measurability. $\square$

## A consequence on the band of 218

Use $N=\log_2 k$, $W_{t_*}=k$, $Q=\log_2 t_*$ and dyadic notation $T_j,W_j$ as in [218](../218-positive-frequency/proof.md). Fix $0<b<1/4$, $B\ge1$ and let $\chi>0$ be sufficiently small relative to $b$. For an integer $j<Q-bN$, use a deterministic cut of age $s$ and a deterministic transverse center $z$ with
$$
     \tfrac12 t_* k^{-\chi/4}\le s\le 2t_* k^{\chi/4},
                   \qquad |z|\le 3 k^{1+\chi}.              \tag{TC2}
$$
The probability that two leftmost geodesics from $|y-z|\le B W_j$ on this cut to the respective terminals $0,k$ at time zero are vertex-disjoint is at most
$$
                              C_B k^{-c_2 b}                \tag{TC3}
$$
for some $c_2>0$ independent of $b,B,\chi$, at large $k$. This concerns ordinary product weights after the cut.

Indeed $W_s(d)\ge c k^{1-\chi/4}$ and $W_j\le C k^{1-\xi b}$ by the scale ratios. Enclose the initial interval by integer extremes, with one extra site if necessary, so $\mathcal R\ge c_B k^{\xi b-\chi/4}$. The final sites are at transverse distance at most $C_B k^{1+\chi}$ from the left extreme's line. The window of (TC1) includes them for $\chi$ sufficiently small, proving (TC3). All statements remain valid with an arbitrary fixed factor in (TC2) by adjusting the size threshold on $k$.
