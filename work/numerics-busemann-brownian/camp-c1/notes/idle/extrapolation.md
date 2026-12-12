# Extrapolating two events for a convex function of independent uniforms

This argument concerns finite products of uniform laws on $[0,1]$. Write $\mathbb P$ for product probability. The same argument applies to maxima of any finite collection of path scores with deterministic rewards. Conditional deterministic rewards are allowed when the probabilities used in the bound are conditional as well.

**Theorem 27. Author proof pending checks.** Suppose $F:\mathbb R^N\to\mathbb R$ is convex and $|F(x)-F(y)|\le\sum_i|x_i-y_i|$ for all $x,y$. Suppose $a\le b$, and
$$
 \mathbb P\{F\le a\}\ge p,\qquad \mathbb P\{F\ge b\}\ge p
 \qquad (0<p\le1).
$$
For every $t\ge0$ there is an absolute numerical $C$ independent of $N,a,b,p,t$ such that, with $L=\log(2/p)$,
$$
 \mathbb P\{F\ge b+t(b-a)-C(1+t)^2 L\}
       \ge \exp\{-C(1+t)^2 L\}.
 \tag{IE1}
$$
More generally, if $x\in E^-,y\in E^+$ range over two events of probabilities at least $p$ in the cube, then with at least the same probability a uniform point is within $\ell^1$ distance $C(1+t)^2 L$ of the set
$$
 \{(1+t)y-tx:x\in E^-,\ y\in E^+\}.
 \tag{IE2}
$$
One can use the closed enlargement in this assertion.

In particular, if $F_n$ satisfy the hypotheses in dimensions $N_n$, $s_n\to\infty$, $c_n$ are constants and $(F_n-c_n)/s_n$ converges in distribution to a nonconstant real random variable, the limit has unbounded upper support. Indeed take two continuity points with strictly positive limiting lower and upper probabilities and apply (IE1) to the corresponding thresholds with $t$ arbitrarily large and fixed. A maximum of affine functions with coefficients of absolute value at most one satisfies the hypotheses. This includes ordinary passage times, maxima over starting sets, maxima with terminal rewards and maxima restricted to deterministic tubes.

## Proof

**Step 1. A one-dimensional modification.** Let $Q$ be the quantile map of an absolutely continuous law on $[0,1]$ with finite relative entropy $h$ with respect to the uniform. For $0<\delta\le1/4$ there exists an increasing absolutely continuous bijection $q:[0,1]\to[0,1]$ with
$$
 |q'-1|\le 2\delta,\qquad
 \int_0^1(q'-1)^2\le C h,\qquad
 |q(u)-Q(u)|\le C\delta^{-1}h\quad\text{for a.e. }u .
 \tag{IE3}
$$
To verify this let $f$ denote the density. At a.e. $u$, the derivative $R(u)$ of $Q$ exists and equals $1/f(Q(u))$. Indeed $Q$ sends uniform measure to $f(x)\,dx$, so for almost every $u$ the distribution function has finite strictly positive derivative at $Q(u)$. At such a point of continuity of $Q$ the inverse derivative formula applies by taking differences. The exceptional discontinuities of a monotone function have zero length.

The integral of $R$ is at most one, since $Q$ is nondecreasing with values in $[0,1]$. The possible missing mass, which includes endpoint gaps, satisfies
$$
 0\le Q(u)-\int_0^u R(v)\,dv\le1-\int_0^1 R(v)\,dv
$$
at continuity points. Moreover
$$
 h=-\int_0^1\log R(u)\,du
   =\int_0^1(R-1-\log R)\,du+1-\int_0^1 R\,du .
$$
Let $d$ be $R-1$ clipped to $[-\delta,\delta]$. For $r>0$, writing $d_r$ for the analogous clipping at $r$,
$$
 |r-1-d_r|\le C\delta^{-1}(r-1-\log r),\qquad
 d_r^2\le C(r-1-\log r).
$$
This follows from the quadratic lower bound on $r-1-\log r$ for $0<r\le2$ and a positive linear lower bound for $r\ge2$. Define $q(u)=\int_0^u(1+d(v)-\overline d)\,dv$ with $\overline d=\int_0^1d$. The bounds just proved give $|\overline d|\le C\delta^{-1}h$ and (IE3). All these choices are measurable in the conditional density when a measurable version is used, since the quantile is an inverse of its integral and derivatives can be taken by a sequence of difference quotients.

**Step 2. Sequential sampling.** Write $X,Y$ for points under the uniform laws conditioned on $E^-,E^+$ respectively. Sample them with common independent uniforms $U_i$ by their successive conditional inverse distribution functions, in increasing coordinate order. Thus $X_i=Q_i^-(U_i)$ and $Y_i=Q_i^+(U_i)$, where $Q_i^\pm$ are determined by the respective histories before $i$. All conditional laws are absolutely continuous almost surely by the original joint densities. Let $h_i^\pm$ be their relative entropies with respect to a uniform. Then
$$
 \mathbb E\sum_{i=1}^N(h_i^-+h_i^+)\le2\log(1/p)
 \tag{IE4}
$$
by the entropy chain rule, obtained by factoring each joint density into the conditional densities and integrating its logarithm. In this case the joint densities and all marginal densities are bounded by $1/p$, so the needed marginal log density expectations are finite.

Take $\delta=1/(8(1+2t))$. Use (IE3) for both conditional laws and define
$$
 Z_i=(1+t)q_i^+(U_i)-t q_i^-(U_i).
$$
Given the preceding uniforms this map has endpoints zero and one and derivative within $2(1+2t)\delta=1/4$ of one. Thus $Z$ lies in the cube. The conditional entropy at step $i$ equals minus the integral of the log derivative and is bounded by
$$
 C(1+t)^2(h_i^-+h_i^+).
$$
Here the derivative deviation from one integrates to zero, so the first-order term cancels. The previous uniforms can be recovered from the previous $Z$ by inversion, one coordinate at a time. Consequently the chain rule gives, with $\nu$ the law of $Z$,
$$
 \operatorname{Ent}(\nu\mid\mathbb P)\le C(1+t)^2 L,\qquad
 \mathbb E\sum_i |Z_i-((1+t)Y_i-tX_i)|\le C(1+t)^2L .
 \tag{IE5}
$$
The second inequality uses the uniform error in (IE3) and (IE4).

**Step 3. Transfer back to uniform measure.** By Markov's inequality $Z$ lies in the claimed enlargement of (IE2) with probability at least $1/2$ for an adjusted constant. If a measurable event $E$ has $\nu(E)\ge1/2$, Jensen's inequality for the density on $E$ and $E^c$ gives
$$
 \operatorname{Ent}(\nu\mid\mathbb P)
   \ge \nu(E)\log(1/\mathbb P(E))-\log 2.
$$
This proves the probability estimate for the enlargement. Finally convexity gives
$$
 F((1+t)y-tx)\ge(1+t)F(y)-t F(x).
$$
Use $E^-=\{F\le a\}$, $E^+=\{F\ge b\}$ and the coordinatewise Lipschitz bound to conclude (IE1).

## Scope

The conclusion uses the additive error $C(1+t)^2 L$. A nonzero limiting fluctuation on a diverging scale is necessary for the stated unbounded-support corollary. A deterministic negative normalized cost at one starting point is consistent with this result.

