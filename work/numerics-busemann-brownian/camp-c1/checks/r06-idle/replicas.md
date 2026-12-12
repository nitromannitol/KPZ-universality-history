# Two height fields with a common pin

Use the uniform model and $B$ of [01, Corollary 2](../../results/01-moments/proof.md). Fix positive $m,n$ and set $a=(-m,0)$, $o=(0,0)$, $b=(n,0)$. Let $B^1,B^2$ be independent copies of $B$. Write
$$
 d_x=B^1(x,o)-B^2(x,o),\qquad
 C(m,n)=\operatorname{Cov}(B(a,o),B(o,b))=-\tfrac12\mathbb E[d_a d_b],.
$$
Here the superscripts label independent environments, not slopes. This note gives a finite-volume and limit version of the [pinned-height calculation](../../log.md) at 21:48, 21:49 and 23:41 UTC on 11 December. All statements have author status.

For a terminal $v\ge b$ with both coordinates large, use the finite rectangle $\mathcal D=\{x:a\le x\le v\}$. Each vertex except $v$ has one or two successors $x+e_i$ in $\mathcal D$, called children. In the two independent environments define
$$
 h_x^j=L^j(x,v)-L^j(o,v),\qquad j=1,2.
$$
At each site let $h_x^-\le h_x^+$ be its two heights sorted, $g_x=h_x^+-h_x^-$ their gap, and $s_x\in\{-1,1\}$ the sign with $h_x^1-h_x^2=s_xg_x$. Supply an independent fair sign at $o$ where the heights agree. Except at $o$ the heights are distinct almost surely.

**Proposition 12.** Proved at author level. In this finite model, given all unordered pairs of heights, there is a random graph of constraints of the following three forms,
$$
 s_z=s_c\quad(c\text{ a child of }z),\qquad
 s_c=-s_e\quad(c,e\text{ the two children of }z),\qquad
 s_c=s_e\quad(c,e\text{ the two children of }z).
 \tag{IRP1}
$$
In fact the last form is optional and can be represented by two parent-child equalities. The graph is planar, and the pin $o$ has no incident constraints. The distribution of the graph is specified below. For fixed graph, the signs have the uniform distribution satisfying all constraints. Thus the signs of distinct connected components are independent after fixing a relative sign at each vertex of a component. For vertices $x,y$ denote by $K_v(x,y)$ the product of edge signs on a connecting path, with equality assigned $+1$ and opposition $-1$. Put $K_v(x,y)=0$ if the two are disconnected. The product is path-independent almost surely.

There exists a joint law of the stationary gaps $|d_x|$ for $x\ge a$ and variables $K(x,y)\in\{-1,0,1\}$, obtained as a subsequential limit, such that
$$
 C(m,n)=-\tfrac12\mathbb E[|d_a|\,|d_b|\,K(a,b)]\,.
 \tag{IRP2}
$$
The limiting signed equivalence relation may include connections through arbitrarily distant sites. This assertion makes no assumption that all connections in the limit have finite witnesses in a limiting graph.

## Proof

**Step 1. The pinned density, proved.** For one replica first take heights $H_x=L(x,v)$ with $H_v=0$. Given the future, $H_x$ is a translate of the weight at $x$ by the larger child height. The map from the $|\mathcal D|-1$ weights away from $v$ to the corresponding heights has Jacobian one by triangularity, or by sequential translation in decreasing level order. The resulting density is the product of the indicators
$$
 \max_{c\text{ child of }z} H_c\leq H_z\leq 1+\max_{c\text{ child of }z} H_c
 \qquad(z\ne v).
 \tag{IRP3}
$$
Now subtract $H_o$ from all heights. This replaces the free coordinate $H_o$ by $h_v=-H_o$ and translates the remaining free coordinates by $-H_o$, with absolute Jacobian one. The inequalities are invariant under this translation. The pinned density, relative to Lebesgue measure on all heights except $h_o=0$, is therefore the product of (IRP3) for the $h$ variables. No density factor or integration over a constant at the terminal remains. This also proves absolute continuity of every one-site marginal except at $o$.

For two independent replicas take the product. At a site other than $o$, sorting the two heights and retaining their labeling sign has unit Jacobian on each of the two order domains. Conditional on the unordered heights, every feasible sign configuration has the same weight. The pin sign is free.

**Step 2. Local constraints, proved.** At a parent write $z_-\le z_+$ for its heights, and $c_-\le c_+$ for those of a child $c$. Set $t_-=z_--1$, $t_+=z_+-1$. Work on the full-measure event that the given unordered heights have at least one feasible assignment. Therefore every $c_-\le z_-$ and $c_+\le z_+$. The upper bounds on child heights impose exactly the equalities $s_z=s_c$ for all $c$ with $c_+>z_-$. Call this set of children $H$.

