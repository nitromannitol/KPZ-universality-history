# Pinned differences of two uniform passage fields

Let $L(x,z)$ be last passage on $\mathbb Z^2$ with independent $[0,1]$ uniform vertex weights and terminal weight omitted. Set $f(t)=g(t,1-t)$ for the shape $g$, and take the smallest maximizer $t_*$ of $f(t)+(t-1/2)^2$ on $[0,1]$. Write $B(x,y)$ for the point-to-point Busemann limit in direction $(t_*,1-t_*)$. Let $m,n$ be positive integers and put $a=-me_1$, $b=0$, $c=ne_1$. We study
$$
 C(m,n)=\operatorname{Cov}(B(a,b),B(b,c))\,.
$$
For a target $z\geq c$ with $z_2\geq1$, let $D=[a,z]\cap\mathbb Z^2$ be the coordinate rectangle. Take two independent copies of the heights $H_x=L(x,z)-L(b,z)$ for $x\in D$. Denote their maximum and minimum at $x$ by $h_x,l_x$, and let $r_x=h_x-l_x$. In particular $r_b=0$.

**Proposition 1.** Proved at author level. Given the two copies, one can draw a random signed graph on $D$ using the local rules below. Its only edges are positive lattice edges and negative edges joining the two successors of a vertex. The vertex $b$ is isolated. Almost surely the product of signs along a path depends only on its endpoints. Define $P_{ac}$ as this product if $a$ and $c$ are connected and as zero otherwise. For all bounded measurable functions $F=F(h,l)$ of the two envelopes,
$$
 \mathbb E\big[F\,(H_a-H'_a)(H_c-H'_c)\big]
 =\mathbb E\big[F r_a r_c P_{ac}\big]\,.
 \tag{RP1}
$$
Here $H'$ denotes the second copy. For every deterministic target sequence $z_j$ tending to infinity in the specified direction,
$$
 -2 C(m,n)
 =\lim_{M\to\infty}\lim_{j\to\infty}
 \mathbb E\big[(r_a\wedge M)(r_c\wedge M)P_{ac}\big]\,.
 \tag{RP2}
$$
The inner limit uses the graph in the rectangle ending at $z_j$. The order of limits is part of the claim.

The finite formula uses the joint density of two independent uniform passage fields and elementary sign identities. For the limit we use [01, Corollary 2](../../main/results/01-moments/proof.md) at precisely its recorded scope, including the differentiability input from JRS, version 1. No assertion about convergence of the second moments of the point-to-point approximants is needed.

## Proof and construction

**Step 1. Conditional law of the labels, proved.** At each $x\neq z$, let $N(x)$ consist of its immediate up-right successors lying in $D$. The height vector of one copy, with $H_b=0$, has density one on the region
$$
 0\leq H_x-\max_{y\in N(x)} H_y\leq 1\qquad(x\neq z)
 \tag{RP3}
$$
in the remaining coordinates, and zero elsewhere. Indeed before anchoring, the variables $L(x,z)$ for $x\neq z$ are obtained from the independent weights by successive translations in decreasing order of the level $x_1+x_2$. These preserve Lebesgue measure by Fubini. Anchoring subtracts $L(b,z)$ from every coordinate, replacing $L(b,z)$ by the coordinate $H_z=-L(b,z)$, and again preserves Lebesgue measure. The constraints do not change under translation. In particular $r_x>0$ almost surely for $x\neq b$.

For each $x\neq b$ let $s_x$ be $+1$ if $H_x=h_x$ and $-1$ otherwise. Include an auxiliary independent fair sign $s_b$ for convenience. Given the two envelopes, the conditional weight of a labeling is proportional to the product of the indicators that (RP3) holds for both copies, one such indicator per vertex other than $z$. This follows by sorting each pair of heights, which on each region of fixed labels is a coordinate permutation.

**Step 2. Local decomposition, proved.** Write $[ij]_+$ for the indicator that $s_i=s_j$ and $[ij]_-$ for its complement. For a vertex $x$ with two successors, name them $y,w$ so $h_y\geq h_w$ with ties broken by a fixed ordering. Let
$$
 p=h_y,\qquad q=\max(l_y,l_w),\qquad q'=\max(l_y,h_w)\,.
$$
Thus $q\leq q'\leq p$. The copy taking the high value at $y$ has successor maximum $p$. The other has maximum $Q=q$ if $s_y=s_w$ and $Q=q'$ otherwise. This remains valid when one of these values is tied between copies.

