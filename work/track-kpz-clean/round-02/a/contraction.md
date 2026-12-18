# A local alternative before the report estimates

Use the displaced update, kernel and event of [§4.2](../../../../../KPZ-universality/lpp/sections/sec04.tex#L175-L223) under [Condition B](../../../../../KPZ-universality/lpp/sections/sec01.tex#L13-L20). Let $D_{sx}$ be one summand of $q_k$. For an integer $R\geq1$ let $B=bR^{-3}$.

**Lemma, proved.** There are constants $b,c,C>0$ and $R_0$ depending only on the law such that for all integers $R\geq R_0$, all $k\geq1$, $s\geq0$ and $-s\leq x\leq0$,
$$
 \int_{[0,B]^2}P_{sx}(\alpha,\beta)\,d\alpha\,d\beta
 \leq C D_{sx}+CB^2 e^{-cR}\,.
 \tag{EC1}
$$

The density comparison uses the height coordinates of [§5.1](../../../../../KPZ-universality/lpp/sections/sec05.tex#L31-L59). A threshold determines a set on which we apply one affine map. Averaging over thresholds recovers the set from the image.

**Densities, proved.** Pin the layer $-s-2R-5$ and use all sites in a radius $R+3$ about the marks in the graph below through layer zero, the two terminals, and all their predecessors back to this layer. Conditional on the pinned input, change each fresh weight to the resulting height $y_z$ by successive translations. Write $w_z$ for $y_z$ minus the larger parent height. Ordinary sites have factors $f(w_z)$, with $f=F(\log F)'_+$ on $(0,1)$. At the marks the integrated left side of (EC1) has factor $g_B(u)g_B(v)$ in the two increments, where $g_B(w):=F(w)-F(w-B)$, using the constant extensions. The right side has factor $K_F(u,v)$. In each integral impose the same parent choices leading to success.

Let $a:=F^{-1}(e^{-R})\leq1/4$. For $w\in[a,1)$ and $0\leq r<1$, log-concavity gives
$$
 F((1-r)w+ra)\geq e^{-rR} F(w)\,.
$$
The same bound holds with $f$ by monotonicity of $(\log F)'_+$. On $[\tau,1-\tau]$ with $0<\tau<1/8$ fixed, $\log f$ has finite variation. Choose a set $E$ of at most $C_\tau R$ points including both endpoints such that on every component of the complement in this interval the variation is at most $1/R$. Take the generalized inverse points at multiples of $1/R$ of cumulative variation.

**Choice of the set, proved.** Use the bounded degree graph joining children to their possible parents, pairs of parents to each other, and the two marks to one another. Set $h:=c_0/R$ and take a threshold $t\in[h,2h]$. Retain the edge joining the marks and each edge from a mark to its winning parent. Retain a horizontal comparison edge if the absolute height gap is at most $\tau+t$. At an ordinary site retain just the edge to its winning parent if $w_z$ lies outside $[\tau,1-\tau]$ or within $t$ of $E$. Let $S_t$ be the component of the marks.

```text
             x          x+1
  -s         M==========M
                \\   //
  -s-1       o----P
```

**Figure 1.** Both marks $M$ retain their edge to the larger parent $P$. The horizontal edge from the other parent is retained for a gap at most $\tau+t$.

With mass loss at most $CB^2e^{-cR}$ under the integrated law before testing success we may suppose $|S_{2h}|\leq R$ and all ordinary increments in the radius $R+2$ exceed $a$. For the second assertion use $F(a)=e^{-R}$ and $O(R^2)$ sites. For the first, a larger component contains a retained tree of $R$ edges rooted at a mark. There are at most $\Delta^{2R}$ choices by depth first traversal, with $\Delta$ the degree bound. Orient edges towards the later endpoint in layer and station order. At least $R/\Delta-2$ distinct ordinary sites receive an edge. Fix one required incoming edge at each. Conditional on earlier weights its retention requires a fresh weight in a set of length at most $C(\tau+h+|E|h)$. Indeed the horizontal comparison is a translated interval and the other restriction is on the increment itself. These sites are above the pinned layer. Take $\tau$ small and then $c_0$ small so that Hölder's inequality bounds each probability by $(2\Delta)^{-4\Delta}$. Successive conditioning for each fixed $\alpha,\beta$, summation over trees and integration give the claim.

**Affine change, proved.** Set $r:=8bR^{-3}$ with $b$ sufficiently small. Write $z_0$ for the first mark and $t_z$ for the layer of $z$. On $S_t$ only, put
$$
 y'_z=(1-r)y_z+r[y_{z_0}+a(t_z+s)]\,.
$$
Every retained edge has gap at most two, using $0<w_z<1+B$ on the marks with their common parents. Thus $|y'_z-y_z|\leq 3rR$. In particular every horizontal comparison is preserved, by contraction on internal edges and separation by at least $\tau$ at the boundary.

For fixed old data discard thresholds within $7rR$ of any critical threshold of an edge incident to $S_{2h}$. There are at most $\Delta R$ such edges. For a horizontal comparison the threshold is its absolute gap minus $\tau$. For an ordinary winning edge the threshold is $\operatorname{dist}(w_z,E\cup(\mathbb R\setminus[\tau,1-\tau]))$. Both functions are one-Lipschitz in the relevant difference. All other retention decisions are fixed once the parents are known. The discarded length is at most $14\Delta rR^2\leq h/2$ by the choice of $b$. At each remaining threshold every retention decision incident to $S_t$ is unchanged, since differences change by at most $6rR$. Thus the same rule recovers $S_t$ from the image. For fixed $t$ the map is injective on these data. On each of the finitely many possible sets it is affine with determinant $(1-r)^{|S_t|-1}\geq1/2$ for large $R$.

**Comparison, proved.** An internal winning edge gives $w'=(1-r)w+ra$. Ordinary factors then cost at most $rR$ in negative log ratio each. On a crossing winning edge the old increment lies inside $[\tau,1-\tau]$ at distance greater than $h$ from $E$. Its change is less than $h$, costing at most $1/R$. At most $\Delta R$ factors are affected, so the total ratio is bounded below.

Both marks have internal winning edges. Each transformed increment belongs to $(0,1)$. For $w\leq1/2$ one has $1-F(w')\geq1-F(1/2)$, while for $w>1/2$ one has $w'\leq w-B$. Also $F(w')\geq cF(w)$ by the contraction estimate for $a\leq w<1$, by monotonicity below $a$, and by $w'\geq1/2$ above one. Consequently $F(w')$ and $1-F(w')$ both dominate $c g_B(w)$. Apply these two bounds at the smaller and larger marks to compare $K_F$ with the integrated density. For each threshold, change variables on each set using disjointness of the images. Averaging over thresholds costs at most two. Restoring the excluded mass gives (EC1).

**Consequence, conditional on (4.7) and (4.9).** Reflect for negative slopes. Put $T=\lceil(2+k)^P\rceil$ with $P>\max(2,3/\gamma_4)$ for the exponent $\gamma_4$ in (4.9), and $R=\lceil C_1\log T\rceil$ with $c C_1>4$. Summation of (EC1) in (4.9) gives
$$
 |d|B+B^2/2\leq (1+C)q_k+C kT^{-\gamma_4}+CB^2 T^2e^{-cR}\,.
$$
The errors are $o(B^2)$ uniformly on compact slopes. Hence for all sufficiently large $k$ one has $q_k\geq c'(|d|\log^{-3}(2+k)+\log^{-6}(2+k))$. For bounded $k$ increase $T$ to one sufficiently large fixed value. This argument is independent of [the report proof](proposal.md).
