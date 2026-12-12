# A finite correlation criterion for the Bernoulli limit

Let $p=3/4$, take the direction and means of the example in [CQ](clock.md), and write $\nu_\beta$ for the spatial queue law there. The argument also applies for each $p\in(1/2,1)$ with the same choice of direction. For $M\geq2$ let $k_M\geq1$ be integers such that $\rho_M=k_M/M\to\beta$, and let $E_M$ denote expectation under the cyclic law $\nu_{M,k_M}$ in [CR](ring.md). Write $x_i$ for the queue at $i$, using periodic extension on a ring. For integers $r\geq1$ set $D_r=\{i\in\mathbb Z:1\leq|i|\leq r\}$. Define two finite quantities by
$$
 \begin{aligned}
 a(M,r)&=\max_f E_M[(x_0-\rho_M)f((x_i)_{i\in D_r})],\\
 b(M,r)&=E_M\left[(x_0-\rho_M)\sum_{i=-r}^r(x_i\wedge r)\right].
 \end{aligned}
 \tag{CC1}
$$
In the first line the maximum runs over all coordinatewise nondecreasing functions from $\{0,\ldots,k_M\}^{D_r}$ to $\{0,1\}$. The truncation in the second line makes convergence of the first moments enough to evaluate the limit at fixed $r$.

**Theorem CC, conditional.** Suppose that
$$
 \lim_{M\to\infty}a(M,r)=0\quad\text{for every fixed integer }r\geq1 .
 \tag{CC2}
$$
Then the following statements hold.

1. The limit $b=\lim_{r\to\infty}\lim_{M\to\infty}b(M,r)$ exists in $[0,\infty)$ and equals $\lim_{n\to\infty}n^{-1}\operatorname{Var}_{\nu_\beta}(\sum_{i=1}^n x_i)$.
2. The centered horizontal Busemann path in (CQ4) converges in $D[0,1]$ to $\mu_1\sqrt{v b}\,W$ with $v=(1-t)/(t+\beta(1-t))$ and $W$ a standard Brownian motion.

Thus (CC2) and a determination of whether $b>0$ suffice for the question. The formula for the limit of $a(M,r)$ follows from [CL](limit.md), and the transfer in part 2 uses CQ. The intermediate argument below uses the covariance of a single queue against increasing tests of all other queues. No association inequality between arbitrary disjoint sets is used. The proof differentiates a characteristic function and controls the resulting far terms by the sum of the absolute pair covariances.

## Step 1, proved. Passage to the infinite law

Write $E$ for expectation under $\nu_\beta$, $X_i=x_i-\beta$ and $c_j=E[X_0X_j]$. By CL the ring laws converge locally including first moments, so $x_0$ is uniformly integrable. For every fixed $r$ the signed measures on $\mathbb Z_+^{D_r}$ obtained by integrating $x_0-\rho_M$ against the remaining coordinates converge in total variation to the corresponding signed measure under $\nu_\beta$ with weight $X_0$. Indeed the point masses converge by truncating $x_0$. Outside large boxes the total variations are uniformly small by uniform integrability and tightness of the finitely many remaining coordinates. Every increasing test on the finite grid in (CC1) extends to the whole orthant by coordinate truncation. This proves that the limit of $a(M,r)$ is the supremum of $E[X_0 f]$ over increasing indicators of these remaining coordinates. Similarly,
$$
 \lim_{M\to\infty} b(M,r)
 =E\left[X_0\sum_{i=-r}^r(x_i\wedge r)\right].
$$
All moments of a queue are finite by [CN, Step 1](noise.md). Cauchy–Schwarz and the sixth moment bound the error from removing every truncation in this last expression by $(2r+1)\|X_0\|_2\|x_0^3\|_2/r^2$. The resulting expression is $\sum_{i=-r}^r c_i$.

## Step 2, conditional on (CC2). A covariance bound

By Step 1, spatial stationarity, integration of level sets and truncation, (CC2) gives
$$
 E[X_i f((x_j)_{j\in D})]\leq0
 \tag{CC3}
$$
for every $i$, every finite $D\subset\mathbb Z\setminus\{i\}$, and every coordinatewise nondecreasing real $f$ with $E|X_i f|<\infty$. Hence $c_j\leq0$ for $j\ne0$. The variance per site of $\sum_{i=1}^n X_i$ equals $c_0-\sum_{j\ne0}(1-|j|/n)^+|c_j|$. Monotone convergence gives $\sum_{j\ne0}|c_j|\leq c_0$, and Step 1 gives part 1.

