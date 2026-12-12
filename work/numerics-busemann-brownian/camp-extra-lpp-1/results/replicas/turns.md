# Averaging the turns of a separating path

Take independent uniform vertex weights on $[0,1]$ for last passage on $\mathbb Z^2$, with the terminal weight omitted. Let $B$ be the point-to-point Busemann limit at $(t_*,1-t_*)$, where $t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ for the shape $g$. For integers $m,n\geq1$ put
$$
 a=-me_1,\quad b=0,\quad c=ne_1,\quad
 Y=B(a,b),\quad Z=B(c,b),\qquad C(m,n)=-\operatorname{Cov}(Y,Z)\,.
$$
Call a step from $x$ to $x+e_j$ admissible if $B(x,x+e_j)\leq1$. By recovery at least one of the two steps is admissible.

For an even integer $T\geq n$, construct a path $\Pi_0=0,\Pi_1,\dots,\Pi_T$ in pairs of steps. From $x=\Pi_{2i}$ take first the recovering step, the one giving $B(x,\Pi_{2i+1})=\omega_x$. For the next step prefer the common grandchild $x+e_1+e_2$. Go there if the step is admissible, and take the other step otherwise. Call a pair a turn if it ends at the common grandchild. The other pairs are straight. Ties in the first choice occur with probability zero.

Record the following sigma field $\mathcal K$.
- Record all weights at levels $x_1+x_2\geq T$.
- Record the vertices $\Pi_{2i}$ at even times and their heights $p_{2i}=B(\Pi_{2i},0)$.
- For each straight pair record also its intermediate vertex and its height relative to zero.

In particular the record specifies which pairs are turns. In each turn neither the first step nor its intermediate height is specified.

**Theorem 1.** Proved at author level. For every $m,n\geq1$ and every even $T\geq n$,
$$
 \operatorname{Cov}(Y,Z\mid\mathcal K)\leq0,\qquad
 C(m,n)\geq-\operatorname{Cov}(\mathbb E[Y\mid\mathcal K],\mathbb E[Z\mid\mathcal K])\,.
 \tag{RT1}
$$
More generally for every bounded nondecreasing Borel function $f$ and every such $h$,
$$
 \operatorname{Cov}(f(Y),h(Z)\mid\mathcal K)\leq0\,.
 \tag{RT2}
$$

The sign concerns the two original sums after one reverses the sign of $Z$. This is a different conditioning from fixing a top horizontal profile as in [08](../../main/results/08-sign/proof.md). We use additivity, recovery and moments from [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) with its differentiability input from JRS, version 1, and the finite upper-constraint comparison [Lemma 2 of the path note](path.md). The order by levels is the one used for the switched tails in [07, Step 1](../../main/results/07-variation/proof.md).

At a turn the two possible intermediate heights are bounded above separately. The only extra restriction coupling them is a lower bound on their maximum. The density resulting from all turns at once is log-supermodular when the order on one side is reversed. This permits the turn and the two heights in each such pair to be averaged together.

![A turn or a straight pair](turns.svg)

The two proposed intermediate vertices are shown on the left. On the right, a straight pair fixes both steps and imposes upper bounds on its unused successors.

## Proof

**Step 1. The conditional density, proved.** Use the finite triangle of vertices reachable from $a$ through level $T$, including all starts. Given the upper data, take the terminal reference $z=Te_1$. The height array $B(v,z)$ below level $T$ has density equal to the product of the indicators
$$
 0\leq B(v,z)-\max_{j=1,2}B(v+e_j,z)\leq1
 \quad\text{at nonterminal }v\,.
 \tag{RT3}
$$
Indeed the terminal differences are fixed by the point-to-point definition, and the recursion adds an independent uniform to the larger successor height at every lower vertex. The coordinate changes are translations at each level given higher levels. This also proves absence of ties at two vertices on the same level by applying it above each pair with a higher reference.

