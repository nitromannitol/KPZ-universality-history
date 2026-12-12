# Boundary spin correlations and a maximum over the left side

Use [the finite pinned construction](replicas.md) for starts $a=(-m,0)$, $o=(0,0)$, $b=(n,0)$ and terminal $v$. The heights $h^1,h^2$ are pinned to zero at $o$, and $g_x,s_x$ denote the gap and the sign of the ordered pair there. We write $g_x$ only for the gap in this note. All results have author status.

Take any integer $l$ with $1\leq l\leq v_2$. Remove from the finite rectangle all sites with $x_1<0$ and $x_2<l$, and remove $o$. Call the resulting region $\mathcal R$. Its boundary in order from the upper left down toward the pin and then to the right includes
$$
 \mathcal A=\{(i,l):-m\leq i<0\}\ \cup\ \{(0,j):1\leq j<l\},\qquad b\,.
$$
The order is increasing $i$ along the first set, then decreasing $j$ along the second, and $b$ last. The two children of the pin are $u=(0,1)$ and $w=(1,0)$. In particular $u$ may already belong to $\mathcal A$, and $w$ may equal $b$. Condition on the unordered pairs of heights at every site of $\mathcal R$, writing $\mathcal J$ for this information. The remaining sign distribution on $\mathcal R$ is denoted by $\nu$. Use
$$
 M_{ij}=\mathbb E_\nu s_i s_j\,.
$$

**Proposition 13.** Proved at author level. For every nonempty ordered subset $A\subseteq\mathcal A$ set
$$
 w_i(A)=\nu\{s_j=-1\text{ for all } j\in A\text{ before }i,\quad
                   s_j=1\text{ for all } j\in A\text{ after }i\}\quad(i\in A).
$$
Then
$$
 \begin{aligned}
 \mathbb E_\nu\big[(\mathbf1_{\{s_A\equiv1\}}-\mathbf1_{\{s_A\equiv-1\}})s_b\big]
   &=\sum_{i\in A}w_i(A) M_{ib},\\
 \sum_{i\in A} w_i(A)&=\nu\{s|_A\text{ has at most one sign change}\}\leq1\,.
 \end{aligned}
 \tag{IB1}
$$

For one fresh array of weights in the removed rectangle, let $C_i$ be the best score from $a$ to first entry to the set $\mathcal A\cup\{o\}$ at $i$, omitting the weight there. Omit unreachable sites from any maximum and set $C_i=-\infty$ there. The direct horizontal path to $o$ is always available. Set
$$
 z_- = \max\big(C_o,\max_{i\in\mathcal A}(C_i+h_i^-)\big),\qquad
 z_+ = \max\big(C_o,\max_{i\in\mathcal A}(C_i+h_i^+)\big),\qquad
 A(r)=\{i\in\mathcal A:C_i+h_i^+>r\}\,.
$$
With $\mathbb E_C$ the expectation in the fresh array,
$$
 \mathbb E[(h_a^1-h_a^2)(h_b^1-h_b^2)\mid\mathcal J]
 =g_b\,\mathbb E_C\int_{z_-}^{z_+}\sum_{i\in A(r)}w_i(A(r)) M_{ib}\,dr\,.
 \tag{IB2}
$$
In particular the conditional signed quantity is bounded above by
$$
 g_b\,\mathbb E_C\left[(z_+-z_-)
                \max_{i\in\mathcal A}(M_{ib})^+\right]\,.
$$
There is a clipped version of (IB2) in which each $h_a^j,h_b^j$ is replaced by its projection onto $[-R,R]$. For that version replace $g_b$ by the gap of the two clipped heights at $b$ and integrate only over $[z_-,z_+]\cap[-R,R]$.

## Proof

