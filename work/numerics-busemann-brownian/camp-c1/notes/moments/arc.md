# Conditional density of the vertical translation of an entire arc

Use the uniform model with the single fixed mean assumption [(MV120)](disjoint.md). Keep the notation of [Theorem 41](densities.md), including the sign of the centered process $H_i$. The result here tests **all** relative heights of the observed arc, including very short scales within that arc.

**Theorem 43. Conditional author proof pending check.** Fix $D<\infty$. Let $I=[l,r]\cap\mathbb Z$ be an interval of at most $1+D n$ columns at distance at least $n$ from zero. Put
$$
 Z=H_l/n^\alpha,\qquad
 Q=\big((H_i-H_l)_{i\in I},\ (H_j:\operatorname{dist}(j,I)\ge n)\big).
$$
For every $\epsilon>0$ there are $n_0<\infty$, $C_\epsilon<\infty$ depending also on $D$ and the fixed model and moment bounds such that, for all $n\ge n_0$ and all measurable $0\le f\le1$,
$$
 \mathbb E f(Z,Q)\le
 \epsilon+C_\epsilon\sup_q\int_{\mathbb R} f(z,q)\,dz .
 \tag{MV146}
$$
Consequently, for every subsequential limit $P$ of Theorem 41 and every compact interval $J=[u,v]$ with $\operatorname{dist}(0,J)\ge h>0$, put
$$
 Z_\infty=P(u)/h^\alpha,\quad
 Q_\infty=\big((P(t)-P(u))_{t\in J},
                   (P(t):\operatorname{dist}(t,J)\ge h)\big).
$$
Then
$$
 \mathcal L(Z_\infty,Q_\infty)
 \ll {\rm Leb}_1\otimes\mathcal L(Q_\infty).
 \tag{MV147}
$$
In particular, conditionally on the entire centered shape on $J$ and on the stated exterior, the starting height has a density. The total variation distance between the law of the observations on $J$ together with the exterior, and the law obtained by translating the whole arc vertically by $s$ while keeping the exterior fixed, goes to zero as $s\to0$. The observations exclude both open gaps.

## Proof

**Step 1. Two finite estimates.** Throughout this proof a centered path score omits the first entrance weight on the upper row and subtracts $a$ times the horizontal displacement and $\mathfrak b(a)$ times the number of rows used. It is additive at first entrances. A tube of width $C W$ in a set of consecutive rows consists of all lattice sites in an interval of length at most $C W$ translated at slope $\rho$, allowing rounding of its endpoints. We record two bounds with fixed constants in the geometry, uniform as the widths grow.

First, for height $2s$, put $W=w_s$, $A=A_s$. In a deterministic tube of width $C W$ consider all ordinary geodesics through these rows from arbitrary allowed starts to arbitrary first entrances on the upper row. Require confinement to the tube, and centered scores at least $-C A$ on **both** consecutive $s$-row slabs. The set of their first entrance columns on the middle row, denoted by $\mathcal J$, has
$$
 \mathbb E |\mathcal J|^p\le C_{p,C}\quad(p\ge1).
 \tag{MV148}
$$
Here ordinary geodesics are globally maximizing for their fixed starts and first entrance targets, a property determined by weights strictly below the upper row. To check (MV148), in either slab the probability of $k$ disjoint pieces of that score and width is at most $C_{b,C}k^{-b}$ for every $b>0$. This is the counting argument of [(WC7), Step 2](../../results/21-counts/counts.md) with deterministic width and lower score bounds. In detail $k\le C' W\le C''s$ by distinct starts. Split each slab into $L=\lceil k^{1/4}\rceil$ equal parts up to rounding, of heights $m$ or $m+1$. The costs for the two part heights are comparable, $A/A_m\le C' L^\alpha$ and $W/w_m\le C' L$ by [(WC2)](../../results/21-counts/growth.md). By [(TU2)](../../results/19-tilts/basic.md), outside probability $C'L^2 e^{-c k^{1/8}}$, all part scores from permitted starts are at most $k^{1/8}$ times the respective part cost. Each high piece therefore has score strictly above the negative of the respective cost in at least $c L k^{-1/8}$ parts, since $L^\alpha=o(L)$. Some part has $c' k^{7/8}$ such disjoint witnesses. Its permitted starts are covered by $C'L$ intervals of its width, so some interval has at least $\lfloor k^{1/2}\rfloor$ such witnesses for all large $k$. By (WC3) and the increasing-event disjoint occurrence inequality as in (WC7), the probability for each specified interval and part is at most $(1-c)^{\lfloor k^{1/2}\rfloor}$. Sum over at most $C'L^2$ choices.

