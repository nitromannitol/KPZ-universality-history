# Radial prediction and regularity away from zero frequency

Use the stationary ray Hilbert space $\mathcal H$, the isometry $S$, the innovation space $\mathcal K=\ker S^*$, the first centered horizontal increment $h$, its expansion $h=\sum_{j\geq0}S^j h_j$ and the vector Hardy function $F(z)=\sum_{j\geq0} h_j z^j$ of [REPORT, Proposition 3](REPORT.md). Write $w(\theta)=\|F(e^{i\theta})\|^2$ and $b_n=b_n^-$ throughout. This note uses the natural filtration, so all the $h_j$ are vectors in the space of innovations of the full increment ray. The following estimates distinguish angular regularity of this vector from scalar variance information.

## Proposition 11. A test at the radial points

Author proof. For $0\leq r<1$ use $P_r(\theta)=(1-r^2)/|e^{i\theta}-r|^2$ and set
$$
 D(r)=\int_{-\pi}^{\pi}P_r(\theta)w(\theta)\frac{d\theta}{2\pi}-\|F(r)\|^2\,.
$$
For $0\leq a<1/2$ the following are equivalent.
1. $b_{2^k}=O(2^{ka})$.
2. $D(1-2^{-k})=O(2^{-k(1-2a)})$.
3. $D(r)=O((1-r)^{1-2a})$ as $r\uparrow1$.

For $0<a<1/2$ each is also equivalent to
$$
 \inf_{v\in\mathcal K}\frac1{2\delta}\int_{-\delta}^{\delta}
 \|F(e^{i\theta})-v\|^2d\theta\leq C \delta^{1-2a}
 \qquad(0<\delta\leq1)\,.\tag{R1}
$$
At $a=0$, the first three are equivalent to the existence of $v\in\mathcal K$ with
$$
 \int_{-\pi}^\pi\frac{\|F(e^{i\theta})-v\|^2}{|1-e^{i\theta}|^2}\,d\theta<\infty\,.\tag{R2}
$$
In all the equivalent cases $F(r)$ tends to a vector $v$ with $\|F(r)-v\|=O((1-r)^{1/2-a})$. The functions $n^{-1/2}S_{\lfloor n\cdot\rfloor}$ converge in law to $\|v\| W$ in $D[0,1]$. For $a<1/3$ this variance is positive by [REPORT, Proposition 1](REPORT.md).

**Step 1. The exact identity, proved.** The Poisson average of $F$ is $F(r)$ by its nonnegative Fourier exponents. Consequently
$$
 D(r)=\int P_r(\theta)\|F(e^{i\theta})-F(r)\|^2\frac{d\theta}{2\pi}
     =(1-r^2)\left\|\sum_{j\geq1} r^{j-1}(S^*)^j h\right\|^2\,.\tag{R3}
$$
Indeed under the shift expansion the Abel sum on the right has function $(F(z)-F(r))/(z-r)$. This follows first for polynomials and then in $L^2$ on the circle for each fixed $r<1$. Put $B_n=\sum_{j=1}^n(S^*)^j h$ and denote the Abel sum in (R3) by $G_r$. Then
$$
 G_r=(1-r)\sum_{n\geq1}r^{n-1}B_n,\qquad
 B_n=\left(I+(1-r)\sum_{j=1}^{n-1}(S^*)^j-r(S^*)^n\right)G_r\,.
$$
Also $\|B_n\|=b_n$ by the conditional expectation representation of $S^*$. A dyadic bound with $a>0$ gives $b_n\leq C' n^a$ by subadditivity and binary decomposition. At $a=0$ the same conclusion follows by [REPORT, Proposition 2](REPORT.md) since the limit inferior is finite. Thus $\|G_r\|\leq C'(1-r)^{-a}$ by the first identity, using concavity of $n^a$ under the geometric weights. This implies item 3, hence item 2. Conversely $\|B_n\|\leq 3\|G_{1-1/n}\|$ by the second identity, which gives item 1.

**Step 2. Local oscillation, proved.** Assume item 3 and put $\lambda=1-2a$. For $\delta=1-r\leq1/2$, $P_r(\theta)\geq c/\delta$ when $|\theta|\leq\delta$. Hence the left side of (R1) with $v=F(r)$ is at most $C\delta^\lambda$. Comparing the constants on two concentric intervals with comparable radii by the triangle inequality in the smaller interval gives $\|F(1-\delta)-F(1-\delta/2)\|\leq C'\delta^{\lambda/2}$, and likewise for all intermediate radii. Dyadic summation gives a limit $v$ with the asserted rate, and (R1) holds with this same $v$ at every radius.

