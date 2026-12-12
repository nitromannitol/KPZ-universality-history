# Integration by parts for a profile observed on a half-line

Use the selected model and signed antidiagonal gaps $Z_i$ of [Theorem 6](antidiagonal.md). Let $t=t_*$, $K_{s,r}(i)$ be the arrival column on level $r\geq s$ of the recovering path from $p_s(i)=(i,s-i)$, and put $K_r(i)=K_{0,r}(i)$. The maps are nondecreasing with $i\leq K_{s,r}(i)\leq i+r-s$. For powers of two $r\geq8$ set
$$
 \delta_r=\frac{1+\max_{1\leq h\leq2r}\mathbb E|K_h(0)-t h|}{r},\qquad
 H_\theta(n)=1+\sum_{\substack{8\leq r\leq 2(n+8)\\ r\text{ dyadic}}}\delta_r^\theta
 \quad(0<\theta<1,\ n\geq0).\tag{S1}
$$
By [09, (L1)](../../results/09-labels/proof.md), $\delta_r\to0$ and $H_\theta(n)=o(\log(2+n))$. This uses only a fixed aperture at a time. All tests $F$ below are continuously differentiable functions of finitely many gaps with bounded derivatives.

## Theorem 19. A conditional density bound

Author claim using [Theorem 7](scores.md), the author claims of [01](../../results/01-moments/proof.md), and 09. Put $B_b=[b+\lfloor8t\rfloor-8,b+\lfloor8t\rfloor]\cap\mathbb Z$, $X_b=\sum_{i\in B_b} Z_i$. For $n\geq8$ put
$$
 \mathcal O_{b,n}=\sigma(Z_i:i\geq b-n,\ i\notin B_b),\qquad
 \mathcal E_{b,n}=\sigma(Z_i:i\geq b-n,\ i\ne b).
$$
For each $0<\theta<1$ and $1<p<2$, with constants independent of $n,b$,
$$
 \begin{aligned}
 \mathbb E\big[\operatorname{Var}(X_b\mid\mathcal O_{b,n})^{-1}\big]
     &\leq C_\theta H_\theta(n),\\
 \mathbb E\left[\left(\mathbb E[|Z_b-\mathbb E[Z_b\mid\mathcal E_{b,n}]|^{p/(p-1)}
              \mid\mathcal E_{b,n}]\right)^{-(p-1)}\right]
     &\leq C_{p,\theta} H_\theta(n)^{p/2}.
 \end{aligned}\tag{S2}
$$
In both cases the conditional law has an absolutely continuous density almost surely. More precisely there is a conditional score $d$ for that law $\lambda$ with
$$
 \int f'(s)\,\lambda(ds)=\int d(s) f(s)\,\lambda(ds)
 \quad (f\in C_c^1(\mathbb R)),\tag{S3}
$$
whose expected squared norm in $L^2(\lambda)$ for the block, or expected $p$th power of its $L^p(\lambda)$ norm for the single gap, is at most the corresponding right side of (S2).

If $\sum_r\delta_r^\theta<\infty$ for some $0<\theta<1$, all these conclusions hold also when all other gaps on the full line are observed, with a finite bound independent of $b$. One sufficient condition for this summability is
$$
 v_A(n)\leq C n^\beta\quad(n\geq1),\qquad \beta<2.\tag{S4}
$$
The full-line conclusions are conditional. The sublogarithmic bound for a half-line is unconditional at the cited scope.

### Step 1. Scores on disjoint dyadic bands, proved

For integers $a,r$ define $g_{r,a}(k)=\mathbf1_{\{k\leq a\}}$ and
$$
 L_r(a)=\max\{i:K_r(i)\leq a\}.
$$
The height perturbation $g_{r,a}$ at level $r$ induces a gap perturbation at level zero equal to the indicator of $i=L_r(a)$. Indeed the height at column $i$ is perturbed by $g_{r,a}(K_r(i))$ to first order, and subtracting the same formula for $i+1$ gives the assertion. The argument only uses the finite set of paths in a test and uniqueness of each parent. Linear growth or boundedness of the tests with the stated derivative bounds is sufficient.

