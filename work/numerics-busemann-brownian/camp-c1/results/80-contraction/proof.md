# A lower bound across the diagonal

Let the independent weights be uniform on $[0,1]$. Use the stationary field and layer coordinates of [78, Sections 5 and 6](../78-uniform/uniform.pdf). For a horizontal mean $a>1/2$ write $b=q(a)$ for the vertical mean, $d=a-b$ and
$$
 H_j(t)=B((-j,j-t),0),\qquad
 H_j(t)=W_j(t)+\max(H_{j-1}(t-1),H_j(t-1)).
$$
At time zero let $V(k)$ be the variance of $H_k(0)-H_0(0)$ for $k\geq0$. Write $w_m,A_m$ for the width and cost scales of [78, Section 3](../78-uniform/tex/slabs.tex) at the same label. Use $L(k)=\log(2+k)$.

**Theorem 1. Proved at author level.** On every compact interval $I\subset(1/2,\infty)$ of horizontal means, some $c(I),C(I)>0$ give
$$
 \begin{split}
 V(k)-V(k-1)&\geq c(I)L(k)^{-8}\qquad(k\geq1),\\
 c(I)L(m)^{-4}\sqrt{w_m}&\leq A_m\leq C(I)\sqrt{w_m}\qquad(m\geq1).
 \end{split}\tag{LC1}
$$

The upper bound is [78, Proposition on the upper scale bound](../78-uniform/tex/match.tex). The formula for the first difference and a bound on its remote initial term are from [63](../63-shift/proof.md), [64](../64-lift/proof.md) and [78, Section 6](../78-uniform/tex/shift.tex). The lower bound here includes $d=0$. At fixed nonzero $d$ the stronger first bound $d^2$ follows from [63, (S4)](../63-shift/proof.md).

For a translation with positive lift, [64, Section 1](../64-lift/proof.md) compares a path moving two heights together with a path moving the left one first. We keep the area between the two paths. It charges two specified winning ancestors, with a possible increase of their individual weights beyond one. Lowering the other heights on the left preserves the winners and leaves just two constraints to repair. Contracting heights toward a profile that assigns weight $1/2$ to every site repairs them. We confine this change to a finite neighborhood at a bounded cost in the density.

## 1. The area of the lifted translation

Fix the two outputs at $0,k$ with $k\geq1$. Use ages $s\geq0$ and sites $x\in\mathbb Z$. Write $h=H(-s-1)$ and $A_j'=\max(h_{j-1},h_j)$. In the **displaced layer** at time $-s$ use the parents with maximum $A_{j+1}'$ at $j\leq x$ and $A_j'$ at $j>x$. Thus the two marked sites $x,x+1$ both have incoming maximum $A_{x+1}'$. All other times use the ordinary recursion. Write $E_{sx}$ for the event that the maximizing paths to the two outputs use the marked sites respectively, and $u,v$ for the two marked weights. Put
$$
 K(u,v)=\min(u,v)-uv,\qquad
 D_{sx}=\mathbb E[K(u,v)\mathbf1_{E_{sx}}],\qquad
 D=\sum_{s\geq0}\sum_x D_{sx}.
$$
Here the weights all have the ordinary law. The expectation for the initial profile uses only its differences. A pin can be chosen independently of all subsequent layers. By [78, Section 6, (6.3)](../78-uniform/tex/shift.tex),
$$
 \Delta V(k):=V(k)-V(k-1)=d^2+2D .
 \tag{LC2}
$$

Take $0<B\leq1/8$. For $0\leq\alpha,\beta\leq B$, let $P_{sx}(\alpha,\beta)$ be the probability of $E_{sx}$ with the sole change of replacing the marked weights $u,v$ by $u+\alpha,v+\beta$. In particular the event is evaluated in the displaced graph. The following inequality holds uniformly over $a\in I$ for $T\geq8k$ sufficiently large, and the constants $C,\eta>0$ are independent of $B$. It reads
$$
 \frac{(d+B)^2-\Delta V(k)}2
 \leq C kT^{-\eta}
    +\frac{B^2}2\sum_{0\leq s<T}\sum_x
                       \sup_{0\leq\beta\leq\alpha\leq B}P_{sx}(\alpha,\beta).
 \tag{LC3}
$$
For each $s$ one may restrict to $x\in[-s,0]$ by the cone of the left output.

To prove (LC3), use $M^B_{k,s}$ from [64, (L3)–(L5)](../64-lift/proof.md), for the form $(Q_0-Q_k+dk)\,dQ_k$ at the outputs. At age zero the integral is the left side of (LC3) and at age $T$ its absolute value is at most $C kT^{-\eta}$. At a layer change of input coordinate $x$, put $p=h_x$ and $q=h_{x+1}$. Before adding the two weights the affected output coordinates in that layer follow
$$
  \big(\max(p+B,z),\max(z,q)\big),\qquad z\ \text{from }p\text{ to }q+B.