For a fixed proposed sequence of even vertices, use the coordinates $K_v=B(v,0)$ at all nonterminal vertices other than zero, and the coordinate $p_T=B(\Pi_T,0)$ instead of the height at zero. This has absolute Jacobian one, since $B(\Pi_T,z)$ is fixed and $B(0,z)=B(\Pi_T,z)-p_T$. The new terminal heights are $p_T+B(v,\Pi_T)$ and $K_0=0$. The conditions (RT3) hold in these coordinates with $K$ in place of $B(\cdot,z)$.

For a turn starting at $x=\Pi_{2i}$ write
$$
 p=p_{2i},\qquad q=p_{2i+2},\qquad
 u_i=K_{x+e_2},\qquad v_i=K_{x+e_1}\,.
$$
Let $\ell_i=x+2e_2$ and $r_i=x+2e_1$. Then (RT3) at the three vertices $x,x+e_2,x+e_1$ together with selection of a turn are exactly
$$
 \begin{gathered}
 u_i,v_i\in I_i=[q,\min(p,q+1)],\qquad
 \max(u_i,v_i)\geq d_i=p-1\,,\\
 K_{\ell_i}\leq u_i,\qquad K_{r_i}\leq v_i\,.
 \end{gathered}
 \tag{RT4}
$$
Indeed the first step chooses the higher intermediate value, whose gap to $q$ must be at most one. Both intermediate values dominate $q$, so both then lie in $[q,q+1]$. The two upper bounds on the exterior successors complete (RT3) at the intermediate vertices. The bounds on their maximum are (RT3) at $x$. Conversely these conditions give a turn regardless of which intermediate value is higher.

For a straight pair starting at $x$ let $s$ be the recorded intermediate height and $p,q$ the two recorded endpoint heights. Then $p-s,s-q$ lie in $[0,1]$. The unused successor of $x$ has height at most $s$ and the common grandchild has height strictly less than $s-1$, since the second step towards it is inadmissible. These are all further restrictions at the two recorded nonterminal vertices of that pair. Equality at the latter threshold has zero probability by the independent continuous weight at the intermediate vertex conditional on higher levels. Use a weak upper bound for it in the density.

**Step 2. Separating the two sides, proved.** Delete the recorded vertices and both intermediate vertices of every turn from the triangle. On each level with one deletion classify the remaining vertices by whether their first coordinate is smaller or larger than the deleted coordinate. At the intermediate level of a turn use the two adjacent deleted coordinates, with the smaller assigned as a terminal for the left side and the larger as a terminal for the right side. All negative levels belong to the left side. Each edge between remaining vertices stays on one side, since first coordinates can change only by zero or one. A remaining left vertex cannot step to the right intermediate vertex of a turn. In fact its first coordinate at the initial level of that pair is strictly less than the first coordinate of $x$. Likewise a remaining right vertex cannot step to the left intermediate vertex.

In each region use the remaining vertices at level $T$ and all accessible deleted vertices as terminals. The constraints outside these regions have been listed in Step 1. Each exterior upper bound there belongs to its own side. For a straight pair the unused successor and common grandchild are on the same side, determined by the direction of the pair. In particular the common grandchild is at the terminal level of that pair, with first coordinate different from the recorded endpoint.

Take $u=(u_i)$ and $v=(v_i)$ over the set of turns. Write $R_L(u)$ for the probability of all left upper bounds in the remaining left recursion with its own independent uniforms, and $R_R(v)$ for the corresponding right probability. The remaining inequalities (RT3) integrate to these probabilities by the generation in reverse level order. Thus, given $\mathcal K$, the joint density in $u,v$ is proportional to
$$
 R_L(u)R_R(v)
 \prod_{i\ \mathrm{a\ turn}}
 \mathbf1_{\{u_i,v_i\in I_i\}}
 \mathbf1_{\{\max(u_i,v_i)\geq d_i\}}\,.
 \tag{RT5}