Fix dyadic $r\geq8$ and integers $a,a'$ with $|a'-a|\leq 6r$. In the band of levels $r/2,\ldots,r-1$, use the auxiliary graph and derivatives (D5) to (D9) of [Theorem 7](scores.md) for strip height $m=r/2$, translating the bottom level to $r/2$. Denote the derivative in (D6) by $\Lambda_{x,y}$ at a site $x$ and a parent $y$, and the chosen parent by $p(x)$. The mark families may be chosen independently between bands. The terminal tag at level $r$ is
$$
 d_j=g_{r,a}(j)-g_{2r,a'}(K_{r,2r}(j)).
$$
These tags have finite support, since the displacement is at most $r$, and depend only on levels at least $r$. Set
$$
 D_r(a,a')=-\sum_{r/2\leq s<r}\sum_{i\in\mathbb Z}
 d_{K_{s,r}(i)}\Lambda_{x,p(x)},\qquad x=(s,i)
 \quad\text{in level and column coordinates}.\tag{S5}
$$
As in Theorem 7, conditioning on all levels at least $r$ makes the terminal profile fixed and independent of the fresh band, with adjacent values distinct almost surely.

Equation (D10) gives
$$
 \mathbb E[D_r(a,a') F(Z)]=
 \mathbb E\big[\partial_{L_r(a)} F(Z)-\partial_{L_{2r}(a')} F(Z)\big].\tag{S6}
$$
For clarity, apply the one-coordinate integration of (D10) directly to $F(Z)$ with the lower layers fixed. At each site in the band its own tag and parent are independent of its own weight. The chain rule from the bottom to that site uses the indicators of the visits of the paths from the finitely many tested heights. This follows from almost sure absence of ties in the entire finite construction, and all required coordinate restrictions are Lipschitz for the test by the derivative bounds. Averaging the marks and summing along each path makes the potential differences on the band telescope to one. The tag is constant along that portion of the path. Taking the differences at successive starts gives (S6). The score is centered given all weights at levels at least $r$ and the other bands' marks. Scores on distinct dyadic bands are thus orthogonal.

### Step 2. Energy of a step mismatch, proved

For $a_r=b+\lfloor t r\rfloor$,
$$
 \mathbb E D_r(a_r,a_{2r})^2\leq C_\theta\delta_r^\theta,\qquad
 \mathbb E D_r(a,a')^2\leq C_\theta\quad (|a'-a|\leq6r).\tag{S7}
$$
Indeed for a fixed layer $s$ in (S5) let
$$
 \ell=\big|K_{s,2r}(0)-K_{s,r}(0)-(a'-a)\big|\leq7r.
$$
The second inequality uses that the first displacement from level $r$ to $2r$ lies between 0 and $r$. The total expected squared summands on this layer equal
$$
 \mathbb E\big[\ell\,|\Lambda_{(s,0),p(s,0)}|^2\big].\tag{S8}
$$
To see this, translate each site back to column zero. For fixed displacements, the two step thresholds on its original column differ by $\ell$ places, and all derivative factors have the same joint law with these displacements after translation. Sum over all columns. In the standard case $a=a_r,a'=a_{2r}$,
$$
 \mathbb E\ell\leq 2\max_{1\leq h\leq 2r}\mathbb E |K_h(0)-th|+1\leq 2r\delta_r.
$$

For $0<\theta_1<1$, (S8) is at most $C_{\theta_1} r^{-1}\delta_r^{\theta_1}$ in that case. For the estimate split according to whether the forced-open component at $(s,0)$ from Theorem 7 has size less than $r/2$. At size $l<r/2$ the pointwise bound $|\Lambda|\leq Cl/r$ holds by the argument of (D7). Hölder with exponents $1/\theta_1$ and $1/(1-\theta_1)$, $\ell\leq7r$ and the exponential component bound (D5) give the claim there. At size at least $r/2$ use $\ell\leq7r$ and (D7), obtaining $C r^{-1}e^{-cr}$, absorbed since $\delta_r\geq1/r$. Without the standard choice of thresholds (D7) gives $C/r$ directly. Thus the sum of squared norms over all sites is at most $C_{\theta_1}\delta_r^{\theta_1}$ or $C$ respectively.

For each offset $(s'-s,i'-i)$ with $s'\geq s$ write $L=s'-s+|i'-i|$. At $L\geq8$ the summand based at the second site with derivative truncated at radius $\lfloor L/4\rfloor$ as in (D8) is independent of the first site's weight conditional on all other weights and marks. In particular its product with the first summand has expectation zero. This uses that the second site's parent and its tag depend only on strictly higher levels. By (D8) and the translation count of (S8), the squared truncation errors on any one layer sum to at most $C r^{-1}e^{-cL}$. Thus, for this offset, Cauchy–Schwarz over the sites and probability bounds the sum of absolute covariances by $C e^{-c'L}$. The same estimate with a larger constant works for bounded $L$. For every offset, Cauchy–Schwarz and the total squared norms also give $C_{\theta_1}\delta_r^{\theta_1}$ for the standard thresholds. Choose $\theta_1>\theta$ and interpolate the two bounds by taking powers $\theta/\theta_1$ and $1-\theta/\theta_1$, respectively, on the small total bound and the exponentially decaying bound. The result is summable over offsets with total at most $C_\theta\delta_r^\theta$. The other ordering follows by symmetry. This proves (S7).

### Step 3. A score for a short interval, proved

Let $R$ be the least power of two at least $2(n+8)$. Use (S5) for dyadic $8\leq r<R$ with the standard thresholds $a_r,a_{2r}$ except at the last step, where the terminal threshold is changed from $a_R$ to $b-n-1$. Its difference from $a_{R/2}$ is at most $6(R/2)$. The resulting sum $D^{\rm int}_{b,n}$ satisfies
$$
 \begin{aligned}
 \mathbb E|D^{\rm int}_{b,n}|^2&\leq C_\theta H_\theta(n),\\
 \mathbb E[D^{\rm int}_{b,n} F(Z)]&=\mathbb E[\partial_{L_8(a_8)} F(Z)]
 \end{aligned}\tag{S9}
$$
for every test supported on $i\geq b-n$. Indeed (S7) and orthogonality give the first inequality. The deterministic last seam has preimage strictly less than $b-n$ by the nonnegative displacement, so (S6) telescopes to the second line. Also $L_8(a_8)\in B_b$ deterministically. If $H_\theta(\infty)<\infty$, the infinite sum with the standard thresholds converges in $L^2$. Its identity in (S9) holds for every finite test on the full line. To justify the vanishing terminal term one may use the coalescence of neighboring recovering paths, but it is not needed here. Indeed for each test on the full line take bounded scores from (S9) with $n\to\infty$ and extract a weakly convergent subsequence. The weak limit satisfies the second identity in (S9) for all finite tests, since each is eventually supported on the observed half-line. For the infinite sum itself the same argument works because the changed last summand is centered on levels tending to infinity and depends only on those levels and fresh marks there. Such centered bounded-in-norm variables converge weakly to zero by cylinder approximation. In either argument we obtain a bounded second norm on the full line.

### Step 4. The initial band and a single-gap derivative, proved

We give a score $D_b^{\rm init}$ with $\|D_b^{\rm init}\|_p\leq C_p$ for every $1<p<2$ and
$$
 \mathbb E[D_b^{\rm init} F(Z)]
 =\mathbb E[\partial_b F(Z)-\partial_{L_8(a_8)} F(Z)].\tag{S10}
$$
The argument modifies the auxiliary graph of Theorem 7 for the fixed band of levels 0 through 7, with level 8 as terminal boundary. Prescribe $t_{0,i}=\mathbf1_{\{i\leq b\}}$ and $t_{8,i}=\mathbf1_{\{i\leq a_8\}}$. Use the same open decisions and marks. At level 7 include only the edge to the chosen parent, even on the open decision. The choices on this last layer are fixed given all levels at least 8, so the graph rule does not depend on any other weight of the band. The degree and component bounds of (D5) remain valid.

On a component touching no prescribed boundary site set its potential equal to the average of $\mathbf1_{\{i\leq b+\lfloor ts\rfloor\}}$ over its vertices $(s,i)$. On one touching only sites prescribed one common value, use that value. Otherwise give open edges length $\min(W_x,1-W_x)$ at their lower site $x$, write $D_0(v),D_1(v)$ for the distances to boundary sites prescribed zero and one respectively, and use $D_0(v)/(D_0(v)+D_1(v))$. A path connecting opposite values must use edges with at least two distinct lower sites. In fact opposite bottom sites are distinct and require an edge each, opposite terminal sites require different lower sites by deleting the unchosen edges, and reaching from bottom to top uses all eight levels.

As in (D6), for an edge based at $x$ use the velocity obtained by averaging the potential difference between its endpoints over the mark at $x$ alone, conditional on the weights and the other marks. Write $\Lambda_{x,y}$ for its derivative in $W_x$. With the decision at $x$ forced open, if the component meets opposite values, let $D$ be the minimum distance between such sites. Almost surely $D$ stays positive when $W_x$ alone varies, since the graph is finite in that component, each connecting path uses two distinct lower sites and all the other weights in the band are interior. Thus the velocity is absolutely continuous in this coordinate and zero at both endpoints exactly as in (D6). The absolute derivative is bounded by $C(1+1/D)$ in the two-value case, since each boundary distance is Lipschitz with constant at most two in the length at $x$. In the other cases use $C$.

Conditional on the open decisions with $x$ forced open and on the terminal field, the band weights are independent and have uniformly bounded densities, as in Theorem 7. For a forced component of size $l$, having $D\leq u$ requires two different lower sites there with lengths at most $u$. A union bound costs at most $\min(1,C l^2 u^2)$, giving conditional $p$th moment of $1/D$ at most $C_p l^p$ for $p<2$. In addition the derivative vanishes if the whole forced component is at columns less than $b-8$ or greater than $b+8$, since the forced-closed subcomponents of the endpoints then have the same constant potential as the forced-open component. Therefore for every admissible parent $y$ of $x=(s,i)$,
$$
 \|\Lambda_{x,y}\|_p\leq C_p e^{-c_p |i-b|}.
$$
This follows from (D5) since a component reaching the seam from far away must have size at least $|i-b|-8$. The same estimate holds for the maximum over the at most two choices.

The sum $D_b^{\rm init}=-\sum_{0\leq s<8}\sum_i\Lambda_{x,p(x)}$ now converges absolutely in $L^p$. The parents are independent of their own weights. Coordinate integration by parts and averaging over all marks leave the expected sum of the potential differences along each tested path. It telescopes from its prescribed bottom value to its prescribed terminal value. Taking successive differences gives (S10). The infinite sum against each test is justified by the $L^p$ bounds and finite moments of the gaps, and the derivatives involve only the finite set of sites reachable by the tested starts.

### Step 5. Conditional densities, proved

For the interval use $D=D^{\rm int}_{b,n}$ and $X=X_b$, and condition on $\mathcal O_{b,n}$. For the single gap use $D=D^{\rm int}_{b,n}+D_b^{\rm init}$ and $X=Z_b$, and condition on $\mathcal E_{b,n}$. Write $\mathcal A$ for the conditioning sigma algebra. By (S9) to (S10) and $L_8(a_8)\in B_b$, multiplying a bounded $C^1$ test of $X$ with bounded derivative by a bounded smooth cylinder test on $\mathcal A$ gives
$$
 \mathbb E[D f(X)\mid\mathcal A]=\mathbb E[f'(X)\mid\mathcal A].
$$
Cylinder tests suffice by the monotone class theorem and approximation. The same argument holds for all other gaps under the summability hypothesis. Conditional expectation of $D$ given $X,\mathcal A$ supplies the score in (S3), with the stated bounds by Jensen. These identities can be taken simultaneously for all compactly supported $C^1$ tests using a countable dense set in the function and derivative norms on each fixed compact interval.

For almost every conditioning value the distributional derivative of $\lambda$ thus equals the finite signed measure $-d\lambda$. An antiderivative of this measure, such as its cumulative function, is locally integrable. Subtracting it as a distribution from $\lambda$ leaves a distribution of derivative zero, hence a constant. This last fact follows by testing against smooth functions of integral zero, all of which have compactly supported smooth primitives. Therefore $\lambda$ has a density. Its weak derivative now equals the integrable function given by minus the density times the score, proving absolute continuity of the density. Applying the conditional identity to $f(s)=1$ and to $f(s)=s$ by truncation, using the moment bounds of 01 and Hölder, gives
$$
 \mathbb E[D\mid\mathcal A]=0,\qquad
 \mathbb E[D(X-\mathbb E[X\mid\mathcal A])\mid\mathcal A]=1.
$$
Conditional Cauchy–Schwarz or Hölder proves (S2).

### Step 6. A sufficient variance bound, proved under (S4)

Choose $\max(1,\beta)<\beta'<2$. As in [Theorem 6](antidiagonal.md), a dyadic decomposition using the second moments in (S4) yields
$$
 \left\|\max_{|i|\leq h}|A_0(0,i)|\right\|_2\leq C_{\beta'} h^{\beta'/2}.
$$
Indeed the norm of the largest aligned dyadic increment at length $l$ is at most $C(h/l)^{1/2}l^{\beta'/2}$, whose sum is dominated by the largest scales. On (A5) of that theorem, compare the stationary maximizing endpoint $K_h(0)$ against the anchor $\lfloor th\rfloor$. The quadratic deficit (M2) gives
$$
 |K_h(0)-th|^2/h\leq C\sqrt{h\log(2h)}
 +\max_{|j-\lfloor th\rfloor|\leq h}|A_h(j,\lfloor th\rfloor)|.
$$
The expectation of the maximum is at most $C_{\beta'} h^{\beta'/2}$ by the preceding estimate and stationarity. On the exceptional event use $|K_h(0)-th|\leq h$ and probability at most $Ch^{-12}$. Thus $\mathbb E|K_h(0)-th|\leq C h^{1/2+\beta'/4}$ and $\delta_r\leq C r^{-(2-\beta')/4}$. This proves the summability. $\square$

## Gap for natural prediction

The scores here differentiate the law of a fixed interval or gap. Their derivative identity annihilates functions of the other observed coordinates. It supplies a lower bound on the conditional error for that block. It does not control the variation of the conditional mean of a growing sum with the right ray. The missing estimate in [Theorem 6, (A2)](antidiagonal.md) remains open.
