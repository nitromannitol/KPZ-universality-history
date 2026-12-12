# The linear part of the count equation and its separation from the current queues

Use the stationary clock process of [Theorem CQ, parts 1–2](clock.md) for Bernoulli weights and its probability $\overline{\mathbb P}$. Set $m=1-p$, $Z_j(u)=\mathbf1_{\{L_j(u)>0\}}$, $R_j(u)=(L_j(u)-1)^+$, and let $S$ be the spatial shift $(Sf)_j=f_{j-1}$. Write $\nabla=1-S$. Define
$$
 \begin{aligned}
 H_j(u)&=A_j(u)-Z_j(u-1),\qquad U_j(u)=pZ_j(u)-m H_j(u),\\
 F(u)&=L(u)-\beta+(p/m)\nabla Z(u),\qquad
 K=mS(1-pS)^{-1}=\sum_{k\geq1}mp^{k-1}S^k .
 \end{aligned}
 \tag{CN1}
$$
Thus the convolution operator $K$ is the law of a positive geometric displacement. Its mean is $1/m$. Use $K^0=1$. All limits of fields below are coordinatewise in $L^2$ unless a path space is specified. Let $\lambda=\overline{\mathbb E}Z_0(0)$.

**Theorem CN, proved.** Under the hypotheses of CQ, including (TP1), one has $\lambda=m/\mu_1>0$ and
$$
 \begin{aligned}
 F(0)&=X+Y,\\
 X&=\frac1m\sum_{h\geq0}K^h\nabla U(-h),\qquad
 Y=\sum_{h\geq0} K^h(1-K) R(-h-1).
 \end{aligned}
 \tag{CN2}
$$
Let $X^{[n]}$ denote the polygonal path of $n^{-1/2}\sum_{j=1}^k X_j$ at $k/n$, $0\leq k\leq n$, and use the analogous notation for other fields at time zero.

1. The paths $X^{[n]}$ converge in law on $C[0,1]$ to $\sqrt\lambda W$ for standard Brownian motion $W$. The exact variance at length $n$ is
$$
 \overline{\mathbb E}\left(\sum_{j=1}^n X_j\right)^2=\lambda(n+2p/m^2).
 \tag{CN3}
$$
2. For every bounded continuous path test $f$ one has
$$
 \sup_{|Q|\leq1}
 \left|\overline{\mathbb E}\big[Q f(X^{[n]})\big]
       -\overline{\mathbb E}Q\,\mathbb E f(\sqrt\lambda W)\right|\longrightarrow0 ,
 \tag{CN4}
$$
where $Q$ ranges over functions of $(L_j(0))_{j\geq1}$. In particular $Y^{[n]}$ cannot converge to zero in probability, and every subsequential distributional limit of $Y^{[n]}(1)$ is the convolution of a probability law with $\mathcal N(0,\lambda)$. One has $\liminf_n\overline{\mathbb E}|Y^{[n]}(1)|^2\geq\lambda$.

The proof first identifies conditionally centered service errors. The linear recursion driven by these errors has an exact Fourier sum and admits a martingale central limit argument. The coefficients that contribute to the diffusive sum come from times of order $n^2$, near the line of speed $1/m$. A tagged customer's speed in station indices is $1/\mu_2<1/m$. This gives an independence estimate using only the order of service and the ergodic theorem. In particular a direct approximation that drops the term $Y$ would lose a fluctuation of at least Brownian size.

## Step 1, proved. Moments, stationarity and the recursion

The queues have all finite moments. For example under (CQ2), $L_1(0)=-N_1(s)$, so $L_1(0)\geq k$ implies $T_{1,1-k}>s\geq0$. But $T_{0,1-k}$ is at most the negative of the sum of $k-1$ consecutive row-zero weights, and $T_{1,1-k}-T_{0,1-k}$ is a unit vertical increment. The lower tail below $m(k-1)/2$ for that weight sum is exponentially small under the original law, and the upper tail above the same threshold for the unit increment decays faster than every fixed power. The density $I/\mu_1$ in (CQ2) has finite second moment. Cauchy–Schwarz gives all the claimed moments. The departures have the same moment property since $A_j(u)\leq1+G_j$ under (CQ3).

