# A density bound when some maximizing paths are fixed

Keep the selected uniform model of [the entropy calculation](entropy.md). All claims here are conditional author claims, using the first absolute moment hypothesis (WC1) at this one mean, [20](../../results/20-profile/proof.md), [21, (WC2)–(WC3)](../../results/21-counts/growth.md), and the earlier results used there. In particular $A_l\asymp w_l^\alpha$ and for $l\ge h\ge1$,
$$
 c(l/h)^\eta\le w_l/w_h\le C l/h.
 \tag{D45.1}
$$
We use a slab of $l$ rows with paths counted up to, but excluding, their first sites in the next row. Write the centered score as the sum of the weights minus the displacement dotted with $(a,\mathfrak b(a))$, using $a=\mu_1$ and $\mathfrak b(a)=\mu_2$.

## Lemma 45. Conditional density of a maximum

Fix $R,F\ge1$. Consider a nonempty finite collection of paths traversing a slab of $l$ rows to the first entrance at height $l$. Assume all paths stay in a given strip $|x-x_0-\rho r|\le R w_l$ for height $r$ relative to the bottom of the slab. Give each path a deterministic additive offset bounded above by $F A_l$. Let $Z$ be the maximum of centered scores plus these offsets. On the coordinates used by the paths and any additional finite set of independent uniform coordinates, condition the product law to lie in any convex coordinatewise decreasing set $K$ of positive volume in the cube. For some $C<\infty$ and $p<\infty$ independent of the choices, if $l\ge C(1+F)^p$ the density of $Z$ on $[-F A_l,\infty)$ is bounded above by
$$
 C(1+R)(1+F)^p/A_l .
 \tag{D45.2}
$$
There is no dependence on the volume of $K$ in this bound.

**Step 1. A simultaneous negative event in the strip.** For $u\ge1$ take $q=\lceil C_0(1+u)^{1/(1-\alpha)}\rceil$. Require $l\ge C_1 q$ for $C_1$ sufficiently large. Partition the $l$ rows into $q$ successive slabs of heights $h$ equal to either $\lfloor l/q\rfloor$ or $\lceil l/q\rceil$. For each slab require every centered score from its permitted starting interval to be at most $-A_h$, allowing all terminal displacements. The interval has length at most $2R w_l+2$. By (D45.1) it is covered by $C(1+R)q$ intervals of at most $w_h$ consecutive sites. The required event on each such interval has probability at least a fixed $p_0>0$ by (WC3) with fixed parameters. All are decreasing events, so their intersection on all slabs has probability at least $\exp(-C(1+R)q^2)$ by Harris's inequality. One can include the unrestricted columns by first truncating columns and then passing to a decreasing limit. On this intersection all paths in the strip have centered score at most
$$
 -\sum_{\rm slabs} A_h \le -c q^{1-\alpha} A_l\le -u A_l
$$
by (D45.1) and a sufficiently large $C_0$. All statements about a finite path collection drawn from a larger product field have the same meaning after unused coordinates are integrated out.

**Step 2. The density.** Put $G(z)=\mathbb P(Z\le z\mid K)$. By Step 1 at $u=2F+1$ and Harris's inequality once more,
$$
 G(-(F+1)A_l)\ge \exp\big(-C(1+R)(1+F)^{2/(1-\alpha)}\big).
$$
Indeed the sublevel event and $K$ are both decreasing. The function $G$ is log-concave by Brunn–Minkowski. The section in the cube at $(1-\theta)z+\theta z'$ contains the Minkowski average with weights $1-\theta,\theta$ of the two sections at $z,z'$, since $K$ is convex and each score is affine. Taking the volume bound and using the arithmetic-geometric mean inequality gives log-concavity. The law has a density by absolute continuity on the cube and the finite number of affine functions with at least one nonzero coefficient each. For $z\ge-F A_l$ the derivative of $\log G$ is at most $-\log G(-(F+1)A_l)/A_l$ almost everywhere by concavity. Multiplication by $G\le1$ proves (D45.2) for a sufficiently large common exponent $p$. $\square$

A useful instance of the conditioning is to fix the paths maximizing several other heights, and all the weights they use in the slab. A prescribed maximizing path fixes its score, and the remaining conditions that every competing score is smaller are affine upper bounds with nonnegative coefficients. Thus the remaining variables are uniform on a convex decreasing subset of the cube. For an additional path known to avoid the fixed paths, one may optimize over paths avoiding all their vertices in the slab, then apply Lemma 45. This takes account of the dependence induced by conditioning on the maximizing paths.

## Lemma 46. A moving constraint

Let $Z$ satisfy Lemma 45 before conditioning on any decreasing set, and denote the bound in (D45.2) by $D$. Suppose there are extra constraints $K_t$ on the same uniform variables, each a finite intersection of affine upper bounds with nonnegative coefficients on those variables and with right sides affine in $t$. One may include a fixed convex decreasing conditioning set such as in Lemma 45 in all $K_t$. On a bounded interval $I\subset[-F A_l,\infty)$ the measure
$$
 \mathbb P\{Z\in dt,\ \omega\in K_Z\}
