# The finite comparison for a stochastic heat kernel

Let $p_t(z)=(2\pi t)^{-1/2}\exp(-z^2/(2t))$. Let $L$ be the independently scattered centered noise
$$
 L(ds\,dx)=\beta W(ds\,dx)+\int_{(0,\infty)}z\,\widetilde\Pi(ds\,dx\,dz),\qquad
 v=\beta^2+\int z^2\nu(dz)<\infty\,,
$$
with independent Gaussian white noise $W$ and compensated Poisson noise of intensity $ds\,dx\,\nu(dz)$. Define $Q_{s,t}(x,y)$ for deterministic $s<t$ by the time-ordered series with term of degree $k\geq0$
$$
 \int_{s<t_1<\cdots<t_k<t}
 \prod_{j=0}^k p_{t_{j+1}-t_j}(x_{j+1}-x_j)\,
 \prod_{j=1}^k L(dt_j\,dx_j)\,,
 \tag{HK1}
$$
where $(t_0,x_0)=(s,x)$ and $(t_{k+1},x_{k+1})=(t,y)$. The integral is iterated in increasing order of time. This is the mild Itô heat kernel for multiplicative noise.

**Theorem 3, proved.** At each fixed pair of time faces and each finite set of deterministic entrance and exit points the matrix $Q$ is in the weak closure in [Theorem 1](proposal.md). Its entries are strictly positive and every ordered minor of size two is nonnegative almost surely. The kernel composes by spatial integration at a deterministic intermediate time and its restrictions to disjoint open time intervals are independent. For $q>0$,
$$
 \mathbb E[(Q_{s,t}(x,y)/p_{t-s}(y-x))^{-q}]
 \leq C(q,v)\exp(C(q,v)(t-s))\,.
 \tag{HK2}
$$
These statements hold simultaneously on every prescribed countable list. Thus targeting $K=\tau\log Q$ for $\tau>0$ gives the two conditional probability comparisons of (DC3) without a cost for the fineness of the approximation between time faces. A quantitative spatial coupling is given below. This does not establish the scaling limit.

**Proof of existence and composition, proved.** Put $t-s=T$. Orthogonality in the last noise integrals and iteration of the isometry give zero covariance between distinct degrees. Since $p_r^2=(2\sqrt{\pi r})^{-1}p_{r/2}$, the second moment of degree $k$ divided by $p_T(y-x)^2$ equals
$$
 (v/2)^k\frac{\sqrt\pi\, T^{k/2}}{\Gamma((k+1)/2)}\,.
 \tag{HK3}
$$
This follows by integrating the Gaussian convolutions in space and then integrating the powers of the $k+1$ time gaps on their simplex. The sum converges. Splitting the ordered times at an intermediate deterministic time and using heat convolution proves composition in $L^2$. Indeed the two factors use independent noise, and their $L^2$ norms are bounded by constants at the given durations times their heat kernels. This justifies the spatial integral and the limit of partial sums by Minkowski's inequality. Jointly measurable versions follow by simple-function approximation in the stochastic integrals, also in the spatial variables on compact sets. Adding a common velocity times time to both endpoints and shearing the noise preserves the law of $Q/p$, by the Gaussian bridge density in (HK1).

## Independent rows and an approximation

**Construction, proved.** Let $\delta=T/N$, $h=\delta^{3/4}$, and use the spatial grid $jh$, $j\in\mathbb Z$. At times $s+i\delta$, $1\leq i<N$, attach independent multipliers $D_{ij}$ at those grid points. For the cell of times $(s+(i-1)\delta,s+i\delta]$ and space $[jh-h/2,jh+h/2)$ write $X_{ij}=L(\mathrm{cell})/h$. Let $D_{ij}$ be the terminal value of the stochastic exponential of this cell martingale, started from one. Equivalently solve $D=1+\int D_-\,dX$ on the cell. Picard iteration and the isometry give
$$
 \mathbb E D=1,\qquad \mathbb E(D-1)^2=e^{v\delta/h}-1,\qquad
 \mathbb E[(D-1)X]=v\delta/h\,.
$$
The multiplier is nonnegative. For jumps truncated below a positive size this follows from the ordinary Gaussian exponential, the compensating drift and the factors $1+z/h$ at jumps. Removing the truncation gives the same assertion by the isometry and the integral equation.