Choose one geodesic per distinct middle entrance. Partially order them by strict disjoint left-to-right order in the first slab. In a chain all first pieces are disjoint. In an antichain the first pieces meet pairwise. Then the second pieces must be disjoint, as a second meeting after the distinct middle entrances would violate ordinary geodesic uniqueness between the two meetings. This uses only finite endpoint uniqueness and the up-right order, as in [Theorem 32, Step 2](angles.md). If both disjoint counts are less than $k$, grouping paths by the longest chain length ending there gives fewer than $k^2$ selected paths. The tail bound just proved gives (MV148).

Second, consider a deterministic tube through an interval of rows, with a final slab of height $s$ in which all tube weights are independent uniform after conditioning on the exterior $\mathcal G$ of this slab within the tube. More precisely $\mathcal G$ consists of all weights other than those in that final slab of the tube. Take $k$ distinct starting sites in the tube on an earlier common row, fixed given $\mathcal G$. For each one maximize the centered score over confined paths to first entrance on the upper row of the final slab, plus a common $\mathcal G$-measurable terminal reward $V(y)$ there. Denote the maxima by $M_j$ and suppose the optimizing paths are unique almost surely. If a path family is empty discard that choice of starts. Let $\mathcal D$ denote pairwise disjointness of the maximizers in the final slab. Suppose the tube has width at most $C W$ in the final slab and each of the following exterior conditions holds:
* $V$ is at most $C A$ on the allowed terminal interval.
* The score up to first entrance on the bottom row of the final slab from each start is at most $C A$ for every allowed prefix.