$$
If $q\leq p$, then the first coordinate is constant. If $q>p$, then the movement is increasing, and moving the first coordinate completely before the second adds the positively oriented area
$$
 X=q+\alpha,\qquad Y=q+\beta,\qquad
 \max(0,p+B-q)<\alpha<B,\quad 0<\beta<\alpha.
 \tag{LC4}
$$
Indeed the second coordinate increases from $q$ to $q+B$ and the original curve at height $Y>q$ has first coordinate $\max(p+B,Y)$. The first-then-second path is at $q+B$ there.

The added integral over this area has density equal to the indicator of the two marked winners. This follows by the chain rule for the exterior derivative $dQ_0\wedge dQ_k$ and ordering of the winning ancestors, integrating on affine pieces as in [64, Section 1](../64-lift/proof.md). At every such point the earlier coordinates $j<x$ have heights $A'_{j+1}+B+W_j(-s)$ and those at $j>x+1$ have heights $A'_j+W_j(-s)$. The two marks have heights $q+\alpha+u$ and $q+\beta+v$ with $q=A'_{x+1}$. Dropping $B$ from every earlier coordinate preserves both winners, since all paths using a marked site have unchanged scores and all other scores only decrease. Dropping the restriction on $p,q$ and integrating over the full triangle costs at most the corresponding term of the sum in (LC3).

After the first-then-second replacement the remaining difference in the order $M^B_{k,s}-M^B_{k,s+1}$ is the negative of the measure with kernel $K$ and the lift on the left, by the repeated endpoint calculation of [64, proof of (L4)](../64-lift/proof.md). Thus this difference is at most the added integral, with exactly the sign in (LC3). Sum over $s$.

## 2. A local change of heights

We prove that there are numerical $C,c,b_0>0$ such that for each integer $R\geq2$, with
$$
 \theta=b_0 R^{-4},\qquad B=\theta/8,
$$
one has
$$
 P_{sx}(\alpha,\beta)\leq C B^{-2} D_{sx}+C e^{-c R}
        \qquad(0\leq\alpha,\beta\leq B).
 \tag{LC5}
$$
The constants do not depend on the elapsed time, the sites or the distribution of the old initial profile.

**A finite array.** Take all layers from time $t_-=-s-2R-4$ through zero. Condition on the stationary profile at $t_-$ modulo constants, and fix its pin. Use the displaced parent rule at time $-s$ and the ordinary rule elsewhere. Both outputs and all vertices within $R+2$ steps of the marks in the graph below can be included together with their ancestors through $t_-$ in one finite array. For example take all vertices in each layer with index of absolute value at most $M-t$ for $M>|x|+k+4R+10$ at time $t$. Every vertex has both its parents in the preceding layer. Let $y_z$ be the height at a vertex $z$. The map from all the independent weights after $t_-$ to all these heights, with fixed boosts $\alpha,\beta$ at the two marks, is piecewise affine, invertible and preserves Lebesgue measure. This follows in time order by subtracting the parent maximum and the boost. The conditional law thus has density one on the region where the ordinary weight differences lie in $[0,1]$, with the two marked intervals shifted by their boosts.

Use an undirected edge from every child to each of its two parents, and an undirected horizontal edge between those parents, ignoring repetitions. The degree is bounded by a numerical constant. To each child-parent edge assign
$$
 r_e(y)=\operatorname{dist}(y_{\rm child}-y_{\rm parent},\{0,1\}).
$$
To each horizontal edge assign the absolute difference of its two heights. Fix a small numerical $\tau>0$. Write $\lambda_e$ for zero when $r_e\leq\tau$, one when $r_e\geq2\tau$, and the linear interpolation in between.

**Long paths.** Call the configuration bad if from either mark there is a simple path of $R$ edges with all $r_e<2\tau$. Its probability is at most $Ce^{-cR}$. Indeed for a fixed path order all its vertices by increasing time and within each time by increasing index. Charge each edge to its later endpoint. At least $R/2$ distinct vertices receive charges, since the path is simple. Choose one edge at each such vertex by a deterministic rule. All these vertices are after $t_-$. Reveal the independent weights in the indicated layer and index order over the entire array. At each charged vertex its new height is a uniform on a unit interval conditional on the previous information. The other endpoint of the chosen edge is already fixed. The test for this edge has conditional probability at most $8\tau$, including at a mark. Thus a fixed path costs at most $(8\tau)^{R/2}$. The number of paths is bounded by twice a numerical constant to the power $R$. Choose $\tau<1/16$ small enough.

**The contraction.** For every vertex $z$ let $\chi_z$ be one minus the minimum of 1 and the smallest sum of $\lambda_e$ along paths of at most $R$ edges from the two marks to $z$. Use the value one for the minimum if there is no such path. The marks have $\chi=1$. Off the bad event, if $\chi_z>0$, then some simple minimizing path has fewer than $R$ edges. Consequently adjacent vertices with $r_e\leq\tau$ have equal $\chi$, by extending from either vertex with positive value along that edge. The same assertion holds when both values vanish.

Let $z_0=(x,-s)$, the first mark. At time $t$ use the reference height
$$
 l_t=y_{z_0}+(t+s)/2 .