$$
This follows by ordinary integration of (RT3) with the conditions of Step 1 for each fixed sequence of even vertices. In particular no multiplicity for the two possible turns is inserted, since the higher value determines the first step. The normalizer is positive for almost every record. If there are no turns then the two remaining regions are already conditionally independent.

**Step 3. Order of the conditional means, proved.** Each of $R_L(u),R_R(v)$ is log-supermodular by [the path note, (RG3)](path.md). Indeed every appearance of a variable in these probabilities is as a single terminal value or upper bound. The same holds jointly with an extra upper threshold on $Y$ for the left side or $Z$ for the right side. The start $a$ belongs to the left side. The start $c$ is on the right side, at a recorded vertex, or at the right intermediate vertex of a turn. In the last two cases its upper threshold is a test on a terminal value.

Given the record and $u,v$ the remaining regions are independent under their constraints. The conditional mean of $f(Y)$ is a function $F(u)$ nondecreasing in $u$ where $R_L>0$. This follows by the upper-threshold ratio argument in [the path note, Theorem 1, Step 3](path.md). Explicitly, if $u\leq u'$ then for each real $s$, writing $R_L(u,s)$ for the same probability with $Y\leq s$,
$$
 R_L(u,s)R_L(u')\geq R_L(u)R_L(u',s)\,.
$$
The conditional distribution at $u'$ is therefore stochastically larger. The same comparison gives the conditional mean $H(v)$ of $h(Z)$ nondecreasing in $v$.

**Step 4. The sign after averaging all turns, proved.** Replace the variable $v$ by $w=-v$. The density (RT5) in $(u,w)$ is log-supermodular. The factor $R_R(-w)$ has this property because reversal in all its coordinates interchanges meets and joins. The interval indicators have the property as well. For the last indicator the condition becomes $u_i\geq d_i$ or $w_i\leq-d_i$. The satisfying set is closed under meets and joins. For a meet with $u_i<d_i$, one of the two arguments has that inequality and hence $w_i\leq-d_i$, so the meet does too. For a join with $u_i<d_i$, both arguments have this inequality and both satisfy $w_i\leq-d_i$.

For clarity, the association used here follows by iterating Step 1 of [Lemma 2 in the path note](path.md). If a density $D$ on a bounded box is bounded and log-supermodular and $F_1,F_2$ are bounded nonnegative functions nondecreasing on its positive set, then
$$
 (F_1D)(x)(F_2D)(y)\leq D(x\wedge y)(F_1F_2D)(x\vee y)\,.
$$
Use zero for products outside the positive set. Integrating out the last coordinate by that one-dimensional inequality leaves the same four-function inequality for the four marginals. Continue through every coordinate. With $D$ normalized this gives nonnegative covariance. Adding constants permits arbitrary bounded signs. All boxes in (RT5) are bounded for fixed recorded data.

Apply the comparison to $F(u)$ and $-H(-w)$, both nondecreasing. Conditional independence from Step 3 now gives (RT2). Taking clipped linear functions and using the second moments from 01 gives the conditional sign in (RT1) by conditional dominated convergence. The last inequality is total covariance.

## What remains

Open. The following bound on the two predictions would suffice for [05, (B4)](../../main/results/05-slab/proof.md). For each pair $m,n$ one may choose an even $T\geq n$ and use its record above. One needs
$$
 \operatorname{Cov}(\mathbb E[Y\mid\mathcal K],\mathbb E[Z\mid\mathcal K])
 \leq A(m+n)^\gamma
$$
with one $A<\infty$ and $0\leq\gamma<1/4$ independent of the lengths. The remaining covariance still includes the even-time heights. The proof of (RT1) averages only the turns and the regions on the two sides. No sign on the covariance after fixing an arbitrary upper row in [08](../../main/results/08-sign/proof.md) is inferred. At its specified horizontal slab height [05, (B3)](../../main/results/05-slab/proof.md) compares the full covariance to the covariance of the two horizontal predictions with a bounded multiple of the slab height.
