# Prices supplied by a witnessing completion

Use [Theorem 1](uniform.md) with the normalized cost and position coordinates there. For each recorded cell of scale $T$ use the box $|u-u_c|\le2T$, $|x|\le D$, where $D$ is a sufficiently large fixed constant. Take $F=D_0,G=D_k$ at time zero as in [50](../50-conditional/adjust.md). We write $z$ for the recorded integer $Z^\#$.

**Proposition 2.** For any prescribed small fraction $\delta>0$ there is a fixed $L_0'$ such that one can take any sufficiently large $D$ after $L_0'$, then a finite $B_0$ with the following property. Except with probability $O(n^{-1})$, at all but at most $\delta K$ levels there is an $\mathcal H_i$-measurable good-history condition holding which implies the assertions below. They hold for almost every such history.

There is an original completion with its recorded merger and adjusted integer, here called the witness. The time box lies strictly before the terminals. At its top time the two actual ancestors $x_F,x_G$ (sites) are distinct, in increasing physical order and with moving locations of absolute value at most $L_0'$. There is a real pin $h$ such that with $H$ the old heights and $t$ any site-time $t=(u,l)$ of the box enlarged by two stations in space,
$$
 \begin{split}
 P(t)&=\big[H_l(u)+\lambda j(l)-ru-h\big]/\sqrt w,\\
 R_Y(t)&=\big[C(t,Y)-\lambda j(l)+ru+h-H_Y(0)\big]/\sqrt w,
                                     \quad Y=F,G,\\
 |P(t)|+|R_F(t)|+|R_G(t)|&\le B_0 .
 \end{split} \tag{CX6}
$$
Here $C(t,Y)$ is the uncharged extended cost from $t$ to $Y$. Values are permitted on either side of a clock, with compatible cuts. At the top time set $\Delta(l)=C(t,F)-C(t,G)$. It is nondecreasing on the box there, and
$$
 \Delta(l)\le z\quad(l\le x_F),\qquad
 \Delta(l)>z\quad(l\ge x_G)
 \tag{CX7}
$$
within this range.

**Proof.** First choose the path bounds of [52, Theorem 2](../52-annuli/regular.md) with a sufficiently small exceptional fraction. At the indices satisfying (AN8), on the global good event, the argument of (AN7) bounds the three arms in units $w_i$ even to distance $5T$ in time from the merger. Indeed take the finitely many additional indices up to $r_i+3$ in (AN7), which are available away from the excluded ends. Their widths have bounded ratios by (SG1). The centering errors are bounded in these units, and the age bound of 52 holds. Take $L_0'$ large enough to contain these locations relative to the cell center. This fixes $L_0'$ before $D$. As in 53 enlarging the latter may increase $l$ for the observable estimate in 52 but does not change the needed path bound. The top time is later than the merger and strictly before zero, so the two sites are distinct and ordered.

Choose $D>L_0'+2$, increasing it if needed for 53, and use Theorem 1 on the old word with $B>D+2$, $\rho<1$. Let $p_-$ be the common path position at $u_c-4T$, and $p_Y$ the path positions at $u_c+4T$. Choose $h$ to give $P(p_-)=0$. Here we use site-time arguments for $P$. Every portion of the old path is calibrated even for the extended kernel. Hence $P(p_Y)$ is the normalized charged cost from $p_-$ to $p_Y$, bounded above and below by constants by the word controls. For $t$ as in (CX6) write $e(p,q)$ for the normalized extended charge between the indicated site-times. Then
$$
 P(p_Y)-e(t,p_Y)\le P(t)\le e(p_-,t),
 \qquad -P(t)\le R_Y(t)\le e(t,p_Y)-P(p_Y).
$$
The first two inequalities are the ordinary height comparison by available paths. The last lower bound is the same comparison through the terminal, since $P(t)+R_Y(t)=(H_l(u)+C(t,Y)-H_Y(0))/\sqrt w$. For the last upper bound continue at $p_Y$ on the selected path. The time gaps to the bounding points exceed $T$, with all endpoints in the tested windows. These inequalities give the required uniform finite bounds. The compact range includes both sites in (CX7), so their cross costs are finite. Use (CT2) and Monge monotonicity in [49](../49-arms/gap.md) for (CX7).

This proof gives witnesses on the original realizations at the asserted fraction of levels, by subdividing the allowed losses between the path and word statements. To obtain a measurable condition take the event that the conditional probability given $\mathcal H_i$ of the qualifying original configuration is positive. Indeed the original event is contained in this event up to a null set, and the histories have the conditional law in (CT6). There are only finitely many levels at each $n$. This proves the proposition. $\square$

## Comparison with a new completion

Take one witness, with one consistent normalization of the heights from before the box. In the new completion outside clocks are unchanged. For a path evaluated with the ordinary starting heights to either terminal $Y$, subtract $H_Y(0)$ of the **witness** and divide by $\sqrt w$. A path avoiding the box has value at least zero on this scale. This follows because it is also feasible for the witness. On any path meeting the box, let $t_1,t_2$ be its first and last contacts. The normalized value is bounded below by
$$
 P(t_1)+e(\pi|_{[t_1,t_2]})+R_Y(t_2).
 \tag{CX8}
$$
In fact the prefix and suffix are unchanged as extended paths, so the displayed lower bound follows by the two separate comparisons. If the initial or final edge of contact uses a changed opportunity, cut just before or just after that edge, respectively. A neighboring position is then within the spatial enlargement of (CX6). At a moving lateral boundary take the limiting cut. A nearest-neighbor walk can be cut along its steps. The moving box has finitely many possible boundary changes on this interval. With the limiting-site convention these choices preserve the bounds. A path entering or leaving laterally has the corresponding cut within two stations of that face.

For a path to an intermediate site-time $t_0$ in the box use its charged height $(H^{\rm new}(t_0)+\lambda j(t_0)-ru(t_0)-h)/\sqrt w$ when it is selected. Its lower comparison is $P(t_1)+e(\pi|_{[t_1,t_0]})$. Conversely a candidate from any site at the bottom time to one at the top with full prefix and suffix has normalized value **equal** to the analogous sum in (CX8) using those cuts, since heights at the bottom and extended costs above the top are unchanged. For a candidate to $t_0$ from the bottom use the same equality without the suffix. These statements use the exact terminal normalization in (CX6), so the witness difference $H_F(0)-H_G(0)\in\{z,z+1\}$ can later be used without a centering approximation.

