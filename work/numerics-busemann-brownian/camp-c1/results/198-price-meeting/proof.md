# Prices at an old realization and an event forcing a central meeting

Use [197](../197-slack-band/proof.md) with all its hypotheses, including (UM1) and (VS1), and the cells and local coordinates $s,X$ of [196](../196-slab-tests/proof.md). Keep $M,S,U$ and $y=i-vt$ of [194](../194-ordinary-barriers/proof.md). Fix a level and a possible center cell. Write $T,W,A$ for its scales, $e=R/A$ for the normalized score charging arrivals and subtracting the plane $dj+b(d)t$, and $d_X$ for transverse diameter in units $W$. Use the conventions of [109 §2](../109-brackets/proof.md). All path assertions use the lower-index maximizing parent on a tie when selecting an ordinary path. We prove the two inputs from §§2–3 there, distinguishing the roles of the experiments.

## 1. Old prices

On an actual old realization let $p_-$ be the common selected site on $s=-4T$, $q_Y$ the selected site for terminal $Y=F,G$ on $s=4T$. Write $p_*$ for the centered height at $p_-$ and $\mathcal Z_Y$ for the centered height at $Y$ in that realization. The cell's fresh box is
$$
                  -2T<s\le2T,\qquad |X|\le D ,
$$
and its closed box includes the lower cut. Fix a large $L_0$ bounding the old selected positions between $s=-4T$ and $4T$ in $X$, and $D\ge L_0+4$. A comparison array is the original ordinary background in either experiment or, **for ordinary old data only**, the same array with a placeholder transition at a source in the cell and marks zero. The choice specifies the graph even outside the fresh box. With $\widehat Z^\star$ the centered height in a comparison array and $E^\star(p,q)$ its best centered path score, set
$$
     P^\star(p)=(\widehat Z^\star(p)-p_*)/A,\qquad
     R_Y^\star(p)=(E^\star(p,Y)+p_*-\mathcal Z_Y)/A .
$$
The heights throughout use a common pin before the possible alterations.

**Proposition 1.** At all but an arbitrarily small fixed fraction of levels in either experiment, up to probability and mass $O(k^{-c})$ for some $c>0$, the indicated location bounds hold and for all comparison arrays
$$
   \begin{split}
    |P^\star(p)|+|R_Y^\star(p)|&\le B_0
                    &&(|s|\le2T,\ |X|\le D+2),\\
     |\widehat Z^\star(Y)-\mathcal Z_Y|&\le A
                    &&(Y=F,G).
   \end{split}                                               \tag{PM1}
$$
The same prices are bounded for the actual old array. Here $L_0$ is fixed first, and $B_0$ may depend on $D$. A bound for any previously fixed smaller window is independent of how large a fresh box is used. The prices on the top cut are identical for all options, since continuations omit the cut.

Keep the graph of one comparison array and change weights arbitrarily in the fresh box, including both integrating coordinates if applicable. Evaluate the new centered candidate to terminal $Y$ relative to $\mathcal Z_Y$ in units $A$. If the path misses the closed box this value is at most one. Otherwise use the first contact, stepping back by one step when that first contact is on a counted layer, for the point $p_1$. Use the last contact for $p_2$. The upper bound is
$$
                P^\star(p_1)+e_{\rm new}(p_1,p_2)+R_Y^\star(p_2) ,
                                                               \tag{PM2}
$$
where the middle term is the score of this path portion. If the candidate is maximizing, the entire portion lies in $|y|\le7M$. Analogous bounds without the continuation apply to a candidate ending in the closed box. For a path through the bottom and top cuts in the box, the sum with best input and continuation is attainable for each specified middle path.

**Proof.** Apply (NA12) of [192](../192-near-age-arms/proof.md) to the three arms, allowing the time from the selected center through $4T$ in both directions. The allowance through $8T$ there covers the origin shifts, including use of the parent before an alteration. Use (LT1),(LT2) of 196 on $|s|\le 4T$ for the window $D+3$ at minimum duration $T$. Take (BT3) and (CS1) as there and the conclusions of 194 on the actual data. The old marked weights have magnitude at most $U$ when present. In particular these tests cover the old graph and every comparison graph needed here. The second line of (PM1) follows from 194 because $k^{1/2-\chi/4}=o(A)$ by $T\ge t_* k^{-g}$ and (G2).

