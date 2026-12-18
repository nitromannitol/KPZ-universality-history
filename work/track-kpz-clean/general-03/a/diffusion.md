# Brownian heights with a sum of exponential drifts

Let $(B_i)_{i\in\mathbb Z}$ be independent two-sided standard Brownian motions. Fix a nonzero finite positive measure $\nu$ supported in $[\alpha,\beta]$ with $0<\alpha\leq\beta<\infty$. Put
$$
 g(x)=\int e^{-\gamma x}\,\nu(d\gamma),\qquad
 V(x)=\int e^{-\gamma x}\frac{\nu(d\gamma)}{\gamma}.
$$
For heights indexed by $\mathbb Z$ use the evolution
$$
 dh_i=dB_i+g(h_i-h_{i-1})\,dt.
 \tag{BD1}
$$
Use the increasing limit from a finite left boundary with zero drift there. For $z>0$ let $\pi_z$ have density proportional to $\exp(-zx-V(x))$ on $\mathbb R$, and let $q(z)$ and $D(z)$ be its mean and variance.

**Theorem BD, proved for the hypotheses and conditional on Theorem 1.1 of [the scale draft](../../manuscript/scale/scale.tex) for the limit.** Equation (BD1) has all the properties in Section 1 of that draft at every $d\in\mathbb R$. Its stationary slopes are independent with common law $\pi_z$, where $q(z)=d$. The mean rate is $b(d)=z$, the spatial variance rate is $D=D(z)$ and $b''(d)>0$. Thus for each finite list of initial profiles and starting times of Theorem 1.1 the conclusions there hold with
$$
 v=D^{-1},\qquad S\sim (D^2 b''(d)T/2)^{1/3},\qquad W_0=2S^2/D.
$$
The error of evolving the maximum of three inputs is at most $\log(3)/\alpha$ pathwise at all sites and times.

The proof below uses scalar Brownian reversal for equilibrium. The remaining specialized inputs for the conditional limit are those of Theorem 1.1. When $\nu$ has more than one point in its support, no exponential change $u_i=\exp(c h_i)$ with $c>0$ makes the drift linear in $u_i,u_{i-1}$. Indeed linearity would require $g(x)$ to equal $A+B e^{-cx}$. Its limit at positive infinity forces $A=0$, whereas $(\log g)''$ is the positive variance of $\gamma$ under the probability proportional to $e^{-\gamma x}\nu(d\gamma)$. This verifies the distinction from the linear stochastic heat equation construction. No assertion about other notions of integrability is needed.

## Proof

**Proved step 1. Construction and comparison.** Allow every height of at most linear growth in absolute value. On sites $i\geq-m$ start the leftmost site with Brownian increments only. Then solve successively to the right after subtracting the Brownian paths. These scalar equations are locally Lipschitz, the drift is nonnegative, and on each bounded time interval the predecessor is bounded above while the current site is bounded below by its initial value plus its Brownian increment. This gives global solutions. Scalar comparison gives order, translation by constants and increase as the left boundary recedes.

Here is a pathwise bound uniform in $m$. Over $[s,s+T]$ put $b_i(t)=B_i(t)-B_i(s)$ and $y_i(t)=\exp(\beta(h_i(t)-b_i(t)))$. For all $i$,
$$
 \dot y_i\leq C_i (y_i+y_{i-1}),\qquad
 C_i=\beta \nu(\mathbb R)\exp\{\beta\sup_{s\leq t\leq s+T}|b_{i-1}(t)-b_i(t)|\}.
$$
Use the weighted geometric mean with weight $\gamma/\beta$ at the predecessor, and omit the predecessor at the left boundary. Almost surely $C_i\leq C(s,T)(1+|i|)^{1/2}$ simultaneously, by the Brownian maximum bound and summability. Taking integer intervals first gives this for all finite intervals by increasing $C(s,T)$. If $|h_i(s)|\leq L(1+|i|)$, a supersolution is
$$
 \bar y_i(t)=\exp\{M(t)+A(t)(1+|i|)\},\qquad A(t)=\beta L+t-s,\qquad M(s)=0.
$$
Choose $M'$ constant at least $C(s,T)^2(1+e^{\beta L+T})^2$, using $u+C^2\geq C\sqrt u$ for $u\geq0$. Order on every finite prefix gives the upper bound. The Brownian lower bound remains valid. Thus the increasing limit is finite and linearly bounded on each bounded time interval. Pass to the integral equation at each site using these bounds on it and its predecessor. The paths are continuous.

The maps are measurable and depend only on the Brownian increments of their interval. They commute with constants and integer spatial translations. For composition, evolving the full intermediate height dominates every evolution with a common left cutoff. Conversely fix a cutoff on the second interval and a terminal site. Only finitely many intermediate values enter and dependence on them is continuous. Approximate these by the first evolution with a cutoff farther left. The evolution through both intervals with that farther cutoff dominates this trial by the nonnegative drift at the second cutoff. Pass to the limit, then send the second cutoff to the left. Local comparison in a moving cylinder follows by scalar comparison on each interval of constant interior site set, since every required predecessor outside belongs to the collar. At each entry time use the collar order. Width $2+|v|$ suffices at speed $v$. The independent noise has the required space and time symmetries.

**Proved step 2. Maxima.** Given two or three evolutions $h^j$ in common noise put $w_i=\alpha^{-1}\log\sum_j e^{\alpha h_i^j}$ and $p_{ij}=e^{\alpha(h_i^j-w_i)}$. After subtracting the common Brownian motion the derivative of $w_i$ is the weighted average of the drifts. Since
$$
 e^{-\alpha(w_i-w_{i-1})}=\sum_j p_{ij} e^{-\alpha(h_i^j-h_{i-1}^j)},
