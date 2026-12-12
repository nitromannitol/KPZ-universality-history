# Smooth tests of cocycles in distinct directions

We work under the hypotheses of [Theorem 6](symmetry.md). Thus the vertex weights are independent uniforms on $[0,1]$, the passage value omits the terminal weight, $f(z)=g(z,1-z)$ and $t$ is the smallest maximizer of $f(z)+(z-1/2)^2$. For $0<z<1$ write $B^z$ for the point-to-point limit in direction $(z,1-z)$. A strictly supported label $z$ satisfies
$$
 f(z)+f'(z)(v-z)>f(v)\qquad(v\in[0,1],\ v\ne z)\,.
$$
In particular, $t$ has this property.

Let $A,D$ be disjoint nonempty finite sets of strictly supported labels, fixed independently of the integer $N\geq1$. Form vectors $X=(X_i)_{i=1}^k$ and $Y=(Y_j)_{j=1}^l$. Each $X_i$ has the form $B^z(x,y)+c$ with $z\in A$, $x,y\in[-N,N]^2\cap\mathbb Z^2$ and $c\in\mathbb R$ deterministic. The same convention applies to $Y_j$ with $z\in D$. Start with all cocycles in the same field, and let $Y'$ be an independent copy independent of the original field.

**Theorem 8. Proved at author level.** For every $\epsilon>0$ there is a finite $C_\epsilon$ depending only on $A,D$, the law and $\epsilon$, with the following properties for every $N,k,l$ and all the indicated choices.

* Let $F$ be twice continuously differentiable on $\mathbb R^{k+l}$ with the function and its derivatives of polynomial growth. Assume
$$
 M=\sup_{x,y}\sum_{i=1}^k\sum_{j=1}^l |\partial_{x_i}\partial_{y_j}F(x,y)|<\infty\,.
