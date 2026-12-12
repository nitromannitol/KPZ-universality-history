# A coupling on one side of one station

Let $x=(x_i)_{i\in\mathbb Z}$ be a stationary ergodic sequence of nonnegative random variables with finite second moment and mean $\beta>0$. Put $X_i=x_i-\beta$, $S_0=0$ and $S_j=\sum_{i=1}^j X_i$ for $j\geq1$. Write $P$ for the law of $x$. The probability $P^*$ with density $x_0/\beta$ relative to $P$ samples the sequence with **size bias** at zero.

Consider a coupling of the positive coordinates $(x_j)_{j\geq1}$ of $P$ with those $(x_j^*)_{j\geq1}$ of $P^*$. On this probability space put
$$
 \Delta_k=\sum_{j=1}^k(x_j^*-x_j),\qquad D=\sup_{k\geq0}|\Delta_k| .
$$
Use $E$ for expectation, with the law or coupling determined by the arguments. The condition to be tested is
$$
 E D<\infty,\qquad \Delta_k\longrightarrow \Delta_\infty\ \text{in }L^1
 \tag{CF1}
$$
for some coupling and some random variable $\Delta_\infty$. No bound on the time of the last discrepancy is required.

**Theorem CF, conditional on (CF1).** For the above sequence one has
$$
 \lim_{n\to\infty}n^{-1}E S_n^2
 =E X_0^2+2\beta E\Delta_\infty=:b\geq0 .
 \tag{CF2}
$$
The polygonal interpolation of $S_j/\sqrt n$ at $j/n$ for $0\leq j\leq n$ converges in law on $C[0,1]$ to $\sqrt b\,W$ for standard Brownian motion $W$. In the example of [CQ](clock.md), using $P=\nu_\beta$ of [CL](limit.md), the horizontal Busemann limit in (CQ4) follows with variance parameter $\mu_1^2 v b$.

A sufficient condition for (CF1) is
$$
 E[X_0 f(x_1,\ldots,x_r)]\leq0
 \quad\text{for every integer }r\geq1\text{ and bounded increasing }f .
 \tag{CF3}
$$
Here increasing means coordinatewise nondecreasing. In particular one may restrict the finite test $a(M,r)$ of [CC](criterion.md) to the coordinates $1,\ldots,r$. Another sufficient condition for (CF1) is a finite expected sum of absolute discrepancies $\sum_{j\geq1}|x_j^*-x_j|$ under some coupling, with either sign allowed at each site. For either hypothesis the strict inequality
$$
 \beta E\Delta_\infty>-\tfrac12 E X_0^2
 \tag{CF4}
$$
still has to be decided to settle the nondegenerate limit.

The proof replaces a covariance of an exponential with the expected change of that exponential under size bias. The first-order change is an integrable coupling variable times the original exponential. Ergodicity separates the two factors in the limit, even though the coupling has no independence hypothesis. A recurrence for the positive part of the maximum controls tightness using only the first moment of $D$.

## Step 1, proved. The increasing test suffices

Suppose (CF3) holds. Then the size-biased law of the positive coordinates is stochastically dominated by the original one under coordinatewise order. To see the coupling explicitly, first take finitely many coordinates and truncate and round them down to a common finite ordered grid. For every upper set the mass from $P^*$ is at most the mass from $P$ by (CF3). Match the mass at each grid vector of $P^*$ to the vectors above it under $P$. The finite flow criterion holds because every set of source vectors has total mass at most the $P^*$-mass of its upward closure, and hence at most the $P$-mass of that closure. Extend a matching to the two full sequences using their conditional distributions given the discretized vectors. Send the number of coordinates and truncation level to infinity and the mesh to zero. Tightness follows from the fixed marginals. Every subsequential weak limit has $x_j^*\leq x_j$ almost surely for all $j$, as seen on each fixed coordinate by the vanishing mesh and tight marginal tails.

Let $c_j=E[X_0 X_j]$. Under this coupling $c_j=\beta E[x_j^*-x_j]\leq0$ for $j>0$. Nonnegativity of $n^{-1}E S_n^2=c_0+2\sum_{j=1}^{n-1}(1-j/n)c_j$ gives $\sum_{j\geq1}|c_j|\leq c_0/2$ by monotone convergence. Thus the sum of absolute discrepancies has finite expectation, proving (CF1). The assertion on restricted finite tests follows from the same first moment convergence as in [CC, Step 1](criterion.md).

