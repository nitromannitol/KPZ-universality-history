# The full profile under correlated changes of weights

Use the selected independent uniform model and notation of [the coalescence estimate](power.md). Put
$$
 S_j=B(0,je_1)-\mu_1 j\quad (j\geq0),\qquad
 \mathcal X_n=(S_j/\sqrt n)_{0\leq j\leq n}\,.
$$
Obtain the uniform weights as $\omega_z=\Phi(G_z)$ with $G_z$ independent standard normals and $\Phi$ their distribution function. Write $G'$ for an independent copy and
$$
 G^{[r]}=rG+\sqrt{1-r^2}\,G',\qquad
 \mathcal X_n^{[r]}=\mathcal X_n(\Phi(G^{[r]})),\qquad 0\leq r<1\,.
$$
We use the sup norm on vectors.

**Theorem 6. Author proof conditional on a linear upper bound.** Suppose $v(n)\leq C_0 n$ for all positive integers $n$. There exist $c>0$, $C<\infty$ depending only on $C_0$, the law and direction such that for all $n\geq2$, $0\leq r<1$ and real one-Lipschitz functions $F,H$ on $\mathbb R^{n+1}$,
$$
 \left|\operatorname{Cov}(F(\mathcal X_n),H(\mathcal X_n^{[r]}))\right|
 \leq C\log^2(2n)\,n^{-c(1-r)}\,. \tag{DN1}
$$
If both functions are bounded by one in absolute value, the factor $\log^2(2n)$ may be omitted. The same omission applies to one-Lipschitz functions of the last coordinate alone. These estimates apply also to Lipschitz tests of the linearly interpolated paths in uniform distance. In particular every subsequential path limit in the continuous topology has independent copies as the joint limit in these two fields at a fixed $r<1$.

The inputs are the conditional estimate (DP3) at $\beta=1$, the fixed-aperture and derivative identities in [09, (L1) and (L8)–(L9)](../../results/09-labels/proof.md) and [01, (M1)](../../results/01-moments/proof.md). The proof controls absolute values of the derivatives in the two fields at a small fixed correlation. The strict power larger than $1/2$ in (DP3) is what allows summation over all rows. We give the probabilistic inequalities used for this calculation.

## Proof

**Step 1. Two Gaussian inequalities, proved.** For $0<r<1$, $p=1+r$ and measurable real functions $g,h$ in product-law $L^p$,
$$
 |\mathbb E[g(G)h(G^{[r]})]|\leq\|g\|_p\|h\|_p\,. \tag{DN2}
$$
Indeed consider first a single pair of fair signs with correlation $r$. For $1<p<2$,
$$
 (a^2+(p-1)b^2)^{1/2}
 \leq ((|a+b|^p+|a-b|^p)/2)^{1/p}.
$$
For $a\ne0$ the squared right side as a function of $b$ has second derivative at least $2(p-1)$ except possibly at $b=\pm a$, and its first derivative is continuous. To compute this, write $D=\mathbb E|a+b\epsilon|^p$ for a fair sign $\epsilon$. The second derivative of $D^{2/p}$ is at least $2(p-1)D^{2/p-1}\mathbb E|a+b\epsilon|^{p-2}$ since the other term is nonnegative. Jensen's inequality for the negative power $(p-2)/p$ gives the asserted bound. The value at zero and symmetry in $b$ prove the display, with $a=0$ immediate. Thus for two affine functions of the signs the inequality (DN2) follows by Cauchy–Schwarz on the two coefficients, weighting the second by $\sqrt r$. Every one-sign function is affine. Condition on all but one pair in a finite product and use this inequality, then apply induction to the conditional $p$-norms of the two functions. This proves the same bound on all finite products.

Approximate a finite number of independent correlated Gaussian pairs by standardized sums of independent copies of the corresponding sign pairs, using the finite-dimensional central limit theorem. This proves (DN2) for bounded continuous cylinder tests. Approximation in $L^p$ and Fatou for nonnegative tests, followed by taking absolute values, prove it in the stated generality.

For a real centered $U(G)\in L^2$ set $k_U(r)=\mathbb E[U(G)U(G^{[r]})]$. There are nonnegative $c_j$ with
$$
 k_U(r)=\sum_{j\geq1} c_j r^j,\qquad
 \sum_{j\geq1} c_j=\mathbb E U^2\,.
 \tag{DN3}