$$
Off the bad event, whenever $\chi_z>0$ we have $|l_t-y_z|<4R$. In fact the difference of the two marked heights is at most $1+B$ and each edge of a minimizing path changes height by at most $1+2\tau$. For all real height arrays with the given initial values define
$$
 y_z'=y_z+\theta\chi_z[\,l_t-y_z\,]_{-4R}^{4R},
 \tag{LC6}
$$
where the brackets truncate to the displayed interval. Initial values are unchanged. On good configurations this is the contraction toward $l_t$ at every site with $\chi_z>0$.

![A lifted area and a graph around the two marked sites](contraction.svg)

The left panel shows the area contributed when $p+B\leq q$. In the right panel the marked children share both parents and $r_e\leq\tau$ forces equal cutoff values at the endpoints of the highlighted edges on a good configuration.

We check the weight constraints and the winning paths on good configurations. Every horizontal comparison is preserved. If its absolute difference is at most $\tau$, then it is multiplied by $1-\theta\chi$ with the common cutoff, since the reference heights are equal. Otherwise both heights change by at most $4R\theta$ each, and we take $8R\theta<\tau/2$. Hence all maximizing parent choices, including their ties, are unchanged.

At a chosen child-parent edge the difference $w$ is the original weight including a possible boost. If $r_e\leq\tau$, then the new difference equals
$$
 w'=(1-\theta\chi)w+\theta\chi/2 .
$$
This keeps all ordinary weights in $[0,1]$. At a mark $\chi=1$ and $0\leq w\leq1+B$, hence $w'\in[B,1-B]$. If $r_e>\tau$, then $w\in[\tau,1-\tau]$ even at the two marks, since $B<\tau$. Thus $w'$ is in $[\tau/2,1-\tau/2]\subset[B,1-B]$. The whole changed configuration has admissible unboosted weights. The event $E_{sx}$ is preserved by the parent choices.

**Volume estimate.** On the full height space with the initial values fixed, the vector of changes in (LC6) has Lipschitz constant at most $C_\tau\theta R^2$ in supremum norm. Each edge length has constant at most $2/\tau$, each cutoff at most $2R/\tau$, and the truncated factor has constant at most two and absolute bound $4R$. Take $b_0$ so small that the change has constant less than $1/2$ for every $R\geq2$, in addition to the earlier restrictions. The transformation is injective. At most $C R^2$ output entries can change, since each graph step changes the time and index by at most one. Wherever the derivative exists, the absolute Jacobian is at least
$$
 (1-C_\tau\theta R^2)^{C R^2}\geq c_0>0.
$$
Indeed order the affected coordinates first, and use the bound on the row sums of absolute values for the derivative of the change restricted to these coordinates. All its eigenvalues have modulus at most $C_\tau\theta R^2$. Change of variables applies on the interiors of the finitely many affine cutoff and truncation pieces, on which the transformation is smooth. Their boundaries are null after discarding redundant subdivisions.

In the image of the good part of $E_{sx}$ both marked weights are in $[B,1-B]$. The kernel is the smaller weight times one minus the larger, hence at least $B^2$. Comparing the two volume integrals gives the first term in (LC5), and the bad probability gives the second. Integration in the initial profile proves (LC5).

## 3. Summation

For $d<0$ interchange the two axes first. This replaces $d$ by $-d$ and preserves $V(k)$ by translation. The horizontal means needed in both orientations lie in a common compact interval. Thus take $d\geq0$. Choose $T=\lceil T_0(2+k)^P\rceil$ with $P>\max(1,3/\eta)$ and $T_0$ large enough for (LC3). Let $R=\lceil C_0 L(k)\rceil$, taking $C_0$ large compared with $P$ and the constants of (LC5). By (LC2), (LC3) and (LC5),
$$
 \frac{B^2-\Delta V(k)}2
 \leq C kT^{-\eta}+C D+C B^2 T^2 e^{-cR}
 \leq B^2/4+C\Delta V(k)
$$
for all sufficiently large $k$. This proves the first lower bound at these lengths. For the finitely many remaining lengths the constants can also be chosen uniformly. First take $T$ arbitrarily large with $k$ bounded and then $R=\lceil C'\log T\rceil$ with $C'$ sufficiently large. Both errors are again at most $B^2/4$ in total for one fixed pair of such choices.

Finally, $V(k)\leq C\Lambda_a(k)^2$ by the argument for [63, (S6)](../63-shift/proof.md). More explicitly, insert the point $(k+\lfloor \rho k\rfloor,k)$ between $(0,k)$ and $(k,0)$, where $\rho$ is a contact ratio. The second norms of the centered legs are bounded by $C\Lambda_a(k)$ and $C A_k$ by [20, (PF2)](../20-profile/proof.md) and [20, (PF16)](../20-profile/exits.md), respectively. By (PF4), $w_k\leq C k$ and (PF2), $A_k\leq C\Lambda_a(k)$. These bounds hold also at $d=0$. Put $k=w_m$ and apply (PF4) again. Summing the first bound of (LC1) through $k$ and using $w_m\leq C m$ gives the second lower bound. $\square$
