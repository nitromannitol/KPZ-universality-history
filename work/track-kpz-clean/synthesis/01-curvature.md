# Curvature by two tilts at the same height

For each interior label $d$, let $v=-b'(d)$, $p=d+b(d)$, $A=A_T(p)$ and $W=w_T(p)$. Take the terminal station $j$ nearest to $vT$. Use the arrival kernel $K^d$ defined in [the reduction](01-assembly.md). The centered stationary row $Z^e$ at slope $e$ is independent of the subsequent weights.

**Conditional proposition.** Assume (S1) of [the scale bounds](01-scales.md), the stationary recursion with the means in released (12.1), (4.3), (7.2), (7.3) and the comparison (11.4) with rate $\xi>0$. Assume $D>0$ is locally Hölder with a positive lower bound on each compact label interval. Then $b''$ and $-f''$ are locally Hölder, bounded above and away from zero on compact interior intervals. Moreover $A\asymp T^{1/3}$ and $W\asymp T^{2/3}$ there. All constants below are uniform on a fixed compact interval of slopes with a fixed compact enlargement.

The clipped Brownian tilt is the one in the history paper on [universality](../../../agents/astra-universality/results/universality.tex), source label power. The second difference argument is adapted from released §12. Both tilt sizes below use the same path estimates at the original slope.

Let $G$ be independent Brownian motion of variance rate $D(d)$ on the real line and define
$$
F(z):=\mathbb E\max_i\left\{K^d_{0,T}(i,j)/A+G(i/A^2)+zi/A^2\right\}.
$$
All maxima here range over feasible starts. For $e=d+z/A$ stationarity gives exactly
$$
P(z):=\frac{T}{A}[b(d+z/A)-b(d)]+\frac{jz}{A^2}
=\mathbb E\max_i\left\{K^d_{0,T}(i,j)/A+Z^e_i/A+zi/A^2\right\}.
\tag{B6}
$$
There are constants $z_0,\epsilon>0$ such that
$$
\sup_{|z|\le z_0}|P(z)-F(z)|\le C A^{-\epsilon},\qquad
\sup_{|z|\le z_0}\sum_{l=0}^3|F^{(l)}(z)|\le C,\qquad F''(0)\ge c.
\tag{B7}
$$

**Localization, proved under the stated inputs.** By (7.3), $K^d_{0,T}(i,j)/A\leq X-c|i|/W$ simultaneously in $i$, with $\mathbb P(X>x)\leq C e^{-cx}$ for $x\geq1$. Here and below the rounding of $j$ costs a bounded additive constant. The trial at zero has uniformly bounded moments of all orders by (7.2). By (S1) we can absorb $|zi|/A^2$ in half the penalty for a sufficiently small fixed $z_0$. In the shell $lA^2\leq |i|\leq2lA^2$, (4.3) bounds the probability that the row divided by $A$ exceeds $c'l$ by $Ce^{-c''\sqrt l}$ for any fixed $c'>0$. The same estimate holds for Brownian motion. In fact the trial has a stretched exponential lower tail by (7.2). Summing the shell bounds over dyadic $l\geq L$ and integrating, the cost of restricting either maximum to $|i|\leq LA^2$ is at most $Ce^{-cL^\theta}$ in second norm for some $\theta>0$. To see the moment bound directly, the fourth norm of the excess on a shell before applying the tail estimate is at most $C(1+l)$, so Cauchy–Schwarz absorbs this factor. The same estimates bound all moments of the full maxima. Take $L=(\log(2+A))^{2/\theta}$. In (11.4) send all unused offsets to $-\infty$ by dominated convergence for each fixed lattice size. Apply the estimate at $e$ conditionally on the slab, then use the same Brownian sample with coefficient $\sqrt{D(d)}$ instead of $\sqrt{D(e)}$. With $\nu>0$ a Hölder exponent of $\sqrt D$, the errors are bounded by
$$
C\left(e^{-cL^\theta}+ A^{-2\xi}(1+L)^{1/2}+A^{-\nu}\sqrt L\right).
$$
One may reduce $\xi$ to at most $1/4$. Every $0<\epsilon<\min(2\xi,\nu)$ works in (B7).