In the actual old graph the centered change $p_-\to q_Y$ on the selected path has magnitude at most $C A$ by the upper and lower tests and optimality. Thus the centered continuation from $q_Y$ to $Y$ differs from $\mathcal Z_Y-p_*$ by at most $C A$. This continuation and the input at $p_-$ are unchanged in the comparison arrays. The lower tests from $p_-$ to $p$ and from $p$ to $q_Y$ therefore give
$$
                            P^\star(p)\ge-C,\qquad R_Y^\star(p)\ge-C .
$$
Optimality gives $P^\star(p)+R_Y^\star(p)\le1$ by the terminal bound. This proves all of (PM1). The location and slab tests are also available on a smaller fixed window with constants chosen before $D$.

Outside the closed box both earlier and later candidate portions use the weights of the comparison array with its actual rule of transition. This gives the missing-box estimate and (PM2), including a lower-cut-only contact. A lateral contact away from the appropriate bottom or top is within $2/W$ of that face, allowing the step to $p_1$. The entering site lies in the range of (PM1). Endpoints of the middle portion lie in $|y|\le3M$ for large $k$ by (SB2), so 194 gives its assertion for optimizers. For a path between the bottom and top cuts the prefix and suffix can be optimized independently since the fresh arrivals are between those cuts. This proves the proposition. $\square$

In particular a new displaced option is needed only when the exterior has an ordinary witness. In the lower comparison starting with a displaced witness, all resampled terminal optimizations can use the ordinary graph.

## 2. A meeting event on the middle interval

Here use an ordinary product array on $I=[-h,h]$ with $h=T/8$. The event and its probability in this section need only (UM1). There exist constants
$$
  0<z_0<1/4,\quad 0<\sigma<z_0/8,\quad C_{\rm m}<\infty,\quad
                                 p_{\rm meet}>0
$$
and an event of probability at least $p_{\rm meet}$ on this array with the following property. Take an ambient array agreeing with it in $|X|\le D$, $D\ge C_{\rm m}$. Suppose two paths selected from common ordinary input heights on $I$ start within $\sigma$ of zero in $X$, end within $\sigma$ of $-z_0,z_0$ respectively, and stay in the agreement region. Their first backward meeting is in
$$
                    |s|<h/3,\qquad |X|<1/(8\cdot64).         \tag{PM3}
$$
Thus it is inside the cell, with room for rounding and the allowed shear error.

We verify the construction of (R5) of 109 with the product-array estimates of [161](../161-conditional-motion/proof.md), [171](../171-rewards/proof.md) and [172](../172-routes/proof.md). On any slab of duration $u\le T$, by (HR3) of 171 for an ordinary product slab, given any fixed error we have on all pieces
$$
         e\le C \rho_u^{1-2a_0}(1+|X_{\rm start}|)^{a_0}
                                    -c\rho_u^{-1}d_X ,
        \quad \rho_u=A_u/A,\qquad 1/3<a_0<1/2 .              \tag{PM4}
$$
This follows by (PP2) summed over starting bins as in 171. Here $a_0$ is unrelated to the cap in 197. In particular we may require
$$
                 e\le C+\gamma_0 |X_{\rm start}|-b_0 d_X     \tag{PM5}
$$
on any bounded number of such intervals with arbitrarily high probability, with $b_0>0$ fixed sufficiently small and $\gamma_0$ arbitrarily small fixed. We may decrease $b_0$ in (LT1) and take $\gamma_0<b_0/100$, $b_0\le1$ throughout.

Use $H=\lfloor T/L_2\rfloor$, $u=W_H$, $2H<h/4$ with $L_2$ sufficiently large. The interval arrangement in forward time is
* an initial connection from $-h$ and a single reward centered at zero ending at $-2H$,
* a rectangle $[-2H,-H]$, then a single reward centered at zero from $-H$,
* a connection from the end of this reward to $H$,
* two routes about $\pm z_0$ from $H$ through $h-s_f$, then a short final connection to $h$ at those centers.

All rewards in the first two items and the two routes will use the same duration $\tau'<H/10$. All time intervals use disjoint charged layers.

