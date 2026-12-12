# A weighted overlap estimate at the corner

Use independent uniform $[0,1]$ vertex weights, the shape $g$ and the direction $(t_*,1-t_*)$ of [01, (M2)](../../main/results/01-moments/proof.md), where $t_*$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Write $B$ for the point-to-point Busemann limit omitting the final weight. Put
$$
 H=B(0,e_1),\qquad X_j=B(e_1,e_1+je_2),\qquad x_j=X_{j+1}-X_j\quad(j\geq0)\,.
$$
For a site $z$, let $|z|=z_1+z_2$ and write $\partial_z$ for the derivative in its weight with all other weights fixed. For integers $1\leq r<R$ take a function $G$ of $x_r,\ldots,x_{R-1}$ that is nondecreasing and $1$-Lipschitz separately in each coordinate. All constants below depend only on the law, the direction and the stated coalescence constant.

**Proposition 1. Proved at author level with the coalescence input below.** For every such $r,R,G$ the derivatives in the following sum exist almost surely and
$$
 \mathbb E\sum_{z\in\mathbb Z_{\geq0}^2}
  \frac{(\partial_z H\,\partial_z G)^+}{1+|z|}
 \leq C\frac{\log^7(2r)}r\,.
 \tag{CO1}
$$
For every $N\geq r$ the same sum restricted to levels at most $N$ is bounded by
$$
 C\frac{\log^6(2r)}r\left(1+\log(N/r)\right)
 \tag{CO2}
$$
without the coalescence rate. In both bounds one may replace the positive part by absolute value.

For a recovering path from $a$ let $P_a(n)$ be its vertex at level $n\geq |a|$. Let $\sigma$ be the first common level of the paths from $e_1,e_2$, and let $\lambda_r$ be the first common level of the paths from $e_2,e_1+re_2$. An absent meeting has level $+\infty$.

**Corollary 2. Proved at author level with the same coalescence input.** One has
$$
 \mathbb E\log^+(\sigma/\lambda_r)\leq C\frac{\log^7(2r)}r\,,
 \qquad
 \mathbb P\{\sigma\geq (1+u)\lambda_r\}
 \leq \frac{C\log^7(2r)}{r\log(1+u)}
 \quad(u>0)\,.
 \tag{CO3}
$$
Here the logarithm with positive part is set to zero when $\lambda_r=+\infty$, and $\sigma<\infty$ almost surely.