The spatial averages of $L(0)$ converge in $L^2$ to $\beta$. Indeed for fixed $a>0$, $T_{j,-\lfloor a j\rfloor}/j\to\mu_2-a\mu_1$ in probability as $j\to\infty$ by splitting the displacement along the axes and using the ergodic theorem and stationarity. This remains true after biasing by $I$. Comparing two fixed $a$ on opposite sides of $\beta$ and using $s/j\to0$ gives $-N_j(s)/j\to\beta$ in probability. The spatial average is exactly this ratio, and higher moments of the averages are bounded by Jensen.

The count field is ergodic under time shifts. For a bounded time-invariant function of this field, invariance holds for almost every original environment and every integer choice of the reference clock time. In fact invariance first holds for all times in $[0,I)$ almost surely by (CQ2). Translate by each customer index as in CQ, Step 1, to cover all the intervals $[T_{0,k},T_{0,k+1})$ simultaneously. Consequently the value at time zero in the original field is invariant under shifting by one customer and reanchoring at its completion time. The original shift is ergodic. The value is therefore constant, also under (CQ2).

Given the old queues and all fresh updates strictly to the left of $j$, put $b=R_j(u-1)+A_{j-1}(u)$. Then $H_j(u)=\min(G_j,b)$ and $Z_j(u)=\mathbf1_{\{G_j<b\}}$. Thus $U_j(u)$ is a martingale difference in increasing station order after all earlier ticks. Its conditional second moment is
$$
 V_j(u)=p(1-p^b),\qquad \overline{\mathbb E}U_j(u)^2=p\lambda .
 \tag{CN5}
$$
Indeed expose trials until the first nonzero service or $b$ tests, whichever comes first. The error is the sum of the centered nonzero indicators in the trials used. Each trial has variance $mp$ and the expected number is $(1-p^b)/m$. All higher conditional absolute moments are bounded by constants since $|U_j|\leq1+G_j$. In particular the entire family of errors is orthogonal over distinct space-time sites. Taking expectations in $U_j=p Z_j-m(A_j-Z_j(u-1))$ and using CQ gives $\lambda=m/\mu_1$.

The conservation equation $L(u)=L(u-1)-\nabla A(u)$ now becomes
$$
 F(u)=L(u-1)-\beta-\nabla Z(u-1)+m^{-1}\nabla U(u)
     =K F(u-1)+(1-K)R(u-1)+m^{-1}\nabla U(u) .
 \tag{CN6}
$$
For the last equality use $F=R-\beta+(1-pS)Z/m$ and $K(1-pS)=mS$. The term $K^h F(-h)$ tends to zero in second norm. Indeed by stationarity it has the same norm as $K^h F(0)$, and $F(0)$ has vanishing centered spatial averages by the first paragraph on spatial averages and the telescoping $Z$ term. In the Hilbert space of square integrable spatial functions this places $F_0(0)$ in the closure of the range of $1-S$, since the orthogonal complement is the shift-invariant subspace. The norm of $K^h(1-S)$ tends to zero by the spectral theorem for the unitary shift, since $|m z/(1-p z)|<1$ on the unit circle except at one and the extra factor vanishes there. This argument only uses stationarity of the count field, for which one can take its canonical two-sided realization.

## Step 2, proved. Summing the deterministic coefficients

For a finitely supported real vector $a=(a_j)$ let $\langle a,X\rangle=\sum_j a_j X_j$. In this sum the coefficient of $U_i(-h)$ is
$$
 w_{h,i}(a)=\frac1m\sum_{k\geq0} P_h(k)(a_{i+k}-a_{i+k+1}),
 \tag{CN7}
$$
where $P_h$ is the law of the sum of $h$ independent geometric displacements on $\{1,2,\ldots\}$ of mean $1/m$, including $P_0=\delta_0$. By Parseval and a geometric series,
$$
 \sum_{h\geq0,i\in\mathbb Z} w_{h,i}(a)^2
 =\frac{1}{p m^2}\sum_i(a_i-p a_{i+1})^2 .
 \tag{CN8}