**A positive second derivative, proved under the stated inputs.** Restricting to radius $L$ in Brownian coordinates gives an expectation $F_L$. On $[-2L,2L]$ addition of drift $z$ has density $\exp(z[G(2L)-G(-2L)]/D(d)-2Lz^2/D(d))$, by the normal increment densities. The $l$th derivative divided by the density has second norm at most $C_l L^{l/2}$ under this tilt. Apply this density to the difference of the two maxima underlying $F_{2L}-F_L$. The previous truncation estimate and Cauchy–Schwarz bound the differentiated difference by $C_l L^{l/2}e^{-cL^\theta}$. Sum on dyadic radii starting with the bounded derivatives at radius one. For every finite $T$ the sum stops once all starts are included.

Let $\psi(x)=(-R)\vee(x\wedge R)$ for a fixed $R$ large enough to include both starts $i=\pm\lfloor W\rfloor$ in units $A^2$. For all large $T$ these three trials including zero are feasible, since $W=o(T)$ and $v$ ranges over a compact interior interval. The normalized separation of the outer two is bounded below by (S1), and their expected normalized scores are bounded below by (7.2). Replacing $zx$ by $z\psi(x)$ can only decrease the symmetric second difference of the maximum at zero. Indeed the sum at opposite signs optimizes over an unordered pair with added reward $|z|$ times its separation, and clipping contracts separations.

Write $G(x)=G^\perp(x)+N\psi(x)$ where $N=(G(R)-G(-R))/(2R)$ is centered normal of variance $D(d)/(2R)$ independent of the residual by zero covariance. Before averaging $N$, the expected clipped maximum as a function $u$ of its coefficient is convex and $R$-Lipschitz. Its distributional second derivative is a positive measure $\mu$ of mass at most $2R$. The clipped mean is $u$ convolved with the density $\phi$ of $N$. Its symmetric second difference at some fixed large radius $a$ is at least one by testing the two extreme starts in opposite directions and using $F(0)\le C$. Thus
$$
\int \big(\phi*(a-|\cdot|)_+\big)(w)\,\mu(dw)\ge1 .
$$
The integrand is bounded by $a$ and tends uniformly to zero at infinity as the variance ranges in a compact positive interval. Hence $\mu$ gives a fixed positive mass to a fixed compact interval. The clipped second derivative at zero is $\int\phi\,d\mu\ge c$. The contraction proves the last bound in (B7).

**Comparing the tilts, proved under the stated inputs.** Write $Q_d(x):=[b(d+x)+b(d-x)-2b(d)]/x^2$. For $0<u\le z_0$ equation (B7) gives
$$
\frac{T}{A^3}Q_d(u/A)= F''(0)+O(u+A^{-\epsilon}u^{-2}).
\tag{B8}
$$
For a given small $x>0$ choose the first dyadic $T$ with $A_T\ge x^{-1/(1+\epsilon/4)}$. By $A_T\geq cT^{1/4}$ from (4.1) and (S1), and $A_{2T}\leq CA_T$ from (S2), we have $u=xA\asymp A^{-\epsilon/4}$. Apply (B8) at $u$ and $u/2$ for this same $T$. With $\tau=\epsilon/(4+\epsilon)$ we obtain
$$
Q_d(x)>0,\qquad |Q_d(x/2)/Q_d(x)-1|\le Cx^\tau .
$$
This uses neither differentiability of $b$ nor a bound on variation of contact directions.

On a compact interval of slopes choose one sufficiently small $x_0$ so that $Cx_0^\tau<1/2$. Continuity gives positive upper and lower bounds on $Q_d(x_0)$. Sum logarithmic differences at $x_l=2^{-l}x_0$. The quotients converge uniformly at rate $Cx_l^\tau$ to a continuous positive function bounded away from zero. Moving second differences onto test functions shows this is $b''$ in distributions and hence classically, by integrating twice. Since $b$ is 1-Lipschitz, $|Q_d(x_l)-Q_e(x_l)|\le4|d-e|/x_l^2$. Taking $x_l\asymp |d-e|^{1/(2+\tau)}$ gives Hölder exponent $\tau/(2+\tau)$. Work on a larger interval to include the endpoints. Each contact is now uniquely $v(d)=-b'(d)$ by the supporting inequality. Each interior velocity has a supporting slope by concavity. Inverting $v(d)$ gives $f'(v(d))=d$ and $-f''(v(d))=1/b''(d)$ with the same local Hölder exponent, since the inverse of $v(d)$ is Lipschitz on each compact subinterval of its range.

Finally take $u=A^{-\epsilon/4}$ in (B8) at every large $T$. Since $Q_d(u/A)\asymp1$, this gives $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$.
