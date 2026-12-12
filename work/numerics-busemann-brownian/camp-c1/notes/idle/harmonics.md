# Joint clock harmonics

Use [the cut notation](cuts.md) for two proper lower sets $S,D$ containing $x$ and excluding $y$. Put $f=B(x,y)$, $T=T_{x,S}$, $V=T_{x,D}$ and $A(\mu)=T_{x,S}(R_{D,\mu}U)$. Write $e(s)=\exp(2\pi\mathrm i s)$, $q_S(k)=\sum_{v\in S} k_v$ for each finitely supported integer array $k$, and $\widehat f(k)=\mathbb E[f\overline{\chi_k}]$ in the product Fourier basis of [Proposition 5](cuts.md).

**Proposition 6.** Proved at author level. For all nonzero integers $m,n$,
$$
\begin{aligned}
 \Gamma_{mn}&=\mathbb E e(mT-nV)\\
 &=4\pi^2 mn\sum_{q_S(k)=m,\ q_D(k)=n}|\widehat f(k)|^2\\
 &=\frac{n}{m}\mathbb E\left|\int_0^1 e(mA(\mu)-n\mu)\,d\mu\right|^2\,.
\end{aligned}
\tag{IH1}
$$
In particular $\Gamma_{mn}$ is real with the weak sign of $mn$, and the covariance of $\sin(2\pi m T),\sin(2\pi n V)$ equals $(\Gamma_{mn}-\Gamma_{m,-n})/2$. For $m,n>0$ this is nonnegative. The raw covariance also satisfies
$$
 \operatorname{Cov}(T,V)=\tfrac12\mathbb E\int_0^1\!\int_0^1
 \phi(\{A(\mu)-A(\nu)\})\,d\mu\,d\nu\,,
 \qquad \phi(u)=u(1-u)\,.
\tag{IH2}
$$

**Proof, proved.** Define $P_{S,m}h=\int_0^1 h(R_{S,\lambda}U)e(-m\lambda)\,d\lambda$. On each basis element it retains exactly the frequency $q_S(k)=m$, so these are commuting orthogonal projections. By [the crossing threshold (IC1)](cuts.md),
$$
 P_{S,m} f=-\frac{e(mT)}{2\pi\mathrm i m}\quad(m\ne0)\,.
$$
Indeed the changing part including its constant of centering is $\{T+\lambda\}-1/2$. Thus $(4\pi^2 mn)^{-1}\Gamma_{mn}=\mathbb E[(P_{S,m} f)\overline{(P_{D,n} f)}]=\|P_{S,m}P_{D,n}f\|_2^2$. Parseval gives the middle line of (IH1), and applying the second projection to the displayed expression for the first gives the last line. Uniform marginals and the sine product identity prove the sine assertion.

By [the double projection (IC2)](cuts.md), $\operatorname{Cov}(T,V)=\|Q_D T\|_2^2$. Conditional variance under rotation by $D$ gives
$$
 \|Q_D T\|_2^2=\tfrac12\mathbb E\int_0^1\!\int_0^1|A(\mu)-A(\nu)|^2\,d\mu\,d\nu\,.
$$
From (IC1) and invariance, $T(R_{S,\lambda}U)=\{T(U)+\lambda\}$ for almost every pair $(U,\lambda)$. Rotate by $S$ independently in this last double integral, using commutation of rotations. The uniform average of $(\{a+\lambda\}-\{b+\lambda\})^2$ is $\phi(\{a-b\})$. This proves (IH2).

## A finite formula for two horizontal cuts

Proved at author level. Take $x=(0,0)$, $S=\{w:w_2<d\}$ and $D=\{w:w_2<h\}$ with integer $1\leq d<h$. Almost surely $A$ has a finite step-function representative on $[0,1)$, and if nonconstant, the distinct values are encountered once in increasing cyclic order on the circle. More precisely, let $\gamma$ run over finite paths up to first entry to row $d$. Write $z(\gamma)$ for the endpoint, $p(\gamma)$ for the fractional increment across the final edge, and $l(\gamma)$ for the sum of integer parts $\lfloor B(v,w)\rfloor$ along the path. Put $b_z=1-T_{z,D}$. Then
$$
 A(\mu)=\min\{p(\gamma):l(\gamma)+\mathbf1_{\{\mu\geq b_{z(\gamma)}\}}=M(\mu)\}\,,
 \qquad
 M(\mu)=\min_\gamma\big(l(\gamma)+\mathbf1_{\{\mu\geq b_{z(\gamma)}\}}\big)
 \tag{IH3}
$$
for almost every $\mu$. Only paths with $l\leq1$ are needed in these minima.

**Proof, proved.** The number of paths with $l\leq1$ is finite almost surely. Indeed $l$ is the loss in integer terminal score from the optimum, by (IP2) in [labels.md](labels.md) applied to the [stabilized coupling (IS2)](stabilization.md). Under the identification in that proof the integer terminal scores tend to minus infinity with the column by Step 2 of Proposition 1 in [labels.md](labels.md), using the independently randomized real reference phase at row $d$. Equivalently, the phase shifts all top heights by the same bounded amount and the summable tail proof of that step is unchanged. Each fixed endpoint has only finitely many paths from $x$. At least one path has $l=0$.

Under rotation of $D$ the real increment for an edge $(v,w)$ inside $D$ changes by the integer $-\mathbf1_{\{\mu\geq b_v\}}+\mathbf1_{\{\mu\geq b_w\}}$ by (IC1). Its fractional part does not change. These shifts telescope on every $\gamma$. The minimum new loss is zero by recovery and the minimizing paths are precisely those with every real increment below one in the rotated field. Formula (IH3) now follows from Step 3 of Proposition 4 in [cuts.md](cuts.md). The original paths with zero loss ensure $M\leq1$, giving the truncation.

Let $b$ be the maximum of $b_{z(\gamma)}$ among the zero loss paths. It belongs to $(0,1)$ almost surely since the clocks are marginally uniform and there are countably many possible endpoints. Up to $b$, the admissible paths are the zero loss paths whose clocks have not switched. Their minimum $p$ is nondecreasing. From $b$ onwards all zero loss paths enter together with those loss-one paths whose clocks have not switched. The minimum is again nondecreasing and by the end equals the original minimum. Thus from $b$ the values are at most the original minimum, and before $b$ they are at least this minimum. This proves the increasing cyclic order.

Proved at author level. If there are exactly two distinct values with separation $a$ and masses $b,1-b$, the contributions inside the expectations in (IH1) and (IH2), including their prefactors, are respectively
$$
 \frac{4\sin^2(\pi ma)\sin^2(\pi nb)}{\pi^2 mn},\qquad \phi(a)\phi(b)\,.
$$
This follows by integrating each exponential on its circle interval and using the two masses in the double integral. If $a,b$ happened to be independent uniforms, the first expression would have mean $1/(\pi^2mn)$ and the second $1/36$. No such independence is assumed here.

## What remains

For a sequence of separating cuts $S_i$ and a fixed positive $m$, $f$ has scalar product $1/(2\pi m)$ with each $-\sin(2\pi m T_{x,S_i})$. This follows from projecting $f$ and integrating $-(u-1/2)\sin(2\pi m u)$ over $[0,1]$. A linear upper bound on the variance of the sum of such sine tests over the $n$ successive vertical boundaries between $0$ and $ne_1$ would prove a linear variance lower bound by Cauchy–Schwarz. This bound and the covariance estimate (I3) of [06](../../results/06-idle/proof.md) both remain open.