$$
In fact the multiplier of $K$ is $k(z)=m z/(1-pz)$, with $1-|k(z)|^2=p|1-z|^2/|1-pz|^2$ on the unit circle. The multiplier in (CN7) has squared modulus $m^{-2}|1-z|^2 |k(z)|^{2h}$. This gives (CN8), since the point $z=1$ is null for circle integration.

Orthogonality in (CN5) and (CN8) give the $L^2$ convergence of $X$. Iterating (CN6) and using the vanishing initial term proves (CN2), including convergence of the partial sums defining $Y$. Taking $a=\mathbf1_{[1,n]}$ gives (CN3), since $\sum_i(a_i-pa_{i+1})^2=nm^2+2p$.

For the finite-dimensional limits fix an integer $b\geq1$, reals $\alpha_1,\ldots,\alpha_b$ and $r_l\in[0,1]$. For each $n$ put
$$
 a_i=n^{-1/2}\sum_{l=1}^b\alpha_l\mathbf1_{\{1\leq i\leq\lfloor n r_l\rfloor\}},
 \qquad g(r)=\sum_{l=1}^b\alpha_l\mathbf1_{\{0<r\leq r_l\}} .
$$
Write $w_{h,i}=w_{h,i}(a)$, taking $w_{h,i}=0$ at negative $h$. Then
$$
 \sum_{h,i}w_{h,i}^2\longrightarrow\frac1p\int_0^1 g^2,\qquad
 \sup_{h,i}|w_{h,i}|\leq C n^{-1/2},\qquad
 \sum_{h,i}|w_{h+1,i}^2-w_{h,i}^2|\longrightarrow0 .
 \tag{CN9}
$$
Here constants may depend on $p$ and the fixed test. The first two assertions are immediate from (CN7)–(CN8) since $\sum_i(a_i-a_{i+1})^2=O(1/n)$. For the last assertion, Parseval as in (CN8) with the additional squared multiplier $|1-k(z)|^2=|1-z|^2/|1-pz|^2$ gives $\sum_{h\geq0,i}(w_{h+1,i}-w_{h,i})^2=O(1/n)$. The same order holds at $h=-1$. Cauchy–Schwarz proves the last assertion.

Choose constants $c,C$ so that $1/\mu_2<c<1/m<C$. Define a finite set
$$
 D_n=\{(h,i):\lceil n^{3/2}\rceil\leq h\leq n^3,\ -C h\leq i\leq-c h\}.
$$
Then
$$
 \sum_{(h,i)\notin D_n}w_{h,i}^2\longrightarrow0 .
 \tag{CN10}