$$
Then
$$
 |\mathbb E F(X,Y)-\mathbb E F(X,Y')|\leq C_\epsilon M N^\epsilon\,.
 \tag{SH21}
$$
* In particular for $P$ and $Q$ Lipschitz in the maximum norm with constants $L_P,L_Q$,
$$
 |\operatorname{Cov}(P(X),Q(Y))|\leq C_\epsilon L_P L_Q N^\epsilon\,.
 \tag{SH22}
$$
* For an integer $r\geq1$ and $E(x,y)=\max_{1\leq a\leq r}(b_a+p_a\cdot x+q_a\cdot y)$ with deterministic coefficients and $\|p_a\|_1,\|q_a\|_1\leq 1$, one has
$$
 |\mathbb E E(X,Y)-\mathbb E E(X,Y')|
 \leq C_\epsilon N^\epsilon\sqrt{\log(2r)}\,.
 \tag{SH23}
$$

The constants in (SH21) are independent of the growth bounds. In particular the test may be chosen after fixing the box size. The statements concern one expectation or covariance at a time. The labels must be distinct across the two sets. The inputs are the fixed-angle estimates and moments of [Theorem 4, Step 1](occupation.md) and [01, (M1)](../../main/results/01-moments/proof.md), which use the differentiability theorem of [Janjigian, Rassoul-Agha and Seppäläinen, version 1](https://arxiv.org/pdf/2611.33433v1).

## Proof

**Step 1. Simultaneous bound on intersections. Proved.** For any coupling of two fields with the stated marginals let $J_N$ be the maximum of
$$
 \#(\pi_x^z\cap (\pi_y^w)')
$$
over all starts in the box, $z\in A$ and $w\in D$. Here $\pi_x^z$ is the recovering path from $x$ in the first field and $(\pi_y^w)'$ is in the second. Then
$$
 \mathbb E J_N\leq C_\epsilon N^\epsilon\,.
 \tag{SH24}
$$
Indeed take $0<\epsilon<1$ and $\eta=\min_{z\in A,w\in D}|z-w|/8>0$. At level $h$ the predicted horizontal coordinate from $x$ for label $z$ is $x_1+z(h-x_1-x_2)$, within $N$ of $zh$. Thus a common site at $h\geq C_0 N$ for sufficiently large $C_0$ requires some angular deviation at least $\eta$ from a start, as each duration is at most $h+2N$. By [Theorem 4, Step 1](occupation.md) and the union bound over starts and labels, the expected number of levels in this range admitting any intersection is at most $C_B N^2\sum_{h\geq C_0N}h^{-B}$ for every $B>1$. This is bounded for $B\geq3$.

Below that level, every possible common site is in a box of diameter $O_{C_0}(N)$. If two intersections of the same pair are separated by at least $N^\epsilon$ levels, the two paths starting at the first common site have equal displacement at that duration. One of them violates the angular estimate with aperture $\eta$. This uses uniqueness of the recovering path from each site and holds simultaneously at all sites, by countability. A union bound over the $O(N^2)$ possible first sites, the $O(N)$ durations and the labels gives probability at most $C_B N^{3-\epsilon B}$. Outside this event, the maximum number of common sites for one pair in the lower range is at most $1+N^\epsilon$, and on it the number is at most $C_0N+2N+1$. Choose $B>4/\epsilon$. This proves (SH24), also giving the claim for larger $\epsilon$.

**Step 2. Interpolation on a finite set. Proved.** Represent each uniform as $\Phi(G_b)$, where $G_b$ is a standard normal and $\Phi$ its distribution function. In a second field use $\Phi(G'_b)$. Take a finite set $S$ of sites. Pairs of normals at different sites are independent. At $b\in S$ take correlation $\rho\in[0,1]$ in a centered bivariate normal with unit variances, and at $b\notin S$ take independent normals. Write $\mathbb E_\rho$ for this expectation. By [Lemma 7, Step 1](symmetry.md) each coordinate $X_i$ is Lipschitz in any one $G_b$ for almost every exterior, with derivative
$$
 \partial_{G_b}X_i
 =\Phi'(G_b)\big(\mathbf 1_{\{b\in\pi_x^z\}}-\mathbf 1_{\{b\in\pi_y^z\}}\big)
$$
almost everywhere if the two starts for that coordinate are $x,y$. The same holds for $Y_j$ in the second field.

For $0<\rho<1$, differentiating the bivariate density gives the identity
$$
 \frac{d}{d\rho}\mathbb E_\rho F(X,Y)=
 \sum_{b\in S}\mathbb E_\rho
 \sum_{i,j}\partial_{x_i}\partial_{y_j}F(X,Y)\,
            (\partial_{G_b}X_i)(\partial_{G_b'}Y_j)\,.
 \tag{SH25}
$$
Here $Y$ denotes evaluation in the second field. To justify the calculation choose a level above the box and $S$, and use the finite maxima representation in [Lemma 7, Step 1](symmetry.md) for every coordinate. Conditional on the two exterior fields off $S$, these are Lipschitz functions of the finite vectors. Their absolute values are bounded by random quantities depending only on the exteriors, with all moments. Indeed the level is fixed for each $S$ and any boundary cocycle here is bounded by a finite sum of nearest-neighbor absolute increments. For a single pair at arguments $v,w$ its Gaussian density $p_\rho$ satisfies $\partial_\rho p_\rho=\partial_v\partial_w p_\rho$ by direct differentiation. The density and these derivatives have integrable Gaussian bounds locally uniformly in $\rho\in(0,1)$. Differentiate the finite product and integrate by parts once in each of $v,w$. Since the two arguments enter different coordinates of the two fields, separate absolute continuity and the chain rule give (SH25) without differentiating either path indicator. The moment bounds justify averaging over exteriors. Continuity at both endpoints follows from the finite Lipschitz versions by coupling $G'_b=\rho G_b+\sqrt{1-\rho^2}H_b$ in $S$ with independent standard normals $H_b$.

The absolute sum in (SH25) is bounded in expectation by $4 M\mathbb E_\rho J_N$. In fact at a fixed pair of fields, fix $i,j$, sum the product of the derivative magnitudes over $b$, and use the four possible path intersections and $\Phi'\leq1$. The factor $|\partial_{x_i}\partial_{y_j}F(X,Y)|$ is independent of the summation index $b$ in this operation. Sum in $i,j$ and then use (SH24). Thus the change from $\rho=0$ to $\rho=1$ is bounded by $C_\epsilon M N^\epsilon$ uniformly in $S$.

**Step 3. Passage to the full pair of fields and consequences. Proved.** Exhaust the sites by increasing finite $S$. At $\rho=1$ couple the second field to the first by copying the coordinates in $S$ from it and using a fixed independent field outside. Each coordinate of $Y$ then converges in probability to its value in the first field. Indeed approximate it in $L^2$ by a function of finitely many coordinates, using its measurability in the weights and square integrability. The approximation error has the same law in each marginal. The moments and polynomial growth imply uniform integrability of $F(X,Y)$, so Step 2 yields (SH21).

For (SH22), smooth $P,Q$ by convolution with compactly supported probability densities of radii tending to zero. Their maximum-norm Lipschitz constants do not increase, so their gradients have $\ell^1$ norm bounded by those constants. Apply (SH21) to their product and pass to the limit in $L^2$ for each factor. For (SH23) replace the maximum by
$$
 F_\theta=\theta\log\sum_a\exp((b_a+p_a\cdot x+q_a\cdot y)/\theta)\,,\qquad\theta>0\,.
$$
The error is between zero and $\theta\log r$. With $\pi_a$ the normalized exponential weights and bars denoting their averages, the mixed derivative matrix is
$$
 \theta^{-1}\left(\sum_a\pi_a p_a q_a^{\mathsf T}
                    -\bar p\,\bar q^{\mathsf T}\right)\,.
$$
The sum of absolute entries is at most $2/\theta$. Apply (SH21) with exponent $2\epsilon$ and take $\theta=N^\epsilon/\sqrt{\log(2r)}$.

## The one-sided estimate in this form

**Corollary 9. Proved at author level.** For fixed strictly supported $u<t<s$, take $N=m+n$, $L_z=B^z(-m e_1,0)$ and $R_z=B^z(0,n e_1)$. Write $[x]^+=\max(x,0)$ and $[x]^-=[-x]^+$. Then for each $\epsilon>0$,
$$
 \left|\operatorname{Cov}\big([L_t-L_u]^-,[R_t-R_s]^+\big)+C(m,n)\right|
 \leq C_\epsilon N^\epsilon\,.
$$
Moreover, let $P$ and $Q$ be maximum-norm Lipschitz functions with constants at most one. Apply $P$ to centered $t$-cocycles and $Q$ to centered $u,s$-cocycles, with all endpoints fixed in the box. Then
$$
 |\operatorname{Cov}(P,Q)|\leq C_\epsilon N^\epsilon\,.
 \tag{SH26}
$$
This follows by ordering and [Theorem 1, (SH1)](proof.md) for the first claim, and by (SH22) for the second. Equation (SH26) also holds for Lipschitz functions of the vectors of predictors from [05, (B3)](../../main/results/05-slab/proof.md). Take horizontal sums with endpoints in the box, with predictor computed using all rows at least $T$ for the same deterministic $T\geq1$ at all labels.

**Proof for predictors. Proved.** Let the high rows be common and resample independently the low rows for each of the two directions. Each predictor is a conditional average over its own low rows. As a function of a high Gaussian $G_b$, its derivative is the conditional average of the corresponding derivative in Step 2. Indeed each one-site Lipschitz bound is uniform, and integration of the one-variable derivative and conditional Fubini justify this assertion for almost every value. In (SH25) interpolate the high rows only. After taking the absolute value, condition on the high rows in both fields, and express each product of derivative magnitudes as bounded by a conditional expectation of the two corresponding absolute derivatives using independent low fields. The sum in $b$ for each $i,j$ is then bounded by four times the conditional mean of $J_N$ for those two fields. Summing in $i,j$ uses the same deterministic $M$, and (SH24) applies to the fields with the independently resampled low rows. For a finite interpolated set the conditional versions in the high variables remain separately Lipschitz. They have all needed moments by conditional Jensen and oscillation at most $|S|$ in those coordinates. Passage to all high rows is as in Step 3. This proves (SH21) for the two vectors of predictors, and hence (SH26) by smoothing.

## Scope

The correlation interpolation exploits separation of the path labels. At the common middle label $t$ the aperture in (SH24) is zero and this proof does not give the desired lower bound on $C(m,n)$. Ordered propagation in [07](../../main/results/07-variation/proof.md) and the averaged correction of [08](../../main/results/08-sign/proof.md) give no conditional association between the left and right predictors at $t$.
