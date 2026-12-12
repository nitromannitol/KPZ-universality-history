# An all-length variance lower bound for a bounded law

Let the weights at the vertices of $\mathbb Z^2$ be independent uniform random variables on $[0,1]$. Let $L(x,y)$ omit the final weight, and let $g$ be the associated shape. Write $f(u)=g(u,1-u)$ for $0\leq u\leq1$. Fix $t\in(0,1)$ at which $f$ is differentiable and for which some $\kappa>0$ satisfies
$$
f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)\,.
\tag{V1}
$$
Let $B$ denote the point-to-point Busemann limit in direction $(t,1-t)$, with the sign $B(x,y)=\lim_z[L(x,z)-L(y,z)]$. Set $\mu=\nabla g(t,1-t)$, $S_n=B(0,ne_1)-n\mu_1$ for integers $n\geq0$, and $v(n)=\mathbb E S_n^2$.

**Theorem 1.** Proved, author claim. For every such $t,\kappa$ there is $c(t,\kappa)>0$ such that for all integers $N\geq1$,
$$
v(N)\geq c(t,\kappa)\left(\frac{N}{\log(2N)}\right)^{1/3}\,.
\tag{V2}
$$
This applies to the smallest maximizer of $f(u)+(u-1/2)^2$ with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1 preprint](https://arxiv.org/pdf/2611.33433v1) for differentiability.

**Corollary 2.** Conditional on the adjacent covariance estimate below. For every $t,\kappa$ as in Theorem 1, if some $A\geq0$ and $0\leq\gamma<1/3$ satisfy
$$
\operatorname{Cov}(S_m,S_{m+n}-S_m)\geq-A(m+n)^\gamma
\qquad\text{for all integers }m,n\geq1\,,
\tag{V3}
$$
then $\inf_{n\geq1}v(n)/n>0$.

The definition and moments of the cocycle, and the choice of direction, are in [01-moments, Theorem 1 and Corollary 2](../01-moments/proof.md). We use the mean bound of [R19, Lemma 4.1(1), (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md), checked in [item 3](../../inputs/checks/2026-12-06-power-variance-fix-check.md). The argument follows R19, Lemma 3.1, in comparing row exits and estimating stationary row sums. In R19, Theorem 2(1), the lower bound is for the larger of two variances at different lengths. The one-sided iteration in the corollary is from [R37, Theorem 1](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md), with a proof included here. That report has a partial independent check.

We test the same length $N$ twice. If $v(N)$ is small, then on a high row we can compare a possible exit to another site in its residue class modulo $N$. The comparison uses only sums of whole blocks. Convexity of the deterministic shape deficit gives a gain even if its upper modulus of contact is unknown. This confines the geodesic within a distance of order $N$ from its ray at each of order $T$ specified levels, in probability separately at each level, where $T$ is of order $N^{4/3}(\log N)^{-1/3}$. A test function of the independent weights, linear in the transverse coordinate near that ray, distinguishes the geodesics from $0$ and $Ne_1$ in expectation. The test gives a lower bound of order $T/N$ for $v(N)$.

## Proof of Theorem 1

**Step 1. Comparison in residue classes, proved.** Constants in this proof may depend on $t,\kappa$ only. Write $\rho=t/(1-t)$. Choose $a\in(0,1)$ sufficiently small as specified below, and let
$$
T=\left\lfloor aN^{4/3}(\log(2N))^{-1/3}\right\rfloor\,.
$$
It suffices to work for large $N$ under the assumption $v(N)\leq T/N$. All limits in this proof are uniform over such integers. The ratio $T/N$ tends to infinity.

For integer $m\geq1$ and real $k\geq0$ let
$$
\Delta_m(k)=\mu_1 k+\mu_2 m-g(k,m)\geq \kappa(1-t)^2\frac{(k-\rho m)^2}{k+m}\,.
\tag{V4}
$$
The inequality follows by homogeneity and (V1). The function $\Delta_m$ is convex, nonnegative and zero at $\rho m$. For every integer $k\geq0$ with $d=|k-\rho m|\geq 2N$, let $p=\lfloor d/N\rfloor$ and
$$
k'=k-\operatorname{sgn}(k-\rho m)pN\,.
$$
This lies between $k$ and $\rho m$, at distance less than $N$ from $\rho m$. Convexity gives $\Delta_m(k')\leq\Delta_m(k)/2$.

Consider each integer $m$ in $[(1-t)T/2,2T]$ separately. Write $L_m(k)=L(0,(k,m))$. Uniformly in $m$, with probability tending to one, simultaneously for every such $k$,
$$
L_m(k)-g(k,m)\leq \Delta_m(k)/8,\qquad
g(k',m)-L_m(k')\leq \Delta_m(k)/8\,.
\tag{V5}
$$
Indeed, take $D=4(1+\rho)$. When $k\leq DT$, (V4) gives $\Delta_m(k)\geq c_1 N^2/T$ with $c_1=4\kappa(1-t)^2/(D+2)$, and both passage lengths are at most $(D+2)T$. By [01-moments, (M3)](../01-moments/proof.md), the two deviations in (V5) are bounded by $C_1(D)\sqrt{T\log(2T)}$ except on a set of probability at most $4(2T)^{-4}$ per pair. Choose $a$ small enough that $C_1(D)\sqrt{T\log(2T)}\leq c_1 N^2/(8T)$ for all large $N$. This is possible since $T^3\log(2T)/N^4\leq 2a^3$ for large $N$. Sum over at most $DT+1$ choices of $k$. When $k>DT$ we have $k-\rho m\geq k/2$, so $\Delta_m(k)\geq c_2(k+m)$ with $c_2=\kappa(1-t)^2/9$. Both lengths are at most $k+m$, and (M3) gives a summable error at most $4\exp(-c_3(k+m))$ per pair for all large $N$, since the bias divided by $k+m$ tends uniformly to zero.

Let $X_i^{(m)}=B((i,m),(i+1,m))-\mu_1$ for $i\in\mathbb Z$ and $S^{(m)}(k)=\sum_{i=0}^{k-1}X_i^{(m)}$ for $k\geq0$. If a recovering path from $0$ traverses $(k,m)$, then $B(0,(k,m))=L_m(k)$ while $B(0,(k',m))\geq L_m(k')$. Hence (V5) implies
$$
S^{(m)}(k')-S^{(m)}(k)
\geq [L_m(k')-\mu_1 k'-\mu_2 m]-[L_m(k)-\mu_1 k-\mu_2 m]
\geq\Delta_m(k)/4\,.
\tag{V6}
$$
For $k\leq DT$ the left side has $L^2$ norm at most $p\sqrt{v(N)}$ by stationarity and the triangle inequality. There are at most $2N$ choices at each $p\geq2$. Since $\Delta_m(k)\geq c_1 p^2N^2/(4T)$, the probability of (V6) for some such $k$ is at most
$$
C N\sum_{p\geq2}\frac{p^2 v(N) T^2}{p^4 N^4}
\leq C'\frac{v(N) T^2}{N^3}
\leq C'\frac{T^3}{N^4}=o(1)\,.
\tag{V7}
$$

When $k>DT$ the anchor $k'$ belongs to $[\rho m,\rho m+N)$ and (V6) requires an average of the first $p$ consecutive length-$N$ blocks starting there, with reversed sign, of at least $c_2N/4$. For each of the $N$ possible anchors this has probability at most $16v(N)/(c_2 N)^2$ even after taking the supremum over $p\geq1$. To see this, write $Z_j$ for these centered block sums with reversed sign. Jensen's inequality gives an average of $Z_j^2$ at least $(c_2N/4)^2$. For a stationary nonnegative sequence the probability that some initial average exceeds $\lambda>0$ is at most the mean divided by $\lambda$. For completeness, restrict the lengths to at most $P$, count qualifying starts among $0,\ldots,H-1$, and from the first qualifying start select a witnessing interval, then repeat from the first uncovered qualifying start. The selected intervals are disjoint, cover all qualifying starts and end before $H+P$. Their total length times $\lambda$ is bounded by the sum of the sequence on $[0,H+P)$. Take expectations, divide by $H$ and send first $H$ and then $P$ to infinity. This also proves the bound with weak inequality. Summing over the anchors costs at most $C v(N)/N=o(1)$.

Consequently with probability $1-o(1)$ no recovering path from $0$ visits a vertex $(k,m)$ with $|k-\rho m|\geq2N$. The estimate is uniform for the individual rows in the specified range.


**Step 2. Position on a level and differentiation, proved.** For a vertex $x$ let $P^x_r$ be the vertex $r$ steps along a recovering path from $x$, using a translation-covariant choice in case of ties. Such a path exists by recovery. Almost surely each path reaches every higher row, since [01-moments, (M1)](../01-moments/proof.md) at countably many starting vertices excludes infinite horizontal runs. Write $P_r=P^0_r$ and $q_r=((P_r)_1-tr)/N$. For every integer $r$ in $[T,2T]$ take $m=\lfloor(1-t)r\rfloor$. If $P$ meets row $m$ at $(k,m)$ with $|k-\rho m|<2N$, then
$$
|k+m-r|\leq2N+(1-t)^{-1},\qquad |k-t(k+m)|<2(1-t)N\,.
$$
The transverse coordinate $x_1-t|x|_1$ changes by at most one at each step. Step 1 therefore gives
$$
\sup_{T\leq r\leq2T}\mathbb P(|q_r|>5)=o(1)\,.
\tag{V8}
$$

For every vertex $z$ in the nonnegative quadrant, almost surely
$$
\partial_{\omega_z}B(0,Ne_1)=\mathbf1_{\{z\in P^0\}}-\mathbf1_{\{z\in P^{Ne_1}\}}\,,
\tag{V9}
$$
where membership refers to the whole path. Indeed take a fixed level $l>\max(N,|z|_1)$ and a reference vertex $b$ at level $l$ in the quadrant. For $x=0,Ne_1$, recovery and domination give
$$
B(x,b)=\max_{y\geq x,\ |y|_1=l}\{L(x,y)+B(y,b)\}\,.
$$
By the point-to-point limit the finitely many boundary variables $B(y,b)$ are measurable in weights at levels at least $l$. Conditional on them, consider two paths from the same start. Distinct paths from a common start to level $l$ differ below level $l$ unless they differ only in their last edge. In that case both paths give the same derivative with respect to every weight below $l$. More precisely, each pair with different vertices below $l$ has a nonzero coefficient of at least one independent continuous weight in its difference. Thus the maximizing paths agree below level $l$ almost surely, which suffices for (V9). As a function of $\omega_z$, the difference of the two maxima is Lipschitz with the other weights fixed and gives a version of $B(0,Ne_1)$. With $\phi(u)=u(1-u)$, integration by parts against the uniform density gives
$$
\mathbb E[B(0,Ne_1)(2\omega_z-1)]
=\mathbb E\big[\phi(\omega_z)\big(\mathbf1_{\{z\in P^0\}}-\mathbf1_{\{z\in P^{Ne_1}\}}\big)\big]\,.
\tag{V10}
$$

**Step 3. A test of the two starting points, proved.** Choose a continuous function $h$ equal to $s$ at $s\in[-6,6]$, zero outside $[-7,7]$, and affine on the two remaining intervals. Define
$$
Y=\sum_{r=T}^{2T}\ \sum_{z\in\mathbb Z_+^2,\ |z|_1=r}
h\left(\frac{z_1-tr}{N}\right)(2\omega_z-1)\,.
$$
Independence, the bound $|h|\leq6$ and the support size at most $14N+1$ on each level give $\mathbb E Y=0$ and $\mathbb E Y^2\leq C TN$ with a numerical constant $C$. Translate the second path in (V10) by $-Ne_1$ and use stationarity. A vertex that is $r$ steps from $Ne_1$ is at absolute level $r+N$, and the argument of $h$ increases by $1-t$ under translation by $Ne_1$. Hence
$$
\mathbb E[S_N Y]=
\sum_{r=T}^{2T-N}\mathbb E\big[\phi(\omega_{P_r})\{h(q_r)-h(q_r+1-t)\}\big]+E_N,\qquad |E_N|\leq3N\,.
\tag{V11}
$$
Indeed the two sums before taking their common range have respective ranges $[T,2T]$ and $[T-N,2T-N]$, and $0\leq\phi\leq1/4$. On $|q_r|\leq5$ the difference in braces equals $-(1-t)$. By (V8) the cost in (V11) of replacing all the differences by this constant is $o(T)$.

For $R=T-N+1$ we have
$$
\mathbb E\sum_{r=T}^{2T-N}\phi(\omega_{P_r})\geq R/2048
$$
for large $N$. Indeed there are at most $(T+1)2^R$ directed segments of $R$ vertices starting at level $T$ in the quadrant. On each fixed segment the probability that at least half the weights are outside $[1/256,255/256]$ is at most $2^R(1/128)^{R/2}$. The union bound tends to zero, and on the complementary event each segment has at least $R/2$ vertices with $\phi\geq1/512$. This argument requires no independence of the path and its weights.

Since $N=o(T)$ we have $|\mathbb E[S_NY]|\geq c(t)T$ for large $N$. Cauchy–Schwarz and the estimate for $\mathbb E Y^2$ give $v(N)\geq c'(t)T/N$. If the assumption $v(N)\leq T/N$ fails, this lower bound holds with $c'(t)$ reduced to at most one. For each remaining $N\geq1$ the variance is at least $1/12$ because $B(0,Ne_1)-\omega_0$ is independent of $\omega_0$ by the limit expression. This proves (V2).

## Proof of Corollary 2

Conditional on (V3). Stationarity gives $v(m+n)\geq v(m)+v(n)-2A(m+n)^\gamma$. Let $L$ be a positive integer and form a sum of $q$ consecutive length-$L$ blocks by merging neighboring pairs, carrying an unpaired last block to the next round. At round $j\geq1$ there are at most $q/2^{j-1}$ merges and each merged length is at most $2^jL$. Thus for every positive integer $q$,
$$
v(qL)\geq q\left(v(L)-4AL^\gamma\sum_{j\geq1}2^{-j(1-\gamma)}\right)\,.
$$
By (V2) we can fix $L$ making the quantity in parentheses positive. For $n=qL+r$ with $0<r<L$ and $q\geq1$ use $v(n)\geq v(qL)-2An^\gamma$. This gives a positive lower bound on $v(n)/n$ for large $n$. Positivity for the remaining lengths follows as in Step 3.

## What remains

The one-sided bound (V3) is open, including the range $\gamma<1/4$ from R37. The proof confines exits only under the hypothesis that the variance is small at the tested length. Its test has variance of order at most $TN$ and gives only the scale $T/N$ for the Busemann variance. Neither the convergence of $v(n)/n$ to a finite positive constant nor the functional central limit theorem follows.