**Step 1. The sign law on the retained region, proved.** Every vertex remaining after removal except the terminal has all its original children there. The heights in the removed rectangle, given the retained heights with their labels, have the usual independent uniform weight laws under the recursion with the pin fixed. Indeed these heights can be integrated out successively in increasing level order from the density in [Proposition 12, Step 1](replicas.md). Each local integral over a parent height has length one with its children fixed, and no constraint at $o$ uses a vertex in the removed rectangle. The constraint at $o$ remains in both replicas. In particular the distribution of the retained signs is proportional to the product of the local factors on the retained triangles or edges and the pin factor on $u,w$. All these factors are nonnegative and invariant under simultaneous reversal of all signs. At the pin there is either no restriction or the factor $\mathbf1_{\{s_u=-s_w\}}$ by [Proposition 12, Step 2](replicas.md). The retained triangles and the pin edge lie in a planar triangulation of the rectangle with one corner cut away. All the sites of $\mathcal A$ and $b$ lie on its outer face in the stated order.

For clarity the factor at the pin is computed before any normalization of the retained heights. At a realized unordered configuration the heights on the two children are all at most zero. If either child has its lower height at least $-1$ the pin is automatic. Otherwise feasibility requires both upper child heights at least $-1$, and the higher copies on the two children must be opposite. The uniform density after integrating the removed rectangle therefore has precisely these restrictions.

**Step 2. The boundary identity, proved.** For any planar product of nonnegative sign-reversal invariant local factors on vertices, edges or triangles of a plane graph, with positive partition sum, and for distinct vertices $i_1,\ldots,i_{2k}$ in order along the outer boundary, the boundary spin moments obey
$$
 \mathbb E_\nu\prod_{l=1}^{2k}s_{i_l}
 =\sum_{j=2}^{2k}(-1)^j M_{i_1i_j}
       \mathbb E_\nu\prod_{l\ne1,j}s_{i_l}\,.
 \tag{IB3}
$$
This is the expansion along the first vertex of the Pfaffian identity. We give its proof so that zeros and arbitrary interaction signs are covered.

First replace each factor by itself plus $\epsilon>0$. By expanding the logarithm of a strictly positive factor on at most three signs in products of those signs, only the constant and pair terms survive sign reversal. Thus, up to a constant, the full weight is a product of $1+w_e s_xs_y$ on edges $e=xy$ of the planar graph with $w_e$ real and $|w_e|<1$. Indeed $\exp(J s_xs_y)=\cosh(J)(1+\tanh(J)s_xs_y)$. For a set $B$ of vertices let
$$
 Z_B=\sum_{F:\partial F=B}\prod_{e\in F}w_e,
$$
with $\partial F$ the odd-degree vertices of the edge set $F$. Expanding the product and summing the spins gives the moment $Z_B/Z_\varnothing$. Put $P=\{i_1,\ldots,i_{2k}\}$. After multiplication by $Z_\varnothing^2$, (IB3) is an identity for pairs of subgraphs with the indicated two boundaries.

Group each side by the edges $D$ used twice and the edges $J$ used once. Then $\partial J=P$. All terms in this group have the same weight apart from the explicit signs on the right. Include isolated vertices in the graph of $J$. For a prescribed first boundary $B\subset P$, the edges used once that are assigned to the first subgraph must have boundary $B\mathbin{\triangle}\partial D$. This is possible exactly when each component $C$ of $J$ has
$$
 |C\cap B|\equiv |C\cap\partial D|\pmod 2\,.
$$
Indeed, any even set in a connected component is the boundary of a collection of paths taken modulo two. When the assignment is possible, symmetric difference with a fixed solution bijects the choices with the edge subsets of $J$ of empty boundary, so their count is independent of $B$.

Each component of $J$ contains an even number of vertices of $P$. Their partition by components is noncrossing, since vertex-disjoint connected subgraphs of a plane graph cannot join two alternating pairs of outer boundary sites. Thus the indices $j$ belonging to any component alternate in parity when listed in boundary order. Between two successive visits to the component, every other component present in that interval has all its visits there and has even size on $P$. The sum of $(-1)^j$ over the visits to a single component is therefore zero.