On the rectangle and the connection ending at $H$ require all geodesics between stations in $|X|\le u/W$ at their two extreme cuts to stay in $|X|\le C' u/W$, with absolute centered costs $\le C' A_H$. Take $C'$ independent of $L_2$ so the combined failure is below $1/20$. This follows from (CM6)–(CM7) and the third norm bound for (CM2) in 161 at comparable durations using (G2). Now take $L_2$ so large that $C'u/W<1/(16\cdot64)$, and fix $0<z_0<u/(4W)$ uniformly by (G2). Require on the rectangle that the full centered kernel on $|X|\le2\alpha$ at both cuts be additive, namely a sum of a function of the input and a function of the output. The failure probability is at most $C(1+\alpha W)/u$ by (CM4), below $1/40$ for small $\alpha$ and large $T$. On the initial connection require a confined lower bound in $|X|\le1$ at the two cuts by (CL8) of 146. On the initial connection and the other two links just specified take (PM5), with $C\ge2$ also covering the indicated absolute and lower costs in full units, at total additional failure at most $1/10$. These choices are uniform over $\tau'<H/10$.

Take $B_1\ge100(C+1)$ and a connection radius less than $\min(z_0/8,1/32)$. With $s_f=\lfloor T/N_f\rfloor<h/10$ apply 172 Lemma 1, the single interval version (CR3), with penalty for switching or a same-side excursion $200B_1$, input radii $2\alpha$, end radii $\sigma$, and zero targets with tolerance one in the short units. Use $N_f$ sufficiently large and then the radii sufficiently small. This gives (PM5) with constant one, the strict losses and same-side absolute scores at most one in full units on the windows. We take the full slab fresh.

For the two routes use 172 Theorem 2 with constant centers $\pm z_0$, reward penalty two and $B=B_1$. Take $N_1$ large for $(2N_1+1)N_1^{-3}< b_0/10$, then take $\alpha$ as the common reward radius sufficiently small for the route, the additivity test and final link, also $\alpha<z_0/16$ and $2\alpha<u/(4W)$. Use the same radius and penalty on the two single rewards of 171, with position coefficient $\gamma_0$. Take
$$
              F_0>1000(B_1+1)(N_1+1)(1+K_{N_1})
$$
where $K_{N_1}$ is in (CR1). The construction fixes this constant before $F_0$. Use a sufficiently large common subdivision parameter in 171 for $\tau'<H/10$, possible by (HR2). A full fresh array has no exterior error if the stipulated exterior error is below one. The resulting event has probability bounded below by a fixed positive constant by independence on the indicated intervals. No prescriptions on the final difference of the two routes are needed here.

Write $f_1,f_2$ for the two single free reward scores and $Q_0$ for the sum of the paired free scores on the left. A candidate between the endpoints of either path can follow the free maxima on the proper side, scoring at least
$$
                    f_1+f_2+Q_0-3C-20B_1-2 .
$$
Indeed the reward sites at the cuts lie within the specified connection windows, the paired mismatch sums to at most one, and the final cost is at most one. Such candidates are available inside a fixed window, by the confinement of the connections and tubes. Enlarge $C_{\rm m}$ accordingly.

For an upper bound on either selected path call a reward used if its core is visited and the path stays in the corresponding tube on the entire reward interval. Its contribution is at most its free maximum plus $2 b_0\alpha-b_0 d_X$. An unused reward contributes at most (PM5) with constant one and the corresponding small position coefficient by (HR1). On the $N_1$ connections use (CR1); on the three other ordinary links and the final link use (PM5). Every position is bounded in absolute value by one plus the sum of the piece diameters, and the sum of the position coefficients is below $b_0/2$. Hence the total is at most the sum of used free scores plus
$$
                         3C+4(N_1+4)+N_1 K_{N_1}+2 .
$$
Missing one reward loses at least $F_0$ up to the unit mismatch, which the lower bound forbids. With all rewards used, any switch or forbidden excursion in a route or on the final link loses more than $200B_1$, whereas the other such links cost at most $20B_1+1$ in the upper bound and the remaining ordinary links at most $3(C+1)$. Thus each path at $H$ is on its prescribed side, and the two stations there are distinct.

Both paths traverse the additive rectangle between stations in the indicated windows. All the reference optima there are attainable inside the agreement region. The selected segments there and on the link ending at $H$ are maximizing in the reference array, since the candidates attaining the reference values are available and the selected paths lie inside the agreement region. In particular these two links give the required confinement. For either output of the rectangle the maximizing inputs inside its window after including the actual input heights form the same set by additivity. These inputs are all true maximizing ancestors for that output since the selected ancestor is already in this window. The selected input is the smallest among them by the lower-index rule and exchange. Thus both use the same input at $-2H$. From that cut to $H$ both are in the spatial range in (PM3), using also the central reward there. Since they are distinct at $H$ and use consistent parents backwards, the first meeting satisfies (PM3). This proves the claimed event, allowing ties. $\square$