## Step 2, conditional on (CF1). Variance and a separation estimate

For every coupling as above,
$$
 \sum_{j=1}^k c_j=\beta E\Delta_k .
$$
Consequently the identity $E S_n^2=n c_0+2\beta\sum_{k=1}^{n-1}E\Delta_k$ gives (CF2) by Cesàro averaging, without absolute summability.

Fix a positive integer $d$, a bound $A$ and a positive integer $n$. We use real weights bounded by $A$ that are constant on at most $d$ consecutive intervals of positive integer sites, and zero beyond $n$. For every such array $w$ set
$$
 F_n(w)=\exp\bigg(\frac{i}{\sqrt n}\sum_{j=1}^n w_j X_j\bigg).
$$
For every fixed integrable variable $Z$ on the coupling,
$$
 \sup_w |E[Z F_n(w)]-E Z\, E F_n(w)|\longrightarrow0 .
 \tag{CF5}
$$
One can first replace $Z$ by its conditional expectation given the ordinary sequence of positive coordinates and then truncate this function. For a fixed shift $h\geq0$ of that sequence, the $L^1$ difference between $F_n(w)$ and its shifted version is at most $2d A h E|X_0|/\sqrt n$, by moving each interval of weights. Thus $E[Z F_n(w)]$ changes by $o(1)$ uniformly in $w$ when shifting the bounded function $Z$ alone by $h$, using stationarity to shift both factors together. Averaging over $0\leq h<H$ and taking $n\to\infty$ first proves (CF5) by the ergodic theorem as $H\to\infty$. The same assertion holds for $Z=X_0^2$ on the ordinary two-sided sequence. The projection onto positive coordinates uses no stationarity of the coupling.

## Step 3, conditional on (CF1). Summing successive characteristic function differences

Choose $w_j=w(j/n)$ from a fixed bounded step function on $[0,1]$ with finitely many jumps and constant values on intervals of the form $(s,t]$. For $1\leq l\leq n+1$ write
$$
 F_l=\exp\bigg(\frac{i}{\sqrt n}\sum_{j=l}^n w_j X_j\bigg),\qquad \phi_l=E F_l .
$$
In this step $F_l$ denotes a suffix of the array at the fixed size $n$. Taylor expansion at zero gives
$$
 \phi_l-\phi_{l+1}
 =\frac{i w_l}{\sqrt n} E[X_l F_{l+1}]
  -\frac{w_l^2}{2n} E[X_l^2 F_{l+1}]+o(1/n)
 \qquad (l\leq n) .
 \tag{CF6}
$$
The error is uniform in $l$ by the integrability of $X_0^2$, since the factor multiplying $X_l^2/n$ in the remainder is bounded by a constant times $\min(1,|X_l|/\sqrt n)$. After translating $l$ to zero, (CF5) gives $E[X_l^2 F_{l+1}]=c_0\phi_{l+1}+o(1)$ uniformly in $l$.

For the first term use the coupling after the same translation. Denote by $F_{l+1}^{\rm ord}$ the ordinary suffix exponential on the coupled positive coordinates and put
$$
 V_l=\sum_{j=1}^{n-l}w_{l+j}(x_j^*-x_j).
$$
Then $|V_l|\leq2d A D$ for suitable fixed $d,A$ depending only on the step function, and
$$
 E[X_l F_{l+1}]
 =\beta E\big[F_{l+1}^{\rm ord}(e^{i V_l/\sqrt n}-1)\big]
 =\frac{i\beta}{\sqrt n} E[F_{l+1}^{\rm ord} V_l]+o(n^{-1/2})
 \tag{CF7}
$$
uniformly in $l$. The last remainder after multiplication by $\sqrt n$ is bounded in absolute expectation by a constant times $E[D\min(1,D/\sqrt n)]$.

