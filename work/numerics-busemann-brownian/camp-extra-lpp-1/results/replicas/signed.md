# A signed transport of the corner covariance

Take i.i.d. uniform vertex weights on $[0,1]$ for last passage on $\mathbb Z^2$, with the last vertex omitted. Use the smallest maximizer $t_*$ of $g(t,1-t)+(t-1/2)^2$ for the shape $g$, and the point-to-point Busemann limit $B$ in direction $(t_*,1-t_*)$. Write
$$
 C(m,n)=\operatorname{Cov}(B(-me_1,0),B(0,ne_1))
 \qquad(m,n\geq1)\,.
$$
In the quadrant $\mathbb Z_+^2$ take two independent copies of $H_x=B(x,0)$, denoted by $H_x,H'_x$. Let
$$
 h_x=\max(H_x,H'_x),\quad l_x=\min(H_x,H'_x),\quad
 r_x=h_x-l_x,\quad s_x=\operatorname{sgn}(H_x-H'_x)\,.
$$
Only use signs on the two positive axes, excluding the origin. Order the vertical axis downwards towards the origin, then the horizontal axis away from it. Each indicated $s_x$ is almost surely $+1$ or $-1$. There will be a sigma field $\mathcal E$ on an enlarged space containing the envelopes $h,l$. Write
$$
 g_{xy}=\mathbb E[s_xs_y\mid\mathcal E]\qquad(x\ne y)
$$
for the distinct axis sites, with $g_{xy}=g_{yx}$. The two-index $g_{xy}$ concerns signs only and is distinct from the shape $g$.

Independently use one fresh west strip of weights in $\{(u,v):u<0,\ v\geq0\}$. For integers $b\geq1$ and $j\geq0$ let $G_b(j)$ be the maximum path reward from $-be_1$ to $-e_1+je_2$, including both endpoints. Define the spliced maximum
$$
 M_b(k)=\max\left(
     \sup_{0\leq j\leq k}\{G_b(j)+H_{je_2}\},
     \sup_{j>k}\{G_b(j)+H'_{je_2}\}\right)
 \qquad(k=-1,0,1,\ldots)\,,
$$
using $-\infty$ for the empty supremum. Let $\mathcal G$ be the sigma field of the west strip. For $j\geq1$ set
$$
 w_{b,j}=\mathbb E[|M_b(j)-M_b(j-1)|\mid\mathcal E,\mathcal G],
 \qquad w_{0,j}=0\,.
$$

**Theorem 1.** Proved at author level. The two copies admit an enlargement and a choice of $\mathcal E$ as above such that for all positive integers $m,n$,
$$
 \begin{aligned}
 -2C(m,n)
 &=\mathbb E\left[r_{ne_1}\sum_{j\geq1} w_{m,j}\,g_{je_2,ne_1}\right]\\
 &=\mathbb E\left[r_{e_1}\sum_{j\geq1} g_{je_2,e_1}
       \sum_{i=0}^{n-1}(w_{m+i,j}-w_{i,j})\right]\,.
 \end{aligned}
 \tag{RS1}
$$
For every $b\geq1$ put
$$
 L_b=\sup_{j\geq0}(G_b(j)+l_{je_2}),\qquad
 U_b=\sup_{j\geq0}(G_b(j)+h_{je_2})\,.
$$
The weights are nonnegative, almost surely only finitely many are nonzero for fixed $b$, and almost surely
$$
 0\leq w_{b,j}\leq r_{je_2},\qquad
 \sum_{j\geq1}w_{b,j}\leq U_b-L_b\,.
 \tag{RS2}
$$
The series in (RS1) are absolutely integrable. There is no assertion that the $w_{b,j}$ and $g_{xy}$ are independent.

The proof uses [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at the scope of its differentiability input from JRS, version 1. The maximum across the west strip is the representation in [the corner note, (DC2)](../../main/notes/corner/REPORT.md), included below. The local sign table is proved in [the two-copy calculation, Step 2](replicas.md). We use a boundary Pfaffian identity for a planar Ising model and give a proof for the signed couplings needed here.

The key point is that a maximum is a linear combination of threshold events. For a single threshold the signed difference in the two copies can be nonzero only when all active labels agree. The alternating signs of the boundary Pfaffian convert this event against an exterior label into a sum of pair correlations. Each coefficient is a probability of one change of sign in the ordered list, with the sign at a specified index unrestricted.

## Proof

**Step 1. Boundary signs in a finite rectangle, proved.** First use the two independent height fields $H_x=L(x,z)-L(0,z)$ in the finite rectangle $[0,z]\cap\mathbb Z^2$, with $z$ positive in both coordinates. Here $L$ is ordinary last passage. The origin is pinned at zero. Use the proof of [the two-copy calculation, Steps 1 and 2](replicas.md) with lower left corner at the origin. Conditional on the envelopes, the sign distribution is uniform on the feasible assignments. Its factors consist of indicators $[xy]_+$ of equal signs on positive lattice edges, indicators $[yw]_-$ of opposite signs on diagonals between two successors, products of these, constants, and the remaining factor
$$
 \frac{[xy]_+ +[xw]_+ +[yw]_-}{2}
$$
for a vertex $x$ with two successors $y,w$. The pinned vertex has no incident factor depending on its sign. All edges of all these triangles can be drawn at once without crossings.

Set $\tilde s_x=(-1)^{x_1+x_2}s_x$. Each edge indicator appearing above now requires opposite transformed signs. The remaining factor is one exactly when the three transformed signs are not all equal, and zero otherwise. Thus the law of the transformed signs is a limit of zero-field Ising laws with nonpositive couplings on this planar graph. In fact to enforce a single edge with transformed endpoint signs $\sigma,\tau$, use $\exp(-K(1+\sigma\tau))$. To enforce the three-sign factor use
$$
 \exp\{-K(1+\sigma\tau+\tau\upsilon+\upsilon\sigma)\}\,,
$$
which is one for a feasible triple and $e^{-4K}$ otherwise. Take products and send $K$ to infinity. On feasible data the limiting normalization is nonzero. The origin can be omitted.

**Step 2. A boundary identity, proved.** In a finite zero-field Ising model on a planar graph with real finite edge couplings $J_e$, write $\langle \cdot\rangle$ for expectation of the spins $\sigma_x\in\{-1,1\}$ with density proportional to $\exp(\sum_{e=xy}J_e\sigma_x\sigma_y)$. For distinct sites $x_1,\dots,x_{2d}$ in this order on the boundary of a disk containing the graph, one has
$$
 \left\langle\prod_{i=1}^{2d}\sigma_{x_i}\right\rangle
 =\sum_{j=1}^{2d-1}(-1)^{j-1}
   \langle\sigma_{x_j}\sigma_{x_{2d}}\rangle
   \left\langle\prod_{\substack{1\leq i<2d\\ i\ne j}}\sigma_{x_i}\right\rangle\,.
 \tag{RS3}
$$
The empty product is one. It is enough here that the graph is drawn inside a rectangle with the indicated sites on its perimeter.

For a vertex set $A$ let $Z_A$ be the sum over nonnegative integer multiplicities $(n_e)$ for which the multigraph with $n_e$ copies of edge $e$ has odd-degree set $A$, with weights $\prod_e J_e^{n_e}/n_e!$. The exponential series is absolutely convergent. Summing the spins shows that the moment for $A$ is $Z_A/Z_\varnothing$. Put $A=\{x_i:1\leq i\leq 2d\}$. For every $S\subseteq A$ expand $Z_S Z_{A\setminus S}$ by first fixing the total multiplicities with odd-degree set $A$. The contribution of a fixed total is its preceding weight times the number of ways of coloring the distinguishable edge copies red and blue so that the red subgraph has odd-degree set $S$. This follows by the binomial coefficients for the choices on each edge. Such colorings exist exactly when each component of the total multigraph meets $S$ evenly. Indeed one can pair the marked vertices in each component and take the symmetric difference of paths connecting the pairs. Once a coloring exists, the number of choices is the same as for $S=\varnothing$, using symmetric difference with a fixed red set.

Take the component containing $x_{2d}$. Each component meets $A$ evenly by parity of degrees. Between successive marked sites of this component along the perimeter there are evenly many marked sites from the other components. Otherwise some other component has marked sites on both sides of a pair of consecutive marked sites of the chosen component, which is impossible by planarity. More explicitly, the two connecting paths for alternating boundary pairs would have to meet, also when an edge follows the boundary, by moving their interiors slightly inward. Thus the indices of the marked sites of the chosen component alternate parity, with the last index $2d$ even. The sum of $(-1)^{j-1}$ over the other indices in that component is one. This proves (RS3) term by term after multiplication by $Z_\varnothing^2$. The identity holds for signed couplings because it only counted colorings at each fixed total.

Apply (RS3) to the laws in Step 1 and take the finite-graph limit. Undoing the parity transformation multiplies both sides by the same product of deterministic signs. Thus (RS3) holds for the original signs given the finite envelopes. Odd moments vanish by flipping every label at once.

**Step 3. A choice of conditioning in the quadrant, proved.** Use deterministic targets tending to infinity in the given direction. On a pair of independent infinite fields the finite height coordinates converge almost surely to those in the theorem by the point-to-point limit. Every nonzero $x\in\mathbb Z_+^2$ has $r_x>0$ almost surely. Indeed $B(0,x)$ contains the additive independent weight $\omega_0$ by the limit representation, so its law has no atoms. Thus each finite list of signs also converges almost surely.

For each target include in the random vector of the two height fields the matrix of conditional boundary sign correlations given their envelopes. Extend missing coordinates by zero. Along a subsequence the joint laws converge weakly on the countable product space. In detail the heights are tight at each coordinate by convergence, which gives simultaneous tightness by choosing compact intervals with summable exceptional probabilities, and the matrix entries lie in $[-1,1]$. The space is a countable product of complete separable metric spaces. The limiting height fields have the desired joint law. If the two original quadrants are given, sample the matrix from its limiting conditional law given the two height fields, which exists on these standard Borel spaces. Take the limiting matrix on this enlarged space and let $\mathcal E$ be generated by the envelopes and that matrix.

For every fixed finite list of boundary sites multiply the finite identity (RS3) in its iterated form by any bounded continuous cylinder function of the envelopes and the matrix. Here the iterated form means that the conditional moment is a polynomial in the conditional pair moments, obtained by repeating (RS3). Pass to the weak limit, using that no queried sign is discontinuous at the limiting fields outside a null event. By a monotone class argument the polynomial is the conditional moment given $\mathcal E$. For two sites this identifies the limiting matrix with the $g_{xy}$ in the statement. Odd moments vanish conditionally by the same argument. This proves (RS3) conditional on $\mathcal E$, and it remains valid on adjoining the independent west strip. The argument does not assert that the matrix is a function of the infinite envelopes alone.

**Step 4. A threshold identity, proved.** In this step $(\sigma_1,\ldots,\sigma_k,\sigma_c)$ denotes a list of distinct boundary signs of the preceding step, in order. Conditional on $\mathcal E,\mathcal G$ write $\langle\cdot\rangle$ for expectation. Put $X=\mathbf1_{\{\sigma_1=\cdots=\sigma_k=1\}}-\mathbf1_{\{\sigma_1=\cdots=\sigma_k=-1\}}$, for $k\geq1$. Then
$$
 \begin{aligned}
 \langle X\sigma_c\rangle
 &=\sum_{j=1}^k p_j\langle \sigma_j\sigma_c\rangle,\\
 p_j&=\mathbb P(\sigma_i=-1\text{ for }i<j,\ 
                \sigma_i=1\text{ for }j<i\leq k\mid\mathcal E,\mathcal G),\qquad
 \sum_{j=1}^k p_j\leq1\,.
 \end{aligned}
 \tag{RS4}
$$
In fact expand $X$ as $2^{1-k}$ times the sum of $\prod_{i\in S}\sigma_i$ over odd subsets $S$ of $\{1,\ldots,k\}$. Apply (RS3) with last index $c$. For the pairing of $j$ with $c$, the sign is $(-1)^{\#\{i\in S:i<j\}}$. The remaining indices form an arbitrary even subset of the other $k-1$ sites. Its moment with this sign is exactly the corresponding term in the expansion of $p_j$, since all odd moments vanish. For the bound, a constant sign string contributes one index. A strictly two-run string with the negative run first contributes two. The reversed string contributes none and has the same probability by global sign reversal. All other strings contribute none.

**Step 5. Applying the thresholds, proved.** The maximum
$$
 Z_b=\sup_{j\geq0}\{G_b(j)+H_{je_2}\}
$$
equals $B(-be_1,0)$ for $b\geq1$ in the environment using the independent west strip. Indeed additivity and domination give one inequality, and the first entrance to column zero of a recovering path from $-be_1$ gives the other. Such an entrance exists by the finite-run bound [01, (M1)](../../main/results/01-moments/proof.md). The analogous maximum $Z'_b$ uses the second quadrant and the same west strip. Both are square integrable by 01. For fixed $b$ the scores in each maximum tend to minus infinity. To see this, $G_b(j)/j\to1/2$ almost surely by the strong law in each of the finitely many columns, since a path uses one interval per column and every centered partial sum up to $j$ in any of these columns is uniformly $o(j)$. Also $H_{je_2}/j\to-\mathbb E B(0,e_2)<-1/2$ by vertical ergodicity of the point-to-point limit, and likewise for the second quadrant. Since $H_0=H'_0=0$, we have $0\leq G_b(0)\leq L_b\leq U_b=\max(Z_b,Z'_b)$.

At a threshold $u\in[L_b,U_b)$ the active list is the finite set of $j\geq1$ with $G_b(j)+h_{je_2}>u$. Use increasing $j$ as the list order. The list and the quantities $L_b,U_b$ are fixed by $\mathcal E,\mathcal G$. The signed difference of the indicators that the two maxima exceed $u$ is $X$ from (RS4). Indeed a site can exceed $u$ only in the copy with the larger value at that site. If both signs are present, both maxima exceed $u$. For the order in (RS4) one can reverse the vertical list because its reversal interchanges the two sign prescriptions in $p_j$, preserving their probabilities by global sign reversal. Equivalently one may cyclically order the perimeter so that the ascending list precedes the horizontal site by using the opposite orientation.

For a given active $j$, the event for $p_j$ is precisely that changing the spliced index from $j-1$ to $j$ changes the indicator of the spliced maximum exceeding $u$, in either direction. Earlier active indices must be low in the first copy, and later ones low in the second. For thresholds below $L_b$ or above $U_b$ the indicators never differ. Integrating over $u$ shows that the coefficient at $j$ in the transport of the maximum difference is $w_{b,j}$. Its contribution is at most the length of the range $[G_b(j)+l_{je_2},G_b(j)+h_{je_2}]$, which proves the individual bound in (RS2). Summing the integral of the bound in (RS4) proves the sum bound there. The finiteness of the union of active lists follows from the convergence to minus infinity. Consequently, for $c=ne_1$,
$$
 \mathbb E[(Z_b-Z'_b)(H_c-H'_c)\mid\mathcal E,\mathcal G]
 = r_c \sum_{j\geq1}w_{b,j} g_{je_2,c}\,.
 \tag{RS5}
$$
All integrations are justified by $U_b$ and $r_c$ in $L^2$ and (RS2).

**Step 6. Reanchoring, proved.** The two copies of the quadrant are independent. The variable $H_c$ is independent of $Z'_b$, and $H'_c$ is independent of $Z_b$. Thus taking expectations in (RS5) gives the first formula of (RS1) for $b=m$, since $H_c=-B(0,c)$. For the second formula translate $ie_1$ to zero separately in each covariance
$$
 \operatorname{Cov}\big(B(-me_1,0), B(ie_1,(i+1)e_1)\big)\qquad(0\leq i<n)\,.
$$
The translated first variable is the difference of the two west increments of lengths $m+i$ and $i$ with common right endpoint zero. Apply the first formula with these two lengths and $n=1$, taking the zero-length covariance to be zero. Summing gives the second formula. The expectations of the absolute series are finite by (RS2), $U_b\in L^2$, $r_c\in L^2$ and finiteness of the sum over $i$.

## Exact remaining bound

Open. The upper bound on either expression on the right of (RS1) by $2A(m+n)^\gamma$ for some fixed $A<\infty$, $0\leq\gamma<1/4$, and all $m,n\geq1$ is missing. In (RS5) the factorization is in the signed expectation, and it does not give the corresponding bound after absolute values. A bound for the conditional-mean covariance at the height in [05, Corollary 2](../../main/results/05-slab/proof.md) follows from exactly this signed bound and (B3). No pointwise lower bound on one-row conditional covariance is used.