If a complex test $f$ on the same coordinates has Lipschitz constants $l_j$ in each coordinate with the usual distance on integers, then
$$
 |E[X_i f]|\leq\sum_{j\in D}l_j |c_{j-i}| .
 \tag{CC4}
$$
Indeed choose a complex number $\zeta$ of modulus one with $\zeta E[X_i f]=|E[X_i f]|$. The function $\operatorname{Re}(\zeta f)+\sum_{j\in D}l_j x_j$ is nondecreasing, so (CC3) applies.

## Step 3, conditional on (CC2). Finite-dimensional limits

Let $w$ be a bounded real step function with finitely many jumps on $[0,1]$. Set $w_i=w(i/n)$ for $1\leq i\leq n$, zero elsewhere, and put $H=n^{-1/2}\sum_i w_i X_i$. Let $\phi_n(u)=E e^{iuH}$. For each fixed integer $R\geq1$ put $H_i=n^{-1/2}\sum_{|j-i|\leq R} w_j X_j$. The contribution of $e^{iu(H-H_i)}$ to $E[H e^{iuH}]$ after summing over $i$ is bounded by
$$
 \left|\frac1{\sqrt n}\sum_i w_i E[X_i e^{iu(H-H_i)}]\right|
 \leq |u|\,\|w\|_\infty^2\sum_{|j|>R}|c_j|
$$
by (CC4). For the difference use $e^{iuH}-e^{iu(H-H_i)}=iuH_i e^{iuH}+O(u^2 H_i^2)$. The weighted sum of the errors after multiplication by $X_i$ has absolute expectation at most $u^2\|w\|_\infty^3(2R+1)^2 E|X_0|^3/\sqrt n$ by Hölder. The first-order term gives $iu E[e^{iuH} V_{n,R}]$ with
$$
 V_{n,R}=\frac1n\sum_i\sum_{|j-i|\leq R} w_i w_j X_i X_j .
$$
By ergodicity in CL, for fixed $R$ this tends in $L^1$ to $\sum_{|j|\leq R}c_j\,\int_0^1 w^2$. In detail the ergodic theorem applies to each product at fixed lag on each interval of constancy. The finitely many jump boundaries cost $O_{w,R}(1/n)$ in $L^1$, and square integrability of each product gives uniform integrability of its averages.

Since $\phi_n'(u)=i E[H e^{iuH}]$, first taking $n\to\infty$ and then $R\to\infty$ yields
$$
 \sup_{|u|\leq A}\left|\phi_n'(u)+u b\,\phi_n(u)\int_0^1 w^2\right|\longrightarrow0
 \qquad(A<\infty).
$$
Multiplying by the integrating factor $\exp(u^2 b\int_0^1 w^2/2)$ and integrating from zero gives convergence of $\phi_n$ to the characteristic function of a centered Gaussian of variance $b\int_0^1 w^2$, including a point mass for zero variance. Linear combinations of indicators of $(0,s]$ give the desired finite-dimensional limits.

## Step 4, conditional on (CC2). Tightness and transfer

For $S_n=\sum_{i=1}^n X_i$, the test $(S_n-X_i)^3$ is nondecreasing in the other queues. By (CC3),
$$
 E S_n^4\leq \sum_{i=1}^n E[X_i(S_n^3-(S_n-X_i)^3)]
 \leq C n\left((E S_n^4)^{1/2}(E X_0^4)^{1/2}+E X_0^4\right)
$$
with an absolute $C$, by expanding the difference, Young's inequality and Cauchy–Schwarz. Solving this quadratic gives $E S_n^4\leq C' n^2 E X_0^4$. For the polygonal interpolation of $S_j/\sqrt n$ this gives fourth moments of increments bounded by a constant times the square of the time difference. Indeed use stationarity on complete mesh intervals and linearity on each partial endpoint interval, where $n^2|s-t|^4\leq|s-t|^2$. The moment criterion gives tightness in $C[0,1]$ and the interpolated values at fixed times differ from the mesh values by $o_p(1)$. Combining Step 3 with (CQ4) proves part 2.

## Open tests

Neither (CC2) nor the sign of the limiting $b$ has been established. If (CC2) holds, then the needed strict lower bound is equivalently
$$
 \liminf_{r\to\infty}\liminf_{M\to\infty} b(M,r)>0 .
$$
Failure of (CC2) alone would leave the Brownian question open.