Multiply the ordinary heat matrices from entrance to first grid, between consecutive grids and from last grid to exit. Include $h D_{ij}$ once per intermediate visit. These positive products have independent random diagonal factors and deterministic remaining factors. Restricting the grid to finite boxes gives finite products increasing to these values. The heat matrices have nonnegative ordered minors of size two by completing squares, and this property passes through products by expanding the minors in pairs of columns.

**Convergence, proved.** Expand each product in $D_{ij}-1$. For prescribed $k$ active layers, the coefficient at prescribed grid sites is $h^k$ times the product of the $k+1$ heat convolutions through the inactive grids. Each such convolution differs from its exact counterpart by a relative error at most $o(1)$ uniformly over all positions, with this error still $o(1)$ for the product of the $k+1$ pieces. In fact eliminate intermediate sites one at a time by the Gaussian bridge formula. Every eliminated density has variance $a\geq\delta/2$, so
$$
 \left|h\sum_j p_a(jh-b)-1\right|
 \leq 2\sum_{r\geq1}e^{-2\pi^2 a r^2/h^2}\,.
$$
This is the Fourier series of the periodized Gaussian. The right side times $N$ tends to zero. The same argument works for halved variances.

For clarity, if the $k+1$ gaps are $d_j\delta$ with positive integers $d_j$ summing to $N$, then
$$
 \delta^k\sum_{\sum d_j=N}\prod_{j=0}^k (d_j\delta)^{-1/2}
 \leq \frac{(k+1)^{3/2}}{\sqrt T}
       \frac{\pi^{k/2}T^{k/2}}{\Gamma(1+k/2)}\,.
 \tag{HK4}
$$
Remove a largest gap using its lower bound $T/(k+1)$ and bound the remaining decreasing functions by the integral over the simplex of total at most $T$. There are at most $k+1$ choices of the removed gap. For fixed $k$, if one gap is at most $\epsilon<T/(k+1)$, then the same integral costs $O_{k,T}(\sqrt\epsilon)$.

First replace the centered multipliers by $X_{ij}$. The degree $k$ term now integrates a step function against the ordered noise in (HK1). Its coefficient tends pointwise to the coefficient there off coincident times. Squaring, using the halved-variance convolution estimate and (HK4), gives convergence of the squared norms for fixed $k$ by Riemann sums away from small gaps and the displayed small-gap bound. Pointwise convergence and convergence of squared norms imply convergence in $L^2$ here, for instance by applying dominated convergence to the minimum of the squared coefficients. The same bound times $C(v)^k$ is summable in $k$ at fixed $T$. Restoring $D-1$ multiplies the variance at each degree by $((e^{v\delta/h}-1)/(v\delta/h))^k$, tending to one for fixed $k$ and bounded by $2^k$ for large $N$. The covariance with the replaced term equals the original $X$ variance by independence of cells and the displayed mixed moment. For $v=0$ all positive degrees vanish. Thus the joint convergence in $L^2$ holds on finite lists. This proves nonnegativity and the claimed weak closure, also for the ordered minors by closedness.

## Inverse moments

**Proof of (HK2), proved.** For fixed endpoints set $R=Q_{s,t}(x,y)/p_T(y-x)$ and $M_a=\mathbb E(R\mid\mathcal F_a)$ for $s\leq a\leq t$, where $\mathcal F_a$ reveals noise through $a$. This nonnegative square integrable martingale starts at one. It has no downward jumps. Indeed its integral representation from (HK1) has predictable integrand
$$
 Q_{s,a}(x,z)p_{t-a}(y-z)/p_T(y-x)\geq0
$$
against the noise at $(a,z)$. Use the predictable version given by the ordered series. The sign holds almost everywhere by the preceding positivity result and Fubini, and hence at the sampled jumps by compensation. Equivalently one may approximate the integrand by nonnegative predictable simple functions in the isometry norm and apply the martingale maximal inequality.

For every deterministic $a<t$, composition writes $R$ as an integral of future normalized kernels with nonnegative $\mathcal F_a$-measurable weights summing to $M_a$. By (HK3), conditional Jensen gives
$$
 \mathbb E[(R-M_a)^2\mid\mathcal F_a]\leq C(v)\sqrt T M_a^2\qquad(0<T\leq1)\,.