$$
For completeness the polynomials given by the coefficients of $e^{s x-s^2/2}$ are orthogonal across unequal degrees for a standard Gaussian. Between two Gaussians of correlation $r$ their same-degree product expectation at degree $j$ is $r^j/j!$, by comparing coefficients of $e^{r s t}$ in the two-variable expectation. The polynomials are complete. In a finite product a function orthogonal to all polynomials defines, after multiplying by Gaussian measure, a finite signed measure with entire Laplace transform by Cauchy–Schwarz. Its Taylor coefficients vanish, so its Fourier transform vanishes and the measure is zero. Density of cylinder functions extends completeness to countably many coordinates. Expanding $U$ in the corresponding products now gives (DN3) with $c_j$ the squared norm at total degree $j$. In particular for $0<r_0\leq r\leq1$ and $\lambda=\log r/\log r_0$,
$$
 k_U(r)\leq k_U(r_0)^\lambda k_U(1)^{1-\lambda} \tag{DN4}
$$
by Hölder. Also for any other centered $V$ the absolute mixed expectation at correlation $r$ is at most $\sqrt{k_U(r)k_V(r)}$ by Cauchy–Schwarz on the coefficients.

**Step 2. The sites visited in one row, proved under the variance hypothesis.** Choose $1/2<a<1$ so that $p_j\leq C(j+1)^{-a'}$ for some $a'>a$ by (DP3). For $i=0,\ldots,n$ and $h\geq0$ write $J_i(h)$ for the set of sites visited on row $h$ by the recovering ray from $ie_1$, and $L_i(h)=|J_i(h)|$. Let $M(h)=\max_{i\leq n} L_i(h)$. We have
$$
 \mathbb E M(h)\leq C\log^6(2n(h+1))\,.
 \tag{DN5}
$$
We record the details of the bounds on these run lengths. For one ray the first entrance displacement $K_h$ has probability at most $C_B x^{-B}$ to exceed $x\geq C(h+1)$ for any $B>0$ by (L1) of 09 at step $\lfloor x\rfloor$. A run of length $l$ from the entrance needs $l-1$ consecutive horizontal steps. By (M1) at each deterministic starting site this has probability at most $C e^{-c l^{1/6}}$ with enlarged constants. Taking a union over the possible first columns up to displacement $C(h+1)+l^2$ and bounding the remaining tail proves
$$
 P(L_i(h)\geq l)\leq C(h+1+l^2)e^{-c l^{1/6}}+
 C_B(h+1+l^2)^{-B}\quad(l\geq1).
$$
For (DN5) one may increase the displacement cutoff here to $C n(h+1)+l^2$ before summing over $n+1$ rays, and sum the bound above a large constant times $\log^6(2n(h+1))$. It also follows from the single-ray estimate that for any $B>0$, at threshold $u=C_B'\log^6(2(h+1))$ one has $\mathbb E[L_i(h)\mathbf1_{\{L_i(h)>u\}}]\leq C_B(h+1)^{-B}$.

For $z=(x,h)$ let $A_z$ be the event that membership of $z$ in $J_i(h)$ is not constant as $0\leq i\leq n$ varies. We claim
$$
 \sup_{x\in\mathbb Z}P(A_{(x,h)})\leq C(h+1)^{-a},\qquad
 \sum_{x\in\mathbb Z} P(A_{(x,h)})\leq C n(h+1)^{-a}\,. \tag{DN6}
$$
For the first bound, a visit to $z$ requires a first entrance from some start on row zero at a column in $[x-\lceil u\rceil,x]$, or $\lceil u\rceil$ consecutive right steps from $(x-\lceil u\rceil,h)$. For $h\geq2$ the probability of a first entrance from some start at a specified column is at most $p_{h-1}$ by [the horizontal counting identity (DA9)](windows.md). Use (M1) for the long run, increasing the constant in $u$. The difference between $a'$ and $a$ absorbs the logarithms. For the second bound each site with nonconstant membership belongs to a symmetric difference for some adjacent pair of starts. That pair has identical visits when the first entrance columns agree. The chance that they differ is at most $p_{h-1}$ by the same counting identity. The size of the symmetric difference is at most the sum of their two run lengths. Cut each at $u$ and use the single-ray tail estimate for the excess. This proves both bounds, using the trivial probability and finite run moments for rows zero and one.

**Step 3. Sums of gradient norms, proved under the variance hypothesis.** We first take $F$ smooth. At every point the sum of the absolute values of its derivatives is at most one by the Lipschitz bound. Write $U=F(\mathcal X_n)-\mathbb E F(\mathcal X_n)$. Thus for each $z=(x,h)$ with $h\geq0$, by (L8) of 09,
$$
 \sqrt n\,|\partial_{G_z} U|\leq D_z,\qquad
 D_z=\sum_{i=0}^n |\partial_i F(\mathcal X_n)|
   \left|\mathbf1_{\{z\in J_0(h)\}}-\mathbf1_{\{z\in J_i(h)\}}\right|
 \leq \mathbf1_{A_z}\,.
$$
In fact the other factor on the right before taking this bound is the standard normal density at $G_z$, at most one. Lower rows do not enter. We have $\sum_x D_{(x,h)}\leq2M(h)$, while (DN6) gives a separate bound after expectation. Consequently for $1<p<2$
$$
 \begin{aligned}
 \sum_x\|\partial_{G_{(x,h)}}U\|_p^2
 &\leq \frac1n\sum_x(\mathbb E D_{(x,h)})^{2/p}\\
 &\leq \frac{C}{n}(h+1)^{-a(2/p-1)}
        \min\big\{\log^6(2n(h+1)),n(h+1)^{-a}\big\}\,.
 \end{aligned}\tag{DN7}
$$
Choose $p=1+r_0$ with $0<r_0<2a-1$. Summing over $h\geq0$ and splitting at $n^{1/a}$ shows
$$
 \sum_z\|\partial_{G_z}U\|_p^2\leq
 C\log^6(2n)n^{1/a-2/p}\leq C'n^{-\delta}
 \tag{DN8}
$$
for a fixed $\delta>0$. Indeed the power in the first sum is $a(2/p-1)<1$ and that in the second is $2a/p>1$.

Project $U$ onto any finite set of Gaussian coordinates. Its projected derivatives in those coordinates are the conditional expectations of the corresponding derivatives, as the one-coordinate slices have a uniform Lipschitz bound by the finite path calculation in (L8)–(L9) of 09. Interpolate two such projections in Gaussian correlation from zero to $r_0$ by (L9). The absolute expectation of each product of derivatives at intermediate correlation $r\leq r_0$ is at most $\|\partial_{G_z}U\|_p^2$ by (DN2), conditional Jensen and $1+r\leq p$. The finite sum is bounded by (DN8). Exhausting the coordinates, the projections converge in second norm. Hence
$$
 k_U(r_0)\leq C n^{-\delta}\,.
 \tag{DN9}
$$
Non-smooth one-Lipschitz tests follow by ordinary convolution with smooth compactly supported probability kernels shrinking to the origin, which preserve this Lipschitz bound and converge uniformly for each fixed $n$.

**Step 4. Higher correlations, proved under the variance hypothesis.** The assumption $v(j)\leq C_0 j$ gives
$$
 \mathbb E\max_{i\leq n}|S_i|^2\leq C n\log^2(2n)\,.
$$
Indeed round $n$ up to a power of two. Each prefix is a union of at most one aligned dyadic block at each scale. At any one scale the squared maximum of the absolute block sums is at most the sum of their squares, of expectation at most $2 C_0 n$ by stationarity. Sum the norms over the scales. Thus $k_U(1)\leq C\log^2(2n)$ by comparison with $F(0)$. For bounded tests or tests of the single endpoint this last bound is a constant. Since $\log r/\log r_0\geq(1-r)/|\log r_0|$ for $r\geq r_0$, (DN4), (DN9) and monotonicity in (DN3) prove (DN1) for the same test in both fields. The last part of Step 1 proves the mixed version.

Linear interpolation is an isometry into the continuous paths with the uniform norm. For a subsequence with weakly convergent interpolated paths, both marginals in the two fields are tight with this limit, hence so are the joint laws. The factorization in (DN1) for bounded Lipschitz tests determines the independent joint limit. This proves Theorem 6.

## Consequences and scope

**Corollary 7. Author proof conditional on the same bound.** For fixed $c_7>0$ sufficiently small, the squared norm of the projection of $S_n/\sqrt n$ onto Gaussian polynomials in the weights' normal coordinates of degrees at most $c_7\log n$ is $O(n^{-c_8})$ for some $c_8>0$. Indeed take $F$ to be the final coordinate. By (DN3) and (DN9), for $k\leq c_7\log n$ the coefficients of degree at most $k$ sum to at most $r_0^{-k} C n^{-\delta}$, proving the assertion when $c_7|\log r_0|<\delta$.

The covariance in (DN1) is between profiles in two correlated fields. The gain vanishes at correlation one, so it does not bound the requested covariance of adjacent blocks in the same field. It neither supplies the linear variance bound nor identifies any weak limit.