If every $c_-<t_-$, both replicas require at least one high child. Feasibility requires two children $c,e$, both high values at least $t_-$, with $s_c=-s_e$. The high parent needs the sign of one of the high values at least $t_+$. There is at least one such child, and if there is only one, force equality between its sign and $s_z$. These conditions together with the equalities for $H$ are necessary and sufficient.

Otherwise the low parent is automatically covered. If some $c_-\geq t_+$, the high parent is also automatically covered, leaving just the equalities for $H$. If there is no such low value, the high parent must equal the sign of a child in $E=\{c:c_+\geq t_+\}$. This set is nonempty by feasibility. A singleton $E$ forces that positive equality. If $E$ has size two and $H$ is nonempty, the equality to at least one child is already forced. The only case left has two children $c,e$, $E$ of size two and $H$ empty. It contributes the indicator
$$
 \begin{aligned}
 \psi(s_z,s_c,s_e)&=\mathbf1_{\{s_z=s_c\ \mathrm{or}\ s_z=s_e\}}\\
 &=\tfrac12\big(\mathbf1_{\{s_z=s_c\}}+\mathbf1_{\{s_z=s_e\}}\big)
                \big(1+\mathbf1_{\{s_c=-s_e\}}\big)\,.
 \end{aligned}
 \tag{IRP4}
$$
The factorization follows by checking separately equal and opposite child signs. When $z=o$ the thresholds agree and $H$ is empty, so its sign is not used. When a child is $o$ the two child values are equal, and its sign also never enters a constraint. Thus the pin is isolated.

**Step 3. The graph law, proved.** Keep every forced signed edge. At each occurrence of (IRP4) expand the product as four terms of coefficient $1/2$. Each term chooses one of the two positive parent-child edges and either includes or omits the negative child-child edge. Count graphs with their choices if a representation is repeated. All these edges lie in the triangular lattice obtained by adding the same diagonal to each square. For the fixed unordered heights, let $l$ be the number of occurrences of (IRP4). A graph without an inconsistent cycle has weight $2^{-l}2^{k}$ with $k$ the number of its components including isolated vertices. Give weight zero to any graph with a cycle having an odd number of negative edges. Normalize by the finite positive sum of these weights. Indeed the signs within a connected component are fixed relative to one vertex by the edge constraints, consistently exactly in the absence of such a cycle, so there are precisely $2^k$ assignments in a consistent graph. Sampling those assignments uniformly and then forgetting the graph recovers the conditional sign law from Step 1 by the expansion. In particular $K_v(x,y)$ is well defined in every sampled graph and is the conditional expectation of $s_xs_y$ given unordered pairs and graph.

**Step 4. The limit, proved.** Take deterministic terminals tending to infinity in the direction $t_*$ of 01. All heights on every fixed finite set converge almost surely in the original pair of weight fields by the point-to-point limit, so the gaps converge in law to the stationary gaps. Extend the finite arrays to the quadrant at $a$ with zero gaps at missing sites and zero off-diagonal connections to missing sites. The joint laws of gaps and all $K_v(x,y)$ have a weakly convergent subsequence on the countable product of the nonnegative real line and the finite three-point spaces. Indeed each gap coordinate has a tight sequence of laws and one may choose compact intervals with a summable sequence of excluded masses of arbitrarily small total. The signed connectivity identities for any finite list of sites are closed conditions and pass to the limit. In particular $|K(x,y)|=1$ defines an equivalence relation and $K(x,y)K(y,z)=K(x,z)$ on connected triples.

For $R>0$ use the odd bounded continuous function $b_R(d)=\max(-R,\min(R,d))$. Step 3 gives
$$
 \mathbb E[b_R(h_a^1-h_a^2)b_R(h_b^1-h_b^2)]
 =\mathbb E[(g_a\wedge R)(g_b\wedge R)K_v(a,b)]\,.
$$
Take the subsequential limit on the right and bounded convergence on the left. Finally let $R$ tend to infinity. Both stationary differences have finite second moment by [01, (M1)](../../results/01-moments/proof.md). Dominated convergence and the covariance identity at the beginning prove (IRP2). This argument avoids a uniform moment assumption on finite-volume point-to-point differences.

## What remains

The desired lower bound [06, (I3)](../../results/06-idle/proof.md) is equivalent to an upper bound of order $(m+n)^\gamma$ for the weighted signed correlation in (IRP2), with $0\leq\gamma<1/4$. The graph expansion has nonnegative weights. Its path signs can be negative when a path uses an odd number of negative sibling constraints, so the positivity of the graph weights alone does not settle that estimate.
