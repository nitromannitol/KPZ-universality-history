# A terminal difference that accounts for ties

Use the [stationary sweep](../35-order/ancestors.md) in downstream indexing. Take $F=D_0,G=D_k$, $k\ge1$, at time zero. We write $H_F,H_G$ for their terminal heights. Set
$$
 \chi=\mathbf1_{\{G\prec F\}},\qquad Z^\#=H_F-H_G-\chi.
 \tag{CT1}
$$
Thus $E\chi=q(k)$ by translation of (OR4). Below, the value $Z^\#$ is revealed and the separate ordinary difference is not revealed.

**Lemma 1.** Suppose at a time cut the selected sites for $F,G$ are $x<y$ in physical order. With finite costs to both terminals and $\Delta$ of [49, Lemma 2](../49-arms/gap.md),
$$
 \Delta(x)\le Z^\#<\Delta(y).
 \tag{CT2}
$$
More generally, consider two groups $L,R$ in physical order whose comparisons in the sweep are all the same between groups, and suppose the two terminal evaluations using only these groups have the form
$$
 H_F=\min(U+a_L,V+a_R),\qquad
 H_G=\min(U+b_L,V+b_R)
 \tag{CT3}
$$
with integer values. Assume the costs on the left in each minimum use the left group and those on the right the right group. Resolve ties in favor of the group later in the sweep. Write $\chi_0=1$ when the right group precedes the left, and zero otherwise. Suppose the order of the selected outputs is inherited when they come from different groups. For a prescribed integer $z$ the following are equivalent.

* $F$ selects $L$, $G$ selects $R$, and $Z^\#=z$.
* We have
$$
 a_L-b_L\le z<a_R-b_R,\qquad
 U-V-\chi_0=z-a_L+b_R .
 \tag{CT4}
$$
On these events $\chi=\chi_0$.

**Proof.** For $\chi_0=0$ the selections require $b_R-b_L\le U-V<a_R-a_L$. For $\chi_0=1$ they require $b_R-b_L<U-V\le a_R-a_L$. On integers subtracting $\chi_0$ gives the same half-open interval in both cases. With the selections, the adjusted terminal difference is $U-V-\chi_0+a_L-b_R$. This proves both implications. Taking just the two actual input sites as candidates in (AR6) gives (CT2), since the order at the two outputs is inherited from their distinct ancestors. $\square$

## How exact separation suffices

At a cut where a word rectangle $I\times J$ is nonexceptional in the sense of [39, §2](../39-words/rank.md), its finite vector costs have the form $u_i+w_j$ on the rectangle after empty rows and columns are deleted, by (WO3). If a group of winning paths is restricted to this rectangle, minimizing with prescribed initial vector costs $h_i$ and arbitrary terminal costs $c_j$ after the rectangle gives
$$
 \min_i(h_i+u_i)+\min_j(w_j+c_j).
$$
Prefix, word and suffix use compatible time coordinates as in (TR8). Thus for each group the first term does not depend on the final terminal, and the second term does not depend on the initial data. The common minimizing origins within the two groups give their comparisons from the input order when they are distinct. This is one way in which the hypotheses of (CT3) arise, with the ordinary heights obtained from the integer components. To use the formula for the entire optimization one must ensure that all other paths cannot improve the values or change their winners by a tie. A general exterior need not have this property.

Equation (CT4) allows a different shift $a_L-b_R$ in each of two experiments while remembering the same integer $U-V-\chi_0$ for their inner comparison. A lower bound on the size of the interval in (CT4) beyond the presence of the required integer is unnecessary for this algebra. In particular there is no approximation of two neighboring lattice masses by one another.