If all $|C\cap\partial D|$ are even, the left side is possible and on the right $i_j$ must be in the same component as $i_1$. The sum of $(-1)^j$ for those $j\ne1$ is one. If precisely two components have odd values and one contains $i_1$, the left side vanishes and the right allows all visits to the other odd component, whose signed sum is zero. In the remaining cases neither side has an admissible assignment. This proves (IB3) for positive factors. Letting $\epsilon$ decrease to zero proves the general case by continuity and positivity of the limiting partition sum.

**Step 3. The positive coefficients, proved.** For $A$ as in (IB1) and $s_E=\prod_{j\in E}s_j$,
$$
 \mathbf1_{\{s_A\equiv1\}}-\mathbf1_{\{s_A\equiv-1\}}
 =2^{1-|A|}\sum_{E\subseteq A,\ |E|\ \mathrm{odd}}s_E\,.
$$
In each moment of $s_E s_b$, use (IB3) starting at $b$ and then following the order of $A$. The coefficient of $M_{ib}$ in the resulting sum is
$$
 2^{1-|A|}\sum_{D\subseteq A\setminus\{i\},\ |D|\ \mathrm{even}}
  (-1)^{|\{j\in D:j\text{ before }i\}|}\mathbb E_\nu s_D
 =
 2^{1-|A|}\mathbb E_\nu\!
 \left[\prod_{j\in A:\,j\text{ before }i}(1-s_j)
 \prod_{j\in A:\,j\text{ after }i}(1+s_j)\right].
$$
The equality uses zero odd moments. This is exactly $w_i(A)$. For each realization of the signs on $A$, the number of indices satisfying the test defining $w_i$ is one for constant signs and two for a single change from minus to plus. It is zero otherwise. Global reversal makes the two orientations of a single change equiprobable. This proves both statements of (IB1).

**Step 4. The left maximum, proved.** Given the retained heights with their signs, the expected gap at $a$ equals the difference of the expected maxima with the two respective boundary profiles. Only these two separate expectations occur. Hence they can use the same fresh array $C$ in their difference. The upper and lower limits $z_+,z_-$ enclose both maxima regardless of labeling. For $z_-<r<z_+$ at least one upper value exceeds $r$ and no lower value does. The first maximum exceeds $r$ exactly when some $i\in A(r)$ has positive sign, and the second does so exactly when some such $i$ has negative sign. The difference of these two indicators is
$$
 \mathbf1_{\{s|_{A(r)}\equiv1\}}-\mathbf1_{\{s|_{A(r)}\equiv-1\}}\,.
$$
Integrate, multiply by $g_b s_b$, and apply (IB1). This proves (IB2). Restricting the thresholds to $[-R,R]$ proves the clipped formula as well. At each fixed $R$ the expectation of the clipped left side converges to the corresponding pinned stationary expectation as the terminal tends to infinity. This follows by bounded convergence as in [Proposition 12, Step 4](replicas.md). Taking $R$ to infinity afterwards is justified by the stationary second moments.

## A pair of sites around the pin

Proved at author level. On the part of unordered data where the pin imposes an opposite-sign constraint, let $M^0$ denote the spin correlations with just that constraint removed, keeping the unordered heights fixed. Removing the factor leaves a positive normalizer. If $i,u,w,b$ are distinct in that boundary order, then
$$
 M_{ib}=M^0_{ib}-
 \frac{M^0_{iu}M^0_{wb}-M^0_{iw}M^0_{ub}}{1-M^0_{uw}}\,.
 \tag{IB4}
$$
The denominator is positive because the opposite signs have positive probability by feasibility. Condition on $s_u=-s_w$ in the unpinned sign measure, use the factor $(1-s_us_w)/2$, and apply (IB3) to its four-spin term. This proves the formula.

## What remains

Formula (IB2) reduces the averaged signed product of one maximum and a right endpoint to weighted boundary pairs using nonnegative coefficients. Neither (IB2) nor the pin correction (IB4) bounds the positive contributions from paths avoiding the pin. The desired upper bound in [Proposition 12](replicas.md) remains open.