$$
convexity of the power $\gamma/\alpha$ bounds $g(w_i-w_{i-1})$ by that average. The same supersolution comparison holds on each finite prefix, with zero drift at the leftmost site. Initially $w_i$ dominates the maximum and at all times it exceeds that maximum by at most $\log(3)/\alpha$. Take the increasing limit.

**Proved step 3. An equilibrium input.** On a finite chain start with independent increments $\eta_i=h_i-h_{i-1}$ of law $\pi_z$, independent of future noises. At the leftmost site take Brownian increments of drift $z$. We prove that at every fixed time $T$ the spatial increments remain independent with the same law and the last site's temporal increments over $[0,T]$ are Brownian with drift $z$, independent of that final increment vector.

For one step write $P$ for the centered Brownian input from the predecessor and $Q$ for the independent site noise. The gap satisfies
$$
 d\eta=d(Q-P)+f(\eta)\,dt,\qquad f=g-z.
$$
Its stationary density $\pi_z$ has logarithmic derivative $f$, and its stationary process is reversible. For completeness restrict to paths staying in $(-n,n)$ on $[0,T]$. Relative to variance-two Brownian motion started from Lebesgue measure, its path density there is proportional to
$$
 \exp\left\{\tfrac12 F(\eta(0))+\tfrac12 F(\eta(T))
 -\int_0^T \left(\tfrac12 f'(\eta(t))+\tfrac14 f(\eta(t))^2\right)dt\right\},
 \qquad F(x)=-zx-V(x).
$$
This is the bounded stopped Brownian drift formula and Itô's formula, since $F'=f$. Brownian paths with Lebesgue initial measure are invariant under reversal by the symmetric Gaussian transition densities. The density and the restriction are unchanged. Let $n\to\infty$ by nonexplosion. This proves both assertions.

In reversed time the process
$$
 D_s=\eta(T-s)-\eta(T)-\int_{T-s}^T f(\eta(t))\,dt
$$
is variance-two Brownian motion independent of $\eta(T)$. The sum $E=P+Q$ is independent of the gap path. The outgoing height has reversed increments
$$
 h_i(T)-h_i(T-s)=zs+\tfrac12\big(E(T)-E(T-s)-D_s\big).
$$
Hence the outgoing motion is Brownian with drift $z$ and independent of the final gap. At each successive site the incoming motion is independent of all preceding final gaps by induction. The next initial gap and the next noise are independent of all the variables already used. This proves the joint assertion.

**Proved step 4. Removing the inlet.** Couple the finite chain of step 3 with the one of step 1 on the same initial row and noises. Write $\delta_i$ for the former height minus the latter and $\eta_i$ for the gap in the former. Order gives $\delta_i\geq0$ and $\delta_{-m}(t)=zt$. Convexity and decrease of $g$ give
$$
 \dot\delta_i=g(\eta_i)-g(\eta_i-\delta_i+\delta_{i-1})
 \leq |g'(\eta_i)|\delta_{i-1}.
$$
For each $T<\infty$ and each finite moment order $k\geq1$, the $k$-norm of $\sup_{t\leq T}|g'(\eta_i(t))|$ is bounded uniformly in $m,i$. Indeed $|g'|\leq\beta g$, $g(\eta_i(0))$ has all moments since $V\geq g/\beta$, and the fluctuation of the gap over $[0,T]$ is bounded by the sum of two Brownian suprema after centering. Apply Hölder and the Gaussian tail bound. For each fixed terminal index $j$ the probability of a rate larger than $m^{1/2}$ up to $j$ is at most $C(T,z,\nu,k)(m+|j|)m^{-k/2}$. Off that event iteration gives
$$
 \sup_{t\leq T}\delta_j(t)
 \leq zT\frac{(T\sqrt m)^{m+j}}{(m+j)!}\longrightarrow0.
$$
Consequently the limit of step 1 from the product row has that same row law at each fixed time and Brownian temporal increments of drift $z$ at each fixed site. Independent future noise and the composition rule give stationary space-time increments. The moment and unit oscillation conditions follow from independence and exponential tails of the spatial increments and the Brownian temporal law, uniformly on compact $z$ intervals in $(0,\infty)$. The ordinary functional central limit theorem gives the Brownian row limit.

**Proved step 5. The curvature.** The normalizing integral and all its derivatives converge locally uniformly in $z>0$. We have $q'(z)=-D(z)<0$. As $z\downarrow0$ the normalizing integral diverges and the first absolute moment on the negative half-line stays bounded before normalization. Thus $q(z)\to+\infty$. As $z\to\infty$ the mass above every fixed $a$ vanishes by comparison with $[a-2,a-1]$, and the positive first moment tends to zero by the same comparison. Thus $q(z)\to-\infty$.

Write $\eta\sim\pi_z$. Integrating the derivative of the density gives $\mathbb E g(\eta)=z=b(d)$. Differentiating under the integral with respect to $-z$ gives
$$
 \mathbb E R(\eta)=\mathbb E[\eta R(\eta)]=0,\qquad
 D(z)^2 b''(d)=\mathbb E[\eta^2 R(\eta)],\qquad
 R(x)=g(x)-b(d)-b'(d)(x-d).
$$
For the second identity differentiate the zero covariance of $R$ with $\eta$ once, using $d'(-z)=D(z)$. The strictly convex residual diverges at both ends since $b'(d)=-1/D(z)$. It takes negative values by its zero mean, so has two roots $a_1<a_2$. Replacing $\eta^2$ by $(\eta-a_1)(\eta-a_2)$ preserves the last expectation and makes the integrand strictly positive except at the roots.