For all sufficiently large $s$, every nonnegative Borel function $g$ on $\mathbb R^k$ satisfies, conditionally on such exteriors,
$$
 \mathbb E\left[{\bf1}_{\mathcal D}
 {\bf1}_{\{\max_j|M_j|\le C A\}} g(M_1,\ldots,M_k)\mid\mathcal G\right]
 \le (C'/A)^k
 \int_{[-CA,CA]^k}g(m_1,\ldots,m_k)\,dm .
 \tag{MV149}
$$
To prove this, reveal the maximizing paths of $j=2,\ldots,k$ and the weights used by them in the final slab. Conditional on these paths, the revealed weights and $\mathcal G$, the remaining uniforms have only decreasing affine upper constraints, by the optimality argument of [Lemma 39](disjoint.md). On $\mathcal D$, $M_1$ equals the maximum over paths avoiding all revealed vertices in the final slab. This latter maximum involves only unrevealed weights there. If the family is empty, $\mathcal D$ is impossible. Otherwise its conditional CDF is log concave and has no atoms by convexity and the use of at least one unexposed weight in each affine function. At $-(C+1)A$ that CDF is bounded below by a constant depending only on $C$ and the model. Indeed require all centered scores of avoiding pieces through the final slab to be at most $-(3C+1)A$. Apply [(MV125)](disjoint.md) in a tube enlarged by a fixed factor before imposing the optimality constraints, and then use Harris's inequality for the decreasing constraints. This use of (MV125) depends only on the geometry of the final slab. By concavity of the log CDF its right derivative on $[-CA,\infty)$ is at most $C'/A$. This gives the corresponding upper density bound there by multiplying by the CDF.

Thus we may replace $M_1$ by integration over $[-CA,CA]$ with factor $C'/A$ in the upper bound, retaining only mutual disjointness among paths $2,\ldots,k$ and their score cutoffs. Averaging over the exposed information leaves exactly the analogous problem for $k-1$ maxima under the original conditional product law given $\mathcal G$. Iterating proves (MV149), first for rectangular tests or nonnegative simple functions and then for all nonnegative measurable tests. The proof also permits $g$ to depend measurably on $\mathcal G$.

**Step 2. A finite set of possible middle entrances.** Fix $\epsilon>0$. Constants below are chosen successively and may depend on $D,\epsilon$. Ultimately $n$ is sufficiently large given these constants. Let $R$ be a large fixed number and put
$$
 T=m(\lceil n/R\rceil,a),\qquad w_T\asymp n/R .
$$
Use [(PF1)](../../results/20-profile/proof.md) and the deterministic corridor
$$
 l+\rho t-n/4\ \le x\le\ r+\rho t+n/4,\qquad 0\le t\le 2T .
 \tag{MV150}
$$
With probability at least $1-\epsilon/5$ all paths from $I$ stay in the corridor up to first entrance on row $2T$ and all paths from the exterior starts avoid it in the counted rows. Indeed test the paths from $l,r,l-n,r+n$ by [(PF16)](../../results/20-profile/exits.md), using $w_{2T}\asymp w_T$ and taking $R$ large. All other paths follow by order.

At row $T$ the number of distinct entrances from $I$ is at most a fixed integer $K\ge1$ except on an event of probability $\epsilon/5$ by (WC7). This count is nonincreasing with the row, since after meeting, paths have a common continuation. Put $s=\lfloor T/(3K)\rfloor$ and partition the first $3Ks$ rows starting at $T$ into $K$ consecutive groups of $3s$ rows. If the count at $T$ is at most $K$, there is at least one group with no decrease from its bottom entrance count to its top entrance count. For a group beginning at $t$, its first two slabs of $s$ rows each will determine a candidate set of entrance columns at time $t+s$. The third slab, $[t+2s,t+3s)$, will provide the independent weights for (MV149). Here $W=w_s\asymp n$, $A=A_s\asymp n^\alpha$ with constants depending on $R,K$, by (WC2).

We specify the remaining good events. With additional exceptional probability at most $\epsilon/5$, on the preceding confinement event all stationary path scores on every one of the indicated $s$-row slabs are at least $-C A$, and the following bounds hold simultaneously:
* For each group the ordinary scores on the second slab from every permitted start in the corridor are at most $C A$.
* At the top row $b=t+3s$ take the pin $z=(l+\lfloor\rho b\rfloor,b)$ and centered terminal function $V(y)=B_a((y,b),z)-a(z_1-y)$. Then $|V|\le C A$ throughout the corridor at that row.
* For every path from $I$, the sum of its centered scores on the second and third slabs of each group plus $V$ at the terminal entrance has absolute value at most $C A$.

For verification, for the finitely many rows $u$ bounding all these slabs, the centered scores from $i\in I$ to their entrances $K_u(i)$ are bounded in absolute value by some fixed multiple of $A$ with arbitrarily high probability. This follows directly from [(WC9)](../../results/21-counts/counts.md) since $w_u\asymp n$ and $A_u\asymp A$ for $T\le u\le2T$. Differences give all the desired stationary segment scores by additivity. The ordinary upper bound follows from (TU2), covering the corridor by finitely many intervals of width $W$. The terminal bound follows from (PF3) at exponent $\alpha$. Take $C$ sufficiently large in all these bounds.

Now form the candidate set $\mathcal J$ in each group using the first two slabs only, with radius and score constants large enough to cover the corridor and preceding lower bounds. This uses exactly (MV148). In particular it is determined independently of the third slab of that group. Almost surely all recovering segments in those first two slabs are ordinary geodesics for their starts and entrance targets by recovery and domination. On the good events all their middle entrances are therefore in $\mathcal J$. By (MV148) and a union bound, $|\mathcal J|\le K'$ in every group for a fixed $K'$ except with additional probability at most $\epsilon/5$.

**Step 3. Integrating out the common offset.** On the good events choose a group with no decrease as above. Bound the contribution from these events by summing over every possible group, and for each group over every nonempty subset $\{y_1,\ldots,y_k\}\subset\mathcal J$ of size at most $K'$ that could be precisely the middle entrance set of the observed paths. In making this bound require $|\mathcal J|\le K'$ for the group in question. The sum is finite with a bound depending only on $K,K'$. For a fixed group condition on $\mathcal G$ consisting of all weights except those in the corridor of its third slab. This determines $\mathcal J$, all candidate starts $(y_j,t+s)$, and the terminal function. Use the maxima $M_j$ from these starts through the second and third slabs, confined to the corridor, with the specified terminal function. The paths are almost surely unique simultaneously for every deterministic start with a nonempty family, by the independence of the top profile from the counted rows and continuous weights there. On the selected event these maxima agree with the actual stationary suffix scores plus $V$, belong to $[-C A,C A]$, and their paths are pairwise disjoint throughout the third slab. Indeed distinct paths from the chosen middle entrances cannot meet before the top entrance without a decrease of the count. All exterior conditions of (MV149) hold for this group.

For each $i\in I$ and $j\le k$, let $L_{ij}$ denote the **unrestricted** centered ordinary reward from $(i,0)$ to first entrance at $(y_j,t+s)$, taking $-\infty$ for unreachable targets. These are $\mathcal G$-measurable. On the selected event, the centered stationary height at $i$ relative to pin $z$ equals
$$
 F_i(M)=\max_{j\le k}(L_{ij}+M_j).
 \tag{MV151}
$$
The lower bound follows by concatenation, and equality holds for the actual middle entrance of the path from $i$. If a proposed subset has no reachable target for some $i$, it can be omitted entirely.

For every exterior start $x$, the centered stationary height relative to the same pin agrees on this event with a $\mathcal G$-measurable value $D_x$. Use the analogous supremum to the top row with terminal $V$ over paths avoiding the free third-slab corridor. It is finite almost surely, since unrestricted scores are bounded above by recovery and avoidance is feasible by following a rounded line of slope $\rho$ from $x$. In particular $D_0$ is fixed by $\mathcal G$. Thus the tested variables on this event are
$$
 Z=\frac{F_l(M)-D_0}{n^\alpha},\qquad
 Q=\big((F_i(M)-F_l(M))_{i\in I},(D_x-D_0)_{\operatorname{dist}(x,I)\ge n}\big).
 \tag{MV152}
$$
The expressions on the right are defined using $\mathcal G$ and the vector of maxima, and may be used as arguments of $f$ also off the selected event. Drop all the event restrictions except the exterior conditions, score cutoffs and disjointness required by (MV149). This is an upper bound by nonnegativity.

Apply (MV149) to (MV152) and change variables to $m_j=M_j/n^\alpha$. The resulting upper bound is at most a constant times the Lebesgue integral over a fixed cube $[-C_1,C_1]^k$. Use coordinates
$$
 m_1,\quad m_2-m_1,\ldots,m_k-m_1
$$
of determinant one. Holding the differences fixed, by (MV151) the second argument of $f$ is fixed and its first argument equals $m_1$ plus a fixed translation. The integral in $m_1$ is at most $\sup_q\int f(z,q)\,dz$, and the remaining volume is at most $(4C_1)^{k-1}$. Summation over the group and subset choices and addition of the exceptional probability proves (MV146).

**Step 4. A conditional density in the limit.** Let $\mu$ be the law of $(Z,Q)$ and $\nu={\rm Leb}_1\otimes\mathcal L(Q)$. For measurable $0\le f\le1$ and $\delta>0$ use (MV146) on those sections with $\int f(z,q)\,dz\le\delta$, and bound the probability of the other sections by Markov's inequality. This gives
$$
 \int f\,d\mu\le\epsilon+C_\epsilon\delta+\delta^{-1}\int f\,d\nu .
 \tag{MV153}
$$
The bound applies unchanged on replacing the centered shape and exterior by any measurable function of these observations. Use the nearest lattice columns to $Nu,Nv$ as endpoints and $n=\lfloor Nh/2\rfloor$, and project to any finite list of shape and exterior observations at the nearest columns. All interior times may be rounded into the interval and the exterior times lie in the allowed exterior for large $N$. The choice of $D$ is fixed given $(v-u)/h$, and changing the scale of $Z$ to $(Nh)^\alpha$ changes constants by bounded factors.

As in Step 5 of [Theorem 41](densities.md), pass (MV153) first for continuous compactly supported tests to the finite-dimensional limits, then to Borel tests by regularity and to all coordinates by countable dense approximation on bounded ranges of $Z_\infty$. This yields the analogue of (MV153) for $\mu_\infty=\mathcal L(Z_\infty,Q_\infty)$ and $\nu_\infty={\rm Leb}_1\otimes\mathcal L(Q_\infty)$. For a $\nu_\infty$-null set take $\delta\downarrow0$ and then $\epsilon\downarrow0$ to obtain (MV147). Finally translation of an integrable density is continuous in $L^1$ along the Lebesgue coordinate, by the one-dimensional result and dominated convergence over $Q_\infty$. Restoring the observed values by adding back the starting height gives the asserted convergence in total variation.

## Scope

The proof gives absolute continuity with respect to the product with Lebesgue measure along the common offset. It does not give equivalence under every fixed nonzero shift. The uniform lattice estimate (MV146) controls concentration on small sections, without by itself implying uniform continuity in total variation for lattice arcs. No independence of the centered shape from the offset is asserted.