Write $h=h_x,l=l_x$. One always needs $p\leq h\leq p+1$. If $s_x=s_y$, the other condition is $Q\leq l\leq Q+1$. If $s_x\neq s_y$, one needs $l\geq p$ and $h\leq Q+1$, which also implies $Q\leq l\leq Q+1$. For each sign of $s_ys_w$, record the number $d$ of allowed choices of $s_x$ given the two successor labels. When there is only one choice, it is $s_x=s_y$. Let $d_+,d_-$ be those numbers for equal and opposite successor labels respectively. If $l<p$, both numbers are at most one. If $l\geq p$, the number of choices is nondecreasing in $Q$, so $d_+\leq d_-$. On feasible data at least one number is positive. The only possibilities and their indicators are

| $(d_+,d_-)$ | Indicator written as a positive combination of products |
|---|---|
| $(1,0)$ | $[xy]_+[xw]_+$ |
| $(0,1)$ | $[xy]_+[yw]_-$ |
| $(1,1)$ | $[xy]_+$ |
| $(0,2)$ | $[yw]_-$ |
| $(2,2)$ | $1$ |
| $(1,2)$ | $([xy]_+ +[xw]_+ + [yw]_-)/2$ |

The last expression vanishes if $s_y=s_w\neq s_x$. In each of the other three cases exactly two summands are one. The other rows follow from the allowed choices directly. With just one successor $y$, the local factor is either $1$ or $[xy]_+$ on feasible data. Indeed assigning the larger successor value to the larger parent is always feasible if the reverse assignment is feasible.

![The three terms in the last row](star.svg)

The three terms in the last row have one edge each. A solid edge forces equal labels and a dashed edge forces opposite labels.

No factor uses $s_b$. To check the table explicitly, when $x=b$ the numbers are zero or two, so only the free factor or $[yw]_-$ occurs. When $y=b$, we have $p=q=q'$ and only the free factor occurs. When $w=b$, we have $q=q'$ and the possibilities are $1$ and $[xy]_+$. The single-successor rule is free if either height pair is tied.

**Step 3. Flipping a component, proved.** At each vertex independently conditional on the paired heights select one term of the displayed decomposition, with probability proportional to its coefficient times its indicator. A product is a single term. Include in the graph each edge in that term with the indicated sign. For the factor $1$ include no edge. All included edges agree with the labels, so a path has sign equal to the product of the two labels at its ends. The graph is planar because the negative edges use the same diagonal orientation in every square.

Given the envelopes and all selected terms, the labels are uniform among the assignments that agree with the graph. Indeed multiplying their density in Step 1 by the conditional probabilities of the choices cancels the local denominators, leaving the same product of coefficients on every compatible assignment. Each component can be flipped independently, and all compatible assignments are obtained this way. Consequently the conditional mean of $s_as_c$ is $P_{ac}$. This proves (RP1).

**Step 4. Limit, proved.** Take $F=(1\wedge M/r_a)(1\wedge M/r_c)$, defining a factor to be one at a zero denominator. The expression on the left of (RP1) is the expected product of the two height differences clipped to $[-M,M]$. For fixed $M$ it converges by bounded convergence and the point-to-point limit. Letting $M$ tend to infinity is justified for the limiting fields by Cauchy–Schwarz and square integrability. Independence of the two copies gives $2\operatorname{Cov}(B(a,b),B(c,b))=-2C(m,n)$ as the resulting expectation, which proves (RP2).

## Exact remaining estimate

Open. Writing $P_{ac}=\mathbf1_{\{a\leftrightarrow c\text{ with even negative count}\}}-\mathbf1_{\{a\leftrightarrow c\text{ with odd negative count}\}}$, one needs the right side of (RP2) bounded above by $2A(m+n)^\gamma$ for one $A<\infty$, $0\leq\gamma<1/4$, and all positive $m,n$. If the absolute connection probability is used instead, the cancellation between these events is lost. The pin is a single isolated vertex, and planarity by itself permits a path around the pin. The formula gives no bound for the signed difference so far.

For the conditional means $C_T$ in [05, (B3)](../../main/results/05-slab/proof.md), the left side of (RP2) becomes $-2C_T(m,n)+2[k_T(0)-k_T(m)-k_T(n)+k_T(m+n)]$. The absolute value of the added term is at most $4k_T(0)\leq CT$ by [05, (B1)](../../main/results/05-slab/proof.md). At $T=1$ the alternative expression for the added term is $\sum_{r=0}^{n-1}(b_r-b_{m+r})-2\mathbb E R_D(m,n)$ by [08, (S1) and its averaged form](../../main/results/08-sign/proof.md). This latter use is after averaging over upper profiles. The comparison [07, (O7)](../../main/results/07-variation/proof.md) requires a common slab. It does not apply to the two independent copies used in (RP1).