Discard the final $\lceil\sqrt n\rceil$ sites of each interval of constant weight for the next approximation only. For the remaining $l$ the first partial sum in $V_l$ ends at a distance at least $\sqrt n$ from $l$, and all later sums are differences of partial sums with both indices at least $\sqrt n$. Thus $\|V_l-w_l\Delta_\infty\|_1=o(1)$ uniformly there by (CF1). Formula (CF5) for $Z=\Delta_\infty$ gives
$$
 E[F_{l+1}^{\rm ord} V_l]=w_l E\Delta_\infty\,\phi_{l+1}+o(1) .
$$
At the $O_w(\sqrt n)$ discarded sites the left side is bounded uniformly. Combining (CF6) and (CF7) therefore gives
$$
 \phi_l=(1-b w_l^2/(2n))\phi_{l+1}+e_l,\qquad
 \sum_{l=1}^n|e_l|\longrightarrow0 .
$$
Since $\phi_{n+1}=1$ and $b\geq0$, iteration gives $\phi_1\to\exp(-b\int_0^1 w^2/2)$. This proves the finite-dimensional limits at the mesh by taking arbitrary linear combinations of interval indicators.

## Step 4, conditional on (CF1). A truncated maximum estimate

Fix either sign $\epsilon\in\{1,-1\}$. Put $M_n=\max_{0\leq j\leq n}\epsilon S_j$. For the suffix starting at site 1 let $M_k^*$ be the analogous maximum under the coupling with centered coordinates $x_j^*-\beta$. In particular $|M_k^*-M_k|\leq D$. By stationarity, $M_{k+1}$ has the law of $(\epsilon X_0+M_k)^+$ in the ordinary process. For $u\geq0$, $z\in\mathbb R$ and $K\geq0$,
$$
 ((u+z-K)^+)^2\leq ((u-K)^+)^2
 +2z(u-K)^++z^2\mathbf1_{\{u+|z|>K\}} .
$$
This follows by integrating the derivative of the square of the positive part, which is Lipschitz with constant two. The covariance term with $z=\epsilon X_0$ has absolute expectation at most $2\beta E[D\mathbf1_{\{M_k+D>K\}}]$ by the size bias and the coupling. All terms are integrable by the second moment of the ordinary sequence at fixed $k$, Cauchy–Schwarz and (CF1). Summing for $0\leq k<n$ gives
$$
 E[((M_n-K)^+)^2]\leq n E[X_0^2\mathbf1_{\{M_n+|X_0|>K\}}]
       +2n\beta E[D\mathbf1_{\{M_n+D>K\}}].
 \tag{CF8}
$$
The first term uses the ordinary law and the second uses the coupling. At $K=0$ this proves $E M_n^2\leq C n$ with $C=c_0+2\beta E D$. At $K=B\sqrt n$ the right side divided by $n$ tends uniformly in $n$ to zero as $B\to\infty$. Indeed both event probabilities tend uniformly to zero by the maximum bound and tightness of the fixed $|X_0|$ and $D$. The multiplying variables $X_0^2$ and $D$ are integrable. It follows that $M_n^2/n$ are uniformly integrable, using $u^2\mathbf1_{\{u>2K\}}\leq4((u-K)^+)^2$.

To deduce tightness, take blocks of $\lceil n\delta\rceil$ consecutive steps and use both signs on each block with stationarity. For every fixed $\eta>0$, the union bound for a block maximum exceeding $\eta\sqrt n$ over at most $1+1/\delta$ blocks has limsup as $n\to\infty$ tending to zero with $\delta\downarrow0$. Indeed the threshold divided by the square root of the block length grows as $\eta/\sqrt\delta$, so uniform integrability gives a probability $o(\delta)$ per block. Extend the last block if necessary. Two polygonal times at distance at most $\delta$ lie in at most two neighboring blocks, and on the complementary event their values differ by at most $4\eta$ after scaling. This proves tightness. The fixed-time interpolation errors tend to zero by the second moment, proving the claimed path limit.

The hypotheses on the ordinary sequence for $P=\nu_\beta$ follow from [CN, Step 1](noise.md) and CL. The transfer then follows from CQ.

## What remains

The proof gives neither a coupling satisfying (CF1) for the Busemann law nor a sign decision in (CF4). It does show that it suffices to give such a coupling on just one side of the distinguished queue.