Conversely assume (R1) with $0<\lambda<1$. Use the interval means as minimizing constants. The same interval comparison gives a limit $v$ and (R1) with this $v$ throughout. For $\delta=1-r\leq1/2$, $P_r(\theta)\leq C\delta/(\delta^2+\theta^2)$. Since $F(r)$ minimizes the Poisson average of the squared distance over constants, we may use $v$ in its place for an upper bound in (R3). The contribution of $|\theta|\leq\delta$ is $O(\delta^\lambda)$. For $\delta<|\theta|\leq1$ sum dyadically to obtain at most $C\sum_{j\geq0} 2^{-j}(2^j\delta)^\lambda=O(\delta^\lambda)$, enlarging the local constant for intervals up to radius two. The remaining part is $O(\delta)$ by square integrability. This is item 3. At $\lambda=1$, item 3 gives (R2) by applying Fatou to (R3) divided by $1-r^2$ and using the radial limit. Conversely (R2) implies item 3 directly by $|e^{i\theta}-r|^2\geq r|1-e^{i\theta}|^2$ and using $v$ instead of the minimizing constant.

**Step 3. The variance, proved.** Under the equivalent conditions, the local estimate with the limiting $v$ implies that zero is a Lebesgue point of $\|F\|^2$ with value $\|v\|^2$, by Cauchy–Schwarz. The Fejér variance formula gives $v(n)/n\to\|v\|^2$ in the horizontal notation of REPORT. The functional limit follows by the same argument as Proposition 1 there with $a'<1/2$, using [Peligrad and Utev, Theorem 1.1](../../sources/PU.pdf). $\square$

## Proposition 12. An estimate off the missing frequency

Author proof using [07, (O2)](../../results/07-variation/proof.md), at the scope of its recorded R31 input. For all integers $k\geq1$, $m\geq k$,
$$
 \sum_{j\geq m}\|h_{j+k}-h_j\|^2\leq C k m^{-1/4}\log^{21/2}(2m)\,.\tag{R4}
$$
For $0<s<1/8$ put $\|G\|_{H^s}^2=\sum_{j\in\mathbb Z}(1+|j|)^{2s}\|\widehat G(j)\|^2$ using the vector Fourier coefficients. Then
$$
 \|(1-z^k)F\|_{H^s}^2
 \leq C_s k^{8s}\log^{84s}(2k)\,.\tag{R5}
$$
In particular every smooth cutoff supported away from $z=1$ gives a vector function in $H^s$ upon multiplication by $F$.

**Proof, proved.** The left side of (R4) equals $\|(S^*)^{m+k}(I-S^k)h\|^2$. This is the squared norm of the prediction of $I_0-I_k$ on the natural ray at distance $m+k$. Apply (O2) with $p=2$. To obtain (R5) write the coefficients of $(1-z^k)F$ as $h_j-h_{j-k}$ using zero for negative subscripts. Their total square sum is at most $4\|h\|^2$. Set $L=\lceil 2 k^4\log^{42}(2k)\rceil+2k$. The contribution of $j<2L$ to (R5) is $O_s(L^{2s})$. For $2^iL\leq j<2^{i+1}L$ with $i\geq1$ use (R4) at $m=2^iL-k$. The resulting upper bound is at most
$$
 C_s L^{2s}\, 2^{i(2s-1/4)} (1+i)^{21/2}
$$
since $k L^{-1/4}\log^{21/2}(2L)$ is bounded. Summing proves (R5). For the cutoff, write the product as the smooth quotient by $(1-z)$ times $(1-z)F$ and use convolution with its rapidly decaying Fourier coefficients. $\square$

## A control at zero

Proved for the abstract prediction problem. Fix $0<b<1/6$ and let $F(z)=(1-z)^b$. The corresponding one-sided linear process has the form
$$
 X_i=\sum_{j\geq0} h_j\varepsilon_{i+j},\qquad
 F(z)=\sum_{j\geq0} h_j z^j
$$
with independent symmetric signs $\varepsilon_i$. The process is bounded since $|h_j|\leq C_b(1+j)^{-1-b}$. This follows for $j\geq1$ by the ratio $|h_{j+1}/h_j|=1-(1+b)/(j+1)$ and the bound $1-x\leq e^{-x}$. The natural future of $X$ equals the future of the signs. Indeed the coefficients of $(1-z)^{-b}$ are square summable by the same ratio estimate with exponent $1-b>1/2$, and multiplying the polynomial truncations of this inverse by bounded $F$ gives convergence to 1 in $L^2$ on the circle. Each sign is thus an $L^2$ limit of linear combinations of the corresponding future $X$ by Parseval. The innovation vectors of $X_0$ are consequently precisely $h_j\varepsilon_0$. Adding a fixed constant can make all the uncentered increments positive.

This process satisfies (R4) by summing the squares of the coefficients themselves past $m$. Its scalar density $|1-e^{i\theta}|^{2b}$ satisfies (J3). But (R1) fails for every $a<1/3$. Indeed $\delta^{-b}F(e^{i\delta u})$ converges on $[-1,1]$ in $L^2$ to the nonconstant function $(-iu)^b$ by dominated convergence. Therefore the minimizing variance in (R1) is asymptotic to a positive constant times $\delta^{2b}$. This tests only the implication from the two estimates on the innovation function. It is not a Busemann construction.
