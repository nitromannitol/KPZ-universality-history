# A comparison that leaves the inner weights arbitrary

Work with the two experiments and the nested cells of [71](../71-history/setup.md). For a cell put $T=T_i,W=W_i,A=A_i,h=T/8$, write $s,X$ for local time and transverse position in (H3), and use the score $e$ divided by $A$ of [71, Proposition 1](../71-history/regularity.md). We take the box $\mathcal B_c$ of radius $D=D_i$ and the two smaller regions of [(H24)](../71-history/upper.md), with $I=[-h,h]$. The time and space of the smaller *cell* $c$ lie well inside $H^-$. Only for this proof, allow all changes of weights in $H^-$ with values in $[0,1]$. An option $\star$ is either ordinary passage or the altered transition at a specified source vertex in $c$ as in [71](../71-history/setup.md). This step changes the possible predecessors at all child stations to the left of and including the specified one. Use it on the whole line for that option. Only weights in the sampled region are drawn. A portion not using that step has the ordinary transition rule.

We want to compare the paths in two boxes when the same weights are used in their common region after translation, with different exteriors. The same argument works in one box. In the two-box case use same-level principal cells, so times and stations and the descendant cells align by (H2)–(H3). All statements below use the same alteration option at translated sites. We write $\operatorname{diam}$ for the range in $X$.

## 1. The tests outside the hidden region

Fix $\rho_0<1/256$ and $0<\gamma\le b_0/100$ as in Section 1 of [the upper probability argument](../71-history/upper.md). On $I$ require that for each of the two exteriors there exists a completion inside $H^-$ satisfying the following ordinary weight tests, which already include *all* single alteration options.

* Use the tests $\mathcal K(C_0)$ of that section on the two lines shifted by $\pm R_0$, window three, and also on the lines shifted by $\pm 2R_0$ at that same window. Choose $C_0$ before $R_0$ and take $R_0>10+4(2C_0+4)/b_0$.
* Use $\mathcal K(C_1)$ on the original line with window $R_0+3$.

These requirements concern the weights outside $H^-$ only. For example one can require positive conditional probability of both sets of tests over a common interior. The connectors in Section 1 of that argument from $|X|\le2$ at $-h$ to any entry of $H^+$ and from any exit to $|X|\le2$ at $h$ have score at least $-C_1-C_0$, simultaneously in the sense of existence for every option. They avoid $H^-$ and stay in the common region for sufficiently large $D$.

**Lemma 1.** For all sufficiently large $D$ depending on these constants, every choice of common actual weights inside $H^-$ and each option $\star$ has the following properties.

1. Every maximizing path in $I$ between any two sites in $|X|\le R_0+1$ at an ordered pair of times, whenever attainable, stays inside $|X|\le D$. An arbitrary path with these endpoint restrictions can be kept there with no decrease of score.
2. There is a finite nonnegative number $\beta^\star$, the same between the two boxes, so that for any pair in $|X|\le2$ at $-h,h$ there is a connection in the common region with
$$
 e\ge\beta^\star-2(C_1+C_0).
 \tag{O1}
$$
For any path in $I$ whose endpoints are outside $H^+$ one has, with their respective positions $X_0,X_1$,
$$
 e\le\beta^\star+C_2-b_0|X_1-X_0|+\gamma |X_0|
 \tag{O2}
$$
for a fixed $C_2$. Neither the upper bound on the diameter of the inner excursion nor the size of $\beta^\star$ will be needed. In particular the scalar can depend on the option and on the hidden draw.

### Proof

In a qualifying completion take two paths on $I$ with endpoints nearest each of the lines at $X=\pm2R_0$, using (H12) on the corresponding translated line for the chosen option. Their scores are at least $-C_0$. From (H11) in the translated units, each path has diameter at most $(2C_0+2)/b_0$. Thus each stays strictly between distances $3R_0/2$ and $5R_0/2$ from zero on its own side, outside $H^-$. By using (H11) on the two complementary pieces, every portion of each has score at least $-C_3$ for a fixed $C_3$. They remain available in the actual filling and in the common region for sufficiently large $D$. These two paths need not be maximizing there.

Consider a portion of a path between the stated endpoints that leaves $|X|\le D$ on one side. It must meet the bounding path on that side before and after leaving. In ordinary steps order can change only through a common vertex. At the altered step, a possible crossing of edges without a common endpoint can occur only at the two adjacent children sharing both parents, since everywhere else consecutive predecessor sets are ordered with at most a common endpoint. These two children are within $|X|<1$ and cannot be at the position of a contact or crossing with either bounding path. Take the part between meetings which stays on the outward side of the bounding path and reaches outside $|X|\le D$. For example take the last meeting before the excursion site and the first afterwards. This part avoids $H^-$ and uses the same weights in the qualifying completion of the given exterior. By (H11) there it has
$$
 e\le C_1+\gamma\,3R_0-b_0(D-3R_0)<-C_3
$$
for sufficiently large $D$. Replacing by the bounding path strictly improves it. Repeating removes all such visits since the bounding segments remain inside. This proves the first assertion without assuming global order of nonmaximizing paths at the modified transition.

Take $\beta^\star$ to be the maximum of the normalized scores of paths in the common region from an entry of $H^+$ to an exit of $H^+$, in forward order and with the prescribed option where traversed. Include a path of length zero at a lateral point, which qualifies as both entry and exit under the allowances in 71. All choices are finite in number. Thus $\beta^\star$ is finite, common and at least zero. Attach the two outside connectors to a maximizing choice. This gives (O1). Concatenation respects the option even when a connector meets the transition at its endpoint, by the counting convention for layers.

If a path in the second assertion misses $H^+$, (H11) gives (O2). Otherwise take its segment from the first to the last vertex in $H^+$. Its endpoints qualify as an entry and exit since it began and ended outside. By the first assertion this segment has score at most $\beta^\star$, whether or not it left the common region. The two complementary pieces avoid $H^-$ and hence have (H11). Their diameters sum to at least $|X_1-X_0|-2(R_0+1)$ and the last piece starts in $|X|\le R_0+1$. Thus (O2) holds with $C_2=2C_1+(2b_0+\gamma)(R_0+1)+1$. This proves the lemma.

## 2. Consequence for paths across the middle

Use any later event which is verified by the stated outside tests and a full ordinary-array test on $I$ using an auxiliary exterior. For a lower probability one may use the *actual* hidden fill in this latter test. In particular impose [70, Proposition 4](../70-routing/meeting.md) on a product array sharing all the weights on $|X|\le D$ in $I$, including the trial fill of $H^-$, and taking its remaining weights independently. Take $D\ge C_*$ from that proposition. If each actual exterior admits all the regularity tests of Section 1 with fresh probability at least $1-\delta$ on $I$, the intersection with this auxiliary event has probability at least $p_*-2\delta$ by the union bound, even with one common fresh draw. By Lemma 1, whenever the actual selected ordinary paths have the initial and final positions stipulated in Proposition 4, they are confined as required there, so their meeting lies in (P13). That region lies strictly in $c$, by (H2), since the time half-width is $h/2$ and the spatial half-width in the $X$ coordinate is at least $\epsilon_x/4$ up to $o(1)$ rounding. This is a lower probability argument only. Lemma 1 itself applies to subsequent arbitrary common fillings.

