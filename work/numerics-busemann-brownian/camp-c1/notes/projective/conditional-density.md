# Conditional densities of a block sum under a one-mean hypothesis

Use the selected uniform model under (WC1) of [the entropy calculation](entropy.md). We use [Lemma 45](hidden.md) and its inputs. The longer geometric coding argument of Theorem 49 is not needed. All statements here are conditional author claims.

## Theorem 51. A uniform smoothing estimate

Let $X_n=n^{-\alpha} B^c((-n,0),0)$ and $\mathcal H=\sigma(I_i:i\ge0)$. The conditional law of $X_n$ given $\mathcal H$ has a density $p_n$. Uniformly in $n$, for every finite $q\ge1$ and $0<\gamma<1$,
$$
 \mathbb E\int_{\mathbb R}|p_n(x)|^q dx\le C_q,\qquad
 \mathbb E\int_{\mathbb R}|p_n(x+u)-p_n(x)|\,dx\le C_\gamma |u|^\gamma .
 \tag{D51.1}
$$
In particular for every $q<\infty$,
$$
 \mathbb E\big[\operatorname{Var}(X_n\mid\mathcal H)^{-q}\big]\le C_q
 \quad (q>0),\qquad
 \mathsf I(X_n;\mathcal H)\le C.
 \tag{D51.2}
$$
Thus a fixed proportion of the variance remains when the entire adjacent ray is observed.

**Step 1. The immediate density.** Conditional on all weights except $\omega_{(-n,0)}$, the variable $X_n$ is uniform on a translated interval of length $n^{-\alpha}$. This is because the starting weight is additive and that site is inaccessible from zero. The observed ray also avoids it. Hence $p_n$ exists with $\|p_n\|_\infty\le n^\alpha$ and total variation in $x$ at most $2 n^\alpha$, by mixing these interval densities.

**Step 2. A strip avoiding the observed paths.** Use a parameter $b\ge b_0$ with $b\le c n^\delta$, where $b_0$ is sufficiently large, $\delta>0$ sufficiently small and $c>0$ fixed. Put $T=m_*(\lceil n/b\rceil)$ as in [the anchor construction](anchors.md), $W=w_T\asymp n/b$ and $A=A_T\asymp (n/b)^\alpha$. In particular $T\ge c_1 n/b$ since $w_T\le C T$. Leave unobserved only the uniform weights in
$$
 \mathcal D=\{(x,r):0\le r<T,\ |x+n-\rho r|\le n/4\}.
$$
Let $E$ be the event that every recovering path of the observed right ray, including its start zero, avoids this strip through first entrance on row $T$. The event has probability at least $1-C_s b^{-s}$ for every $s>0$. Indeed by planarity it suffices that the path from zero stays within $n/2$ of its line of slope $\rho$ and then use (PF16). The recovering path from $(-n,0)$ stays inside its strip through the top, including the endpoint in the same spatial window on row $T$, with the same probability bound.

On $E$, the observed ray and the values
$$
 V(y)=B^c((y,T),0),\qquad |y+n-\rho T|\le n/4 ,
$$
are determined by the exterior weights. To see this use the maximum to the top with each height relative to $(\lfloor\rho T\rfloor,T)$, restricting paths from right starts to avoid $\mathcal D$. On $E$ every restricted maximum equals the actual value. Given the exterior, $E$ restricts the interior to a convex decreasing set up to null sets. Indeed all paths using interior sites must give scores at most the corresponding exterior maxima, affine upper bounds on nonnegative sums of the remaining weights. All terminal differences use only upper weights. Ties are null in the original product law. One can use the countable family of constraints simultaneously.

Define a good exterior event on $E$ by $\max_y|V(y)|\le b^2 n^\alpha$. The loss in probability is at most $C_s b^{-s}$ for every $s>0$, by (PF16) at the reference site and (PF3) on a horizontal interval of radius $2n$ about that reference. Similarly $\mathbb P(|X_n|>b^2)\le C_s b^{-s}$ at every $s$.

**Step 3. Smooth approximating densities.** On $E$ with the good exterior, use instead of $X_n$ the scaled maximum $Z/n^\alpha$, where $Z$ is the maximum of centered scores in the strip from $(-n,0)$ to the permitted terminals $y$, plus $V(y)$. For all sufficiently large $n$ such paths exist, for instance by following the rounded line to each successive row, since the row increments of the line are bounded. At smaller lengths one may use Step 1. Under the conditional law given the exterior and $E$, Lemma 45 applies with $R=C b$ and $F=C b^2 n^\alpha/A\le C' b^{2+\alpha}$, enlarged to at least one. Its length requirement holds by $T\ge c_1 n/b$ after reducing $\delta$ and $c$ as necessary.