$$
This holds at stopping times by rounding up to dyadic times, right continuity and the integrable square of the martingale supremum. After the first hit of a level $2^{-k}$, the conditional probability of hitting $2^{-k-1}$ before or at the end is at most $4C(v)\sqrt T$ by the maximal inequality for the squared displacement. Levels can be taken as first passages below a threshold, with the value at passage fixed by absence of downward jumps. Thus $\mathbb P(R<2^{-k})\leq(4C(v)\sqrt T)^k$. Taking $T$ small enough for $2^q4C(v)\sqrt T\leq1/2$ bounds the inverse $q$th moment uniformly. For larger durations compose on equal pieces of this maximum length or shorter. The normalized product is integrated under the deterministic Brownian bridge density of the cuts. Jensen and independence multiply the inverse moment bounds. This proves (HK2) and strict positivity at the given endpoints.

## Separation of translated searches

**A coupling bound, proved.** Couple two copies of the noise to agree on the strip about the straight line joining the endpoints, of radius $R_0>0$, and use independent noise elsewhere. Denote the second kernel by $\widetilde Q$. Then
$$
 \mathbb E|Q-\widetilde Q|\leq4p_T(y-x)\exp(-2R_0^2/T)\,.
 \tag{HK5}
$$
Indeed in the lattice approximation the sums staying within radius $r<R_0$ use only common cells for sufficiently fine mesh. The mean of each discarded sum divided by $p_T$ is the mass of the exit event for the discretized Brownian bridge. By the convolution estimate its total mass is $1+o(1)$. Its finite-dimensional distributions converge by that estimate and Riemann sums. Here are details of tightness. For two intermediate steps $i<i+j$, summing out the other positions bounds their joint mass by twice $h^2$ times the continuous two-time density at those positions. This density is the product of the earlier bridge density and a conditional normal density at the later time. The latter variance is at most $j\delta$ and at least $\delta/2$, and its mean is the linear interpolation from the earlier value towards the prescribed endpoint. For a normal density $p_a(z-b)$ of variance $a\geq\delta/2$, the sum of $h(z-b)^4p_a(z-b)$ over grid points is at most $Ca^2$ by comparison with $C a^2 p_{2a}(z-b)$ and periodization. Subtract the line joining the prescribed endpoints. The discrepancy of the interpolated mean from the earlier centered position is a fraction $j/(N-i)$ of that position, whose fourth moment is at most $C((N-i)\delta)^2$. Consequently every centered increment over $j$ steps has fourth moment at most $C(j\delta)^2$, including at an endpoint by the one-time bound. Linear interpolation and the continuity criterion give tightness. Brownian bridge reflection bounds the limiting upper exit probability by $2e^{-2r^2/T}$. Pass to the limit in the two discarded means and then increase $r$ to $R_0$.

For $b>0$, $A>0$, $q>0$, (HK2), (HK5) and Markov's inequality give
$$
 \mathbb P\{|\log Q-\log\widetilde Q|>b\}
 \leq 2C(q,v)e^{C(q,v)T-qA}
 +4e^{A-2R_0^2/T}/(1-e^{-b})\,.
$$
For a finite list of endpoints apply a union bound. To couple two searches on disjoint unions of such strips, paste their two independent noises on their respective strips into the common noise and fill the complement independently. Each comparison still has the same bound. A score error at most $\tau b$ costs at most $2\tau b$ in integrated levels per maximum comparison at fixed price. This verifies a finite separation bound, for example at large ballistic separations. It need not tend to zero on a subballistic scale. A better estimate is needed there.

**A topology obstruction, proved.** Let $\beta=0$ and let $\nu$ be a nonzero finite measure supported in $[a,b]$ with $0<a<b<\infty$. Write $c=\int z\nu(dz)$. For each Poisson atom $(u,w,z)$ in the interval, the positive single-atom term gives
$$
 Q_{s,t}(x,y)\geq e^{-c(t-s)}z p_{u-s}(w-x)p_{t-u}(y-w)\,.
$$
Indeed multiplying the mild equation by $e^{c(t-s)}$ removes the compensating drift and iteration gives a sum of nonnegative terms. This inequality holds simultaneously for rational endpoints by countability. Along rational $(t,y)$ with $t\downarrow u$ and $|y-w|<\sqrt{t-u}$ the right side diverges, for any fixed earlier rational start. Thus bounded marks can still give a raw log kernel unbounded on compact sets of positive elapsed time. On a rescaled endpoint rectangle of positive area the expected atom count grows as $N^{5/3}$. No convergence of these raw fields locally uniformly to a finite continuous limit is possible. Sampling, smoothing or a different topology remains open here.