$$
is dominated by $D\,\mathbb P(K_t)dt$. This holds for closed inequalities. In particular for any nonnegative measurable function $g$,
$$
 \mathbb E[\mathbf1_{Z\in I,\ \omega\in K_Z}g(Z)]
 \le D\int_I g(t)\mathbb P(K_t)\,dt .
 \tag{D46.1}
$$

**Proof.** On a subinterval of length $\epsilon$, relax every upper bound to its maximum over the closed subinterval to get a fixed convex decreasing set $K^+$. The left-hand measure of the subinterval is at most $D\epsilon\mathbb P(K^+)$ by (D45.2), with the bound immediate at zero volume. Refine a nested dyadic partition of any closed subinterval of $I$. Its relaxed sets for each point converge down to $K_t$ by continuity of the parameters. Bounded convergence proves the measure inequality on intervals, hence on Borel sets, giving (D46.1). The same proof works for countably many constraints of the indicated type. $\square$

## Lemma 47. A short list of possible anchor sites

Consider a slab of $2l$ rows in which paths are restricted to a deterministic strip of radius $R w_l$ about a line of slope $\rho$, and possibly further to the intersection with a deterministic set of allowed vertices. Use $R,F\ge1$. Form a list of all possible first entrance columns at height $l$ of an ordinary maximizing path between some allowed endpoints at heights $0,2l$, with both of its half-slab centered scores at least $-F A_l$. Require the full path and the two halves to be optimized using the same restrictions, allowing all endpoints inside the strip. Here ordinary paths are stopped on first entrance at the end of each full slab, and the two halves are split at the first entrance into the middle row. Let $N$ be the size of the list. For every $b<\infty$ there are $C_b,p_b<\infty$ such that
$$
 \|\log(2+N)\|_b\le C_b(1+R+F)^{p_b}.
 \tag{D47.1}
$$
Only the weights of the allowed vertices in the slab are used to make the list.

**Step 1. Disjoint paths.** In either half of $l$ rows, let $D_*$ be the largest number of vertex-disjoint paths of centered score at least $-F A_l$ confined to the strip. It suffices to require disjointness of their counted vertices. Then $\|D_*\|_b\le C_b(1+R+F)^{p_b}$. We include the details of the modification of [21, Step 2](../../results/21-counts/counts.md). Take $0<\delta<\min(1/16,(1-\alpha)/8)$. It suffices to bound the probability of $k$ disjoint paths when $k$ is large and $R,F\le k^\delta$, since smaller $k$ cost only a polynomial in the asserted moment bound. The number of starting columns is at most $C R w_l\le C k^\delta l$, so one may assume $l\ge c k^{1-\delta}$.

Divide the half into $L=\lceil k^{1/4}\rceil$ successive slabs of heights $h=\lfloor l/L\rfloor$ or $h+1$. Each possible starting row in the strip is covered by $C R L$ intervals of the corresponding width $w_h$ or $w_{h+1}$ by (D45.1). Except on probability $C R L^2 e^{-c k^{1/8}}$, (TU2) of [19](../../results/19-tilts/basic.md) ensures that every segment through each such slab has centered score at most $C k^{1/8} A_h$. On a path of total score at least $-F A_l$, let $u$ be the number of these segments with score greater than minus the corresponding cost. Then by (D45.1),
$$
 -C k^\delta L^\alpha\le C k^{1/8}u-c(L-u).
$$
Thus $u\ge c L k^{-1/8}$, since $k^\delta L^\alpha=o(L)$. Among $k$ disjoint paths there must be one slab and one of its intervals containing starts of at least $c k^{7/8}/(R L)\ge k^{1/2}$ such high segments. Their disjoint occurrence has probability at most $(1-p_0)^{\lfloor k^{1/2}\rfloor}$ by (WC3) and the increasing-event disjoint occurrence inequality in [21, Step 2](../../results/21-counts/counts.md), with exactly the same finite digit approximation and strict thresholds. Taking a union over the intervals proves the asserted moment bound.

**Step 2. Intersections.** Choose a witnessing optimizing path for each distinct middle column. Put an edge between two witnesses if their lower halves share a counted vertex. When there is an edge the two upper halves must have disjoint counted vertices. Otherwise the witnesses have common vertices both below and at or above the middle, and their optimizing subpaths between these common vertices coincide by almost sure uniqueness, contradicting different middle columns. Uniqueness here holds for the deterministic restricted domain too, since two distinct paths between fixed endpoints with the same restriction differ on a counted vertex and the weights are continuous. Extend the argument simultaneously over the countably many domains used below. An independent set has size at most the disjoint path count of the lower half. A clique has size at most the corresponding upper count. The elementary Ramsey bound $\binom{a+b}{a}\le2^{a+b}$ for a graph with independence number at most $a$ and clique number at most $b$ bounds $N$ by two to the sum of these counts. This bound follows by induction using a vertex, its neighbors and non-neighbors. Taking logs and applying Step 1 proves (D47.1). $\square$