The conditional density of the scaled maximum restricted to $[-b^2,b^2]$ has sup norm and total variation bounded by $C b^C$. In fact in the proof of Lemma 45 the derivative of the log cumulative distribution is nonnegative, nonincreasing and bounded on the unscaled interval in question by $C b^C/A$. Multiply by the cumulative distribution, which is nondecreasing and at most one, to get the same bound up to constants for the sup norm and variation of the density there. Truncating the interval adds at most the two boundary values to the variation. Scaling multiplies these bounds by $n^\alpha$, and $n^\alpha/A\le C b^\alpha$.

Take the joint subprobability law of this restricted scaled maximum and the observed ray on $E$ with good exterior. With respect to Lebesgue measure times the original ray law, let its density be $p_{n,b}$. This density can be formed by conditional mixing of the preceding exterior densities with total mixing mass at most one at almost every ray. Indeed the observed ray is fixed given the exterior on $E$, and the ray marginal of the subprobability is dominated by the original ray law. Consequently
$$
 \|p_{n,b}\|_\infty+\operatorname{Var}_x(p_{n,b})\le C b^C
 \quad\text{for almost every ray},\qquad
 \mathbb E\int |p_{n,b}(x)-p_n(x)|\,dx\le C_s b^{-s}
 \tag{D51.3}
$$
for every $s>0$. Here $\operatorname{Var}_x$ denotes total variation as a function of $x$, not statistical variance. For the second bound couple on the original weights. Outside the exceptional events of Step 2 the restricted maximum is exact and within the truncation limits.

**Step 4. Interpolation.** Take successive dyadic $b\ge b_0$ up to $c n^\delta$. Their differences in (D51.3) have norms in $L^q(dx\otimes d\mathbb P)$ summable uniformly, by interpolation of the first norm and sup norm with $s$ arbitrarily large. The same holds for the final difference from $p_n$, using $n^\alpha$ for the immediate sup norm and $n\le C b^{1/\delta}$ at the last dyadic. If the set of scales is empty there are only boundedly many $n$. This yields the first part of (D51.1). For $0<|u|<1$ take $b$ of order $|u|^{-\theta}$ for a sufficiently small fixed $\theta>0$. If in range, (D51.3) bounds the mean shift difference by $C b^C |u|+C_s b^{-s}$. If above the range, use Step 1 and $n\le C |u|^{-\theta/\delta}$. Choose $\theta$ small enough for both exponents of $|u|$ to be at least $\gamma$, and then $s$ large enough. Bounded $|u|$ away from zero or above one only needs the total masses. This proves the second part.

**Step 5. Consequences.** Write $V=\operatorname{Var}(X_n\mid\mathcal H)$. Chebyshev's inequality puts at least $3/4$ of the conditional mass in an interval of length $4\sqrt V$. Cauchy–Schwarz gives $V^{-1/2}\le C\int p_n^2$. Jensen under density $p_n$ bounds $(\int p_n^2)^r$ by $\int p_n^{1+r}$ for $r\ge1$. This proves the inverse moments. The differential entropy of $X_n$ is bounded above by comparison with a fixed Gaussian since its second moment is bounded by (PF3). The conditional differential entropy is bounded below by $-\mathbb E\int p_n^2$ since $\log t\le t$. Its positive and negative contributions are finite by the same moment and density bounds. Their difference gives the mutual information estimate. $\square$

## First gap

The bounds show substantial fresh variation in the block even given the entire observation. They do not show that the conditional mean is smaller in norm than the natural scale $n^\alpha$ by a power or by a summable sequence on dyadic scales.

## Theorem 52. Finite-dimensional total variation

Fix $k\ge1$ and $0<c<C<\infty$. Take integer sites $-C n\le i_1<\cdots<i_k<0$ with all gaps, including $-i_k$, at least $c n$. Put
$$
 Z_n=n^{-\alpha}\big(B^c((i_j,0),0)\big)_{j=1}^k.
$$
Under (WC1), its conditional density $p_n$ given $\mathcal H$ satisfies both estimates of (D51.1) on $\mathbb R^k$, with constants also depending on $k,c,C$. Thus $\mathsf I(Z_n;\mathcal H)$ is bounded uniformly. The *unconditional* densities form a relatively compact set in $L^1(\mathbb R^k)$. Every weakly convergent subsequence converges in total variation and its differential entropies converge. These assertions persist under invertible fixed linear maps, in particular for consecutive block sums at these mesh points.

**Step 1. Fresh uniforms.** Hold all weights fixed except the $k$ fresh starting weights. The unscaled centered heights $y_j$ satisfy $y_j=W_{i_j}+g_j(y_{j+1},\ldots,y_k)$ where $g_j$ is one-Lipschitz for the sup norm and depends on the fixed weights. Indeed a path from $(i_j,0)$ can be stopped either on first entrance into row one or at the next designated site on row zero, whichever comes first. Domination and recovery give the maximum formula for $g_j$ after omitting $W_{i_j}$. Use row-one values relative to zero, which avoid all these negative starting sites. The observed right ray is also fixed. The conditional density in unscaled heights is one on a region of volume one cut out by these successive unit intervals. Thus in scaled heights the density given the ray is bounded by $n^{k\alpha}$.