The cocycle, recovery, stationarity and the initial run tail with exponent $1/6$ are from [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). These use [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](https://arxiv.org/pdf/2611.33433v1) for differentiability. For the passage from finite to unlimited levels we use exactly the adjacent antidiagonal estimate in [07, Step 2](../../main/results/07-variation/proof.md) from [R31, Theorem 3, (CE16), as recorded](../../inputs/RESULTS.md). This bounds $\mathbb P(\sigma>n)$ by $C n^{-1/4}\log(2n)$, up to adjustment at the first two levels. The contacts in the proof are between paths in a single environment.

An interval test in [the corner report, (DC17)](../../main/notes/corner/REPORT.md) is covered after reversing its sign, by (DC19) there. The proof uses the ordering of exits and an auxiliary start to the left of the pair $e_2,e_1$. At any one level a simultaneous visit of the two tested path families forces a single class of starts, all with the same exit, to extend far to the left of $e_2$ and to end there. Its right end has small probability by translation invariance.

## Proofs

**Step 1. Ordered paths and derivatives, proved.** Recovery and additivity give the passage representation from every start $a$ of level at most $n$ to the level $n+1$. In detail, fix a reference vertex $b$ on that level. Then
$$
 B(a,b)=\max_{v\geq a,\ |v|=n+1}\big\{L(a,v)+B(v,b)\big\}\,.
$$
Domination gives one inequality and a recovering path gives equality. The terminal values are measurable in the weights on levels at least $n+1$ by the point-to-point limit. Distinct counted vertex sets in this finite maximum give distinct scores almost surely by continuity and independence of the weights through level $n$. In particular all maximizers have the same vertex at every counted level. Taking this for all levels and starts also gives uniqueness and coalescence after a meeting of the recovering paths. Displacements in the first coordinate are zero or one at each step, so paths at a common level cannot reverse their order without meeting.

In a weight $\omega_z$ at level $n$ each of the displayed maxima is piecewise affine with derivative $\mathbf1_{\{P_a(n)=z\}}$ almost surely. If a start is above the level then a difference between two such starts has derivative zero. For $n\geq1$, the path from zero either moves to $e_1$ and gives $\partial_z H=0$, or moves to $e_2$ and gives
$$
 \partial_z H=\mathbf1_{\{P_{e_2}(n)=z\}}-\mathbf1_{\{P_{e_1}(n)=z\}}\,.
$$
For $j\geq r$ put $A_j=\mathbf1_{\{P_{e_1+je_2}(n)=z\}}$ when $j+1\leq n$, and put $A_j=0$ otherwise. Then $\partial_z x_j=A_j-A_{j+1}$, using the reference $b=e_1+ne_2$ when $j=n-1$. The indices where $A_j=1$ form an interval. Indeed each later start at first coordinate one has first coordinate at most that of an earlier path when it begins, and this order persists. Thus the differences $A_j-A_{j+1}$ have at most one $+1$ and one $-1$. The coordinate monotonicity and Lipschitz bounds give $|\partial_z G|\leq1$, with a nonzero derivative possible only if at least one $A_j=1$. To justify this even without differentiability of $G$ as a multivariate function, the composed function of $\omega_z$ is Lipschitz, hence differentiable almost everywhere. On an affine piece of the input increments an increase $d>0$ of the weight can increase at most one coordinate by $d$ and decrease at most one by $d$. The resulting change of $G$ lies in $[-d,d]$. All statements concern almost sure coordinate derivatives, as follows by conditioning away from the chosen weight and using its continuous uniform law.

**Step 2. A bound at one level, proved.** For $n<r+1$ the overlap is zero by measurability. For $n\geq r+1$ set
$$
 E_n=\{P_{e_2}(n)\ne P_{e_1}(n),\quad
 P_{e_2}(n)_1\leq P_{e_1+re_2}(n)_1\}\,.
$$
The preceding order implies
$$
 \sum_{|z|=n,\ z\in\mathbb Z_{\geq0}^2}|\partial_z H\,\partial_z G|
 \leq 2\mathbf1_{E_n}\,.
 \tag{CO4}
$$
Indeed the path from every tested vertical start reaching that level is weakly to the left of $P_{e_1+re_2}(n)$, whereas the first of the two possible positions for a nonzero derivative of $H$ is $P_{e_2}(n)$.

For sufficiently large $r$ set $k=\lfloor r/(D\log^6(2r))\rfloor$, with $D$ a fixed sufficiently large constant. Consider all starts $a_i=(i,1-i)$ on level one. Except on an event of probability $O(r^{-3})$, the path from $a_{-k}$ has first coordinate at least one at level $r+1$. Otherwise its first $r$ steps have at most $k$ horizontal steps. Among at most $k+1$ vertical runs some run has length at least $(r-k)/(k+1)\geq D\log^6(2r)/4$. There are at most $(r+1)^2$ possible starting sites for this run. By [01, (M1)](../../main/results/01-moments/proof.md) a union bound is at most
$$
 C(r+1)^2\exp\{-c(D/4)^{1/6}\log(2r)\}\,,
$$
which has the asserted order upon choosing $D$.

On the complementary event the path from $a_{-k}$ is weakly to the right of the path starting at $e_1+re_2$ at level $r+1$, and this persists at every later level. Consequently $E_n$ forces
$$
 P_{a_{-k}}(n)=P_{a_0}(n)\ne P_{a_1}(n)\,.
$$
At fixed $n$, partition the integers by equality of the vertices $P_{a_i}(n)$. These are intervals by order, and the partition is stationary under translation of the indices. The displayed event means that $0$ is the right end of a class of at least $k+1$ indices. Two such ends have distance at least $k+1$, so summing their indicators on $[0,k]$ and taking expectation gives probability at most $1/(k+1)$. This proves, with enlargement for bounded $r$,
$$
 \mathbb P(E_n)\leq C r^{-1}\log^6(2r)\qquad(n\geq r+1)\,.
 \tag{CO5}
$$

**Step 3. Summation, proved.** Sum (CO4) with weight $1/(n+1)$ and use (CO5) through level $N$ to obtain (CO2). For (CO1) take $N=\lceil(2r)^8\rceil$. Beyond this level use $E_n\subset\{\sigma>n\}$ and the recorded rate for $\sigma$. The tail is at most
$$
 C\sum_{n>N}n^{-5/4}\log(2n)\leq C'N^{-1/4}\log(2N)\,.
$$
For Corollary 2, if $\lambda_r\leq n<\sigma$ then $E_n$ holds. The bound $\log(\sigma/\lambda_r)\leq \sum_{n=\lambda_r}^{\sigma-1}1/n$ for $\sigma>\lambda_r$ and the same summation give the first assertion. Markov's inequality gives the second.

## Relation to the requested estimate

Open. The quantity needed for the size tilt, in the finite-window version [DC20](../../main/notes/corner/REPORT.md), tests the increase of the vertical profile under a change of law. Equation (CO1) tests derivatives evaluated at the same realization and includes the factor $1/(1+|z|)$. It gives no covariance identity. A replacement of the needed covariance by this weighted overlap has not been established. For independent uniforms there is no generic bound of that form even for linear functions. Taking both functions equal to the weight at level $n$ gives covariance $1/12$ and weighted derivative product $1/(1+n)$. The stronger inference for these particular path functions is open.
