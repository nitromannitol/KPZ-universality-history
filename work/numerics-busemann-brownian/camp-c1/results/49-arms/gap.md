# The allowable difference at two outgoing arms

Use the ordinary stationary sweep of [35](../35-order/ancestors.md), the [extended kernel](../43-kernel/extended.md) for the subsequent word, and sites in physical downstream order. Fix terminal departures $F<G$. Write
$$
 A(x)=C(x,F),\qquad B(x)=C(x,G),\qquad
 \Delta(x)=A(x)-B(x)
$$
for input sites where both costs are finite. Here $C$ is the uncharged cost of the word from the indicated cut to the terminal time. Then $\Delta$ is nondecreasing by the Monge inequality.

**Lemma 2.** The sweep ancestor of a terminal is the last site, in the input sweep order, among all the minimizers of the extended costs plus the ordinary input heights. In particular, if $x<y$ are the two distinct selected sites for $F,G$ and the cross costs are finite, then
$$
 \Delta(y)-\Delta(x)\ge1.
 \tag{AR5}
$$
In comparing only these two sites, for $d=H_x-H_y$, $l=B(y)-B(x)$ and $u=A(y)-A(x)$ the required integer ranges for selecting $x$ at $F$ and $y$ at $G$ are
$$
 \begin{cases}
 l\le d<u,&x\prec y,\\
 l<d\le u,&y\prec x .
 \end{cases}
 \tag{AR6}
$$

**Proof.** The raw ancestral path attains the ordinary terminal height and is allowed in the extended kernel. Up through the activation of this ancestor the partial sweep remains feasible. The output has risen by one just after this step. Any later site in the order would still have its original height. If it were also an extended minimizer, its unchanged height plus its path cost would bound the new output by the old value, a contradiction. On the line this uses feasibility of $H^{[x]}$ and $H^{[x]}+e_x$ and the activation identity of [35, §2](../35-order/ancestors.md), or the finite dependence of the output raising step. Thus the last-site assertion applies without requiring the whole infinite order to have a last element. Comparing the two heights plus offsets with ties given to the later site gives (AR6). Each range has $u-l=\Delta(y)-\Delta(x)$ integers when $u\ge l$. This proves (AR5). $\square$

## 1. Two separated tubes

Use two disjoint tubes as in [Theorem 1](tube.md), in the same duration $T$ with $n=W(T)$. Write $L,R$ for the tubes in physical order. Use a common radius $Dn$ and margin $\eta n$, or apply Theorem 1 with the two different choices. At the two entrances prescribe nonempty lists $L_0,R_0$ of sites with arbitrary integer input costs $a_i$ common for testing both final terminals. At the two exits take nonempty lists $I<J$ with finite integer suffix costs $A(x),B(x)$ for both terminals, with nondecreasing difference $\Delta$ in physical order. All these data and the order of priority of the two tubes are fixed independently of the opportunities in them.

Use restricted minima in each tube, writing
$$
 \begin{split}
 U_L&=\min_{i\in L_0,\ x\in I}\{a_i+C^{[D]}_L(i,x)+A(x)\},\\
 V_R&=\min_{j\in R_0,\ y\in J}\{a_j+C^{[D]}_R(j,y)+B(y)\}.
 \end{split}
$$
Here $i,j$ in the minima run over the respective **entrance** lists. Define $V_L,U_R$ by using $B,A$ respectively on those same lists of each tube. Require all four values to be finite when comparing them. Select the tube of smaller $U$ at $F$ and of smaller $V$ at $G$, resolving any ties in favor of the same specified tube. Let $\mathcal S$ denote the event of selecting $L$ for $F$ and $R$ for $G$, with an interior minimum at the stated margin for $U_L$ and for $V_R$. Define
$$
 g_+=\max_J\Delta-\min_I\Delta,\qquad
 g_-=\min_J\Delta-\max_I\Delta.
$$