For a translation of the unscaled vector by $v$, the lost part of the region has volume at most $4 k\|v\|_\infty$. In fact a point leaves the region only if some $W_{i_j}$ lies within $2\|v\|_\infty$ of an endpoint. The resulting bound for the lost part is $4 k\|v\|_\infty$, and the gained part has the same volume. Thus the $L^1$ change of density is at most $8 k\|v\|_\infty$. In scaled variables use $v=n^\alpha u$ and mix over the fixed weights, as in Theorem 51.

**Step 2. Independent sites before conditioning.** Choose $d=\lfloor c n\rfloor$ for large $n$. Use $T=m_*(\lceil d/b\rceil)$ and the disjoint strips
$$
 \mathcal D_j=\{(x,r):0\le r<T,\ |x-i_j-\rho r|\le d/4\}.
$$
With only the weights of these strips unobserved, take $E$ that all paths of the observed right ray avoid their union. On $E$ the upper terminal heights in all strips relative to zero and the right observations are fixed by the exterior. The joint conditional law in the strips given the exterior and $E$ is uniform on a convex decreasing set, by the argument of Step 2 of Theorem 51. After fixing the coordinates of all but one strip it is therefore uniform on a convex decreasing set in the last strip for almost every such fixing. Exceptional events of failure of $E$, failure of any path from $i_j$ to stay within its own strip, or absolute centered top or tested heights larger than $b^2 n^\alpha$ still have probability $C_s b^{-s}$ for every $s$, using the same proof and a finite union bound.

Use the restricted centered maximum for each of the $k$ starts, and on the good exterior with $E$ restrict their scaled values to the cube $[-b^2,b^2]^k$. Before this last restriction the maximum in one strip uses only that strip and the fixed exterior. Conditional on the coordinates of every other strip, its scaled density truncated to $[-b^2,b^2]$ has sup norm and total variation at most $C b^C$ by Step 3 of Theorem 51. Hence the joint subprobability density on this cube is bounded by $(C b^C)^k$. Indeed testing successively on rectangles removes one factor at a time by conditioning on the other strips. The result for Borel sets follows by domination on rectangles. For a translation in one coordinate the $L^1$ change of this joint density is at most $C b^C$ times the absolute translation. Condition on the other strips and apply the scalar total variation bound, then integrate. Add the bounds for the $k$ successive coordinate translations.

Mix over exteriors given the observed ray. This produces the analogues of (D51.3) for the sup norm, the first-norm translation estimate, and the approximation error. Apply Step 4 of Theorem 51 with $n^{k\alpha}$ and $8 k n^\alpha\|u\|_\infty$ in the immediate bounds. This proves (D51.1) in the asserted form. Bounded information follows as before, using the second moment bound on $\|Z_n\|$ from (PF3).

**Step 3. Compactness and entropy.** The ordinary densities obey the same bounds by averaging. They have uniformly small mass outside large balls by (PF3). On a fixed box, replacing a density by its averages over finitely many equal subcubes of side length $h$ has first-norm error at most $C_k$ times the largest first-norm shift error through distance $\sqrt{k}h$, by integrating the differences over pairs of points of each subcube. Extend by zero outside the box. First taking a large box and then a small $h$ proves total boundedness by bounded finite-dimensional approximation. Strong limits are densities, so all strong limit points on a weakly converging subsequence agree with its weak limit.

For entropy, $p\log p$ for the ordinary densities $p$ is uniformly integrable on compact sets by the bounds in all finite powers. Its positive part outside a ball has uniformly small integral by $p\log^+p\le p^2$ and Cauchy–Schwarz using the tail mass and the third integral. The negative part on $e^{-|x|}\le p<1$ is bounded by $|x|p$, with small tail integral by the second moment. On $p<e^{-|x|}$ outside the unit ball it is bounded by $|x|e^{-|x|}$. These bounds extend to a limiting density by almost everywhere subsequential convergence. Hence the entropies converge. An invertible linear change preserves total variation distances and adds a fixed log absolute determinant to the differential entropies. $\square$

**Consequence.** In the setting of [23, (FT1)](../../results/23-tests/proof.md), use (WC1) at $\alpha=1/2$ as obtained there. At any fixed finite mesh of distinct observations of increments, if the target functional limit holds, the resulting vector converges to its Brownian law in total variation. For a future block sum scaled by $\sqrt N$ the $L^2$ norm of its conditional mean given any fixed finite list of similarly scaled preceding block sums at that mesh then tends to zero. Indeed the supremum of its pairing with bounded tests of absolute value at most one tends to zero by clipping the block sum at a large constant, using the variation limit and uniform integrability. This gives the first norm of the predictor, and its fourth norm is bounded by (PF3), giving the second norm. This conclusion concerns a fixed finite list and does not handle the entire neighboring block of (D44.1).
