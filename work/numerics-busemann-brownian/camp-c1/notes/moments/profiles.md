# A simultaneous comparison of two horizontal profiles with independent ones

Use the uniform model at the two labels $t,s$ of [Lemma 20](forest.md), now on one common field. Let
$$
 X_i=B_t(i e_1,0),\qquad Y_j=B_s(j e_1,0)\qquad (|i|,|j|\leq N).
$$

**Theorem 21.** Author proof pending the lead's check. For each $N\geq2$ there is a coupling of $(X,Y)$ with $(\widetilde X,\widetilde Y)$ having the original separate profile laws and independent of one another, such that for every $\epsilon>0$,
$$
 \left\|\max_{|i|\leq N}
  \max\{|X_i-\widetilde X_i|,|Y_i-\widetilde Y_i|\}\right\|_2
 \le C_{s,t,\epsilon}N^{1/6+\epsilon}.
 \tag{MP37}
$$
If the horizontal variances at either label are at most a constant times the length, the exponent $1/6$ can be replaced by $1/7$, with constants also depending on that bound. Independence here concerns the two new profiles. No independence of increments of a single profile is asserted.

The proof uses the Gaussian interpolation of [09, Theorem 2](../../results/09-labels/proof.md), the number of visits to the other label's family of paths in [Lemma 20](forest.md), and an ordinary differential equation as in [Theorem 18, Step 5](transport.md). The row of the matrix in the interpolation is a sum of indicators of intervals of starting indices. Adding a small independent noise on each dyadic interval converts the mixed second derivative into a first derivative whose cost depends on the number of visited sites.

## Proof

**Step 1. A matrix of intersections, author proof.** Label the profiles so that the variance bound when available is at $s$. Let $\gamma=2/3$ or $4/7$ as in Lemma 20. Take independent fields $g,g'$ of standard normal variables and their distribution function $\Phi$ with density $\phi$. For a finite set of sites $\Lambda$ and $0\leq\theta\leq1$ set
$$
 g_z^\theta=\theta g_z+\sqrt{1-\theta^2}g'_z\quad(z\in\Lambda),\qquad
 g_z^\theta=g'_z\quad(z\notin\Lambda).
$$
Use $X=X(\Phi(g))$ and $Y^\theta=Y(\Phi(g^\theta))$ with the transforms taken sitewise. In (MP21) use the respective fields to write $U_{iz}$ for the weight derivative of $X_i$ and $V_{jz}$ for that of $Y^\theta_j$. Define
$$
 M_{ij}=\sum_{z\in\Lambda}\phi(g_z)\phi(g_z^\theta)U_{iz}V_{jz}.
$$
For bounded $C^2$ tests $f$ with bounded first and second derivatives,
$$
 \frac{d}{d\theta}\mathbb E f(X,Y^\theta)
   =\mathbb E\sum_{i,j}M_{ij}\partial_{x_i}\partial_{y_j}f(X,Y^\theta)
 \qquad(0<\theta<1).
 \tag{MP38}
$$
Indeed, condition on all coordinates outside $\Lambda$. Inside use the joint normal density of $(g,g^\theta)$, whose derivative in $\theta$ is the sum of its mixed second derivatives in the matching coordinates. This follows by differentiating the product of the bivariate densities. Integrate by parts in the two groups separately. For fixed exterior data almost surely the cocycle coordinates are Lipschitz in the indicated finite set by the finite antidiagonal representation used in (MP21). Thus the first differentiation in each group uses only the almost everywhere chain rule. The mixed derivative holds in the weak sense by successive integration, since each vector depends on only one group. Equivalently the derivatives can be taken on individual one-dimensional slices in each group. Gaussian tails and bounded derivatives justify the integrations and differentiation on compact subintervals of $0<\theta<1$.

**Step 2. Dyadic intervals, author proof.** Pad the index interval $[-N,N]$ at the right to a power of two and write $\mathcal I$ for all the intervals in its binary subdivision, including singletons and the full interval. There is a measurable choice of numbers $c_{iI}$ such that
$$
 M_{ij}=\sum_{I\ni j}c_{iI},\qquad
 \max_i\sum_{I\in\mathcal I} c_{iI}^2\le C\log(2N) C_N L_N,
 \tag{MP39}
$$
where $C_N,L_N$ refer to the two fields of Step 1. For each $z$ the indices $j$ where the path from $j e_1$ visits $z$ form an interval by ordering and coalescence. Indeed at any level where the two outer paths can both have reached $z$, all intervening starts have also begun and their positions lie between those of the two outer paths. Thus $V_{jz}$ is the indicator of an interval minus a constant indicator for the path from zero. Decompose each nonempty interval and the constant, on $[-N,N]$, into the maximal dyadic subintervals it contains. There are at most two per scale since the parents of maximal intervals must meet an endpoint. Sum the signed coefficients of each dyadic interval with the multipliers in $M_{ij}$. This gives the first identity.