**Theorem 3.** For fixed $D,\eta$ as in Theorem 1, uniformly for large $T$,
$$
 P(\mathcal S)\le C_{D,\eta}\min(1,g_+/\sqrt n).
 \tag{AR7}
$$
For the lower bound let $u_*,v_*$ be the deterministic central levels of $U_L,V_R$ respectively as defined in Theorem 1, and put $d_*=u_*-v_*$. Suppose all entrance and exit windows are within $B_0n$ of the centers of their respective tubes, and for some $R_1\ge1$,
$$
 |\max_I\Delta-d_*|+|\min_J\Delta-d_*|
                  \le R_1\sqrt n.
 \tag{AR8}
$$
Then for $D$ sufficiently large in terms of $B_0,R_1$, $0<\eta\le D/2$ and all sufficiently large $T$,
$$
 P(\mathcal S)\ge c_{B_0,R_1}\min(1,g_-/\sqrt n).
 \tag{AR9}
$$

**Proof.** For finite values,
$$
 \min_I\Delta\le U_L-V_L\le \max_I\Delta,\qquad
 \min_J\Delta\le U_R-V_R\le \max_J\Delta.
$$
Set $d=U_L-V_R$. If $R$ has priority in a tie then $\mathcal S$ requires
$$
 U_L-V_L\le d<U_R-V_R .
$$
For $L$ priority replace the left inequality by strict and the right one by weak. Thus $\mathcal S$ requires $d$ to be in an interval of exactly $g_+$ integers with the indicated endpoint inclusion. Conditional on the right tube, each such integer requires a fixed integer value for $U_L$, with the interior attainment. Use (AR1) for the independent left tube and sum, giving (AR7).

For sufficiency take the inner interval with endpoints $\max_I\Delta,\min_J\Delta$, with the same endpoint convention. It has $g_-$ integers. If $d$ is in it and the two interior attainments hold, the selections are as required. Finiteness of the two costs being evaluated implies that of the other two because the exit lists and available paths in each tube coincide for the two evaluations. For each integer $d$ in this interval take the integer choices $b$ with $|b-v_*|\le\sqrt n$. The values $V_R=b$, $U_L=b+d$ are both in their central ranges of radius $(R_1+2)\sqrt n$ by (AR8). Use (AR2) and independence of the tubes. The probability of both equalities with interior attainments is at least $c/n$. These tests are disjoint as $b,d$ vary. There are at least $\sqrt n$ choices for $b$ at large $n$. This proves (AR9). $\square$

## 2. Relation to an unrestricted observation

The lower bound (AR9) is for the two specified channels. To infer the same selections in a larger computation requires exclusion of all other competitive paths and consistency of the priorities used for the two channels. If the actual input groups are totally ordered against one another in the sweep, the priority among them is determined by this group order via Lemma 2, provided a minimizing path from each relevant winning site is allowed by the channel computation.

There is an unconditional **upper** application. Fix two times $0,T$ preceding the terminal time, a pair of disjoint tubes between them, and lists of allowed entrance and exit sites as above. Take ordinary heights at the entrances, and actual extended suffix costs at the exits. These data can be conditioned on as they use independent intervals from the two tubes. Suppose the actual selected raw sweep paths to $F,G$ on $[0,T]$ use the designated lists in the two tubes in that order and stay in their respective smaller tubes. Then the two unrestricted terminal heights equal $U_L,V_R$ since these paths attain the heights and any concatenation of extended pieces bounds the heights from above. Consequently $d=U_L-V_R$ lies in the **closed** interval from $\min_I\Delta$ to $\max_J\Delta$, by comparison with either alternative. By (AR5) this event is impossible for $g_+=0$. Otherwise the closed interval contains at most $2g_+$ integers, so (AR1) proves the bound in (AR7) with an extra factor of two. This application needs neither fixed group priority nor exclusion of other possible routes, and it assumes the stated finiteness of the suffix costs. In all applications the choice of tube windows and data must preserve the indicated independence or be handled by simultaneous bounds.

