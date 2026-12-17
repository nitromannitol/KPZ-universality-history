# The variance increment from one inserted vertex

Use departure sums $L(U,Z)$ with source included and terminal omitted. Assume the differentiable shape, the stationary additive field $B$ of mean gradient $(p,q)$ at a fixed interior direction and the almost sure directional limits established in §3 of [the layer proof](02-layers.md) before its use of insertion. In particular the field has finite second moments. The argument below is the variance part of [the two-source insertion in the history manuscript](../../../unified/kpz-unified-short.tex#L3874-L4129).

**Proposition, proved under these assumptions.** For $V(r)=\operatorname{Var}B(0,(r,-r))$ and $r\geq1$,
$$
 V(r+1)-V(r)\geq\mathbb E(\omega-p)_+^2+\mathbb E(\omega-q)_+^2\geq c>0 .
 \tag{INS1}
$$
The lower bound is uniform over the direction. The last inequality follows from $\min(p,q)\leq f(v)\leq1-\delta$ by the low-site count in §3 of the layer proof and the essential supremum one of $\omega$.

**Decoupling the terminal, proved.** For a deterministic target sequence $Z$ tending in the fixed direction, the starting differences converge in first mean. Indeed $D_i(Z)=L(U,Z)-L(U+e_i,Z)$ is nonnegative and nonincreasing along $e_i$ by switching paths. For $l=\lfloor\epsilon |Z|_1\rfloor$,
$$
 \mathbb E D_i(Z)
 \leq l^{-1}\mathbb E[L(U,Z)-L(U,Z-le_i)]
$$
by averaging earlier increments and translation. Uniform convergence of means and then differentiability bound the upper limit by the mean of the almost sure limit. This gives first mean convergence by nonnegativity, and telescoping gives the general case.

Let $M(Z)$ be the maximum from finitely many fixed sources with fixed prices. In the weights $\widehat\omega_x=\omega_{Z-x}$, reversal and the first mean convergence just proved give
$$
 M(Z)-M(Z-e_2)=\widehat B(0,e_2)+\widehat\omega_{e_2}-\widehat\omega_0+o_{L^1}(1).
$$
Indeed each source has this same approximation, so taking the maximum preserves it. The main term has fixed integrable law of mean $q$. Its centered expectation against a uniformly bounded test converging in probability to a variable measurable in the original weights tends to zero. Truncate the main term, replace the test by its limit and approximate both functions in first mean by functions of finitely many weights. The two windows are eventually disjoint.

**Moving one source, proved.** Put $A=0$, $C=(r,-u)$ for $r,u\geq1$, $m=-pr+qu$, $X_{r,u}=-B(A,C)-m$ and $H_{r,u}(s)=\mathbb E(s+X_{r,u})_+$. Write $\Psi(z)=\mathbb E(\omega-z)_+$. We claim
$$
 H_{r,u+1}(s)-H_{r,u}(s)\geq
 \mathbb E[\mathbf1_{\{s+X_{r,u}\leq0\}}\Psi(q-s-X_{r,u})].
 \tag{INS2}
$$

In environment zero price the two sources at $0,\lambda$, where $\lambda=s-m$. Label a reachable site left when the offer from $A$ is at least the other offer and right otherwise. The labels on a layer are decided before exposing its departure weights. At the first layer reached by both sets of paths the two reachable intervals are disjoint with the second beginning at station $r$. Thereafter the right sites form a final interval and their first station stays fixed or increases by one at each step. Only this station can receive competing labels from the two incoming edges.

Construct environment zero from a fresh product environment one. Map each left site to itself and each right site to the site one vertical step below, in direction $-e_2$, and use the weight at the image. This map is injective. A collision would require a left site and a right site one layer later at the same station, excluded by the motion of the boundary. Before both sources are present, the last earlier layer either ends before station $r$ or has only right sites. At each step the indices to reveal are determined by earlier observations, so unused weights remain independent with their original law. This proves the product law on the reachable set.

For a distant common target write $Y=\lambda+L^0(C,Z)-L^0(A,Z)$ and $G=L^0(A,Z)+Y_+$. In environment one let $M$ use $A,C-e_2$ at prices $0,\lambda-q$. On $Y\leq0$ a maximizing path from $A$ stays left and keeps its score. One from $C$ changes once from right to left, since the weak preference for $A$ persists along such a path by continuation. The switch is vertical from the first right site of its layer. In the image insert the missing vertex at the same station between the last shifted and first unshifted sites. Its weight $\omega'$ is fresh since its two possible preimages are respectively right at the earlier site and left at the later one. The choice and the event use only the images through the preceding departure layer, so
$$
 M(Z)-G\geq(\omega'-q+Y)_+\qquad\text{on } Y\leq0 .
$$
On $Y>0$ a maximizing path from $C$ stays right and ends in the image at $Z-e_2$. Thus $M(Z)-G\geq M(Z)-M(Z-e_2)-q$ there.

Take expectations. The two terms from $A$ cancel in mean. For $\mathbb P(s+X_{r,u}=0)=0$, the indicator of $Y>0$ converges in probability in the same coupling to a variable measurable in environment one. The terminal estimate makes its contribution tend to zero. Conditional averaging of $\omega'$ in the other term proves (INS2). Approximate exceptional $s$ from below by continuity of the left side and bounded convergence on the right.

**Integration, proved.** For a centered finite-variance $X$, integrating $\mathbb E(s+X)_+-s_+$ over the real line gives $\mathbb E X^2/2$. Inside the expectation subtract $X\mathbf1_{\{s>0\}}$ to obtain a nonnegative triangle of this area. The integral in (INS2) on the right is $\int_0^\infty\Psi(q+y)\,dy=\mathbb E(\omega-q)_+^2/2$. Reflect the axes and interchange the sources to get the same variance bound for increasing $r$ with $p$ in place of $q$. Add the two bounds along $(r,r),(r,r+1),(r+1,r+1)$.