At fixed $i$ there are at most $2 L_N$ contributing sites, since $U_{iz}$ uses two paths. Hence $\sum_I |c_{iI}|\leq C\log(2N)L_N$. At a fixed nonempty contributing interval $I$, take $j\in I$. Every site in its coefficient must be on a path from $j$ or zero at $s$ and on a path from $i$ or zero at $t$. Counting at most twice for the two signs gives $|c_{iI}|\leq 8 C_N$. Multiplying proves the second assertion of (MP39).

**Step 3. A noise for each interval, author proof.** Let $(R_I)_{I\in\mathcal I}$ be independent of the fields and of one another with common density proportional to $\exp(-\sqrt{1+r^2})$ on $\mathbb R$. The negative logarithmic derivative $\psi(r)=r/\sqrt{1+r^2}$ is bounded by one and centered under this density. Put
$$
 Z_j=\sum_{I\ni j}R_I,\qquad
 b_i=\sigma^{-1}\sum_{I\in\mathcal I} c_{iI}\psi(R_I)
$$
for $\sigma>0$. After adding $\sigma Z$ to $Y^\theta$, (MP38) and integration by parts in each $R_I$ give
$$
 \frac d{d\theta}\mathbb E f(X,Y^\theta+\sigma Z)
 =\mathbb E\sum_i b_i\partial_{x_i} f(X,Y^\theta+\sigma Z).
 \tag{MP40}
$$
In fact $\partial_{R_I}$ acts as $\sigma\sum_{j\in I}\partial_{y_j}$ on the listed coordinates, and the coefficients are independent of the noises.

Use $|\cdot|_\infty$ for the vector maximum norm. Exponential tails of the $O(N)$ variables $R_I$ and at most $C\log(2N)$ terms per coordinate give
$$
 \big\||Z|_\infty\big\|_2\le C\log^2(2N).
$$
Conditionally on the weight fields the variables $\psi(R_I)$ are independent centered and bounded by one. Exponential moments of their linear combinations are bounded by those of centered normals of variance the sum of squares of the coefficients, by the one-variable estimate from convexity on $[-1,1]$. A union bound over the $2N+1$ rows and integration of the tail give
$$
 \mathbb E[|b|_\infty^2\mid g,g']
 \le C\sigma^{-2}\log(2N)\max_i\sum_I c_{iI}^2 .
$$
Consequently (MP39) and (MP32) give, uniformly over $\Lambda$ and $0<\theta<1$,
$$
 \big\||b|_\infty\big\|_2\le C_\epsilon \sigma^{-1} N^{\gamma/2+\epsilon}.
 \tag{MP41}
$$

**Step 4. The coupling, author proof.** Formula (MP40) has a bounded velocity $(b,0)$ for fixed $N,\sigma,\Lambda$, with deterministic bound $C\sigma^{-1}|\Lambda|\log(2N)$. On every compact time interval in $0<\theta<1$, smooth the law of $(X,Y^\theta+\sigma Z)$ by adding a small independent Gaussian vector in all its coordinates. As in [Theorem 18, (MP26)–(MP27)](transport.md), evolve its initial law by the vector field given by the smoothed flux divided by the positive smoothed density. The continuity equation follows from (MP40) tested on translates of the Gaussian density. To check smoothness in time here, the joint density of the two finite Gaussian groups in Step 1 and its derivatives are bounded by integrable Gaussian tails times polynomials on compact time intervals. The coefficients in (MP39) can be chosen as fixed measurable functions of those groups and the exterior fields, with no other time dependence. Thus the smoothed flux and density are continuously differentiable in time. Spatial smoothness and boundedness of the velocity follow as in the cited proof. Conditional Jensen and (MP41) show that the resulting coupling costs at most $C_\epsilon\sigma^{-1}N^{\gamma/2+\epsilon}$ in $L^2$ of the maximum change of any coordinate. This calculation also preserves the smoothed $Y$ component during the flow.

Let the smoothing variance decrease to zero and the time endpoints tend to zero and one. The endpoint laws converge by continuity in the finitely many Gaussian coordinates and the Lipschitz property from Step 1. As in Theorem 18, tightness of couplings follows from the two marginal laws, and lower semicontinuity retains the cost bound. Increase $\Lambda$ to the whole lattice, using finite-coordinate approximation for the vector in the second field. The endpoint laws now give on one side the common-weight profiles with noise added to the second and on the other side independent profiles with noise added to the second. In each marginal the added noises have the stated law independently of its two profiles before addition.

Disintegrate each endpoint law to restore its original profiles before adding noise. This costs at most $C\sigma\log^2(2N)$ on each side by Step 3, in the same norm. The total coupling cost is at most
$$
 C_\epsilon\left(\sigma^{-1} N^{\gamma/2+\epsilon}
                 +\sigma\log^2(2N)\right).
$$
Take $\sigma=N^{\gamma/4}$ and absorb the logarithm by $N^\epsilon$. This proves (MP37) and its refinement.