$$
Indeed $\|P_h\|_2^2\leq C'(1+h)^{-1/2}$ and $\|\nabla P_h\|_2^2\leq C'(1+h)^{-3/2}$ by integrating $|k(e^{i\theta})|^{2h}\leq\exp(-c' h\theta^2)$ on $[-\pi,\pi]$, with an extra $|1-e^{i\theta}|^2$ for the second bound. In (CN7) use $\sum_i|a_i-a_{i+1}|\leq C'/\sqrt n$ and then the first bound for early times. The contribution is $O(n^{-1/4})$. At late times use $\|a\|_1\leq C'\sqrt n$ and the second bound, giving $O(n^{-1/2})$. In the intermediate range the vector $a_i-a_{i+1}$ is supported on $[0,n]$. For $i$ outside the stated cone, the needed $k$ in (CN7) has $|k-h/m|\geq c''h$ for all large $n$. A sum of $h$ geometric displacements has exponentially small probability there by the exponential moment bound in either direction. Using the $\ell^1$ bound for the difference vector and the same bound for the restricted kernel, then summing over $h$, proves (CN10).

## Step 3, proved. A single customer's path separates the cone

For each $n$ realize the evolution from clock time $-n^3-1$ to zero using the fresh independent geometric variables $G_j(u)$ in (CQ3). This can be done on an extension of the original clock process by sampling the independent-update variables conditionally on the observed transition at each tick. Indeed these are countable products of discrete spaces, and the conditional transition law given the whole past is exactly (CQ3). Equivalently first generate the initial queues, then those independent arrays and their deterministic outputs, then sample the original field conditionally on the initial queues and this finite time history of counts. In this realization the initial queues are independent of the fresh arrays, and all the original clock identities are retained.

Replace the $G_i(-h)$ in $D_n$ by independent copies, keeping all other variables of the driving arrays and the initial queues fixed. Denote the new queues at zero by $\widetilde L$. We claim
$$
 \overline{\mathbb P}\{\widetilde L_j=L_j(0)\text{ for every }j\geq1\}\longrightarrow1 .
 \tag{CN11}
$$
Use the customer with original index $1$, and let
$$
 P(u)=\min\{j:T_{j,1}>s+u\}.
$$
It is at station $P(u)$ after tick $u$. The station ergodic theorem on the vertical column of this fixed customer gives $P(-h-1)/h\to-1/\mu_2$ almost surely, also after biasing by $I$ and sampling $s$. Since $N_0(s)=0$, $P(0)\leq0$. With probability tending to one,
$$
 -c h<P(-h-1)\quad\text{for all } h\geq\lceil n^{3/2}\rceil .
 \tag{CN12}
$$
Thus every replacement at tick $-h$ is strictly behind customer $1$ at the beginning of that tick.

![A tagged path to the right of the replacement region](cone.svg)

The shaded stations supply the replaced services during a finite time interval. On (CN12) the tagged customer stays to their right and finishes at or to the left of station zero.

To justify the path argument, label the initial queues in order as in the original system, and at each tick in both systems serve in increasing customer order. This gives the required counts since (CQ3) moves the first $\min(n+a,z+G_j)$ available customers. A customer can pass through several stations in that tick. The resets $G_j=0$ infinitely often on the right ensure that a newly arriving customer cannot pass through infinitely many, since at such a station only an old customer can depart. The original labels are consistent with (CQ1). Suppose before a tick the customers with indices at most $1$ agree in both systems. They are all at or to the right of the tagged station. At that station at least one is old in both systems, so $z=1$ in both. The capacity and the number of these older customers served there agree. At every station strictly to its right all old customers have index at most $1$, and the incoming customers with such indices already agree by induction over the stations. Their departures therefore agree as well. Younger customers arriving in the same tick cannot affect this conclusion. This proves the induction over ticks on (CN12). At time zero, all customers strictly to the right of station zero have indices at most $1$ in both systems by order and $P(0)\leq0$. This proves (CN11). The tagged label is used only to check equality in the coupling. The recomputed counts $\widetilde L$ themselves are functions of the initial counts and the modified driving arrays alone.

## Step 4, proved. Conditional characteristic functions

The weighted conditional variance satisfies
$$
 \sum_{(h,i)\in D_n} w_{h,i}^2 V_i(-h)
 \ \longrightarrow\ \lambda\int_0^1 g(r)^2\,dr\qquad\text{in }L^1 .
 \tag{CN13}
$$
Indeed $V$ is a bounded function of the counts in (CN5), so the time averages of $V_0$ converge in $L^1$ to $p\lambda$ by time ergodicity. For a fixed averaging length $l$, replacing each $V_i(-h)$ by the mean of $V_i(-h-j)$ over $0\leq j<l$ costs $o(1)$ in the weighted sum over all indices by (CN9). The $L^1$ error of the resulting weighted sum relative to $p\lambda\sum w_{h,i}^2$ is bounded by $\sum w_{h,i}^2$ times the $L^1$ error of a single time average by stationarity. First take $n\to\infty$, then $l\to\infty$, and use (CN10). This proves (CN13).

Let $\mathcal A_n$ contain the initial queues at $-n^3-1$, all the original driving variables outside $D_n$ for these ticks, and all the independent replacements inside $D_n$. More precisely, take the sigma algebra generated by these data. Reveal the remaining original variables in $D_n$ in increasing tick order and within each tick in increasing station order. Every incoming batch is known before the current variable is exposed, because the infinite recursion from the left only uses already known variables. The original variable is then fresh independently of everything exposed. Thus the terms $w_{h,i}U_i(-h)$ in this order are martingale differences with conditional variances $w_{h,i}^2 V_i(-h)$, with initial information $\mathcal A_n$.

Here is the characteristic function argument, uniform for all complex $\mathcal A_n$-measurable $Q'$ of absolute value at most one. At each reveal the conditional expectation of
$$
 \exp\{\mathrm i w_{h,i} U_i(-h)+w_{h,i}^2 V_i(-h)/2\}
$$
differs from one by at most $C'|w_{h,i}|^3$ for all large $n$, by Taylor expansion and the uniform conditional third moment. Each partial product has absolute value bounded by $\exp(\sum_{h,i} w_{h,i}^2/2)$. Telescoping the expectations of these products multiplied by $Q'$ costs at most $C''\sup|w_{h,i}|\sum w_{h,i}^2=o(1)$. Use (CN13) to replace the cumulative variance by its deterministic limit and (CN10) with orthogonality to restore the omitted terms. It follows that
$$
 \overline{\mathbb E}\left[Q'e^{\mathrm i\langle a,X\rangle}\right]
 -\overline{\mathbb E}Q'\exp\left(-\frac{\lambda}{2}\int_0^1 g^2\right)\longrightarrow0
 \tag{CN14}
$$
uniformly in $Q'$. For the test $Q$ in (CN4), take the same function evaluated on $(\widetilde L_j)_{j\geq1}$ as $Q'$. It is measurable in $\mathcal A_n$ and agrees with $Q$ outside probability $o(1)$ by (CN11). This proves the finite-dimensional version of (CN4).

## Step 5, proved. Tightness and the lower bound for the remaining term

For every finite vector $a$ one has $\overline{\mathbb E}|\langle a,X\rangle|^4\leq C_p\|a\|_2^4$. To see this, truncate the errors in (CN7) to a finite set and take successive martingale differences in the order of Step 4 with the other driving variables given at the outset. If $T$ is the accumulated sum and the next term is $wU$, then the first-order term in the expansion of $(T+wU)^4$ has mean zero. The remaining added expectation is bounded by $C_p(w^2\overline{\mathbb E}T^2+w^4)$, by the uniform moments and $|w|^3|T|\leq(w^2T^2+w^4)/2$. Since all second moments of partial sums are bounded by $C_p\sum w^2$, summation gives the claim by (CN8) and Fatou along a subsequence of the $L^2$ convergence. For polygonal increments between $r$ and $t$ the coefficient vector has squared norm at most $|r-t|$, using that the weights of fractional cells are between zero and one before division by $\sqrt n$. This gives tightness by the fourth-moment continuity criterion. The replacement of step paths by polygonal ones also costs $o_{\overline{\mathbb P}}(1)$ in the supremum norm by the fourth moment and a union bound.

With $Q=1$ the finite-dimensional result and tightness give the stated Brownian limit. For general $Q$ the finite complex measures $\overline{\mathbb E}[Q\mathbf1_{\{X^{[n]}\in\cdot\}}]$ have variation dominated by the tight path laws. Along every sequence one may pass to a subsequence on which their total masses converge and their real and imaginary positive and negative parts converge weakly. By (CN14) the limiting complex measure has the finite-dimensional transforms of its total mass times Brownian law. Uniqueness on the path space, by restriction to rational times, gives (CN4).

Finally $F^{[n]}$ differs from $(L(0)-\beta)^{[n]}$ in supremum norm by at most $p/(m\sqrt n)$ by telescoping. On any subsequence on which $Y^{[n]}(1)$ converges in distribution, $F^{[n]}(1)$ is tight by (CN2). Pass further so it converges to a law $\nu$. By (CN4) the latter variable and $X^{[n]}(1)$ converge jointly to the product of $\nu$ and $\mathcal N(0,\lambda)$. This proves the convolution statement for their difference. Each such convolution has second moment at least $\lambda$, allowing infinity. A subsequence with bounded second moments has a weakly convergent further subsequence, and lower semicontinuity gives the asserted limit inferior.

## Scope

The Brownian limit proved here concerns the linear part $X$. It does not identify the law of $F^{[n]}$ or of the horizontal Busemann sums. By (CN4) the linear part is separated from precisely the spatial observable in the sufficient condition of [CQ, part 3](clock.md). The formula for $Y$ involves the whole history of the excess queue lengths. Controlling that term jointly with the service errors remains open.
